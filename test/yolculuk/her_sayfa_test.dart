// Yolculuk 5: menüdeki her sayfayı üç dilde, küçük telefonda ve büyük
// yazıyla açar; taşma ya da hata olmamalı.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/main.dart';

import '../yardimci/ust_arayuz.dart' show mesafeSec;
import 'sahte_sunucu.dart';
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

/// Dışarıya çıkan (KADES), yalnız açıp kapatan (takip), haritada nokta
/// seçtiren (eksik yer) ve yöneticiye özel satırlar dışında menünün
/// sayfaları.
const sayfalar = [
  'menu-sehir',
  'menu-paylasimlar',
  'menu-hava',
  'menu-goster',
  'menu-oylama',
  'menu-oneri-kutusu',
  'puanlarim',
  'menu-rotalarim',
  'menu-hatira',
  'menu-hassasiyet',
  'menu-muzekart',
  'menu-harita-gorunumu',
  'menu-dil',
  'menu-gizlilik',
];

Future<void> gez(
  WidgetTester tester, {
  required Dil dil,
  required Size boyut,
  required double yazi,
}) async {
  final sahte = SahteSupabase();
  tester.view.physicalSize = boyut;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  dilAyari.sec(dil, kaydet: false);
  addTearDown(() => dilAyari.sec(Dil.tr, kaydet: false));
  tester.platformDispatcher.textScaleFactorTestValue = yazi;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: YuruyenKonum(kale),
      karoGoster: false,
      saat: Saat(DateTime(2027, 1, 9, 13)).call,
      sunucu: sahte.sunucu(),
    ),
  );
  await tester.pump();
  await tester.pump();
  await haberlerKapansin(tester);
  expect(tester.takeException(), isNull, reason: 'ana ekran');
  for (final s in sayfalar) {
    await menudenSec(tester, s);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: '${dil.name} $s');
    await geri(tester);
    await tester.pumpAndSettle();
  }
  // Menü kendiliğinden yeniden açıldıysa kapat.
  if (find.byKey(const ValueKey('menu-bolum-kesif')).evaluate().isNotEmpty) {
    await geri(tester);
  }
  await haberlerKapansin(tester);
  // Yer penceresi ve detayı.
  await yereDokun(tester, 'emine-gogus-mutfak-muzesi');
  expect(tester.takeException(), isNull, reason: '${dil.name} yer penceresi');
  await panelBuyut(tester);
  expect(tester.takeException(), isNull, reason: '${dil.name} detay');
}

Future<void> yerleriGez(
  WidgetTester tester, {
  required Dil dil,
  required Size boyut,
  required double yazi,
}) async {
  final sahte = SahteSupabase();
  tester.view.physicalSize = boyut;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  dilAyari.sec(dil, kaydet: false);
  addTearDown(() => dilAyari.sec(Dil.tr, kaydet: false));
  tester.platformDispatcher.textScaleFactorTestValue = yazi;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: YuruyenKonum(kale),
      karoGoster: false,
      saat: Saat(DateTime(2027, 1, 9, 13)).call,
      sunucu: sahte.sunucu(),
    ),
  );
  await tester.pump();
  await tester.pump();
  await haberlerKapansin(tester);
  await mesafeSec(tester, 500);
  await tester.pumpAndSettle();
  // Haritada görünen yerlerden ilk sekizi.
  final yerler = <String>[
    for (final e
        in find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('pin-') &&
                  (w.key! as ValueKey<String>).value != 'pin-adet',
            )
            .evaluate())
      (e.widget.key! as ValueKey<String>).value.substring(4),
  ].take(8).toList();
  expect(yerler, isNotEmpty);
  for (final id in yerler) {
    await yereDokun(tester, id);
    expect(tester.takeException(), isNull, reason: '${dil.name} $id pencere');
    await panelBuyut(tester);
    expect(tester.takeException(), isNull, reason: '${dil.name} $id detay');
    await geri(tester);
    if (find.byKey(const ValueKey('panel-gotur')).evaluate().isNotEmpty) {
      await geri(tester);
    }
    // Harita yere yaklaştı; konuma dönülür.
    await tester.tap(find.byIcon(Icons.my_location).last);
    await tester.pumpAndSettle();
  }
}

void main() {
  setUp(() => WidgetController.hitTestWarningShouldBeFatal = true);

  testWidgets('Türkçe, büyük telefon', (t) async {
    await gez(t, dil: Dil.tr, boyut: const Size(1080, 2340), yazi: 1);
  });
  testWidgets('Türkçe, küçük telefon, büyük yazı', (t) async {
    await gez(t, dil: Dil.tr, boyut: const Size(1080, 1920), yazi: 1.3);
  });
  // Android'in en büyük yazı boyu 2 kata kadar çıkar.
  testWidgets('Türkçe, küçük telefon, en büyük yazı', (t) async {
    await gez(t, dil: Dil.tr, boyut: const Size(1080, 1920), yazi: 2.0);
  });
  testWidgets('Arapça, küçük telefon, en büyük yazı', (t) async {
    await gez(t, dil: Dil.ar, boyut: const Size(1080, 1920), yazi: 2.0);
  });
  testWidgets('İngilizce, küçük telefon', (t) async {
    await gez(t, dil: Dil.en, boyut: const Size(1080, 1920), yazi: 1);
  });
  testWidgets('Arapça, büyük telefon', (t) async {
    await gez(t, dil: Dil.ar, boyut: const Size(1080, 2340), yazi: 1);
  });
  testWidgets('yerler: Türkçe, küçük telefon, büyük yazı', (t) async {
    await yerleriGez(t, dil: Dil.tr, boyut: const Size(1080, 1920), yazi: 1.3);
  });
  testWidgets('yerler: Türkçe, en büyük yazı', (t) async {
    await yerleriGez(t, dil: Dil.tr, boyut: const Size(1080, 1920), yazi: 2.0);
  });
  testWidgets('yerler: İngilizce, küçük telefon', (t) async {
    await yerleriGez(t, dil: Dil.en, boyut: const Size(1080, 1920), yazi: 1);
  });
  testWidgets('yerler: Arapça', (t) async {
    await yerleriGez(t, dil: Dil.ar, boyut: const Size(1080, 2340), yazi: 1);
  });
  testWidgets('akışlar: rota, arama, filtre, nabız; büyük yazı', (t) async {
    final sahte = SahteSupabase();
    t.view.physicalSize = const Size(1080, 1920);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyenKonum(kale),
        karoGoster: false,
        saat: Saat(DateTime(2027, 1, 9, 13)).call,
        sunucu: sahte.sunucu(),
      ),
    );
    await t.pump();
    await t.pump();
    await haberlerKapansin(t);
    await mesafeSec(t, 500);
    await t.pumpAndSettle();

    // İki yeri rotaya ekle, Rotam penceresi, Kaydet.
    for (final id in ['gaziantep-kalesi', 'emine-gogus-mutfak-muzesi']) {
      await yereDokun(t, id);
      await dokun(t, find.byKey(const ValueKey('panel-rota')));
      await geri(t);
    }
    expect(t.takeException(), isNull, reason: 'rotaya ekle');
    await dokun(t, find.byKey(const ValueKey('rotam')));
    expect(t.takeException(), isNull, reason: 'Rotam penceresi');
    await dokun(t, find.byKey(const ValueKey('rotam-kaydet')));
    await t.enterText(find.byKey(const ValueKey('rota-adi')), 'Kale turu');
    await dokun(t, find.byKey(const ValueKey('rota-adi-tamam')));
    expect(t.takeException(), isNull, reason: 'rota kaydı');
    expect(find.text('Kayıtlı'), findsOneWidget);
    await dokun(t, find.byKey(const ValueKey('rotam-paylas')));
    expect(find.byKey(const ValueKey('rota-gezginlerle')), findsOneWidget);
    expect(t.takeException(), isNull, reason: 'paylaşma paneli');
    await geri(t);
    await geri(t);

    // Rotalarım: kayıtlı rota görünür.
    await menudenSec(t, 'menu-rotalarim');
    expect(find.text('Kale turu'), findsOneWidget);
    expect(t.takeException(), isNull, reason: 'Rotalarım');
    await geri(t);
    if (find.byKey(const ValueKey('menu-bolum-kesif')).evaluate().isNotEmpty) {
      await geri(t);
    }

    // Arama ve filtre.
    await t.enterText(find.byKey(const ValueKey('arama')), 'han');
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull, reason: 'arama');
    await t.enterText(find.byKey(const ValueKey('arama')), '');
    FocusManager.instance.primaryFocus?.unfocus();
    await t.pumpAndSettle();
    await dokun(t, find.byKey(const ValueKey('filtre')));
    expect(find.byKey(const ValueKey('filtre-sayfasi')), findsOneWidget);
    expect(t.takeException(), isNull, reason: 'filtre');
    await geri(t);

    // Şehrin nabzı: Akış açılır, doğrudan Akış içinde anlık not yaz, tüm sekmeler.
    await dokun(t, find.byKey(const ValueKey('sehrin-nabzi')));
    expect(find.byKey(const ValueKey('nabiz-tumu-akisi')), findsOneWidget);
    await dokun(t, find.textContaining('anlık bir not'));
    expect(find.byKey(const ValueKey('anlik-not-metin')), findsOneWidget);
    await t.enterText(
      find.byKey(const ValueKey('anlik-not-metin')),
      'Kalenin surlarında rüzgâr var, sıkı giyinin.',
    );
    await dokun(t, find.byKey(const ValueKey('anlik-not-paylas')));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(sahte.notlar, hasLength(1));
    for (final s in [
      'nabiz-rotalar',
      'nabiz-yuruyusler',
      'nabiz-anlatimlar',
      'nabiz-fotograflar',
      'nabiz-ses',
      'nabiz-oneri',
      'nabiz-akis',
    ]) {
      // Sekmenin yazısına dokunulur; simgeyle yazı arası boşluk sayılmaz.
      await dokun(
        t,
        find.descendant(
          of: find.byKey(ValueKey(s)),
          matching: find.byType(Text),
        ),
      );
      expect(t.takeException(), isNull, reason: 'nabız $s');
    }
    await geri(t);

    // Rotaya başla.
    await dokun(t, find.byKey(const ValueKey('rotam')));
    await dokun(t, find.byKey(const ValueKey('rotama-basla')));
    await t.pump(const Duration(seconds: 2));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull, reason: 'rotaya başla');
  });
}
