import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/hareket_algilayici.dart';
import 'package:mola/servis/kesif_izi.dart';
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

/// Hareket sensörü yerine: izni ve gönderilen durumları testte yönetilir.
class SahteAlgilayici implements HareketAlgilayici {
  SahteAlgilayici({this.izin = true, this.izinOncedenVar = false});

  final bool izin;
  final bool izinOncedenVar;
  int izinSorulan = 0;
  final _akis = StreamController<HareketDurumu>.broadcast();

  bool get dinleniyor => _akis.hasListener;
  void gonder(HareketDurumu d) => _akis.add(d);

  @override
  Future<bool> izinVarMi() async => izinOncedenVar;

  @override
  Future<bool> izinAl() async {
    izinSorulan++;
    return izin;
  }

  @override
  Stream<HareketDurumu> akis() => _akis.stream;
}

void main() {
  late KayitliKaynak kaynak;
  late DateTime simdi;

  Future<void> ac(
    WidgetTester tester, {
    KonumSorunu? sorunu,
    HareketAlgilayici? algilayici,
    KesifIzi? kesifIzi,
  }) async {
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
          saat: () => simdi,
          karoGoster: false,
          canli: false,
          hareketAlgilayici: algilayici,
          kesifIzi: kesifIzi,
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
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsOneWidget);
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
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsNothing);
    expect(find.byKey(const ValueKey('konum-coz')), findsNothing);
  });

  testWidgets('izin yoksa İzin ver düğmesi çıkar', (tester) async {
    await ac(tester, sorunu: KonumSorunu.izinYok);
    await tester.pump();
    expect(find.byKey(const ValueKey('bolge-disi-bilgi')), findsOneWidget);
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

  /// [dakika] boyunca dakikada bir saat ilerler; konum gelmez (GPS kapalı
  /// olabilir), ekranın dakika sayacı çalışır.
  Future<void> bekle(WidgetTester tester, int dakika) async {
    for (var i = 0; i < dakika; i++) {
      simdi = simdi.add(const Duration(minutes: 1));
      await tester.pump(const Duration(minutes: 1));
    }
  }

  testWidgets('10 dakika kıpırdamayınca GPS kapanır, yürüyünce açılır', (
    tester,
  ) async {
    final sensor = SahteAlgilayici();
    await ac(tester, algilayici: sensor);
    kaynak.git(otur);
    await tester.pump();
    await bekle(tester, 9);
    expect(kaynak.dinleniyor, isTrue);
    expect(sensor.izinSorulan, 0);
    await bekle(tester, 2);
    expect(sensor.izinSorulan, 1);
    expect(kaynak.dinleniyor, isFalse, reason: 'GPS bekleme modunda kapalı');
    expect(sensor.dinleniyor, isTrue);
    // Durmaya devam etmek uyandırmaz.
    sensor.gonder(HareketDurumu.duruyor);
    await tester.pump();
    expect(kaynak.dinleniyor, isFalse);
    sensor.gonder(HareketDurumu.yuruyor);
    await tester.pump();
    expect(kaynak.dinleniyor, isTrue);
    expect(kaynak.istekler.last, isFalse, reason: 'Uyanınca sık okunur');
    expect(sensor.dinleniyor, isTrue, reason: 'araç için açık kalır');
    // Hemen yeniden uyumaz; yine 10 dakika gerekir.
    await bekle(tester, 5);
    expect(kaynak.dinleniyor, isTrue);
    await bekle(tester, 6);
    expect(kaynak.dinleniyor, isFalse);
    expect(sensor.izinSorulan, 1, reason: 'İzin bir kez sorulur');
  });

  testWidgets('sensör izni verilmezse GPS seyrek okunmaya devam eder', (
    tester,
  ) async {
    final sensor = SahteAlgilayici(izin: false);
    await ac(tester, algilayici: sensor);
    kaynak.git(otur);
    await tester.pump();
    await bekle(tester, 15);
    expect(sensor.izinSorulan, 1);
    expect(kaynak.dinleniyor, isTrue);
    expect(kaynak.istekler.last, isTrue);
  });

  testWidgets('bekleme modunda bir saat dolunca yürüyüş önerisi yine gelir', (
    tester,
  ) async {
    final sensor = SahteAlgilayici();
    await ac(tester, algilayici: sensor);
    kaynak.git(otur);
    await tester.pump();
    await bekle(tester, 61);
    expect(kaynak.dinleniyor, isFalse);
    expect(find.byKey(const ValueKey('oneri-haberi')), findsOneWidget);
  });

  testWidgets('araçla geçilen yerde keşif sisi açılmaz', (tester) async {
    final sensor = SahteAlgilayici();
    final iz = KesifIzi();
    await ac(tester, algilayici: sensor, kesifIzi: iz);
    kaynak.git(otur);
    await tester.pump();
    // On dakika oturunca sensör açılır ve kalır.
    await bekle(tester, 11);
    expect(sensor.dinleniyor, isTrue);
    sensor.gonder(HareketDurumu.aracta);
    await tester.pump();
    kaynak.git(uzak);
    await tester.pump();
    expect(iz.kesfedildiMi(uzak), isFalse);
    sensor.gonder(HareketDurumu.yuruyor);
    await tester.pump();
    kaynak.git(uzak);
    await tester.pump();
    expect(iz.kesfedildiMi(uzak), isTrue);
  });

  testWidgets('izin önceden varsa 10 dakika beklemeden araç algılanır', (
    tester,
  ) async {
    final sensor = SahteAlgilayici(izinOncedenVar: true);
    final iz = KesifIzi();
    await ac(tester, algilayici: sensor, kesifIzi: iz);
    await tester.pump();
    expect(sensor.dinleniyor, isTrue);
    expect(sensor.izinSorulan, 0);
    kaynak.git(otur);
    await tester.pump();
    sensor.gonder(HareketDurumu.aracta);
    await tester.pump();
    kaynak.git(uzak);
    await tester.pump();
    expect(iz.kesfedildiMi(uzak), isFalse);
  });
}
