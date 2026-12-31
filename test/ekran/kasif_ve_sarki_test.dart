import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/geri_bildirim_gonderici.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/harita_ekrani.dart';
import 'package:mola/ekran/kasif_adi.dart';
import 'package:mola/ekran/nabiz_tumu.dart';
import 'package:mola/ekran/sehir_sarkisi.dart';
import 'package:mola/ekran/sehrin_nabzi_kuresi.dart';
import 'package:mola/ekran/yerel_anlatimlar.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:mola/veri/hizmet_noktalari.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../yolculuk/sahte_sunucu.dart';

/// Müslüm'ün 31 Aralık 2026'da telefonunda gördüğü sorunlar.
void main() {
  final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');

  setUp(() {
    SharedPreferences.setMockInitialValues({'katki_tanitimi_goruldu': true});
    dilAyari.value = Dil.tr;
  });
  tearDown(() => dilAyari.value = Dil.tr);

  Future<void> kur(WidgetTester t, Widget w, {double yazi = 1}) async {
    t.view.physicalSize = const Size(360, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
      MaterialApp(
        locale: Locale(dilAyari.value.name),
        supportedLocales: const [Locale('tr'), Locale('en'), Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(yazi)),
          child: child!,
        ),
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: w,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Map<String, dynamic> sarki(int id, String ad, {int oy = 0}) => {
    'id': id,
    'eser_adi': ad,
    'gorunen_ad': 'Deniz',
    'tur': 'ozgun',
    'yol': 'u1/$id.mp3',
    'oy': oy,
  };

  Widget sarkilar(SahteSupabase s) =>
      SehirSarkisiBolumu(sehir: gaziantep, sunucu: s.sunucu());

  testWidgets('şehrin şarkısı: süresi ve ödülü yazar, bu ayınki üstte durur', (
    t,
  ) async {
    final s = SahteSupabase()
      ..sarkilar.addAll([sarki(1, 'Kale Türküsü', oy: 5), sarki(2, 'Bakır')])
      ..ayinSarkisi.add(sarki(3, 'Eski Çarşı'));
    await kur(t, sarkilar(s));
    final kural = t.widget<Text>(find.byKey(const ValueKey('sarki-kurali')));
    final ay = sonrakiAy(t.element(find.byKey(const ValueKey('sarki-kurali'))));
    expect(kural.data, contains('$ay boyunca şehrin şarkısı olur'));
    expect(kural.data, contains('100 puan'));
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('ayin-sarkisi')),
        matching: find.text('★ Eski Çarşı'),
      ),
      findsOneWidget,
    );
    // Oylaması süren şarkı, kazanmış gibi yıldızlanmaz.
    expect(find.text('Kale Türküsü'), findsOneWidget);
    expect(find.text('★ Kale Türküsü'), findsNothing);
  });

  testWidgets('eski sunucuda ay şarkısı yoktur, oylama yine açılır', (t) async {
    final s = SahteSupabase()
      ..yok.add('sehrin_sarkisi')
      ..sarkilar.add(sarki(1, 'Kale Türküsü'));
    await kur(t, sarkilar(s));
    expect(find.text('Kale Türküsü'), findsOneWidget);
    expect(find.byKey(const ValueKey('ayin-sarkisi')), findsNothing);
  });

  testWidgets('sonraki ay: yıl dönümü ve İstanbul saati', (t) async {
    late BuildContext c;
    await kur(
      t,
      Builder(
        builder: (x) {
          c = x;
          return const SizedBox();
        },
      ),
    );
    expect(sonrakiAy(c, simdi: DateTime.utc(2026, 12, 15)), 'Ocak 2027');
    // UTC'de 31 Aralık 22.00, İstanbul'da 1 Ocak'tır.
    expect(sonrakiAy(c, simdi: DateTime.utc(2026, 12, 31, 22)), 'Şubat 2027');
  });

  for (final d in Dil.values) {
    testWidgets('dar telefon ve büyük yazıda taşmaz: ${d.name}', (t) async {
      dilAyari.value = d;
      final s = SahteSupabase()
        ..sarkilar.add(sarki(1, 'Uzun adlı bir türkü daha', oy: 12))
        ..ayinSarkisi.add(sarki(3, 'Eski Çarşı'))
        ..kasifler['yer:4'] = 'Uzun Adlı Bir Kâşif'
        ..yereller.add({
          'id': 4,
          'ad': 'Çeşme',
          'anlatim': 'Dedelerimiz burada su içermiş.',
          'enlem': 37.06,
          'boylam': 37.38,
          'durum': 'onaylandi',
        });
      final sv = s.sunucu();
      await kur(
        t,
        Column(
          children: [
            SehirSarkisiBolumu(sehir: gaziantep, sunucu: sv),
            YerelAnlatimlar(sehir: gaziantep, sunucu: sv, konum: kale.konum),
          ],
        ),
        yazi: 1.6,
      );
      expect(find.text(ceviri.kasif0('Uzun Adlı Bir Kâşif')), findsOneWidget);
      await t.ensureVisible(find.byKey(const ValueKey('sarki-gonder')));
      await t.tap(find.byKey(const ValueKey('sarki-gonder')));
      await t.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await t.tap(find.text(ceviri.vazgec));
      await t.pumpAndSettle();
      await t.ensureVisible(find.byKey(const ValueKey('yerel-anlat')));
      await t.tap(find.byKey(const ValueKey('yerel-anlat')));
      await t.pumpAndSettle();
      expect(find.text(ceviri.yerelAnlatimSonucu), findsOneWidget);
      expect(find.byKey(const ValueKey('kasif-adi')), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('yerel anlatım: ad sunucuya gider ve hatırlanır', (t) async {
    final s = SahteSupabase();
    await kur(
      t,
      YerelAnlatimlar(sehir: gaziantep, sunucu: s.sunucu(), konum: kale.konum),
    );
    Future<void> yaz(String ad) async {
      await t.tap(find.byKey(const ValueKey('yerel-anlat')));
      await t.pumpAndSettle();
      await t.enterText(find.byKey(const ValueKey('yerel-ad')), 'Eski çeşme');
      await t.enterText(
        find.byKey(const ValueKey('yerel-anlatim')),
        'Mahallenin suyunu bir zamanlar bu çeşme verirdi.',
      );
      await t.enterText(find.byKey(const ValueKey('kasif-adi')), ad);
      await t.pumpAndSettle();
      await t.ensureVisible(find.text(ceviri.gonder));
      await t.tap(find.text(ceviri.gonder));
      await t.pumpAndSettle();
    }

    // Kurala uymayan ad gönderilmez, nedeni alanda yazar.
    await yaz('www.ornek.com');
    expect(find.text(ceviri.kasifAdiKurali), findsOneWidget);
    expect(s.cagrilar, isNot(contains('yerel_yer_oner')));
    await t.enterText(find.byKey(const ValueKey('kasif-adi')), ' Ayşe  K ');
    await t.pumpAndSettle();
    await t.tap(find.text(ceviri.gonder));
    await t.pumpAndSettle();
    expect(s.kasifler, {'yer:7': 'Ayşe K'});

    await t.tap(find.byKey(const ValueKey('yerel-anlat')));
    await t.pumpAndSettle();
    expect(
      t
          .widget<TextField>(find.byKey(const ValueKey('kasif-adi')))
          .controller!
          .text,
      'Ayşe K',
    );
  });

  test('ad kuralı', () {
    expect(kasifAdiUyarisi(''), isNull);
    expect(kasifAdiUyarisi('Gezgin 27'), isNull);
    for (final kotu in ['a', '@biri', 'a/b', 'https:x', 'x' * 41]) {
      expect(kasifAdiUyarisi(kotu), isNotNull, reason: kotu);
    }
  });

  test(
    'fotoğrafın adı: internet arada kesilirse bildirim iki kez gitmez',
    () async {
      final giden = <String>[];
      var adHatasi = true;
      final s = Sunucu(
        ayar: const SunucuAyari(adres: 'https://o.supabase.co', anahtar: 'a'),
        istemci: MockClient((r) async {
          if (r.url.path.startsWith('/auth/')) {
            return http.Response(
              jsonEncode({
                'access_token': 'e',
                'refresh_token': 'y',
                'expires_in': 3600,
                'user': {'id': 'k1', 'is_anonymous': true},
              }),
              200,
            );
          }
          if (r.url.path.contains('/storage/')) return http.Response('{}', 200);
          final islev = r.url.path.split('/').last;
          if (islev == 'kasif_adi_yaz' && adHatasi) {
            throw http.ClientException('yok');
          }
          giden.add(islev);
          return http.Response('', 204);
        }),
      );
      final notlar = TestNotlari();
      final g = GeriBildirimGonderici(
        sunucu: s,
        notlar: notlar,
        depo: BellekSiraDeposu(),
      );
      await g.baslat();
      notlar.bildir(
        GeriBildirimTuru.fotograf,
        mekanId: kale.id,
        fotograflar: [
          Uint8List.fromList([1, 2]),
        ],
        fotoIzni: true,
        kasifAdi: 'Ayşe',
      );
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(giden, ['geri_bildirim_gonder']);
      expect(g.bekleyenSayisi, 1);
      adHatasi = false;
      await g.gonder();
      expect(giden, ['geri_bildirim_gonder', 'kasif_adi_yaz']);
      expect(g.bekleyenSayisi, 0);
    },
  );

  testWidgets('Akış: + simgesi not kutusunu açar, adlar kartta görünür', (
    t,
  ) async {
    final s = SahteSupabase()
      ..kasifler['ses:u1/5.m4a'] = 'Deniz'
      ..sesler.add({
        'yol': 'u1/5.m4a',
        'sure_sn': 65,
        'mekan_id': kale.id,
        'zaman': DateTime.now().toUtc().toIso8601String(),
      });
    await kur(
      t,
      NabizTumuAkisi(
        sehir: gaziantep,
        sunucu: s.sunucu(),
        mekanlar: pilotMekanlar,
        listelerim: Listelerim(),
        konum: kale.konum,
        rotaAl: (_, _) {},
        sekmeAc: (_) {},
      ),
    );
    expect(find.textContaining('Kâşif: Deniz'), findsOneWidget);
    await t.tap(find.byIcon(Icons.add_circle_outline));
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('tumu-hizli-paylas')), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
  });

  test('pin simgeleri: yeme yerleri fincan değil, havalimanı uçak', () {
    final yemek = [
      for (final m in pilotMekanlar)
        if (m.tur == MekanTuru.molaNoktasi) mekanSimgesi(m),
    ];
    final icecek = {Icons.local_cafe, Icons.coffee, Icons.local_drink};
    expect(yemek.where(icecek.contains).length, lessThan(yemek.length / 4));
    expect(turIkonu(MekanTuru.molaNoktasi), Icons.restaurant);
    final hava = hizmetNoktalari.where((h) => h.alt == 'havalimani').toList();
    expect(hava, isNotEmpty);
    expect(hava.map(hizmetSimgesi).toSet(), {Icons.flight});
  });

  test('şimdilik tek küre: Selçuklu yıldızı', () {
    expect(acikKureler, [KureGorunumu.fener]);
    expect(KureGorunumu.fener.ad, 'Selçuklu yıldızı');
  });

  test('yakınken yalnız çevredeki pinler çizilir', () {
    expect(pinYaricapi(12.9), isNull);
    expect(pinYaricapi(13), 20000);
    expect(pinYaricapi(14), 10000);
    expect(pinYaricapi(15), 5000);
    expect(pinYaricapi(19), 2000);
    const a = LatLng(41, 29);
    expect(pinlerTazelensinMi(null, a, 16), isTrue);
    expect(pinlerTazelensinMi(a, const LatLng(41.001, 29), 16), isFalse);
    expect(pinlerTazelensinMi(a, const LatLng(41.02, 29), 16), isTrue);
  });
}
