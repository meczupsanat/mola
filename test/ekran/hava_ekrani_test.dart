import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/hava.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'hareketsizlik_test.dart' show oturulan;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

class SahteHava implements HavaServisi {
  SahteHava(this.saatler);
  List<HavaSaati> saatler;
  int istek = 0;

  @override
  Future<List<HavaSaati>?> tahmin(LatLng k) async {
    istek++;
    return saatler;
  }
}

/// Öğleden sonrası çok sıcak bir temmuz günü.
List<HavaSaati> sicakGun(DateTime t) => [
  for (var s = 0; s < 24; s++)
    HavaSaati(
      zaman: DateTime(t.year, t.month, t.day, s),
      sicaklik: s >= 12 && s <= 17 ? 37 : 27,
      hissedilen: s >= 12 && s <= 17 ? 39 : 27,
      uv: s >= 11 && s <= 15 ? 9 : 2,
    ),
];

void main() {
  late YuruyusKaynagi kaynak;
  late SahteBildirimci bildirimci;
  late DateTime simdi;
  late SahteHava hava;

  /// Açık haber çubuğunun süresinin dolmasını bekler. Sayaç ekran yeniden
  /// çizilince kurulduğu için önce konum bir kez yenilenir.
  Future<void> bekle(WidgetTester tester) async {
    await tester.pumpAndSettle();
    kaynak.git(oturulan);
    await tester.pump();
    await tester.pump(const Duration(seconds: 13));
    await tester.pumpAndSettle();
  }

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    simdi = DateTime(2027, 7, 20, 9);
    hava = SahteHava(sicakGun(simdi));
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          saat: () => simdi,
          havaServisi: hava,
        ),
      ),
    );
    await tester.pump();
    kaynak.git(oturulan);
    await tester.pump();
    await tester.pump();
  }

  testWidgets('sabah ilk açılışta günün hava notu bir kez gelir', (
    tester,
  ) async {
    await ac(tester);
    expect(find.byKey(const ValueKey('hava-hazirlik')), findsOneWidget);
    expect(find.textContaining('Bugün çıkmadan önce'), findsOneWidget);
    expect(find.textContaining('39°C'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Ayrıntılar'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hava-notu')), findsOneWidget);
    expect(find.textContaining('UV 9'), findsOneWidget);
    expect(find.text('Kaynak: Open-Meteo'), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const ValueKey('hava-notu')))).pop();
    await bekle(tester);

    // Aynı gün yeniden gelmez.
    simdi = simdi.add(const Duration(minutes: 30));
    kaynak.git(LatLng(oturulan.latitude + 0.00001, oturulan.longitude));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('hava-hazirlik')), findsNothing);
  });

  testWidgets('öğleden sonra sıcakta gezerken yakındaki serin yerler '
      'önerilir; iki saat içinde tekrar etmez', (tester) async {
    await ac(tester);
    await bekle(tester);
    expect(find.byKey(const ValueKey('hava-onerisi')), findsNothing);

    simdi = DateTime(2027, 7, 20, 14);
    kaynak.git(LatLng(oturulan.latitude + 0.0002, oturulan.longitude));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('hava-onerisi')), findsOneWidget);
    expect(find.textContaining('Hava çok sıcak'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('oneri-haberi')),
      findsNothing,
      reason: 'Sıcakta yürüyüş önerilmez.',
    );
    expect(find.textContaining('sana iyi gelecektir'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Göster'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hava-listesi')), findsOneWidget);
    Navigator.of(tester.element(find.byKey(const ValueKey('hava-listesi'))))
        .pop();
    await bekle(tester);

    simdi = simdi.add(const Duration(minutes: 30));
    kaynak.git(LatLng(oturulan.latitude + 0.0004, oturulan.longitude));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('hava-onerisi')), findsNothing);
  });

  testWidgets('arka plandayken hava önerisi bildirim olarak gelir', (
    tester,
  ) async {
    await ac(tester);
    await bekle(tester);
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    simdi = DateTime(2027, 7, 20, 15);
    kaynak.git(LatLng(oturulan.latitude + 0.0002, oturulan.longitude));
    await tester.pump();
    await tester.pump();
    expect(bildirimci.havalar, hasLength(1));
    expect(bildirimci.havalar.single, startsWith(havaOnerisiYuku));
  });

  testWidgets('haritada anlık hava şeridi görünür, dokununca not açılır', (
    t,
  ) async {
    await ac(t);
    await bekle(t);
    final serit = find.byKey(const ValueKey('hava-seridi'));
    expect(serit, findsOneWidget);
    expect(
      find.descendant(of: serit, matching: find.textContaining('İyi')),
      findsOneWidget,
    );
    simdi = DateTime(2027, 7, 20, 14);
    await bekle(t);
    // Hava kötüleşince hap uyarı ikonu ve "Kötü" ile kendini belli eder.
    expect(
      find.descendant(of: serit, matching: find.textContaining('Kötü')),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: serit,
        matching: find.byIcon(Icons.warning_amber_rounded),
      ),
      findsOneWidget,
    );
    await t.tap(serit);
    await t.pumpAndSettle();
    expect(find.text('Şu an'), findsOneWidget);
    expect(find.byKey(const ValueKey('hava-yuruyus-kotu')), findsOneWidget);
    expect(find.byKey(const ValueKey('hava-kesif-sinirli')), findsOneWidget);
    expect(find.textContaining('içerideki yerler'), findsOneWidget);
  });

  testWidgets('hava hapı gündüz güneş, gece ay simgesi gösterir', (t) async {
    await ac(t);
    await bekle(t);
    final serit = find.byKey(const ValueKey('hava-seridi'));
    expect(
      find.descendant(
        of: serit,
        matching: find.byIcon(Icons.wb_sunny_outlined),
      ),
      findsOneWidget,
    );
    simdi = DateTime(2027, 7, 20, 22);
    await bekle(t);
    expect(
      find.descendant(
        of: serit,
        matching: find.byIcon(Icons.nights_stay_outlined),
      ),
      findsOneWidget,
    );
  });
}
