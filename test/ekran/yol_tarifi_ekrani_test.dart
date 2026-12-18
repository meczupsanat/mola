import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/mola_kontrol.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/seslendirici.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/servis/yol_tarifi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'varis_test.dart' show yer, universite;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;

class SahteSeslendirici implements Seslendirici {
  final soylenenler = <String>[];
  var sustu = 0;
  @override
  Future<void> soyle(String cumle) async => soylenenler.add(cumle);
  @override
  Future<void> sus() async => sustu++;
}

LatLng arasi(LatLng a, LatLng b, double oran) => LatLng(
  a.latitude + (b.latitude - a.latitude) * oran,
  a.longitude + (b.longitude - a.longitude) * oran,
);

/// Üniversiteden Zincirli Bedesten'in önünde sola dönerek kaleye giden yol.
class DonusluYol implements YolServisi {
  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final kose = yer('zincirli-bedesten').konum;
    return Yol(
      noktalar: [a, kose, b],
      metre: 4200,
      saniye: 3300,
      adimlar: [
        YolAdimi(komut: 'Doğuya doğru ilerleyin', metre: 3800, konum: a),
        YolAdimi(
          komut: 'Sola dönün',
          metre: 400,
          konum: kose,
          tur: 'turn',
          yon: 'left',
        ),
        YolAdimi(komut: 'Varış', metre: 0, konum: b, tur: 'arrive'),
      ],
    );
  }
}

void main() {
  testWidgets('Yola çık dönüşleri söyler, yakındaki MOLA yerini gösterir, '
      'varınca biter', (tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    final ses = SahteSeslendirici();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: DonusluYol(),
          seslendirici: ses,
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('yola-cik')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tarif-karti')), findsOneWidget);
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
    expect(ses.soylenenler, ['Doğuya doğru ilerleyin']);
    expect(find.text('Sola dönün'), findsOneWidget);

    // Bedestene yaklaşınca dönüş söylenir ve bedesten "hemen yanında" olur.
    final kose = yer('zincirli-bedesten').konum;
    kaynak.git(arasi(universite, kose, 0.997));
    await tester.pumpAndSettle();
    expect(ses.soylenenler.last, 'Sola dönün');
    expect(
      find.byKey(const ValueKey('tarif-yakin-zincirli-bedesten')),
      findsOneWidget,
    );

    // Kaleye varınca tarif biter, rota kartı geri gelir.
    kaynak.git(yer('gaziantep-kalesi').konum);
    await tester.pumpAndSettle(const Duration(seconds: 10));
    expect(find.byKey(const ValueKey('tarif-karti')), findsNothing);
    expect(ses.soylenenler.last, contains('Gaziantep Kalesi burada'));
  });

  testWidgets('tarifte harita elle kaydırılınca takip durur, nişangâh '
      'takibi geri açar ve rotayı kapatmaz', (tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: DonusluYol(),
          seslendirici: SahteSeslendirici(),
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('yola-cik')));
    await tester.pumpAndSettle();

    FloatingActionButton nisangah() => tester.widget<FloatingActionButton>(
      find.widgetWithIcon(FloatingActionButton, Icons.gps_fixed),
    );
    expect(nisangah().tooltip, 'Beni izle');
    final izlerkenRenk = nisangah().backgroundColor;

    // Haritayı parmakla kaydır: takip durur, nişangâh dolu renge döner.
    await tester.dragFrom(const Offset(1000, 700), const Offset(-300, 250));
    await tester.pumpAndSettle();
    expect(nisangah().backgroundColor, isNot(izlerkenRenk));

    // Yürümeye devam etse de tarif sürer.
    kaynak.git(arasi(universite, yer('zincirli-bedesten').konum, 0.5));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tarif-karti')), findsOneWidget);

    // Nişangâh takibi geri açar; rota ve tarif kapanmaz.
    await tester.tap(
      find.widgetWithIcon(FloatingActionButton, Icons.gps_fixed),
    );
    await tester.pumpAndSettle();
    expect(nisangah().backgroundColor, izlerkenRenk);
    expect(find.byKey(const ValueKey('tarif-karti')), findsOneWidget);
  });

  testWidgets('Tarifi bitir sesi susturur', (tester) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kaynak = YuruyusKaynagi();
    final ses = SahteSeslendirici();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          mola: MolaKontrol(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: DonusluYol(),
          seslendirici: ses,
        ),
      ),
    );
    await tester.pump();
    kaynak.git(universite);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beni oraya götür'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('yola-cik')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('tarifi-bitir')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('tarif-karti')), findsNothing);
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(ses.sustu, 1);
  });
}
