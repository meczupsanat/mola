import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../dil.dart';
import '../model/birlikte_yuruyus.dart';

/// Katıldığın ya da açtığın birlikte yürüyüşten 1 saat önce telefon
/// bildirimi. Uygulama kapalıyken de gelir; telefon yeniden açılınca
/// eklenti kurulu hatırlatmaları geri kurar.
class YuruyusHatirlatici {
  YuruyusHatirlatici({FlutterLocalNotificationsPlugin? eklenti})
    : _eklenti = eklenti ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _eklenti;

  static const onceden = Duration(hours: 1);

  /// Bildirim numarası: yürüyüş başına tek, öteki bildirimlerle çakışmaz.
  static int numara(int yuruyusId) => 20000 + yuruyusId % 10000;

  /// Bildirimin zamanı; geçmişte kalıyorsa null.
  static DateTime? zamani(BirlikteYuruyus y, DateTime simdi) {
    final z = y.zaman.subtract(onceden);
    return z.isAfter(simdi) ? z : null;
  }

  static String govdesi(BirlikteYuruyus y) => dil(
    '1 saat sonra ${y.mekanAdi} önünde buluşuyorsunuz.',
    'You meet at ${y.mekanAdi} in 1 hour.',
  );

  /// Listedeki yürüyüşlerle hatırlatmaları eşitler: katıldıkların ve
  /// açtıkların kurulur, ötekiler kaldırılır.
  Future<void> esitle(Iterable<BirlikteYuruyus> liste) async {
    for (final y in liste) {
      await (y.katildim || y.benim ? kur(y) : kaldir(y.id));
    }
  }

  Future<void> kur(BirlikteYuruyus y) async {
    if (kIsWeb) return;
    final z = zamani(y, DateTime.now());
    if (z == null) return;
    try {
      await _eklenti.zonedSchedule(
        id: numara(y.id),
        title: dil('Birlikte yürüyüş', 'Walk together'),
        body: govdesi(y),
        scheduledDate: tz.TZDateTime.from(z.toUtc(), tz.UTC),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'birlikte_yuruyus',
            'Birlikte yürüyüş',
            channelDescription: 'Katıldığın yürüyüşten 1 saat önce hatırlatma.',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            category: AndroidNotificationCategory.reminder,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (_) {
      // Hatırlatma kurulamazsa yürüyüş yine listede görünür.
    }
  }

  Future<void> kaldir(int yuruyusId) async {
    if (kIsWeb) return;
    try {
      await _eklenti.cancel(id: numara(yuruyusId));
    } catch (_) {}
  }
}

/// Uygulamanın hatırlatıcısı; testte ve webde yoktur.
YuruyusHatirlatici? uygulamaHatirlaticisi;
