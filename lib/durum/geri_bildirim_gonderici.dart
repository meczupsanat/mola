import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../servis/sunucu.dart';
import 'test_notlari.dart';

/// Eksik yer ve yer hakkındaki bildirimleri sunucuya taşır. İnternet
/// yoksa sıraya alır, sonraki bildirimde ya da açılışta yeniden dener.
class GeriBildirimGonderici {
  GeriBildirimGonderici({
    required this.sunucu,
    required this.notlar,
    SiraDeposu? depo,
  }) : _depo = depo ?? CihazSiraDeposu();

  final Sunucu sunucu;
  final TestNotlari notlar;
  final SiraDeposu _depo;
  final List<Map<String, dynamic>> _sira = [];
  bool _gonderiliyor = false;

  int get bekleyenSayisi => _sira.length;

  Future<void> baslat() async {
    final ham = await _depo.oku();
    if (ham != null) {
      try {
        for (final b in jsonDecode(ham) as List) {
          _sira.add(Map<String, dynamic>.from(b as Map));
        }
      } catch (_) {}
    }
    notlar.gonderici = ekle;
    await gonder();
  }

  /// "Verilerimi sil" sonrası: gönderilmeyi bekleyen bildirimler atılır.
  Future<void> temizle() async {
    _sira.clear();
    await _depo.yaz(jsonEncode(_sira));
  }

  void ekle(GeriBildirim b) {
    _sira.add({
      ...b.json,
      if (b.fotograflar.isNotEmpty) ...{
        'fotolar': [for (final f in b.fotograflar.take(3)) base64Encode(f)],
        'fotoIzni': b.fotoIzni,
      },
    });
    _depo.yaz(jsonEncode(_sira));
    gonder();
  }

  Future<void> gonder() async {
    if (_gonderiliyor) return;
    _gonderiliyor = true;
    try {
      if (!await sunucu.hazirla()) return;
      while (_sira.isNotEmpty) {
        final b = _sira.first;
        // Fotoğraflar tek tek yüklenir; yüklenen sıradan çıkar ki internet
        // kesilirse yeniden yüklenmesin.
        final yuklenenler = [...?(b['yuklenenler'] as List?)?.cast<String>()];
        final bekleyen = [...?(b['fotolar'] as List?)?.cast<String>()];
        while (bekleyen.isNotEmpty) {
          try {
            yuklenenler.add(
              await sunucu.fotografYukle(base64Decode(bekleyen.first)),
            );
          } on SunucuHatasi catch (h) {
            // Sunucu fotoğrafı almadıysa (ör. günlük sınır) bildirimin
            // kendisi yine gider; tehlike ya da kapanma haberi kaybolmaz.
            if (h.durum < 400 || h.durum >= 500 || h.durum == 401) rethrow;
          }
          bekleyen.removeAt(0);
          b['fotolar'] = bekleyen;
          b['yuklenenler'] = yuklenenler;
          await _depo.yaz(jsonEncode(_sira));
        }
        await sunucu.geriBildirimGonder(
          tur: b['tur'] as String,
          mekanId: b['mekanId'] as String?,
          mekanAdi: b['mekanAdi'] as String?,
          enlem: (b['enlem'] as num?)?.toDouble(),
          boylam: (b['boylam'] as num?)?.toDouble(),
          not: '${b['not'] ?? ''}',
          fotograflar: yuklenenler,
          fotoIzni: b['fotoIzni'] == true,
        );
        _sira.removeAt(0);
        await _depo.yaz(jsonEncode(_sira));
      }
    } on SunucuHatasi catch (h) {
      // Sunucunun reddettiği bildirim sırayı kilitlemesin.
      if (h.durum >= 400 && h.durum < 500 && h.durum != 401) {
        if (_sira.isNotEmpty) _sira.removeAt(0);
        await _depo.yaz(jsonEncode(_sira));
      }
    } catch (_) {
      // İnternet yok; bildirimler sırada bekler.
    } finally {
      _gonderiliyor = false;
    }
  }
}

abstract class SiraDeposu {
  Future<String?> oku();
  Future<void> yaz(String veri);
}

/// Sıra uygulamanın kendi klasöründe bir dosyada durur: fotoğraflar
/// birkaç megabayt tutar, telefonun ayar dosyasına konmaz (Gemini raporu).
/// Eski sürümün ayarlardaki sırası ilk okumada dosyaya taşınır.
class CihazSiraDeposu implements SiraDeposu {
  static const _anahtar = 'mola.geri_bildirim.sira';

  Future<File?> _dosya() async {
    try {
      final k = await getApplicationSupportDirectory();
      return File('${k.path}/geri_bildirim_sirasi.json');
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String?> oku() async {
    final d = await _dosya();
    final t = await SharedPreferences.getInstance();
    final eski = t.getString(_anahtar);
    if (d == null) return eski;
    if (eski != null) {
      await d.writeAsString(eski, flush: true);
      await t.remove(_anahtar);
      return eski;
    }
    return await d.exists() ? d.readAsString() : null;
  }

  @override
  Future<void> yaz(String veri) async {
    final d = await _dosya();
    if (d == null) {
      await (await SharedPreferences.getInstance()).setString(_anahtar, veri);
      return;
    }
    // Önce yanına yazılır, sonra yerine konur: yarım dosya kalmaz.
    final gecici = File('${d.path}.yeni');
    await gecici.writeAsString(veri, flush: true);
    await gecici.rename(d.path);
  }
}

class BellekSiraDeposu implements SiraDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String v) async => veri = v;
}
