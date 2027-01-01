import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/main.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/model/pilot_bolge.dart';
import 'package:mola/servis/foto_servisi.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/servis/pin_fotolari.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

/// Haritanın kademeleri telefonda: il, ilçe, semt, sokak ve geri tuşu.
///
/// `MOLA_RESIM=/bir/klasor flutter test test/ekran/kademe_ekrani_test.dart`
/// ekranların resmini de o klasöre yazar.
final _klasor = Platform.environment['MOLA_RESIM'];
final _kok = GlobalKey();
ui.Image? _foto;

Future<void> _resim(WidgetTester t, String ad) async {
  if (_klasor == null) return;
  final k = _harita(t).camera;
  // ignore: avoid_print
  print('R $ad ${k.center.latitude} ${k.center.longitude} ${k.zoom}');
  final b = _kok.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await t.runAsync(() async {
    final i = await b.toImage(pixelRatio: 2);
    final d = await i.toByteData(format: ui.ImageByteFormat.png);
    File('$_klasor/$ad.png').writeAsBytesSync(d!.buffer.asUint8List());
  });
}

FlutterMap _haritaWidget(WidgetTester t) => t.widget(find.byType(FlutterMap));
MapController _harita(WidgetTester t) => _haritaWidget(t).mapController!;

Future<void> _ac(WidgetTester t, Size ekran, PilotBolge b) async {
  t.view.physicalSize = ekran;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  if (_klasor != null) {
    for (final m in pilotMekanlar) {
      if (FotoServisi.ortak.varMi(m)) PinFotolari.ortak.koy(m.id, _foto!);
    }
  }
  await t.pumpWidget(
    RepaintBoundary(
      key: _kok,
      child: MolaUygulamasi(
        konumKaynagi: SabitKonumKaynagi(const LatLng(41.35, 28.95)),
        karoGoster: false,
      ),
    ),
  );
  await t.pump();
  await t.pump();
  await t.tap(find.byKey(const ValueKey('bolge-sec')));
  await t.pumpAndSettle();
  final sec = find.byKey(ValueKey('bolge-${b.id}'));
  await t.ensureVisible(sec);
  await t.pumpAndSettle();
  await t.tap(sec);
  await t.pumpAndSettle();
}

/// İçinde [id] olan pine dokunur.
Future<void> _dokun(WidgetTester t, String id) async {
  final pin = find.byKey(ValueKey('pin-$id'));
  final uye = find.byKey(ValueKey('uye-$id'));
  final g = pin.evaluate().isNotEmpty
      ? pin
      : find.ancestor(
          of: uye,
          matching: find.byWidgetPredicate(
            (w) => w is GestureDetector && '${w.key}'.contains('pin-'),
          ),
        );
  t.widget<GestureDetector>(g.first).onTap!();
  await t.pumpAndSettle();
}

double _yakinlik(WidgetTester t) => _harita(t).camera.zoom;

/// Grup adının yazıldığı pin yazısı.
Finder _ad(String ad) => find.byWidgetPredicate(
  (w) => w is GrupAdi && (w.ad == ad || w.ad.startsWith('$ad\n')),
);

void main() {
  setUpAll(() async {
    // Pin fotoğrafları ağa çıkmadan kurulur; sonra gerçek liste kullanılır.
    PinFotolari.ortak;
    FotoServisi.ortak = FotoServisi();
    if (_klasor == null) return;
    Future<void> yukle(String ad, List<String> dosyalar) async {
      final l = FontLoader(ad);
      for (final d in dosyalar) {
        l.addFont(
          Future.value(ByteData.sublistView(File(d).readAsBytesSync())),
        );
      }
      await l.load();
    }

    await yukle('IBMPlexSans', [
      for (final k in ['Regular', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSans-$k.ttf',
    ]);
    await yukle('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
    await yukle('IBMPlexSansArabic', [
      for (final k in ['Regular', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSansArabic-$k.ttf',
    ]);
    final kok = File(Platform.resolvedExecutable).parent.path;
    final simge = File(
      '${kok.split('/bin/cache/').first}/bin/cache/artifacts/material_fonts/'
      'MaterialIcons-Regular.otf',
    );
    if (simge.existsSync()) await yukle('MaterialIcons', [simge.path]);
    // Testte ağ yok: fotoğraflı pinlerin içi bu renkle dolar.
    final cizim = ui.PictureRecorder();
    Canvas(cizim).drawRect(
      const Rect.fromLTWH(0, 0, 160, 160),
      Paint()
        ..shader = ui.Gradient.linear(Offset.zero, const Offset(160, 160), [
          const Color(0xFFE9B765),
          const Color(0xFF9A5B2B),
        ]),
    );
    _foto = await cizim.endRecording().toImage(160, 160);
  });

  tearDown(() => dilAyari.value = Dil.tr);

  for (final dil in Dil.values) {
    testWidgets('${dil.name}: her ilçe adıyla durur, dokundukça bir kademe '
        'inilir, geri tuşu bir kademe çıkar', (t) async {
      dilAyari.value = dil;
      await _ac(t, const Size(360, 780), mersin);
      for (final ad in const [
        'Akdeniz', 'Anamur', 'Aydıncık', 'Bozyazı', 'Çamlıyayla', 'Erdemli', //
        'Gülnar',
        'Mezitli',
        'Mut',
        'Silifke',
        'Tarsus',
        'Toroslar',
        'Yenişehir',
      ]) {
        expect(_ad(ad), findsOneWidget, reason: ad);
      }
      await _resim(t, 'mersin-1-il-${dil.name}');
      final acilis = _yakinlik(t);

      await _dokun(t, 'silifke-kalesi');
      final ilce = _yakinlik(t);
      expect(ilce, inExclusiveRange(acilis, acilis + 4.01));
      expect(find.byType(GrupAdi), findsWidgets);
      await _resim(t, 'mersin-2-ilce-${dil.name}');

      await _dokun(t, 'silifke-kalesi');
      final semt = _yakinlik(t);
      expect(semt, inExclusiveRange(ilce, ilce + 4.01));
      await _resim(t, 'mersin-3-semt-${dil.name}');

      await _dokun(t, 'silifke-kalesi');
      expect(find.byKey(const ValueKey('pin-silifke-kalesi')), findsOneWidget);
      await _resim(t, 'mersin-4-sokak-${dil.name}');

      for (final z in [semt, ilce, acilis]) {
        await t.binding.handlePopRoute();
        await t.pumpAndSettle();
        expect(_yakinlik(t), closeTo(z, 0.01));
      }
      expect(t.takeException(), isNull);
    });
  }

  for (final (b, ekran) in [
    (gaziantep, const Size(360, 640)),
    (istanbul, const Size(360, 780)),
    (istanbul, const Size(800, 1280)),
  ]) {
    testWidgets('${b.ad} ${ekran.width.round()}: açılış ve ilk dokunuş', (
      t,
    ) async {
      await _ac(t, ekran, b);
      final ad = '${b.id}-${ekran.width.round()}';
      await _resim(t, '$ad-1-il');
      await _dokun(t, b == istanbul ? 'ayasofya' : 'gaziantep-kalesi');
      await _resim(t, '$ad-2-ilce');
      await _dokun(t, b == istanbul ? 'ayasofya' : 'gaziantep-kalesi');
      await _resim(t, '$ad-3-semt');
      expect(t.takeException(), isNull);
    });
  }
}
