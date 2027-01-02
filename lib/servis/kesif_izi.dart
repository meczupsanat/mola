import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:latlong2/latlong.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'sis.dart';

/// Keşfettikçe açılan harita: kullanıcının yürüdüğü yerler.
///
/// Dünya yaklaşık 30 metrelik karelere bölünür. Gerçek konum her geldiğinde
/// bulunulan kare ve çevresindeki sekiz kare "keşfedildi" sayılır. Haritada
/// keşfedilmemiş her yer hafif bir sisin altında kalır; yürüdükçe sis açılır.
/// Açılan yerin kenarı yuvarlak ve yumuşaktır (bkz. sis.dart).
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

  /// Sis yalnız bakılan yerin çevresinde delinir: bir haritaya bu kadar kare
  /// (yaklaşık 3,6 km) her yöne yeter. Aylarca yürünen bir şehrin bütün izi
  /// her 30 metrede yeniden gönderilmez.
  static const _uzanim = 120;

  /// Bakılan yer bu kadar kare (1,8 km) değişmeden sis yeniden üretilmez.
  static const _blok = 60;

  (int, int)? _sisBlogu;

  /// Keşfedilmemiş her yeri örten sis: bütün dünya, keşfedilen bölgeler
  /// delik. Keşfedilen bölgenin içinde kalan keşfedilmemiş adacıklar sisin
  /// ayrı parçaları olur. Üst üste üç tabakadır; delikleri gitgide daralır,
  /// kenar yumuşak görünür.
  ///
  /// [merkez] haritada bakılan yerdir. Boşsa son sis kalır: uzaktan
  /// bakarken sis zaten görünmez.
  String sisGeoJson({LatLng? merkez}) {
    final once = _sisOnbellek;
    if (merkez == null) return once ?? _sisUret(const []);
    final (a, b) = kare(merkez);
    final blok = (a ~/ _blok, b ~/ _blok);
    if (once != null && blok == _sisBlogu) return once;
    _sisBlogu = blok;
    final oa = blok.$1 * _blok + _blok ~/ 2, ob = blok.$2 * _blok + _blok ~/ 2;
    return _sisOnbellek = _sisUret([
      for (final k in _kareler)
        if ((k.$1 - oa).abs() <= _uzanim && (k.$2 - ob).abs() <= _uzanim) k,
    ]);
  }

  static String _sisUret(List<(int, int)> kareler) {
    final ozellikler = [
      for (final t in sisTabakalari(kareler))
        '{"type":"Feature","properties":{},"geometry":'
            '{"type":"MultiPolygon","coordinates":${_cokgenler(t)}}}',
    ];
    return '{"type":"FeatureCollection","features":[${ozellikler.join(',')}]}';
  }

  static String _cokgenler(List<Egri> egriler) {
    String halka(Iterable<(double, double)> h) =>
        '[${[for (final (a, b) in h) '[${_boylam(b)},${_enlem(a)}]'].join(',')}]';
    // GeoJSON kuralı (RFC 7946): her çokgenin dışı saat yönünün tersine,
    // delikleri saat yönünde. Eğrilerde açık bölgenin dışı saat yönünün
    // tersine (artı alan), içindeki sisli ada saat yönünde (eksi) döner.
    final adalar = [
      for (final h in egriler)
        if (egriAlani(h) < 0) h,
    ];
    // Her açık bölge, onu içine alan en küçük adanın deliğidir; hiçbir
    // adanın içinde değilse dünya sisinin deliğidir.
    final delikler = <int, List<Egri>>{};
    for (final d in egriler) {
      if (egriAlani(d) <= 0) continue;
      var ev = -1;
      var evAlani = double.infinity;
      for (final (i, a) in adalar.indexed) {
        final alan = -egriAlani(a);
        if (alan < evAlani && egriIcindeMi(d.first, a)) {
          ev = i;
          evAlani = alan;
        }
      }
      delikler.putIfAbsent(ev, () => []).add(d);
    }
    String cokgen(String dis, int i) =>
        '[${[dis, for (final d in delikler[i] ?? const <Egri>[]) halka(d.reversed)].join(',')}]';
    return '[${[cokgen('[[-180,-85],[180,-85],[180,85],[-180,85],[-180,-85]]', -1), for (final (i, a) in adalar.indexed) cokgen(halka(a.reversed), i)].join(',')}]';
  }

  static String _enlem(double a) => (a * enlemAdimi).toStringAsFixed(6);
  static String _boylam(double b) => (b * boylamAdimi).toStringAsFixed(6);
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
