import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/ekran/sesli_kapsul.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

/// Yürüyüşü elle sürdüğümüz konum kaynağı.
class YuruyusKaynagi implements KonumKaynagi {
  final _akis = StreamController<LatLng>.broadcast();

  void git(LatLng k) => _akis.add(k);

  @override
  Future<LatLng?> ilkKonum() async => null;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) => _akis.stream;

  @override
  Future<KonumSorunu?> sorun() async => null;

  @override
  Future<void> gider(KonumSorunu s) async {}
}

class SahteBildirimci implements Bildirimci {
  final gosterilenler = <String>[];
  void Function(String)? dokun;

  @override
  Future<void> hazirla({required void Function(String) dokunuldu}) async {
    dokun = dokunuldu;
  }

  @override
  Future<void> goster(Mekan m) async => gosterilenler.add(m.id);

  final varislar = <String>[];

  @override
  Future<void> varisGoster(String hedefAd, int sayi) async =>
      varislar.add('$hedefAd · $sayi');

  final oneriler = <String>[];

  @override
  Future<void> oneriGoster(
    String baslik,
    String govde,
    List<String> satirlar, {
    bool susDugmeleri = false,
    String yuk = oneriYuku,
  }) async {
    oneriler.add([baslik, govde, ...satirlar].join('\n'));
    susDugmeliler.add(susDugmeleri);
    oneriYukleri.add(yuk);
  }

  final oneriYukleri = <String>[];

  final gunSonlari = <String>[];

  @override
  Future<void> gunSonuGoster(String baslik, String govde) async =>
      gunSonlari.add('$baslik · $govde');

  final susDugmeliler = <bool>[];

  final karsilamalar = <String>[];

  @override
  Future<void> karsilamaGoster(String baslik, String govde, String yuk) async =>
      karsilamalar.add('$yuk · $baslik · $govde');

  final havalar = <String>[];

  @override
  Future<void> havaGoster(String baslik, String govde, String yuk) async =>
      havalar.add('$yuk · $baslik · $govde');

  final bakmalar = <String>[];

  @override
  Future<void> bakmaGoster(Mekan m, String cumle) async =>
      bakmalar.add('${m.id} · $cumle');
}

class KayitGozcusu extends NavigatorObserver {
  final itilenler = <Route<dynamic>>[];
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      itilenler.add(route);
}

const uzakta = LatLng(37.0700, 37.3835); // kaleden ~400 m kuzey
const kaleYani = gaziantepMerkez;
const haber = 'Gaziantep Kalesi yanındasın';

void main() {
  late YuruyusKaynagi kaynak;
  late SahteBildirimci bildirimci;
  late KayitGozcusu gozcu;
  late DateTime simdi;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    gozcu = KayitGozcusu();
    simdi = DateTime(2026, 12, 15, 10);
    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [gozcu],
        home: HaritaEkrani(
          mekanlar: ornekMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          saat: () => simdi,
          karoGoster: false,
          canli: false,
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> yuru(WidgetTester tester, LatLng k) async {
    kaynak.git(k);
    await tester.pump();
    await tester.pump();
  }

  Future<void> bilgiyiKapat(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.textContaining(haber), findsNothing);
  }

  testWidgets('aynı yere aynı gün ikinci kez gelince haber tekrarlanmaz', (
    tester,
  ) async {
    await ac(tester);
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(find.textContaining(haber), findsOneWidget);
    await bilgiyiKapat(tester);

    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(find.textContaining(haber), findsNothing);

    // Ertesi gün yine haber verilir.
    simdi = DateTime(2026, 12, 16, 9);
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(find.textContaining(haber), findsOneWidget);
    await bilgiyiKapat(tester);
  });

  testWidgets('gece yaklaşma haberi verilmez', (tester) async {
    await ac(tester);
    simdi = DateTime(2026, 12, 15, 23, 30);
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(bildirimci.gosterilenler, isEmpty);
    for (final d in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await tester.pump();
  });

  testWidgets('uygulama arka plandayken haber telefon bildirimiyle gelir', (
    tester,
  ) async {
    await ac(tester);
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(bildirimci.gosterilenler, ['gaziantep-kalesi']);
    expect(find.textContaining(haber), findsNothing);
    for (final d in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await tester.pump();
  });

  testWidgets('yerde iki dakika kalınca bakma haberi gelir, dinleme başlamaz', (
    tester,
  ) async {
    await ac(tester);
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    expect(bildirimci.bakmalar, isEmpty);
    simdi = simdi.add(const Duration(minutes: 3));
    await yuru(tester, const LatLng(37.06601, 37.38351));
    expect(bildirimci.bakmalar, hasLength(1));
    expect(bildirimci.bakmalar.single, startsWith('gaziantep-kalesi · '));
    // Aynı gün yeniden gelince tekrar haber verilmez.
    await yuru(tester, uzakta);
    await yuru(tester, kaleYani);
    simdi = simdi.add(const Duration(minutes: 3));
    await yuru(tester, const LatLng(37.06601, 37.38351));
    expect(bildirimci.bakmalar, hasLength(1));
    for (final d in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    await tester.pump();
    final once = gozcu.itilenler.length;
    bildirimci.dokun!('bak:gaziantep-kalesi');
    await tester.pumpAndSettle();
    expect(find.byType(SesliKapsulEkrani), findsNothing);
    expect(gozcu.itilenler.length, greaterThan(once));
  });

  testWidgets('bildirime dokununca o yerin sesli kapsülü açılır', (
    tester,
  ) async {
    await ac(tester);
    final once = gozcu.itilenler.length;
    bildirimci.dokun!('gaziantep-kalesi');
    await tester.pump();
    expect(gozcu.itilenler.length, once + 1);
    final yol = gozcu.itilenler.last as MaterialPageRoute<void>;
    final ekran = yol.builder(
      tester.element(find.byType(HaritaEkrani)),
    ) as SesliKapsulEkrani;
    expect(ekran.mekan.id, 'gaziantep-kalesi');
    expect(ekran.kendiliginBasla, isTrue);
  });
}
