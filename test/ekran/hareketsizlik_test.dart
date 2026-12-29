import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/hareketsizlik_puani.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/durum/susma.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/servis/hareket_algilayici.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'konum_takibi_test.dart' show SahteAlgilayici;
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

  Future<void> ac(
    WidgetTester tester,
    LatLng baslangic, {
    HareketAlgilayici? algilayici,
    SusmaDeposu? susmaDeposu,
  }) async {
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
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          puanlar: puanlar,
          testNotlari: notlar,
          hareketAlgilayici: algilayici,
          susmaDeposu: susmaDeposu,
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

  /// Dakika dakika bekler; uygulamanın dakika sayacı da işler.
  Future<void> bekle(WidgetTester tester, int dakika) async {
    for (var i = 0; i < dakika; i++) {
      simdi = simdi.add(const Duration(minutes: 1));
      await tester.pump(const Duration(minutes: 1));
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

  testWidgets('bir saat oturunca öneriler gelir; birini seçip orada '
      'gezince keşif puanı kazanılır', (tester) async {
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
    expect(find.textContaining('300 puan kazanırsın'), findsOneWidget);
    for (final m in beklenen) {
      expect(find.byKey(ValueKey('oneri-${m.id}')), findsOneWidget);
    }
    expect(
      find.textContaining('Henüz doğrulanmadı'),
      findsWidgets,
      reason: 'Ücret bilgisi yoksa uydurulmaz, eksik olduğu söylenir.',
    );

    // İlk öneriyi seçip "Beni oraya götür".
    final hedef = beklenen.first;
    await tester.tap(find.byKey(ValueKey('oneri-${hedef.id}')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('panel-gotur')));
    await tester.pumpAndSettle();
    expect(notlar.sayi(OlayTuru.oneriRotasi), 1);

    final once = puanlar.toplam;
    await yuru(tester, oturulan, hedef.konum);
    expect(puanlar.toplam, greaterThan(once), reason: 'yürüyüş puanı');
    // Gezme süresinin üçte biri kadar orada kalır; dönmesi gerekmez.
    for (var d = 0; d <= kalmaDakikasi(hedef); d += 5) {
      simdi = simdi.add(const Duration(minutes: 5));
      kaynak.git(hedef.konum);
      await tester.pump();
    }
    expect(listelerim.ugradiMi(hedef.id), isTrue);
    expect(puanlar.kayitlar.any((k) => k.tur == PuanTuru.ugrama), isTrue);
    final kesif = puanlar.kayitlar.where((k) => k.tur == PuanTuru.kesif);
    expect(kesif, hasLength(1));
    expect(kesif.single.puan, HareketsizlikPuani.kesifPuani);
    expect(notlar.sayi(OlayTuru.oneriTamam), 1);
    // Keşiften sonra sıradaki yer, gezilenden farklı türde önerilir.
    final sonraki = notlar.olaylar
        .where((o) => o.tur == OlayTuru.siradakiOnerildi)
        .single;
    final sonrakiYer = pilotMekanlar.firstWhere(
      (m) => m.ad == sonraki.mekanAdi,
    );
    expect(sonrakiYer.id, isNot(hedef.id));

    // Puanlarım açılır; yeni kurallar ve ödüller yakında yazar.
    await tester.pumpAndSettle(const Duration(seconds: 15));
    await menudenAc(tester, 'puanlarim');
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('puan-toplami')), findsOneWidget);
    expect(find.text('${puanlar.toplam}'), findsWidgets);
    expect(find.textContaining('kalkıp 10 dakika yürüyünce'), findsOneWidget);
    expect(find.byKey(const ValueKey('oduller-yakinda')), findsOneWidget);
  });

  testWidgets('öneri seçmeden hemen kalkıp 10 dakika yürüyen yürüyüş ve '
      'hızlı kalkış puanı alır', (tester) async {
    await ac(tester, oturulan);
    // Haber 60. dakikada gelir; hemen yola çıkar.
    await otur(tester, oturulan, 60);
    expect(find.byKey(const ValueKey('oneri-haberi')), findsOneWidget);
    final once = puanlar.toplam;
    // Güneye 900 m yürür (yaklaşık 12,5 dakika).
    final uzak = LatLng(oturulan.latitude - 0.0081, oturulan.longitude);
    await yuru(tester, oturulan, uzak);
    final kalkis = puanlar.kayitlar.where((k) => k.tur == PuanTuru.kalkis);
    expect(kalkis.single.puan, 100);
    expect(
      puanlar.kayitlar.where((k) => k.tur == PuanTuru.hizliKalkis).single.puan,
      50,
    );
    expect(puanlar.kayitlar.any((k) => k.tur == PuanTuru.kesif), isFalse);
    expect(puanlar.toplam, greaterThanOrEqualTo(once + 150));
    await tester.pumpAndSettle(const Duration(seconds: 15));
  });

  testWidgets('arka plandayken saatte bir bildirim gelir; dokununca '
      'öneriler açılır', (tester) async {
    await ac(tester, oturulan);
    arkaPlan(tester);
    await otur(tester, oturulan, 100);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.oneriler.single, startsWith('1 saattir buradasın'));
    expect(bildirimci.oneriler.single, contains('dk gezilir'));
    await otur(tester, oturulan, 30);
    expect(bildirimci.oneriler, hasLength(2));
    expect(bildirimci.oneriler.last, startsWith('2 saattir buradasın'));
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

  testWidgets('çevrede yer yoksa yalnız yürüyüş önerilir; üç haberden '
      'sonra o oturuşta susulur', (tester) async {
    await ac(tester, universite);
    arkaPlan(tester);
    await otur(tester, universite, 70);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.oneriler.single, contains('10 dakika yürürsen'));
    await otur(tester, universite, 240);
    expect(bildirimci.oneriler, hasLength(3));
    expect(bildirimci.oneriler.last, startsWith('3 saattir buradasın'));
  });

  testWidgets('saatlik bildirimde sus düğmeleri var; "Bugün sus" o günün '
      'kalan haberlerini susturur', (tester) async {
    final depo = BellekSusmaDeposu();
    await ac(tester, oturulan, susmaDeposu: depo);
    arkaPlan(tester);
    await otur(tester, oturulan, 60);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.susDugmeliler.single, isTrue);
    bildirimci.dokun!(susBugunYuku);
    await tester.pump();
    expect(depo.veri, DateTime(2026, 12, 17));
    await otur(tester, oturulan, 180);
    expect(bildirimci.oneriler, hasLength(1));
  });

  testWidgets('arka planda basılan "1 saat sus" okunur; süre bitince haber '
      'gelir', (tester) async {
    // Düğmeye uygulama kapalıyken basılmış: bitiş telefona yazılmış.
    final depo = BellekSusmaDeposu()..veri = DateTime(2026, 12, 16, 15, 30);
    await ac(tester, oturulan, susmaDeposu: depo);
    arkaPlan(tester);
    await otur(tester, oturulan, 70);
    expect(bildirimci.oneriler, isEmpty);
    await otur(tester, oturulan, 20);
    expect(bildirimci.oneriler, hasLength(1));
    expect(bildirimci.oneriler.single, startsWith('1 saat 30 dakikadır'));
  });

  testWidgets('araçtayken haber gitmez; inince oturuş baştan sayılır', (
    tester,
  ) async {
    final sensor = SahteAlgilayici();
    await ac(tester, oturulan, algilayici: sensor);
    arkaPlan(tester);
    await bekle(tester, 11);
    expect(sensor.izinSorulan, 1);
    sensor.gonder(HareketDurumu.aracta);
    await tester.pump();
    // Trafikte 70 dakika aynı yerde.
    for (var i = 0; i < 7; i++) {
      kaynak.git(oturulan);
      await bekle(tester, 10);
    }
    expect(bildirimci.oneriler, isEmpty);
    // İndi; yeni oturuş 1 saat dolunca haber verir.
    sensor.gonder(HareketDurumu.yuruyor);
    await tester.pump();
    kaynak.git(oturulan);
    await tester.pump();
    await bekle(tester, 50);
    expect(bildirimci.oneriler, isEmpty);
    kaynak.git(oturulan);
    await bekle(tester, 15);
    expect(bildirimci.oneriler, hasLength(1));
  });

  testWidgets('durmadan 3 km yürüyene bir kez dinlenme önerilir', (
    tester,
  ) async {
    await ac(tester, oturulan);
    arkaPlan(tester);
    // Güneye 3,2 km yürür, sonra 1 km daha.
    final uzak = LatLng(oturulan.latitude - 0.029, oturulan.longitude);
    await yuru(tester, oturulan, uzak);
    expect(bildirimci.oneriYukleri, [dinlenmeYuku]);
    expect(bildirimci.oneriler.single, startsWith('3 km yürüdün'));
    expect(bildirimci.oneriler.single, contains('dinlenmeye ne dersin'));
    expect(notlar.sayi(OlayTuru.dinlenmeOnerildi), 1);
    final dahaUzak = LatLng(uzak.latitude - 0.009, uzak.longitude);
    await yuru(tester, uzak, dahaUzak);
    expect(bildirimci.oneriYukleri, hasLength(1));
  });

  testWidgets('20 dakika oturup kalkan dinlenmiş sayılır', (tester) async {
    await ac(tester, oturulan);
    arkaPlan(tester);
    // 2 km yürür, bir yerde 20 dakika oturur, sonra 2 km daha yürür: toplam 3 km'yi geçse de dinlenme önerilmez.
    final ara = LatLng(oturulan.latitude - 0.018, oturulan.longitude);
    await yuru(tester, oturulan, ara);
    await bekle(tester, 20);
    // Telefon uyurken kalkılmış: ilk konum zaten 200 m ötede gelir.
    final kalkis = LatLng(ara.latitude - 0.002, ara.longitude);
    simdi = simdi.add(const Duration(minutes: 3));
    kaynak.git(kalkis);
    await tester.pump();
    final son = LatLng(ara.latitude - 0.018, ara.longitude);
    await yuru(tester, kalkis, son);
    expect(bildirimci.oneriYukleri, isNot(contains(dinlenmeYuku)));
  });

  testWidgets('akşam 21.00\'de o gün yürüyene tek bir gün sonu özeti '
      'gelir', (tester) async {
    await ac(tester, oturulan);
    arkaPlan(tester);
    final uzak = LatLng(oturulan.latitude - 0.02, oturulan.longitude);
    await yuru(tester, oturulan, uzak);
    simdi = DateTime(2026, 12, 16, 20, 58);
    await bekle(tester, 1);
    expect(bildirimci.gunSonlari, isEmpty);
    await bekle(tester, 3);
    expect(bildirimci.gunSonlari, hasLength(1));
    expect(
      bildirimci.gunSonlari.single,
      startsWith('Günün özeti · Bugün 2,2 km yürüdün'),
    );
    expect(bildirimci.gunSonlari.single, contains('Bu hafta 1/5 gün.'));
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
