import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/harita_devri.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

bool haritada(String id) =>
    find.byKey(ValueKey('pin-$id')).evaluate().isNotEmpty ||
    find.byKey(ValueKey('uye-$id')).evaluate().isNotEmpty;

/// Kaleye yaklaşık 110 m kala.
LatLng get kaleyeYakin => LatLng(
  yer('gaziantep-kalesi').konum.latitude - 0.001,
  yer('gaziantep-kalesi').konum.longitude,
);

Mekan yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

/// Üniversite tarafı: kaleden birkaç km batı, çevrede MOLA yeri yok.
const universite = LatLng(37.0390, 37.3170);

class SahteHaritaDevri implements HaritaDevri {
  final acilanlar = <String>[];
  final adlar = <String?>[];
  @override
  Future<bool> ac(LatLng hedef, DisUlasim tur, {String? ad}) async {
    acilanlar.add(tur.name);
    adlar.add(ad);
    return true;
  }
}

/// Yolu üniversiteden Zincirli Bedesten'in önünden geçirerek kaleye çizer.
class BedestendenGecenYol implements YolServisi {
  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async => Yol(
    noktalar: [a, yer('zincirli-bedesten').konum, b],
    metre: 4200,
    saniye: 3300,
  );
}

void main() {
  late YuruyusKaynagi kaynak;
  late SahteBildirimci bildirimci;
  late SahteHaritaDevri devir;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    devir = SahteHaritaDevri();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          bildirimci: bildirimci,
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: BedestendenGecenYol(),
          haritaDevri: devir,
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
  }

  Future<void> kaleyeRota(WidgetTester tester) async {
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();
    expect(find.text('Rota: Gaziantep Kalesi'), findsOneWidget);
  }

  testWidgets('rota yol üstündeki MOLA yerlerini gösterir', (tester) async {
    await ac(tester);
    await kaleyeRota(tester);
    expect(find.byKey(const ValueKey('yol-ustu')), findsOneWidget);
    // Çitin dışında kalsa da yol üstündeki yer haritada görünür.
    expect(haritada('zincirli-bedesten'), isTrue);
    // Hedefin kendisi yol üstü listesinde yer almaz.
    expect(
      find.byKey(const ValueKey('yol-ustu-gaziantep-kalesi')),
      findsNothing,
    );
  });

  testWidgets('toplu taşıma haritalara devredilir; varınca tek bildirim '
      'gelir, dokununca çit 1 km açılır', (tester) async {
    await ac(tester);
    await kaleyeRota(tester);
    await tester.tap(find.byKey(const ValueKey('dis-toplu')));
    await tester.pumpAndSettle();
    expect(devir.acilanlar, ['toplu']);
    expect(devir.adlar.single, isNotEmpty);
    expect(find.byKey(const ValueKey('varis-bekleniyor')), findsOneWidget);

    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    kaynak.git(kaleyeYakin);
    await tester.pump();
    await tester.pump();
    expect(bildirimci.varislar, hasLength(1));
    expect(bildirimci.varislar.single, startsWith('Gaziantep Kalesi · '));

    // Biraz daha yürüyünce ikinci bildirim gelmez.
    kaynak.git(yer('gaziantep-kalesi').konum);
    await tester.pump();
    expect(bildirimci.varislar, hasLength(1));

    for (final d in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    bildirimci.dokun!(varisYuku);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
    expect(find.textContaining('Çevrem · 1,0 km'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 8));
  });

  testWidgets('rota kapatılırsa varış beklenmez', (tester) async {
    await ac(tester);
    await kaleyeRota(tester);
    await tester.tap(find.byKey(const ValueKey('dis-araba')));
    await tester.pumpAndSettle();
    expect(devir.acilanlar, ['araba']);
    await tester.tap(find.byTooltip('Rotayı kapat'));
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    kaynak.git(kaleyeYakin);
    await tester.pump();
    expect(bildirimci.varislar, isEmpty);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });
}
