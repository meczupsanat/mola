import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'ors_yol.dart';
import 'yol_tarifi.dart';
import 'yokus.dart';

/// Adres aramasında bulunan bir yer (sokak, semt, kurum...).
class Adres {
  const Adres({required this.ad, required this.ayrinti, required this.konum});

  /// Kısa ad, ör. "İstiklal Caddesi".
  final String ad;

  /// Uzun yazım, ör. "Beyoğlu, İstanbul".
  final String ayrinti;
  final LatLng konum;
}

/// MOLA'nın kendisinin çizdiği, yolda bir şey fark ettiren yavaş yolculuk
/// türleri. Araba ve toplu taşıma telefonun harita uygulamasına devredilir
/// (bkz. harita_devri.dart).
enum UlasimTuru {
  yuruyus('Yürüyerek', 'walking', 'yürüme', en: ('On foot', 'walk')),
  bisiklet('Bisikletle', 'cycling', 'bisiklet', en: ('By bike', 'by bike')),

  /// Elektrikli scooter bisiklet yollarını kullanır; biraz daha hızlıdır.
  scooter(
    'Scooterla',
    'cycling',
    'scooter',
    sureCarpani: 0.8,
    en: ('By scooter', 'by scooter'),
  );

  const UlasimTuru(
    this._etiket,
    this.mapboxAdi,
    this._kisa, {
    this.sureCarpani = 1,
    required this.en,
  });
  final String _etiket;
  final String mapboxAdi;
  final (String, String) en;
  String get etiket => dil(_etiket, en.$1);

  /// "yaklaşık 12 dk bisiklet" gibi yazılarda kullanılır.
  final String _kisa;
  String get kisa => dil(_kisa, en.$2);

  /// Mapbox'ın verdiği süreye uygulanan çarpan.
  final double sureCarpani;
}

/// A noktasından B noktasına bulunan yol.
class Yol {
  const Yol({
    required this.noktalar,
    required this.metre,
    required this.saniye,
    this.adimlar = const [],
    this.yokus,
    this.zemin,
    this.basamaksizDogrulanamadi = false,
  });

  /// Basamak ve zemin bilgisi; yalnız OpenRouteService yollarında var.
  final YolZemini? zemin;

  /// Basamaksız yol istendi ama bulunamadı; bu yol basamaklı olabilir.
  /// Kullanıcıya rota kartında söylenir, sessizce geçilmez.
  final bool basamaksizDogrulanamadi;

  Yol basamaksizBulunamadi() => Yol(
    noktalar: noktalar,
    metre: metre,
    saniye: saniye,
    adimlar: adimlar,
    yokus: yokus,
    zemin: zemin,
    basamaksizDogrulanamadi: true,
  );

  /// Yürüyüş yolunun yokuş özeti; ölçülemediyse boş.
  final YokusOzeti? yokus;

  Yol yokusla(YokusOzeti? o) => Yol(
    noktalar: noktalar,
    metre: metre,
    saniye: saniye,
    adimlar: adimlar,
    yokus: o,
    zemin: zemin,
    basamaksizDogrulanamadi: basamaksizDogrulanamadi,
  );

  /// Dönüş dönüş yol tarifi; servis vermediyse boştur.
  final List<YolAdimi> adimlar;

  /// Haritaya çizilecek çizgi.
  final List<LatLng> noktalar;
  final double metre;
  final double saniye;

  int get dakika => (saniye / 60).ceil();

  /// Aynı yol, başka süreyle (bisiklet ve scooter aynı yolu kullanır).
  Yol sureyle(double s) => Yol(
    noktalar: noktalar,
    metre: metre,
    saniye: s,
    adimlar: adimlar,
    yokus: yokus,
    zemin: zemin,
    basamaksizDogrulanamadi: basamaksizDogrulanamadi,
  );
}

/// MOLA'yı standart harita gibi de kullanmak için: adres arama ve yol tarifi.
abstract class YolServisi {
  /// [yakin] verilirse ona yakın sonuçlar öne gelir.
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin});

  /// Yol bulunamazsa boş döner; ekran düz çizgiye geri düşer.
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur);

  /// Seçenekli yollar (ilk en iyisi). Servis seçenek vermiyorsa tek yol.
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final y = await yolBul(a, b, tur);
    return y == null ? const [] : [y];
  }
}

/// Mapbox'ın arama ve yol tarifi servisleri. Anahtar derlemede verilir
/// (GitHub'daki MAPBOX_TOKEN gizli değeri); koda yazılmaz.
class MapboxYolServisi extends YolServisi {
  MapboxYolServisi(this.anahtar, {http.Client? istemci})
    : _istemci = istemci ?? http.Client();

  final String anahtar;
  final http.Client _istemci;

  static const _ortamAnahtari = String.fromEnvironment('MAPBOX_TOKEN');

  /// Anahtar yoksa servis de yoktur; arama yalnız MOLA yerlerinde yapılır.
  static YolServisi? varsa() =>
      _ortamAnahtari.isEmpty ? null : MapboxYolServisi(_ortamAnahtari);

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async {
    final q = sorgu.trim();
    if (q.length < 3) return const [];
    final ortak = {
      'q': q,
      'language': arapcaMi ? 'ar' : (ingilizceMi ? 'en' : 'tr'),
      'limit': '5',
      // Yakındaki sonuçlar öne gelsin yeter: konum yaklaşık bir kilometreye
      // yuvarlanır, tam yeri Mapbox'a gitmez.
      if (yakin != null)
        'proximity':
            '${yakin.longitude.toStringAsFixed(2)},'
            '${yakin.latitude.toStringAsFixed(2)}',
      'access_token': anahtar,
    };
    // Önce Search Box: otogar, havalimanı, cami gibi yerleri de bulur.
    // Sonuç gelmezse yalnız adres arayan Geocoding'e düşülür.
    final yerler = await _ara('/search/searchbox/v1/forward', ortak);
    if (yerler.isNotEmpty) return yerler;
    return _ara('/search/geocode/v6/forward', ortak);
  }

  Future<List<Adres>> _ara(String yol, Map<String, String> sorgu) async {
    try {
      final c = await _istemci
          .get(Uri.https('api.mapbox.com', yol, sorgu))
          .timeout(const Duration(seconds: 8));
      if (c.statusCode != 200) return const [];
      return adresleriOku(utf8.decode(c.bodyBytes));
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final y = await _yollar(a, b, tur, alternatif: false);
    return y.isEmpty ? null : y.first;
  }

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) =>
      _yollar(a, b, tur, alternatif: true);

  Future<List<Yol>> _yollar(
    LatLng a,
    LatLng b,
    UlasimTuru tur, {
    required bool alternatif,
  }) async {
    final adres = Uri.https(
      'api.mapbox.com',
      '/directions/v5/mapbox/${tur.mapboxAdi}/'
          '${a.longitude},${a.latitude};${b.longitude},${b.latitude}',
      {
        'geometries': 'geojson',
        'overview': 'full',
        'steps': 'true',
        if (alternatif) 'alternatives': 'true',
        'language': arapcaMi ? 'ar' : (ingilizceMi ? 'en' : 'tr'),
        'access_token': anahtar,
      },
    );
    try {
      final c = await _istemci.get(adres).timeout(const Duration(seconds: 8));
      if (c.statusCode != 200) return const [];
      final yollar = yollariOku(utf8.decode(c.bodyBytes));
      if (tur.sureCarpani == 1) return yollar;
      return [
        for (final yol in yollar) yol.sureyle(yol.saniye * tur.sureCarpani),
      ];
    } catch (_) {
      return const [];
    }
  }
}

/// Mapbox Search Box ve Geocoding v6 yanıtlarını okur (ikisi de GeoJSON).
List<Adres> adresleriOku(String govde) {
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['features'] is! List) return const [];
  final sonuc = <Adres>[];
  for (final f in veri['features'] as List) {
    if (f is! Map) continue;
    final ozellik = f['properties'];
    final geo = f['geometry'];
    if (ozellik is! Map || geo is! Map || geo['coordinates'] is! List) continue;
    final k = geo['coordinates'] as List;
    if (k.length < 2) continue;
    sonuc.add(
      Adres(
        ad: (ozellik['name'] ?? '').toString(),
        ayrinti: (ozellik['place_formatted'] ?? ozellik['full_address'] ?? '')
            .toString(),
        konum: LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
      ),
    );
  }
  return sonuc;
}

/// Mapbox Directions v5 yanıtını okur (ilk yol).
Yol? yoluOku(String govde) {
  final y = yollariOku(govde);
  return y.isEmpty ? null : y.first;
}

/// Mapbox Directions v5 yanıtındaki bütün yollar.
List<Yol> yollariOku(String govde) {
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['routes'] is! List) return const [];
  return [
    for (final y in veri['routes'] as List)
      if (y is Map) ?_yolOku(y),
  ];
}

Yol? _yolOku(Map y) {
  final geo = y['geometry'];
  if (geo is! Map || geo['coordinates'] is! List) return null;
  final noktalar = [
    for (final k in geo['coordinates'] as List)
      if (k is List && k.length >= 2)
        LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
  ];
  if (noktalar.length < 2) return null;
  return Yol(
    noktalar: noktalar,
    metre: (y['distance'] as num? ?? 0).toDouble(),
    saniye: (y['duration'] as num? ?? 0).toDouble(),
    adimlar: adimlariOku(y),
  );
}
