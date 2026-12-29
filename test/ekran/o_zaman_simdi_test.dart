import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/eski_foto.dart';
import 'package:mola/model/mekan_fotografi.dart';
import 'package:mola/veri/eski_fotograflar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  tearDown(() {
    MekanFotografKutusu.onizlemeFotografi = null;
    MekanFotografKutusu.onizlemeResmi = null;
    dilAyari.value = Dil.tr;
  });

  Future<void> kur(
    WidgetTester t, {
    TextDirection yon = TextDirection.ltr,
  }) async {
    final m = pilotMekanlar.firstWhere((m) => m.id == 'ayasofya');
    await t.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: yon,
          child: Scaffold(
            body: SingleChildScrollView(
              child: EskiFotoKutusu(
                id: m.id,
                foto: eskiFotograflar[m.id]!,
                mekan: m,
              ),
            ),
          ),
        ),
      ),
    );
    await t.pump();
  }

  testWidgets('bugünkü fotoğraf varsa o zaman ve şimdi sürgüsü çıkar', (
    t,
  ) async {
    MekanFotografKutusu.onizlemeFotografi = const MekanFotografi(
      adres: 'https://upload.wikimedia.org/deneme.jpg',
      dosya: 'deneme.jpg',
      yazar: 'Deneme',
      lisans: 'CC BY-SA 4.0',
    );
    MekanFotografKutusu.onizlemeResmi = MemoryImage(
      Uint8List.fromList(const [
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, // PNG imzası
      ]),
    );
    await kur(t);
    expect(find.byKey(const ValueKey('o-zaman-simdi')), findsOneWidget);
    expect(find.text('Şimdi'), findsOneWidget);
    final surgu = find.byKey(const ValueKey('o-zaman-surgu'));
    expect(t.widget<Slider>(surgu).value, 0.5);
    await t.ensureVisible(surgu);
    await t.pumpAndSettle();
    await t.drag(surgu, const Offset(200, 0));
    await t.pump();
    expect(t.widget<Slider>(surgu).value, greaterThan(0.5));
  });

  testWidgets('bugünkü fotoğraf yoksa yalnız eski fotoğraf', (t) async {
    await kur(t);
    expect(find.byKey(const ValueKey('eski-foto')), findsOneWidget);
    expect(find.byKey(const ValueKey('o-zaman-surgu')), findsNothing);
  });

  testWidgets('Arapça RTL yönünde sürükleme ve etiketler ters yönde çalışır', (
    t,
  ) async {
    dilAyari.value = Dil.ar;
    MekanFotografKutusu.onizlemeFotografi = const MekanFotografi(
      adres: 'https://upload.wikimedia.org/deneme.jpg',
      dosya: 'deneme.jpg',
      yazar: 'Deneme',
      lisans: 'CC BY-SA 4.0',
    );
    MekanFotografKutusu.onizlemeResmi = MemoryImage(
      Uint8List.fromList(const [
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, // PNG imzası
      ]),
    );
    await kur(t, yon: TextDirection.rtl);
    final oZaman = find.text(ceviri.oZaman);
    final simdi = find.text(ceviri.simdi2);
    expect(t.getTopLeft(oZaman).dx, greaterThan(t.getTopLeft(simdi).dx));
    final gorsel = find.byType(AspectRatio);
    await t.ensureVisible(gorsel);
    await t.pumpAndSettle();
    await t.drag(gorsel, const Offset(-120, 0));
    await t.pump();
    final surgu = find.byKey(const ValueKey('o-zaman-surgu'));
    expect(t.widget<Slider>(surgu).value, greaterThan(0.5));
  });
}
