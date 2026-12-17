import 'dart:async';

import 'package:latlong2/latlong.dart';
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
    final okunan = await _depo.oku();
    for (final s in okunan) {
      final p = s.split(':');
      if (p.length != 2) continue;
      final a = int.tryParse(p[0]), b = int.tryParse(p[1]);
      if (a != null && b != null) _kareler.add((a, b));
    }
    _yuklendi = true;
    _sisOnbellek = null;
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
    _yazmaZamanlayici?.cancel();
    _yazmaZamanlayici = Timer(const Duration(seconds: 5), kaydet);
    return true;
  }

  Future<void> kaydet() async {
    _yazmaZamanlayici?.cancel();
    await _depo.yaz([for (final (a, b) in _kareler) '$a:$b']);
  }

  /// Keşfedilmemiş her yeri örten sis: bütün dünya, keşfedilen bölgeler
  /// delik. Keşfedilen bölgenin içinde kalan keşfedilmemiş adacıklar sisin
  /// ayrı parçaları olur.
  String sisGeoJson() => _sisOnbellek ??= _sisUret();

  String _sisUret() {
    final halkalar = kesifSinirlari(_kareler);
    String halka(List<(int, int)> h) =>
        '[${[for (final (a, b) in h) '[${_boylam(b)},${_enlem(a)}]'].join(',')}]';
    // Mapbox halkaları dönüş yönüne göre ayırır: dünya halkası saat
    // yönünün tersine; keşif sınırları ters çevrilince keşfedilen yerler
    // saat yönünde (delik), içlerindeki adacıklar saat yönünün tersine
    // (yeni sis parçası) olur.
    final parcalar = <String>[
      '[[-180,-85],[180,-85],[180,85],[-180,85],[-180,-85]]',
      for (final h in halkalar) halka(h.reversed.toList()),
    ];
    return '{"type":"FeatureCollection","features":[{"type":"Feature",'
        '"properties":{},"geometry":{"type":"Polygon","coordinates":'
        '[${parcalar.join(',')}]}}]}';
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

/// Telefonun kendi hafızası; veri cihazdan çıkmaz.
class CihazKesifDeposu implements KesifDeposu {
  static const _anahtar = 'mola.kesif.kareler';

  @override
  Future<List<String>> oku() async =>
      (await SharedPreferences.getInstance()).getStringList(_anahtar) ??
      const [];

  @override
  Future<void> yaz(List<String> kareler) async =>
      (await SharedPreferences.getInstance()).setStringList(_anahtar, kareler);
}

/// Testler için bellekte duran depo.
class BellekKesifDeposu implements KesifDeposu {
  List<String> veri = [];

  @override
  Future<List<String>> oku() async => List.of(veri);

  @override
  Future<void> yaz(List<String> kareler) async => veri = List.of(kareler);
}
