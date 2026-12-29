import 'package:flutter_tts/flutter_tts.dart';

import '../dil.dart';
import 'gercek_ses_kontrol.dart';

final _arapHarfi = RegExp(r'[\u0600-\u06FF]');

/// Cümleyi okuyacak sesin dili: Arapça harfli metin Arapça, değilse
/// uygulama diline göre İngilizce ya da Türkçe okunur.
String sesDili(String metin) {
  if (_arapHarfi.hasMatch(metin)) return 'ar-SA';
  return ingilizceMi ? 'en-US' : 'tr-TR';
}

/// Yol tarifini sesli söyler.
abstract class Seslendirici {
  Future<void> soyle(String cumle);
  Future<void> sus();
}

/// Telefonun kendi sesiyle söyler; önceki cümle bitmeden yenisi gelirse
/// eskisi kesilir. Okunan bir hikâye varsa önce durdurulur; kullanıcı
/// kaldığı cümleden sürdürebilir. Telefonun ses motoru tektir.
class CihazSeslendirici implements Seslendirici {
  final _tts = FlutterTts();

  @override
  Future<void> soyle(String cumle) async {
    try {
      await CihazSesiKontrol.etkin?.duraklat();
      // Dil her cümlede yeniden kurulur: uygulama dili değişmiş olabilir.
      await _tts.setLanguage(sesDili(cumle));
      await _tts.setSpeechRate(0.5);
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
