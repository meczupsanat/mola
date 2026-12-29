import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/okuma_hizi.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  tearDown(() => okumaHiziAyari.value = OkumaHizi.normal);

  test('okuma hızları yavaştan hızlıya sıralı', () {
    expect(OkumaHizi.yavas.oran, lessThan(OkumaHizi.normal.oran));
    expect(OkumaHizi.normal.oran, lessThan(OkumaHizi.hizli.oran));
    expect(OkumaHizi.hizli.oran, lessThanOrEqualTo(0.95));
  });

  testWidgets('menüden okuma hızı seçilir', (t) async {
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
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    final ayarlar = find.byKey(const ValueKey('menu-bolum-ayarlar'));
    await t.ensureVisible(ayarlar);
    await t.pumpAndSettle();
    await t.tap(ayarlar);
    await t.pumpAndSettle();
    final yavas = find.descendant(
      of: find.byKey(const ValueKey('okuma-hizi-secimi')),
      matching: find.text('Yavaş'),
    );
    await t.ensureVisible(yavas);
    await t.pumpAndSettle();
    await t.tap(yavas);
    await t.pump();
    expect(okumaHiziAyari.value, OkumaHizi.yavas);
  });
}
