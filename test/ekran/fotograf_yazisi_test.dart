import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/gorunum.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/eski_foto.dart';
import 'package:mola/ekran/mekan_detay.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/ekran/onay_ekrani.dart';
import 'package:mola/ekran/sesli_kapsul.dart';
import 'package:mola/model/mekan_fotografi.dart';
import 'package:mola/servis/ses_kontrol.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/eski_fotograflar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

/// Fotoğrafın üstündeki yazı (sahibi, lisansı, "Şimdi", "Ayın kapağı") açık
/// renkli fotoğrafta da okunur ve düğmelerin altında kalmaz.
class _Ses extends SesKontrol {
  _Ses() : super('Birinci cümle. İkinci cümle.');
  @override
  bool get ileriGeriVar => false;
  @override
  String get kaynakYazisi => '';
  @override
  Future<void> oynat() async {}
  @override
  Future<void> duraklat() async {}
}

/// Her adrese aynı cevabı veren sahte resim sunucusu.
class _ResimIstemcisi implements HttpClient {
  _ResimIstemcisi(this.resim);
  final Uint8List? resim;
  @override
  bool autoUncompress = false;
  @override
  Future<HttpClientRequest> getUrl(Uri u) async => _Istek(resim);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Istek implements HttpClientRequest {
  _Istek(this.resim);
  final Uint8List? resim;
  @override
  final HttpHeaders headers = _Basliklar();
  @override
  Future<HttpClientResponse> close() async => _Cevap(resim);
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Basliklar implements HttpHeaders {
  @override
  void add(String ad, Object deger, {bool preserveHeaderCase = false}) {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Cevap extends Stream<List<int>> implements HttpClientResponse {
  _Cevap(this.resim);
  final Uint8List? resim;
  @override
  int get statusCode => resim == null ? 404 : 200;
  @override
  int get contentLength => resim?.length ?? 0;
  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;
  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream<List<int>>.fromIterable([?resim]).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  const uzunKunye = MekanFotografi(
    adres: 'https://upload.wikimedia.org/deneme.jpg',
    dosya: 'deneme.jpg',
    yazar: 'The original uploader was Mahoniehopkins at Turkish Wikip…',
    lisans: 'CC BY-SA 3.0',
  );
  final ayasofya = pilotMekanlar.firstWhere((m) => m.id == 'ayasofya');
  final saatli = pilotMekanlar.firstWhere((m) => m.id == 'topkapi-sarayi');
  final beyaz = img.encodePng(
    img.fill(
      img.Image(width: 8, height: 6),
      color: img.ColorRgb8(255, 255, 255),
    ),
  );

  // Yer ölçüsü gerçek yazı tipiyle alınır; testin kendi tipi çok geniştir.
  setUpAll(() async {
    for (final (aile, dosyalar) in [
      ('IBMPlexSans', ['Regular', 'Medium', 'SemiBold', 'Bold']),
      ('IBMPlexSansArabic', ['Regular', 'Medium', 'SemiBold', 'Bold']),
    ]) {
      final y = FontLoader(aile);
      for (final d in dosyalar) {
        final b = File('assets/fonts/$aile-$d.ttf').readAsBytesSync();
        y.addFont(Future.value(ByteData.sublistView(b)));
      }
      await y.load();
    }
    final c = File('assets/fonts/CormorantGaramond.ttf').readAsBytesSync();
    await (FontLoader(
      'Cormorant',
    )..addFont(Future.value(ByteData.sublistView(c)))).load();
  });

  setUp(() {
    MekanFotografKutusu.onizlemeFotografi = uzunKunye;
    MekanFotografKutusu.onizlemeResmi = MemoryImage(beyaz);
  });
  tearDown(() {
    MekanFotografKutusu.onizlemeFotografi = null;
    MekanFotografKutusu.onizlemeResmi = null;
    dilAyari.value = Dil.tr;
    gorunumAyari.value = Gorunum.gece;
    paletiGuncelle(DateTime.now());
    uygulamaSunucusu = null;
  });

  Future<void> kur(WidgetTester t, Widget w, {double yazi = 1}) async {
    await t.pumpWidget(
      MaterialApp(
        theme: molaTemasi(),
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(yazi)),
          child: Directionality(
            textDirection: arapcaMi ? TextDirection.rtl : TextDirection.ltr,
            child: child!,
          ),
        ),
        home: w,
      ),
    );
    await t.pump(const Duration(milliseconds: 500));
  }

  Widget panel([ScrollController? k]) => MekanPaneli(
    mekan: saatli,
    metre: 400,
    listelerim: Listelerim(),
    dinle: () {},
    kapat: () {},
    kesfet: () {},
    gizle: () {},
    kaydirma: k,
  );

  test('şerit bembeyaz fotoğrafta bile en az 7:1 karşıtlık bırakır', () {
    double isik(Color c) => c.computeLuminance();
    final zemin = Color.alphaBlend(
      FotografYazisi.serit,
      const Color(0xFFFFFFFF),
    );
    final a = isik(FotografYazisi.yaziRengi), b = isik(zemin);
    final oran = (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05);
    expect(oran, greaterThanOrEqualTo(7));
  });

  testWidgets('ad fotoğrafın üstünde şeritli, yer penceresinde fotoğrafın '
      'altında; küçük ekran, büyük yazı ve üç dil', (t) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final (dil, gunduz, yazi) in [
      (Dil.tr, false, 1.0),
      (Dil.en, true, 2.0),
      (Dil.ar, false, 2.0),
      (Dil.ar, true, 1.0),
    ]) {
      dilAyari.value = dil;
      gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
      paletiGuncelle(DateTime.now());
      final sayfalar = <String, Widget>{
        'panel': Scaffold(body: panel()),
        'yer sayfası': MekanDetayEkrani(
          mekan: ayasofya,
          listelerim: Listelerim(),
        ),
        'dinleme': SesliKapsulEkrani(mekan: ayasofya, kurucu: (_) => _Ses()),
        'o zaman ve şimdi': Scaffold(
          body: SingleChildScrollView(
            child: EskiFotoKutusu(
              id: ayasofya.id,
              foto: eskiFotograflar[ayasofya.id]!,
              mekan: ayasofya,
            ),
          ),
        ),
      };
      for (final MapEntry(key: ad, value: sayfa) in sayfalar.entries) {
        final neden = '$ad, ${dil.name}, yazı $yazi';
        await kur(
          t,
          KeyedSubtree(key: ValueKey(neden), child: sayfa),
          yazi: yazi,
        );
        if (ad == 'panel') {
          // Fotoğrafın üstünde yalnız açık/kapalı bilgisi var; ad hemen
          // altında, eksiksiz.
          final foto = t.getRect(
            find.byKey(const ValueKey('panel-baslik-topkapi-sarayi')),
          );
          final kunye = find.byKey(const ValueKey('panel-kunye'));
          final ustte = find.descendant(
            of: find.byKey(const ValueKey('panel-baslik-topkapi-sarayi')),
            matching: find.byType(Text),
          );
          expect(ustte, findsOneWidget, reason: neden);
          final rozet = find.byKey(const ValueKey('panel-acik-rozeti'));
          expect(
            find.descendant(of: rozet, matching: ustte),
            findsOneWidget,
            reason: neden,
          );
          final r = t.getRect(rozet);
          expect(foto.expandToInclude(r), foto, reason: neden);
          expect(foto.bottom - r.bottom, 8, reason: neden);
          // Türkçede ve İngilizcede sol, Arapçada sağ alt köşe.
          expect(
            dil == Dil.ar ? foto.right - r.right : r.left - foto.left,
            8,
            reason: neden,
          );
          expect(t.widget<Text>(kunye).data, contains(uzunKunye.kunye));
          expect(foto.height, 152, reason: neden);
          var alt = foto.bottom;
          expect(t.getRect(kunye).top, greaterThanOrEqualTo(alt));
          alt = t.getRect(kunye).bottom;
          for (final d in ['panel-favori', 'panel-radar', 'panel-daha']) {
            final r = t.getRect(find.byKey(ValueKey(d)));
            expect(r.top, greaterThanOrEqualTo(alt - 1), reason: '$neden: $d');
            expect(r.left, greaterThanOrEqualTo(0), reason: '$neden: $d');
            expect(r.right, lessThanOrEqualTo(320), reason: '$neden: $d');
            // Müslüm ikonları sık istedi: eni 30, boyu 48.
            expect(r.width, greaterThanOrEqualTo(30), reason: d);
            expect(r.height, greaterThanOrEqualTo(48), reason: d);
          }
        } else {
          expect(
            find.widgetWithText(FotografYazisi, uzunKunye.kunye),
            findsWidgets,
            reason: neden,
          );
        }
        expect(t.takeException(), isNull, reason: neden);
      }
      expect(find.byKey(const ValueKey('o-zaman-simdi')), findsOneWidget);
      expect(find.widgetWithText(FotografYazisi, ceviri.oZaman), findsOne);
      expect(find.widgetWithText(FotografYazisi, ceviri.simdi2), findsOne);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('geri oku koyu yuvarlakta; adla çakışmaz, geri götürür', (
    t,
  ) async {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    for (final (dil, gunduz) in [
      (Dil.tr, false),
      (Dil.en, true),
      (Dil.ar, true),
    ]) {
      dilAyari.value = dil;
      gorunumAyari.value = gunduz ? Gorunum.gunduz : Gorunum.gece;
      paletiGuncelle(DateTime.now());
      for (final (ad, sayfa) in [
        ('yer', MekanDetayEkrani(mekan: ayasofya, listelerim: Listelerim())),
        ('dinleme', SesliKapsulEkrani(mekan: ayasofya, kurucu: (_) => _Ses())),
      ]) {
        final neden = '$ad, ${dil.name}';
        await kur(t, Scaffold(key: ValueKey(neden)), yazi: 2);
        unawaited(
          Navigator.of(t.element(find.byType(Scaffold)))
              .push(MaterialPageRoute<void>(builder: (_) => sayfa)),
        );
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        final geri = find.byType(FotografGeriDugmesi);
        expect(geri, findsOneWidget, reason: neden);
        final dugme = t.widget<BackButton>(find.byType(BackButton)).style!;
        expect(dugme.backgroundColor!.resolve({}), FotografYazisi.serit);
        expect(dugme.foregroundColor!.resolve({}), FotografYazisi.yaziRengi);
        final kutu = t.getRect(find.byType(BackButton));
        expect(kutu.shortestSide, greaterThanOrEqualTo(48), reason: neden);
        expect(
          kutu.overlaps(
            t.getRect(
              find.widgetWithText(FotografYazisi, uzunKunye.kunye).first,
            ),
          ),
          isFalse,
          reason: neden,
        );
        await t.tap(geri);
        await t.pump();
        await t.pump(const Duration(seconds: 1));
        expect(geri, findsNothing, reason: neden);
        expect(t.takeException(), isNull, reason: neden);
      }
    }
  });

  testWidgets('geri gidilecek sayfa yoksa ok da yok', (t) async {
    await kur(t, MekanDetayEkrani(mekan: ayasofya, listelerim: Listelerim()));
    expect(find.byType(FotografGeriDugmesi), findsNothing);
  });

  group('ayın kapağı', () {
    Sunucu sunucu() => Sunucu(
      ayar: const SunucuAyari(
        adres: 'https://sahte.supabase.co',
        anahtar: 'acik',
      ),
      istemci: MockClient((r) async {
        final yol = r.url.path;
        final cevap = yol.startsWith('/auth/v1/')
            ? {
                'access_token': 'erisim',
                'refresh_token': 'yenile',
                'expires_in': 36000,
                'user': {'id': 'g', 'is_anonymous': true},
              }
            : yol.endsWith('/mekan_kapagi')
            ? 'g/1767091200000-a.jpg'
            : {'signedURL': '/object/sign/foto/a.jpg?token=x'};
        return http.Response(jsonEncode(cevap), 200);
      }),
    );

    Future<void> kapak(WidgetTester t, Uint8List? resim) async {
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
      debugNetworkImageHttpClientProvider = () => _ResimIstemcisi(resim);
      try {
        await t.runAsync(() async {
          await kur(
            t,
            Scaffold(
              body: SizedBox(
                height: 200,
                child: AyinKapagi(
                  mekanId: ayasofya.id,
                  sunucu: sunucu(),
                  yedek: MekanFotografKutusu(mekan: ayasofya, dolgu: true),
                ),
              ),
            ),
          );
          for (var i = 0; i < 10; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 20));
            await t.pump(const Duration(milliseconds: 100));
          }
        });
      } finally {
        debugNetworkImageHttpClientProvider = null;
      }
    }

    testWidgets('gezgin fotoğrafı gelince rozeti çıkar', (t) async {
      await kapak(t, beyaz);
      expect(
        find.widgetWithText(FotografYazisi, ceviri.ayinKapagiGezginFotografi),
        findsOneWidget,
      );
      expect(find.text(uzunKunye.kunye), findsNothing);
    });

    testWidgets('gezgin fotoğrafı gelmezse yalnız yedeğin sahibi yazar', (
      t,
    ) async {
      await kapak(t, null);
      expect(find.text(ceviri.ayinKapagiGezginFotografi), findsNothing);
      expect(
        find.widgetWithText(FotografYazisi, uzunKunye.kunye),
        findsOneWidget,
      );
    });
  });
}
