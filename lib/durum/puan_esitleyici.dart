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
    DateTime Function()? saat,
  }) : _depo = depo ?? BellekEsitlemeDeposu(),
       _saat = saat ?? DateTime.now;

  final Sunucu sunucu;
  final Puanlar puanlar;
  final EsitlemeDeposu _depo;
  final Duration yuruyusBekleme;
  final DateTime Function() _saat;

  /// Sunucu tek yürüyüş paketinde en çok bu kadar metre sayar; fazlası
  /// yeni pakete geçer, kesilmez.
  static const paketMetre = 5000.0;

  /// Sunucu iki kalkış arasında en az bu kadar süre ister; çevrimdışı biriken
  /// kalkışlar bu aralıkla gönderilir ki reddedilmesin.
  static const kalkisAraligi = Duration(minutes: 20);

  final List<Map<String, dynamic>> _bekleyen = [];
  bool _aktarildi = false;
  bool _basladi = false;
  bool _gonderiliyor = false;
  Timer? _zamanlayici;
  Timer? _kalkisZamanlayici;

  /// Şu an sunucuya giden olay; üstüne yeni metre eklenmez.
  Map<String, dynamic>? _ucusta;

  /// Aktarım isteği yoldayken gelen olaylar; aktarım başarısız olursa
  /// atılır, çünkü bir sonraki aktarımın toplamına zaten girerler.
  bool _aktarimUcusta = false;
  final List<Map<String, dynamic>> _aktarimdaGelen = [];

  DateTime? _sonKalkis;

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
        _sonKalkis = DateTime.tryParse(j['sonKalkis'] as String? ?? '');
        for (final b in (j['bekleyen'] as List?) ?? const []) {
          _bekleyen.add(Map<String, dynamic>.from(b as Map));
        }
      } catch (_) {}
    }
    puanlar.olaylar = _olay;
    await gonder();
  }

  void _olay(PuanOlayi o) {
    // Aktarımdan önceki puanlar zaten aktarılacak toplamın içinde. Aktarım
    // yoldayken gelenler o toplamda yok; sıraya girer.
    if (!_aktarildi && !_aktarimUcusta) return;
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
      var kalan = (o.metre ?? 0).toDouble();
      final son = _bekleyen.lastOrNull;
      // Yoldaki pakete eklenmez: gönderim bitince silinir, eklenen kaybolur.
      if (son != null &&
          son['tur'] == 'yuruyus' &&
          !identical(son, _ucusta) &&
          (son['metre'] as num) < paketMetre) {
        final bos = paketMetre - (son['metre'] as num);
        final eklenen = kalan < bos ? kalan : bos;
        son['metre'] = (son['metre'] as num) + eklenen;
        kalan -= eklenen;
      }
      while (kalan > 0) {
        final parca = kalan < paketMetre ? kalan : paketMetre;
        _ekle({'tur': tur, 'metre': parca});
        kalan -= parca;
      }
      _kaydet();
      _zamanlayici ??= Timer(yuruyusBekleme, () {
        _zamanlayici = null;
        gonder();
      });
      return;
    }
    _ekle({
      'tur': tur,
      'mekan': ?o.mekanId,
      if (tur == 'kalkis') 'puan': o.puan,
    });
    _kaydet();
    gonder();
  }

  void _ekle(Map<String, dynamic> b) {
    _bekleyen.add(b);
    if (_aktarimUcusta) _aktarimdaGelen.add(b);
  }

  void _sil(Map<String, dynamic>? b) =>
      _bekleyen.removeWhere((e) => identical(e, b));

  /// Bekleyenleri gönderir; bağlantı yoksa sonraki olayda yeniden dener.
  Future<void> gonder() async {
    if (_gonderiliyor) return;
    _gonderiliyor = true;
    try {
      if (!await sunucu.hazirla()) return;
      if (!_aktarildi) {
        final toplam = puanlar.toplam;
        _aktarimUcusta = true;
        try {
          _sunucuToplami = await sunucu.puanEkle('aktarim', puan: toplam);
          _aktarildi = true;
        } catch (_) {
          // Aktarım olmadı: yolda gelenler bir sonraki toplama girecek.
          for (final b in _aktarimdaGelen) {
            _sil(b);
          }
          rethrow;
        } finally {
          _aktarimUcusta = false;
          _aktarimdaGelen.clear();
        }
        await _kaydet();
      }
      var i = 0;
      Duration? kalkisBekle;
      while (i < _bekleyen.length) {
        final b = _bekleyen[i];
        final tur = b['tur'] as String;
        final son = _sonKalkis;
        if (tur == 'kalkis' && son != null) {
          final gecen = _saat().difference(son);
          if (gecen < kalkisAraligi) {
            kalkisBekle ??= kalkisAraligi - gecen;
            i++;
            continue;
          }
        }
        // Hızlı kalkış puanı sunucuda kalkış sayısına bağlı; bekleyen
        // kalkıştan önce gitmez.
        if (tur == 'hizli_kalkis' && kalkisBekle != null) {
          i++;
          continue;
        }
        _ucusta = b;
        _sunucuToplami = await sunucu.puanEkle(
          tur,
          mekanId: b['mekan'] as String?,
          metre: (b['metre'] as num?)?.toDouble(),
          puan: (b['puan'] as num?)?.toInt(),
        );
        _ucusta = null;
        if (tur == 'kalkis') _sonKalkis = _saat();
        _sil(b);
        await _kaydet();
      }
      if (kalkisBekle != null) {
        _kalkisZamanlayici?.cancel();
        _kalkisZamanlayici = Timer(kalkisBekle, gonder);
      }
      _sunucuToplami ??= await sunucu.toplam();
    } on SunucuHatasi catch (h) {
      // Sunucunun reddettiği olay (ör. bilinmeyen tür) sırayı kilitlemesin.
      if (h.durum >= 400 && h.durum < 500 && h.durum != 401) {
        _sil(_ucusta);
        await _kaydet();
      }
    } catch (_) {
      // İnternet yok; olaylar sırada bekler.
    } finally {
      _ucusta = null;
      _gonderiliyor = false;
      notifyListeners();
    }
  }

  /// "Verilerimi sil" sonrası: bekleyen olaylar atılır; yeni hesap sıfırdan
  /// başlar.
  Future<void> sifirla() async {
    _zamanlayici?.cancel();
    _zamanlayici = null;
    _kalkisZamanlayici?.cancel();
    _kalkisZamanlayici = null;
    _sonKalkis = null;
    _bekleyen.clear();
    _aktarildi = false;
    _sunucuToplami = null;
    await _kaydet();
    notifyListeners();
  }

  Future<void> _kaydet() => _depo.yaz(
    jsonEncode({
      'aktarildi': _aktarildi,
      'bekleyen': _bekleyen,
      'sonKalkis': ?_sonKalkis?.toIso8601String(),
    }),
  );

  @override
  void dispose() {
    _zamanlayici?.cancel();
    _kalkisZamanlayici?.cancel();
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
