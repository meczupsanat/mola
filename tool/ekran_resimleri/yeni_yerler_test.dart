// Yeni İstanbul yerlerinin penceresi 360 dp telefonda, üç dilde ve büyük
// yazıda. Çalıştırma:
//   flutter test --update-goldens tool/ekran_resimleri/yeni_yerler_test.dart
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../../test/ekran/harita_ekrani_test.dart' show yereDokun;

class _Tanitim implements TanitimDeposu {
  @override
  Future<bool> goruldu() async => true;
  @override
  Future<void> isaretle() async {}
}

Future<void> _font(String aile, List<String> yollar) async {
  final y = FontLoader(aile);
  for (final p in yollar) {
    y.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await y.load();
}

Future<void> _bekle(WidgetTester t, [int ms = 600]) async {
  await t.pump();
  await t.pump(Duration(milliseconds: ms));
  await t.pump(Duration(milliseconds: ms));
}

void main() {
  setUpAll(() async {
    final kok = Platform.environment['FLUTTER_ROOT'] ?? '/opt/flutter';
    final m = '$kok/bin/cache/artifacts/material_fonts';
    await _font('MaterialIcons', ['$m/MaterialIcons-Regular.otf']);
    await _font('IBMPlexSans', [
      'assets/fonts/IBMPlexSans-Regular.ttf',
      'assets/fonts/IBMPlexSans-Medium.ttf',
      'assets/fonts/IBMPlexSans-SemiBold.ttf',
    ]);
    await _font('IBMPlexSansArabic', [
      'assets/fonts/IBMPlexSansArabic-Regular.ttf',
      'assets/fonts/IBMPlexSansArabic-Medium.ttf',
      'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
    ]);
    await _font('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
  });

  for (final (id, dil, olcek) in [
    ('pandeli', Dil.tr, 1.0),
    ('kiz-kulesi', Dil.tr, 1.0),
    ('ciya-sofrasi', Dil.en, 1.6),
    ('asri-tursucu', Dil.ar, 1.0),
    ('sultanahmet-koftecisi', Dil.en, 1.6),
    ('haci-bekir-bahcekapi', Dil.ar, 1.0),
    ('rumeli-feneri', Dil.tr, 1.0),
  ]) {
    testWidgets('$id $dil $olcek', (t) async {
      final m = pilotMekanlar.where((m) => m.id == id).firstOrNull;
      if (m == null) {
        // ignore: avoid_print
        print('YOK $id');
        return;
      }
      t.view.physicalSize = const Size(1080, 2340);
      t.view.devicePixelRatio = 3;
      t.platformDispatcher.textScaleFactorTestValue = olcek;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearAllTestValues);
      dilAyari.value = dil;
      addTearDown(() => dilAyari.value = Dil.tr);
      await t.pumpWidget(
        MolaUygulamasi(
          konumKaynagi: SabitKonumKaynagi(
            // Kullanıcı noktası pinin üstüne binmesin: 110 m güneyi.
            LatLng(m.konum.latitude - 0.001, m.konum.longitude),
          ),
          karoGoster: false,
          tanitimDeposu: _Tanitim(),
        ),
      );
      await _bekle(t, 1500);
      await expectLater(
        find.byType(MolaUygulamasi),
        matchesGoldenFile('resim/yeni/${id}_harita.png'),
      );
      await yereDokun(t, id);
      await t.pump(const Duration(seconds: 2));
      await expectLater(
        find.byType(MolaUygulamasi),
        matchesGoldenFile('resim/yeni/$id.png'),
      );
    });
  }
}
