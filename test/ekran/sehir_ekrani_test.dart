import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/ekran/sehir_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/veri/hazir_rotalar.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import '../yardimci/ust_arayuz.dart';
import 'varis_test.dart' show BedestendenGecenYol, SahteHaritaDevri, universite;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

const hanlar = 'gaziantep-hanlar-bedestenler';

void main() {
  test('hazır rotaların bütün durakları kendi şehrinde', () {
    final idler = {for (final m in pilotMekanlar) m.id: m};
    for (final r in hazirRotalar) {
      final sehir = pilotBolgeler.firstWhere((b) => b.id == r.sehirId);
      expect(r.duraklar.length, greaterThanOrEqualTo(5), reason: r.id);
      expect(r.duraklar.toSet().length, r.duraklar.length, reason: r.id);
      for (final id in r.duraklar) {
        expect(idler[id], isNotNull, reason: '${r.id}: $id');
        expect(sehir.iceriyorMu(idler[id]!.konum), isTrue, reason: id);
      }
    }
    expect(
      {for (final r in hazirRotalar) r.sehirId},
      {for (final b in pilotBolgeler) b.id},
    );
  });

  test('yaklaşık süre beşer dakikaya yuvarlanır', () {
    expect(yaklasikSure(42), 'yaklaşık 40 dk');
    expect(yaklasikSure(60), 'yaklaşık 1 sa');
    expect(yaklasikSure(133), 'yaklaşık 2 sa 15 dk');
  });

  late Listelerim listelerim;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    listelerim = Listelerim();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: listelerim,
          mola: MolaKontrol(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: BedestendenGecenYol(),
          haritaDevri: SahteHaritaDevri(),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
  }

  Future<void> rotayiAl(WidgetTester tester) async {
    final dugme = find.byKey(const ValueKey('hazir-rota-al-$hanlar'));
    await tester.scrollUntilVisible(dugme, 200);
    await tester.tap(dugme);
    await tester.pumpAndSettle();
  }

  testWidgets('menüden şehir sayfası açılır, keşif ve rotalar görünür', (
    tester,
  ) async {
    await ac(tester);
    listelerim.ugramaDegistir('gaziantep-kalesi');
    await menudenAc(tester, 'menu-sehir');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('sehir-sayfasi')), findsOneWidget);
    expect(find.text('Gaziantep'), findsWidgets);
    final toplam = pilotMekanlar
        .where((m) => pilotBolgeler.first.iceriyorMu(m.konum))
        .length;
    expect(find.text('$toplam yerden 1 tanesine uğradın'), findsOneWidget);
    expect(find.byKey(const ValueKey('hazir-rota-$hanlar')), findsOneWidget);
    expect(find.textContaining('7 durak ·'), findsOneWidget);
    expect(find.text('7 duraktan 1 tanesine uğradın.'), findsOneWidget);
    // İstanbul'un rotası Gaziantep sayfasında yok.
    expect(
      find.byKey(const ValueKey('hazir-rota-istanbul-sultanahmet')),
      findsNothing,
    );
  });

  testWidgets('"Rotama al" durakları Rotam\'a sırayla koyar', (tester) async {
    await ac(tester);
    await menudenAc(tester, 'menu-sehir');
    await tester.pumpAndSettle();
    await rotayiAl(tester);
    final rota = hazirRotalar.firstWhere((r) => r.id == hanlar);
    expect(listelerim.rotam, rota.duraklar);
    expect(find.byKey(const ValueKey('sehir-sayfasi')), findsNothing);
    expect(find.byKey(const ValueKey('rotama-basla')), findsOneWidget);
  });

  testWidgets('dolu Rotam ancak onayla değişir', (tester) async {
    await ac(tester);
    listelerim.rotaDegistir('mutfak-sanatlari-merkezi');
    await menudenAc(tester, 'menu-sehir');
    await tester.pumpAndSettle();
    await rotayiAl(tester);
    expect(find.text('Rotam değişsin mi?'), findsOneWidget);
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(listelerim.rotam, ['mutfak-sanatlari-merkezi']);
    await rotayiAl(tester);
    await tester.tap(find.byKey(const ValueKey('rotam-degissin')));
    await tester.pumpAndSettle();
    expect(listelerim.rotam.first, 'gaziantep-kalesi');
  });

  testWidgets('çevre sayfasından başka şehrin sayfası açılır', (tester) async {
    await ac(tester);
    await tester.tap(find.byKey(const ValueKey('bolge-sec')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('sehir-istanbul')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('hazir-rota-istanbul-sultanahmet')),
      findsOneWidget,
    );
  });

  testWidgets(
    'gezi günlüğü uğranan yerleri tarihleriyle, yenisi üstte sıralar',
    (tester) async {
      await ac(tester);
      listelerim
        ..ugrandi('gaziantep-kalesi', zaman: DateTime(2026, 12, 15, 10, 5))
        ..ugrandi('zincirli-bedesten', zaman: DateTime(2026, 12, 17, 14, 30));
      await menudenAc(tester, 'menu-sehir');
      await tester.pumpAndSettle();
      final gunluk = find.byKey(const ValueKey('gezi-gunlugu'));
      await tester.scrollUntilVisible(gunluk, 200);
      expect(find.text('17 Aralık 2026'), findsOneWidget);
      expect(find.text('15 Aralık 2026'), findsOneWidget);
      expect(find.text('14:30'), findsOneWidget);
      final ust = tester.getTopLeft(
        find.byKey(const ValueKey('gunluk-zincirli-bedesten')),
      );
      final alt = tester.getTopLeft(
        find.byKey(const ValueKey('gunluk-gaziantep-kalesi')),
      );
      expect(ust.dy, lessThan(alt.dy));
    },
  );
}
