import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

import '../yardimci/ust_arayuz.dart';

/// Hangi ayarla dinlendiğini ve kaç dinleyici olduğunu kaydeder.
class KayitliKaynak implements KonumKaynagi {
  final istekler = <bool>[];
  late final _akis = StreamController<LatLng>.broadcast();

  bool get dinleniyor => _akis.hasListener;
  void git(LatLng k) => _akis.add(k);

  @override
  Future<LatLng?> ilkKonum() async => null;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) {
    istekler.add(tasarruf);
    return _akis.stream;
  }

  KonumSorunu? sorunu;
  final giderilenler = <KonumSorunu>[];

  @override
  Future<KonumSorunu?> sorun() async => sorunu;

  @override
  Future<void> gider(KonumSorunu s) async => giderilenler.add(s);
}

void main() {
  late KayitliKaynak kaynak;
  late DateTime simdi;

  Future<void> ac(WidgetTester tester, {KonumSorunu? sorunu}) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = KayitliKaynak()..sorunu = sorunu;
    simdi = DateTime(2026, 12, 17, 10);
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: ornekMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          saat: () => simdi,
          karoGoster: false,
          canli: false,
        ),
      ),
    );
    await tester.pump();
  }

  const otur = LatLng(37.0600, 37.3800);
  const uzak = LatLng(37.0700, 37.3800);

  testWidgets('oturunca konum seyrekleşir, kalkınca sıklaşır', (tester) async {
    await ac(tester);
    expect(kaynak.istekler, [false]);
    kaynak.git(otur);
    await tester.pump();
    simdi = simdi.add(tasarrufEsigi + const Duration(minutes: 1));
    kaynak.git(otur);
    await tester.pump();
    expect(kaynak.istekler.last, isTrue);
    kaynak.git(uzak);
    await tester.pump();
    expect(kaynak.istekler.last, isFalse);
    expect(kaynak.dinleniyor, isTrue);
  });

  testWidgets('menüden duraklatılınca konum dinlenmez, haptan sürer', (
    tester,
  ) async {
    await ac(tester);
    expect(kaynak.dinleniyor, isTrue);
    await menudenAc(tester, 'menu-takip');
    expect(kaynak.dinleniyor, isFalse);
    expect(find.byKey(const ValueKey('takip-duraklatildi')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('takip-duraklatildi')));
    await tester.pump();
    expect(kaynak.dinleniyor, isTrue);
    expect(find.byKey(const ValueKey('takip-duraklatildi')), findsNothing);
  });

  testWidgets('konum kapalıysa nedeni yazar, düğme ayarı açar', (tester) async {
    await ac(tester, sorunu: KonumSorunu.kapali);
    await tester.pump();
    expect(find.textContaining('konumu kapalı'), findsOneWidget);
    expect(find.text('Aç'), findsOneWidget);
    kaynak.sorunu = null;
    await tester.tap(find.byKey(const ValueKey('konum-coz')));
    await tester.pump();
    await tester.pump();
    expect(kaynak.giderilenler, [KonumSorunu.kapali]);
    expect(find.textContaining('konumu kapalı'), findsNothing);
    expect(find.text('Tekrar dene'), findsOneWidget);
    // Konum sonradan gelince not kalkar.
    kaynak.git(otur);
    await tester.pump();
    expect(find.byKey(const ValueKey('konum-coz')), findsNothing);
  });

  testWidgets('izin yoksa İzin ver düğmesi çıkar', (tester) async {
    await ac(tester, sorunu: KonumSorunu.izinYok);
    await tester.pump();
    expect(find.textContaining('konum izni yok'), findsOneWidget);
    expect(find.text('İzin ver'), findsOneWidget);
  });

  testWidgets('uygulamaya dönülünce konum yeniden aranır', (tester) async {
    await ac(tester, sorunu: KonumSorunu.kapali);
    await tester.pump();
    final once = kaynak.istekler.length;
    kaynak.sorunu = null;
    final b = tester.binding;
    b.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    b.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    b.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    b.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    b.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    b.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();
    expect(kaynak.istekler.length, greaterThan(once));
    expect(find.textContaining('konumu kapalı'), findsNothing);
  });
}
