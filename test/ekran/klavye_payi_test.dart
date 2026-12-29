import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/panel.dart';

void main() {
  testWidgets('panelde klavye açılınca yazı kutusu klavyenin üstünde kalır', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    late BuildContext kok;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) {
            kok = c;
            return const Scaffold();
          },
        ),
      ),
    );
    molaPaneliAc<void>(
      kok,
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: TextField(key: ValueKey('kutu')),
      ),
    );
    await tester.pumpAndSettle();
    // Klavye ekranın alt 300 pikselini kaplıyor.
    tester.view.viewInsets = const FakeViewPadding(bottom: 900);
    await tester.pumpAndSettle();
    final ekran = tester.view.physicalSize.height / 3;
    final kutu = tester.getRect(find.byKey(const ValueKey('kutu')));
    expect(kutu.bottom, lessThanOrEqualTo(ekran - 300));
    expect(kutu.top, greaterThan(0));
  });
}
