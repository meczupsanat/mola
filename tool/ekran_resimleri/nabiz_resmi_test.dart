// Şehrin nabzı küresinin ve anlık not balonunun resmi (bakmak için).
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/anlik_balon.dart';
import 'package:mola/ekran/sehrin_nabzi_kuresi.dart';
import 'package:mola/model/anlik_not.dart';
import 'package:mola/tema.dart';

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
    await _font('MaterialIcons', ['$m/MaterialIcons-Regular.otf']);
    await _font('Roboto', ['$m/Roboto-Regular.ttf', '$m/Roboto-Medium.ttf']);
  });

  testWidgets('küre ve balon', (t) async {
    t.view.physicalSize = const Size(900, 700);
    t.view.devicePixelRatio = 2;
    addTearDown(t.view.reset);
    final not = AnlikNot(
      id: 1,
      yerAdi: 'Sultanahmet Meydanı',
      nokta: const LatLng(41, 29),
      metin: 'Akşam ezanından sonra meydan çok güzel, banklar boş.',
      zaman: DateTime(2027),
      tesekkur: 2,
      yanlis: 0,
      benimTesekkur: false,
      benimYanlis: false,
      benim: false,
    );
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: MolaRenk.zemin,
          body: Center(
            child: Wrap(
              spacing: 30,
              runSpacing: 30,
              crossAxisAlignment: WrapCrossAlignment.end,
              children: [
                SehrinNabziKuresi(canli: true, onTap: () {}, cap: 58),
                SehrinNabziKuresi(canli: false, onTap: () {}, cap: 58),
                AnlikBalon(not: not, acik: false, onTap: () {}),
                AnlikBalon(not: not, acik: true, onTap: () {}),
              ],
            ),
          ),
        ),
      ),
    );
    await t.pump(const Duration(milliseconds: 700));
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('resim/nabiz_kuresi.png'),
    );
  });
}
