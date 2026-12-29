import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/hatira_karti.dart';
import 'package:mola/ekran/muhur.dart';
import 'package:mola/model/mekan.dart';

Mekan yer(String id, String ad, MekanTuru tur) => Mekan(
  id: id,
  ad: ad,
  tur: tur,
  konum: const LatLng(41, 29),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  setUp(() => dilAyari.value = Dil.tr);

  test('paylaşım yazısı yolu ve yer sayısını söyler', () {
    final gun = DateTime(2026, 12, 22);
    expect(
      hatiraMetni(gun: gun, yerSayisi: 3, metre: 4200),
      'Bugün MOLA ile 4,2 km yürüdüm ve 3 yer keşfettim.',
    );
    expect(
      hatiraMetni(gun: gun, yerSayisi: 0, metre: 1500),
      'Bugün MOLA ile 1,5 km yürüdüm.',
    );
    expect(hatiraTarihi(gun), '22 Aralık 2026');
  });

  testWidgets('kart günün mühürlerini gösterir, Paylaş resmi gönderir', (
    t,
  ) async {
    Uint8List? giden;
    String? yazi;
    final gun = DateTime(2026, 12, 22, 20);
    await t.pumpWidget(
      MaterialApp(
        home: HatiraKartiSayfasi(
          gun: gun,
          yerler: [
            (yer('kule', 'Galata Kulesi', MekanTuru.muze), gun),
            (yer('cami', 'Rüstem Paşa Camii', MekanTuru.tarihiAlan), gun),
          ],
          dinlendi: (id) => id == 'kule',
          metre: 4200,
          puan: 650,
          paylas: (png, m) async {
            giden = png;
            yazi = m;
          },
        ),
      ),
    );
    expect(find.byKey(const ValueKey('hatira-muhur-kule')), findsOneWidget);
    expect(find.byKey(const ValueKey('hatira-muhur-cami')), findsOneWidget);
    expect(find.text('650'), findsOneWidget);
    expect(find.text('4,2'), findsOneWidget);
    await t.runAsync(() async {
      await t.tap(find.byKey(const ValueKey('hatira-paylas')));
      for (var i = 0; i < 20 && giden == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await t.pump();
      }
    });
    expect(giden, isNotNull);
    // PNG dosyası imzası.
    expect(giden!.sublist(1, 4), [0x50, 0x4E, 0x47]);
    expect(yazi, contains('2 yer keşfettim'));
  });

  testWidgets('kart ve 9:16 hikâye biçimi arasında geçilir', (t) async {
    final gun = DateTime(2026, 12, 22, 20);
    await t.pumpWidget(
      MaterialApp(
        home: HatiraKartiSayfasi(
          gun: gun,
          yerler: [(yer('kule', 'Galata Kulesi', MekanTuru.muze), gun)],
          dinlendi: (_) => true,
          metre: 2500,
          puan: 350,
          paylas: (_, _) async {},
        ),
      ),
    );
    expect(find.byType(AspectRatio), findsNothing);
    await t.tap(find.text('Hikâye 9:16'));
    await t.pumpAndSettle();
    final oran = t.widget<AspectRatio>(find.byType(AspectRatio));
    expect(oran.aspectRatio, closeTo(9 / 16, 0.001));
    expect(find.text('MOLA'), findsOneWidget);
    expect(t.takeException(), isNull);
  });

  testWidgets('mühür dinlense de kendi grubunun rengini taşır', (t) async {
    final gun = DateTime(2026, 12, 22, 20);
    final kale = yer('kale', 'Gaziantep Kalesi', MekanTuru.tarihiAlan);
    final kahve = yer('kahve', 'Tahmis Kahvesi', MekanTuru.molaNoktasi);
    await t.pumpWidget(
      MaterialApp(
        home: HatiraKarti(
          gun: gun,
          yerler: [(kale, gun), (kahve, gun)],
          dinlendi: (_) => true,
          metre: 2000,
          puan: 300,
        ),
      ),
    );
    expect(find.text('MOLA'), findsOneWidget);
    final kaleMuhru = t.widget<MolaMuhru>(
      find.byKey(const ValueKey('hatira-muhur-kale')),
    );
    final kahveMuhru = t.widget<MolaMuhru>(
      find.byKey(const ValueKey('hatira-muhur-kahve')),
    );
    expect(kaleMuhru.renk, turRengi(MekanTuru.tarihiAlan));
    expect(kahveMuhru.renk, turRengi(MekanTuru.molaNoktasi));
  });
}
