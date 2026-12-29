import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

import '../yardimci/ust_arayuz.dart';

void main() {
  testWidgets('Kaç dakikam var? menüden seçilir, sonuç söylenir', (t) async {
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
        karoGoster: false,
      ),
    );
    await t.pump();
    await t.pump();
    await menuyuAc(t);
    final secenek = find.byKey(const ValueKey('menu-kac-dakikam'));
    await t.ensureVisible(secenek);
    await t.pumpAndSettle();
    await t.tap(secenek);
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('kac-dakika-60')));
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final hazir = find.byKey(const ValueKey('kac-dakika-hazir'));
    final bos = find.byKey(const ValueKey('kac-dakika-bos'));
    expect(
      hazir.evaluate().isNotEmpty || bos.evaluate().isNotEmpty,
      isTrue,
      reason: find
          .descendant(of: find.byType(SnackBar), matching: find.byType(Text))
          .evaluate()
          .map((e) => (e.widget as Text).data)
          .join(),
    );
    await t.pumpAndSettle(const Duration(seconds: 5));
  });
}
