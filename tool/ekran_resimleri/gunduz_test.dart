// Gündüz görünümünde ana ekranların telefon boyutunda resimleri. Çalıştırma:
//   flutter test --update-goldens tool/ekran_resimleri/gunduz_test.dart
// Resimler tool/ekran_resimleri/resim/ altına yazılır. Normal testlere dahil
// değildir.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/gorunum.dart';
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

  testWidgets('gündüz ekranları', (t) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);
    gorunumAyari.value = Gorunum.gunduz;
    paletiGuncelle(DateTime.now());
    addTearDown(() {
      gorunumAyari.value = Gorunum.gece;
      paletiGuncelle(DateTime.now());
    });
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
        karoGoster: false,
      ),
    );
    await _bekle(t, 1500);
    for (final metin in ['Başla', 'Geç', 'Atla', 'Devam']) {
      final f = find.text(metin);
      if (f.evaluate().isNotEmpty) {
        await t.tap(f.first, warnIfMissed: false);
        await _bekle(t);
      }
    }
    await _bekle(t, 1500);
    await _resim(t, 'g1_harita');
    final pin = find.byKey(const ValueKey('pin-gaziantep-kalesi'));
    for (
      var i = 0;
      i < 4 && find.byKey(const ValueKey('panel-gotur')).evaluate().isEmpty;
      i++
    ) {
      final hedef = pin.evaluate().isNotEmpty
          ? pin
          : find.byKey(const ValueKey('uye-gaziantep-kalesi'));
      if (hedef.evaluate().isEmpty) break;
      await t.tap(hedef.first, warnIfMissed: false);
      await _bekle(t);
      final secim = find.byKey(const ValueKey('secim-gaziantep-kalesi'));
      if (secim.evaluate().isNotEmpty) {
        await t.tap(secim, warnIfMissed: false);
        await _bekle(t);
      }
    }
    if (find.byKey(const ValueKey('panel-gotur')).evaluate().isNotEmpty) {
      final secim = find.byKey(const ValueKey('secim-gaziantep-kalesi'));
      if (secim.evaluate().isNotEmpty) {
        await t.tap(secim, warnIfMissed: false);
        await _bekle(t);
      }
      await _resim(t, 'g2_yer_penceresi');
      final baslik = find.byKey(
        const ValueKey('panel-baslik-gaziantep-kalesi'),
      );
      if (baslik.evaluate().isNotEmpty) {
        await t.drag(baslik, const Offset(0, -1600));
        await _bekle(t);
        await _resim(t, 'g2b_yer_tam');
        await t.drag(find.byType(ListView).last, const Offset(0, -900));
        await _bekle(t);
        await _resim(t, 'g2c_yer_kaymis');
      }
      Navigator.of(t.element(find.byKey(const ValueKey('panel-gotur')))).pop();
      await _bekle(t);
    }
    await t.tap(find.byKey(const ValueKey('menu')));
    await _bekle(t);
    await _resim(t, 'g3_menu');
    final ayarlar = find.byKey(const ValueKey('menu-bolum-ayarlar'));
    if (ayarlar.evaluate().isNotEmpty) {
      await t.ensureVisible(ayarlar);
      await _bekle(t);
      await t.tap(ayarlar);
      await _bekle(t);
      await t.ensureVisible(find.byKey(const ValueKey('menu-gorunum')));
      await _bekle(t);
      await _resim(t, 'g4_ayarlar');
    }
    final kesif = find.byKey(const ValueKey('menu-bolum-kesif'));
    if (find.byKey(const ValueKey('menu-sehir')).evaluate().isEmpty &&
        kesif.evaluate().isNotEmpty) {
      await t.ensureVisible(kesif);
      await _bekle(t);
      await t.tap(kesif);
      await _bekle(t);
    }
    final sehir = find.byKey(const ValueKey('menu-sehir'));
    if (sehir.evaluate().isNotEmpty) {
      await t.ensureVisible(sehir);
      await _bekle(t);
      await t.tap(sehir, warnIfMissed: false);
      await _bekle(t, 1000);
      await _resim(t, 'g5_sehir');
    }
  });
}
