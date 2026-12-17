import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../dil.dart';

/// Kullanıcının konumunu veren kaynak. Testlerde sabit konum verilir.
abstract class KonumKaynagi {
  /// İzin alınamazsa ya da konum yoksa boş döner.
  Future<LatLng?> ilkKonum();

  /// Yürürken gelen konum güncellemeleri. [tasarruf] açıksa kullanıcı
  /// oturuyordur: konum daha seyrek ve daha az hassas okunur, pil korunur.
  Stream<LatLng> akis({bool tasarruf = false});

  /// Konum gelmiyorsa nedeni: telefonun konumu kapalı ya da izin yok.
  /// Neden bulunamazsa (ör. kapalı alanda uydu yok) boş döner.
  Future<KonumSorunu?> sorun();

  /// Sorunu gidermek için telefonun ilgili ayarını açar ya da izni yeniden
  /// sorar.
  Future<void> gider(KonumSorunu s);
}

enum KonumSorunu {
  /// Telefonun konum hizmeti kapalı.
  kapali,

  /// İzin verilmedi; yeniden sorulabilir.
  izinYok,

  /// İzin kalıcı reddedildi; yalnız uygulama ayarlarından verilebilir.
  kaliciIzinYok,
}

class SabitKonumKaynagi implements KonumKaynagi {
  SabitKonumKaynagi(this.konum);
  final LatLng? konum;

  @override
  Future<LatLng?> ilkKonum() async => konum;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) => const Stream.empty();

  @override
  Future<KonumSorunu?> sorun() async => null;

  @override
  Future<void> gider(KonumSorunu s) async {}
}

/// Telefonun ya da tarayıcının konumu (geolocator).
class CihazKonumKaynagi implements KonumKaynagi {
  /// İzin penceresi en fazla bir kez açılır; reddedilirse akış ikinci kez
  /// sormaz.
  Future<bool> _izinVar({bool sor = true}) async {
    if (!await Geolocator.isLocationServiceEnabled()) return false;
    var izin = await Geolocator.checkPermission();
    if (izin == LocationPermission.denied && sor) {
      izin = await Geolocator.requestPermission();
    }
    return izin == LocationPermission.always ||
        izin == LocationPermission.whileInUse;
  }

  /// Kapalı alanda uydu bulunamazsa sonsuza dek beklenmez: 15 saniye sonra
  /// telefonun bildiği son konuma düşülür. Konum sonra gelirse akış getirir.
  @override
  Future<LatLng?> ilkKonum() async {
    try {
      if (!await _izinVar()) return null;
    } catch (_) {
      return null;
    }
    try {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return LatLng(p.latitude, p.longitude);
    } catch (_) {
      try {
        final p = await Geolocator.getLastKnownPosition();
        return p == null ? null : LatLng(p.latitude, p.longitude);
      } catch (_) {
        return null;
      }
    }
  }

  @override
  Future<KonumSorunu?> sorun() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return KonumSorunu.kapali;
      }
      final izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.deniedForever) {
        return KonumSorunu.kaliciIzinYok;
      }
      if (izin == LocationPermission.denied ||
          izin == LocationPermission.unableToDetermine) {
        return KonumSorunu.izinYok;
      }
    } catch (_) {}
    return null;
  }

  @override
  Future<void> gider(KonumSorunu s) async {
    try {
      switch (s) {
        case KonumSorunu.kapali:
          await Geolocator.openLocationSettings();
        case KonumSorunu.izinYok:
          final izin = await Geolocator.requestPermission();
          if (izin == LocationPermission.deniedForever) {
            await Geolocator.openAppSettings();
          }
        case KonumSorunu.kaliciIzinYok:
          await Geolocator.openAppSettings();
      }
    } catch (_) {}
  }

  @override
  Stream<LatLng> akis({bool tasarruf = false}) async* {
    try {
      if (!await _izinVar(sor: false)) return;
    } catch (_) {
      return;
    }
    yield* Geolocator.getPositionStream(
      locationSettings: konumAyarlari(tasarruf: tasarruf),
    ).map((p) => LatLng(p.latitude, p.longitude)).handleError((Object _) {});
  }
}

/// Yürüyüş için konum ayarı. Android'de konum, uygulama arka plana geçince de
/// gelsin diye bildirim çubuğunda duran sessiz bir "MOLA yürüyüşte" hizmetiyle
/// alınır; böylece telefon cepteyken de 50 metre haberi verilebilir.
///
/// Kullanıcı bir yerde oturuyorsa ya da mola sayacı çalışıyorsa [tasarruf]
/// açılır: konum 30 saniyede bir ve 25 metreden sonra okunur. Yerinden
/// kalkmayı (100 m) yakalamaya bu yeter, pil ise çok daha az harcanır.
LocationSettings konumAyarlari({bool tasarruf = false}) {
  final hassasiyet = tasarruf ? LocationAccuracy.medium : LocationAccuracy.high;
  final filtre = tasarruf ? 25 : 5;
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    return AndroidSettings(
      accuracy: hassasiyet,
      distanceFilter: filtre,
      intervalDuration: Duration(seconds: tasarruf ? 30 : 5),
      foregroundNotificationConfig: ForegroundNotificationConfig(
        notificationTitle: dil('MOLA yürüyüşte', 'MOLA is walking with you'),
        notificationText: dil(
          'Yakındaki hikâyeleri haber vermek için konumun izleniyor.',
          'Your location is tracked to tell you about nearby stories.',
        ),
        notificationChannelName: dil('Yürüyüş', 'Walk'),
        // Ekranı kapalı telefonda işlemciyi uyanık tutmak pili hızla
        // bitirir; konum gelince sistem uygulamayı zaten uyandırır.
        enableWakeLock: false,
        setOngoing: true,
      ),
    );
  }
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
    return AppleSettings(
      accuracy: hassasiyet,
      distanceFilter: filtre,
      activityType: ActivityType.fitness,
      pauseLocationUpdatesAutomatically: true,
      showBackgroundLocationIndicator: true,
    );
  }
  return LocationSettings(accuracy: hassasiyet, distanceFilter: filtre);
}
