import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../model/mekan.dart';
import 'foto_servisi.dart';

/// Pinlerde görünen küçük fotoğraflar.
///
/// Fotoğraf [FotoServisi]'nin doğruladığı Commons görselidir; pin için
/// küçük hâli indirilir, telefonda saklanır ve bir sonraki açılışta
/// internetsiz gelir. İşletmelerin fotoğrafı yoktur; onların pini
/// simgeli kalır. Fotoğrafı olmayan ya da indirilemeyen yer de simgeli
/// görünür.
class PinFotolari extends ChangeNotifier {
  PinFotolari({
    FotoServisi? foto,
    http.Client? istemci,
    Future<Directory?> Function()? klasor,
    DateTime Function()? saat,
  }) : _foto = foto ?? FotoServisi.ortak,
       _istemci = istemci ?? http.Client(),
       _klasor = klasor ?? _varsayilanKlasor,
       _saat = saat ?? DateTime.now;

  /// Uygulama boyunca tek depo kullanılır.
  static final ortak = PinFotolari();

  final FotoServisi _foto;
  final http.Client _istemci;
  final Future<Directory?> Function() _klasor;

  final _resimler = <String, ui.Image>{};

  /// Bellekte tutulan en çok pin fotoğrafı.
  static const enFazlaResim = 150;
  final _istenen = <String>{};

  /// Alınamayan fotoğraf bir süre beklenip yeniden denenir (Wikimedia çok
  /// istekte geçici olarak geri çevirir; tablette aynı anda daha çok pin
  /// göründüğü için bu daha sık olur).
  final _bekle = <String, DateTime>{};
  final _deneme = <String, int>{};
  final DateTime Function() _saat;
  final _sira = Queue<Mekan>();
  final _silinecek = <ui.Image>[];
  Timer? _temizlikZamanlayici;
  final _denemeZamanlayicilari = <Timer>{};
  bool _kapandi = false;
  int _calisan = 0;
  static const _esZamanli = 3;

  /// Pinde çizilecek boyut (piksel). Telefon ekranında 2-3 kat çizildiği
  /// için küçük pin çapının birkaç katı alınır.
  static const boy = 160;

  void _eskiyiBirak(ui.Image? img) {
    if (img == null) return;
    _silinecek.add(img);
    _temizlikZamanlayici ??= Timer(const Duration(seconds: 2), _temizle);
  }

  void _temizle() {
    _temizlikZamanlayici = null;
    for (final r in _silinecek) {
      r.dispose();
    }
    _silinecek.clear();
  }

  /// Testlerde ağ yerine hazır resim koyar.
  @visibleForTesting
  void koy(String id, ui.Image resim) => _resimler[id] = resim;

  /// Kullanılan resim [yenile] doğruysa sıranın sonuna geçer; en uzun süre
  /// kullanılmayan bırakılır.
  ui.Image? resim(String id, {bool yenile = true}) {
    if (!yenile) return _resimler[id];
    final r = _resimler.remove(id);
    if (r != null) _resimler[id] = r;
    return r;
  }

  /// Yerin pin fotoğrafını ister; hazır olunca dinleyenlere haber verir.
  void iste(Mekan m) {
    if (_kapandi || !_foto.varMi(m)) return;
    final bekle = _bekle[m.id];
    if (bekle != null && _saat().isBefore(bekle)) return;
    if (!_istenen.add(m.id)) return;
    while (_sira.length >= enFazlaResim) {
      final dusen = _sira.removeFirst();
      _istenen.remove(dusen.id);
    }
    _sira.add(m);
    _ilerle();
  }

  void _ilerle() {
    while (!_kapandi && _calisan < _esZamanli && _sira.isNotEmpty) {
      final m = _sira.removeFirst();
      _calisan++;
      _getir(m).whenComplete(() {
        _calisan--;
        _ilerle();
      });
    }
  }

  Future<void> _getir(Mekan m) async {
    try {
      if (_kapandi) return;
      final dosya = await _dosya(m.id);
      if (_kapandi) return;
      Uint8List? bayt;
      if (dosya != null && await dosya.exists()) {
        bayt = await dosya.readAsBytes();
      }
      if (_kapandi) return;
      if (bayt == null) {
        final f = await _foto.getir(m);
        if (_kapandi) return;
        if (f == null) {
          _sonraDene(m.id);
          return;
        }
        final c = await _istemci
            .get(
              Uri.parse(kucukAdres(f.adres)),
              headers: {'User-Agent': wikimediaKimligi},
            )
            .timeout(const Duration(seconds: 15));
        if (_kapandi) return;
        if (c.statusCode != 200) {
          _sonraDene(m.id);
          return;
        }
        bayt = c.bodyBytes;
        await dosya?.writeAsBytes(bayt, flush: true);
        if (_kapandi) return;
      }
      final kod = await ui.instantiateImageCodec(bayt, targetWidth: boy);
      final kare = await kod.getNextFrame();
      kod.dispose();
      if (_kapandi) {
        kare.image.dispose();
        return;
      }
      _eskiyiBirak(_resimler.remove(m.id));
      _resimler[m.id] = kare.image;
      // Bellekte en çok [enFazlaResim] pin fotoğrafı; en eskisi bırakılır,
      // gerekince dosyadan yeniden okunur.
      while (_resimler.length > enFazlaResim) {
        final eski = _resimler.keys.first;
        _eskiyiBirak(_resimler.remove(eski));
        // Yeniden gerekince istenebilsin.
        _istenen.remove(eski);
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Pin fotoğrafı alınamadı (${m.id}): $e');
      _sonraDene(m.id);
    }
  }

  /// 30 sn, 1 dk, 2 dk ... en çok 10 dk sonra yeniden dener. Gerçekten
  /// fotoğrafı olmayan yer için foto servisi cevabı saklar; yeniden deneme
  /// ağa gitmez.
  void _sonraDene(String id) {
    if (_kapandi) return;
    _istenen.remove(id);
    final n = (_deneme[id] ?? 0) + 1;
    _deneme[id] = n;
    final sn = (30 * (1 << (n - 1).clamp(0, 5))).clamp(30, 600);
    _bekle[id] = _saat().add(Duration(seconds: sn));
    // Süre dolunca harita yeniden çizilir, pin fotoğrafı yeniden istenir.
    late final Timer z;
    z = Timer(Duration(seconds: sn), () {
      _denemeZamanlayicilari.remove(z);
      if (!_kapandi) notifyListeners();
    });
    _denemeZamanlayicilari.add(z);
  }

  @override
  void dispose() {
    _kapandi = true;
    _temizlikZamanlayici?.cancel();
    _temizlikZamanlayici = null;
    for (final z in _denemeZamanlayicilari) {
      z.cancel();
    }
    _denemeZamanlayicilari.clear();
    for (final r in _resimler.values) {
      r.dispose();
    }
    _resimler.clear();
    for (final r in _silinecek) {
      r.dispose();
    }
    _silinecek.clear();
    _sira.clear();
    _istenen.clear();
    super.dispose();
  }

  Future<File?> _dosya(String id) async {
    if (kIsWeb) return null;
    try {
      final k = await _klasor();
      if (k == null) return null;
      final d = Directory('${k.path}/pin_foto');
      if (!await d.exists()) await d.create(recursive: true);
      final ad = id.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
      return File('${d.path}/$ad.jpg');
    } catch (_) {
      return null;
    }
  }

  static Future<Directory?> _varsayilanKlasor() async {
    try {
      return await getApplicationCacheDirectory();
    } catch (_) {
      return null;
    }
  }
}

/// Commons'ın 900 piksellik küçük resim adresini pin için 250 piksellik
/// hâline çevirir. Adres bu biçimde değilse olduğu gibi döner.
String kucukAdres(String adres) => adres.split('?').first.replaceFirstMapped(
  RegExp(r'/(\d+)px-([^/]+)$'),
  (m) {
    final px = int.tryParse(m[1]!) ?? 0;
    return px > 250 ? '/250px-${m[2]}' : m[0]!;
  },
);
