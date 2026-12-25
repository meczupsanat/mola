// Büyük yazı boyutunda (sistem ayarı 1,5 kat) ana ekran ve yer penceresi.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

Future<void> _font(String aile, List<String> yollar) async {
  final y = FontLoader(aile);
  for (final p in yollar) {
    y.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await y.load();
}

Future<void> _bekle(WidgetTester t, [int ms = 600]) async {
  await t.pump();
  await t.pump(Duration(milliseconds: ms));
  await t.pump(Duration(milliseconds: ms));
}

void main() {
  setUpAll(() async {
    const m = '/opt/flutter/bin/cache/artifacts/material_fonts';
    await _font('MaterialIcons', ['$m/MaterialIcons-Regular.otf']);
    await _font('IBMPlexSans', [
      'assets/fonts/IBMPlexSans-Regular.ttf',
      'assets/fonts/IBMPlexSans-Medium.ttf',
      'assets/fonts/IBMPlexSans-SemiBold.ttf',
    ]);
    await _font('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
  });

  testWidgets('büyük yazı', (t) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.625;
    t.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
        karoGoster: false,
      ),
    );
    await _bekle(t, 1500);
    await expectLater(
      find.byType(MolaUygulamasi),
      matchesGoldenFile('resim/20_buyuk_harita.png'),
    );
    await t.tap(
      find.byKey(const ValueKey('pin-gaziantep-kalesi')),
      warnIfMissed: false,
    );
    await _bekle(t);
    final s = find.byKey(const ValueKey('secim-gaziantep-kalesi'));
    if (s.evaluate().isNotEmpty) {
      await t.tap(s, warnIfMissed: false);
      await _bekle(t);
    }
    await expectLater(
      find.byType(MolaUygulamasi),
      matchesGoldenFile('resim/21_buyuk_panel.png'),
    );
  });
}
