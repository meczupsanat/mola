// Alt bandın ve üç kürenin telefon ölçüsünde resmi. Arka planı saydam;
// gerçek bir telefon ekran resminin üstüne konmak için.
//   flutter test --update-goldens tool/ekran_resimleri/bant_resmi_test.dart
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/alt_bant.dart';
import 'package:mola/ekran/sehrin_nabzi_kuresi.dart';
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
    await _font('IBMPlexSans', [
      'assets/fonts/IBMPlexSans-Regular.ttf',
      'assets/fonts/IBMPlexSans-Medium.ttf',
      'assets/fonts/IBMPlexSans-SemiBold.ttf',
    ]);
  });

  // 412 dp genişlik, 540 piksel: Müslüm'ün ekran resmiyle aynı ölçek.
  const oran = 540 / 412;
  const k = BantBicimi.koseAlcak;
  for (final (ad, gorunum, buyuk, canli, bicim, kalin, yuzey, kucuk) in [
    (
      'fener',
      KureGorunumu.fener,
      false,
      false,
      k,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'fener_yeni',
      KureGorunumu.fener,
      false,
      true,
      k,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'fener_buyuk',
      KureGorunumu.fener,
      true,
      false,
      k,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'inci',
      KureGorunumu.inci,
      false,
      false,
      k,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    ('cam', KureGorunumu.cam, false, false, k, false, BantYuzeyi.saydam, false),
    (
      'cam_desenli',
      KureGorunumu.cam,
      false,
      false,
      k,
      false,
      BantYuzeyi.desenli,
      false,
    ),
    (
      'cam_desenli_kucuk',
      KureGorunumu.cam,
      false,
      false,
      k,
      false,
      BantYuzeyi.desenli,
      true,
    ),
    (
      'cam_kucuk',
      KureGorunumu.cam,
      false,
      false,
      k,
      false,
      BantYuzeyi.saydam,
      true,
    ),
    (
      'cam_saydam_desenli',
      KureGorunumu.cam,
      false,
      false,
      k,
      false,
      BantYuzeyi.saydamDesenli,
      false,
    ),
    (
      'cemberli',
      KureGorunumu.cam,
      false,
      false,
      BantBicimi.cemberli,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'kenara',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.kenaraDayali,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'sifirdan',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.sifirdan,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'sifirdan_kalin',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.sifirdan,
      true,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'serbest',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.serbest,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'tepe',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.tepe,
      false,
      BantYuzeyi.saydam,
      false,
    ),
    (
      'damla',
      KureGorunumu.fener,
      false,
      false,
      BantBicimi.damla,
      false,
      BantYuzeyi.saydam,
      false,
    ),
  ]) {
    testWidgets('bant $ad', (t) async {
      t.view.physicalSize = const Size(540, 260 * oran);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final cap = kalin ? 62.0 : (kucuk ? 48.0 : (buyuk ? 68.0 : 56.0));
      await t.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: molaTemasi(),
          color: const Color(0x00000000),
          home: Material(
            type: MaterialType.transparency,
            child: RepaintBoundary(
              key: const ValueKey('cerceve'),
              child: FittedBox(
                fit: BoxFit.fill,
                child: SizedBox(
                  width: 412,
                  height: 260,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: AltBant(
                          altDolgu: 72 / oran,
                          bicim: bicim,
                          kalin: kalin,
                          yuzey: yuzey,
                          kucuk: kucuk,
                          rotamAc: () {},
                          rotamSayisi: 0,
                          konumAc: () {},
                          konumIpucu: 'Konumuma dön',
                          konumIkonu: Icons.my_location,
                          konumVurgulu: false,
                          kureCapi: cap,
                          kure: SehrinNabziKuresi(
                            canli: canli,
                            onTap: () {},
                            cap: cap,
                            gorunum: gorunum,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 900));
      await expectLater(
        find.byKey(const ValueKey('cerceve')),
        matchesGoldenFile('resim/bant_$ad.png'),
      );
    });
  }
}
