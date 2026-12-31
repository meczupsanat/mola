import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/model/hizmet.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'varis_test.dart' show SahteHaritaDevri, BedestendenGecenYol, yer;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;
import '../yardimci/ust_arayuz.dart';

/// Kaleden yaklaşık 30 km uzak bir köy.
const uzakKoy = LatLng(37.30, 37.38);

class SayanYolServisi extends BedestendenGecenYol {
  final istenenler = <UlasimTuru>[];

  /// Doğrudan, birkaç metrelik yol verir.
  bool kisa = false;
  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    istenenler.add(tur);
    if (kisa) return Yol(noktalar: [a, b], metre: 20, saniye: 15);
    return super.yolBul(a, b, tur);
  }
}

void main() {
  late YuruyusKaynagi kaynak;
  late SayanYolServisi yollar;

  Future<void> ac(
    WidgetTester tester,
    LatLng? nerede, {
    bool telefon = false,
  }) async {
    tester.view.physicalSize = telefon
        ? const Size(1080, 2340)
        : const Size(2000, 2000);
    tester.view.devicePixelRatio = telefon ? 2.6 : 1;
    tester.view.padding = const FakeViewPadding(top: 80, bottom: 130);
    tester.view.viewPadding = const FakeViewPadding(top: 80, bottom: 130);
    addTearDown(tester.view.reset);
    kaynak = YuruyusKaynagi();
    yollar = SayanYolServisi();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          konumKaynagi: kaynak,
          listelerim: Listelerim(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
          yolServisi: yollar,
          haritaDevri: SahteHaritaDevri(),
        ),
      ),
    );
    await tester.pump();
    if (nerede != null) kaynak.git(nerede);
    await tester.pumpAndSettle();
  }

  Future<void> kaleyeRota(WidgetTester tester) async {
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('panel-gotur')));
    await tester.pumpAndSettle();
  }

  testWidgets('konum yokken rota başka şehirden çizilmez', (tester) async {
    await ac(tester, null);
    await kaleyeRota(tester);
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(
      find.text('Konumun bilinmiyor; yol, konumun gelince çizilir.'),
      findsOneWidget,
    );
    expect(find.textContaining('Kuş uçuşu'), findsNothing);
  });

  testWidgets('hedefin dibindeyken "uzun yol için" çıkmaz', (tester) async {
    await ac(tester, yer('gaziantep-kalesi').konum);
    yollar.kisa = true;
    await kaleyeRota(tester);
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(find.byKey(const ValueKey('uzun-yol')), findsNothing);
  });

  testWidgets('konum düğmesi telefonun alt tuşlarının üstünde kalır', (
    tester,
  ) async {
    await ac(tester, yer('gaziantep-kalesi').konum, telefon: true);
    final ekran = tester.getSize(find.byType(HaritaEkrani));
    final altTuslar = 130 / 2.6;
    final dugme = tester.getRect(find.byTooltip('Konumuma dön'));
    expect(dugme.bottom, lessThanOrEqualTo(ekran.height - altTuslar));
  });

  testWidgets('arama kutusu dokununca bütün satırı kaplar, geri oku kapatır', (
    tester,
  ) async {
    await ac(tester, yer('gaziantep-kalesi').konum, telefon: true);
    final dar = tester.getSize(find.byKey(const ValueKey('arama'))).width;
    expect(find.byKey(const ValueKey('menu')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('arama')));
    await tester.pumpAndSettle();
    final genis = tester.getSize(find.byKey(const ValueKey('arama'))).width;
    expect(genis, greaterThan(dar + 60));
    expect(find.byKey(const ValueKey('menu')), findsNothing);
    // Genişlerken odak kaybolmaz, yazılan kutuda kalır.
    final alan = tester.widget<TextField>(find.byKey(const ValueKey('arama')));
    expect(alan.focusNode!.hasFocus, isTrue);
    await tester.enterText(find.byKey(const ValueKey('arama')), 'Kale');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('Kale'), findsOneWidget);
    expect(alan.focusNode!.hasFocus, isTrue);
    await tester.tap(find.byKey(const ValueKey('arama-kapat')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('menu')), findsOneWidget);
  });

  testWidgets('menüden açılan panelde geri oku menüye döndürür', (
    tester,
  ) async {
    await ac(tester, yer('gaziantep-kalesi').konum);
    await menuyuAc(tester);
    await tester.tap(find.byKey(const ValueKey('menu-hassasiyet')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hassasiyet-sayfasi')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('panel-geri')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hassasiyet-sayfasi')), findsNothing);
    expect(find.byKey(const ValueKey('menu-hassasiyet')), findsOneWidget);

    // Telefonun geri tuşu da menüye döndürür.
    await tester.tap(find.byKey(const ValueKey('menu-hassasiyet')));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('menu-hassasiyet')), findsOneWidget);
  });

  testWidgets('menüden açılan panelin dışına dokunmak haritaya döner', (
    tester,
  ) async {
    await ac(tester, yer('gaziantep-kalesi').konum);
    await menuyuAc(tester);
    await tester.tap(find.byKey(const ValueKey('menu-hassasiyet')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hassasiyet-sayfasi')), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hassasiyet-sayfasi')), findsNothing);
    expect(find.byKey(const ValueKey('menu-hassasiyet')), findsNothing);
  });

  testWidgets('haritadan açılan panelde geri oku yoktur', (tester) async {
    await ac(tester, yer('gaziantep-kalesi').konum);
    await kaleyeRota(tester);
    expect(find.byKey(const ValueKey('panel-geri')), findsNothing);
  });

  testWidgets('yürüyüş rotasında konum yürüyen simgesine döner', (
    tester,
  ) async {
    await ac(tester, LatLng(37.0560, 37.3700));
    expect(find.byKey(const ValueKey('konum-simgesi')), findsNothing);
    await kaleyeRota(tester);
    final simge = tester.widget<Icon>(
      find.byKey(const ValueKey('konum-simgesi')),
    );
    expect(simge.icon, Icons.directions_walk);
    await tester.tap(find.byKey(const ValueKey('ulasim-bisiklet')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<Icon>(find.byKey(const ValueKey('konum-simgesi'))).icon,
      Icons.directions_bike,
    );
  });

  testWidgets('8 kilometreden uzak hedefte süreler seçim yapmadan gelir', (
    tester,
  ) async {
    await ac(tester, uzakKoy);
    await kaleyeRota(tester);
    expect(yollar.istenenler.first, UlasimTuru.yuruyus);
    // Yürüyüş ve bisikletin yolu bir kez sorulur; scooter bisikletinkini
    // kullanır.
    expect(yollar.istenenler, hasLength(2));
    expect(find.byKey(const ValueKey('uzun-toplu')), findsNothing);
    expect(find.byKey(const ValueKey('yola-cik')), findsOneWidget);
    expect(find.text('–'), findsNothing);
  });

  testWidgets('40 kilometreden uzak hedefte önce toplu taşıma önerilir, '
      'yürüyüş aranmaz; iki uç da ekrandadır', (tester) async {
    const cokUzak = LatLng(37.50, 37.38);
    await ac(tester, cokUzak);
    await kaleyeRota(tester);
    final kamera = MapCamera.of(tester.element(find.byType(MarkerLayer).first));
    for (final k in [cokUzak, yer('gaziantep-kalesi').konum]) {
      final o = kamera.latLngToScreenOffset(k);
      expect(o.dx, inInclusiveRange(0, 2000));
      expect(
        o.dy,
        inInclusiveRange(
          0,
          tester.getRect(find.byKey(const ValueKey('rota-karti'))).top,
        ),
      );
    }
    expect(find.byKey(const ValueKey('uzun-toplu')), findsOneWidget);
    expect(yollar.istenenler, isEmpty);
    expect(find.textContaining('yürümek için uzun'), findsOneWidget);
    // Yine de yürümek isteyen seçer.
    await tester.tap(find.byKey(const ValueKey('ulasim-yuruyus')));
    await tester.pumpAndSettle();
    // Yürüyüş önce; öbür türün süresi arkadan sorulur.
    expect(yollar.istenenler.first, UlasimTuru.yuruyus);
    expect(find.byKey(const ValueKey('uzun-toplu')), findsNothing);
  });

  test('pinde yerin kendi simgesi', () {
    Mekan m(String id) => yer(id);
    expect(mekanSimgesi(m('gaziantep-kalesi')), Icons.castle);
    expect(mekanSimgesi(m('kurtulus-camii')), Icons.mosque);
    expect(mekanSimgesi(m('tahmis-kahvesi')), Icons.coffee);
  });

  testWidgets('kültür kategorisi seçiliyken şarj pinleri gizlenir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final k = YuruyusKaynagi();
    const sarj = HizmetNoktasi(
      id: 'sarj-test',
      tur: HizmetTuru.sarj,
      alt: 'akulu',
      ad: 'Deneme Şarj',
      konum: LatLng(37.0665, 37.3836),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          hizmetler: const [sarj],
          konumKaynagi: k,
          listelerim: Listelerim(),
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
        ),
      ),
    );
    await tester.pump();
    k.git(yer('gaziantep-kalesi').konum);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hizmet-sarj-test')), findsOneWidget);

    await tester.tap(find.text('Kategori'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('kategori-muze')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('filtre-tamam')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hizmet-sarj-test')), findsNothing);
  });

  testWidgets('Kaç dakikam var hapı harita şeridinde görünür ve paneli açar', (
    tester,
  ) async {
    await ac(tester, yer('gaziantep-kalesi').konum, telefon: true);
    final hap = find.byKey(const ValueKey('kac-dakikam-hapi'));
    await tester.ensureVisible(hap);
    await tester.tap(hap);
    await tester.pumpAndSettle();
    expect(find.text('Kaç dakikam var?'), findsWidgets);
  });

  testWidgets('şehir ölçeğinde şarj pinleri basamaksız kapalıyken gizlenir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(2000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const sarj = HizmetNoktasi(
      id: 'sarj-uzak',
      tur: HizmetTuru.sarj,
      alt: 'akulu',
      ad: 'Deneme Şarj',
      konum: LatLng(41.0082, 28.9784),
    );
    final l = Listelerim();
    await tester.pumpWidget(
      MaterialApp(
        home: HaritaEkrani(
          mekanlar: pilotMekanlar,
          hizmetler: const [sarj],
          konumKaynagi: YuruyusKaynagi(),
          listelerim: l,
          bildirimci: SahteBildirimci(),
          haberGunlugu: BellekHaberGunlugu(),
          karoGoster: false,
          canli: false,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hizmet-sarj-uzak')), findsNothing);

    l.basamaksizDegistir(true);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('hizmet-sarj-uzak')), findsOneWidget);
  });
}
