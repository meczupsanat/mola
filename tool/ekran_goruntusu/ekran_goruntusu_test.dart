// Arayüzün ekran görüntülerini üretir (CI'da çalışmaz):
//   flutter test tool/ekran_goruntusu --update-goldens
// Harita karoları bu ortamda indirilemediği için zemin düz koyu görünür.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/tanitim.dart';
import 'package:mola/ekran/sesli_kapsul.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/servis/harita_devri.dart';
import 'package:mola/servis/hava.dart';
import 'package:mola/servis/liste_deposu.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/durum/listelerim.dart';

import '../../test/yardimci/ust_arayuz.dart';

Future<void> yaziYukle(String aile, List<String> yollar) async {
  final y = FontLoader(aile);
  for (final p in yollar) {
    y.addFont(
      Future.value(
        ByteData.view(Uint8List.fromList(File(p).readAsBytesSync()).buffer),
      ),
    );
  }
  await y.load();
}

class CalanSes extends SesKontrol {
  CalanSes(super.metin) {
    guncelle(durum: SesDurumu.caliyor, okunanParca: 1);
  }
  @override
  bool get ileriGeriVar => false;
  @override
  String get kaynakYazisi => 'Cihazın sesiyle okunuyor; ses kaydı yakında';
  @override
  Future<void> oynat() async {}
  @override
  Future<void> duraklat() async {}
}

const _kale = LatLng(37.0662, 37.3832);

/// Ekran görüntüsü için elle çizilmiş örnek yol; gerçek yol cihazda
/// Mapbox'tan gelir.
class _OrnekYolServisi implements YolServisi {
  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => const [
    Adres(
      ad: 'Mutfak Sanatları Merkezi',
      ayrinti: 'Zübeyde Hanım Blv., Şehitkamil, Gaziantep',
      konum: LatLng(37.064121, 37.35125),
    ),
  ];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async => Yol(
    noktalar: [
      a,
      const LatLng(37.0655, 37.3790),
      const LatLng(37.0638, 37.3700),
      const LatLng(37.0645, 37.3600),
      const LatLng(37.0640, 37.3540),
      b,
    ],
    metre: 3300,
    saniye: 2580,
  );
}

class _BosDevir implements HaritaDevri {
  @override
  Future<bool> ac(LatLng hedef, DisUlasim tur, {String? ad}) async => true;
}

void main() {
  setUpAll(() async {
    const k = '/opt/flutter/bin/cache/artifacts/material_fonts';
    await yaziYukle('Roboto', [
      '$k/Roboto-Regular.ttf',
      '$k/Roboto-Medium.ttf',
      '$k/Roboto-Bold.ttf',
    ]);
    await yaziYukle('MaterialIcons', ['$k/MaterialIcons-Regular.otf']);
    await yaziYukle('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
    await yaziYukle('IBMPlexSans', [
      for (final w in ['Regular', 'Italic', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSans-$w.ttf',
    ]);
    await yaziYukle('IBMPlexSansArabic', [
      for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSansArabic-$w.ttf',
    ]);
  });

  void telefon(WidgetTester t) {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 2.625;
    // Üstte durum çubuğu, altta telefonun geri/ana ekran tuşları.
    t.view.padding = const FakeViewPadding(top: 63, bottom: 126);
    t.view.viewPadding = const FakeViewPadding(top: 63, bottom: 126);
    addTearDown(t.view.reset);
  }

  // Testlerde gölgeler siyah çerçeve olarak çizilir; çekerken gerçek gölge
  // çizilsin, sonra test kuralı gereği eski hâline dönsün.
  Future<void> yenidenBoya(WidgetTester t) async {
    void isaretle(Element e) {
      e.renderObject?.markNeedsPaint();
      e.visitChildren(isaretle);
    }

    t.binding.rootElement?.visitChildren(isaretle);
    await t.pump();
  }

  Future<void> cek(WidgetTester t, String ad) async {
    debugDisableShadows = false;
    await yenidenBoya(t);
    try {
      await expectLater(
        find.byType(MaterialApp).first,
        matchesGoldenFile('cikti/$ad.png'),
      );
    } finally {
      debugDisableShadows = true;
      await yenidenBoya(t);
    }
  }

  Future<void> uygulama(
    WidgetTester t, {
    LatLng konum = _kale,
    YolServisi? yolServisi,
    ListeDeposu? listeDeposu,
    KonumKaynagi? konumKaynagi,
    DateTime Function()? saat,
    PuanDeposu? puanDeposu,
    TestNotlariDeposu? testDeposu,
    TanitimDeposu? tanitimDeposu,
    HavaServisi? havaServisi,
  }) async {
    telefon(t);
    await t.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: konumKaynagi ?? SabitKonumKaynagi(konum),
        karoGoster: false,
        puanDeposu: puanDeposu,
        saat: saat ?? () => DateTime(2026, 12, 15, 21),
        yolServisi: yolServisi,
        haritaDevri: _BosDevir(),
        listeDeposu: listeDeposu,
        testDeposu: testDeposu,
        tanitimDeposu: tanitimDeposu,
        havaServisi: havaServisi ?? _HavaYok(),
      ),
    );
    await t.pump();
    await t.pump();
    await t.pump(const Duration(seconds: 1));
  }

  // Kale ile içindeki müze yakından bakınca da tek pinde durur; seçim
  // listesi açılırsa kaleyi seçer.
  Future<void> yereDokun(WidgetTester t, String id) async {
    for (var i = 0; i < 4; i++) {
      final dogrudan = find.byKey(ValueKey('pin-$id'));
      await t.tap(
        dogrudan.evaluate().isNotEmpty
            ? dogrudan
            : find.byKey(ValueKey('uye-$id')),
        warnIfMissed: false,
      );
      await t.pumpAndSettle();
      final secim = find.byKey(ValueKey('secim-$id'));
      if (secim.evaluate().isNotEmpty) {
        await t.tap(secim);
        await t.pumpAndSettle();
      }
      if (find.text('Detayları gör').evaluate().isNotEmpty) return;
    }
  }

  testWidgets('1 harita', (t) async {
    await uygulama(t);
    await mesafeSec(t, 500);
    await t.pump(const Duration(milliseconds: 400));
    await cek(t, '1_harita');
  });

  testWidgets('2 panel', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 500);
    await yereDokun(t, 'gaziantep-kalesi');
    await cek(t, '2_onizleme_karti');
  });

  testWidgets('23 İngilizce kart', (t) async {
    dilAyari.value = Dil.en;
    addTearDown(() => dilAyari.value = Dil.tr);
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 500);
    await yereDokun(t, 'gaziantep-kalesi');
    await cek(t, '23_ingilizce_kart');
  });

  testWidgets('25 yemek ve alerjen', (t) async {
    final depo = BellekListeDeposu()..veri['hassasiyet'] = ['kuruyemis'];
    await uygulama(t, listeDeposu: depo);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 1000);
    await yereDokun(t, 'imam-cagdas');
    await t.tap(find.text('Detayları gör'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.byKey(const ValueKey('yemek-baklava')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.pumpAndSettle();
    await cek(t, '25_yemek_alerjen');
  });

  testWidgets('3 rota', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 500);
    await yereDokun(t, 'emine-gogus-mutfak-muzesi');
    await t.tap(find.text('Beni oraya götür'));
    await t.pumpAndSettle();
    await cek(t, '3_rota');
  });

  testWidgets('28 açılış saati', (t) async {
    await uygulama(t, saat: () => DateTime(2026, 12, 17, 11));
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 5000);
    await yereDokun(t, 'zeugma-mozaik-muzesi');
    await t.tap(find.text('Detayları gör'));
    await t.pumpAndSettle();
    await cek(t, '28_acilis_saati');
  });

  testWidgets('4 detay', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await yereDokun(t, 'gaziantep-kalesi');
    await t.tap(find.text('Detayları gör'));
    await t.pumpAndSettle();
    await cek(t, '4_detay');
  });

  testWidgets('5 sesli kapsül', (t) async {
    telefon(t);
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: molaTemasi(),
        home: SesliKapsulEkrani(
          mekan: ornekMekanlar.first,
          kurucu: (m) => CalanSes(m.hikaye),
        ),
      ),
    );
    await t.pump(const Duration(seconds: 1));
    await cek(t, '5_sesli_kapsul');
  });

  testWidgets('35 o zaman ve şimdi', (t) async {
    telefon(t);
    final yer = pilotMekanlar.firstWhere((m) => m.id == 'yeni-cami');
    await t.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: molaTemasi(),
        home: MekanDetayEkrani(mekan: yer, listelerim: Listelerim()),
      ),
    );
    await t.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        final img = e.widget as Image;
        await precacheImage(img.image, e);
      }
    });
    await t.pump(const Duration(seconds: 1));
    await t.drag(find.byType(Scrollable).first, const Offset(0, -420));
    await t.pumpAndSettle();
    await cek(t, '35_o_zaman_ve_simdi');
  });

  testWidgets('7 kapalı yer', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 500);
    await yereDokun(t, 'medusa-cam-eserler-muzesi');
    await cek(t, '7_kapali_yer');
  });

  testWidgets('8 çevre 5 km', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await mesafeSec(t, 5000);
    await cek(t, '8_cevre_5km');
  });

  // Büyükçekmece: çevrede MOLA yeri yok; harita boş kalır.
  testWidgets('9 çevrede yer yok', (t) async {
    await uygulama(t, konum: const LatLng(41.0201, 28.5853));
    await t.pumpAndSettle();
    await cek(t, '9_cevrede_yer_yok');
  });

  testWidgets('10 elle nokta seçimi', (t) async {
    await uygulama(t, konum: const LatLng(41.0201, 28.5853));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('bolge-sec')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('bolge-gaziantep')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('bolge-sec')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('elle-konum')));
    await t.pumpAndSettle();
    await cek(t, '10_elle_nokta');
  });

  testWidgets('11 adres ve yol tarifi', (t) async {
    await uygulama(t, yolServisi: _OrnekYolServisi());
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.enterText(find.byKey(const ValueKey('arama')), 'Mutfak');
    await t.pump(const Duration(milliseconds: 500));
    await t.pumpAndSettle();
    await cek(t, '11_adres_arama');
    await t.tap(find.byKey(const ValueKey('adres-0')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('yol-tarifi')));
    await t.pumpAndSettle();
    await cek(t, '12_yol_tarifi');
    await t.tap(find.byKey(const ValueKey('ulasim-bisiklet')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('dis-toplu')));
    await t.pumpAndSettle();
    await cek(t, '13_varis_bekleniyor');
  });

  testWidgets('14 Rotam', (t) async {
    final depo = BellekListeDeposu()
      ..veri['rota'] = [
        'gaziantep-kalesi',
        'bayazhan-kent-muzesi',
        'zincirli-bedesten',
        'mutfak-sanatlari-merkezi',
      ];
    await uygulama(
      t,
      konum: const LatLng(37.0390, 37.3170),
      yolServisi: _OrnekYolServisi(),
      listeDeposu: depo,
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('rotam')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('rota-sirala')));
    await t.pumpAndSettle();
    await cek(t, '14_rotam');
    await t.tap(find.byKey(const ValueKey('rotama-basla')));
    await t.pumpAndSettle();
    await cek(t, '15_rotam_ilk_durak');
  });

  testWidgets('16 uzun oturuştan sonra öneri', (t) async {
    final akis = StreamController<LatLng>.broadcast();
    var simdi = DateTime(2026, 12, 16, 15);
    // Kaleden yaklaşık 440 m güneyde bir kafe.
    final kafe = LatLng(_kale.latitude - 0.004, _kale.longitude);
    await uygulama(
      t,
      konumKaynagi: _AkisKaynagi(akis.stream, kafe),
      saat: () => simdi,
    );
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    for (var i = 0; i < 13; i++) {
      simdi = simdi.add(const Duration(minutes: 10));
      akis.add(kafe);
      await t.pump();
    }
    await t.pump(const Duration(seconds: 1));
    await t.tap(find.text('Göster'));
    await t.pumpAndSettle();
    await cek(t, '16_oneri');
  });

  testWidgets('24 hava notu', (t) async {
    final akis = StreamController<LatLng>.broadcast();
    var simdi = DateTime(2027, 7, 20, 9);
    final kafe = LatLng(_kale.latitude - 0.004, _kale.longitude);
    await uygulama(
      t,
      konumKaynagi: _AkisKaynagi(akis.stream, kafe),
      saat: () => simdi,
      havaServisi: _SicakGun(),
    );
    akis.add(kafe);
    await t.pump();
    await t.pump();
    await t.pump(const Duration(seconds: 2));
    // Önce yakınlık haberi çıkıyor, onu kapatıp sıradaki hava notuna geç.
    t
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .hideCurrentSnackBar();
    await t.pumpAndSettle();
    await t.tap(find.text('Ayrıntılar'));
    await t.pumpAndSettle();
    await cek(t, '24_hava_notu');
    Navigator.of(t.element(find.byKey(const ValueKey('hava-notu')))).pop();
    await t.pumpAndSettle();
    simdi = DateTime(2027, 7, 20, 14);
    akis.add(LatLng(kafe.latitude + 0.00001, kafe.longitude));
    await t.pump();
    await t.pump();
    t
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .clearSnackBars();
    await t.pumpAndSettle();
    await cek(t, '26_hava_seridi');
  });

  testWidgets('17 Puanlarım', (t) async {
    final ornek =
        Puanlar(
            depo: BellekPuanDeposu(),
            // Görüntülerdeki uygulama saatiyle aynı gün.
            saat: () => DateTime(2026, 12, 15, 15),
          )
          ..yuruyus(2340)
          ..ugrama('Gaziantep Kalesi')
          ..ugrama('Bayazhan (Kent Müzesi ve lokanta)')
          ..kesif('Gaziantep Kalesi', 300);
    final depo = BellekPuanDeposu();
    await ornek.depo!.oku().then((v) => depo.veri = v);
    await uygulama(t, puanDeposu: depo);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await menudenAc(t, 'puanlarim');
    await t.pumpAndSettle();
    await cek(t, '17_puanlarim');
  });

  testWidgets('29 gezi günlüğü', (t) async {
    final depo = BellekListeDeposu()
      ..veri['ugranan'] = [
        'gaziantep-kalesi',
        'tahmis-kahvesi',
        'zincirli-bedesten',
        'bayazhan-kent-muzesi',
      ]
      ..veri['ugrama-zamani'] = [
        'gaziantep-kalesi|2026-12-14T10:20:00.000',
        'tahmis-kahvesi|2026-12-14T11:45:00.000',
        'zincirli-bedesten|2026-12-15T14:10:00.000',
        'bayazhan-kent-muzesi|2026-12-15T13:05:00.000',
      ];
    await uygulama(t, listeDeposu: depo);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await menudenAc(t, 'menu-sehir');
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.byKey(const ValueKey('muhur-gaziantep-kalesi')),
      300,
    );
    await t.pumpAndSettle();
    await cek(t, '29_gezi_gunlugu');
  });

  testWidgets('30 takip duraklatıldı', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await menudenAc(t, 'menu-takip');
    await t.pumpAndSettle();
    await cek(t, '30_takip_duraklatildi');
  });

  testWidgets('27 şehir sayfası', (t) async {
    final depo = BellekListeDeposu()
      ..veri['ugranan'] = [
        'gaziantep-kalesi',
        'tahmis-kahvesi',
        'bayazhan-kent-muzesi',
      ];
    await uygulama(t, listeDeposu: depo);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await menudenAc(t, 'menu-sehir');
    await t.pumpAndSettle();
    await cek(t, '27_sehir_sayfasi');
  });

  testWidgets('18 ilk açılış', (t) async {
    await uygulama(t, tanitimDeposu: BellekTanitimDeposu());
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('tanitim-ileri')));
    await t.pumpAndSettle();
    await cek(t, '18_tanitim_konum');
  });

  testWidgets('19 menü ve test notları', (t) async {
    final ornek =
        TestNotlari(
            depo: BellekTestNotlariDeposu(),
            saat: () => DateTime(2026, 12, 16, 15),
          )
          ..olay(OlayTuru.molaBasladi, mekanAdi: 'Tahmis Kahvesi')
          ..olay(OlayTuru.masadanKalkti, dakika: 46, sayacBitti: true)
          ..olay(OlayTuru.molaBasladi)
          ..olay(OlayTuru.oneriGosterildi, mekanAdi: 'Bayazhan')
          ..olay(OlayTuru.oneriyeGidildi, mekanAdi: 'Bayazhan')
          ..bildir(
            GeriBildirimTuru.eksikYer,
            mekanAdi: 'Yesemek Açık Hava Müzesi',
            not: 'İslahiye yolunda, haritada yok',
          );
    final depo = BellekTestNotlariDeposu();
    await ornek.depo!.oku().then((v) => depo.veri = v);
    await uygulama(t, testDeposu: depo);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    await cek(t, '19_menu');
    await t.tap(find.byKey(const ValueKey('menu-test-notlari')));
    await t.pumpAndSettle();
    await cek(t, '20_test_notlari');
  });

  testWidgets('31 menüden açılan panel', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu-hassasiyet')));
    await t.pumpAndSettle();
    await cek(t, '31_menuden_panel');
  });

  testWidgets('32 arama açık', (t) async {
    await uygulama(t, yolServisi: _OrnekYolServisi());
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('arama')));
    await t.enterText(find.byKey(const ValueKey('arama')), 'Sultanahmet');
    await t.pump(const Duration(milliseconds: 500));
    await t.pumpAndSettle();
    await cek(t, '32_arama_acik');
  });

  testWidgets('33 uzak hedef', (t) async {
    await uygulama(
      t,
      konum: const LatLng(37.0479, 37.4786),
      yolServisi: _OrnekYolServisi(),
    );
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.enterText(find.byKey(const ValueKey('arama')), 'Gaziantep K');
    await t.pump(const Duration(milliseconds: 500));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('mola-sonuc-gaziantep-kalesi')));
    await t.pumpAndSettle();
    await t.tap(find.text('Beni oraya götür'));
    await t.pumpAndSettle();
    await cek(t, '33_uzak_hedef');
  });

  testWidgets('34 eksik yer', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu-eksik-yer')));
    await t.pumpAndSettle();
    await cek(t, '34_eksik_yer_sec');
    await t.tap(find.byKey(const ValueKey('noktayi-sec')));
    await t.pumpAndSettle();
    await t.enterText(
      find.byKey(const ValueKey('eksik-yer-adi')),
      'Naib Hamamı',
    );
    await t.tap(find.byKey(const ValueKey('eksik-tur-tarihi')));
    await t.pumpAndSettle();
    await cek(t, '35_eksik_yer_form');
  });

  testWidgets('21 gizlilik', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('menu-gizlilik')));
    await t.pumpAndSettle();
    await cek(t, '21_gizlilik');
  });

  testWidgets('22 yer hakkında geri bildirim', (t) async {
    await uygulama(t);
    await t.pump(const Duration(seconds: 8));
    await t.pumpAndSettle();
    await yereDokun(t, 'gaziantep-kalesi');
    await t.tap(find.text('Detayları gör'));
    await t.pumpAndSettle();
    final dugme = find.byKey(const ValueKey('bildir-bilgi-yanlis'));
    await t.scrollUntilVisible(dugme, 300);
    await t.pumpAndSettle();
    await t.tap(dugme);
    await t.pumpAndSettle();
    await cek(t, '22_geri_bildirim');
  });
}

class _HavaYok implements HavaServisi {
  @override
  Future<List<HavaSaati>?> tahmin(LatLng k) async => null;
}

/// Öğleden sonrası çok sıcak bir temmuz günü.
class _SicakGun implements HavaServisi {
  @override
  Future<List<HavaSaati>?> tahmin(LatLng k) async => [
    for (var s = 0; s < 24; s++)
      HavaSaati(
        zaman: DateTime(2027, 7, 20, s),
        sicaklik: s >= 12 && s <= 17 ? 37 : 27,
        hissedilen: s >= 12 && s <= 17 ? 39 : 27,
        uv: s >= 11 && s <= 15 ? 9 : 2,
      ),
  ];
}

class _AkisKaynagi implements KonumKaynagi {
  _AkisKaynagi(this._akis, this._ilk);
  final Stream<LatLng> _akis;
  final LatLng _ilk;

  @override
  Future<LatLng?> ilkKonum() async => _ilk;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) => _akis;

  @override
  Future<KonumSorunu?> sorun() async => null;

  @override
  Future<void> gider(KonumSorunu s) async {}
}
