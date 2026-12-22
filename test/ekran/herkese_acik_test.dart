import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/harita/mapbox_zemin.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

import 'harita_ekrani_test.dart' show ac, yereDokun;

void main() {
  testWidgets('ekran okuyucu açıkken yakındaki yerler liste olarak açılır', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(accessibleNavigation: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await ac(tester, gaziantepMerkez);
    final dugme = find.byKey(const ValueKey('yakindaki-yerler'));
    expect(dugme, findsOneWidget);
    await tester.tap(dugme);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('yakindaki-listesi')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('yakindaki-gaziantep-kalesi')),
      findsOneWidget,
    );
  });

  testWidgets('ekran okuyucu kapalıyken fazladan düğme çıkmaz', (tester) async {
    await ac(tester, gaziantepMerkez);
    expect(find.byKey(const ValueKey('yakindaki-yerler')), findsNothing);
    expect(MapboxKamera.hareketAzalt, isFalse);
  });

  testWidgets('telefonda yazı çok büyükken yer penceresi taşmaz', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await ac(tester, gaziantepMerkez);
    tester.view.physicalSize = const Size(412, 915);
    await tester.pumpAndSettle();
    await yereDokun(tester, 'gaziantep-kalesi');
    expect(tester.takeException(), isNull);
  });

  testWidgets('hareket azaltılınca harita kamerası kaymadan atlar', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await ac(tester, gaziantepMerkez);
    expect(MapboxKamera.hareketAzalt, isTrue);
  });
}
