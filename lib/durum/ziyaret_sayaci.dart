import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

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

  /// Her yerde en son bulunulan an; değerlendirme 7 gün içindeki ziyaret
  /// ister (elle "Uğradım" yetmez). Telefonda saklanır.
  final Map<String, DateTime> _son = {};
  static const _anahtar = 'mola.ziyaret.son';

  /// Değerlendirme için ziyaretin geçerli kaldığı süre (sunucuyla aynı).
  static const gecerlilik = Duration(days: 7);

  Future<void> yukle() async {
    try {
      final j = (await SharedPreferences.getInstance()).getString(_anahtar);
      if (j == null) return;
      final m = jsonDecode(j);
      if (m is! Map) return;
      for (final e in m.entries) {
        final t = DateTime.tryParse('${e.value}');
        if (t != null) _son.putIfAbsent('${e.key}', () => t);
      }
    } catch (_) {}
  }

  Future<void> _kaydet(DateTime simdi) async {
    _son.removeWhere((_, t) => simdi.difference(t) > gecerlilik);
    try {
      await (await SharedPreferences.getInstance()).setString(
        _anahtar,
        jsonEncode({
          for (final e in _son.entries) e.key: e.value.toIso8601String(),
        }),
      );
    } catch (_) {}
  }

  /// Son 7 günde bu yerde bulunuldu mu.
  bool yakindaBulunulduMu(String mekanId, DateTime simdi) {
    final t = _son[mekanId];
    return t != null && simdi.difference(t) <= gecerlilik;
  }

  /// "Verilerimi sil"den sonra: yeni hesap bugünkü ziyaretleri yeniden
  /// bildirsin (değerlendirme ziyaret ister).
  void temizle() {
    _son.clear();
    unawaited(_kaydet(DateTime.now()));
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
    _son[mekanId] = simdi;
    unawaited(_kaydet(simdi));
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
