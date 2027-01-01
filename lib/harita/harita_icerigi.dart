import 'dart:convert';
import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

/// Haritanın üstüne çizilenlerin motordan bağımsız tarifi.
///
/// Harita ekranı her çizimde bunu kurar; Mapbox zemini bundan GeoJSON
/// kaynakları üretir. Böylece pinler, çit ve rota iki harita motorunda da
/// aynı kurallarla çizilir.
class HaritaIcerigi {
  const HaritaIcerigi({
    this.pinler = const [],
    this.cizgiler = const [],
    this.cit,
    this.isaretler = const [],
    this.sis,
  });

  final List<HaritaPini> pinler;
  final List<HaritaCizgisi> cizgiler;
  final HaritaCiti? cit;

  /// Konum noktası, aranan adres, elle seçilen nokta gibi tek işaretler.
  final List<HaritaIsareti> isaretler;

  /// Keşfedilmemiş yerleri örten sisin GeoJSON'u; boşsa sis yok.
  final String? sis;

  /// Sisin GeoJSON'u, sis yoksa boş topluluk.
  String sisGeoJson() => sis ?? _topluluk(const []);

  /// Resmi [hazir] olan pinlerle aynı içerik. Resmi daha çizilmemiş pin,
  /// varsa [onceki] resmiyle durur (ör. fotoğrafı gelen pin simgesiyle
  /// bekler); hiç resmi yoksa bu turda atlanır. Böylece hazır pinler bütün
  /// resimleri beklemez, hepsi bir anda belirmez (Müslüm, 1 Ocak 2027).
  List<HaritaPini> hazirPinler(
    bool Function(String gorsel) hazir,
    Map<String, String> onceki,
  ) => [
    for (final p in pinler)
      if (hazir(p.gorsel))
        p
      else if (onceki[p.id] case final eski? when hazir(eski))
        p.gorselle(eski),
  ];

  /// Pinlerin GeoJSON'u; sıra, seçili pinin üstte çizilmesi içindir.
  /// [hazirlar] verilirse yalnız onlar yazılır.
  String pinlerGeoJson([List<HaritaPini>? hazirlar]) {
    final pinler = hazirlar ?? this.pinler;
    // Çizim sırası: kuzeydeki pin önce, güneydeki üstte; böylece bir pinin
    // üstündeki sayı rozeti yandaki pinin altında kalmaz. Hizmet noktaları
    // (şarj, durak) yer pinlerinin altında, adı yazan grup pinleri üstünde
    // (yandaki pin adı örtmesin), seçili pin en üstte.
    int kat(HaritaPini p) => p.id.startsWith('hizmet:')
        ? 0
        : p.etiket == null
        ? 1
        : 2;
    final dizili =
        [
          for (final p in pinler)
            if (!p.secili) p,
        ]..sort((a, b) {
          final ah = kat(a), bh = kat(b);
          if (ah != bh) return ah - bh;
          return b.konum.latitude.compareTo(a.konum.latitude);
        });
    final sira = {for (final (i, p) in dizili.indexed) p.id: i};
    return _topluluk([
      for (final (i, p) in pinler.indexed)
        _nokta(p.konum, {
          'id': p.id,
          'gorsel': p.gorsel,
          'opaklik': p.opaklik,
          'sira': p.secili ? 100000 + i : sira[p.id] ?? i,
          'tarihi': p.tarihi,
          'yakin': p.yakin,
          'etiket': p.etiket ?? '',
        }),
    ]);
  }

  String isaretlerGeoJson() => _topluluk([
    for (final (i, m) in isaretler.indexed)
      _nokta(m.konum, {'id': m.id, 'gorsel': m.gorsel, 'sira': i}),
  ]);

  String cizgilerGeoJson() => _topluluk([
    for (final c in cizgiler)
      if (c.noktalar.length > 1)
        {
          'type': 'Feature',
          'properties': {'desen': c.desen.name, 'soluk': c.soluk},
          'geometry': {
            'type': 'LineString',
            'coordinates': [
              for (final p in c.noktalar) [p.longitude, p.latitude],
            ],
          },
        },
  ]);

  /// Çitin kendisi (içi hafif dolu, kenarı altın).
  String citGeoJson() {
    final c = cit;
    if (c == null) return _topluluk(const []);
    return _topluluk([
      {
        'type': 'Feature',
        'properties': <String, Object>{},
        'geometry': {
          'type': 'Polygon',
          // Çember saat yönünde çizilir; GeoJSON dış halkayı tersine ister.
          'coordinates': [_halka(c).reversed.toList()],
        },
      },
    ]);
  }

  /// Çitin dışını karartan örtü: bütün dünya, ortasında çit kadar delik.
  String citDisiGeoJson() {
    final c = cit;
    if (c == null) return _topluluk(const []);
    return _topluluk([
      {
        'type': 'Feature',
        'properties': <String, Object>{},
        'geometry': {
          'type': 'Polygon',
          'coordinates': [
            [
              [-180, -85],
              [180, -85],
              [180, 85],
              [-180, 85],
              [-180, -85],
            ],
            // Delik saat yönünde.
            _halka(c),
          ],
        },
      },
    ]);
  }

  static List<List<double>> _halka(HaritaCiti c) => [
    for (final p in cemberNoktalari(c.merkez, c.yaricap))
      [p.longitude, p.latitude],
  ];

  static Map<String, Object> _nokta(LatLng p, Map<String, Object> ozellik) => {
    'type': 'Feature',
    'properties': ozellik,
    'geometry': {
      'type': 'Point',
      'coordinates': [p.longitude, p.latitude],
    },
  };

  static String _topluluk(List<Map<String, Object>> ogeler) =>
      jsonEncode({'type': 'FeatureCollection', 'features': ogeler});
}

/// Yeryüzünde [merkez] çevresinde [metre] yarıçaplı çemberin köşeleri;
/// ilk nokta sonda tekrar edilir.
List<LatLng> cemberNoktalari(LatLng merkez, double metre, {int adim = 72}) {
  const d = Distance();
  return [
    for (var i = 0; i <= adim; i++)
      d.offset(merkez, metre, (i % adim) * 360 / adim),
  ];
}

class HaritaPini {
  const HaritaPini({
    required this.id,
    required this.konum,
    required this.gorsel,
    this.opaklik = 1,
    this.secili = false,
    this.tarihi = false,
    this.yakin = false,
    this.etiket,
  });

  final String id;
  final LatLng konum;

  /// Pin resminin anahtarı ([PinGorunumu.anahtar]).
  final String gorsel;
  final double opaklik;
  final bool secili;

  /// Tarihî alan ya da müze: çevresine altın bir ışık düşer.
  final bool tarihi;

  /// Yol tarifinde yaklaşılan yer: çevresi parlar.
  final bool yakin;

  /// Grup pininin altındaki ad: "Fatih · 24 yer". Tek yerde boş.
  final String? etiket;

  /// Aynı pin, başka resimle.
  HaritaPini gorselle(String g) => HaritaPini(
    id: id,
    konum: konum,
    gorsel: g,
    opaklik: opaklik,
    secili: secili,
    tarihi: tarihi,
    yakin: yakin,
    etiket: etiket,
  );
}

class HaritaIsareti {
  const HaritaIsareti({
    required this.id,
    required this.konum,
    required this.gorsel,
  });

  final String id;
  final LatLng konum;
  final String gorsel;
}

/// [bag] yana kayan grup pinini asıl yerine bağlayan ince çizgidir.
enum CizgiDeseni { duz, kesik, noktali, bag }

class HaritaCizgisi {
  const HaritaCizgisi({
    required this.noktalar,
    this.desen = CizgiDeseni.duz,
    this.soluk = false,
  });

  final List<LatLng> noktalar;
  final CizgiDeseni desen;

  /// Rotam'ın sonraki durakları ya da seçilmeyen yol gibi ikinci planda
  /// kalan çizgi.
  final bool soluk;
}

class HaritaCiti {
  const HaritaCiti({required this.merkez, required this.yaricap});
  final LatLng merkez;
  final double yaricap;
}

/// flutter_map 256 piksellik karo ölçeğiyle, Mapbox 512 piksellik karo
/// ölçeğiyle sayar: aynı alanı göstermek için Mapbox'ta bir eksik yakınlık.
double mapboxYakinligi(double yakinlik) => math.max(0, yakinlik - 1);
double uygulamaYakinligi(double mapbox) => mapbox + 1;
