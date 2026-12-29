import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/gorunum.dart';
import 'package:mola/harita/gun_isigi.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  tearDown(() {
    gorunumAyari.value = Gorunum.gece;
    paletiGuncelle(DateTime.now());
  });

  test('güneşe göre: öğlen gündüz, gece yarısı gece', () {
    const istanbul = LatLng(41.01, 28.97);
    gorunumAyari.value = Gorunum.gunese;
    gorunumAyari.yer = istanbul;
    final ogle = DateTime.utc(2026, 12, 28, 10);
    final gece = DateTime.utc(2026, 12, 28, 21);
    expect(gorunumAyari.gunduzMu(ogle), isTrue);
    expect(gorunumAyari.gunduzMu(gece), isFalse);
    expect(gorunumAyari.haritaIsigi(gece, istanbul), GunIsigi.gece);
    gorunumAyari.value = Gorunum.gunduz;
    expect(gorunumAyari.gunduzMu(gece), isTrue);
    expect(gorunumAyari.haritaIsigi(gece, istanbul), GunIsigi.gunduz);
  });

  test('gündüz paletinde yazı renkleri açık zeminde okunur', () {
    double parlaklik(Color c) => c.computeLuminance();
    double oran(Color a, Color b) {
      final x = parlaklik(a), y = parlaklik(b);
      return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
    }

    const p = MolaPalet.gunduzPaleti;
    for (final c in [p.metin, p.metinIkincil, p.altin, p.zumrut, p.uyari]) {
      expect(oran(c, p.zemin), greaterThanOrEqualTo(4.5), reason: '$c');
    }
    // Pinler her görünümde gece renkleriyle çizilir.
    expect(geceKarsiligi(p.altin), MolaPalet.gece.altin);
  });

  testWidgets('menüden Gündüz seçilince ekran açık renklere geçer', (t) async {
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
    expect(MolaRenk.zemin, MolaPalet.gece.zemin);
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    final ayarlar = find.byKey(const ValueKey('menu-bolum-ayarlar'));
    await t.ensureVisible(ayarlar);
    await t.pumpAndSettle();
    await t.tap(ayarlar);
    await t.pumpAndSettle();
    final gunduz = find.descendant(
      of: find.byKey(const ValueKey('gorunum-secimi')),
      matching: find.text('Gündüz'),
    );
    await t.ensureVisible(gunduz);
    await t.pumpAndSettle();
    await t.tap(gunduz);
    await t.pump();
    expect(gorunumAyari.value, Gorunum.gunduz);
    expect(MolaRenk.zemin, MolaPalet.gunduzPaleti.zemin);
    final tema = Theme.of(
      t.element(find.byKey(const ValueKey('menu-gorunum'))),
    );
    expect(tema.brightness, Brightness.light);
  });

  testWidgets('silme düğmesi altın değil, uyarı renginde', (t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: molaTemasi(),
        home: Scaffold(
          body: FilledButton(
            style: tehlikeDugmeStili(),
            onPressed: () {},
            child: const Text('Sil'),
          ),
        ),
      ),
    );
    final kutu = find.descendant(
      of: find.byType(FilledButton),
      matching: find.byType(DecoratedBox),
    );
    for (final e in kutu.evaluate()) {
      final d = (e.widget as DecoratedBox).decoration;
      expect(d is BoxDecoration && d.gradient == altinMetal, isFalse);
    }
  });
}
