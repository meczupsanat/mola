import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../servis/sunucu.dart';

/// Bir yeri kaç kişinin sevdiği. Kalbe dokununca sunucuya adsız yazılır;
/// internet yoksa sırada bekler, sonraki dokunuşta ya da açılışta gider.
/// Bu sürümden önce sevilen yerler gönderilmez: o zaman "yalnız telefonda
/// durur" denmişti.
class SevgiDeposu {
  SevgiDeposu(
    this.sunucu, {
    DateTime Function()? saat,
    this.onbellekSuresi = const Duration(minutes: 10),
  }) : _saat = saat ?? DateTime.now;

  final Sunucu sunucu;
  final Duration onbellekSuresi;
  final DateTime Function() _saat;

  static const _anahtar = 'mola.sevgi.bekleyen';

  /// Gönderilmeyi bekleyenler: yer -> sevildi mi. Aynı yere yeniden
  /// dokunulursa yalnız son hâli gider.
  final Map<String, bool> _bekleyen = {};
  final Map<String, (DateTime, int)> _sayilar = {};
  Future<void>? _gonderiliyor;
  int _surum = 0;

  /// Bir sayı değişince artar; yer sayfası yeniden okur.
  final degisti = ValueNotifier<int>(0);

  Future<void> yukle() async {
    try {
      final j = (await SharedPreferences.getInstance()).getString(_anahtar);
      final m = j == null ? null : jsonDecode(j);
      if (m is Map) {
        for (final e in m.entries) {
          if (e.value is bool) {
            _bekleyen.putIfAbsent('${e.key}', () => e.value as bool);
          }
        }
      }
    } catch (_) {}
    await gonder();
  }

  Future<void> _kaydet() async {
    try {
      final t = await SharedPreferences.getInstance();
      if (_bekleyen.isEmpty) {
        await t.remove(_anahtar);
      } else {
        await t.setString(_anahtar, jsonEncode(_bekleyen));
      }
    } catch (_) {}
  }

  /// Kalbe dokunuldu. Bilinen sayı hemen güncellenir, sunucu sonra düzeltir.
  void degistir(String mekanId, bool sev) {
    _bekleyen[mekanId] = sev;
    if (_sayilar[mekanId] case final s?) {
      final n = s.$2 + (sev ? 1 : -1);
      _sayilar[mekanId] = (s.$1, n < 0 ? 0 : n);
      degisti.value++;
    }
    unawaited(_kaydet());
    unawaited(gonder());
  }

  Future<void> gonder() =>
      _gonderiliyor ??= _gonder().whenComplete(() => _gonderiliyor = null);

  Future<void> _gonder() async {
    while (_bekleyen.isNotEmpty) {
      final surum = _surum;
      final MapEntry(key: id, value: sev) = _bekleyen.entries.first;
      int? n;
      try {
        n = await sunucu.yeriSev(id, sev);
      } on SunucuHatasi catch (h) {
        // Sunucu bu kaydı kabul etmiyorsa sırayı tıkamasın.
        if (h.durum < 400 ||
            h.durum >= 500 ||
            h.durum == 401 ||
            h.durum == 429) {
          return;
        }
      } catch (_) {
        return;
      }
      if (surum != _surum) return;
      if (_bekleyen[id] != sev) continue;
      _bekleyen.remove(id);
      await _kaydet();
      if (n != null) {
        _sayilar[id] = (_saat(), n);
        degisti.value++;
      }
    }
  }

  /// Seven kişi sayısı; sorulamazsa eldeki sayı, o da yoksa 0.
  Future<int> sayi(String mekanId) async {
    final son = _sayilar[mekanId];
    if (son != null && _saat().difference(son.$1) < onbellekSuresi) {
      return son.$2;
    }
    try {
      final n = await sunucu.yerSevenSayisi(mekanId);
      // Sorarken kalbe dokunulduysa gönderim kendi sayısını yazar.
      if (!_bekleyen.containsKey(mekanId)) _sayilar[mekanId] = (_saat(), n);
      return n;
    } catch (_) {
      return son?.$2 ?? 0;
    }
  }

  /// "Verilerimi sil"den sonra bekleyenler yeni hesaba yazılmasın.
  Future<void> temizle() async {
    _surum++;
    _bekleyen.clear();
    _sayilar.clear();
    degisti.value++;
    await _kaydet();
  }
}

/// Uygulamanın deposu; sunucu yoksa null.
SevgiDeposu? sevgiDeposu;
