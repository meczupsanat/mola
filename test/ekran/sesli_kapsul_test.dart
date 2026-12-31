import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/okuma_hizi.dart';
import 'package:mola/ekran/sesli_kapsul.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

class SahteSes extends SesKontrol {
  SahteSes(super.metin, {required this.kayitli});
  final bool kayitli;
  Duration atlanan = Duration.zero;

  @override
  bool get ileriGeriVar => kayitli;

  @override
  String get kaynakYazisi => kayitli ? 'Ses kaydı' : 'Cihazın sesiyle';

  @override
  Future<void> oynat() async => guncelle(
    durum: SesDurumu.caliyor,
    sure: kayitli ? const Duration(seconds: 60) : null,
  );

  void hataVer() => guncelle(durum: SesDurumu.hata);

  void bitir() => guncelle(durum: SesDurumu.bitti);

  @override
  Future<void> duraklat() async => guncelle(durum: SesDurumu.duraklatildi);

  @override
  Future<void> atla(Duration fark) async {
    atlanan += fark;
    final k = konum + fark;
    guncelle(konum: k, okunanParca: oranlaParca(k, sure));
  }
}

Future<SahteSes> ac(
  WidgetTester tester, {
  required bool kayitli,
  bool kendiliginden = false,
  VoidCallback? bitince,
}) async {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  late SahteSes ses;
  final Mekan kale = ornekMekanlar.first;
  await tester.pumpWidget(
    MaterialApp(
      theme: molaTemasi(),
      home: SesliKapsulEkrani(
        mekan: kale,
        kendiliginBasla: kendiliginden,
        bitince: bitince,
        kurucu: (m) => ses = SahteSes(m.hikaye, kayitli: kayitli),
      ),
    ),
  );
  await tester.pump();
  return ses;
}

void main() {
  testWidgets('hikâye sonuna kadar dinlenince bir kez haber verir', (
    tester,
  ) async {
    var biten = 0;
    final ses = await ac(tester, kayitli: false, bitince: () => biten++);
    await ses.oynat();
    await tester.pump();
    expect(biten, 0);
    ses.bitir();
    await tester.pump();
    ses.bitir();
    await tester.pump();
    expect(biten, 1);
  });

  testWidgets('kayıt yokken cihaz sesiyle oynar; ileri ve geri kapalı', (
    tester,
  ) async {
    final ses = await ac(tester, kayitli: false);
    expect(find.byKey(const ValueKey('ses-dalgasi')), findsOneWidget);
    expect(find.text('Cihazın sesiyle'), findsOneWidget);
    expect(find.byKey(const ValueKey('metin-0')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('oynat')));
    await tester.pump();
    expect(ses.durum, SesDurumu.caliyor);
    expect(find.byTooltip('Durdur'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ileri-10')));
    await tester.pump();
    expect(ses.atlanan, Duration.zero);
    await tester.tap(find.byKey(const ValueKey('oynat')));
    await tester.pump();
    expect(ses.durum, SesDurumu.duraklatildi);
    await tester.pumpAndSettle();
  });

  testWidgets('kayıt varken 10 sn ileri ve geri gider, süre görünür', (
    tester,
  ) async {
    final ses = await ac(tester, kayitli: true, kendiliginden: true);
    expect(ses.durum, SesDurumu.caliyor);
    expect(find.text('00:00 / 01:00'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('ileri-10')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('ileri-10')));
    await tester.pump();
    expect(find.text('00:20 / 01:00'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('geri-10')));
    await tester.pump();
    expect(ses.atlanan, const Duration(seconds: 10));
    await tester.pumpAndSettle();
  });

  testWidgets('ses açılamazsa uyarı çıkar, düğme yeniden dener', (
    tester,
  ) async {
    final ses = await ac(tester, kayitli: true);
    ses.hataVer();
    await tester.pump();
    expect(find.textContaining('Ses açılamadı'), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('oynat')));
    await tester.pump();
    expect(ses.durum, SesDurumu.caliyor);
    expect(find.textContaining('Ses açılamadı'), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('bir cümleye dokununca okuma o cümleden başlar', (tester) async {
    final ses = await ac(tester, kayitli: false);
    expect(ses.parcalar.length, greaterThan(2));
    await tester.tap(find.byKey(const ValueKey('cumle-2')));
    await tester.pump();
    expect(ses.okunanParca, 2);
    expect(ses.durum, SesDurumu.caliyor);
    await tester.tap(find.byKey(const ValueKey('cumle-1')));
    await tester.pump();
    expect(ses.okunanParca, 1);
    expect(ses.durum, SesDurumu.caliyor);
  });

  testWidgets('okuma hızı düğmesi hızı döngüsel değiştirir', (tester) async {
    okumaHiziAyari.value = OkumaHizi.normal;
    addTearDown(() => okumaHiziAyari.value = OkumaHizi.normal);
    await ac(tester, kayitli: false);
    final hiz = find.byKey(const ValueKey('ses-hizi'));
    expect(
      find.descendant(of: hiz, matching: find.text('1.0×')),
      findsOneWidget,
    );
    await tester.tap(hiz);
    await tester.pump();
    expect(okumaHiziAyari.value, OkumaHizi.hizli);
    expect(
      find.descendant(of: hiz, matching: find.text('1.25×')),
      findsOneWidget,
    );
    await tester.tap(hiz);
    await tester.pump();
    expect(okumaHiziAyari.value, OkumaHizi.yavas);
    expect(
      find.descendant(of: hiz, matching: find.text('0.8×')),
      findsOneWidget,
    );
    await tester.tap(hiz);
    await tester.pump();
    expect(okumaHiziAyari.value, OkumaHizi.normal);
  });
}
