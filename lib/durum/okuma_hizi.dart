import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Hikâyelerin cihaz sesiyle okunma hızı (Gemini raporu; Müslüm, 29 Aralık
/// 2026: "yapılması gereken her şeyi"). Telefonda saklanır.
enum OkumaHizi {
  yavas(0.35),
  normal(0.45),
  hizli(0.6);

  const OkumaHizi(this.oran);

  /// flutter_tts konuşma hızı (0-1), telefonda.
  final double oran;

  /// Tarayıcının sesinde 1 olağan hızdır; telefondaki 0,45 orada ağır
  /// çekim gibi okunurdu. Web'de oran ikiyle çarpılır.
  double get cihazOrani => kIsWeb ? oran * 2.1 : oran;
}

class OkumaHiziAyari extends ValueNotifier<OkumaHizi> {
  OkumaHiziAyari() : super(OkumaHizi.normal);

  static const _anahtar = 'mola.okuma_hizi';

  Future<void> yukle() async {
    try {
      final kayit = (await SharedPreferences.getInstance()).getString(_anahtar);
      value =
          OkumaHizi.values.where((h) => h.name == kayit).firstOrNull ??
          OkumaHizi.normal;
    } catch (_) {}
  }

  Future<void> sec(OkumaHizi h) async {
    value = h;
    try {
      await (await SharedPreferences.getInstance()).setString(_anahtar, h.name);
    } catch (_) {}
  }
}

final okumaHiziAyari = OkumaHiziAyari();
