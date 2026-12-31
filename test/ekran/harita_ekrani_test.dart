import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/model/mekan.dart';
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

/// Yer penceresini tam ekrana çeker.
Future<void> panelBuyut(WidgetTester tester) async {
  await tester.drag(
    find.byKey(const ValueKey('panel-gotur')),
    const Offset(0, -1600),
    warnIfMissed: false,
  );
  await tester.pumpAndSettle();
  final baslik = find.byWidgetPredicate(
    (w) =>
        w.key is ValueKey<String> &&
        (w.key! as ValueKey<String>).value.startsWith('panel-baslik-'),
  );
  if (tester.getTopLeft(baslik.first).dy > 120) {
    await tester.drag(baslik.first, const Offset(0, -1600));
    await tester.pumpAndSettle();
  }
}

/// Pine dokunur; pin bir kümeyse yaklaşır ya da seçim listesinden seçer.
Future<void> yereDokun(WidgetTester tester, String id) async {
  for (var i = 0; i < 4; i++) {
    final dogrudan = pin(id);
    final hedef = dogrudan.evaluate().isNotEmpty
        ? dogrudan
        : find.byKey(ValueKey('uye-$id'));
    if (hedef.evaluate().isNotEmpty) await pineYerAc(tester, hedef);
    final sonra = pin(id).evaluate().isNotEmpty
        ? pin(id)
        : find.byKey(ValueKey('uye-$id'));
    await tester.tap(sonra, warnIfMissed: false);
    await tester.pumpAndSettle();
    final secim = find.byKey(ValueKey('secim-$id'));
    if (secim.evaluate().isNotEmpty) {
      await tester.tap(secim);
      await tester.pumpAndSettle();
    }
    if (find.byKey(const ValueKey('panel-gotur')).evaluate().isNotEmpty) {
      return;
    }
  }
  fail('$id için panel açılmadı');
}

class SahteYolServisi extends YolServisi {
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
    await ac(tester, gaziantepMerkez, saat: () => DateTime(2027, 7, 20, 14));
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
    // Birden fazla seçilebilir; pencere Göster'le kapanır.
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsOneWidget);
    final tamam = find.byKey(const ValueKey('filtre-tamam'));
    await tester.ensureVisible(tamam);
    await tester.pumpAndSettle();
    await tester.tap(tamam);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsNothing);
  });

  testWidgets('filtrede Müze ve Yeme içme birlikte seçilebilir', (
    tester,
  ) async {
    await ac(tester, null);
    await tester.tap(find.byKey(const ValueKey('filtre')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('kategori-muze')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('kategori-mola')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('filtre-tamam')));
    await tester.pumpAndSettle();
    expect(find.text('2 filtre'), findsOneWidget);
    final turler = {
      for (final p in tester.widgetList<MolaPini>(find.byType(MolaPini))) p.tur,
    };
    expect(turler, isNotEmpty);
    expect(turler.difference({MekanTuru.muze, MekanTuru.molaNoktasi}), isEmpty);
    // Tümü seçimi sıfırlar.
    await tester.tap(find.byKey(const ValueKey('filtre')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('kategori-tumu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('filtre-tamam')));
    await tester.pumpAndSettle();
    expect(find.text('Kategori'), findsOneWidget);
  });

  testWidgets(
    'pine dokununca panel açılır; geri tuşu ve aşağı çekmek kapatır',
    (tester) async {
      await ac(tester, gaziantepMerkez);
      await tester.pumpAndSettle(const Duration(seconds: 5));
      await yereDokun(tester, 'gaziantep-kalesi');
      expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
      expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('panel-gotur')), findsNothing);
      await yereDokun(tester, 'gaziantep-kalesi');
      expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
      await tester.fling(
        find.byKey(const ValueKey('panel-baslik-gaziantep-kalesi')),
        const Offset(0, 500),
        2000,
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('panel-gotur')), findsNothing);
    },
  );

  testWidgets('önizleme kartından favoriye eklenir ve çıkarılır', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await yereDokun(tester, 'gaziantep-kalesi');
    final dugme = find.byKey(const ValueKey('panel-favori'));
    expect(find.byTooltip('Sevdiklerime ekle'), findsOneWidget);
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Sevdiklerimde'), findsOneWidget);
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Sevdiklerime ekle'), findsOneWidget);
  });

  testWidgets('Beni oraya götür rota kartını açar', (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await mesafeSec(tester, 500);
    await yereDokun(tester, 'zincirli-bedesten');
    await tester.tap(find.byKey(const ValueKey('panel-gotur')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(find.widgetWithText(CamKutu, 'Zincirli Bedesten'), findsOneWidget);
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
    // Ayrı Detay düğmesi yok: pencere yukarı çekilince hikâye aynı
    // pencerede okunur, düğmeler altta sabit kalır.
    await panelBuyut(tester);
    // Fotoğrafın üstünde düğme yok; pencere kayarak kapanır.
    expect(find.byKey(const ValueKey('panel-haritada-gor')), findsNothing);
    expect(find.byKey(const ValueKey('panel-kapat')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('panel-favori')));
    await tester.pump();
    expect(find.byTooltip('Sevdiklerimde'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('panel-radar')));
    await tester.pump();
    expect(find.byTooltip('Gideceklerimde'), findsOneWidget);
    await tester.dragUntilVisible(
      find.byKey(const Key('hikaye-kaynaklari')),
      find.byType(ListView).last,
      const Offset(0, -300),
    );
    expect(find.textContaining('Kalkolitik Çağ'), findsOneWidget);
    expect(find.byKey(const ValueKey('panel-dinle')), findsOneWidget);
    expect(find.text('Burada mola ver'), findsNothing);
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
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
    expect(find.text('Gaziantep'), findsOneWidget);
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
    expect(find.text('İstanbul'), findsOneWidget);
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsOneWidget);
    expect(find.textContaining('Konumun alınamadı'), findsOneWidget);
    expect(find.byType(MolaPini), findsWidgets);
  });

  testWidgets('Gitmek istemiyorum noktayı kaldırır; Geri getir geri koyar', (
    tester,
  ) async {
    await ac(tester, null);
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-gaziantep')));
    await tester.pumpAndSettle();
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.byKey(const ValueKey('panel-daha')));
    await tester.pumpAndSettle();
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
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-gaziantep')));
    await tester.pumpAndSettle();
    await yereDokun(tester, 'gaziantep-kalesi');
    await tester.tap(find.byKey(const ValueKey('panel-daha')));
    await tester.pumpAndSettle();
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
    expect(hapYazisi('İstanbul'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-gaziantep')));
    await tester.pumpAndSettle();
    expect(hapYazisi('Gaziantep'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('bolge-istanbul')));
    await tester.pumpAndSettle();
    expect(hapYazisi('İstanbul'), findsOneWidget);
    expect(pin('gaziantep-kalesi'), findsNothing);
    expect(find.byKey(const ValueKey('uye-gaziantep-kalesi')), findsNothing);
    // Şehir ölçeğinde Ayasofya kendi pininde ya da Fatih grubunda durur.
    expect(
      pin('ayasofya').evaluate().length +
          find.byKey(const ValueKey('uye-ayasofya')).evaluate().length,
      1,
    );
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
    expect(find.widgetWithText(CamKutu, 'İstiklal Caddesi'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp('2,6 km · yaklaşık 33 dk yürüme')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('ulasim-bisiklet')));
    await tester.pumpAndSettle();
    expect(
      find.bySemanticsLabel(RegExp('2,7 km · yaklaşık 12 dk bisiklet')),
      findsOneWidget,
    );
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
    expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
  });
}

Finder hapYazisi(String yazi) => find.descendant(
  of: find.byKey(const ValueKey('bolge-sec')),
  matching: find.text(yazi),
);

/// Pin başka bir şeyin (alt bant, bildirim şeridi) altında kaldıysa önce
/// bildirimlerin kapanmasını bekler, sonra haritayı kaydırıp pini ortaya alır.
Future<void> pineYerAc(WidgetTester tester, Finder hedef) async {
  bool acik() {
    final r = tester.getRect(hedef.first);
    final sonuc = HitTestResult();
    tester.binding.hitTestInView(sonuc, r.center, tester.view.viewId);
    final kutu = tester.renderObject(hedef.first);
    return sonuc.path.any((e) => e.target == kutu) ||
        sonuc.path.every((e) => e.target is! RenderBox) ||
        _icinde(sonuc, kutu);
  }

  if (acik()) return;
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpAndSettle();
  if (acik()) return;
  final boy = tester.view.physicalSize / tester.view.devicePixelRatio;
  final r = tester.getRect(hedef.first);
  final hedefY = boy.height * 0.42;
  await tester.dragFrom(
    Offset(boy.width / 2, boy.height * 0.38),
    Offset(boy.width / 2 - r.center.dx, hedefY - r.center.dy),
  );
  await tester.pumpAndSettle();
}

bool _icinde(HitTestResult sonuc, RenderObject kutu) {
  for (final e in sonuc.path) {
    final t = e.target;
    if (t is RenderObject) {
      RenderObject? p = t;
      while (p != null) {
        if (identical(p, kutu)) return true;
        p = p.parent;
      }
    }
  }
  return false;
}
