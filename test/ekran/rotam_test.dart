import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'varis_test.dart'
    show BedestendenGecenYol, SahteHaritaDevri, universite, yer;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

const msm = 'mutfak-sanatlari-merkezi';
const kale = 'gaziantep-kalesi';
const bayazhan = 'bayazhan-kent-muzesi';

void main() {
  late YuruyusKaynagi kaynak;
  late SahteBildirimci bildirimci;
  late Listelerim listelerim;

  Future<void> ac(WidgetTester tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    bildirimci = SahteBildirimci();
    listelerim = Listelerim();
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
          yolServisi: BedestendenGecenYol(),
          haritaDevri: SahteHaritaDevri(),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
  }

  Future<void> git(WidgetTester tester, LatLng k) async {
    kaynak.git(k);
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();
  }

  Future<void> rotayaEkle(WidgetTester tester, String id, String sorgu) async {
    await tester.enterText(find.byKey(const ValueKey('arama')), sorgu);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('mola-sonuc-$id')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('panel-rota')));
    await tester.pumpAndSettle();
    expect(find.text('Rotamda'), findsOneWidget);
    await tester.tapAt(const Offset(1000, 200));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('arama')), '');
    await tester.pumpAndSettle();
  }

  testWidgets('kartlardan Rotam kurulur, en kısa sıraya dizilir', (
    tester,
  ) async {
    await ac(tester);
    expect(find.byKey(const ValueKey('rotam')), findsNothing);
    await rotayaEkle(tester, kale, 'Gaziantep K');
    await rotayaEkle(tester, bayazhan, 'Bayazhan');
    await rotayaEkle(tester, msm, 'Mutfak Sanat');
    expect(listelerim.rotam, [kale, bayazhan, msm]);
    expect(find.bySemanticsLabel('Rotam · 3'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('rotam')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rota-sirala')));
    await tester.pumpAndSettle();
    // Üniversiteden en yakın durak MSM; rota oradan başlar.
    expect(listelerim.rotam.first, msm);

    await tester.tap(find.byKey(ValueKey('rotadan-cikar-$bayazhan')));
    await tester.pumpAndSettle();
    expect(listelerim.rotam, [msm, kale]);
  });

  testWidgets('otogardan ilk durağa toplu taşımayla, varınca yürüyerek '
      'durak durak', (tester) async {
    await ac(tester);
    listelerim.rotaSirasi([msm, bayazhan, kale]);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rotam')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('rotama-basla')));
    await tester.pumpAndSettle();
    expect(find.text('Rotam · durak 1/3'), findsOneWidget);
    expect(find.textContaining('Mutfak Sanatları'), findsOneWidget);

    // Uzun yol: toplu taşıma; ilk durağa yaklaşınca tek bildirim.
    await tester.tap(find.byKey(const ValueKey('dis-toplu')));
    await tester.pumpAndSettle();
    for (final d in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(d);
    }
    final m = yer(msm).konum;
    kaynak.git(LatLng(m.latitude - 0.0012, m.longitude));
    await tester.pump();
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
    // Rota kapanmaz; aynı durağa yürüyüş tarifi açılır.
    expect(find.text('Rotam · durak 1/3'), findsOneWidget);

    await git(tester, m);
    expect(find.text('Rotam · durak 2/3'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('rota-hedefi'))).data,
      contains('Bayazhan'),
    );

    await tester.tap(find.byKey(const ValueKey('sonraki-durak')));
    await tester.pumpAndSettle();
    expect(find.text('Rotam · durak 3/3'), findsOneWidget);
    expect(find.byKey(const ValueKey('sonraki-durak')), findsNothing);

    await git(tester, yer(kale).konum);
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
    // Durağın hikâye haberi de sırada olabilir; bitiş haberi ardından gelir.
    var goruldu = false;
    for (var i = 0; i < 12 && !goruldu; i++) {
      goruldu = find.textContaining('rotanı tamamladın').evaluate().isNotEmpty;
      await tester.pump(const Duration(seconds: 3));
    }
    expect(goruldu, isTrue);
    await tester.pumpAndSettle(const Duration(seconds: 8));
  });
}
