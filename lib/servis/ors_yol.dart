import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'mesafe.dart';
import 'yokus.dart';
import 'yol_servisi.dart';
import 'yol_tarifi.dart';

/// Yürüyüş yolunun zemini: basamak, Arnavut kaldırımı, toprak ya da bozuk
/// yol. OpenRouteService'in yol bilgisinden ölçülür.
class YolZemini {
  const YolZemini({
    this.basamakMetre = 0,
    this.arnavutMetre = 0,
    this.bozukMetre = 0,
    this.merdiven = 0,
    this.ilkMerdiven,
  });

  final double basamakMetre;
  final double arnavutMetre;
  final double bozukMetre;

  /// Yoldaki merdiven sayısı ve ilkinin yolun başından uzaklığı (metre).
  final int merdiven;
  final double? ilkMerdiven;

  bool get temizMi => basamakMetre < 1 && arnavutMetre < 20 && bozukMetre < 20;

  String get yazi {
    if (temizMi) {
      return ceviri.basamaksizDuzgunZeminliBirYol;
    }
    final parcalar = [
      if (basamakMetre >= 1) ceviri.basamaklarVar,
      if (arnavutMetre >= 20) ceviri.m0MArnavutKaldirimi(arnavutMetre.round()),
      if (bozukMetre >= 20) ceviri.m0MToprakYaDaBozuk(bozukMetre.round()),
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

/// OpenRouteService ile yürüyüş, bisiklet ve scooter yolu, MOLA sunucusunun
/// geçidinden. Adres arama ve servis yanıt vermeyince yol [ic] servise kalır.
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
    final yuruyus = tur == UlasimTuru.yuruyus;
    final istendi = yuruyus && basamaksiz();
    final profil = !yuruyus
        ? 'cycling-regular'
        : istendi
        ? 'wheelchair'
        : 'foot-walking';
    // Şehirler arası yolda iki yol birden sorulur: servisin bulduğu ve
    // Boğaz'ı en kısa vapurla geçip gerisini karadan giden.
    final azVapurlu = metreArasi(a, b) > _uzakMetre && bogaziGeciyor(a, b)
        ? _enAzVapurla(a, b, profil)
        : Future<Yol?>.value();
    final sonuclar = await (_sor(a, b, profil), azVapurlu).wait;
    var yollar = vapursuzlariSec(sonuclar.$1);
    if (sonuclar.$2 case final az?) {
      // Karaya en yakın yol önce gelir (Müslüm, 1 Ocak 2027: "sadece kara
      // yoluna yönelik alternatif Rota vermiyor").
      if (yollar.every((y) => y.vapurMetre > az.vapurMetre + 3000)) {
        yollar = [az, ...yollar];
      }
    }
    if (yollar.isEmpty) {
      // Sunucuya ulaşılamazsa, sınır dolduysa ya da internet yoksa Mapbox'a
      // düşer. Basamaksız yol bulunamazsa yedek yol işaretlenir: kullanıcı
      // basamak olabileceğini rota kartında görür.
      // Basamaksız profil 300 kilometreden uzağı aramaz; uzakta önce
      // olağan yürüyüş yolu denenir.
      var y = istendi && metreArasi(a, b) > _uzakMetre
          ? vapursuzlariSec(await _sor(a, b, 'foot-walking'))
          : const <Yol>[];
      if (y.isEmpty) y = await ic.yollarBul(a, b, tur);
      return istendi ? [for (final e in y) e.basamaksizBulunamadi()] : y;
    }
    if (tur.sureCarpani == 1) return yollar;
    return [for (final y in yollar) y.sureyle(y.saniye * tur.sureCarpani)];
  }

  /// Karadan iskeleye, Beşiktaş-Üsküdar vapuru, karadan hedefe. Boğaz'ın
  /// köprüleri yayaya ve bisiklete kapalı olduğu için vapursuz yol yok.
  Future<Yol?> _enAzVapurla(LatLng a, LatLng b, String profil) async {
    final dogudan = bogazinDogusunda(a);
    final bas = dogudan ? uskudarIskelesi : besiktasIskelesi;
    final son = dogudan ? besiktasIskelesi : uskudarIskelesi;
    final parcalar = await Future.wait([
      _sor(a, bas, profil, vapursuz: true),
      _sor(bas, son, profil),
      _sor(son, b, profil, vapursuz: true),
    ]);
    if (parcalar.any((p) => p.isEmpty)) return null;
    final adlar = [ceviri.besiktasIskelesi, ceviri.uskudarIskelesi];
    return yollariBirlestir([
      for (final p in parcalar) p.first,
    ], dogudan ? adlar.reversed.toList() : adlar);
  }

  /// Geçitten yol sorar; yanıt gelmezse boş döner.
  Future<List<Yol>> _sor(
    LatLng a,
    LatLng b,
    String profil, {
    bool vapursuz = false,
  }) async {
    final uzak = metreArasi(a, b) > _uzakMetre;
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
              if (vapursuz) 'vapursuz': true,
            }),
          )
          // Geçit gerekirse vapursuz yolu ikinci kez sorar; uzun yolun
          // yanıtı bir megabaytı bulur.
          .timeout(Duration(seconds: uzak ? 30 : 20));
    }

    try {
      var c = await cagir();
      if (c?.statusCode == 401) c = await cagir(yenile: true);
      if (c == null || c.statusCode != 200) return const [];
      final govde = c.bodyBytes;
      return govde.length < 200000
          ? orsYollariniOku(utf8.decode(govde), profil: profil)
          : await compute(_arkadaOku, (govde, profil, dilAyari.value));
    } catch (_) {
      return const [];
    }
  }
}

/// Bundan uzak yerler şehirler arası sayılır; servis seçenek vermez.
const _uzakMetre = 40000.0;

List<Yol> _arkadaOku((Uint8List, String, Dil) g) {
  // Ayrı iş parçacığı uygulamanın dilini bilmez.
  dilAyari.value = g.$3;
  return orsYollariniOku(utf8.decode(g.$1), profil: g.$2);
}

/// İki yakanın en kısa vapuru; iskelelerin yeri Google Haritalar'dan
/// bakıldı (1 Ocak 2027).
const besiktasIskelesi = LatLng(41.0409, 29.0076);
const uskudarIskelesi = LatLng(41.0279, 29.0155);

/// Boğaz'ın ortası, güneyden kuzeye: (enlem, boylam).
const _bogaz = [
  (40.90, 28.95),
  (41.00, 28.995),
  (41.03, 29.012),
  (41.05, 29.040),
  (41.085, 29.060),
  (41.12, 29.075),
  (41.15, 29.060),
  (41.18, 29.085),
  (41.23, 29.130),
];

/// Nokta Boğaz'ın Anadolu yakasında mı? Marmara'nın güneyi ve ülkenin geri
/// kalanı da doğu sayılır; Trakya batıdır.
bool bogazinDogusunda(LatLng p) {
  // Marmara'nın güneyi doğudadır; Trakya kıyısı ve Gelibolu Yarımadası batıda.
  if (p.latitude < _bogaz.first.$1) {
    final trakya =
        p.latitude > 40.5 && p.longitude < 27.5 ||
        p.latitude > 40.03 && p.longitude < 26.2 + (p.latitude - 40.03) * 1.45;
    return !trakya;
  }
  for (var i = 1; i < _bogaz.length; i++) {
    final (e1, b1) = _bogaz[i - 1];
    final (e2, b2) = _bogaz[i];
    if (p.latitude <= e2) {
      return p.longitude > b1 + (b2 - b1) * (p.latitude - e1) / (e2 - e1);
    }
  }
  return p.longitude > _bogaz.last.$2;
}

/// İki yer Boğaz'ın ayrı yakalarında mı?
bool bogaziGeciyor(LatLng a, LatLng b) =>
    bogazinDogusunda(a) != bogazinDogusunda(b);

/// OpenRouteService GeoJSON yanıtındaki yollar.
/// Zemin ve basamak bilgisi yalnız yürüyüşte anlatılır.
List<Yol> orsYollariniOku(String govde, {String profil = 'foot-walking'}) {
  final bisiklet = profil == 'cycling-regular';
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['features'] is! List) return const [];
  final sonuc = <Yol>[];
  String? ilkEk, ilkCizgi;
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
    // Servis, öteki yollara bazen ilk yolun zemin ve yol türü bilgisini
    // kopyalıyor (31 Aralık 2026'da ölçüldü). Öyle bilgi kullanılmaz; ilk
    // yol vapurluysa ya da yol vapura benziyorsa o yol hiç gösterilmez.
    final ek = jsonEncode(oz['extras']);
    final cizgi = jsonEncode(geo['coordinates']);
    final kopya = ek == ilkEk && cizgi != ilkCizgi;
    final ekKendinin = !kopya && _ekUyuyor(oz, noktalar.length);
    ilkEk ??= ek;
    ilkCizgi ??= cizgi;
    if (!ekKendinin &&
        sonuc.isNotEmpty &&
        (sonuc.first.vapurlar.isNotEmpty || _vapuraBenziyor(oz, noktalar))) {
      continue;
    }
    final vapurlar = ekKendinin
        ? _vapurlar(oz, noktalar)
        : const <VapurParcasi>[];
    sonuc.add(
      Yol(
        noktalar: noktalar,
        metre: (ozet['distance'] as num? ?? 0).toDouble(),
        saniye: _sure(oz, (ozet['duration'] as num? ?? 0).toDouble(), vapurlar),
        adimlar: _adimlar(oz, noktalar, vapurlar),
        vapurlar: vapurlar,
        zemin: ekKendinin && !bisiklet ? _zemin(oz, noktalar) : null,
        yokus: _yokus(geo['coordinates'] as List, noktalar),
      ),
    );
  }
  return sonuc;
}

/// Yolun kendi yüksekliğinden yokuş özeti; yükseklik gelmediyse boş.
YokusOzeti? _yokus(List koseler, List<LatLng> noktalar) {
  final h = [
    for (final k in koseler)
      if (k is List && k.length >= 3 && k[2] is num) (k[2] as num).toDouble(),
  ];
  return h.length == noktalar.length ? yoldanYokusOzeti(noktalar, h) : null;
}

/// Ek bilginin aralıkları bu yolun son noktasında mı bitiyor?
bool _ekUyuyor(Map oz, int nokta) {
  final ek = oz['extras'];
  if (ek is! Map) return true;
  for (final e in ek.values) {
    final v = e is Map ? e['values'] : null;
    if (v is! List || v.isEmpty) continue;
    final son = v.last;
    if (son is List && son.length > 1 && (son[1] as num) != nokta - 1) {
      return false;
    }
  }
  return true;
}

/// Yol türü bilinmeyen yolda vapur izi: iki noktası arasında 700 metreden
/// uzun düz çizgi ya da "Sirkeci - Harem", "Adalar Hattı" gibi uzun bir adım.
bool _vapuraBenziyor(Map oz, List<LatLng> noktalar) {
  const d = Distance();
  for (var i = 1; i < noktalar.length; i++) {
    if (d(noktalar[i - 1], noktalar[i]) > 700) return true;
  }
  final hat = RegExp(
    r'\S - \S|hatt[ıi]|vapur|feribot|ferry',
    caseSensitive: false,
  );
  return _adimlarHam(oz).any(
    (a) =>
        (a['distance'] as num? ?? 0) > 700 &&
        hat.hasMatch((a['name'] ?? '').toString()),
  );
}

/// Yolun vapurla geçilen aralıkları (waytype 9); bitişikler birleşir.
List<VapurParcasi> _vapurlar(Map oz, List<LatLng> noktalar) {
  final ek = oz['extras'];
  final tur = ek is Map ? ek['waytype'] : null;
  if (tur is! Map || tur['values'] is! List) return const [];
  final araliklar = <(int, int)>[];
  for (final v in tur['values'] as List) {
    if (v is! List || v.length < 3 || (v[2] as num).toInt() != 9) continue;
    final bas = (v[0] as num).toInt().clamp(0, noktalar.length - 1);
    final son = (v[1] as num).toInt().clamp(0, noktalar.length - 1);
    if (son <= bas) continue;
    if (araliklar.isNotEmpty && araliklar.last.$2 >= bas) {
      araliklar.last = (araliklar.last.$1, son);
    } else {
      araliklar.add((bas, son));
    }
  }
  const d = Distance();
  return [
    for (final (bas, son) in araliklar)
      VapurParcasi(
        ad: _adimlarHam(oz)
            .where((a) => _ortusur(a, bas, son))
            .map((a) => yolAdiOku(a['name']))
            .firstWhere((ad) => ad.isNotEmpty, orElse: () => ''),
        bas: bas,
        son: son,
        metre: [for (var i = bas; i < son; i++) d(noktalar[i], noktalar[i + 1])]
            .fold(0, (t, x) => t + x),
      ),
  ];
}

Iterable<Map> _adimlarHam(Map oz) sync* {
  final bolumler = oz['segments'];
  if (bolumler is! List) return;
  for (final b in bolumler) {
    if (b is! Map || b['steps'] is! List) continue;
    yield* (b['steps'] as List).whereType<Map>();
  }
}

/// Adımın en az yarısı verilen aralıkta mı?
bool _ortusur(Map adim, int bas, int son) {
  final wp = adim['way_points'];
  if (wp is! List || wp.length < 2) return false;
  final a = (wp[0] as num).toInt(), b = (wp[1] as num).toInt();
  final ortak = math.min(b, son) - math.max(a, bas);
  return ortak > 0 && ortak * 2 >= b - a;
}

/// OpenRouteService yürüyüşte vapuru da yürüme hızıyla sayıyor (5,7 km için
/// 68 dakika). Vapur parçası saatte 15 km ile hesaplanır; iskelede bekleme
/// bilinmediği için eklenmez, ekranda ayrıca söylenir.
double _sure(Map oz, double saniye, List<VapurParcasi> vapurlar) {
  var s = saniye;
  for (final a in _adimlarHam(oz)) {
    if (!vapurlar.any((v) => _ortusur(a, v.bas, v.son))) continue;
    final eski = (a['duration'] as num? ?? 0).toDouble();
    final yeni = (a['distance'] as num? ?? 0) / (15 / 3.6);
    if (yeni < eski) s -= eski - yeni;
  }
  return s;
}

List<YolAdimi> _adimlar(
  Map oz,
  List<LatLng> noktalar,
  List<VapurParcasi> vapurlar,
) {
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
      final vapur =
          tur != 'arrive' && vapurlar.any((v) => _ortusur(a, v.bas, v.son));
      final ad = yolAdiOku(a['name']);
      sonuc.add(
        YolAdimi(
          komut: vapur ? vapurKomutu(ad) : (a['instruction'] ?? '').toString(),
          metre: (a['distance'] as num? ?? 0).toDouble(),
          konum: noktalar[i.clamp(0, noktalar.length - 1)],
          tur: vapur ? YolAdimi.vapurTuru : tur,
          yon: yon,
          yolAdi: ad,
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
  // Aralarında 15 metreden az düzlük olan basamaklar tek merdiven sayılır.
  var merdiven = 0;
  double? ilk, sonBitis;
  if (ek['waytype'] case {'values': final List yerler}) {
    for (final v in yerler) {
      if (v is! List || v.length < 3 || (v[2] as num).toInt() != 8) continue;
      final bas = uzunluk(0, (v[0] as num).toInt());
      if (sonBitis == null || bas - sonBitis >= 15) merdiven++;
      ilk ??= bas;
      sonBitis = bas + uzunluk((v[0] as num).toInt(), (v[1] as num).toInt());
    }
  }
  return YolZemini(
    merdiven: merdiven,
    ilkMerdiven: ilk,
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
