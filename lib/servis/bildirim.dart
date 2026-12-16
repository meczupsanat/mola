import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';

/// Uygulama arka plandayken "yanındasın" bildirimini gösteren servis.
abstract class Bildirimci {
  /// İzin ister ve bildirime dokunulunca [dokunuldu] çağrılsın diye bağlar.
  Future<void> hazirla({required void Function(String mekanId) dokunuldu});

  Future<void> goster(Mekan m);

  /// Başka bir harita uygulamasıyla gidilen hedefe varınca: çevrede
  /// [sayi] MOLA yeri olduğunu haber verir. Dokununca "varis" gelir.
  Future<void> varisGoster(String hedefAd, int sayi);

  /// Uzun süre aynı yerde oturunca: kısa bir yürüyüş ve yakındaki yerler.
  /// Dokununca "oneri" gelir.
  Future<void> oneriGoster(String baslik, String govde, List<String> satirlar);

  /// Radarındaki yerlerin şehrine gelince ya da aylar sonra favori bir yerin
  /// semtine dönünce. [yuk] dokununca geri gelir.
  Future<void> karsilamaGoster(String baslik, String govde, String yuk);
}

/// Radar karşılamasına dokunulunca gelen yük.
const radarYuku = 'radar';

/// Öneri bildirimine dokunulunca gelen yük.
const oneriYuku = 'oneri';

/// Varış bildiriminin cümlesi (Müslüm'ün sözleriyle).
String varisCumlesi(int sayi) =>
    'Gerçek dünyaya geri dön ve keşfetmeye başla. '
    'Çevrende $sayi MOLA yeri seni bekliyor.';

/// Varış bildirimine dokunulunca gelen yük.
const varisYuku = 'varis';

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

  static const _varisKanali = AndroidNotificationDetails(
    'mola-varis',
    'Varış',
    channelDescription:
        'Başka bir harita uygulamasıyla gidilen hedefe varınca, bir kez',
    importance: Importance.high,
    priority: Priority.high,
    enableVibration: true,
    category: AndroidNotificationCategory.navigation,
  );

  static const _karsilamaKanali = AndroidNotificationDetails(
    'mola-karsilama',
    'Karşılama',
    channelDescription:
        'Radarındaki yerlerin şehrine gelince ya da favori bir yerin '
        'semtine aylar sonra dönünce',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
    category: AndroidNotificationCategory.recommendation,
  );

  static const _oneriKanali = AndroidNotificationDetails(
    'mola-oneri',
    'Yürüyüş önerisi',
    channelDescription:
        'Uzun süre aynı yerde kalınca, yakındaki yerlerle bir kez',
    importance: Importance.defaultImportance,
    priority: Priority.defaultPriority,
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

  @override
  Future<void> varisGoster(String hedefAd, int sayi) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: 7,
        title: 'Varmak üzeresin: $hedefAd',
        body: varisCumlesi(sayi),
        notificationDetails: const NotificationDetails(android: _varisKanali),
        payload: varisYuku,
      );
    } catch (_) {}
  }

  @override
  Future<void> oneriGoster(
    String baslik,
    String govde,
    List<String> satirlar,
  ) async {
    if (!_hazir) return;
    final uzun = [govde, ...satirlar].join('\n');
    try {
      await _eklenti.show(
        id: 8,
        title: baslik,
        body: govde,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _oneriKanali.channelId,
            _oneriKanali.channelName,
            channelDescription: _oneriKanali.channelDescription,
            importance: _oneriKanali.importance,
            priority: _oneriKanali.priority,
            category: _oneriKanali.category,
            styleInformation: BigTextStyleInformation(uzun),
          ),
        ),
        payload: oneriYuku,
      );
    } catch (_) {}
  }

  @override
  Future<void> karsilamaGoster(String baslik, String govde, String yuk) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: yuk == radarYuku ? 9 : 10,
        title: baslik,
        body: govde,
        notificationDetails: const NotificationDetails(
          android: _karsilamaKanali,
        ),
        payload: yuk,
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
