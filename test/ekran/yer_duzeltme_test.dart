import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/durum/yer_duzeltmeleri.dart';
import 'package:mola/ekran/onay_ekrani.dart';
import 'package:mola/ekran/test_ekranlari.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final yer = pilotMekanlar.firstWhere((m) => m.id == 'ayasofya');
  LatLng kuzey(double m) =>
      LatLng(yer.konum.latitude + m / 111320, yer.konum.longitude);
  final istekler = <String, Map<String, dynamic>>{};
  Object kuyruk = const <Object>[];
  var bozuk = false;

  Sunucu sunucu() => Sunucu(
    ayar: const SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'a'),
    istemci: MockClient((r) async {
      http.Response json(Object? o) => http.Response.bytes(
        utf8.encode(jsonEncode(o)),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
      if (r.url.path.startsWith('/auth/')) {
        return json({
          'access_token': 'e',
          'refresh_token': 'y',
          'expires_in': 3600,
          'user': {'id': 'k', 'is_anonymous': true},
        });
      }
      if (bozuk) return http.Response('{}', 503);
      final ad = r.url.pathSegments.last;
      istekler[ad] = jsonDecode(r.body) as Map<String, dynamic>;
      if (ad == 'yer_duzeltme_kuyrugu') return json(kuyruk);
      if (ad == 'yer_duzeltmeleri_oku') return json(kuyruk);
      return json(const <Object>[]);
    }),
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    istekler.clear();
    bozuk = false;
    kuyruk = [
      {
        'id': 5,
        'mekan_id': yer.id,
        'mekan_adi': yer.ad,
        'enlem': kuzey(170).latitude,
        'boylam': yer.konum.longitude,
        'eski_enlem': yer.konum.latitude,
        'eski_boylam': yer.konum.longitude,
        'metre': 170,
        'kisi': 2,
      },
    ];
    uygulamaSunucusu = sunucu();
  });
  tearDown(() {
    sonGercekKonum = null;
    uygulamaSunucusu = null;
    dilAyari.value = Dil.tr;
  });

  Future<void> bolum(WidgetTester t, {double yazi = 1}) => t.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(
          size: const Size(360, 780),
          textScaler: TextScaler.linear(yazi),
        ),
        child: Scaffold(
          body: SingleChildScrollView(
            child: GeriBildirimBolumu(mekan: yer, testNotlari: TestNotlari()),
          ),
        ),
      ),
    ),
  );
  final dugme = find.byKey(const ValueKey('bildir-yerini-duzelt'));

  test('düzeltme yalnız yerin yakınındaki taze konumla önerilir', () {
    final an = DateTime(2027, 1, 2, 12);
    for (final (m, dakika, olur) in [
      (170.0, 1, true),
      (10.0, 1, false),
      (3000.0, 1, false),
      (170.0, 15, false),
    ]) {
      sonGercekKonum = (
        yer: kuzey(m),
        zaman: an.subtract(Duration(minutes: dakika)),
      );
      expect(
        duzeltmeNoktasi(yer, an) != null,
        olur,
        reason: '$m m, $dakika dk',
      );
    }
    sonGercekKonum = null;
    expect(duzeltmeNoktasi(yer, an), isNull);
  });

  for (final d in Dil.values) {
    testWidgets('${d.name}: onaydan sonra yalnız yer ve noktası gider', (
      t,
    ) async {
      dilAyari.value = d;
      t.view.physicalSize = const Size(360, 780);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await bolum(t, yazi: 1.6);
      expect(dugme, findsNothing);
      sonGercekKonum = (yer: kuzey(170), zaman: DateTime.now());
      await bolum(t, yazi: 1.7);
      await t.tap(dugme);
      await t.pumpAndSettle();
      expect(istekler, isEmpty);
      expect(find.textContaining('170'), findsOneWidget);
      await t.tap(find.byKey(const ValueKey('yerini-duzelt-gonder')));
      await t.pumpAndSettle();
      final g = istekler['yer_duzelt_oner']!;
      expect(g.keys, hasLength(6));
      expect(g['p_mekan_id'], yer.id);
      expect(g['p_enlem'], closeTo(kuzey(170).latitude, 1e-9));
      expect(g['p_eski_enlem'], yer.konum.latitude);
      expect(
        find.text(ceviri.tesekkurlerNotunMolaEkibineIletildi),
        findsOneWidget,
      );
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('gitmezse öyle yazar', (t) async {
    sonGercekKonum = (yer: kuzey(170), zaman: DateTime.now());
    bozuk = true;
    await bolum(t);
    await t.tap(dugme);
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('yerini-duzelt-gonder')));
    await t.pumpAndSettle();
    expect(find.text(ceviri.sunucuyaUlasilamadi), findsOneWidget);
  });

  testWidgets('yönetici öneriyi görür ve onaylar', (t) async {
    t.view.physicalSize = const Size(360, 1600);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(home: OnayEkrani(sunucu: sunucu())));
    await t.pumpAndSettle();
    final kart = find.byKey(const ValueKey('duzeltme-5'));
    expect(
      find.descendant(
        of: kart,
        matching: find.text('170 m kayacak · 2 kişi önerdi'),
      ),
      findsOneWidget,
    );
    await t.ensureVisible(kart);
    kuyruk = const <Object>[];
    await t.tap(find.descendant(of: kart, matching: find.text('Onayla')));
    await t.pumpAndSettle();
    expect(istekler['yer_duzeltme_karar'], {'p_id': 5, 'p_onay': true});
    expect(kart, findsNothing);
  });

  test('onaylı nokta sonraki açılışta uygulanır; yer kaynakta değiştiyse '
      'uygulanmaz', () async {
    expect(
      identical(await kayitliNoktalariUygula(pilotMekanlar), pilotMekanlar),
      isTrue,
    );
    await onayliNoktalariIndir(sunucu());
    final l = await kayitliNoktalariUygula(pilotMekanlar);
    expect(l, hasLength(pilotMekanlar.length));
    final m = l.firstWhere((x) => x.id == yer.id);
    expect(metreArasi(m.konum, kuzey(170)), lessThan(2));
    expect(m.hikaye, yer.hikaye);
    expect(m.puan, yer.puan);
    final tasinmis = [yer.konumla(kuzey(400))];
    expect(
      (await kayitliNoktalariUygula(tasinmis)).single.konum,
      tasinmis.single.konum,
    );
    // İnternet gidince eldeki nokta kalır.
    bozuk = true;
    await onayliNoktalariIndir(sunucu());
    final yine = await kayitliNoktalariUygula([yer]);
    expect(yine.single.konum, isNot(yer.konum));
    // Tehlike uyarısı taşınınca da durur.
    final tehlikeli = pilotMekanlar.where((x) => x.tehlikeli);
    expect(tehlikeli, isNotEmpty);
    for (final x in tehlikeli) {
      expect(x.konumla(kuzey(0)).tehlikeli, isTrue);
    }
  });
}
