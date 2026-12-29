import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'yol_servisi.dart';
import 'yol_tarifi.dart';

/// Yürüyüş yolunun zemini: basamak, Arnavut kaldırımı, toprak ya da bozuk
/// yol. OpenRouteService'in yol bilgisinden ölçülür.
class YolZemini {
  const YolZemini({
    this.basamakMetre = 0,
    this.arnavutMetre = 0,
    this.bozukMetre = 0,
  });

  final double basamakMetre;
  final double arnavutMetre;
  final double bozukMetre;

  bool get temizMi => basamakMetre < 1 && arnavutMetre < 20 && bozukMetre < 20;

  String get yazi {
    if (temizMi) {
      return dil(
        'Basamaksız, düzgün zeminli bir yol',
        'A step-free path with an even surface',
      );
    }
    final parcalar = [
      if (basamakMetre >= 1) dil('basamaklar var', 'there are steps'),
      if (arnavutMetre >= 20)
        dil(
          '${arnavutMetre.round()} m Arnavut kaldırımı',
          '${arnavutMetre.round()} m of cobblestones',
        ),
      if (bozukMetre >= 20)
        dil(
          '${bozukMetre.round()} m toprak ya da bozuk zemin',
          '${bozukMetre.round()} m of dirt or rough surface',
        ),
    ];
    final metin = parcalar.join(', ');
    return metin[0].toUpperCase() + metin.substring(1);
  }
}

/// Yürüyüş yolları sunucunun geçidinden geliyorsa basamaksız yol seçilebilir;
/// uygulama açılırken bağlanır.
bool basamaksizVar = false;

/// Yol servisine giden kapı: MOLA sunucusundaki geçit. OpenRouteService
/// anahtarı uygulamada değil, orada durur.
class YolGecidi {
  const YolGecidi({required this.adres, required this.basliklar});

  final Uri adres;

  /// Oturum başlıkları; sunucuya ulaşılamazsa null. [yenile] oturumu
  /// tazeleyip yeniden verir.
  final Future<Map<String, String>?> Function({bool yenile}) basliklar;
}

/// OpenRouteService ile yürüyüş yolu, MOLA sunucusunun geçidinden. Diğer
/// her iş (adres arama, bisiklet, toplu taşıma) [ic] servise kalır.
///
/// [basamaksiz] açıkken tekerlekli sandalye profili kullanılır: basamak ve
/// çok bozuk zemin içeren yollardan kaçınılır.
class OrsYolServisi extends YolServisi {
  OrsYolServisi(
    this.gecit, {
    required this.ic,
    required this.basamaksiz,
    http.Client? istemci,
  }) : _istemci = istemci ?? http.Client();

  final YolGecidi gecit;
  final YolServisi ic;
  final bool Function() basamaksiz;
  final http.Client _istemci;

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) =>
      ic.adresAra(sorgu, yakin: yakin);

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final y = await yollarBul(a, b, tur);
    return y.isEmpty ? null : y.first;
  }

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async {
    if (tur != UlasimTuru.yuruyus) return ic.yollarBul(a, b, tur);
    final istendi = basamaksiz();
    final profil = istendi ? 'wheelchair' : 'foot-walking';
    // Basamaksız yol bulunamazsa yedek yol kullanılır ama işaretlenir:
    // kullanıcı basamak olabileceğini rota kartında görür.
    Future<List<Yol>> yedek() async {
      final y = await ic.yollarBul(a, b, tur);
      return istendi ? [for (final e in y) e.basamaksizBulunamadi()] : y;
    }

    try {
      Future<http.Response?> cagir({bool yenile = false}) async {
        final basliklar = await gecit.basliklar(yenile: yenile);
        if (basliklar == null) return null;
        return _istemci
            .post(
              gecit.adres,
              headers: basliklar,
              body: jsonEncode({
                'profil': profil,
                'coordinates': [
                  [a.longitude, a.latitude],
                  [b.longitude, b.latitude],
                ],
                'language': ingilizceMi ? 'en' : 'tr',
              }),
            )
            .timeout(const Duration(seconds: 15));
      }

      var c = await cagir();
      if (c?.statusCode == 401) c = await cagir(yenile: true);
      if (c == null || c.statusCode != 200) return await yedek();
      final yollar = orsYollariniOku(utf8.decode(c.bodyBytes));
      return yollar.isEmpty ? await yedek() : yollar;
    } catch (_) {
      // Sunucuya ulaşılamazsa, sınır dolduysa ya da internet yoksa Mapbox'a
      // düşer.
      return yedek();
    }
  }
}

/// OpenRouteService GeoJSON yanıtındaki yollar.
List<Yol> orsYollariniOku(String govde) {
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['features'] is! List) return const [];
  final sonuc = <Yol>[];
  for (final f in veri['features'] as List) {
    if (f is! Map) continue;
    final geo = f['geometry'];
    final oz = f['properties'];
    if (geo is! Map || geo['coordinates'] is! List || oz is! Map) continue;
    final noktalar = [
      for (final k in geo['coordinates'] as List)
        if (k is List && k.length >= 2)
          LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
    ];
    if (noktalar.length < 2) continue;
    final ozet = oz['summary'] is Map ? oz['summary'] as Map : const {};
    sonuc.add(
      Yol(
        noktalar: noktalar,
        metre: (ozet['distance'] as num? ?? 0).toDouble(),
        saniye: (ozet['duration'] as num? ?? 0).toDouble(),
        adimlar: _adimlar(oz, noktalar),
        zemin: _zemin(oz, noktalar),
      ),
    );
  }
  return sonuc;
}

List<YolAdimi> _adimlar(Map oz, List<LatLng> noktalar) {
  final sonuc = <YolAdimi>[];
  final bolumler = oz['segments'];
  if (bolumler is! List) return sonuc;
  for (final b in bolumler) {
    if (b is! Map || b['steps'] is! List) continue;
    for (final a in b['steps'] as List) {
      if (a is! Map) continue;
      final wp = a['way_points'];
      final i = wp is List && wp.isNotEmpty ? (wp.first as num).toInt() : 0;
      final (tur, yon) = _hareket((a['type'] as num? ?? 6).toInt());
      sonuc.add(
        YolAdimi(
          komut: (a['instruction'] ?? '').toString(),
          metre: (a['distance'] as num? ?? 0).toDouble(),
          konum: noktalar[i.clamp(0, noktalar.length - 1)],
          tur: tur,
          yon: yon,
        ),
      );
    }
  }
  return sonuc;
}

(String, String) _hareket(int t) => switch (t) {
  0 => ('turn', 'left'),
  1 => ('turn', 'right'),
  2 => ('turn', 'sharp left'),
  3 => ('turn', 'sharp right'),
  4 => ('turn', 'slight left'),
  5 => ('turn', 'slight right'),
  7 => ('roundabout', ''),
  8 => ('exit roundabout', ''),
  9 => ('turn', 'uturn'),
  10 => ('arrive', ''),
  11 => ('depart', ''),
  12 => ('turn', 'slight left'),
  13 => ('turn', 'slight right'),
  _ => ('continue', 'straight'),
};

YolZemini? _zemin(Map oz, List<LatLng> noktalar) {
  final ek = oz['extras'];
  if (ek is! Map) return null;
  final d = const Distance();
  double uzunluk(int bas, int son) {
    var t = 0.0;
    for (var i = bas; i < son && i + 1 < noktalar.length; i++) {
      t += d(noktalar[i], noktalar[i + 1]);
    }
    return t;
  }

  double topla(String ad, bool Function(int) sec) {
    final e = ek[ad];
    if (e is! Map || e['values'] is! List) return 0;
    var t = 0.0;
    for (final v in e['values'] as List) {
      if (v is List && v.length >= 3 && sec((v[2] as num).toInt())) {
        t += uzunluk((v[0] as num).toInt(), (v[1] as num).toInt());
      }
    }
    return t;
  }

  if (ek['waytype'] == null && ek['surface'] == null) return null;
  return YolZemini(
    // waytype 8: basamak.
    basamakMetre: topla('waytype', (v) => v == 8),
    // surface 5: Arnavut kaldırımı (parke taş).
    arnavutMetre: topla('surface', (v) => v == 5),
    // surface 2 kaplamasız, 8-12 çakıl ve toprak, 15-17 kum, talaş, çim.
    bozukMetre: topla(
      'surface',
      (v) => v == 2 || (v >= 8 && v <= 12) || (v >= 15 && v <= 17),
    ),
  );
}
