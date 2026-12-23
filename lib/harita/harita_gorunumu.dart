import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Haritanın görünümü: Mapbox'ın hazır Standard görünümü ya da MOLA'nın
/// açık standartta yazılmış kendi görünümü (deneme). Menüden seçilir,
/// telefonda kalır. Müslüm, 23 Aralık 2026: bugünkü harita kalsın, yeni
/// görünüm yanında deneme olarak gelsin.
class HaritaGorunumuAyari extends ValueNotifier<bool> {
  HaritaGorunumuAyari([super.value = false]);

  static const _anahtar = 'mola.harita.molaGorunumu';

  /// `true` ise MOLA görünümü açık.
  bool get molaMi => value;

  Future<void> yukle() async {
    try {
      value =
          (await SharedPreferences.getInstance()).getBool(_anahtar) ?? false;
    } catch (_) {}
  }

  Future<void> sec(bool mola, {bool kaydet = true}) async {
    value = mola;
    if (!kaydet) return;
    try {
      await (await SharedPreferences.getInstance()).setBool(_anahtar, mola);
    } catch (_) {}
  }
}

final haritaGorunumuAyari = HaritaGorunumuAyari();
