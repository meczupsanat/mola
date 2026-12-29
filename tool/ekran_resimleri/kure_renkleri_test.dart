// Üç kürenin üç renk takımı, gece ve gündüz zemininde (bakmak için):
//   flutter test --update-goldens tool/ekran_resimleri/kure_renkleri_test.dart
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/sehrin_nabzi_kuresi.dart';

Future<void> _font(String aile, List<String> yollar) async {
  final y = FontLoader(aile);
  for (final p in yollar) {
    y.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await y.load();
}

void main() {
  setUpAll(() async {
    final m =
        '${Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter'}'
        '/bin/cache/artifacts/material_fonts';
    await _font('Roboto', ['$m/Roboto-Regular.ttf', '$m/Roboto-Medium.ttf']);
  });

  testWidgets('küre renkleri', (t) async {
    t.view.physicalSize = const Size(1200, 900);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    Widget satir(Color zemin) => Container(
      color: zemin,
      padding: const EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          for (final g in KureGorunumu.values)
            for (final r in KureRengi.values)
              SehrinNabziKuresi(
                canli: false,
                onTap: () {},
                cap: 48,
                gorunum: g,
                renk: r,
              ),
        ],
      ),
    );
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              satir(const Color(0xFF0A1630)),
              satir(const Color(0xFFF5EFE2)),
            ],
          ),
        ),
      ),
    );
    await t.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(Column).first,
      matchesGoldenFile('resim/kure_renkleri.png'),
    );
  });
}
