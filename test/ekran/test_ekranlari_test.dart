import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/karsilama.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'hareketsizlik_test.dart' show oturulan;
import 'varis_test.dart' show yer;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;
import '../yardimci/ust_arayuz.dart';

void main() {
  late YuruyusKaynagi kaynak;
  late TestNotlari notlar;
  late MolaKontrol mola;
  late DateTime simdi;
  late List<String> paylasilan;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    simdi = DateTime(2026, 12, 16, 14);
    notlar = TestNotlari(saat: () => simdi);
    mola = MolaKontrol(saat: () => simdi);
    paylasilan = [];
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: mola,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          testNotlari: notlar,
          paylas: (m) async => paylasilan.add(m),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(oturulan);
    await tester.pumpAndSettle();
  }

  testWidgets('mola açıkken 100 m uzaklaşmak masadan kalkış sayılır', (
    tester,
  ) async {
    await ac(tester);
    mola.baslat(mekanAdi: 'Tahmis Kahvesi');
    await tester.pump();
    expect(notlar.sayi(OlayTuru.molaBasladi), 1);

    // Masada birkaç metre kayma kalkış sayılmaz.
    simdi = simdi.add(const Duration(minutes: 20));
    kaynak.git(LatLng(oturulan.latitude + 0.0002, oturulan.longitude));
    await tester.pump();
    expect(notlar.sayi(OlayTuru.masadanKalkti), 0);

    simdi = simdi.add(const Duration(minutes: 10));
    final uzak = LatLng(oturulan.latitude + 0.002, oturulan.longitude);
    expect(metreArasi(oturulan, uzak), greaterThan(150));
    kaynak.git(uzak);
    await tester.pump();
    expect(notlar.sayi(OlayTuru.masadanKalkti), 1);
    final kalkis = notlar.olaylar.last;
    expect(kalkis.dakika, 30);
    expect(kalkis.mekanAdi, 'Tahmis Kahvesi');
    expect(kalkis.sayacBitti, isFalse);

    // Aynı mola için ikinci kez sayılmaz.
    kaynak.git(LatLng(oturulan.latitude + 0.004, oturulan.longitude));
    await tester.pump();
    expect(notlar.sayi(OlayTuru.masadanKalkti), 1);
    mola.sifirla();
    await tester.pump();
  });

  testWidgets('menüden eksik yer bildirilir ve notlar gönderilir', (
    tester,
  ) async {
    await ac(tester);
    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('menu-eksik-yer')));
    await tester.pumpAndSettle();
    // Önce haritada nokta seçilir.
    expect(find.byKey(const ValueKey('nokta-sec-bilgi')), findsOneWidget);
    expect(find.text('Eksik yeri nişangâhın altına getir.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('noktayi-sec')));
    await tester.pumpAndSettle();
    // Adı boşken kaydedilmez.
    await tester.tap(find.byKey(const ValueKey('geri-bildirim-kaydet')));
    await tester.pump();
    expect(notlar.bildirimler, isEmpty);
    await tester.enterText(
      find.byKey(const ValueKey('eksik-yer-adi')),
      'Yesemek Açık Hava Müzesi',
    );
    await tester.enterText(
      find.byKey(const ValueKey('geri-bildirim-notu')),
      'İslahiye yolunda',
    );
    await tester.tap(find.byKey(const ValueKey('eksik-tur-muze')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('geri-bildirim-kaydet')));
    await tester.pumpAndSettle();
    final b = notlar.bildirimler.single;
    expect(b.tur, GeriBildirimTuru.eksikYer);
    expect(b.mekanAdi, 'Yesemek Açık Hava Müzesi');
    expect(b.enlem, isNotNull);
    expect(find.byKey(const ValueKey('geri-bildirim-tamam')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('menu-test-notlari')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Yesemek Açık Hava Müzesi'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('test-gonder')));
    await tester.pump();
    expect(paylasilan.single, contains('Yesemek Açık Hava Müzesi'));
    expect(paylasilan.single, contains('[Müze] İslahiye yolunda'));
  });

  testWidgets('menüden Favorilerim ve Radarım açılır, yer çıkarılır', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    final listelerim = Listelerim();
    final fav = pilotMekanlar[0], rad = pilotMekanlar[1];
    listelerim.favoriDegistir(fav.id);
    listelerim.radarDegistir(rad.id);
    final simdi = DateTime(2026, 12, 16, 14);
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: listelerim,
          mola: MolaKontrol(saat: () => simdi),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          testNotlari: TestNotlari(saat: () => simdi),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(oturulan);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('menu-listelerim')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('favori-satir-${fav.id}')), findsOneWidget);
    expect(find.byKey(ValueKey('radar-satir-${rad.id}')), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('favori-cikar-${fav.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('favori-satir-${fav.id}')), findsNothing);
    expect(listelerim.favorideMi(fav.id), isFalse);
    expect(find.textContaining('Henüz favorin yok'), findsOneWidget);
  });

  testWidgets('gizlilik sayfası konumun telefonda kaldığını söyler', (
    tester,
  ) async {
    await ac(tester);
    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('menu-gizlilik')));
    await tester.pumpAndSettle();
    expect(find.text('Konumun telefonundan çıkmıyor'), findsOneWidget);
    expect(find.text('Harita görüntüsü internetten gelir'), findsOneWidget);
  });

  testWidgets('yerin sayfasından "kültürel değil" bildirilir', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final n = TestNotlari();
    final m = yer('zincirli-bedesten');
    await tester.pumpWidget(
      MaterialApp(
        home: MekanDetayEkrani(
          mekan: m,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          testNotlari: n,
        ),
      ),
    );
    final dugme = find.byKey(const ValueKey('bildir-kulturel-degil'));
    await tester.scrollUntilVisible(dugme, 300);
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(find.textContaining(m.ad), findsWidgets);
    await tester.enterText(
      find.byKey(const ValueKey('geri-bildirim-notu')),
      'Artık zincir mağaza',
    );
    await tester.tap(find.byKey(const ValueKey('geri-bildirim-kaydet')));
    await tester.pumpAndSettle();
    expect(n.bildirimler.single.mekanId, m.id);
    expect(n.bildirimler.single.not, 'Artık zincir mağaza');
  });

  testWidgets('menüden İngilizceye ve geri Türkçeye geçilir', (tester) async {
    SharedPreferences.setMockInitialValues({});
    addTearDown(() => dilAyari.value = Dil.tr);
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: kaynak,
        karoGoster: false,
        tanitimDeposu: BellekTanitimDeposu(gorulduMu: true),
      ),
    );
    await tester.pump();
    kaynak.git(oturulan);
    await tester.pumpAndSettle();
    expect(find.text('Filtre'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('menu-dil')));
    await tester.pumpAndSettle();
    expect(ingilizceMi, isTrue);
    expect(find.text('Filter'), findsOneWidget);
    expect(find.textContaining('Around me'), findsOneWidget);
    expect((await SharedPreferences.getInstance()).getString('mola.dil'), 'en');

    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    expect(find.text('Privacy'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('menu-dil')));
    await tester.pumpAndSettle();
    expect(find.text('Filtre'), findsOneWidget);
  });

  testWidgets('ilk açılışta tanıtım bir kez gösterilir, sonra harita gelir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final depo = BellekTanitimDeposu();
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyusKaynagi(),
        karoGoster: false,
        tanitimDeposu: depo,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ekrana değil, şehre bak'), findsOneWidget);
    expect(find.byKey(const ValueKey('menu')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('tanitim-ileri')));
    await tester.pumpAndSettle();
    expect(find.text('Konumun neden lazım'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tanitim-ileri')));
    await tester.pumpAndSettle();
    expect(find.text('Keşfetmeye başla'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tanitim-ileri')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('menu')), findsOneWidget);
    expect(depo.gorulduMu, isTrue);

    // Görüldüyse bir daha çıkmaz.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyusKaynagi(),
        karoGoster: false,
        tanitimDeposu: depo,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tanitim-ileri')), findsNothing);
    expect(find.byType(TanitimEkrani), findsNothing);
  });

  testWidgets('radardaki yerlerin şehrine gelince karşılar ve listeyi açar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    final listelerim = Listelerim()
      ..radarDegistir('gaziantep-kalesi')
      ..radarDegistir('bayazhan-kent-muzesi');
    final karsilama = Karsilama();
    await karsilama.yukle();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: listelerim,
          mola: MolaKontrol(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          karsilama: karsilama,
        ),
      ),
    );
    await tester.pump();
    // İstanbul'dayken haber yok.
    kaynak.git(const LatLng(41.0207, 28.5856));
    await tester.pump();
    expect(find.byKey(const ValueKey('radar-karsilama')), findsNothing);
    // Gaziantep'e inince bir kez.
    kaynak.git(oturulan);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('radar-karsilama')), findsOneWidget);
    expect(find.textContaining('Radarındaki yerlerin şehrindesin'), findsOne);
    await tester.tap(find.text('Göster'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('radar-listesi')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('radar-gaziantep-kalesi')),
      findsOneWidget,
    );
  });

  testWidgets('ekran okuyucu pinleri adı, türü ve uzaklığıyla okur', (
    tester,
  ) async {
    final anlam = tester.ensureSemantics();
    await ac(tester);
    await mesafeSec(tester, 500);
    final pin = find.bySemanticsLabel(RegExp(r', .* uzakta'));
    expect(pin, findsWidgets);
    expect(find.bySemanticsLabel('Bulunduğun yer'), findsOneWidget);
    anlam.dispose();
  });

  test('pin etiketi kapalı, uğranmış ve kümeyi söyler', () {
    final m = yer('gaziantep-kalesi');
    expect(
      pinEtiketi(YakinMekan(m, 120), digerSayisi: 2, ugrandi: true),
      '${m.ad}, ${m.tur.etiket}, 120 m uzakta, uğradın, yanında 2 yer daha',
    );
    expect(pinEtiketi(YakinMekan(m, -1)), '${m.ad}, ${m.tur.etiket}');
  });
}
