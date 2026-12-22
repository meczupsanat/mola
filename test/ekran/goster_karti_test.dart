import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/goster_karti.dart';
import 'package:mola/model/alerjen.dart';
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'harita_ekrani_test.dart' show ac;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('seçili alerjenlerden tek bir Türkçe cümle kurulur', () {
    final c = alerjiCumlesi([Alerjen.yerFistigi, Alerjen.susam])!;
    expect(
      c.tr,
      'yer fıstığı ve susam ya da tahin alerjim var. '
      'Bunların içinde olmayan bir şey önerebilir misiniz?',
    );
    expect(c.en, contains('peanut and sesame'));
    expect(alerjiCumlesi(const []), isNull);
    expect(alerjiCumlesi(const [Alerjen.et]), isNull);
  });

  test('kart her zaman Türkçe, altta kullanıcının dili', () async {
    const c = GosterCumlesi('Tuvalet nerede?', 'Where is the toilet?', 'أين؟');
    expect(c.kendiDili, isNull);
    await dilAyari.sec(Dil.en, kaydet: false);
    addTearDown(() => dilAyari.sec(Dil.tr, kaydet: false));
    expect(c.kendiDili, 'Where is the toilet?');
    expect(c.liste, 'Where is the toilet?');
  });

  testWidgets('menüden açılır, cümleye dokununca büyük kart çıkar', (
    tester,
  ) async {
    await ac(tester, gaziantepMerkez);
    await tester.tap(find.byKey(const ValueKey('menu')));
    await tester.pumpAndSettle();
    final giris = find.byKey(const ValueKey('menu-goster'));
    await tester.ensureVisible(giris);
    await tester.tap(giris);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('goster-listesi')), findsOneWidget);
    await tester.tap(find.text('Tuvalet nerede?'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('goster-karti')), findsOneWidget);
    await tester.tap(find.byTooltip('Kapat'));
    await tester.pumpAndSettle();
    // Kendi cümlesini yazıp gösterir; yazdıkları listede kalır.
    await tester.enterText(
      find.byKey(const ValueKey('goster-yaz')),
      'Bastonumu arıyorum',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('goster-karti')), findsOneWidget);
    expect(find.text('Bastonumu arıyorum'), findsWidgets);
  });
}
