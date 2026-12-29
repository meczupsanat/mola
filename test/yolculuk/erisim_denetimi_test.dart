// Erişilebilirlik: Android dokunma boyutu, düğme adı ve yazı kontrastı ölçütleri,
// gece ve gündüz görünümünde ana ekran, yer penceresi ve menüde.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/gorunum.dart';
import 'package:mola/main.dart';

import '../yardimci/ust_arayuz.dart' show menuyuAc;

import 'sahte_sunucu.dart';
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

void main() {
  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyenKonum(kale),
        karoGoster: false,
        saat: Saat(DateTime(2027, 1, 9, 13)).call,
        sunucu: SahteSupabase().sunucu(),
      ),
    );
    await tester.pump();
    await tester.pump();
    await haberlerKapansin(tester);
  }

  for (final gunduz in [false, true]) {
    for (final (ad, kural) in [
      ('dokunma', androidTapTargetGuideline),
      ('etiket', labeledTapTargetGuideline),
      ('kontrast', textContrastGuideline),
    ]) {
      testWidgets('${gunduz ? 'gündüz' : 'gece'} ana ekran $ad', (t) async {
        final h = t.ensureSemantics();
        gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
        addTearDown(() => gorunumAyari.value = Gorunum.gece);
        await ac(t);
        await expectLater(t, meetsGuideline(kural));
        h.dispose();
      });
      testWidgets('${gunduz ? 'gündüz' : 'gece'} yer penceresi $ad', (t) async {
        final h = t.ensureSemantics();
        gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
        addTearDown(() => gorunumAyari.value = Gorunum.gece);
        await ac(t);
        await yereDokun(t, 'emine-gogus-mutfak-muzesi');
        await expectLater(t, meetsGuideline(kural));
        h.dispose();
      });
      testWidgets('${gunduz ? 'gündüz' : 'gece'} menü $ad', (t) async {
        final h = t.ensureSemantics();
        gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
        addTearDown(() => gorunumAyari.value = Gorunum.gece);
        await ac(t);
        await menuyuAc(t);
        await expectLater(t, meetsGuideline(kural));
        h.dispose();
      });
    }
  }
}
