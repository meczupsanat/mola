import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/semt_sayfalari.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/model/damga.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/veri/hazir_rotalar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  final dudenler = [
    for (final m in pilotMekanlar)
      if ({'peynirlikonu-magarasi', 'cukurpinar-magarasi'}.contains(m.id)) m,
  ];

  test('derin düdenler haritada, tehlikesi üç dilde ve ölüm olayıyla', () {
    expect(dudenler, hasLength(2));
    for (final m in dudenler) {
      expect(m.tehlikeli, isTrue, reason: m.id);
      for (final (d, girme, olum) in [
        (Dil.tr, 'Girme', 'canını aldı'),
        (Dil.en, 'Do not enter', 'killed a caver'),
        (Dil.ar, 'لا تدخل', 'أودى'),
      ]) {
        dilAyari.value = d;
        expect(m.ozetYazisi, startsWith(girme), reason: '${m.id} $d');
        expect(m.kapaliNedeniYazisi, contains('2001'), reason: '${m.id} $d');
        expect(m.kapaliNedeniYazisi, contains(olum), reason: '${m.id} $d');
        // Yanına gelene hikâye daveti değil uyarı gider.
        expect(yakinlikGovdesi(m), contains(m.kapaliNedeniYazisi!));
        expect(
          yakinlikGovdesi(m),
          isNot(contains(ceviri.hikayesiniDinlemekIcinDokun)),
        );
      }
    }
  });

  test('uygulama tehlikeli yere çağırmaz', () {
    for (final m in dudenler) {
      expect(m.onerilirMi(DateTime(2027, 6, 1, 12)), isFalse);
      expect(damgaSetiAnahtari(m), isNull);
      for (final r in hazirRotalar) {
        expect(r.duraklar, isNot(contains(m.id)));
      }
      final sayfa = semtSayfalari(
        yerler: [m],
        ugrama: (_) => null,
        ugrandiMi: (_) => true,
      );
      expect(sayfa, isEmpty);
    }
  });

  test('Adamkayalar inişinin tehlikesi üç dilde yazıyor', () {
    final m = pilotMekanlar.firstWhere((m) => m.id == 'adamkayalar');
    dilAyari.value = Dil.tr;
    expect(m.notYazisi, contains('tehlikeli'));
    dilAyari.value = Dil.en;
    expect(m.notYazisi, contains('dangerous'));
    dilAyari.value = Dil.ar;
    expect(m.notYazisi, contains('وخطِر'));
  });

  testWidgets('panelde uyarı var, yol tarifi ve rota düğmesi yok; küçük '
      'ekran ve büyük yazıda taşmaz', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    for (final d in Dil.values) {
      dilAyari.value = d;
      for (final m in dudenler) {
        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(
                size: Size(320, 640),
                textScaler: TextScaler.linear(1.6),
              ),
              child: Scaffold(
                body: MekanPaneli(
                  mekan: m,
                  metre: 120,
                  listelerim: Listelerim(),
                  dinle: () {},
                  kapat: () {},
                  kesfet: () {},
                  gizle: () {},
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: '${m.id} $d');
        expect(find.byKey(const ValueKey('panel-gotur')), findsNothing);
        expect(find.byKey(const ValueKey('panel-rota')), findsNothing);
        expect(find.byKey(const ValueKey('panel-dinle')), findsOneWidget);
        expect(find.text(m.ozetYazisi), findsOneWidget);
      }
    }
  });

  testWidgets('sayfadaki uyarı tehlikeyi ve ölüm olayını yazar', (
    tester,
  ) async {
    final m = dudenler.firstWhere((m) => m.id == 'peynirlikonu-magarasi');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: KapaliUyarisi(mekan: m)),
      ),
    );
    expect(find.text('Girme, hayatî tehlike var'), findsOneWidget);
    expect(find.textContaining('canını aldı'), findsOneWidget);
    expect(find.text('Şu an ziyarete kapalı'), findsNothing);
  });
}
