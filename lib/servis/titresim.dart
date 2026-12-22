import 'package:flutter/services.dart';

/// Yol tarifinde sesin yanında titreşim: dönüşte iki kısa, varışta üç
/// uzun vuruş. Telefon titreşimi desteklemiyorsa sessizce geçer.
Future<void> titresim({bool ikiKez = false, bool uzun = false}) async {
  final kez = uzun ? 3 : (ikiKez ? 2 : 1);
  for (var i = 0; i < kez; i++) {
    if (i > 0) await Future<void>.delayed(const Duration(milliseconds: 180));
    try {
      await (uzun ? HapticFeedback.vibrate() : HapticFeedback.heavyImpact());
    } catch (_) {}
  }
}
