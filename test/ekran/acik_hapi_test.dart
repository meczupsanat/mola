import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  testWidgets('Açık hapı saati bilinmeyen ve kapalı yerleri gizler', (t) async {
    t.view.physicalSize = const Size(2000, 2000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
        karoGoster: false,
        saat: () => DateTime(2026, 12, 29, 3),
      ),
    );
    await t.pump();
    await t.pump();
    final kale = find.byKey(const ValueKey('pin-gaziantep-kalesi'));
    expect(kale, findsOneWidget);
    await t.tap(find.byKey(const ValueKey('acik-hapi')));
    await t.pump();
    // Gece 3'te kale kapalı; pini gizlenir, not gösterilir.
    expect(kale, findsNothing);
    expect(
      find.text('Saati bilinmeyen yerler bu filtrede gösterilmiyor.'),
      findsOneWidget,
    );
    await t.tap(find.byKey(const ValueKey('acik-hapi')));
    await t.pump();
    expect(kale, findsOneWidget);
  });
}
