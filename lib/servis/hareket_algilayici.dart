import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_activity_recognition/flutter_activity_recognition.dart';

/// Telefonun hareket sensörünün söylediği.
enum HareketDurumu { duruyor, yuruyor, aracta, bilinmiyor }

/// Telefonun düşük güçlü hareket sensörü: kullanıcının durduğunu ya da
/// yürümeye başladığını GPS açmadan anlar. Bekleme modunda GPS kapalıyken
/// uygulamayı uyandırmak için kullanılır (19 Aralık 2026).
abstract class HareketAlgilayici {
  /// Kullanıcıya sormadan iznin zaten verilip verilmediğini kontrol eder.
  Future<bool> izinVarMi();

  /// İzin varsa doğru; yoksa ister. Verilmezse yanlış döner.
  Future<bool> izinAl();

  /// Hareket değiştikçe gelen durumlar.
  Stream<HareketDurumu> akis();
}

/// Android'in hareket algılaması (Activity Recognition). Başka platformlarda
/// izin vermez; uygulama o zaman GPS'le ölçmeye devam eder.
class CihazHareketAlgilayici implements HareketAlgilayici {
  final _sensor = FlutterActivityRecognition.instance;

  bool get _destekli =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<bool> izinVarMi() async {
    if (!_destekli) return false;
    try {
      return await _sensor.checkPermission() == ActivityPermission.GRANTED;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> izinAl() async {
    if (!_destekli) return false;
    try {
      var izin = await _sensor.checkPermission();
      if (izin == ActivityPermission.DENIED) {
        izin = await _sensor.requestPermission();
      }
      return izin == ActivityPermission.GRANTED;
    } catch (_) {
      return false;
    }
  }

  @override
  Stream<HareketDurumu> akis() {
    if (!_destekli) return const Stream.empty();
    return _sensor.activityStream.map(
      (a) => switch (a.type) {
        ActivityType.STILL => HareketDurumu.duruyor,
        ActivityType.WALKING ||
        ActivityType.RUNNING ||
        ActivityType.ON_BICYCLE => HareketDurumu.yuruyor,
        ActivityType.IN_VEHICLE => HareketDurumu.aracta,
        ActivityType.UNKNOWN => HareketDurumu.bilinmiyor,
      },
    );
  }
}
