import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:latlong2/latlong.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keşfettikçe açılan harita: kullanıcının yürüdüğü yerler.
///
/// Dünya yaklaşık 30 metrelik karelere bölünür. Gerçek konum her geldiğinde
/// bulunulan kare ve çevresindeki sekiz kare "keşfedildi" sayılır. Haritada
/// keşfedilmemiş her yer hafif bir sisin altında kalır; yürüdükçe sis açılır.
/// Veri yalnızca telefonda tutulur.
class KesifIzi {
  KesifIzi({KesifDeposu? depo}) : _depo = depo ?? BellekKesifDeposu();

  final KesifDeposu _depo;
  final _kareler = <(int, int)>{};
  bool _yuklendi = false;
  String? _sisOnbellek;
  Timer? _yazmaZamanlayici;

  /// Kuzey-güney kare boyu (derece): ~30 m.
  static const enlemAdimi = 30 / 111320;

  /// Doğu-batı kare boyu (derece): 40° enleminde ~30 m. Türkiye'de kareler
  /// neredeyse kare kalır; kutuplara doğru daralır ama iş görür.
  static const boylamAdimi = 30 / (111320 * 0.766);

  /// Telefonda en çok tutulacak kare; aşılırsa en eskiler bırakılır.
  static const enCokKare = 40000;

  int get kareSayisi => _kareler.length;

  /// Kaydedilmiş keşifleri yükler.
  Future<void> yukle() async {
    if (_yuklendi) return;
    final simdiden = _kareler.isNotEmpty;
    List<String> okunan;
    try {
      okunan = await _depo.oku();
    } catch (_) {
      okunan = const [];
    }
    // Yükleme sürerken gelen konumlar eski keşiflerin üstüne eklenir.
    final once = {..._kareler};
    _kareler.clear();
    for (final s in okunan) {
      final p = s.split(':');
      if (p.length != 2) continue;
      final a = int.tryParse(p[0]), b = int.tryParse(p[1]);
      if (a != null && b != null) _kareler.add((a, b));
    }
    _kareler.addAll(once);
    _yuklendi = true;
    _sisOnbellek = null;
    if (simdiden) _yazmayiZamanla();
  }

  void _yazmayiZamanla() {
    _yazmaZamanlayici?.cancel();
    // Yürürken diske seyrek yazılır; uygulama arka plana geçerken de
    // ayrıca kaydedilir.
    _yazmaZamanlayici = Timer(const Duration(seconds: 30), kaydet);
  }

  static (int, int) kare(LatLng k) =>
      ((k.latitude / enlemAdimi).floor(), (k.longitude / boylamAdimi).floor());

  bool kesfedildiMi(LatLng k) => _kareler.contains(kare(k));

  /// Gerçek konum geldi. Yeni kare açıldıysa `true` döner.
  bool konum(LatLng k) {
    final (s, t) = kare(k);
    var yeni = false;
    for (var a = -1; a <= 1; a++) {
      for (var b = -1; b <= 1; b++) {
        if (_kareler.add((s + a, t + b))) yeni = true;
      }
    }
    if (!yeni) return false;
    while (_kareler.length > enCokKare) {
      _kareler.remove(_kareler.first);
    }
    _sisOnbellek = null;
    _yazmayiZamanla();
    return true;
  }

  Future<void> kaydet() async {
    _yazmaZamanlayici?.cancel();
    // Yükleme bitmeden yazılırsa eski keşifler silinirdi.
    if (!_yuklendi) return;
    try {
      await _depo.yaz([for (final (a, b) in _kareler) '$a:$b']);
    } catch (_) {
      // Yazılamazsa bir sonraki kayıtta yeniden denenir.
    }
  }

  /// Keşfedilmemiş her yeri örten sis: bütün dünya, keşfedilen bölgeler
  /// delik. Keşfedilen bölgenin içinde kalan keşfedilmemiş adacıklar sisin
  /// ayrı parçaları olur.
  String sisGeoJson() => _sisOnbellek ??= _sisUret();

  String _sisUret() {
    final halkalar = kesifSinirlari(_kareler);
    String halka(List<(int, int)> h) =>
        '[${[for (final (a, b) in h) '[${_boylam(b)},${_enlem(a)}]'].join(',')}]';
    // GeoJSON kuralı (RFC 7946): her çokgenin dışı saat yönünün tersine,
    // delikleri saat yönünde. Keşif sınırlarında keşfedilen bölgenin dışı
    // saat yönünün tersine (artı alan), içindeki keşfedilmemiş adacıklar
    // saat yönünde (eksi alan) döner.
    final disSinirlar = [
      for (final h in halkalar)
        if (halkaAlani(h) > 0) h,
    ];
    final adaciklar = [
      for (final h in halkalar)
        if (halkaAlani(h) < 0) h,
    ];
    // Her keşif bölgesi, onu içine alan en küçük adacığın deliğidir; hiçbir
    // adacığın içinde değilse dünya sisinin deliğidir.
    final delikler = <int, List<List<(int, int)>>>{};
    for (final d in disSinirlar) {
      final nokta = _icNokta(d);
      int? ev;
      var evAlani = double.infinity;
      for (final (i, a) in adaciklar.indexed) {
        final alan = -halkaAlani(a);
        if (alan < evAlani && _icinde(nokta, a)) {
          ev = i;
          evAlani = alan;
        }
      }
      delikler.putIfAbsent(ev ?? -1, () => []).add(d);
    }
    final cokgenler = <String>[
      [
        '[[-180,-85],[180,-85],[180,85],[-180,85],[-180,-85]]',
        for (final d in delikler[-1] ?? const <List<(int, int)>>[])
          halka(d.reversed.toList()),
      ].join(','),
      for (final (i, a) in adaciklar.indexed)
        [
          halka(a.reversed.toList()),
          for (final d in delikler[i] ?? const <List<(int, int)>>[])
            halka(d.reversed.toList()),
        ].join(','),
    ];
    return '{"type":"FeatureCollection","features":[{"type":"Feature",'
        '"properties":{},"geometry":{"type":"MultiPolygon","coordinates":'
        '[${[for (final c in cokgenler) '[$c]'].join(',')}]}}]}';
  }

  /// Halkanın ilk kenarının solundaki ilk karenin ortası: keşfedilen
  /// bölgenin içinde, hiçbir sınırın üstünde olmayan bir nokta.
  static (double, double) _icNokta(List<(int, int)> h) {
    final (a0, b0) = h[0];
    final (a1, b1) = h[1];
    final de = (a1 - a0).sign, db = (b1 - b0).sign;
    // Boylam x, enlem y; yön (db, de), sol (-de, db).
    return (a0 + de * 0.5 + db * 0.5, b0 + db * 0.5 - de * 0.5);
  }

  /// Işın yöntemi: nokta (enlem, boylam sırası) halkanın içinde mi?
  static bool _icinde((double, double) n, List<(int, int)> h) {
    final (y, x) = n;
    var ic = false;
    for (var i = 0, j = h.length - 1; i < h.length; j = i++) {
      final (yi, xi) = h[i];
      final (yj, xj) = h[j];
      if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
        ic = !ic;
      }
    }
    return ic;
  }

  static String _enlem(int a) => (a * enlemAdimi).toStringAsFixed(6);
  static String _boylam(int b) => (b * boylamAdimi).toStringAsFixed(6);
}

/// Karelerin birleşiminin sınırları: her biri kapalı bir halka, köşe
/// noktaları (enlem sırası, boylam sırası) olarak. Keşfedilen bölge hep
/// solda kalır; dış sınırlar saat yönünün tersine, içteki boşlukların
/// sınırları saat yönünde döner.
List<List<(int, int)>> kesifSinirlari(Set<(int, int)> kareler) {
  // Her karenin dört kenarı, kare solda kalacak yönde. İki keşfedilmiş
  // kare arasındaki kenar iki kez ters yönde gelir ve düşer.
  final kenarlar = <(int, int), List<(int, int)>>{};
  void ekle((int, int) bas, (int, int) son) =>
      kenarlar.putIfAbsent(bas, () => []).add(son);
  // Güney, doğu, kuzey ve batı kenarları.
  for (final (a, b) in kareler) {
    if (!kareler.contains((a - 1, b))) {
      ekle((a, b), (a, b + 1));
    }
    if (!kareler.contains((a, b + 1))) {
      ekle((a, b + 1), (a + 1, b + 1));
    }
    if (!kareler.contains((a + 1, b))) {
      ekle((a + 1, b + 1), (a + 1, b));
    }
    if (!kareler.contains((a, b - 1))) {
      ekle((a + 1, b), (a, b));
    }
  }
  final halkalar = <List<(int, int)>>[];
  while (kenarlar.isNotEmpty) {
    final bas = kenarlar.keys.first;
    final halka = <(int, int)>[bas];
    (int, int)? onceki;
    var kose = bas;
    // Her köşeye giren ve çıkan kenar sayısı eşittir; yürüyüş ancak
    // başladığı köşede tıkanır, yani halka hep kapanır.
    do {
      final sonraki = _al(kenarlar, kose, onceki);
      onceki = kose;
      kose = sonraki;
      halka.add(kose);
    } while (kose != bas);
    halkalar.add(_sadelestir(halka));
  }
  return halkalar;
}

/// Bir köşeden çıkan kenarı alır. İki kare yalnızca köşeden değiyorsa
/// köşeden iki kenar çıkar; sola en keskin dönen seçilir ki halkalar
/// birbirine dolanmasın.
(int, int) _al(
  Map<(int, int), List<(int, int)>> kenarlar,
  (int, int) kose,
  (int, int)? gelinen,
) {
  final secenekler = kenarlar[kose]!;
  var i = 0;
  if (secenekler.length > 1 && gelinen != null) {
    final gelisYonu = (kose.$1 - gelinen.$1, kose.$2 - gelinen.$2);
    // Sola dönüş: (enlem, boylam) düzleminde yön (dE, dB) için sol
    // (dB, -dE) değil; boylam x, enlem y olduğunda sol = (-dy, dx) yani
    // (dE', dB') = (dB, -dE).
    final sol = (gelisYonu.$2, -gelisYonu.$1);
    final s = secenekler.indexWhere(
      (h) => (h.$1 - kose.$1, h.$2 - kose.$2) == sol,
    );
    if (s >= 0) i = s;
  }
  final son = secenekler.removeAt(i);
  if (secenekler.isEmpty) kenarlar.remove(kose);
  return son;
}

/// Aynı doğru üzerindeki ara köşeleri atar.
List<(int, int)> _sadelestir(List<(int, int)> halka) {
  if (halka.length < 4) return halka;
  final acik = halka.sublist(0, halka.length - 1);
  final kalan = <(int, int)>[];
  for (var i = 0; i < acik.length; i++) {
    final o = acik[(i - 1 + acik.length) % acik.length];
    final s = acik[(i + 1) % acik.length];
    final k = acik[i];
    final ayniDogru =
        (k.$1 - o.$1) * (s.$2 - k.$2) == (k.$2 - o.$2) * (s.$1 - k.$1);
    if (!ayniDogru) kalan.add(k);
  }
  return [...kalan, kalan.first];
}

/// Halkanın işaretli alanı (boylam x, enlem y): artı ise saat yönünün tersi.
double halkaAlani(List<(int, int)> h) {
  var t = 0.0;
  for (var i = 0; i < h.length - 1; i++) {
    t += h[i].$2 * h[i + 1].$1 - h[i + 1].$2 * h[i].$1;
  }
  return t / 2;
}

/// Keşiflerin kaydedildiği yer.
abstract class KesifDeposu {
  Future<List<String>> oku();
  Future<void> yaz(List<String> kareler);
}

/// Telefonun kendi hafızası; veri cihazdan çıkmaz. Kareler uygulamanın
/// kendi klasöründe küçük bir dosyada durur (eski sürümlerin ayarlardaki
/// kaydı ilk okumada oraya taşınır); web'de tarayıcının ayarlarında.
class CihazKesifDeposu implements KesifDeposu {
  static const _anahtar = 'mola.kesif.kareler';

  Future<File?> _dosya() async {
    if (kIsWeb) return null;
    try {
      final k = await getApplicationSupportDirectory();
      return File('${k.path}/kesif_kareleri.txt');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<String>> oku() async {
    final t = await SharedPreferences.getInstance();
    final eski = t.getStringList(_anahtar);
    final d = await _dosya();
    if (d == null) return eski ?? const [];
    if (eski != null) {
      await _yaz(d, eski);
      await t.remove(_anahtar);
      return eski;
    }
    if (!await d.exists()) return const [];
    return (await d.readAsString())
        .split('\n')
        .where((s) => s.isNotEmpty)
        .toList();
  }

  @override
  Future<void> yaz(List<String> kareler) async {
    final d = await _dosya();
    if (d == null) {
      await (await SharedPreferences.getInstance()).setStringList(
        _anahtar,
        kareler,
      );
      return;
    }
    await _yaz(d, kareler);
  }

  /// Önce yanına yazılır, sonra yerine konur: yarım dosya kalmaz.
  static Future<void> _yaz(File d, List<String> kareler) async {
    final gecici = File('${d.path}.yeni');
    await gecici.writeAsString(kareler.join('\n'), flush: true);
    await gecici.rename(d.path);
  }
}

/// Testler için bellekte duran depo.
class BellekKesifDeposu implements KesifDeposu {
  List<String> veri = [];

  @override
  Future<List<String>> oku() async => List.of(veri);

  @override
  Future<void> yaz(List<String> kareler) async => veri = List.of(kareler);
}
