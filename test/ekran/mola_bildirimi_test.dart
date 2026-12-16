import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'varis_test.dart' show yer;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

void main() {
  late SahteBildirimci bildirimci;
  late MolaKontrol mola;
  late DateTime simdi;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    simdi = DateTime(2026, 12, 16, 14);
    mola = MolaKontrol(saat: () => simdi);
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: mola,
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          puanlar: Puanlar(saat: () => simdi),
          testNotlari: TestNotlari(saat: () => simdi),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(yer('gaziantep-kalesi').konum);
    await tester.pumpAndSettle();
  }

  String kur(DateTime t) => 'kur ${t.toIso8601String()}';

  testWidgets('mola bitişine telefon bildirimi kurulur, durunca kalkar, '
      'yeniden başlayınca kalan süreye göre kurulur', (tester) async {
    await ac(tester);
    mola.baslat();
    await tester.pump();
    expect(bildirimci.molaBitisleri, [kur(DateTime(2026, 12, 16, 14, 45))]);

    // Saniyeler geçerken yeniden kurulmaz.
    simdi = simdi.add(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 3));
    expect(bildirimci.molaBitisleri, hasLength(1));

    simdi = DateTime(2026, 12, 16, 14, 10);
    mola.duraklat();
    await tester.pump();
    expect(bildirimci.molaBitisleri.last, 'iptal');

    simdi = DateTime(2026, 12, 16, 15);
    mola.baslat();
    await tester.pump();
    expect(bildirimci.molaBitisleri.last, kur(DateTime(2026, 12, 16, 15, 35)));

    mola.sifirla();
    await tester.pump();
    expect(bildirimci.molaBitisleri.last, 'iptal');
  });

  testWidgets('arka planda süre dolunca kurulu bildirim kaldırılmaz; '
      'öneri bildirimi aynı numarayla onun yerine geçer', (tester) async {
    await ac(tester);
    mola.baslat();
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    simdi = simdi.add(const Duration(minutes: 46));
    await tester.pump(const Duration(seconds: 1));
    expect(bildirimci.molaBitisleri, hasLength(1));
    expect(bildirimci.oneriler.single, startsWith(molaBitisiBasligi));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    mola.sifirla();
    await tester.pumpAndSettle();
  });

  testWidgets('uygulama açıkken süre dolunca kurulu bildirim kaldırılır', (
    tester,
  ) async {
    await ac(tester);
    mola.baslat();
    await tester.pump();
    simdi = simdi.add(const Duration(minutes: 46));
    await tester.pump(const Duration(seconds: 1));
    expect(bildirimci.molaBitisleri.last, 'iptal');
    mola.sifirla();
    await tester.pumpAndSettle();
  });
}
