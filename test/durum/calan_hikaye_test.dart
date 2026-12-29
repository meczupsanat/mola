import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/calan_hikaye.dart';
import 'package:mola/ekran/dinlenen_cubugu.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

class _Ses extends SesKontrol {
  _Ses() : super('Bir. İki.');
  bool kapandi = false;

  @override
  bool get ileriGeriVar => false;

  @override
  String get kaynakYazisi => '';

  @override
  Future<void> oynat() async => guncelle(durum: SesDurumu.caliyor);

  @override
  Future<void> duraklat() async => guncelle(durum: SesDurumu.duraklatildi);

  void bitir() => guncelle(durum: SesDurumu.bitti);

  @override
  void dispose() {
    kapandi = true;
    super.dispose();
  }
}

void main() {
  final a = pilotMekanlar.first;
  final b = pilotMekanlar[1];

  test('sayfa kapanınca çalan hikâye sürer, başlamamış olan bırakılır', () {
    final c = CalanHikaye();
    final s = c.al(a, (_) => _Ses()) as _Ses;
    s.oynat();
    c.sayfaKapandi(s);
    expect(s.kapandi, isFalse);
    expect(c.etkin, isTrue);
    // Sayfa yeniden açılınca aynı oynatıcı gelir.
    expect(identical(c.al(a, (_) => _Ses()), s), isTrue);

    final c2 = CalanHikaye();
    final s2 = c2.al(a, (_) => _Ses()) as _Ses;
    c2.sayfaKapandi(s2);
    expect(s2.kapandi, isTrue);
    expect(c2.mekan, isNull);
  });

  test('başka bir hikâye başlayınca eskisi durur; bitince bir kez haber', () {
    final c = CalanHikaye();
    final s = c.al(a, (_) => _Ses()) as _Ses;
    s.oynat();
    var biten = 0;
    final s2 = c.al(b, (_) => _Ses(), bitince: () => biten++) as _Ses;
    expect(s.kapandi, isTrue);
    s2
      ..oynat()
      ..bitir()
      ..bitir();
    expect(biten, 1);
  });

  test('aynı hikâye yeniden dinlenince bitişi yine haber verilir', () {
    final c = CalanHikaye();
    var biten = 0;
    final s = c.al(a, (_) => _Ses(), bitince: () => biten++) as _Ses;
    s
      ..oynat()
      ..bitir()
      ..oynat()
      ..bitir();
    expect(biten, 2);
  });

  testWidgets('çubuk çalarken görünür; durdurunca kalkar', (t) async {
    final c = CalanHikaye();
    var acildi = false;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DinlenenCubugu(kaynak: c, ac: () => acildi = true),
        ),
      ),
    );
    expect(find.byKey(const ValueKey('dinlenen-cubugu')), findsNothing);
    final s = c.al(a, (_) => _Ses());
    await s.oynat();
    await t.pump();
    expect(find.textContaining(a.ad), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('dinlenen-degistir')));
    await t.pump();
    expect(s.durum, SesDurumu.duraklatildi);

    await t.tap(find.byKey(const ValueKey('dinlenen-cubugu')));
    expect(acildi, isTrue);

    await t.tap(find.byKey(const ValueKey('dinlenen-durdur')));
    await t.pump();
    expect(find.byKey(const ValueKey('dinlenen-cubugu')), findsNothing);
  });
}
