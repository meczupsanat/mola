// Yolculuk 4: menü, öneri kutusu, gizlilik, dil değiştirme (İngilizce ve
// Arapça) ve her dilde ana ekranların taşmadan açılması.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../yardimci/ust_arayuz.dart' show mesafeSec;
import 'sahte_sunucu.dart';
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

Future<SahteSupabase> ac(WidgetTester tester) async {
  final sahte = SahteSupabase();
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  addTearDown(() => dilAyari.sec(Dil.tr, kaydet: false));
  final saat = Saat(DateTime(2027, 1, 9, 13));
  await tester.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: YuruyenKonum(kale),
      karoGoster: false,
      saat: saat.call,
      sunucu: sahte.sunucu(),
    ),
  );
  await tester.pump();
  await tester.pump();
  await haberlerKapansin(tester);
  return sahte;
}

Future<void> diliSec(WidgetTester tester, Dil d) async {
  await menudenSec(tester, 'menu-dil');
  await dokun(tester, find.byKey(ValueKey('dil-${d.name}')));
  await tester.pumpAndSettle();
}

/// Bir dilde ana ekranları sırayla açıp kapatır; taşma ya da hata olmamalı.
Future<void> ekranlariGez(WidgetTester tester, String dilAdi) async {
  await yereDokun(tester, 'emine-gogus-mutfak-muzesi');
  expect(tester.takeException(), isNull, reason: '$dilAdi: yer penceresi');
  await panelBuyut(tester);
  expect(tester.takeException(), isNull, reason: '$dilAdi: detay');
  await geri(tester);

  await menudenSec(tester, 'puanlarim');
  expect(tester.takeException(), isNull, reason: '$dilAdi: Puanlarım');
  await geri(tester);

  await menudenSec(tester, 'menu-sehir');
  expect(find.byKey(const ValueKey('damga-defteri')), findsOneWidget);
  expect(tester.takeException(), isNull, reason: '$dilAdi: şehir sayfası');
  await geri(tester);

  await menudenSec(tester, 'menu-paylasimlar');
  expect(find.byKey(const ValueKey('nabiz-tumu-akisi')), findsOneWidget);
  for (final s in [
    'rotalar',
    'yuruyusler',
    'anlatimlar',
    'fotograflar',
    'ses',
    'oneri',
  ]) {
    await dokun(tester, find.byKey(ValueKey('nabiz-$s')));
    expect(tester.takeException(), isNull, reason: '$dilAdi: nabız $s');
  }
  await geri(tester);

  await menudenSec(tester, 'menu-oneri-kutusu');
  expect(tester.takeException(), isNull, reason: '$dilAdi: öneri kutusu');
  await geri(tester);

  await menudenSec(tester, 'menu-gizlilik');
  expect(tester.takeException(), isNull, reason: '$dilAdi: gizlilik');
  await geri(tester);
}

void main() {
  setUp(() {
    WidgetController.hitTestWarningShouldBeFatal = true;
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('öneri kutusuna öneri yaz, listede gör', (tester) async {
    final sahte = await ac(tester);
    await menudenSec(tester, 'menu-oneri-kutusu');
    await dokun(tester, find.byKey(const ValueKey('oneri-yaz')));
    await tester.enterText(
      find.byKey(const ValueKey('oneri-baslik')),
      'Gece yürüyüşleri için aydınlık yol',
    );
    await tester.enterText(
      find.byKey(const ValueKey('oneri-aciklama')),
      'Akşam yürürken ışıklı sokakları önersin.',
    );
    await dokun(tester, find.byKey(const ValueKey('oneri-gonder')));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(sahte.oneriler, hasLength(1));
    expect(find.textContaining('Gece yürüyüşleri'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Türkçe, İngilizce ve Arapçada ana ekranlar taşmadan açılır', (
    tester,
  ) async {
    await ac(tester);
    await mesafeSec(tester, 500);
    await tester.pumpAndSettle();

    await ekranlariGez(tester, 'Türkçe');

    await diliSec(tester, Dil.en);
    expect(find.byKey(const ValueKey('menu')), findsOneWidget);
    await ekranlariGez(tester, 'English');

    await diliSec(tester, Dil.ar);
    final yon = Directionality.of(
      tester.element(find.byKey(const ValueKey('menu'))),
    );
    expect(yon, TextDirection.rtl);
    await ekranlariGez(tester, 'Arapça');
  });
}
