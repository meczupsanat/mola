import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/hatira_karti.dart';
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
}
