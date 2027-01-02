import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/gorunum.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/harita/pin_resmi.dart';
import 'package:mola/model/hizmet.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/aydinlatma_verisi.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:mola/servis/guvenlik.dart';
import 'package:mola/servis/saat.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/ors_yol.dart' show YolZemini;
import 'package:mola/servis/yokus.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/servis/yol_tarifi.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'varis_test.dart' show SahteHaritaDevri;
import 'yakinlik_haberi_test.dart' show SahteBildirimci, YuruyusKaynagi;
import 'yol_tarifi_ekrani_test.dart' show SahteSeslendirici;

/// Rota ekranı (31 Aralık 2026): yol, konum işareti ve hedef hiçbir zaman
/// üstteki kutunun ya da alttaki pencerenin altında kalmaz.
///
/// `MOLA_RESIM=/bir/klasor flutter test test/ekran/rota_ekrani_test.dart`
/// ekranların resmini de o klasöre yazar.
const _bas = LatLng(41.0128, 28.6628);

/// Akşam: aydınlatma bilgisi yalnız akşam ve gece çıkar.
final _an = DateTime.utc(2026, 12, 31, 18, 24);

Mekan _yer(String ad) => pilotMekanlar.firstWhere((m) => m.ad == ad);
final _hedef = _yer('Turgut Özal Koruluğu').konum;

LatLng _ara(double x, double y) => LatLng(
  _bas.latitude + (_hedef.latitude - _bas.latitude) * y,
  _bas.longitude + (_hedef.longitude - _bas.longitude) * x,
);

class _UcYol extends YolServisi {
  /// Yolların ikinci parçası vapurla geçilsin mi?
  static bool vapurlu = false;

  /// Süreler bu kadar kat uzar: saatlerce süren yolun yazıları sığıyor mu?
  static double sureKati = 1;

  /// İstanbul-Mersin gibi şehirler arası yol: bu kadar noktadan oluşur.
  static int nokta = 0;

  /// Yolda iki merdiven ve biraz Arnavut kaldırımı olsun mu?
  static bool merdivenli = false;

  /// Servis yanıt vermiyor: hiç yol yok.
  static bool yok = false;

  /// Durağa giden ve duraktan çıkan parçalar düz bir çizgidir.
  static bool duz = false;

  static List<LatLng> _uzun(LatLng a, double yay) => [
    for (var i = 0; i <= nokta; i++)
      LatLng(
        a.latitude - 4.2 * i / nokta + yay * math.sin(i / nokta * math.pi),
        a.longitude + 6 * i / nokta + 0.003 * math.sin(i / 40),
      ),
  ];

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async =>
      (await yollarBul(a, b, tur)).firstOrNull;

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async {
    if (yok) return const [];
    final hiz = tur == UlasimTuru.yuruyus ? 1.25 : 4.2;
    Yol yol(double m, List<LatLng> n) => Yol(
      noktalar: n,
      metre: m,
      saniye: m / hiz * tur.sureCarpani * sureKati,
      zemin: merdivenli
          ? const YolZemini(
              basamakMetre: 24,
              arnavutMetre: 60,
              merdiven: 2,
              ilkMerdiven: 424,
            )
          : null,
      vapurlar: [
        if (vapurlu)
          const VapurParcasi(
            ad: 'Kadıköy - Eminönü - Adalar',
            bas: 1,
            son: 2,
            metre: 300,
          ),
      ],
      adimlar: [
        YolAdimi(komut: 'Kuzeye ilerleyin', metre: 60, konum: n.first),
        YolAdimi(
          komut: vapurlu
              ? vapurKomutu('Kadıköy - Eminönü - Adalar')
              : "İzmir Caddesi'ne doğru sola dönün.",
          metre: 90,
          konum: n[1],
          tur: vapurlu ? YolAdimi.vapurTuru : 'turn',
          yon: 'left',
          yolAdi: vapurlu ? 'Kadıköy - Eminönü - Adalar' : 'İzmir Caddesi',
        ),
        YolAdimi(
          komut: 'Sağa dönün.',
          metre: m - 150,
          konum: n[2],
          tur: 'turn',
          yon: 'right',
        ),
        YolAdimi(komut: 'Varış', metre: 0, konum: b, tur: 'arrive'),
      ],
    );
    if (duz && !(a == _bas && b == _hedef)) {
      return [
        yol(metreArasi(a, b), [
          a,
          LatLng(
            (a.latitude + b.latitude) / 2,
            (a.longitude + b.longitude) / 2,
          ),
          b,
        ]),
      ];
    }
    if (nokta > 0) {
      return [yol(950000, _uzun(a, 0)), yol(990000, _uzun(a, 0.4))];
    }
    return [
      yol(902, [a, _ara(0.1, 0.35), _ara(0.6, 0.4), _ara(0.7, 0.9), b]),
      yol(1010, [a, _ara(-0.4, 0.3), _ara(-0.3, 1.2), _ara(0.6, 1.25), b]),
      yol(1120, [a, _ara(0.5, -0.3), _ara(1.4, -0.1), _ara(1.5, 0.7), b]),
    ];
  }
}

/// İkinci yolun geçtiği kuzeybatı düz, gerisi hafif yokuşlu.
class _Arazi implements YukseklikServisi {
  @override
  Future<List<double>?> yukseklikler(List<LatLng> n) async => [
    for (final (i, _) in n.indexed)
      n.any((p) => p.longitude > _ara(-0.2, 0).longitude)
          ? 20
          : 20 + 19 * i / n.length,
  ];
}

/// Dört köşe arasında [acik] oranında aydınlık hücreli bir bölge.
AydinlatmaIzgarasi _isik() {
  const kolon = 60, satir = 60;
  return AydinlatmaIzgarasi(
    guney: _bas.latitude - 0.015,
    bati: _bas.longitude - 0.015,
    dla: 0.0005,
    dlo: 0.0005,
    kolon: kolon,
    satir: satir,
    acik: {
      for (var i = 0; i < kolon * satir; i++)
        if (i % 7 < 5) i,
    },
    kapali: {
      for (var i = 0; i < kolon * satir; i++)
        if (i % 7 == 6) i,
    },
  );
}

void main() {
  test('varış bugün değilse günüyle yazar', () {
    final simdi = DateTime(2027, 1, 1, 16, 6);
    expect(varisYazisi(simdi, const Duration(minutes: 40)), '16:46');
    expect(varisYazisi(simdi, const Duration(hours: 10)), 'yarın 02:06');
    expect(
      varisYazisi(simdi, const Duration(hours: 52, minutes: 26)),
      'pazar 20:32',
    );
    expect(varisYazisi(simdi, const Duration(hours: 211)), '10 Ocak 2027');
  });

  final resimKlasoru = Platform.environment['MOLA_RESIM'];

  setUpAll(() async {
    // Gerçek yazı tipleri: testin kare harfleri gerçeğinden çok geniştir,
    // taşma ve sığma ölçüleri yanlış çıkar.
    Future<void> yukle(String ad, List<String> dosyalar) async {
      final l = FontLoader(ad);
      for (final d in dosyalar) {
        l.addFont(
          Future.value(ByteData.sublistView(File(d).readAsBytesSync())),
        );
      }
      await l.load();
    }

    await yukle('IBMPlexSans', [
      for (final k in ['Regular', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSans-$k.ttf',
    ]);
    await yukle('Cormorant', ['assets/fonts/CormorantGaramond.ttf']);
    await yukle('IBMPlexSansArabic', [
      for (final k in ['Regular', 'Medium', 'SemiBold', 'Bold'])
        'assets/fonts/IBMPlexSansArabic-$k.ttf',
    ]);
    final kok = File(Platform.resolvedExecutable).parent.path;
    final simge = File(
      '${kok.split('/bin/cache/').first}/bin/cache/artifacts/material_fonts/'
      'MaterialIcons-Regular.otf',
    );
    if (simge.existsSync()) await yukle('MaterialIcons', [simge.path]);
  });

  tearDown(() {
    uygulamaSaati = DateTime.now;
    dilAyari.value = Dil.tr;
    _UcYol.vapurlu = false;
    _UcYol.sureKati = 1;
    _UcYol.nokta = 0;
    _UcYol.duz = false;
  });

  late YuruyusKaynagi kaynak;
  late SahteSeslendirici ses;

  Future<void> ac(
    WidgetTester t, {
    Size boy = const Size(360, 780),
    double yazi = 1,
    Dil dil = Dil.tr,
    bool gunduz = false,
  }) async {
    dilAyari.value = dil;
    t.view.devicePixelRatio = 3;
    t.view.physicalSize = boy * 3;
    t.view.padding = FakeViewPadding(
      top: boy.width > boy.height ? 72 : 96,
      bottom: 144,
    );
    t.view.viewPadding = FakeViewPadding(
      top: boy.width > boy.height ? 72 : 96,
      bottom: 144,
    );
    t.platformDispatcher.textScaleFactorTestValue = yazi;
    gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
    paletiGuncelle(_an);
    addTearDown(() {
      gorunumAyari.value = Gorunum.gece;
      paletiGuncelle(_an);
    });
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearAllTestValues);
    kaynak = YuruyusKaynagi();
    ses = SahteSeslendirici();
    await t.pumpWidget(
      RepaintBoundary(
        key: const ValueKey('kare'),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: molaTemasi(),
          builder: (_, c) => Directionality(
            textDirection: dil == Dil.ar
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: c!,
          ),
          home: HaritaEkrani(
            mekanlar: pilotMekanlar,
            konumKaynagi: kaynak,
            listelerim: Listelerim(),
            bildirimci: SahteBildirimci(),
            haberGunlugu: BellekHaberGunlugu(),
            karoGoster: false,
            saat: () => _an,
            canli: false,
            yolServisi: _UcYol(),
            yukseklikServisi: _Arazi(),
            aydinlatma: AydinlatmaVerisi([_isik()]),
            haritaDevri: SahteHaritaDevri(),
            seslendirici: ses,
            hizmetler: [
              HizmetNoktasi(
                id: 'wc1',
                tur: HizmetTuru.tuvalet,
                alt: 'tuvalet',
                ad: 'Tuvalet',
                konum: _ara(0.62, 0.5),
              ),
            ],
          ),
        ),
      ),
    );
    await t.pump();
    kaynak.git(_bas);
    await t.pumpAndSettle();
  }

  Future<void> rotaAc(WidgetTester t) async {
    await t.enterText(find.byKey(const ValueKey('arama')), 'Turgut Özal');
    await t.pumpAndSettle();
    final id = _yer('Turgut Özal Koruluğu').id;
    await t.tap(find.byKey(ValueKey('mola-sonuc-$id')));
    await t.pumpAndSettle();
    await t.ensureVisible(find.byKey(const ValueKey('panel-gotur')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('panel-gotur')));
    await t.pumpAndSettle();
  }

  /// Yer haberi gibi kendiliğinden kapanan pencerelerin süresi dolsun.
  Future<void> bitir(WidgetTester t) =>
      t.pumpAndSettle(const Duration(seconds: 15));

  Future<void> resim(WidgetTester t, String ad) async {
    if (resimKlasoru == null) return;
    final k = t.renderObject<RenderRepaintBoundary>(
      find.byKey(const ValueKey('kare')),
    );
    await t.runAsync(() async {
      final g = await k.toImage(pixelRatio: 3);
      final b = await g.toByteData(format: ui.ImageByteFormat.png);
      File('$resimKlasoru/$ad.png').writeAsBytesSync(b!.buffer.asUint8List());
    });
  }

  MapCamera kamera(WidgetTester t) =>
      MapCamera.of(t.element(find.byType(MarkerLayer)));

  /// Üç yolun da her köşesi iki kutunun arasında ve düğmelerin solunda.
  void rotaGorunur(WidgetTester t) {
    final ust = t.getRect(find.byKey(const ValueKey('rota-basligi'))).bottom;
    final alt = t.getRect(find.byKey(const ValueKey('rota-karti'))).top;
    final en = t.view.physicalSize.width / t.view.devicePixelRatio;
    final cam = kamera(t);
    for (final p in [
      _bas, _hedef, _ara(0.6, 0.4), _ara(-0.4, 0.3), //
      _ara(0.6, 1.25), _ara(1.4, -0.1), _ara(1.5, 0.7),
    ]) {
      final o = cam.latLngToScreenOffset(p);
      expect(o.dy, greaterThan(ust), reason: '$p üst kutunun altında');
      expect(o.dy, lessThan(alt), reason: '$p pencerenin altında');
      expect(o.dx, inInclusiveRange(0, en));
    }
  }

  testWidgets('rota seçerken yolların tamamı pencerenin üstünde kalır; '
      'yol bilgileri ve MOLA yerleri görünür', (t) async {
    await ac(t);
    await rotaAc(t);
    await resim(t, '1-rota-secerken');
    rotaGorunur(t);
    // Pencere ekranın yarısını geçmez.
    final alt = t.getRect(find.byKey(const ValueKey('rota-karti'))).top;
    expect(alt, greaterThan(780 * 0.5));

    // Hedefin adı kesilmeden, iki satıra sığar.
    final ad = t.renderObject<RenderParagraph>(
      find.descendant(
        of: find.byKey(const ValueKey('rota-hedefi')),
        matching: find.byType(RichText),
      ),
    );
    expect(ad.didExceedMaxLines, isFalse);

    // Üç balon; seçili yol "En kısa".
    for (var i = 0; i < 3; i++) {
      expect(find.byKey(ValueKey('yol-balonu-$i')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('yol-balonu-3')), findsNothing);
    expect(find.bySemanticsLabel(RegExp('^13 dk, En kısa')), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('En düz')), findsOneWidget);

    // Yol bilgileri. Bu yolun yakınında yer yok: "Yolda" sırası da yok.
    for (final k in ['bilgi-yokus', 'bilgi-aydinlik', 'bilgi-tuvalet']) {
      expect(find.byKey(ValueKey(k)), findsOneWidget, reason: k);
    }
    expect(find.byKey(const ValueKey('yol-ustu')), findsNothing);
    // Beş ulaşım türü tek sırada.
    final sira = {
      for (final k in [
        'ulasim-yuruyus', 'ulasim-bisiklet', 'ulasim-scooter', //
        'dis-toplu', 'dis-araba',
      ])
        t.getRect(find.byKey(ValueKey(k))).top,
    };
    expect(sira, hasLength(1));
    // Küre rotanın üstünde durmaz.
    expect(find.byKey(const ValueKey('sehrin-nabzi')), findsNothing);
    await bitir(t);
  });

  testWidgets('yol çizilemeyince düz çizginin ne olduğu yazar', (t) async {
    _UcYol.yok = true;
    addTearDown(() => _UcYol.yok = false);
    await ac(t);
    await rotaAc(t);
    await resim(t, 'yol-yok');
    expect(find.byKey(const ValueKey('yol-cizilemedi')), findsOneWidget);
    await bitir(t);
  });

  testWidgets('balona dokununca o yol seçilir', (t) async {
    await ac(t);
    await rotaAc(t);
    expect(find.text('902 m · En kısa · varış 18:37'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('yol-balonu-1')));
    await t.pumpAndSettle();
    expect(find.text('1,0 km · En düz · varış 18:38'), findsOneWidget);
    expect(find.text('Düz yol'), findsOneWidget);
    rotaGorunur(t);
    await bitir(t);
  });

  testWidgets('bisiklet ve scooterda da yokuş ve aydınlatma bilgisi var', (
    t,
  ) async {
    await ac(t);
    await rotaAc(t);
    for (final tur in ['bisiklet', 'scooter']) {
      await t.tap(find.byKey(ValueKey('ulasim-$tur')));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('bilgi-yokus')), findsOneWidget);
      expect(find.byKey(const ValueKey('bilgi-aydinlik')), findsOneWidget);
      rotaGorunur(t);
    }
    await resim(t, '2-scooter');
    await bitir(t);
  });

  testWidgets('pencere yukarı çekilince yol bilgileri cümleyle açılır, rota '
      'yine görünür', (t) async {
    await ac(t);
    await rotaAc(t);
    expect(find.byKey(const ValueKey('rota-aydinlatma')), findsNothing);
    await t.tap(find.byKey(const ValueKey('rota-tutamac')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-aydinlatma')), findsOneWidget);
    expect(find.byKey(const ValueKey('rota-yokus')), findsOneWidget);
    rotaGorunur(t);
    await resim(t, '3-acik-pencere');
    await bitir(t);
  });

  for (final (ad, boy, yazi, dil) in [
    ('bilgi', const Size(360, 780), 1.0, Dil.tr),
    ('bilgi-kucuk', const Size(320, 568), 1.0, Dil.en),
    ('bilgi-buyuk', const Size(360, 780), 1.6, Dil.tr),
    ('bilgi-arapca', const Size(360, 780), 1.0, Dil.ar),
  ]) {
    testWidgets('$ad: çerçeveye dokununca yokuş, bank ve merdivenin yeri '
        'yazar, yine dokununca kapanır', (t) async {
      _UcYol.merdivenli = true;
      addTearDown(() => _UcYol.merdivenli = false);
      await ac(t, boy: boy, yazi: yazi, dil: dil);
      await rotaAc(t);
      final cerceve = find.byKey(const ValueKey('rota-bilgileri'));
      expect(find.byKey(const ValueKey('bilgi-merdiven')), findsOneWidget);
      expect(find.byKey(const ValueKey('rota-merdiven')), findsNothing);
      await resim(t, '$ad-1');
      await t.ensureVisible(cerceve);
      await t.tap(find.byIcon(Icons.keyboard_arrow_up));
      await t.pumpAndSettle();
      await resim(t, '$ad-2');
      expect(t.takeException(), isNull);
      for (final k in ['rota-yokus', 'rota-merdiven', 'rota-zemin']) {
        expect(find.byKey(ValueKey(k)), findsOneWidget, reason: k);
      }
      if (dil == Dil.tr) {
        expect(
          find.textContaining('2 merdiven · ilki 420 m sonra'),
          findsOneWidget,
        );
      }
      expect(find.byKey(const ValueKey('yola-cik')).hitTestable(), findsOne);
      rotaGorunur(t);
      await t.ensureVisible(find.byIcon(Icons.keyboard_arrow_down));
      await t.tap(find.byIcon(Icons.keyboard_arrow_down));
      await t.pumpAndSettle();
      expect(find.byKey(const ValueKey('rota-merdiven')), findsNothing);
      await bitir(t);
    });
  }

  for (final (once, sonra) in [(2, 3), (3, 3)]) {
    testWidgets('pencere ilk üç rotada bir kez kıpırdar ($once -> $sonra)', (
      t,
    ) async {
      SharedPreferences.setMockInitialValues({'mola.rota.kipirti': once});
      await ac(t);
      await rotaAc(t);
      final p = await SharedPreferences.getInstance();
      expect(p.getInt('mola.rota.kipirti'), sonra);
      rotaGorunur(t);
      await bitir(t);
    });
  }

  testWidgets('elle kaydırılan harita kendiliğinden geri dönmez; nişangâh '
      'rotanın tamamını gösterir', (t) async {
    await ac(t);
    await rotaAc(t);
    await t.dragFrom(const Offset(100, 200), const Offset(0, 200));
    await t.pumpAndSettle();
    final once = kamera(t).center;
    await t.tap(find.byKey(const ValueKey('rota-tutamac')));
    await t.pumpAndSettle();
    expect(kamera(t).center, once);
    await t.tap(find.byTooltip('Rotanın tamamını göster'));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    rotaGorunur(t);
    await bitir(t);
  });

  /// "Yolda" sırasındaki yerlerin kimlikleri.
  Set<String> yoldakiler(WidgetTester t) => {
    for (final e in find.byType(ActionChip).evaluate())
      if (e.widget.key case ValueKey(:final String value)
          when value.startsWith('yol-ustu-'))
        value.substring('yol-ustu-'.length),
  };

  testWidgets('"Yolda" sırasında yalnız seçili yolun 200 metre yakınındakiler '
      'yazar; haritadaki yerler eksilmez', (t) async {
    await ac(t);
    int haritadaki() => t
        .widgetList<MolaPini>(find.byType(MolaPini, skipOffstage: false))
        .fold(0, (n, p) => n + p.adet);
    final once = haritadaki();
    await rotaAc(t);
    expect(haritadaki(), greaterThanOrEqualTo(once));

    final id = _yer('Turgut Özal Koruluğu').id;
    final yollar = await _UcYol().yollarBul(_bas, _hedef, UlasimTuru.yuruyus);
    Set<String> beklenen(Yol y) => {
      for (final m in pilotMekanlar)
        if (m.id != id && cizgiyeUzaklik(m.konum, y.noktalar).metre <= 200)
          m.id,
    };
    // Yollar farklı yerlerden geçiyor ki test bir şey ölçsün.
    expect({for (final y in yollar) beklenen(y).join()}, hasLength(3));
    expect(yoldakiler(t), beklenen(yollar[0]));
    // Başka yol seçilince sıra o yolun yerleriyle değişir.
    for (final i in [1, 2]) {
      await t.tap(find.byKey(ValueKey('yol-balonu-$i')));
      await t.pumpAndSettle();
      expect(yoldakiler(t), beklenen(yollar[i]), reason: '$i. yol');
      // Adın yanında yolun çizgisine uzaklığı yazar.
      for (final m in pilotMekanlar) {
        if (!beklenen(yollar[i]).contains(m.id)) continue;
        final uzak = cizgiyeUzaklik(m.konum, yollar[i].noktalar).metre;
        expect(
          find.textContaining(
            '${m.ad} · ${mesafeYazisi(uzak)}',
            skipOffstage: false,
          ),
          findsOne,
        );
      }
      await resim(t, 'yolda-$i');
    }

    // Bisiklet ve scooterda da aynı kural.
    for (final tur in ['bisiklet', 'scooter']) {
      await t.tap(find.byKey(ValueKey('ulasim-$tur')));
      await t.pumpAndSettle();
      expect(yoldakiler(t), beklenen(yollar[0]), reason: tur);
    }
    await bitir(t);
  });

  /// Konum işareti dönüş şeridi ile süre şeridinin arasında, düğmelerden ayrı.
  void isaretGorunur(WidgetTester t) {
    final ust = t.getRect(find.byKey(const ValueKey('tarif-komut'))).bottom;
    final alt = t.getRect(find.byKey(const ValueKey('tarif-karti'))).top;
    final i = t.getRect(find.byKey(const ValueKey('konum-simgesi')));
    expect(i.top, greaterThan(ust));
    expect(i.bottom + 12, lessThan(alt));
    expect(
      i.overlaps(t.getRect(find.byKey(const ValueKey('tarif-ses')))),
      isFalse,
    );
  }

  testWidgets('yoldayken dönüş üstte, süre altta; konum işareti arada '
      'görünür', (t) async {
    await ac(t);
    await rotaAc(t);
    await t.tap(find.byKey(const ValueKey('yola-cik')));
    await t.pumpAndSettle();
    kaynak.git(LatLng(_bas.latitude + 0.00003, _bas.longitude + 0.00001));
    await t.pumpAndSettle();
    await resim(t, '4-yoldayken');
    expect(find.text('İzmir Caddesi'), findsOneWidget);
    expect(find.text('Sola dön'), findsOneWidget);
    expect(find.byKey(const ValueKey('tarif-ardindan')), findsOneWidget);
    expect(find.byKey(const ValueKey('tarif-kalan')), findsOneWidget);
    expect(find.byKey(const ValueKey('arama')), findsNothing);
    isaretGorunur(t);
    await bitir(t);
  });

  testWidgets('yoldayken hedefin adı hep, "Hemen yanında" yalnız 100 metre '
      'içinde yer varken yazar', (t) async {
    await ac(t);
    await rotaAc(t);
    await t.tap(find.byKey(const ValueKey('yola-cik')));
    await t.pumpAndSettle();
    expect(
      t.widget<Text>(find.byKey(const ValueKey('tarif-hedef'))).data,
      'Turgut Özal Koruluğu',
    );
    final m = _yer('Mehmet Akif Ersoy Koruluğu');
    final satir = find.byKey(ValueKey('tarif-yakin-${m.id}'));
    LatLng guneyinde(double metre) =>
        LatLng(m.konum.latitude - metre / 111320, m.konum.longitude);
    kaynak.git(guneyinde(120));
    await t.pumpAndSettle();
    expect(satir, findsNothing);
    kaynak.git(guneyinde(80));
    await t.pumpAndSettle();
    await resim(t, 'hemen-yaninda');
    expect(satir, findsOneWidget);
    expect(find.textContaining('Hemen yanında: ${m.ad}'), findsOneWidget);
    isaretGorunur(t);
    // Hikâye daveti satırın içinde; ayrıca bildirim çıkıp işareti örtmez.
    expect(find.byKey(const ValueKey('tarif-dinle')).hitTestable(), findsOne);
    expect(find.byType(SnackBar), findsNothing);
    // Dokununca yerin sayfası açılır; tarif sürer.
    await t.tap(satir);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
    await bitir(t);
  });

  testWidgets('tarifin sesi kapatılınca dönüş söylenmez', (t) async {
    await ac(t);
    await rotaAc(t);
    await t.tap(find.byKey(const ValueKey('yola-cik')));
    await t.pumpAndSettle();
    final once = ses.soylenenler.length;
    await t.tap(find.byKey(const ValueKey('tarif-ses')));
    await t.pumpAndSettle();
    expect(ses.sustu, 1);
    kaynak.git(_ara(0.1, 0.35));
    await t.pumpAndSettle();
    expect(ses.soylenenler, hasLength(once));
    expect(find.byTooltip('Tarifin sesini aç'), findsOneWidget);
    await bitir(t);
  });

  testWidgets('tarif bitince rota yeniden görünen alana sığar', (t) async {
    await ac(t);
    await rotaAc(t);
    await t.tap(find.byKey(const ValueKey('yola-cik')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('tarifi-bitir')));
    await t.pumpAndSettle();
    rotaGorunur(t);
    expect(kamera(t).rotation, 0);
    await bitir(t);
  });

  for (final (ad, boy, yazi, dil) in [
    ('buyuk-yazi', const Size(360, 780), 2.0, Dil.tr),
    ('kucuk-ekran', const Size(320, 568), 1.0, Dil.tr),
    ('kucuk-buyuk-yazi', const Size(320, 640), 1.6, Dil.en),
    ('ingilizce', const Size(360, 780), 1.0, Dil.en),
    ('arapca', const Size(360, 780), 1.0, Dil.ar),
    ('arapca-buyuk', const Size(360, 780), 1.6, Dil.ar),
    ('tablet', const Size(800, 1200), 1.0, Dil.tr),
    ('yatay', const Size(780, 360), 1.0, Dil.tr),
    ('gunduz', const Size(360, 780), 1.0, Dil.tr),
  ]) {
    testWidgets('$ad: iki ekran da taşmadan açılır', (t) async {
      await ac(t, boy: boy, yazi: yazi, dil: dil, gunduz: ad == 'gunduz');
      await rotaAc(t);
      await resim(t, '$ad-1');
      expect(t.takeException(), isNull);
      expect(find.byKey(const ValueKey('yola-cik')).hitTestable(), findsOne);
      if (ad != 'yatay') rotaGorunur(t);
      await t.tap(find.byKey(const ValueKey('yola-cik')));
      await t.pumpAndSettle();
      await resim(t, '$ad-2');
      expect(t.takeException(), isNull);
      final m = _yer('Mehmet Akif Ersoy Koruluğu');
      kaynak.git(LatLng(m.konum.latitude - 0.0004, m.konum.longitude));
      await t.pumpAndSettle();
      await resim(t, '$ad-3');
      expect(find.byKey(ValueKey('tarif-yakin-${m.id}')), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(t.takeException(), isNull);
      if (ad != 'yatay') isaretGorunur(t);
      await bitir(t);
    });
  }

  for (final (ad, boy, yazi, dil) in [
    ('uzun-sure', const Size(360, 780), 1.0, Dil.tr),
    ('uzun-sure-buyuk', const Size(360, 780), 2.0, Dil.tr),
    ('uzun-sure-kucuk', const Size(320, 568), 1.0, Dil.en),
    ('uzun-sure-arapca', const Size(360, 780), 1.0, Dil.ar),
  ]) {
    testWidgets('$ad: saatlerce süren yol "5 sa 52 dk" biçiminde yazar', (
      t,
    ) async {
      _UcYol.sureKati = 29.26;
      await ac(t, boy: boy, yazi: yazi, dil: dil);
      await rotaAc(t);
      await resim(t, '$ad-1');
      expect(t.takeException(), isNull);
      expect(find.text(dakikaYazisi(352)), findsWidgets);
      expect(find.byKey(const ValueKey('yola-cik')).hitTestable(), findsOne);
      rotaGorunur(t);
      await t.tap(find.byKey(const ValueKey('yola-cik')));
      await t.pumpAndSettle();
      kaynak.git(LatLng(_bas.latitude + 0.00003, _bas.longitude + 0.00001));
      await t.pumpAndSettle();
      await resim(t, '$ad-2');
      expect(t.takeException(), isNull);
      isaretGorunur(t);
      await bitir(t);
    });
  }

  for (final (ad, yazi, dil) in [
    ('vapur', 1.0, Dil.tr),
    ('vapur-buyuk', 2.0, Dil.tr),
    ('vapur-arapca', 1.0, Dil.ar),
  ]) {
    testWidgets('$ad: mecbur kalınan vapur söylenir, denizin üstü kesik '
        'çizgidir', (t) async {
      _UcYol.vapurlu = true;
      await ac(t, yazi: yazi, dil: dil);
      await rotaAc(t);
      await resim(t, '$ad-1');
      expect(t.takeException(), isNull);
      expect(
        find.byKey(const ValueKey('rota-vapur'), skipOffstage: false),
        findsOne,
      );
      expect(find.byKey(const ValueKey('yola-cik')).hitTestable(), findsOne);
      rotaGorunur(t);
      // Her yol üç çizgi: yürüyüş, vapur, yürüyüş.
      final cizgiler = [
        for (final k in t.widgetList<PolylineLayer>(find.byType(PolylineLayer)))
          ...k.polylines,
      ];
      expect(
        cizgiler.where((c) => c.pattern.segments != null),
        hasLength(3),
        reason: 'üç yolun vapur parçası kesik',
      );
      await t.tap(find.byKey(const ValueKey('yola-cik')));
      await t.pumpAndSettle();
      kaynak.git(LatLng(_bas.latitude + 0.00003, _bas.longitude + 0.00001));
      await t.pumpAndSettle();
      await resim(t, '$ad-2');
      expect(t.takeException(), isNull);
      expect(find.text(ceviri.vapuraBin), findsOneWidget);
      expect(find.byIcon(Icons.directions_boat), findsWidgets);
      await bitir(t);
    });
  }

  testWidgets('"Yolda" sırasındaki yer "Rotaya ekle" ile yola durak olur; yol '
      'hemen üstünden geçer, yine basınca çıkar', (t) async {
    _UcYol.duz = true;
    await ac(t);
    await rotaAc(t);
    List<LatLng> cizgi() => [
      for (final c in t.widgetList<PolylineLayer>(find.byType(PolylineLayer)))
        for (final p in c.polylines) ...p.points,
    ];
    // Yolunda yer olan seçenek.
    for (var i = 1; yoldakiler(t).isEmpty && i < 3; i++) {
      await t.tap(find.byKey(ValueKey('yol-balonu-$i')));
      await t.pumpAndSettle();
    }
    final id = yoldakiler(t).first;
    final yer = pilotMekanlar.firstWhere((m) => m.id == id);
    expect(cizgiyeUzaklik(yer.konum, cizgi()).metre, greaterThan(5));

    Future<void> panelDugmesi(String yazi) async {
      expect(find.text(yazi), findsOneWidget);
      await t.tap(find.byKey(const ValueKey('panel-rota')));
      await t.pumpAndSettle();
    }

    await t.ensureVisible(find.byKey(ValueKey('yol-ustu-$id')));
    await t.tap(find.byKey(ValueKey('yol-ustu-$id')));
    await t.pumpAndSettle();
    await resim(t, 'durak-1');
    await panelDugmesi('Rotaya ekle');
    // Pencere kapandı, yol durağın üstünden geçiyor.
    expect(find.byKey(const ValueKey('panel-rota')), findsNothing);
    expect(cizgiyeUzaklik(yer.konum, cizgi()).metre, lessThan(1));
    expect(find.text('Durak: ${yer.ad}'), findsOneWidget);
    await resim(t, 'durak-2');

    await t.ensureVisible(find.byKey(ValueKey('yol-ustu-$id')));
    await t.tap(find.byKey(ValueKey('yol-ustu-$id')));
    await t.pumpAndSettle();
    await panelDugmesi('Rotadan çıkar');
    expect(cizgiyeUzaklik(yer.konum, cizgi()).metre, greaterThan(5));
    expect(find.text('Durak: ${yer.ad}'), findsNothing);
    await bitir(t);
  });

  testWidgets('şehirler arası yol: pencere rotayı kapatmaz, yolda da açılır', (
    t,
  ) async {
    _UcYol.nokta = 40000;
    await ac(t);
    final ilk = Stopwatch()..start();
    await rotaAc(t);
    ilk.stop();
    await resim(t, 'mersin-1');
    void sigar() {
      final ust = t.getRect(find.byKey(const ValueKey('rota-basligi'))).bottom;
      final alt = t.getRect(find.byKey(const ValueKey('rota-karti'))).top;
      for (final p in [_bas, LatLng(_bas.latitude - 4.2, _bas.longitude + 6)]) {
        final o = kamera(t).latLngToScreenOffset(p);
        expect(o.dy, inInclusiveRange(ust, alt));
        expect(o.dx, inInclusiveRange(0, 360));
      }
    }

    sigar();
    final pencere = Stopwatch()..start();
    await t.tap(find.byKey(const ValueKey('rota-tutamac')));
    await t.pumpAndSettle();
    pencere.stop();
    sigar();
    await resim(t, 'mersin-2');
    await t.tap(find.text('Yola çık'));
    await t.pumpAndSettle();
    final konum = Stopwatch()..start();
    for (var i = 1; i <= 5; i++) {
      kaynak.git(LatLng(_bas.latitude - i * 1e-4, _bas.longitude + i * 1e-4));
      await t.pump();
    }
    konum.stop();
    await resim(t, 'mersin-3');
    debugPrint(
      'UZUN ilk=${ilk.elapsedMilliseconds} '
      'pencere=${pencere.elapsedMilliseconds} '
      'konum=${konum.elapsedMilliseconds ~/ 5}',
    );
    // Her konumda bütün yol baştan hesaplanırsa bu birkaç saniye sürer.
    expect(konum.elapsed, lessThan(const Duration(seconds: 3)));
    await bitir(t);
  });

  testWidgets('telefondaki harita için figür ve süre şeridi resim olur', (
    t,
  ) async {
    await t.runAsync(() async {
      const secili = PinGorunumu.sure(
        balonBaslik: '12 dk',
        balonMetin: '902 m',
        secili: true,
      );
      const oteki = PinGorunumu.sure(balonBaslik: '12 dk');
      expect(secili.anahtar, isNot(oteki.anahtar));
      // İnce şerit ve tek çerçeveli figür: ikisi de yolu az örter.
      expect(secili.boyut.height, lessThan(34));
      expect(
        const PinGorunumu.konum(simge: Icons.directions_walk).boyut.width,
        lessThan(40),
      );
      for (final g in [
        secili,
        oteki,
        const PinGorunumu.konum(simge: Icons.directions_walk),
      ]) {
        expect((await g.pikseller(3)).veri, isNotEmpty);
      }
    });
    await bitir(t);
  });
}
