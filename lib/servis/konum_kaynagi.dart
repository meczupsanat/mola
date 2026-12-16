import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../dil.dart';

/// Kullanıcının konumunu veren kaynak. Testlerde sabit konum verilir.
abstract class KonumKaynagi {
  /// İzin alınamazsa ya da konum yoksa boş döner.
  Future<LatLng?> ilkKonum();

  /// Yürürken gelen konum güncellemeleri.
  Stream<LatLng> akis();
}

class SabitKonumKaynagi implements KonumKaynagi {
  SabitKonumKaynagi(this.konum);
  final LatLng? konum;

  @override
  Future<LatLng?> ilkKonum() async => konum;

  @override
  Stream<LatLng> akis() => const Stream.empty();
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

  @override
  Future<LatLng?> ilkKonum() async {
    try {
      if (!await _izinVar()) return null;
      final p = await Geolocator.getCurrentPosition();
      return LatLng(p.latitude, p.longitude);
    } catch (_) {
      return null;
    }
  }

  @override
  Stream<LatLng> akis() async* {
    try {
      if (!await _izinVar(sor: false)) return;
    } catch (_) {
      return;
    }
    yield* Geolocator.getPositionStream(locationSettings: konumAyarlari())
        .map((p) => LatLng(p.latitude, p.longitude))
        .handleError((Object _) {});
  }
}

/// Yürüyüş için konum ayarı. Android'de konum, uygulama arka plana geçince de
/// gelsin diye bildirim çubuğunda duran sessiz bir "MOLA yürüyüşte" hizmetiyle
/// alınır; böylece telefon cepteyken de 50 metre haberi verilebilir.
LocationSettings konumAyarlari() {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    return AndroidSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 5,
      intervalDuration: const Duration(seconds: 5),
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
      accuracy: LocationAccuracy.high,
      distanceFilter: 5,
      activityType: ActivityType.fitness,
      pauseLocationUpdatesAutomatically: true,
      showBackgroundLocationIndicator: true,
    );
  }
  return const LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 5,
  );
}
