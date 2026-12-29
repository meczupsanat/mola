import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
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
    expect(yaklasikSure(118), 'yaklaşık 2 sa');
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
    await tester.ensureVisible(dugme);
    await tester.pumpAndSettle();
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
    expect(find.text('1/$toplam'), findsOneWidget);
    expect(find.byKey(const ValueKey('hazir-rota-$hanlar')), findsOneWidget);
    expect(find.textContaining('7 durak ·'), findsOneWidget);
    expect(find.text('7 duraktan 1 tanesine uğradın.'), findsOneWidget);
    // Kale şu an kapalı: rota kartı bunu söyler.
    expect(find.text('Şu an kapalı durak: Gaziantep Kalesi'), findsOneWidget);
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

  testWidgets('dolu Rotam silinmez, Rotalarım\'da saklanır', (tester) async {
    await ac(tester);
    listelerim.rotaDegistir('mutfak-sanatlari-merkezi');
    await menudenAc(tester, 'menu-sehir');
    await tester.pumpAndSettle();
    await rotayiAl(tester);
    final rota = hazirRotalar.firstWhere((r) => r.id == hanlar);
    expect(listelerim.rotam, rota.duraklar);
    final kayitli = listelerim.kayitliRotalar;
    expect(kayitli.map((k) => k.ad), [rota.ad, 'Önceki rotam']);
    expect(kayitli.last.duraklar, ['mutfak-sanatlari-merkezi']);
  });

  testWidgets('Rotalarım: kaydet, başla ve sil', (tester) async {
    await ac(tester);
    listelerim.rotaDegistir('gaziantep-kalesi');
    listelerim.rotaDegistir('mutfak-sanatlari-merkezi');
    listelerim.rotaKaydet('Akşam turu', ['emine-gogus-mutfak-muzesi']);
    await menudenAc(tester, 'menu-rotalarim');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rotalarim')), findsOneWidget);
    expect(find.byKey(const ValueKey('kayitli-rota-0')), findsOneWidget);

    // Şu anki rotayı kaydet.
    await tester.tap(find.byKey(const ValueKey('rotalarim-kaydet')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('rota-adi')), 'Kale');
    await tester.tap(find.byKey(const ValueKey('rota-adi-tamam')));
    await tester.pumpAndSettle();
    expect(listelerim.kayitliRotalar.first.ad, 'Kale');
    expect(find.byKey(const ValueKey('rotalarim-kaydet')), findsNothing);
    await tester.pump(const Duration(seconds: 6)); // kayıt bildirimi gitsin
    await tester.pumpAndSettle();

    // Sil ve geri al.
    await tester.tap(find.byKey(const ValueKey('kayitli-sil-0')));
    await tester.pumpAndSettle();
    expect(listelerim.kayitliRotalar.map((k) => k.ad), ['Akşam turu']);
    await tester.tap(find.text('Geri al'));
    await tester.pumpAndSettle();
    expect(listelerim.kayitliRotalar, hasLength(2));

    // Kayıtlı rotaya başla: Rotam olur, harita yürüyüşe geçer.
    final i = listelerim.kayitliRotalar.indexWhere((k) => k.ad == 'Akşam turu');
    await tester.tap(find.byKey(ValueKey('kayitli-basla-$i')));
    await tester.pumpAndSettle();
    expect(listelerim.rotam, ['emine-gogus-mutfak-muzesi']);
    expect(find.byKey(const ValueKey('rotalarim')), findsNothing);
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
    'şehir defteri uğranan yerlerin mühürlerini, yenisi önce gösterir',
    (tester) async {
      await ac(tester);
      listelerim
        ..ugrandi('gaziantep-kalesi', zaman: DateTime(2026, 12, 15, 10, 5))
        ..ugrandi('zincirli-bedesten', zaman: DateTime(2026, 12, 17, 14, 30))
        ..yerindeDinlendi('gaziantep-kalesi');
      await tester.tap(find.byKey(const ValueKey('bant-defter')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('sehir-defteri')), findsOneWidget);
      final yeni = find.byKey(const ValueKey('muhur-zincirli-bedesten'));
      await tester.scrollUntilVisible(yeni, 200);
      final eski = find.byKey(const ValueKey('muhur-gaziantep-kalesi'));
      expect(eski, findsOneWidget);
      final a = tester.getTopLeft(yeni), b = tester.getTopLeft(eski);
      expect(a.dy < b.dy || (a.dy == b.dy && a.dx < b.dx), isTrue);
      expect(
        find.bySemanticsLabel(RegExp('Gaziantep Kalesi: altın mühür')),
        findsOneWidget,
      );
    },
  );
}
