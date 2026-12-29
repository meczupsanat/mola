import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../durum/susma.dart';
import '../model/mekan.dart';
import '../dil.dart';

/// Uygulama arka plandayken ya da kapalıyken bildirimdeki "sus" düğmesine
/// basılınca telefon bunu ayrı bir arka plan işinde çağırır. Susma bitişi
/// telefona yazılır; uygulama onu bir dakika içinde okur.
@pragma('vm:entry-point')
Future<void> bildirimArkaPlanYaniti(NotificationResponse yanit) async {
  final yuk = yanit.actionId;
  if (yuk == null) return;
  final bitis = susmaBitisi(yuk, DateTime.now());
  if (bitis == null) return;
  await CihazSusmaDeposu().yaz(bitis);
}

/// Uygulama arka plandayken "yanındasın" bildirimini gösteren servis.
abstract class Bildirimci {
  /// İzin ister ve bildirime dokunulunca [dokunuldu] çağrılsın diye bağlar.
  Future<void> hazirla({required void Function(String mekanId) dokunuldu});

  Future<void> goster(Mekan m);

  /// Başka bir harita uygulamasıyla gidilen hedefe varınca: çevrede
  /// [sayi] MOLA yeri olduğunu haber verir. Dokununca "varis" gelir.
  Future<void> varisGoster(String hedefAd, int sayi);

  /// Uzun süre aynı yerde oturunca: kısa bir yürüyüş ve yakındaki yerler.
  /// Dokununca "oneri" gelir. [susDugmeleri] açıksa bildirimde "1 saat sus"
  /// ve "Bugün sus" düğmeleri olur; basılınca onların yükü gelir.
  Future<void> oneriGoster(
    String baslik,
    String govde,
    List<String> satirlar, {
    bool susDugmeleri = false,
    String yuk = oneriYuku,
  });

  /// Radarındaki yerlerin şehrine gelince ya da aylar sonra favori bir yerin
  /// semtine dönünce. [yuk] dokununca geri gelir.
  Future<void> karsilamaGoster(String baslik, String govde, String yuk);

  /// Akşam 21.00'de günün özeti. Dokununca "gun-sonu" gelir.
  Future<void> gunSonuGoster(String baslik, String govde);

  /// Hava: sabah hazırlık notu ya da gezerken hava zorlaşınca öneri.
  /// [yuk] dokununca geri gelir.
  Future<void> havaGoster(String baslik, String govde, String yuk);

  /// Bir yerde iki dakika kalınca: hikâyesinden gözle görülen bir ayrıntı.
  /// Dokununca [bakmaYukOneki] ve yerin kimliği gelir; dinleme başlamaz.
  Future<void> bakmaGoster(Mekan m, String cumle);
}

/// Öneri bildiriminin numarası; yeni öneri eskisinin yerine geçer.
const oneriNo = 8;

/// Hava hazırlık notuna dokunulunca gelen yük.
const havaNotuYuku = 'hava-notu';

/// Gezerken hava önerisine dokunulunca gelen yük.
const havaOnerisiYuku = 'hava-onerisi';

/// Radar karşılamasına dokunulunca gelen yük.
const radarYuku = 'radar';

/// Birden çok sevilen yerin yakınına dönülünce gelen yük.
const sevdiklerYuku = 'sevdikler';

/// Şehirde hem gidecekler hem sevilenler varsa gelen yük.
const sehirYuku = 'sehir-karsilama';

/// Öneri bildirimine dokunulunca gelen yük.
const oneriYuku = 'oneri';

/// Gün sonu özetine dokunulunca gelen yük.
const gunSonuYuku = 'gun-sonu';

/// Uzun yürüyüşte dinlenme önerisine dokunulunca gelen yük.
const dinlenmeYuku = 'dinlenme';

/// Varış bildiriminin cümlesi (Müslüm'ün sözleriyle).
String varisCumlesi(int sayi) => dil(
  'Gerçek dünyaya geri dön ve keşfetmeye başla. '
      'Çevrende $sayi MOLA yeri seni bekliyor.',
  'Come back to the real world and start exploring. ${sayili(sayi, 'MOLA place')} around you ${sayi == 1 ? 'is' : 'are'} waiting.',
);

/// Bir yerin 50 metre yakınına gelince bildirimin gövdesi: varsa yerin
/// kendi özeti, ardından dinleme daveti.
String yakinlikGovdesi(Mekan m) {
  final davet = dil(
    'Hikâyesini dinlemek için dokun.',
    'Tap to hear its story.',
  );
  final ozet = m.davetCumlesi;
  return ozet == null ? davet : '$ozet. $davet';
}

/// Varış bildirimine dokunulunca gelen yük.
const varisYuku = 'varis';

/// Android ve iOS'un kendi bildirimleri.
class CihazBildirimci implements Bildirimci {
  final _eklenti = FlutterLocalNotificationsPlugin();
  bool _hazir = false;

  static AndroidNotificationDetails get _kanal => AndroidNotificationDetails(
    'mola-yakin',
    dil('Yakındaki hikâyeler', 'Nearby stories'),
    channelDescription: dil(
      'Bir kültür noktasının 50 metre yakınına gelince',
      'When you are within 50 metres of a cultural spot',
    ),
    importance: Importance.high,
    priority: Priority.high,
    enableVibration: true,
    category: AndroidNotificationCategory.recommendation,
  );

  static AndroidNotificationDetails
  get _varisKanali => AndroidNotificationDetails(
    'mola-varis',
    dil('Varış', 'Arrival'),
    channelDescription: dil(
      'Başka bir harita uygulamasıyla gidilen hedefe varınca, bir kez',
      'Once, when you reach a destination you went to with another maps app',
    ),
    importance: Importance.high,
    priority: Priority.high,
    enableVibration: true,
    category: AndroidNotificationCategory.navigation,
  );

  static AndroidNotificationDetails get _karsilamaKanali =>
      AndroidNotificationDetails(
        'mola-karsilama',
        dil('Karşılama', 'Welcome'),
        channelDescription: dil(
          'Gitmek istediğin yerlerin şehrine gelince ya da sevdiğin bir yerin '
              'semtine aylar sonra dönünce',
          'When you arrive in the city of places you want to visit, or return to a favourite neighbourhood months later',
        ),
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        category: AndroidNotificationCategory.recommendation,
      );

  static AndroidNotificationDetails get _oneriKanali =>
      AndroidNotificationDetails(
        'mola-oneri',
        dil('Yürüyüş önerisi', 'Walk suggestion'),
        channelDescription: dil(
          'Uzun süre aynı yerde kalınca, yakındaki yerlerle bir kez',
          'Once, with nearby places, when you stay in one spot for a long time',
        ),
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
          // Düğmeye basıldıysa düğmenin yükü, bildirime dokunulduysa
          // bildirimin yükü gelir.
          final id = yanit.actionId ?? yanit.payload;
          if (id != null && id.isNotEmpty) dokunuldu(id);
        },
        onDidReceiveBackgroundNotificationResponse: bildirimArkaPlanYaniti,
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
        title: dil('${m.ad} yanındasın', 'You are next to ${m.ad}'),
        body: yakinlikGovdesi(m),
        notificationDetails: NotificationDetails(
          // Kilit ekranında da görünen "Dinle" düğmesi; dinleme yalnız
          // basınca başlar (Gemini raporu, 29 Aralık 2026).
          android: AndroidNotificationDetails(
            _kanal.channelId,
            _kanal.channelName,
            channelDescription: _kanal.channelDescription,
            importance: _kanal.importance,
            priority: _kanal.priority,
            enableVibration: true,
            category: _kanal.category,
            visibility: NotificationVisibility.public,
            actions: [
              AndroidNotificationAction(
                m.id,
                dil('Dinle', 'Listen'),
                showsUserInterface: true,
                cancelNotification: true,
              ),
            ],
          ),
          iOS: const DarwinNotificationDetails(),
        ),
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
        title: dil('Varmak üzeresin: $hedefAd', 'Almost there: $hedefAd'),
        body: varisCumlesi(sayi),
        notificationDetails: NotificationDetails(
          android: _varisKanali,
          iOS: const DarwinNotificationDetails(),
        ),
        payload: varisYuku,
      );
    } catch (_) {}
  }

  @override
  Future<void> oneriGoster(
    String baslik,
    String govde,
    List<String> satirlar, {
    bool susDugmeleri = false,
    String yuk = oneriYuku,
  }) async {
    if (!_hazir) return;
    final uzun = [govde, ...satirlar].join('\n');
    try {
      await _eklenti.show(
        id: oneriNo,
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
            actions: susDugmeleri
                ? [
                    AndroidNotificationAction(
                      susBirSaatYuku,
                      dil('1 saat sus', 'Quiet for 1 hour'),
                      cancelNotification: true,
                    ),
                    AndroidNotificationAction(
                      susBugunYuku,
                      dil('Bugün sus', 'Quiet for today'),
                      cancelNotification: true,
                    ),
                  ]
                : null,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: yuk,
      );
    } catch (_) {}
  }

  @override
  Future<void> gunSonuGoster(String baslik, String govde) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: 13,
        title: baslik,
        body: govde,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            'mola-gun-sonu',
            dil('Gün sonu özeti', 'End of day summary'),
            channelDescription: dil(
              'Akşam, o gün yürüdüysen ya da bir yer gezdiysen bir kez',
              'Once in the evening, if you walked or visited a place that day',
            ),
            importance: Importance.low,
            priority: Priority.low,
            category: AndroidNotificationCategory.status,
            styleInformation: BigTextStyleInformation(govde),
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: gunSonuYuku,
      );
    } catch (_) {}
  }

  static AndroidNotificationDetails get _havaKanali =>
      AndroidNotificationDetails(
        'mola-hava',
        dil('Hava', 'Weather'),
        channelDescription: dil(
          'Çıkmadan önce hava notu ve gezerken hava zorlaşınca öneri',
          'A weather note before you head out, and a suggestion when the weather turns hard',
        ),
        importance: Importance.defaultImportance,
        category: AndroidNotificationCategory.recommendation,
      );

  @override
  Future<void> havaGoster(String baslik, String govde, String yuk) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: yuk == havaNotuYuku ? 11 : 12,
        title: baslik,
        body: govde,
        notificationDetails: NotificationDetails(
          android: _havaKanali,
          iOS: const DarwinNotificationDetails(),
        ),
        payload: yuk,
      );
    } catch (_) {}
  }

  @override
  Future<void> bakmaGoster(Mekan m, String cumle) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: (m.id.hashCode ^ 0x2b1d) & 0x7fffffff,
        title: m.ad,
        body: bakmaGovdesi(cumle),
        notificationDetails: NotificationDetails(
          android: _kanal,
          iOS: const DarwinNotificationDetails(),
        ),
        payload: '$bakmaYukOneki${m.id}',
      );
    } catch (_) {}
  }

  @override
  Future<void> karsilamaGoster(String baslik, String govde, String yuk) async {
    if (!_hazir) return;
    try {
      await _eklenti.show(
        id: yuk == radarYuku || yuk == sevdiklerYuku || yuk == sehirYuku
            ? 9
            : 10,
        title: baslik,
        body: govde,
        notificationDetails: NotificationDetails(
          android: _karsilamaKanali,
          iOS: const DarwinNotificationDetails(),
        ),
        payload: yuk,
      );
    } catch (_) {}
  }
}

/// "Yerinde yavaş bak" bildirimine dokununca gelen yükün öneki; ardından
/// yerin kimliği gelir.
const bakmaYukOneki = 'bak:';

/// "Yerinde yavaş bak" bildiriminin gövdesi.
String bakmaGovdesi(String cumle) => 'Bir dakika dur ve bak: $cumle';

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
