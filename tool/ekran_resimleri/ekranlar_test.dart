// Kullanım kolaylığı incelemesi için ana ekranların telefon boyutunda
// resimleri. Çalıştırma:
//   flutter test --update-goldens tool/ekran_resimleri/ekranlar_test.dart
// Resimler tool/ekran_resimleri/resim/ altına yazılır. Normal testlere dahil
// değildir.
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

Future<void> _resim(WidgetTester t, String ad) async {
  await expectLater(
    find.byType(MolaUygulamasi),
    matchesGoldenFile('resim/$ad.png'),
  );
}

void main() {
  setUpAll(() async {
    final m =
        '${Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter'}'
        '/bin/cache/artifacts/material_fonts';
    await _font('MaterialIcons', ['$m/MaterialIcons-Regular.otf']);
    await _font('Roboto', ['$m/Roboto-Regular.ttf', '$m/Roboto-Medium.ttf']);
    await _font('IBMPlexSans', [
      'assets/fonts/IBMPlexSans-Regular.ttf',
      'assets/fonts/IBMPlexSans-Medium.ttf',
      'assets/fonts/IBMPlexSans-SemiBold.ttf',
    ]);
    await _font('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
  });

  testWidgets('ana ekranlar', (t) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
        karoGoster: false,
      ),
    );
    await _bekle(t, 1500);
    await _resim(t, '01_acilis');

    // Tanıtım varsa geç.
    for (final metin in ['Başla', 'Geç', 'Atla', 'Devam']) {
      final f = find.text(metin);
      if (f.evaluate().isNotEmpty) {
        await t.tap(f.first, warnIfMissed: false);
        await _bekle(t);
      }
    }
    await _bekle(t, 1500);
    await _resim(t, '02_harita');

    final pin = find.byKey(const ValueKey('pin-gaziantep-kalesi'));
    if (pin.evaluate().isNotEmpty) {
      await t.tap(pin, warnIfMissed: false);
      await _bekle(t);
      await _resim(t, '03_yer_penceresi');
      final secim = find.byKey(const ValueKey('secim-gaziantep-kalesi'));
      if (secim.evaluate().isNotEmpty) {
        await t.tap(secim, warnIfMissed: false);
        await _bekle(t);
        await _resim(t, '03b_yer_penceresi');
      }
      final detay = find.text('Detaylar');
      if (detay.evaluate().isNotEmpty) {
        await t.tap(detay.first, warnIfMissed: false);
        await _bekle(t);
        await _resim(t, '04_yer_detay');
        await t.pageBack();
        await _bekle(t);
      }
      await t.tapAt(const Offset(200, 100));
      await _bekle(t);
    }

    final menu = find.byKey(const ValueKey('menu'));
    if (menu.evaluate().isNotEmpty) {
      await t.tap(menu);
      await _bekle(t);
      await _resim(t, '05_menu');
      await t.drag(find.byType(Scrollable).last, const Offset(0, -700));
      await _bekle(t);
      await _resim(t, '06_menu_alt');
      final kesifBolumu = find.byKey(const ValueKey('menu-bolum-kesif'));
      if (find.byKey(const ValueKey('menu-sehir')).evaluate().isEmpty &&
          kesifBolumu.evaluate().isNotEmpty) {
        await t.ensureVisible(kesifBolumu);
        await _bekle(t);
        await t.tap(kesifBolumu);
        await _bekle(t);
      }
      final sehir = find.byKey(const ValueKey('menu-sehir'));
      if (sehir.evaluate().isNotEmpty) {
        await t.ensureVisible(sehir);
        await _bekle(t);
        await t.tap(sehir, warnIfMissed: false);
        await _bekle(t, 1000);
        await _resim(t, '07_sehir');
        for (var i = 0; i < 3; i++) {
          await t.drag(
            find
                .byWidgetPredicate(
                  (w) =>
                      w is Scrollable && w.axisDirection == AxisDirection.down,
                )
                .last,
            const Offset(0, -1500),
          );
          await _bekle(t);
          await _resim(t, '07_sehir_${i + 2}');
        }
        Navigator.of(t.element(find.byKey(const ValueKey('sehir-sayfasi'))))
            .pop();
        await _bekle(t);
      }
    }
    for (final (anahtar, ad) in [
      ('bolge-sec', '08_cevrem'),
      ('filtre', '09_filtre'),
    ]) {
      final f = find.byKey(ValueKey(anahtar));
      if (f.evaluate().isNotEmpty) {
        await t.tap(f.first, warnIfMissed: false);
        await _bekle(t);
        await _resim(t, ad);
        await t.tapAt(const Offset(200, 120));
        await _bekle(t);
      }
    }
    for (final (anahtar, ad) in [
      ('menu-puanlar', '10_puanlarim'),
      ('menu-gizlilik', '11_gizlilik'),
      ('menu-hava', '12_hava'),
      ('menu-listelerim', '13_listelerim'),
    ]) {
      await t.tap(find.byKey(const ValueKey('menu')));
      await _bekle(t);
      final f = find.byKey(ValueKey(anahtar));
      if (f.evaluate().isEmpty) {
        await t.drag(find.byType(Scrollable).last, const Offset(0, -900));
        await _bekle(t);
      }
      if (f.evaluate().isNotEmpty) {
        await t.tap(f.first, warnIfMissed: false);
        await _bekle(t, 1000);
        await _resim(t, ad);
        await t.pageBack();
        await _bekle(t);
      } else {
        await t.tapAt(const Offset(200, 60));
        await _bekle(t);
      }
    }
  });
}
