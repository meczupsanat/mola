import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/hassasiyetlerim.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/model/alerjen.dart';
import 'package:mola/servis/ors_yol.dart';

import 'varis_test.dart' show yer;

void main() {
  Future<void> ac(WidgetTester t, String id, Listelerim l) async {
    t.view.physicalSize = const Size(1200, 3000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MaterialApp(
        home: MekanDetayEkrani(mekan: yer(id), listelerim: l),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets(
    'yemek bölümü seçilen alerjene göre uyarır ve sormayı hatırlatır',
    (t) async {
      final l = Listelerim()..hassasiyetDegistir(Alerjen.kuruyemis);
      await ac(t, 'imam-cagdas', l);
      final bolum = find.byKey(const ValueKey('yemek-bolumu'));
      await t.scrollUntilVisible(bolum, 300);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('yemek-baklava')),
          matching: find.text('Genelde kuruyemiş içerir'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('yemek-patlican-kebabi')),
          matching: find.text('Seçtiklerine genelde uyar'),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('mekâna mutlaka sor'), findsOneWidget);
      expect(find.textContaining('güvenli'), findsNothing);
    },
  );

  testWidgets('menüsü değişen yerde mekâna sorulması söylenir', (t) async {
    await ac(t, 'havara-gogus-mutfagi', Listelerim());
    await t.scrollUntilVisible(find.byKey(const ValueKey('yemek-bolumu')), 300);
    expect(find.textContaining('Menü sık değişiyor'), findsOneWidget);
    expect(find.textContaining('Hassasiyetlerini menüden seç'), findsOneWidget);
  });

  testWidgets('yemek bilgisi olmayan bir müzede bölüm görünmez', (t) async {
    await ac(t, 'zincirli-bedesten', Listelerim());
    expect(find.byKey(const ValueKey('yemek-bolumu')), findsNothing);
  });

  testWidgets('hassasiyet sayfasında seçim yapılır', (t) async {
    final l = Listelerim();
    await t.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) => TextButton(
            onPressed: () => hassasiyetleriAc(c, l),
            child: const Text('aç'),
          ),
        ),
      ),
    );
    await t.tap(find.text('aç'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('hassasiyet-gluten')));
    await t.pump();
    expect(l.hassasiyetler, {Alerjen.gluten});
    expect(find.textContaining('yalnız bu telefonda'), findsOneWidget);
  });

  testWidgets('basamaksız yol açılırken KVKK açık rıza onayı ister', (t) async {
    basamaksizVar = true;
    addTearDown(() => basamaksizVar = false);
    t.view.physicalSize = const Size(1200, 2400);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final l = Listelerim();
    await t.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) => TextButton(
            onPressed: () => hassasiyetleriAc(c, l),
            child: const Text('aç'),
          ),
        ),
      ),
    );
    await t.tap(find.text('aç'));
    await t.pumpAndSettle();

    final dugme = find.byKey(const ValueKey('basamaksiz'));
    await t.ensureVisible(dugme);
    await t.tap(dugme);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('basamaksiz-onay')), findsOneWidget);
    expect(l.basamaksiz, isFalse);

    await t.tap(find.text('Vazgeç'));
    await t.pumpAndSettle();
    expect(l.basamaksiz, isFalse);

    await t.tap(dugme);
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('basamaksiz-onay')));
    await t.pumpAndSettle();
    expect(l.basamaksiz, isTrue);

    await t.tap(dugme);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('basamaksiz-onay')), findsNothing);
    expect(l.basamaksiz, isFalse);
  });
}
