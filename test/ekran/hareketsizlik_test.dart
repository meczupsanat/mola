import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'varis_test.dart' show universite, yer;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;
import '../yardimci/ust_arayuz.dart';

/// Kaleden yaklaşık 440 m güneyde, dibinde MOLA yeri olmayan bir kafe.
LatLng get oturulan => LatLng(
  yer('gaziantep-kalesi').konum.latitude - 0.004,
  yer('gaziantep-kalesi').konum.longitude,
);

void main() {
  late YuruyusKaynagi kaynak;
  late SahteBildirimci bildirimci;
  late Puanlar puanlar;
  late Listelerim listelerim;
  late DateTime simdi;
  late TestNotlari notlar;

  Future<void> ac(WidgetTester tester, LatLng baslangic) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    simdi = DateTime(2026, 12, 16, 14);
    puanlar = Puanlar(saat: () => simdi);
    listelerim = Listelerim();
    notlar = TestNotlari(saat: () => simdi);
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: listelerim,
          mola: MolaKontrol(),
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          puanlar: puanlar,
          testNotlari: notlar,
        ),
      ),
    );
    await tester.pump();
    kaynak.git(baslangic);
    await tester.pumpAndSettle();
  }

  /// [dakika] boyunca yerinde oturur; telefonun konumu birkaç metre kayar.
  Future<void> otur(WidgetTester tester, LatLng k, int dakika) async {
    for (var i = 0; i < dakika; i += 10) {
      simdi = simdi.add(const Duration(minutes: 10));
      kaynak.git(LatLng(k.latitude + (i.isEven ? 0.00002 : 0), k.longitude));
      await tester.pump();
    }
  }

  /// Saniyede 1,2 m hızla [a]'dan [b]'ye yürür.
  Future<void> yuru(WidgetTester tester, LatLng a, LatLng b) async {
    final metre = metreArasi(a, b);
    final adim = (metre / 20).ceil();
    for (var i = 1; i <= adim; i++) {
      final t = i / adim;
      simdi = simdi.add(
        Duration(milliseconds: (metre / adim / 1.2 * 1000).round()),
      );
      kaynak.git(
        LatLng(
          a.latitude + (b.latitude - a.latitude) * t,
          a.longitude + (b.longitude - a.longitude) * t,
        ),
      );
      await tester.pump();
    }
  }

  void arkaPlan(WidgetTester tester) {
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
  }

  testWidgets('bir saat oturunca öneriler gelir; birini gezip dönünce '
      'bonus puan kazanılır', (tester) async {
    // Öneri 14.00'te oturup 70 dakika sonra gelir; kapılı yerler o
    // saatte açıksa önerilir.
    final beklenen = hareketOnerileri(
      oturulan,
      pilotMekanlar,
      simdi: DateTime(2026, 12, 16, 15, 10),
    );
    expect(beklenen, isNotEmpty);
    expect(beklenen.length, lessThanOrEqualTo(enFazlaOneri));
    expect(beklenen.map((m) => m.tur).toSet(), hasLength(beklenen.length));

    await ac(tester, oturulan);
    await otur(tester, oturulan, 50);
    expect(find.byKey(const ValueKey('oneri-haberi')), findsNothing);
    await otur(tester, oturulan, 20);
    await tester.pump();
    expect(find.byKey(const ValueKey('oneri-haberi')), findsOneWidget);
    expect(find.textContaining('1 saattir buradasın'), findsOneWidget);

    expect(find.text('Göster'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Göster'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('oneri-listesi')), findsOneWidget);
    for (final m in beklenen) {
      expect(find.byKey(ValueKey('oneri-${m.id}')), findsOneWidget);
    }
    expect(
      find.textContaining('henüz doğrulanmadı'),
      findsWidgets,
      reason: 'Ücret bilgisi yoksa uydurulmaz, eksik olduğu söylenir.',
    );
    Navigator.of(tester.element(find.byKey(const ValueKey('oneri-listesi'))))
        .pop();
    await tester.pumpAndSettle();

    // İlk öneriye yürü, beş dakika gez, geri dön.
    final hedef = beklenen.first.konum;
    final once = puanlar.toplam;
    await yuru(tester, oturulan, hedef);
    expect(puanlar.toplam, greaterThan(once), reason: 'yürüyüş puanı');
    simdi = simdi.add(const Duration(minutes: 6));
    kaynak.git(hedef);
    await tester.pump();
    expect(listelerim.ugradiMi(beklenen.first.id), isTrue);
    expect(puanlar.kayitlar.any((k) => k.tur == PuanTuru.ugrama), isTrue);
    await yuru(tester, hedef, oturulan);
    expect(puanlar.kayitlar.any((k) => k.tur == PuanTuru.oneri), isTrue);
    expect(puanlar.toplam, greaterThan(once + 250));

    // Puanlarım açılır; ödüller yakında yazar.
    await tester.pumpAndSettle(const Duration(seconds: 15));
    await menudenAc(tester, 'puanlarim');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('puan-toplami')), findsOneWidget);
    expect(find.text('${puanlar.toplam}'), findsWidgets);
    expect(find.byKey(const ValueKey('oduller-yakinda')), findsOneWidget);
  });

  testWidgets('öneriye rota başlatılıp konum yere varmasa da tahmini '
      'sürenin yarısı dolunca gidilmiş sayılır', (tester) async {
    // Öneri 14.00'te oturup 70 dakika sonra gelir; kapılı yerler o
    // saatte açıksa önerilir.
    final beklenen = hareketOnerileri(
      oturulan,
      pilotMekanlar,
      simdi: DateTime(2026, 12, 16, 15, 10),
    );
    final hedef = beklenen.first;
    final sure = oneriBeklenenDakika(oturulan, hedef);

    await ac(tester, oturulan);
    await otur(tester, oturulan, 70);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Göster'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('oneri-${hedef.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();
    expect(notlar.sayi(OlayTuru.oneriRotasi), 1);

    // Yola çıkar ama konum yere varamaz (müze içi, kapanan uygulama).
    // Son görülen konum yerin çok uzağında kalır.
    final yolda = LatLng(oturulan.latitude - 0.002, oturulan.longitude);
    expect(metreArasi(oturulan, yolda), greaterThan(yerindeCemberi));

    // Hemen dönerse sayılmaz.
    await yuru(tester, oturulan, yolda);
    await yuru(tester, yolda, oturulan);
    expect(notlar.oneriyeGidilen, 0);

    // Tahmini sürenin yarısından fazla uzakta kalınca sayılır.
    await yuru(tester, oturulan, yolda);
    simdi = simdi.add(Duration(minutes: sure ~/ 2 + 1));
    await yuru(tester, yolda, oturulan);
    expect(notlar.sayi(OlayTuru.oneriyeGidildiSureden), 1);
    expect(notlar.sayi(OlayTuru.oneriyeGidildi), 0);
    expect(notlar.oneriOrani, 100);
    expect(puanlar.kayitlar.any((k) => k.tur == PuanTuru.oneri), isTrue);
    expect(notlar.disaAktar(), contains('süreden 1'));
    await tester.pumpAndSettle(const Duration(seconds: 15));
  });

  testWidgets('arka plandayken tek bildirim gelir; dokununca öneriler açılır', (
    tester,
  ) async {
    await ac(tester, oturulan);
    arkaPlan(tester);
    await otur(tester, oturulan, 130);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.oneriler.single, startsWith('1 saattir buradasın'));
    expect(bildirimci.oneriler.single, contains('dk gezilir'));
    for (final d in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    bildirimci.dokun!(oneriYuku);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('oneri-listesi')), findsOneWidget);
  });

  testWidgets('çevrede yer yoksa yalnız yürüyüş önerilir, günde bir kez', (
    tester,
  ) async {
    await ac(tester, universite);
    arkaPlan(tester);
    await otur(tester, universite, 70);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.oneriler.single, contains('yürüdükçe puan kazanırsın'));
    // Başka bir yere geçip orada da oturunca aynı gün ikinci kez gelmez.
    final baska = LatLng(universite.latitude + 0.01, universite.longitude);
    kaynak.git(baska);
    await tester.pump();
    await otur(tester, baska, 70);
    expect(bildirimci.oneriler, hasLength(1));
  });

  testWidgets('gece öneri gelmez', (tester) async {
    await ac(tester, oturulan);
    simdi = DateTime(2026, 12, 16, 22, 30);
    kaynak.git(LatLng(oturulan.latitude + 0.01, oturulan.longitude));
    await tester.pump();
    arkaPlan(tester);
    await otur(tester, oturulan, 120);
    expect(bildirimci.oneriler, isEmpty);
  });
}
