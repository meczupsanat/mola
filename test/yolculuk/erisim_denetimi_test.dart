// Erişilebilirlik: Android dokunma boyutu, düğme adı ve yazı kontrastı ölçütleri,
// gece ve gündüz görünümünde ana ekran, yer penceresi ve menüde.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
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

  /// Müslüm (30 Aralık 2026) kalp, yer imi ve ⋯ düğmelerini sık istedi: yalnız
  /// bu üçü 30 × 48 olabilir (WCAG 2.2 AA alt sınırı 24). Öbür her düğme 48 × 48.
  Future<void> yerPenceresiDokunma(WidgetTester t) async {
    await expectLater(
      t,
      meetsGuideline(
        const MinimumTapTargetGuideline(size: Size(30, 48), link: ''),
      ),
    );
    final sonuc = await androidTapTargetGuideline.evaluate(t);
    final darlar = (sonuc.reason ?? '').split('SemanticsNode#').skip(1);
    final sik = [
      ceviri.sevdiklerimeEkle,
      ceviri.gitmekIstiyorum,
      ceviri.dahaFazla,
    ];
    for (final d in darlar) {
      expect(sik.any((s) => d.contains('"$s"')), isTrue, reason: d);
    }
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
        if (ad == 'dokunma') {
          await yerPenceresiDokunma(t);
        } else {
          await expectLater(t, meetsGuideline(kural));
        }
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
