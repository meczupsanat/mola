import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';

import '../dil.dart';
import '../durum/calan_hikaye.dart';
import 'ses_kontrol.dart';

/// Dinlenen hikâyeyi telefonun bildirimine ve kilit ekranına taşır.
///
/// Android, ekran kapalıyken uygulamayı ancak böyle bir "medya oynatılıyor"
/// bildirimi varsa çalışır tutar. Bildirimdeki Duraklat, Sürdür ve Durdur
/// aynı dinleme yerini yönetir.
class MolaSesYoneticisi extends BaseAudioHandler {
  MolaSesYoneticisi(this.calan) {
    calan.addListener(_yansit);
  }

  final CalanHikaye calan;

  void _yansit() {
    final m = calan.mekan;
    final d = calan.ses?.durum;
    if (m == null || !calan.etkin) {
      playbackState.add(
        PlaybackState(processingState: AudioProcessingState.idle),
      );
      return;
    }
    if (mediaItem.value?.id != m.id) {
      mediaItem.add(
        MediaItem(
          id: m.id,
          title: m.ad,
          album: 'MOLA',
          artist: dil('Hikâyesini dinliyorsun', 'Listening to its story'),
        ),
      );
    }
    final caliyor = d == SesDurumu.caliyor;
    playbackState.add(
      PlaybackState(
        controls: [
          caliyor ? MediaControl.pause : MediaControl.play,
          MediaControl.stop,
        ],
        androidCompactActionIndices: const [0, 1],
        processingState: AudioProcessingState.ready,
        playing: caliyor,
      ),
    );
  }

  @override
  Future<void> play() async {
    final s = calan.ses;
    if (s != null && s.durum != SesDurumu.caliyor) await s.oynat();
  }

  @override
  Future<void> pause() async {
    final s = calan.ses;
    if (s != null && s.durum == SesDurumu.caliyor) await s.duraklat();
  }

  @override
  Future<void> stop() async {
    calan.durdur();
    await super.stop();
  }
}

/// Telefonda bildirimi kurar; web'de ve testlerde hiçbir şey yapmaz.
Future<void> arkaPlanSesiKur() async {
  if (kIsWeb) return;
  try {
    await AudioService.init(
      builder: () => MolaSesYoneticisi(calanHikaye),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.meczupsanat.mola.dinleme',
        androidNotificationChannelName: 'Hikâye dinleme',
        // Duraklatınca da bildirim kalır; sürdürmek için yeniden ön plana
        // geçmek Android 12'den beri her zaman izinli değil.
        androidStopForegroundOnPause: false,
        androidNotificationIcon: 'mipmap/ic_launcher',
      ),
    );
  } catch (_) {
    // Bildirim kurulamazsa dinleme yine uygulama açıkken çalışır.
  }
}
