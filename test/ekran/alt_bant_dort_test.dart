import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  testWidgets('alt bantta dört simge; harita kayarken bant saklanır', (
    t,
  ) async {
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
    for (final k in [
      'bant-rotam',
      'bant-listelerim',
      'bant-defter',
      'bant-konum',
    ]) {
      expect(find.byKey(ValueKey(k)), findsOneWidget, reason: k);
    }
    Offset bantYeri() => t.getTopLeft(find.byKey(const ValueKey('alt-bant')));
    final once = bantYeri();
    final parmak = await t.startGesture(const Offset(200, 400));
    await parmak.moveBy(const Offset(0, 60));
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    expect(bantYeri().dy, greaterThan(once.dy));
    await parmak.up();
    await t.pump(const Duration(milliseconds: 400));
    await t.pump(const Duration(milliseconds: 300));
    expect(bantYeri(), once);
    await t.tap(find.byKey(const ValueKey('bant-listelerim')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('listelerim')), findsOneWidget);
  });
}
