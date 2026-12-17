import 'package:flutter_tts/flutter_tts.dart';

import '../dil.dart';

/// Yol tarifini sesli söyler.
abstract class Seslendirici {
  Future<void> soyle(String cumle);
  Future<void> sus();
}

/// Telefonun kendi sesiyle söyler; önceki cümle bitmeden yenisi gelirse
/// eskisi kesilir.
class CihazSeslendirici implements Seslendirici {
  final _tts = FlutterTts();
  bool _hazir = false;

  @override
  Future<void> soyle(String cumle) async {
    try {
      if (!_hazir) {
        await _tts.setLanguage(ingilizceMi ? 'en-US' : 'tr-TR');
        await _tts.setSpeechRate(0.5);
        _hazir = true;
      }
      await _tts.stop();
      await _tts.speak(cumle);
    } catch (_) {
      // Ses yoksa tarif ekranda yazılı olarak sürer.
    }
  }

  @override
  Future<void> sus() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
