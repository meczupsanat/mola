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
  }) : _foto = foto ?? FotoServisi.ortak,
       _istemci = istemci ?? http.Client(),
       _klasor = klasor ?? _varsayilanKlasor;

  /// Uygulama boyunca tek depo kullanılır.
  static final ortak = PinFotolari();

  final FotoServisi _foto;
  final http.Client _istemci;
  final Future<Directory?> Function() _klasor;

  final _resimler = <String, ui.Image>{};
  final _istenen = <String>{};
  final _sira = Queue<Mekan>();
  int _calisan = 0;
  static const _esZamanli = 3;

  /// Pinde çizilecek boyut (piksel). Telefon ekranında 2-3 kat çizildiği
  /// için küçük pin çapının birkaç katı alınır.
  static const boy = 160;

  ui.Image? resim(String id) => _resimler[id];

  /// Yerin pin fotoğrafını ister; hazır olunca dinleyenlere haber verir.
  void iste(Mekan m) {
    if (!_foto.varMi(m) || !_istenen.add(m.id)) return;
    _sira.add(m);
    _ilerle();
  }

  void _ilerle() {
    while (_calisan < _esZamanli && _sira.isNotEmpty) {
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
      final dosya = await _dosya(m.id);
      Uint8List? bayt;
      if (dosya != null && await dosya.exists()) {
        bayt = await dosya.readAsBytes();
      }
      if (bayt == null) {
        final f = await _foto.getir(m);
        if (f == null) return;
        final c = await _istemci
            .get(
              Uri.parse(kucukAdres(f.adres)),
              headers: {'User-Agent': wikimediaKimligi},
            )
            .timeout(const Duration(seconds: 15));
        if (c.statusCode != 200) {
          _istenen.remove(m.id);
          return;
        }
        bayt = c.bodyBytes;
        await dosya?.writeAsBytes(bayt, flush: true);
      }
      final kod = await ui.instantiateImageCodec(bayt, targetWidth: boy);
      final kare = await kod.getNextFrame();
      _resimler[m.id] = kare.image;
      notifyListeners();
    } catch (e) {
      debugPrint('Pin fotoğrafı alınamadı (${m.id}): $e');
      _istenen.remove(m.id);
    }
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
