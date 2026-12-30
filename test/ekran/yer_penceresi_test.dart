import 'dart:io';

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/anlik_notlar.dart';
import 'package:mola/ekran/degerlendirme.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/ekran/nabiz_tumu.dart';
import 'package:mola/ekran/test_ekranlari.dart';
import 'package:mola/model/anlik_not.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/saat.dart';
import 'package:mola/servis/ucret_ozeti.dart';
import 'package:mola/tema.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/ucret_ekleri.dart';

import '../yolculuk/sahte_sunucu.dart';

Mekan _yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);

AnlikNot _not(int id, {int tesekkur = 0, int yanlis = 0, int dk = 0}) =>
    AnlikNot(
      id: id,
      yerAdi: 'Yer',
      nokta: const LatLng(37, 37),
      metin: 'not $id',
      zaman: DateTime.utc(2026, 12, 30, 12).subtract(Duration(minutes: dk)),
      tesekkur: tesekkur,
      yanlis: yanlis,
    );

void main() {
  tearDown(() {
    uygulamaSaati = DateTime.now;
    dilAyari.value = Dil.tr;
  });

  group('öne çıkan not', () {
    test('en çok teşekkür alan; eşitlikte ve teşekkürsüzde en yenisi', () {
      expect(oneCikanNot(const []), isNull);
      expect(oneCikanNot([_not(1, dk: 9), _not(2, dk: 1)])!.id, 2);
      expect(
        oneCikanNot([_not(1), _not(2, tesekkur: 3, dk: 50), _not(3)])!.id,
        2,
      );
      expect(
        oneCikanNot([_not(1, tesekkur: 2, dk: 9), _not(2, tesekkur: 2, dk: 1)])!
            .id,
        2,
      );
    });
    test('solmuş not öne çıkmaz', () {
      final solmus = _not(1, tesekkur: 9, yanlis: anlikNotSolmaSayisi);
      expect(oneCikanNot([solmus]), isNull);
      expect(oneCikanNot([solmus, _not(2)])!.id, 2);
    });
    test('yandaki yerin notu karışmaz', () {
      final kale = _yer('gaziantep-kalesi');
      AnlikNot n(String ad, double kayma) => AnlikNot(
        id: 1,
        yerAdi: ad,
        nokta: LatLng(kale.konum.latitude + kayma, kale.konum.longitude),
        metin: 'x',
        zaman: DateTime.utc(2026),
      );
      expect(yerinNotuMu(n(kale.ad, 0.001), kale), isTrue);
      expect(yerinNotuMu(n('Castle', 0), kale), isTrue);
      expect(yerinNotuMu(n('Yandaki han', 0.0005), kale), isFalse);
    });
  });

  group('ücret özeti', () {
    test('ilk cümle çerçevede, gerisi ayrıntıda', () {
      expect(
        ucretOzeti(
          'Yetişkin 200 TL, yabancı ziyaretçi 12 €. 18 yaş altı ve 65 yaş '
          'üstü T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
        ),
        (
          'Yetişkin 200 TL, yabancı 12 €',
          '18 yaş altı ve 65 yaş üstü T.C. vatandaşları ücretsiz. '
              '(turkishmuseums.com, Aralık 2026)',
        ),
      );
    });
    test('kısaltma cümle bitirmez', () {
      expect(
        ucretOzeti('T.C. vatandaşı 50 TL. Öğrenci 10 TL.').$1,
        'T.C. vatandaşı 50 TL',
      );
    });
    test('kısa yazı olduğu gibi kalır', () {
      const kaynakli = 'Giriş ücretsiz. (turkishmuseums.com, Aralık 2026)';
      expect(ucretOzeti(kaynakli), ('Giriş ücretsiz', kaynakli));
      expect(ucretOzeti('Ücretsiz'), ('Ücretsiz', null));
      expect(ucretOzeti('Ücretsiz.'), ('Ücretsiz', null));
    });
    test('hiçbir yerin özeti boş, çok uzun ya da yarım parantezli değil', () {
      for (final yazi in [
        for (final e in ucretEkleri.values) ...[e.$1, e.$2],
        for (final m in pilotMekanlar) ?m.ucret,
      ]) {
        final (ozet, _) = ucretOzeti(yazi);
        expect(ozet, isNotEmpty, reason: yazi);
        expect(ozet.length, lessThanOrEqualTo(130), reason: yazi);
        expect(ozet.contains('('), isFalse, reason: yazi);
      }
    });
  });

  Future<void> kutular(WidgetTester t, Mekan m) => t.pumpWidget(
    MaterialApp(
      theme: molaTemasi(),
      home: Scaffold(body: ZiyaretKutulari(mekan: m)),
    ),
  );

  testWidgets('saat, süre ve ücret çerçevede; bilinmeyen de yazar', (t) async {
    uygulamaSaati = () => DateTime.utc(2026, 12, 17, 8);
    await kutular(t, _yer('sultanahmet-camii'));
    expect(find.text('Saati bilinmiyor'), findsOneWidget);
    await kutular(t, _yer('ayasofya'));
    expect(find.text('Açık - kapanış 19:30'), findsOneWidget);
    expect(find.text('İbadet ücretsiz, üst kat yabancı 25 €'), findsOneWidget);
    // Cuma öğlen ziyarete ara verilir; akşam kapalıdır.
    uygulamaSaati = () => DateTime.utc(2027, 1, 1, 10);
    await kutular(t, _yer('ayasofya'));
    expect(find.textContaining('Kapalı - açılış'), findsOneWidget);
    uygulamaSaati = () => DateTime.utc(2026, 12, 30, 19, 30);
    await kutular(t, _yer('ayasofya'));
    expect(find.textContaining('Kapalı - açılış'), findsOneWidget);
    uygulamaSaati = () => DateTime.utc(2026, 12, 17, 8);
    await kutular(t, _yer('zeugma-mozaik-muzesi'));
    expect(find.text('Açık - kapanış 17:00'), findsOneWidget);
    expect(find.text('Yetişkin 200 TL, yabancı 12 €'), findsOneWidget);
    // Lokantada "ücreti bilinmiyor" anlamsızdır.
    final lokanta = pilotMekanlar.firstWhere(
      (m) => m.tur.isletmeMi && !m.kapali && m.ucretYazisi == null,
    );
    await kutular(t, lokanta);
    expect(find.text('Ücreti bilinmiyor'), findsNothing);
    // Girilemeyen yerde yalnız uyarı kalır.
    final kapali = _yer('hasan-suzer-etnografya-muzesi');
    await kutular(t, kapali);
    expect(find.byKey(ValueKey('girilmez-${kapali.id}')), findsOneWidget);
    expect(find.text('Saati bilinmiyor'), findsNothing);
  });

  testWidgets('puan her genişlikte kalbin karşısında, tür altta kalabilir', (
    t,
  ) async {
    // Ölçü gerçek yazı tipiyle alınır; testin kendi tipi çok geniştir.
    await t.runAsync(() async {
      final y = FontLoader('IBMPlexSans');
      for (final d in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
        final b = File('assets/fonts/IBMPlexSans-$d.ttf').readAsBytesSync();
        y.addFont(Future.value(ByteData.sublistView(b)));
      }
      await y.load();
    });
    addTearDown(t.view.reset);
    t.view.devicePixelRatio = 1;
    for (final en in [320.0, 360.0, 411.0, 600.0]) {
      t.view.physicalSize = Size(en, 800);
      await t.pumpWidget(
        MaterialApp(
          theme: molaTemasi(),
          home: Scaffold(
            body: MekanPaneli(
              key: ValueKey(en),
              mekan: _yer('ayasofya'),
              metre: null,
              listelerim: Listelerim(),
              dinle: () {},
              kapat: () {},
              kesfet: () {},
              gizle: () {},
            ),
          ),
        ),
      );
      await t.pump();
      final puan = t.getRect(find.byType(MolaPuanRozeti));
      final kalp = t.getRect(find.byKey(const ValueKey('panel-favori')));
      expect(puan.center.dy, closeTo(kalp.center.dy, 4), reason: '$en');
      expect(puan.right, lessThanOrEqualTo(kalp.left), reason: '$en');
      expect(t.takeException(), isNull);
    }
  });

  group('bildirim pencereleri', () {
    Future<TestNotlari> ac(WidgetTester t, GeriBildirimTuru tur) async {
      final n = TestNotlari();
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (c) => TextButton(
                onPressed: () => geriBildirimAc(
                  c,
                  testNotlari: n,
                  tur: tur,
                  mekan: _yer('ayasofya'),
                ),
                child: const Text('Aç'),
              ),
            ),
          ),
        ),
      );
      await t.tap(find.text('Aç'));
      await t.pumpAndSettle();
      return n;
    }

    testWidgets('yanlış bilgi: boş gönderilmez, yalnız ekibin göreceği yazar', (
      t,
    ) async {
      final n = await ac(t, GeriBildirimTuru.bilgiYanlis);
      expect(find.textContaining('yalnız MOLA ekibi görür'), findsOneWidget);
      expect(find.text('Fotoğraf ekle'), findsOneWidget);
      await t.tap(find.text('Gönder'));
      await t.pump();
      expect(find.text('Önce neyin yanlış olduğunu yaz.'), findsOneWidget);
      expect(n.bildirimler, isEmpty);
      await t.enterText(
        find.byKey(const ValueKey('geri-bildirim-notu')),
        'Ücret değişti',
      );
      await t.tap(find.text('Gönder'));
      await t.pumpAndSettle();
      expect(n.bildirimler.single.not, 'Ücret değişti');
    });

    testWidgets('fotoğraf: not alanı yok, nerede görüneceği yazar', (t) async {
      final n = await ac(t, GeriBildirimTuru.fotograf);
      expect(find.textContaining('yerin sayfasında ve Akış'), findsOneWidget);
      expect(find.byKey(const ValueKey('geri-bildirim-notu')), findsNothing);
      await t.tap(find.text('Gönder'));
      await t.pump();
      expect(find.text('Önce en az bir fotoğraf ekle.'), findsOneWidget);
      expect(n.bildirimler, isEmpty);
    });
  });

  test('her yazı anahtarı dil dosyasında bir kez geçer', () {
    for (final d in ['tr', 'en', 'ar']) {
      final anahtarlar = [
        for (final m in RegExp(
          r'^  "([^"@]+)":',
          multiLine: true,
        ).allMatches(File('lib/l10n/metin_$d.arb').readAsStringSync()))
          m[1]!,
      ];
      expect(anahtarlar.toSet().length, anahtarlar.length, reason: d);
    }
  });

  testWidgets('tutamak ekran okuyucuda pencereyi kapatır', (t) async {
    final s = t.ensureSemantics();
    var kapandi = 0;
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MekanPaneli(
            mekan: _yer('ayasofya'),
            metre: null,
            listelerim: Listelerim(),
            dinle: () {},
            kapat: () => kapandi++,
            kesfet: () {},
            gizle: () {},
          ),
        ),
      ),
    );
    final dugum = t.getSemantics(find.bySemanticsLabel('Kapat'));
    t.binding.performSemanticsAction(
      SemanticsActionEvent(
        type: SemanticsAction.tap,
        nodeId: dugum.id,
        viewId: t.view.viewId,
      ),
    );
    await t.pump();
    expect(kapandi, 1);
    s.dispose();
  });

  testWidgets('notlar gelmezse söyler, yeniden dener', (t) async {
    final sahte = SahteSupabase()..bozuk.add('anlik_notlar');
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: YerAnlikNotlari(
            mekan: _yer('ayasofya'),
            sunucu: sahte.sunucu(),
            yakinda: true,
            testNotlari: TestNotlari(),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text('Notlar yüklenemedi.'), findsOneWidget);
    expect(find.byKey(const ValueKey('yer-foto-paylas')), findsOneWidget);
    sahte.bozuk.clear();
    await t.tap(find.byKey(const ValueKey('yer-not-yenile')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('yer-not-yok')), findsOneWidget);
  });

  testWidgets('yazılan not hemen yer sayfasında; hata pencerede görünür', (
    t,
  ) async {
    final sahte = SahteSupabase()..bozuk.add('anlik_not_yaz');
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: YerAnlikNotlari(
            mekan: _yer('ayasofya'),
            sunucu: sahte.sunucu(),
            yakinda: true,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('yer-not-ac')));
    await t.pumpAndSettle();
    await t.enterText(
      find.byKey(const ValueKey('yer-not-alani')),
      'Işık çok güzel',
    );
    await t.pump();
    await t.tap(find.byKey(const ValueKey('yer-not-paylas')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('yer-not-mesaj')), findsOneWidget);
    sahte.bozuk.clear();
    await t.tap(find.byKey(const ValueKey('yer-not-paylas')));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('yer-not-mesaj')), findsNothing);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('Işık çok güzel'), findsOneWidget);
  });

  group('Akış', () {
    Future<void> akis(
      WidgetTester t,
      SahteSupabase sahte, [
      ValueChanged<Mekan>? git,
    ]) async {
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: NabizTumuAkisi(
                sehir: pilotBolgeler.firstWhere((b) => b.id == 'istanbul'),
                sunucu: sahte.sunucu(),
                mekanlar: [_yer('ayasofya')],
                listelerim: Listelerim(),
                rotaAl: (_, _) {},
                sekmeAc: (_) {},
                yereGit: git,
              ),
            ),
          ),
        ),
      );
      await t.pumpAndSettle();
    }

    final ses = {
      'yol': 'g/1-a.m4a',
      'sure_sn': 65,
      'mekan_id': 'ayasofya',
      'zaman': '2026-12-30T10:00:00Z',
    };

    testWidgets('yer sesi düşer, dokununca yer açılır', (t) async {
      Mekan? gidilen;
      await akis(t, SahteSupabase()..sesler.add(ses), (m) => gidilen = m);
      final kart = find.byKey(const ValueKey('tumu-yer-sesi-g/1-a.m4a'));
      await t.ensureVisible(kart);
      expect(find.text('Bir gezgin anlatıyor · 1:05'), findsOneWidget);
      await t.tap(kart);
      expect(gidilen?.id, 'ayasofya');
    });

    testWidgets('eski sunucuda işlev yoksa hata sayılmaz', (t) async {
      final sahte = SahteSupabase()..yok.add('sehir_sesleri');
      expect(await sahte.sunucu().sehirSesleri(['ayasofya']), isEmpty);
      await akis(t, sahte);
      expect(find.textContaining('yüklenemedi'), findsNothing);
    });
  });
}
