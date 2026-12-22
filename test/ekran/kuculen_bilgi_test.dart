import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/kuculen_bilgi.dart';

void main() {
  testWidgets('bilgi kutusu birkaç saniye sonra küçülür, dokununca açılır', (
    t,
  ) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: KuculenBilgi(
            metin: 'Konumun aranıyor; şimdilik İstanbul yerleri gösteriliyor.',
            kisa: 'Konum aranıyor',
          ),
        ),
      ),
    );
    expect(find.textContaining('şimdilik İstanbul'), findsOneWidget);
    await t.pump(const Duration(seconds: 9));
    expect(find.textContaining('şimdilik İstanbul'), findsNothing);
    expect(find.text('Konum aranıyor'), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('bilgi-hap')));
    await t.pump();
    expect(find.textContaining('şimdilik İstanbul'), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('bilgi-kucult')));
    await t.pump();
    expect(find.text('Konum aranıyor'), findsOneWidget);
  });
}
