import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/bildirim_fotograflari.dart';

void main() {
  testWidgets('en çok 3 fotoğraf eklenir; fotoğraf varsa izin gerekir', (
    tester,
  ) async {
    final jpeg = Uint8List.fromList(
      img.encodeJpg(img.Image(width: 8, height: 8)),
    );
    final secim = FotoSecimi();
    var secilen = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BildirimFotograflari(
            secim: secim,
            secici: (kamera) async {
              secilen++;
              return jpeg;
            },
            hazirla: (h) async => h,
          ),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('bildirim-foto-izni')), findsNothing);
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byKey(const ValueKey('bildirim-foto-galeri')));
      await tester.pumpAndSettle();
    }
    expect(secilen, 3);
    expect(secim.fotolar, hasLength(3));
    // Üç fotoğraftan sonra ekleme düğmeleri kalkar.
    expect(find.byKey(const ValueKey('bildirim-foto-galeri')), findsNothing);
    expect(secim.gonderilebilir, isFalse);

    await tester.tap(find.byKey(const ValueKey('bildirim-foto-izni')));
    await tester.pump();
    expect(secim.gonderilebilir, isTrue);

    await tester.tap(find.byKey(const ValueKey('bildirim-foto-sil-0')));
    await tester.pump();
    expect(secim.fotolar, hasLength(2));
    expect(find.byKey(const ValueKey('bildirim-foto-galeri')), findsOneWidget);
  });
}
