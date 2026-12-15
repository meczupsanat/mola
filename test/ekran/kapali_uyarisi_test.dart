import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/bilesenler.dart';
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
}
