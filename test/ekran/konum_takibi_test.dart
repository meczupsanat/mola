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
}

void main() {
  late KayitliKaynak kaynak;
  late DateTime simdi;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = KayitliKaynak();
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
}
