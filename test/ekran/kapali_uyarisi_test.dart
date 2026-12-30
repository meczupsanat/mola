import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  Future<void> goster(WidgetTester tester, Widget w) =>
      tester.pumpWidget(MaterialApp(home: Scaffold(body: w)));

  testWidgets('kapalı yerin uyarısı nedeniyle görünür', (tester) async {
    final m = pilotMekanlar.firstWhere(
      (m) => m.id == 'hasan-suzer-etnografya-muzesi',
    );
    await goster(tester, KapaliUyarisi(mekan: m));
    expect(find.text('Şu an ziyarete kapalı'), findsOneWidget);
    expect(find.text(m.kapaliNedeni!), findsOneWidget);
  });

  testWidgets('kapalı yerde MekanPaneli Beni oraya götür düğmesini ana tutar', (
    tester,
  ) async {
    final m = pilotMekanlar.firstWhere(
      (m) => m.id == 'hasan-suzer-etnografya-muzesi',
    );
    await goster(
      tester,
      MekanPaneli(
        mekan: m,
        metre: 120,
        listelerim: Listelerim(),
        dinle: () {},
        kapat: () {},
        kesfet: () {},
        gizle: () {},
      ),
    );
    expect(find.text(m.ad), findsOneWidget);
    expect(
      tester.widget(find.byKey(const ValueKey('panel-gotur'))),
      isA<FilledButton>(),
    );
    expect(find.byKey(const ValueKey('panel-dinle')), findsOneWidget);
    expect(find.text('Şu an ziyarete kapalı'), findsOneWidget);
    expect(find.text('Saati bilinmiyor'), findsNothing);
    expect(find.textContaining('Genelde sakin'), findsNothing);
  });
}
