import 'dart:async';

import '../servis/sunucu.dart';

/// "Bugün buradaydılar": bir yerde durulduğunu sunucuya bir kez bildirir,
/// yerin bugünkü sayısını sorar. Sunucu yalnız 3 ve üzerini söyler.
class ZiyaretSayaci {
  ZiyaretSayaci(
    this.sunucu, {
    this.onbellekSuresi = const Duration(minutes: 10),
  });

  final Sunucu sunucu;
  final Duration onbellekSuresi;

  String? _gun;
  final Set<String> _bugunBildirilen = {};
  final Map<String, (DateTime, int)> _sayilar = {};

  /// "Verilerimi sil"den sonra: yeni hesap bugünkü ziyaretleri yeniden
  /// bildirsin (değerlendirme ziyaret ister).
  void temizle() {
    _gun = null;
    _bugunBildirilen.clear();
    _sayilar.clear();
  }

  static String _gunu(DateTime t) => '${t.year}-${t.month}-${t.day}';

  /// Bir yerde birkaç dakika durulunca çağrılır. Aynı gün aynı yer bir
  /// kez gönderilir; internet yoksa sessizce vazgeçer.
  void ugradi(String mekanId, DateTime simdi) {
    final g = _gunu(simdi);
    if (g != _gun) {
      _gun = g;
      _bugunBildirilen.clear();
      _sayilar.clear();
    }
    if (!_bugunBildirilen.add(mekanId)) return;
    _sayilar.remove(mekanId);
    unawaited(
      sunucu.ziyaretEt(mekanId).catchError((Object _) {
        _bugunBildirilen.remove(mekanId);
      }),
    );
  }

  /// Bugünkü sayı; 3'ten azsa ya da sorulamazsa 0.
  Future<int> bugun(String mekanId, DateTime simdi) async {
    final son = _sayilar[mekanId];
    if (son != null && simdi.difference(son.$1) < onbellekSuresi) {
      return son.$2;
    }
    try {
      final n = await sunucu.bugunBuradaydilar(mekanId);
      _sayilar[mekanId] = (simdi, n);
      return n;
    } catch (_) {
      return 0;
    }
  }
}

/// Uygulamanın tek sayacı; sunucu yoksa null.
ZiyaretSayaci? ziyaretSayaci;
