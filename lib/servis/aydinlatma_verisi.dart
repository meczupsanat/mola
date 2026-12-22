import 'dart:convert';

import 'package:flutter/services.dart';

import 'guvenlik.dart';

/// Pilot şehirlerin sokak aydınlatma ızgaraları (OpenStreetMap). Uygulama
/// açıldıktan sonra arka planda bir kez yüklenir; yüklenmeden önce rota
/// kartında aydınlatma satırı çıkmaz.
class AydinlatmaVerisi {
  AydinlatmaVerisi([List<AydinlatmaIzgarasi>? hazir]) : izgaralar = hazir ?? [];

  static final ortak = AydinlatmaVerisi();

  /// Gaziantep'te OpenStreetMap'te aydınlatma kaydı neredeyse yok
  /// (23 Aralık 2026); orada satır çıkmaz.
  static const bolgeler = ['istanbul', 'mersin'];

  final List<AydinlatmaIzgarasi> izgaralar;
  bool _yuklendi = false;

  Future<void> yukle() async {
    if (_yuklendi) return;
    _yuklendi = true;
    for (final b in bolgeler) {
      try {
        final metin = await rootBundle.loadString('assets/aydinlatma/$b.json');
        izgaralar.add(
          AydinlatmaIzgarasi.json(jsonDecode(metin) as Map<String, dynamic>),
        );
      } catch (_) {
        // Dosya yoksa o şehirde aydınlatma satırı çıkmaz.
      }
    }
  }
}
