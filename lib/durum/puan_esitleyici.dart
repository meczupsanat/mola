import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../servis/sunucu.dart';
import 'puanlar.dart';

/// Telefonda kazanılan puanları sunucuya taşır.
///
/// - İlk bağlantıda telefonda o güne kadar biriken toplam bir kez
///   "aktarım" olarak gönderilir.
/// - Sonrasında her puan olayı sıraya girer; internet yoksa bekler, uygulama
///   kapansa da kaybolmaz.
/// - Yürüyüş olayları birleştirilip toplu gönderilir.
class PuanEsitleyici extends ChangeNotifier {
  PuanEsitleyici({
    required this.sunucu,
    required this.puanlar,
    EsitlemeDeposu? depo,
    this.yuruyusBekleme = const Duration(minutes: 2),
  }) : _depo = depo ?? BellekEsitlemeDeposu();

  final Sunucu sunucu;
  final Puanlar puanlar;
  final EsitlemeDeposu _depo;
  final Duration yuruyusBekleme;

  final List<Map<String, dynamic>> _bekleyen = [];
  bool _aktarildi = false;
  bool _basladi = false;
  bool _gonderiliyor = false;
  Timer? _zamanlayici;

  int? _sunucuToplami;

  /// Sunucudaki toplam; henüz bağlanılmadıysa null.
  int? get sunucuToplami => _sunucuToplami;
  int get bekleyenSayisi => _bekleyen.length;

  /// Puanlar yüklendikten sonra çağrılır.
  Future<void> baslat() async {
    if (_basladi) return;
    _basladi = true;
    final ham = await _depo.oku();
    if (ham != null) {
      try {
        final j = jsonDecode(ham) as Map<String, dynamic>;
        _aktarildi = j['aktarildi'] == true;
        for (final b in (j['bekleyen'] as List?) ?? const []) {
          _bekleyen.add(Map<String, dynamic>.from(b as Map));
        }
      } catch (_) {}
    }
    puanlar.olaylar = _olay;
    await gonder();
  }

  void _olay(PuanOlayi o) {
    // Aktarımdan önceki puanlar zaten aktarılacak toplamın içinde.
    if (!_aktarildi) return;
    final tur = switch (o.tur) {
      PuanTuru.yuruyus => 'yuruyus',
      PuanTuru.ugrama => 'ugrama',
      PuanTuru.kalkis => 'kalkis',
      PuanTuru.hizliKalkis => 'hizli_kalkis',
      PuanTuru.kesif => 'kesif',
      PuanTuru.damgaSeti => 'damga_seti',
      PuanTuru.oneri => null,
    };
    if (tur == null) return;
    if (tur == 'yuruyus') {
      final son = _bekleyen.lastOrNull;
      if (son != null && son['tur'] == 'yuruyus') {
        son['metre'] = (son['metre'] as num) + (o.metre ?? 0);
      } else {
        _bekleyen.add({'tur': tur, 'metre': o.metre ?? 0});
      }
      _kaydet();
      _zamanlayici ??= Timer(yuruyusBekleme, () {
        _zamanlayici = null;
        gonder();
      });
      return;
    }
    _bekleyen.add({
      'tur': tur,
      'mekan': ?o.mekanId,
      if (tur == 'kalkis') 'puan': o.puan,
    });
    _kaydet();
    gonder();
  }

  /// Bekleyenleri gönderir; bağlantı yoksa sonraki olayda yeniden dener.
  Future<void> gonder() async {
    if (_gonderiliyor) return;
    _gonderiliyor = true;
    try {
      if (!await sunucu.hazirla()) return;
      if (!_aktarildi) {
        _sunucuToplami = await sunucu.puanEkle('aktarim', puan: puanlar.toplam);
        _aktarildi = true;
        await _kaydet();
      }
      while (_bekleyen.isNotEmpty) {
        final b = _bekleyen.first;
        _sunucuToplami = await sunucu.puanEkle(
          b['tur'] as String,
          mekanId: b['mekan'] as String?,
          metre: (b['metre'] as num?)?.toDouble(),
          puan: (b['puan'] as num?)?.toInt(),
        );
        _bekleyen.removeAt(0);
        await _kaydet();
      }
      _sunucuToplami ??= await sunucu.toplam();
    } on SunucuHatasi catch (h) {
      // Sunucunun reddettiği olay (ör. bilinmeyen tür) sırayı kilitlemesin.
      if (h.durum >= 400 && h.durum < 500 && h.durum != 401) {
        if (_bekleyen.isNotEmpty) _bekleyen.removeAt(0);
        await _kaydet();
      }
    } catch (_) {
      // İnternet yok; olaylar sırada bekler.
    } finally {
      _gonderiliyor = false;
      notifyListeners();
    }
  }

  /// "Verilerimi sil" sonrası: bekleyen olaylar atılır; yeni hesap sıfırdan
  /// başlar.
  Future<void> sifirla() async {
    _zamanlayici?.cancel();
    _zamanlayici = null;
    _bekleyen.clear();
    _aktarildi = false;
    _sunucuToplami = null;
    await _kaydet();
    notifyListeners();
  }

  Future<void> _kaydet() =>
      _depo.yaz(jsonEncode({'aktarildi': _aktarildi, 'bekleyen': _bekleyen}));

  @override
  void dispose() {
    _zamanlayici?.cancel();
    if (puanlar.olaylar == _olay) puanlar.olaylar = null;
    super.dispose();
  }
}

abstract class EsitlemeDeposu {
  Future<String?> oku();
  Future<void> yaz(String veri);
}

class CihazEsitlemeDeposu implements EsitlemeDeposu {
  static const _anahtar = 'mola.puan.esitleme';

  @override
  Future<String?> oku() async =>
      (await SharedPreferences.getInstance()).getString(_anahtar);

  @override
  Future<void> yaz(String veri) async =>
      (await SharedPreferences.getInstance()).setString(_anahtar, veri);
}

class BellekEsitlemeDeposu implements EsitlemeDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String v) async => veri = v;
}
