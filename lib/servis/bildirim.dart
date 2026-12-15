import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';

/// Uygulama arka plandayken "yanındasın" bildirimini gösteren servis.
abstract class Bildirimci {
  /// İzin ister ve bildirime dokunulunca [dokunuldu] çağrılsın diye bağlar.
  Future<void> hazirla({required void Function(String mekanId) dokunuldu});

  Future<void> goster(Mekan m);
}

/// Android ve iOS'un kendi bildirimleri.
class CihazBildirimci implements Bildirimci {
  final _eklenti = FlutterLocalNotificationsPlugin();
  bool _hazir = false;

  static const _kanal = AndroidNotificationDetails(
    'mola-yakin',
    'Yakındaki hikâyeler',
    channelDescription: 'Bir kültür noktasının 50 metre yakınına gelince',
    importance: Importance.high,
    priority: Priority.high,
    enableVibration: true,
    category: AndroidNotificationCategory.recommendation,
  );

  @override
  Future<void> hazirla({
    required void Function(String mekanId) dokunuldu,
  }) async {
    if (kIsWeb || _hazir) return;
    try {
      await _eklenti.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(),
        ),
        onDidReceiveNotificationResponse: (yanit) {
          final id = yanit.payload;
          if (id != null && id.isNotEmpty) dokunuldu(id);
        },
      );
      await _eklenti
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      _hazir = true;
    } catch (_) {
      // Bildirim yoksa uygulama yine çalışır; yalnız arka plan haberi gelmez.
    }
  }

  @override
  Future<void> goster(Mekan m) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: m.id.hashCode & 0x7fffffff,
        title: '${m.ad} yanındasın',
        body: 'Hikâyesini dinlemek için dokun.',
        notificationDetails: const NotificationDetails(android: _kanal),
        payload: m.id,
      );
    } catch (_) {}
  }
}

/// Aynı yerin haberi günde bir kez verilsin diye son haber gününü tutar.
abstract class HaberGunlugu {
  /// [mekanId] için bugün haber verilmediyse kaydeder ve doğru döner.
  Future<bool> bugunIlkMi(String mekanId, DateTime simdi);
}

String gunAnahtari(DateTime t) =>
    '${t.year}-${t.month.toString().padLeft(2, '0')}-'
    '${t.day.toString().padLeft(2, '0')}';

class BellekHaberGunlugu implements HaberGunlugu {
  final Map<String, String> _son = {};

  @override
  Future<bool> bugunIlkMi(String mekanId, DateTime simdi) async {
    final gun = gunAnahtari(simdi);
    if (_son[mekanId] == gun) return false;
    _son[mekanId] = gun;
    return true;
  }
}

class CihazHaberGunlugu implements HaberGunlugu {
  static const _onEk = 'mola.haber.';

  @override
  Future<bool> bugunIlkMi(String mekanId, DateTime simdi) async {
    final gun = gunAnahtari(simdi);
    try {
      final t = await SharedPreferences.getInstance();
      if (t.getString('$_onEk$mekanId') == gun) return false;
      await t.setString('$_onEk$mekanId', gun);
    } catch (_) {}
    return true;
  }
}
