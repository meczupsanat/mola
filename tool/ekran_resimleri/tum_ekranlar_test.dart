// Kullanım kolaylığı incelemesi: bütün ana akışların telefon boyutunda
// resimleri. Çalıştırma:
//   flutter test --update-goldens tool/ekran_resimleri/tum_ekranlar_test.dart
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';

class _Tanitim implements TanitimDeposu {
  _Tanitim(this.g);
  bool g;
  @override
  Future<bool> goruldu() async => g;
  @override
  Future<void> isaretle() async => g = true;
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

Future<void> _r(WidgetTester t, String ad) => expectLater(
  find.byType(MolaUygulamasi),
  matchesGoldenFile('resim/tum/$ad.png'),
);

Future<void> _ac(WidgetTester t, LatLng konum, {bool tanitim = false}) async {
  t.view.physicalSize = const Size(1080, 2340);
  t.view.devicePixelRatio = 2.625;
  addTearDown(t.view.reset);
  await t.pumpWidget(
    MolaUygulamasi(
      konumKaynagi: SabitKonumKaynagi(konum),
      karoGoster: false,
      tanitimDeposu: _Tanitim(!tanitim),
    ),
  );
  await _bekle(t, 1500);
}

Future<bool> _dokun(WidgetTester t, Finder f, [int ms = 600]) async {
  if (f.evaluate().isEmpty) return false;
  await t.tap(f.first, warnIfMissed: false);
  await _bekle(t, ms);
  return true;
}

Future<void> _menu(WidgetTester t, String anahtar) async {
  await _dokun(t, find.byKey(const ValueKey('menu')));
  final f = find.byKey(ValueKey(anahtar));
  for (var i = 0; i < 4 && f.evaluate().isEmpty; i++) {
    await t.drag(find.byType(Scrollable).last, const Offset(0, -600));
    await _bekle(t);
  }
  await _dokun(t, f, 1000);
}

// Kalenin 250 m güneyi: ilk açılışta çoğu kullanıcının durduğu gibi bir yer.
const _kaleyeYakin = LatLng(37.0600, 37.3829);

void main() {
  setUpAll(() async {
    const m = '/opt/flutter/bin/cache/artifacts/material_fonts';
    await _font('MaterialIcons', ['$m/MaterialIcons-Regular.otf']);
    await _font('IBMPlexSans', [
      'assets/fonts/IBMPlexSans-Regular.ttf',
      'assets/fonts/IBMPlexSans-Medium.ttf',
      'assets/fonts/IBMPlexSans-SemiBold.ttf',
    ]);
    await _font('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
  });

  testWidgets('tanıtım', (t) async {
    await _ac(t, _kaleyeYakin, tanitim: true);
    for (var i = 1; i <= 4; i++) {
      await _r(t, 'a0${i}_tanitim');
      final ileri = find.textContaining(
        RegExp(r'^(İleri|Devam|Başla|Haritaya)'),
      );
      if (!await _dokun(t, ileri)) break;
    }
    await _r(t, 'a05_tanitim_sonrasi');
  });

  testWidgets('harita, arama, filtre, rotam', (t) async {
    await _ac(t, _kaleyeYakin);
    await _r(t, 'b01_harita_250m');
    await _dokun(t, find.byKey(const ValueKey('bolge-sec')));
    await _dokun(t, find.byKey(const ValueKey('yaricap-1000')));
    await t.tapAt(const Offset(200, 600));
    await _bekle(t);
    await _r(t, 'b02_harita_1km');
    if (await _dokun(t, find.byKey(const ValueKey('arama')))) {
      await t.enterText(find.byType(EditableText).first, 'kale');
      await _bekle(t, 1000);
      await _r(t, 'b03_arama');
      await _dokun(t, find.byKey(const ValueKey('arama-kapat')));
    }
    if (await _dokun(t, find.byKey(const ValueKey('rotam')))) {
      await _r(t, 'b04_rotam');
    }
  });

  testWidgets('yer, detay', (t) async {
    await _ac(t, const LatLng(37.0662, 37.3833));
    await _dokun(t, find.byKey(const ValueKey('pin-gaziantep-kalesi')));
    await _dokun(t, find.byKey(const ValueKey('secim-gaziantep-kalesi')));
    await _r(t, 'c01_panel');
    await t.drag(find.byType(Scrollable).last, const Offset(0, -900));
    await _bekle(t);
    await _r(t, 'c02_panel_asagi');
    if (await _dokun(t, find.text('Detaylar'), 1000)) {
      for (var i = 1; i <= 5; i++) {
        await _r(t, 'c0${i + 2}_detay');
        await t.drag(find.byType(Scrollable).first, const Offset(0, -1500));
        await _bekle(t);
      }
    }
  });

  testWidgets('menü sayfaları', (t) async {
    await _ac(t, _kaleyeYakin);
    for (final (k, ad) in [
      ('puanlarim', 'd01_puanlarim'),
      ('menu-listelerim', 'd02_listelerim'),
      ('menu-hava', 'd03_hava'),
      ('menu-gizlilik', 'd04_gizlilik'),
      ('menu-goster', 'd05_goster'),
      ('menu-hassasiyet', 'd06_hassasiyet'),
      ('menu-eksik-yer', 'd07_eksik_yer'),
    ]) {
      await _menu(t, k);
      await _r(t, ad);
      await t.pageBack().catchError((_) {});
      await _bekle(t);
      if (find.byType(BackButton).evaluate().isNotEmpty) {
        await t.pageBack();
        await _bekle(t);
      }
      await t.tapAt(const Offset(200, 60));
      await _bekle(t);
    }
  });

  testWidgets('İngilizce ve Arapça', (t) async {
    for (final d in [Dil.en, Dil.ar]) {
      dilAyari.value = d;
      await _ac(t, const LatLng(37.0662, 37.3833));
      await _dokun(t, find.byKey(const ValueKey('pin-gaziantep-kalesi')));
      await _dokun(t, find.byKey(const ValueKey('secim-gaziantep-kalesi')));
      await _r(t, 'e_${d.name}_panel');
      await _dokun(t, find.byKey(const ValueKey('menu')));
      await _r(t, 'e_${d.name}_menu');
    }
    dilAyari.value = Dil.tr;
  });
}
