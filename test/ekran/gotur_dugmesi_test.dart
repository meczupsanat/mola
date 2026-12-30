import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

/// "Beni oraya götür" ve eş düğmelerin yazısı küçük telefonda, büyük yazıda
/// ve üç dilde kaybolmaz; normal telefonda tek satır kalır.
void main() {
  final kale = pilotMekanlar.firstWhere((m) => m.id == 'ayasofya');

  // Yer ölçüsü gerçek yazı tipiyle alınır; testin kendi tipi çok geniştir.
  setUpAll(() async {
    for (final aile in ['IBMPlexSans', 'IBMPlexSansArabic']) {
      final y = FontLoader(aile);
      for (final d in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
        final b = File('assets/fonts/$aile-$d.ttf').readAsBytesSync();
        y.addFont(Future.value(ByteData.sublistView(b)));
      }
      await y.load();
    }
  });
  tearDown(() => dilAyari.value = Dil.tr);

  Future<void> kur(WidgetTester t, Widget w, double en, double yazi) async {
    t.view.physicalSize = Size(en, 740);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        theme: molaTemasi(),
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(yazi)),
          child: Directionality(
            textDirection: arapcaMi ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          ),
        ),
        home: w,
      ),
    );
    await t.pump(const Duration(milliseconds: 300));
  }

  Widget panel() => Scaffold(
    body: MekanPaneli(
      mekan: kale,
      metre: 400,
      listelerim: Listelerim(),
      dinle: () {},
      kapat: () {},
      kesfet: () {},
      gizle: () {},
    ),
  );

  /// Düğmenin yazısı eksiksiz mi: satır sınırını aşmıyor, sözcük bölünmüyor
  /// ve düğmenin içinde kalıyor.
  void tamMi(WidgetTester t, Finder dugme, String yazi, String neden) {
    final f = find.descendant(of: dugme, matching: find.text(yazi));
    expect(f, findsOneWidget, reason: neden);
    final p = t.renderObject<RenderParagraph>(
      find.descendant(of: f, matching: find.byType(RichText)),
    );
    expect(p.didExceedMaxLines, isFalse, reason: '$neden: yazı kesiliyor');
    expect(
      p.getMinIntrinsicWidth(double.infinity),
      lessThanOrEqualTo(p.size.width + 0.5),
      reason: '$neden: sözcük bölünüyor',
    );
    final d = t.getRect(dugme), y = t.getRect(f);
    expect(
      y.top >= d.top - 0.5 &&
          y.bottom <= d.bottom + 0.5 &&
          y.left >= d.left &&
          y.right <= d.right,
      isTrue,
      reason: '$neden: yazı düğmeden taşıyor',
    );
  }

  testWidgets('yer penceresinde yazı her boyda ve dilde tam', (t) async {
    for (final d in Dil.values) {
      dilAyari.value = d;
      for (final en in [320.0, 360.0, 412.0]) {
        for (final yazi in [1.0, 1.3, 1.6, 2.0]) {
          final neden = '${d.name}, $en, yazı $yazi';
          await kur(t, panel(), en, yazi);
          final gotur = find.byKey(const ValueKey('panel-gotur'));
          tamMi(t, gotur, ceviri.beniOrayaGotur, neden);
          for (final k in ['panel-dinle', 'panel-rota']) {
            final r = t.getRect(find.byKey(ValueKey(k)));
            expect(r.height, greaterThanOrEqualTo(48), reason: neden);
            expect(r.overlaps(t.getRect(gotur)), isFalse, reason: neden);
          }
          expect(t.takeException(), isNull, reason: neden);
        }
      }
    }
  });

  testWidgets('normal telefonda düğmeler eskisi gibi tek sırada', (t) async {
    for (final d in Dil.values) {
      dilAyari.value = d;
      await kur(t, panel(), 360, 1);
      final gotur = t.getRect(find.byKey(const ValueKey('panel-gotur')));
      final dinle = t.getRect(find.byKey(const ValueKey('panel-dinle')));
      expect(gotur.height, 52, reason: d.name);
      expect(gotur.center.dy, closeTo(dinle.center.dy, 1), reason: d.name);
      expect(dinle.size, const Size(64, 56), reason: d.name);
    }
  });

  testWidgets('yer sayfasındaki düğme çiftleri de tam', (t) async {
    for (final d in Dil.values) {
      dilAyari.value = d;
      for (final (en, yazi) in [
        (320.0, 1.0),
        (360.0, 1.0),
        (360.0, 1.3),
        (320.0, 2.0),
      ]) {
        final neden = '${d.name}, $en, yazı $yazi';
        await kur(
          t,
          MekanDetayEkrani(mekan: kale, listelerim: Listelerim(), gotur: () {}),
          en,
          yazi,
        );
        tamMi(
          t,
          find.byKey(const ValueKey('detay-gotur')),
          ceviri.beniOrayaGotur,
          neden,
        );
        await t.scrollUntilVisible(
          find.text(ceviri.gitmekIstiyorum),
          400,
          scrollable: find.byType(Scrollable).first,
        );
        await t.pump();
        for (final y in [ceviri.sevdiklerimeEkle, ceviri.gitmekIstiyorum]) {
          tamMi(t, find.widgetWithText(OutlinedButton, y), y, neden);
        }
        expect(find.byType(DugmeCifti), findsWidgets);
        expect(t.takeException(), isNull, reason: neden);
      }
    }
  });
}
