import 'dart:async';

import 'package:flutter/foundation.dart';

import '../model/mekan.dart';
import '../servis/arka_muzik.dart';
import '../servis/ses_kontrol.dart';

/// Şu an dinlenen hikâye. Hikâye sayfasından çıkınca dinleme sürsün diye
/// oynatıcı sayfada değil burada durur (22 Aralık 2026, Müslüm: "kullanıcı
/// özellikle durdurmadığı sürece durmaması gerek"). Haritadaki çubuk,
/// bildirim ve kilit ekranı aynı oynatıcıyı yönetir.
class CalanHikaye extends ChangeNotifier {
  CalanHikaye({this.muzik});

  /// Anlatım çalarken arkada şehir müziği; testte boş bırakılabilir.
  ArkaMuzik? muzik;

  Mekan? _mekan;
  SesKontrol? _ses;
  VoidCallback? _bitince;
  bool _bittiBildirildi = false;

  Mekan? get mekan => _mekan;
  SesKontrol? get ses => _ses;

  /// Dinleme sürüyor ya da duraklatılmış: çubuk ve bildirim görünür.
  bool get etkin {
    final d = _ses?.durum;
    return d == SesDurumu.caliyor || d == SesDurumu.duraklatildi;
  }

  /// Bu yerin oynatıcısını verir. Aynı yer zaten açıksa onu verir; başka
  /// bir yer dinleniyorsa o durur, yerine bu geçer.
  SesKontrol al(
    Mekan m,
    SesKontrol Function(Mekan) kurucu, {
    VoidCallback? bitince,
  }) {
    final eski = _ses;
    if (eski != null && _mekan?.id == m.id) {
      if (bitince != null) _bitince = bitince;
      return eski;
    }
    _kapat();
    final yeni = kurucu(m);
    _mekan = m;
    _ses = yeni;
    _bitince = bitince;
    _bittiBildirildi = false;
    _sonDurum = null;
    yeni.addListener(_degisti);
    // Sayfa kurulurken çağrılır; dinleyenler kurulum bitince haber alır.
    _sonraHaberVer();
    return yeni;
  }

  SesDurumu? _sonDurum;

  void _degisti() {
    final s = _ses, m = _mekan;
    // Okunan cümle saniyede birkaç kez değişir; müzik yalnız durum
    // değişince (çalıyor, duraklatıldı, bitti) ayarlanır.
    if (s != null && m != null && s.durum != _sonDurum) {
      _sonDurum = s.durum;
      muzik?.durumDegisti(s.durum, m);
    }
    // Aynı hikâye yeniden çalınca bitişi yine haber verilir (ör. önce
    // uzakta, sonra yerinde dinlenince mühür kazanılsın).
    if (s?.durum == SesDurumu.caliyor) _bittiBildirildi = false;
    if (_ses?.durum == SesDurumu.bitti && !_bittiBildirildi) {
      _bittiBildirildi = true;
      _bitince?.call();
    }
    notifyListeners();
  }

  /// Sayfa kapanırken çağrılır: hiç başlatılmamış oynatıcı bırakılır,
  /// çalan ya da duraklatılmış olan sürer.
  void sayfaKapandi(SesKontrol s) {
    if (!identical(s, _ses)) return;
    final d = s.durum;
    if (d == SesDurumu.hazir || d == SesDurumu.hata || d == SesDurumu.bitti) {
      _kapat();
      // Sayfa kapanırken çağrılır; dinleyenler kapanış bitince haber alır.
      _sonraHaberVer();
    }
  }

  bool _haberBekliyor = false;

  void _sonraHaberVer() {
    if (_haberBekliyor) return;
    _haberBekliyor = true;
    scheduleMicrotask(() {
      _haberBekliyor = false;
      if (!_kapandi) notifyListeners();
    });
  }

  bool _kapandi = false;

  Future<void> degistir() async => _ses?.degistir();

  /// Dinlemeyi tamamen bitirir; çubuk ve bildirim kalkar.
  void durdur() {
    _kapat();
    notifyListeners();
  }

  void _kapat() {
    final s = _ses;
    if (s == null) return;
    s.removeListener(_degisti);
    s.dispose();
    muzik?.kapat();
    _ses = null;
    _mekan = null;
    _bitince = null;
  }

  @override
  void dispose() {
    _kapandi = true;
    _kapat();
    super.dispose();
  }
}

/// Uygulamanın tek dinleme yeri.
final calanHikaye = CalanHikaye(muzik: ArkaMuzik());
