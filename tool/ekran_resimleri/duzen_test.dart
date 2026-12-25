// Menü ve rota kartının telefon boyutunda resmi (Müslüm'ün 25 Aralık
// notlarından sonra boyut kontrolü). Çalıştırmak için:
// flutter test --update-goldens tool/ekran_resimleri/duzen_test.dart
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../test/yardimci/ust_arayuz.dart' show mesafeSec;
import '../../test/yolculuk/yardimci.dart';

Future<void> _font(String aile, List<String> yollar) async {
  final y = FontLoader(aile);
  for (final p in yollar) {
    y.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await y.load();
}

class _SahteYol extends YolServisi {
  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async =>
      Yol(noktalar: [a, b], metre: 5900, saniye: 3840);
}

Future<void> _resim(WidgetTester t, String ad) async {
  await expectLater(
    find.byType(MolaUygulamasi),
    matchesGoldenFile('resim/$ad.png'),
  );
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
    await _font('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
  });

  testWidgets('menü ve rota kartı', (t) async {
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues({});
    t.view.physicalSize = const Size(1080, 2340);
    t.view.devicePixelRatio = 2.625;
    addTearDown(t.view.reset);
    final saat = Saat(DateTime(2027, 1, 9, 11));
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyenKonum(const LatLng(37.0664024, 37.383503)),
        karoGoster: false,
        saat: saat.call,
        yolServisi: _SahteYol(),
      ),
    );
    await t.pump();
    await t.pump();
    await haberlerKapansin(t);

    await dokun(t, find.byKey(const ValueKey('menu')));
    await _resim(t, '30_menu_kapali');
    await dokun(t, find.byKey(const ValueKey('menu-bolum-kesif')));
    await _resim(t, '31_menu_kesif');
    await geri(t);

    await mesafeSec(t, 500);
    await t.pumpAndSettle();
    await yereDokun(t, 'emine-gogus-mutfak-muzesi');
    await dokun(t, find.byKey(const ValueKey('panel-gotur')));
    await t.pump(const Duration(seconds: 2));
    await _resim(t, '32_rota_karti');
  });
}
