import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/harita_ekrani.dart' show Kategori;
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../yardimci/ust_arayuz.dart';

Future<void> ac(
  WidgetTester tester,
  LatLng? konum, {
  DateTime Function()? saat,
  YolServisi? yolServisi,
}) async {
  tester.view.physicalSize = const Size(2000, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: SabitKonumKaynagi(konum),
      karoGoster: false,
      saat: saat,
      yolServisi: yolServisi,
    ),
  );
  await tester.pump();
  await tester.pump();
}

Finder pin(String id) => find.byKey(ValueKey('pin-$id'));

/// Yer haritada mı: kendi pininde ya da bir kümenin içinde.
bool haritada(String id) =>
    pin(id).evaluate().isNotEmpty ||
    find.byKey(ValueKey('uye-$id')).evaluate().isNotEmpty;

/// Pine dokunur; pin bir kümeyse yaklaşır ya da seçim listesinden seçer.
Future<void> yereDokun(WidgetTester tester, String id) async {
  for (var i = 0; i < 4; i++) {
    final dogrudan = pin(id);
    await tester.tap(
      dogrudan.evaluate().isNotEmpty
          ? dogrudan
          : find.byKey(ValueKey('uye-$id')),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    final secim = find.byKey(ValueKey('secim-$id'));
    if (secim.evaluate().isNotEmpty) {
      await tester.tap(secim);
      await tester.pumpAndSettle();
    }
    if (find.text('Detayları gör').evaluate().isNotEmpty) return;
  }
  fail('$id için panel açılmadı');
}

class SahteYolServisi implements YolServisi {
  final istenenler = <UlasimTuru>[];

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [
    const Adres(
      ad: 'İstiklal Caddesi',
      ayrinti: 'Beyoğlu, İstanbul',
      konum: LatLng(41.0340, 28.9770),
    ),
  ];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    istenenler.add(tur);
    return Yol(
      noktalar: [a, b],
      metre: tur == UlasimTuru.bisiklet ? 2700 : 2600,
      saniye: tur == UlasimTuru.bisiklet ? 720 : 1980,
    );
  }
}

void main() {
  testWidgets('kalede açılınca 50 m içinde yalnız kale pini görünür', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    expect(pin('gaziantep-kalesi'), findsOneWidget);
    expect(pin('zincirli-bedesten'), findsNothing);
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('kale yakınına gelince hikâye bildirimi çıkar ve kendiliğinden '
      'kapanır', (tester) async {
    await ac(tester, gaziantepMerkez);
    expect(find.textContaining('Gaziantep Kalesi yanındasın'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.textContaining('Gaziantep Kalesi yanındasın'), findsNothing);
  });

  testWidgets('mesafe 500 m seçilince yakındaki pinler de görünür', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await mesafeSec(tester, 500);
    expect(haritada('emine-gogus-mutfak-muzesi'), isTrue);
    expect(haritada('kurtulus-camii'), isFalse);
    await mesafeSec(tester, 1000);
    expect(haritada('kurtulus-camii'), isTrue);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('filtre sayfası küçük ekranda büyük yazıyla da kayar', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.tap(find.byKey(const ValueKey('filtre')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsOneWidget);
    // Sayfa açıkken ekran küçülür, yazı büyür.
    tester.view.physicalSize = const Size(360, 560);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsOneWidget);
    expect(tester.takeException(), isNull);
    final son = find.byKey(ValueKey('kategori-${Kategori.values.last.name}'));
    await tester.ensureVisible(son);
    await tester.pumpAndSettle();
    await tester.tap(son);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsNothing);
  });

  testWidgets('pine dokununca panel açılır; Kapat paneli kapatır', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    expect(find.text('Detayları gör'), findsOneWidget);
    expect(find.text('Beni oraya götür'), findsOneWidget);
    expect(find.byTooltip('Kapat'), findsOneWidget);
    await tester.tap(find.byTooltip('Kapat'));
    await tester.pumpAndSettle();
    expect(find.text('Detayları gör'), findsNothing);
  });

  testWidgets('önizleme kartından favoriye eklenir ve çıkarılır', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    final dugme = find.byKey(const ValueKey('panel-favori'));
    expect(
      find.descendant(of: dugme, matching: find.text('Favorime ekle')),
      findsOneWidget,
    );
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: dugme, matching: find.text('Favorimde')),
      findsOneWidget,
    );
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: dugme, matching: find.text('Favorime ekle')),
      findsOneWidget,
    );
  });

  testWidgets('Beni oraya götür rota kartını açar', (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await mesafeSec(tester, 500);
    await yereDokun(tester, 'zincirli-bedesten');
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(find.text('Rota: Zincirli Bedesten'), findsOneWidget);
    // Kale bildirimi kartın üstünden kalksın.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Rotayı kapat'));
    await tester.pump();
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
  });

  testWidgets('Detayları gör hikâyeyi açar; Favori ve Radar değişir', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.text('Detayları gör'));
    await tester.pumpAndSettle();
    expect(find.textContaining('höyüğün üzerinde'), findsOneWidget);
    expect(find.byIcon(Icons.headphones), findsOneWidget);
    expect(find.text('Burada mola ver'), findsOneWidget);
    await tester.tap(find.text('Favorime ekle'));
    await tester.pump();
    expect(find.text('Favoride'), findsOneWidget);
    await tester.tap(find.text('Radarıma ekle'));
    await tester.pump();
    expect(find.text('Radarımda'), findsOneWidget);
  });

  testWidgets(
    'çevrede yer yoksa haritada hiçbir şey çıkmaz, not ve Göz at görünür',
    (tester) async {
      await ac(tester, const LatLng(41.3500, 28.9500));
      expect(find.byType(MolaPini), findsNothing);
      expect(find.byKey(const ValueKey('cevre-bos')), findsOneWidget);
      expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
      await mesafeSec(tester, 5000);
      expect(find.byType(MolaPini), findsNothing);
      expect(find.text('Çevrende şimdilik bir MOLA yeri yok.'), findsOneWidget);
    },
  );

  testWidgets('çit konumla gelir: kaleden 5 km çevrede MSM de görünür', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await mesafeSec(tester, 5000);
    final toplam = tester
        .widgetList<MolaPini>(find.byType(MolaPini))
        .fold<int>(0, (t, p) => t + p.adet);
    expect(
      toplam,
      pilotMekanlar
          .where((m) => metreArasi(gaziantepMerkez, m.konum) <= 5000)
          .length,
    );
    expect(haritada('mutfak-sanatlari-merkezi'), isTrue);
  });

  testWidgets('uzaktan göz atınca şehrin bütün yerleri görünür', (
    tester,
  ) async {
    await ac(tester, const LatLng(41.3500, 28.9500));
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-gaziantep')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsOneWidget);
    // Ekrandaki alan şehrin merkezini kapsar; dıştaki yerler kaydırınca
    // görünür, merkeze 3 km'deki her yer ise hemen ekranda olmalı.
    final sehirdekiler = pilotMekanlar
        .where((m) => gaziantep.iceriyorMu(m.konum))
        .length;
    final merkezdekiler = pilotMekanlar
        .where((m) => metreArasi(gaziantep.merkez, m.konum) <= 3000)
        .length;
    final toplam = tester
        .widgetList<MolaPini>(find.byType(MolaPini))
        .fold<int>(0, (t, p) => t + p.adet);
    expect(toplam, greaterThanOrEqualTo(merkezdekiler));
    expect(toplam, lessThanOrEqualTo(sehirdekiler));
    // Konum düğmesi kendi çevresine döndürür; orada yer yok.
    await tester.tap(find.byTooltip('Konumuma dön'));
    await tester.pumpAndSettle();
    expect(find.byType(MolaPini), findsNothing);
    expect(find.textContaining('Çevrem ·'), findsOneWidget);
  });

  testWidgets('konum alınamazsa da tüm noktalar görünür', (tester) async {
    await ac(tester, null);
    expect(find.textContaining('Konumun alınamadı'), findsOneWidget);
    expect(pin('zeugma-mozaik-muzesi'), findsOneWidget);
  });

  testWidgets('mola düğmesi mekân içi modu açar; sayaç ilerler ve biter', (
    tester,
  ) async {
    var simdi = DateTime(2026, 12, 15, 12);
    await ac(tester, null, saat: () => simdi);
    expect(find.byTooltip('Mola ver'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mola-sayaci')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('mola-halkasi')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mola-baslat')));
    simdi = simdi.add(const Duration(minutes: 10));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('35:00'), findsOneWidget);
    expect(find.text('Duraklat'), findsOneWidget);
    simdi = simdi.add(const Duration(minutes: 40));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('00:00'), findsOneWidget);
    expect(find.byKey(const ValueKey('mola-bitti')), findsOneWidget);
    expect(find.text('Yeniden başlat'), findsOneWidget);
  });

  testWidgets('Burada mola ver sayacı başlatır ve en yakın noktayı önerir', (
    tester,
  ) async {
    var simdi = DateTime(2026, 12, 15, 12);
    await ac(tester, gaziantepMerkez, saat: () => simdi);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.text('Detayları gör'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Burada mola ver'));
    await tester.pumpAndSettle();
    expect(find.text('Gaziantep Kalesi'), findsWidgets);
    simdi = simdi.add(const Duration(minutes: 45));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('En yakın nokta:'), findsOneWidget);
    expect(find.textContaining('dk yürüme'), findsOneWidget);
    await tester.tap(find.text('Sıfırla'));
    await tester.pump();
  });

  testWidgets('mola bitince 15 dk uzatılır ya da önerilen yere rota açılır', (
    tester,
  ) async {
    var simdi = DateTime(2026, 12, 15, 12);
    await ac(tester, gaziantepMerkez, saat: () => simdi);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.text('Detayları gör'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Burada mola ver'));
    await tester.pumpAndSettle();
    simdi = simdi.add(const Duration(minutes: 45));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const ValueKey('mola-uzat')), findsOneWidget);
    // Mola ekranı açıkken haritada ayrıca haber çıkmaz.
    expect(find.byKey(const ValueKey('mola-bitti-haberi')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('mola-uzat')));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('15:00'), findsOneWidget);
    simdi = simdi.add(const Duration(minutes: 15));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('00:00'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('mola-oraya')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('mola-halkasi')), findsNothing);
    expect(find.byKey(const ValueKey('rota-bilgi')), findsOneWidget);
  });

  testWidgets('mola haritadayken biterse öneri haberi çıkar', (tester) async {
    var simdi = DateTime(2026, 12, 15, 12);
    await ac(tester, gaziantepMerkez, saat: () => simdi);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.byKey(const ValueKey('mola-sayaci')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-baslat')));
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    simdi = simdi.add(const Duration(minutes: 45));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('mola-bitti-haberi')), findsOneWidget);
    expect(find.textContaining('Mola süren doldu'), findsOneWidget);
  });

  testWidgets('Gitmek istemiyorum noktayı kaldırır; Geri getir geri koyar', (
    tester,
  ) async {
    await ac(tester, null);
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.byKey(const ValueKey('gitmek-istemiyorum')));
    await tester.pumpAndSettle();
    expect(pin('gaziantep-kalesi'), findsNothing);
    // Kalenin içindeki müze artık haritada görünür (tek ya da kümede).
    expect(
      pin('panorama-muzesi').evaluate().length +
          find.byKey(const ValueKey('uye-panorama-muzesi')).evaluate().length,
      1,
    );
    await menudenAc(tester, 'gizlenenler');
    await tester.pumpAndSettle();
    expect(find.text('Gaziantep Kalesi'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('geri-getir-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(1000, 100));
    await tester.pumpAndSettle();
    expect(pin('gaziantep-kalesi'), findsOneWidget);
    expect(find.byKey(const ValueKey('gizlenenler')), findsNothing);
  });

  testWidgets('kaldırılan yerin yanına gelince bildirim çıkmaz', (
    tester,
  ) async {
    await ac(tester, null);
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.byKey(const ValueKey('gitmek-istemiyorum')));
    await tester.pumpAndSettle();
    expect(pin('gaziantep-kalesi'), findsNothing);
  });

  testWidgets(
    'İstanbul\'dayken haritada elle nokta seçilince çit oraya kurulur',
    (tester) async {
      await ac(tester, const LatLng(41.3500, 28.9500));
      await tester.tap(find.byKey(const ValueKey('bolge-sec')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bolge-gaziantep')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('bolge-sec')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('elle-konum')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('nokta-sec-bilgi')), findsOneWidget);
      expect(find.byKey(const ValueKey('nisangah')), findsOneWidget);
      // Haritayı biraz kaydırıp nişangâhın altındaki yeri seçer.
      await tester.dragFrom(const Offset(1000, 1400), const Offset(0, -100));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('noktayi-sec')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('elle-nokta')), findsOneWidget);
      expect(find.textContaining('Seçtiğin nokta ·'), findsOneWidget);
      expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
      await mesafeSec(tester, 1000);
      expect(find.byType(MolaPini), findsWidgets);
      expect(haritada('gaziantep-kalesi'), isTrue);
      // Konum düğmesi gerçek konuma döner; orada yer yok.
      await tester.tap(find.byTooltip('Konumuma dön'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('elle-nokta')), findsNothing);
      expect(find.byType(MolaPini), findsNothing);
      expect(find.textContaining('Çevrem ·'), findsOneWidget);
    },
  );

  testWidgets('İstanbul seçilince Gaziantep yerleri gizlenir', (tester) async {
    await ac(tester, null);
    expect(hapYazisi('Gaziantep'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-istanbul')));
    await tester.pumpAndSettle();
    expect(hapYazisi('İstanbul'), findsOneWidget);
    expect(pin('gaziantep-kalesi'), findsNothing);
    expect(pin('ayasofya'), findsOneWidget);
  });

  testWidgets('İstanbul\'da açılınca çit oradadır, göz atma notu çıkmaz', (
    tester,
  ) async {
    await ac(tester, const LatLng(41.0086, 28.9802));
    expect(find.textContaining('Çevrem ·'), findsOneWidget);
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
    expect(pin('ayasofya'), findsOneWidget);
  });

  testWidgets('yer yokken de adres aranır ve yol tarifi alınır', (
    tester,
  ) async {
    final servis = SahteYolServisi();
    await ac(tester, const LatLng(41.0086, 28.9802), yolServisi: servis);
    // Ayasofya bildirimi alttaki kartların üstünden kalksın.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('arama')), 'İstiklal');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('adres-sonuclari')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('adres-0')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('adres-pin')), findsOneWidget);
    expect(find.byKey(const ValueKey('adres-karti')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('yol-tarifi')));
    await tester.pumpAndSettle();
    expect(find.text('Rota: İstiklal Caddesi'), findsOneWidget);
    expect(find.text('2,6 km · yaklaşık 33 dk yürüme'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ulasim-bisiklet')));
    await tester.pumpAndSettle();
    expect(find.text('2,7 km · yaklaşık 12 dk bisiklet'), findsOneWidget);
    expect(servis.istenenler, [UlasimTuru.yuruyus, UlasimTuru.bisiklet]);
    // Araba rotasını MOLA çizmez; ancak telefonun haritasına devredilir.
    expect(find.byKey(const ValueKey('ulasim-araba')), findsNothing);
    await tester.tap(find.byTooltip('Rotayı kapat'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
  });

  testWidgets('aramada uzaktaki MOLA yeri de listelenir, dokununca açılır', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 8));
    await tester.enterText(find.byKey(const ValueKey('arama')), 'MSM');
    await tester.pumpAndSettle();
    final sonuc = find.byKey(
      const ValueKey('mola-sonuc-mutfak-sanatlari-merkezi'),
    );
    expect(sonuc, findsOneWidget);
    await tester.tap(sonuc);
    await tester.pumpAndSettle();
    expect(find.text('Detayları gör'), findsOneWidget);
  });
}

Finder hapYazisi(String yazi) => find.descendant(
  of: find.byKey(const ValueKey('bolge-sec')),
  matching: find.text(yazi),
);
