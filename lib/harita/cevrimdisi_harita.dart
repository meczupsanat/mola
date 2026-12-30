import 'dart:async';
import 'dart:math' as math;

import 'package:latlong2/latlong.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart' as mb;

import 'harita_icerigi.dart';

/// Bir şehrin çevrimdışı haritasının telefondaki durumu.
class CevrimdisiDurum {
  const CevrimdisiDurum({this.indirildi = false, this.bayt = 0});

  final bool indirildi;

  /// Telefonda kapladığı yer.
  final int bayt;
}

/// Şehirlerin haritasını internetsiz kullanmak için telefona indirir.
///
/// İki parça indirilir: şehrin tamamı uzaktan bakış için (8–12; geniş illerde
/// 8–10/11), MOLA yerlerinin çevresi hemen sonraki seviyeden başlayarak sokak
/// ve 3B bina ayrıntısıyla (karo sınırına sığan en yüksek seviyeye, en çok 16).
/// Yerlerin hikâyeleri zaten uygulamanın içindedir; internet olmadan da açılır.
abstract class CevrimdisiHarita {
  Future<CevrimdisiDurum> durum(String sehirId);

  /// 0'dan 1'e ilerleme verir; bitince kapanır, hata olursa hata verir.
  /// Yarım kalan indirme telefonda yer tutmasın diye silinir.
  Stream<double> indir(String sehirId, List<LatLng> yerler);

  /// Süren indirmeyi durdurur ve inen parçaları siler; akış hatasız kapanır.
  Future<void> iptal(String sehirId);

  Future<void> sil(String sehirId);
}

/// Ayrıntılı indirilen alanın her MOLA yerinin çevresindeki yarıçapı.
const cevrimdisiYaricap = 1200.0;

/// Yakın yerler bu boyda ızgaraya toplanır; aynı mahalledeki onlarca yer
/// için tek daire indirilir.
const _izgaraMetre = 800.0;

/// MOLA yerlerinin çevresi: her ızgara gözü için bir daire, GeoJSON
/// MultiPolygon olarak.
Map<String, Object> cevrimdisiAlani(List<LatLng> yerler) {
  final enlemAdimi = _izgaraMetre / 111320;
  final merkezler = <(int, int), LatLng>{};
  for (final y in yerler) {
    final boylamAdimi = enlemAdimi / _cos(y.latitude);
    merkezler.putIfAbsent((
      (y.latitude / enlemAdimi).round(),
      (y.longitude / boylamAdimi).round(),
    ), () => y);
  }
  return {
    'type': 'MultiPolygon',
    'coordinates': [
      for (final m in merkezler.values)
        [
          [
            for (final p in cemberNoktalari(m, cevrimdisiYaricap, adim: 24))
              [p.longitude, p.latitude],
          ],
        ],
    ],
  };
}

/// Şehrin uzaktan bakış için çerçevesi: bütün yerleri 3 km payla içine
/// alan dikdörtgen.
Map<String, Object> cevrimdisiCercevesi(List<LatLng> yerler) {
  var g = 90.0, k = -90.0, b = 180.0, d = -180.0;
  for (final y in yerler) {
    if (y.latitude < g) g = y.latitude;
    if (y.latitude > k) k = y.latitude;
    if (y.longitude < b) b = y.longitude;
    if (y.longitude > d) d = y.longitude;
  }
  const pay = 3000 / 111320;
  final payB = pay / _cos((g + k) / 2);
  g -= pay;
  k += pay;
  b -= payB;
  d += payB;
  return {
    'type': 'Polygon',
    'coordinates': [
      [
        [b, g],
        [d, g],
        [d, k],
        [b, k],
        [b, g],
      ],
    ],
  };
}

double _cos(double enlem) => math.cos(enlem * math.pi / 180);

/// Çevrimdışı karo sınırı: Mapbox, telefona indirilen karo sayısını
/// sınırlar (Gemini raporu: 750). Biraz pay bırakılır.
const cevrimdisiKaroSiniri = 700;

int _karoX(double boylam, int z) =>
    ((boylam + 180) / 360 * (1 << z)).floor().clamp(0, (1 << z) - 1);

int _karoY(double enlem, int z) {
  final r = enlem * math.pi / 180;
  final y = (1 - math.log(math.tan(r) + 1 / math.cos(r)) / math.pi) / 2;
  return (y * (1 << z)).floor().clamp(0, (1 << z) - 1);
}

/// [enAz]..[enCok] yakınlıklarında, kutuların kapladığı (birleşik) karo
/// sayısı. Kutular (güney, batı, kuzey, doğu).
int karoSayisi(
  Iterable<(double, double, double, double)> kutular,
  int enAz,
  int enCok,
) {
  var toplam = 0;
  for (var z = enAz; z <= enCok; z++) {
    final karolar = <int>{};
    for (final (g, b, k, d) in kutular) {
      for (var x = _karoX(b, z); x <= _karoX(d, z); x++) {
        for (var y = _karoY(k, z); y <= _karoY(g, z); y++) {
          karolar.add(x * (1 << z) + y);
        }
      }
    }
    toplam += karolar.length;
  }
  return toplam;
}

/// Ayrıntılı parçanın en yüksek yakınlığı: iki parça birlikte sınırı
/// aşmayacak en ayrıntılı seviye (16'dan 13'e). Vektör karolar daha yakına
/// büyütülerek çizilir; 14'te bile sokaklar ve binalar okunur.
int cevrimdisiAyrintiSiniri(List<LatLng> yerler) {
  if (yerler.isEmpty) return 13;
  for (var ust = 16; ust > 13; ust--) {
    if (cevrimdisiKaroToplami(yerler, ust) <= cevrimdisiKaroSiniri) return ust;
  }
  return 13;
}

(double, double, double, double) _cerceveKutusu(List<LatLng> yerler) {
  final c = [
    for (final p
        in (cevrimdisiCercevesi(yerler)['coordinates'] as List).first as List)
      p as List,
  ];
  return (
    c.map((p) => (p[1] as num).toDouble()).reduce(math.min),
    c.map((p) => (p[0] as num).toDouble()).reduce(math.min),
    c.map((p) => (p[1] as num).toDouble()).reduce(math.max),
    c.map((p) => (p[0] as num).toDouble()).reduce(math.max),
  );
}

/// Uzaktan bakış parçasının en yüksek yakınlığı (12'den 10'a). Geniş
/// illerde boş deniz ve dağ karolarını 12'de indirmek yerine genel
/// çerçeve 11 veya 10'da bırakılır; yer çevreleri hemen sonraki seviyeden
/// devam eder.
int cevrimdisiGenelSiniri(List<LatLng> yerler) {
  if (yerler.isEmpty) return 12;
  final kutu = _cerceveKutusu(yerler);
  final daireler = _daireKutulari(yerler);
  for (var genelUst = 12; genelUst > 10; genelUst--) {
    final toplam =
        karoSayisi([kutu], 8, genelUst) +
        karoSayisi(daireler, genelUst + 1, 13);
    if (toplam <= cevrimdisiKaroSiniri) return genelUst;
  }
  return 10;
}

/// İki parçanın birlikte karo sayısı ([ust] ayrıntı sınırıyla).
int cevrimdisiKaroToplami(List<LatLng> yerler, int ust) {
  final genelUst = cevrimdisiGenelSiniri(yerler);
  return karoSayisi([_cerceveKutusu(yerler)], 8, genelUst) +
      karoSayisi(_daireKutulari(yerler), genelUst + 1, ust);
}

List<(double, double, double, double)> _daireKutulari(List<LatLng> yerler) => [
  for (final dis in (cevrimdisiAlani(yerler)['coordinates'] as List))
    () {
      final halka = [for (final p in (dis as List).first as List) p as List];
      final enlemler = halka.map((p) => (p[1] as num).toDouble());
      final boylamlar = halka.map((p) => (p[0] as num).toDouble());
      return (
        enlemler.reduce(math.min),
        boylamlar.reduce(math.min),
        enlemler.reduce(math.max),
        boylamlar.reduce(math.max),
      );
    }(),
];

/// Telefonda Mapbox'ın kendi çevrimdışı deposu.
class MapboxCevrimdisiHarita implements CevrimdisiHarita {
  mb.TileStore? _depo;
  mb.OfflineManager? _yonetici;

  /// Şehre göre süren indirme parçası; iptal onu durdurur.
  final _suren = <String, mb.Cancelable>{};
  final _iptalEdilen = <String>{};

  Future<mb.TileStore> _tileStore() async =>
      _depo ??= await mb.TileStore.createDefault();

  static String _genel(String id) => 'mola-$id-genel';
  static String _ayrinti(String id) => 'mola-$id-ayrinti';

  @override
  Future<CevrimdisiDurum> durum(String sehirId) async {
    try {
      final depo = await _tileStore();
      var bayt = 0;
      for (final ad in [_genel(sehirId), _ayrinti(sehirId)]) {
        final r = await depo.tileRegion(ad);
        if (r.requiredResourceCount == 0 ||
            r.completedResourceCount < r.requiredResourceCount) {
          return const CevrimdisiDurum();
        }
        bayt += r.completedResourceSize;
      }
      return CevrimdisiDurum(indirildi: true, bayt: bayt);
    } catch (_) {
      return const CevrimdisiDurum();
    }
  }

  @override
  Stream<double> indir(String sehirId, List<LatLng> yerler) {
    final akis = StreamController<double>();
    _iptalEdilen.remove(sehirId);
    Future<T> parca<T>(mb.CancelableFuture<T> f) {
      _suren[sehirId] = f;
      return f;
    }

    Future<void> calis() async {
      try {
        if (yerler.isEmpty) throw StateError('İndirilecek yer yok');
        final yonetici = _yonetici ??= await mb.OfflineManager.create();
        final depo = await _tileStore();
        akis.add(0.01);
        await parca(
          yonetici.loadStylePack(
            mb.MapboxStyles.STANDARD,
            mb.StylePackLoadOptions(
              glyphsRasterizationMode:
                  mb.GlyphsRasterizationMode.IDEOGRAPHS_RASTERIZED_LOCALLY,
              acceptExpired: false,
            ),
            (p) => akis.add(
              0.1 * _oran(p.completedResourceCount, p.requiredResourceCount),
            ),
          ),
        );
        if (_iptalEdilen.contains(sehirId)) throw const _Iptal();
        mb.TileRegionLoadOptions secenek(
          Map<String, Object> alan,
          int enAz,
          int enCok,
        ) => mb.TileRegionLoadOptions(
          geometry: alan,
          descriptorsOptions: [
            mb.TilesetDescriptorOptions(
              styleURI: mb.MapboxStyles.STANDARD,
              minZoom: enAz,
              maxZoom: enCok,
              // Yürüyen öncelikli yollar ayrı bir sokak katmanından gelir.
              tilesets: ['mapbox://mapbox.mapbox-streets-v8'],
            ),
          ],
          acceptExpired: true,
          networkRestriction: mb.NetworkRestriction.NONE,
        );
        final genelUst = cevrimdisiGenelSiniri(yerler);
        await parca(
          depo.loadTileRegion(
            _genel(sehirId),
            secenek(cevrimdisiCercevesi(yerler), 8, genelUst),
            (p) => akis.add(
              0.1 +
                  0.2 *
                      _oran(p.completedResourceCount, p.requiredResourceCount),
            ),
          ),
        );
        if (_iptalEdilen.contains(sehirId)) throw const _Iptal();
        await parca(
          depo.loadTileRegion(
            _ayrinti(sehirId),
            secenek(
              cevrimdisiAlani(yerler),
              genelUst + 1,
              cevrimdisiAyrintiSiniri(yerler),
            ),
            (p) => akis.add(
              0.3 +
                  0.7 *
                      _oran(p.completedResourceCount, p.requiredResourceCount),
            ),
          ),
        );
        akis.add(1);
      } catch (e, s) {
        // Yarım kalan parçalar silinir; sınır dolduysa da yer açılır.
        await sil(sehirId);
        if (!_iptalEdilen.contains(sehirId)) akis.addError(e, s);
      } finally {
        _suren.remove(sehirId);
        _iptalEdilen.remove(sehirId);
        await akis.close();
      }
    }

    unawaited(calis());
    return akis.stream;
  }

  static double _oran(int bitti, int gereken) =>
      gereken <= 0 ? 0 : (bitti / gereken).clamp(0, 1).toDouble();

  @override
  Future<void> iptal(String sehirId) async {
    final s = _suren[sehirId];
    if (s == null) return;
    _iptalEdilen.add(sehirId);
    s.cancel();
  }

  @override
  Future<void> sil(String sehirId) async {
    final depo = await _tileStore();
    for (final ad in [_genel(sehirId), _ayrinti(sehirId)]) {
      try {
        await depo.removeRegion(ad);
      } catch (_) {}
    }
  }
}

class _Iptal implements Exception {
  const _Iptal();
}
