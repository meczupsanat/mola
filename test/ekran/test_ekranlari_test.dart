import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/ekran/test_ekranlari.dart';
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
  late DateTime simdi;
  late List<String> paylasilan;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    simdi = DateTime(2026, 12, 16, 14);
    notlar = TestNotlari(saat: () => simdi);
    paylasilan = [];
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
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

  testWidgets('saatlik oturuş haberinden sonra kalkıp yürümek masa kalkışı '
      'sayılır', (tester) async {
    await ac(tester);
    // Bir saat yerinde oturur; telefon birkaç metre kayar.
    for (var i = 1; i <= 6; i++) {
      simdi = simdi.add(const Duration(minutes: 10));
      kaynak.git(
        LatLng(
          oturulan.latitude + (i.isEven ? 0.00002 : 0),
          oturulan.longitude,
        ),
      );
      await tester.pump();
    }
    expect(notlar.sayi(OlayTuru.oturusHaberi), 1);
    expect(notlar.sayi(OlayTuru.masadanKalkti), 0);
    // Güneye 900 m yürür: saniyede 1,2 m, 20 m'lik adımlar.
    for (var i = 1; i <= 45; i++) {
      simdi = simdi.add(const Duration(milliseconds: 16667));
      kaynak.git(LatLng(oturulan.latitude - 0.00018 * i, oturulan.longitude));
      await tester.pump();
    }
    expect(notlar.sayi(OlayTuru.masadanKalkti), 1);
    expect(notlar.kalkisOrani, 100);
    expect(notlar.disaAktar(), contains('Haberden sonra kalkıp yürüyen: 1'));
    await tester.pumpAndSettle(const Duration(seconds: 15));
  });

  testWidgets('menü en üstte 112 ve KADES, sonra üç başlıkla açılır', (
    tester,
  ) async {
    await ac(tester);
    expect(find.byTooltip('Menü'), findsOneWidget);
    await menuyuAc(tester);
    double y(String k) => tester.getTopLeft(find.byKey(ValueKey(k))).dy;
    expect(y('menu-112'), lessThan(y('menu-kades')));
    expect(find.text('KEŞİF'), findsOneWidget);
    expect(find.text('BENİM'), findsOneWidget);
    expect(find.text('AYARLAR'), findsOneWidget);
    expect(y('menu-kades'), lessThan(tester.getTopLeft(find.text('KEŞİF')).dy));
    // Onay ekranı yalnız yöneticiye görünür.
    expect(find.byKey(const ValueKey('menu-onay')), findsNothing);
  });

  testWidgets('menüden eksik yer bildirilir ve notlar gönderilir', (
    tester,
  ) async {
    await ac(tester);
    await menuyuAc(tester);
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

    await menuyuAc(tester);
    await tester.tap(find.byKey(const ValueKey('menu-test-notlari')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Yesemek Açık Hava Müzesi'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('test-gonder')));
    await tester.pump();
    expect(paylasilan.single, contains('Yesemek Açık Hava Müzesi'));
    expect(paylasilan.single, contains('[Müze] İslahiye yolunda'));
  });

  testWidgets('menüden Sevdiklerim ve Radarım açılır, yer çıkarılır', (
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

    // Şehre geliş haberi alt bandın üstünden kalksın.
    ScaffoldMessenger.of(
      tester.element(find.byKey(const ValueKey('bant-listelerim'))),
    ).clearSnackBars();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bant-listelerim')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('favori-satir-${fav.id}')), findsOneWidget);
    expect(find.byKey(ValueKey('radar-satir-${rad.id}')), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('favori-cikar-${fav.id}')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('favori-satir-${fav.id}')), findsNothing);
    expect(listelerim.favorideMi(fav.id), isFalse);
    expect(find.textContaining('Henüz sevdiğin bir yer yok'), findsOneWidget);
  });

  testWidgets('gizlilik sayfası konumun nerede işlendiğini söyler', (
    tester,
  ) async {
    await ac(tester);
    await menuyuAc(tester);
    await tester.tap(find.byKey(const ValueKey('menu-gizlilik')));
    await tester.pumpAndSettle();
    expect(find.text("Konumun MOLA'da saklanmaz"), findsOneWidget);
    expect(find.text('Harita görüntüsü internetten gelir'), findsOneWidget);
    final kvkk = find.byKey(const ValueKey('gizlilik-kvkk'));
    await tester.scrollUntilVisible(kvkk, 300);
    await tester.tap(kvkk);
    await tester.pumpAndSettle();
    expect(find.text('1. Veri sorumlusu'), findsOneWidget);
    expect(find.textContaining('6698 sayılı'), findsOneWidget);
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

  testWidgets('menüden İngilizceye, Arapçaya ve geri Türkçeye geçilir', (
    tester,
  ) async {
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
    expect(find.text('Kategori'), findsOneWidget);

    Future<void> sec(Dil d) async {
      await menuyuAc(tester);
      await tester.tap(find.byKey(const ValueKey('menu-dil')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('dil-${d.name}')));
      await tester.pumpAndSettle();
    }

    await sec(Dil.en);
    expect(ingilizceMi, isTrue);
    expect(find.text('Category'), findsOneWidget);
    expect(find.textContaining('Around me'), findsOneWidget);
    expect((await SharedPreferences.getInstance()).getString('mola.dil'), 'en');

    await sec(Dil.ar);
    expect(arapcaMi, isTrue);
    expect(find.text('الفئة'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('الفئة'))),
      TextDirection.rtl,
    );

    await sec(Dil.tr);
    expect(find.text('Kategori'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('Kategori'))),
      TextDirection.ltr,
    );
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
    expect(find.text('Yürü ve keşfet'), findsOneWidget);
    expect(find.byKey(const ValueKey('menu')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('tanitim-ileri')));
    await tester.pumpAndSettle();
    expect(find.text('Dinle'), findsOneWidget);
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
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => DateTime(2027, 7, 20, 14),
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
    expect(
      find.textContaining('Bu şehirde gitmek istediğin yerler var'),
      findsOne,
    );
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
    final m = yer('pierre-loti-tepesi');
    expect(
      pinEtiketi(YakinMekan(m, 120), digerSayisi: 2, ugrandi: true),
      '${m.ad}, ${m.tur.etiket}, 120 m uzakta, uğradın, yanında 2 yer daha',
    );
    expect(pinEtiketi(YakinMekan(m, -1)), '${m.ad}, ${m.tur.etiket}');
  });

  testWidgets('Deneme notlarım yayın sürümünde yalnız yöneticiye görünür', (
    tester,
  ) async {
    Future<void> acMenu({
      required bool yonetici,
      bool? denemeNotlariGoster,
    }) async {
      final notlar = TestNotlari(saat: () => DateTime(2026, 12, 30, 12));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (ctx) => TextButton(
                key: const ValueKey('menu-ac-test'),
                onPressed: () => menuAc(
                  ctx,
                  testNotlari: notlar,
                  bakilanNokta: () => null,
                  paylas: (_) async {},
                  yonetici: yonetici,
                  denemeNotlariGoster: denemeNotlariGoster,
                ),
                child: const Text('Aç'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const ValueKey('menu-ac-test')));
      await tester.pumpAndSettle();
    }

    // Yayın sürümü (normal kullanıcı): gizli.
    await acMenu(yonetici: false, denemeNotlariGoster: false);
    expect(find.byKey(const ValueKey('menu-test-notlari')), findsNothing);
    Navigator.of(tester.element(find.byKey(const ValueKey('menu-112')))).pop();
    await tester.pumpAndSettle();

    // Yayın sürümü (yönetici) / açık izin: görünür.
    await acMenu(yonetici: true, denemeNotlariGoster: true);
    expect(find.byKey(const ValueKey('menu-test-notlari')), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const ValueKey('menu-112')))).pop();
    await tester.pumpAndSettle();

    // Geliştirme/test modunda varsayılan olarak görünür.
    await acMenu(yonetici: false);
    expect(find.byKey(const ValueKey('menu-test-notlari')), findsOneWidget);
  });

  testWidgets('menüde bölüm açılınca pencere büyümez; hız '
      'ölçer herkese açık', (tester) async {
    MenuBolumu.acikBolumler.clear();
    addTearDown(MenuBolumu.acikBolumler.clear);
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (ctx) => TextButton(
              key: const ValueKey('menu-ac-test'),
              onPressed: () => menuAc(
                ctx,
                testNotlari: TestNotlari(),
                bakilanNokta: () => null,
                paylas: (_) async {},
                puanlarAc: () {},
                rotalarimAc: () {},
                hatiraAc: () {},
                defterAc: () {},
                listelerimAc: () {},
                denemeNotlariGoster: false,
              ),
              child: const Text('Aç'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('menu-ac-test')));
    await tester.pumpAndSettle();
    final govde = find.byKey(const ValueKey('menu-govdesi'));
    final boy = tester.getRect(govde);
    final benim = find.byKey(const ValueKey('menu-bolum-benim'));
    await tester.ensureVisible(benim);
    await tester.pumpAndSettle();
    final yer = tester.getTopLeft(benim);
    await tester.tap(benim);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 30));
      expect(tester.getRect(govde), boy);
      expect(tester.getTopLeft(benim), yer);
    }
    final ayarlar = find.byKey(const ValueKey('menu-bolum-ayarlar'));
    await tester.ensureVisible(ayarlar);
    await tester.pumpAndSettle();
    await tester.tap(ayarlar);
    await tester.pumpAndSettle();
    final olcer = find.byKey(const ValueKey('menu-hiz-olc'));
    await tester.ensureVisible(olcer);
    await tester.pumpAndSettle();
    expect(olcer, findsOneWidget);
  });
}
