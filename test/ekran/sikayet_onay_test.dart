import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/bilesenler.dart';
import 'package:mola/ekran/onay_ekrani.dart';
import 'package:mola/servis/sunucu.dart';

/// Yöneticinin onay ekranında şikâyetler ve yayın koruması.
class _Sahte {
  final kuyruk = <Map<String, dynamic>>[
    {
      'tur': 'rota',
      'id': 'r1',
      'sehir': 'gaziantep',
      'baslik': 'Kale turu',
      'metin': 'Kale, Bakırcılar Çarşısı',
      'sikayet': 4,
      'sayilan': 3,
      'gizli': true,
    },
    {
      'tur': 'not',
      'id': '7',
      'sehir': 'mersin',
      'baslik': 'Kızkalesi',
      'metin': 'Bugün kapalı',
      'sikayet': 2,
      'sayilan': 0,
      'gizli': false,
    },
  ];
  final kararlar = <Map<String, dynamic>>[];
  var yayinda = false;
  var kodUzun = true;
  var bozuk = false;

  List<Map<String, Object>> hatalar = [];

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
      final g = jsonDecode(r.body) as Map<String, dynamic>;
      switch (r.url.pathSegments.last) {
        case 'sikayet_kuyrugu':
          return json(kuyruk);
        case 'sikayet_karar':
          kararlar.add(g);
          kuyruk.removeWhere((x) => x['id'] == g['p_id']);
          return http.Response('', 204);
        case 'hata_ozeti':
          return json(hatalar);
        case 'koruma_durumu':
          return json({'yayinda': yayinda, 'kod_uzun': kodUzun});
        case 'koruma_ayarla':
          yayinda = g['p_acik'] as bool;
          return http.Response('', 204);
      }
      return json(const <Object>[]);
    }),
  );
}

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  Future<void> ac(WidgetTester t, _Sahte s, {double yazi = 1}) async {
    await t.pumpWidget(
      MaterialApp(
        builder: (c, w) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(yazi)),
          child: Directionality(
            textDirection: arapcaMi ? TextDirection.rtl : TextDirection.ltr,
            child: w!,
          ),
        ),
        home: OnayEkrani(sunucu: s.sunucu()),
      ),
    );
    await t.pumpAndSettle();
  }

  testWidgets('şikâyet edilen içerik görünür; Kalsın hemen gönderilir', (
    t,
  ) async {
    final s = _Sahte();
    await ac(t, s);
    expect(find.text('Kale turu'), findsOneWidget);
    expect(find.textContaining('Şikâyetle gizlendi'), findsOneWidget);
    await t.ensureVisible(find.byKey(const ValueKey('sikayet-kalsin-rota-r1')));
    await t.tap(find.byKey(const ValueKey('sikayet-kalsin-rota-r1')));
    await t.pumpAndSettle();
    expect(s.kararlar.single, {
      'p_tur': 'rota',
      'p_id': 'r1',
      'p_kalsin': true,
    });
    expect(find.text('Kale turu'), findsNothing);
  });

  testWidgets('Kaldır önce sorar; vazgeçince bir şey gitmez', (t) async {
    final s = _Sahte();
    await ac(t, s);
    final dugme = find.byKey(const ValueKey('sikayet-kaldir-not-7'));
    await t.ensureVisible(dugme);
    await t.tap(dugme);
    await t.pumpAndSettle();
    await t.tap(find.text('Vazgeç'));
    await t.pumpAndSettle();
    expect(s.kararlar, isEmpty);
    await t.tap(dugme);
    await t.pumpAndSettle();
    await t.tap(find.widgetWithText(FilledButton, 'Kaldır'));
    await t.pumpAndSettle();
    expect(s.kararlar.single['p_kalsin'], false);
  });

  testWidgets('yayın koruması açılır; kısa kod uyarısı', (t) async {
    final s = _Sahte()..kodUzun = false;
    await ac(t, s);
    expect(find.textContaining('deneme döneminde'), findsOneWidget);
    expect(find.byKey(const ValueKey('yonetici-kodu-kisa')), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('yayin-korumasi')));
    await t.pumpAndSettle();
    expect(s.yayinda, isTrue);
    expect(find.textContaining('3 gün sonra sayılır'), findsOneWidget);
  });

  testWidgets('bağlantı yokken "şikâyet yok" denmez', (t) async {
    final s = _Sahte()..bozuk = true;
    await ac(t, s);
    expect(find.text('Bakılacak şikâyet yok.'), findsNothing);
    expect(find.text('Liste alınamadı.'), findsWidgets);
    expect(find.byType(YuklenemediSatiri), findsOneWidget);
  });

  for (final d in Dil.values) {
    testWidgets('küçük ekran ve büyük yazıda taşmaz: ${d.name}', (t) async {
      t.view.physicalSize = const Size(320, 640);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      dilAyari.value = d;
      final s = _Sahte()..kodUzun = false;
      await ac(t, s, yazi: 2);
      expect(t.takeException(), isNull);
      await t.scrollUntilVisible(
        find.byKey(const ValueKey('sikayet-kalsin-not-7')),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(t.takeException(), isNull);
    });
  }

  test('sınır mesajları', () {
    expect(
      sinirMesaji(const SunucuHatasi(400, 'İlk gün sınırı doldu')),
      ceviri.yeniHesapSiniri,
    );
    expect(
      sinirMesaji(const SunucuHatasi(400, 'Bugün için şikâyet sınırı doldu')),
      ceviri.bugunlukSinirDoldu,
    );
    expect(sinirMesaji(const SunucuHatasi(503, 'yok')), isNull);
    expect(sinirMesaji(Exception('x')), isNull);
  });

  for (final d in Dil.values) {
    testWidgets('hata kayıtları görünür, büyük yazıda taşmaz: ${d.name}', (
      t,
    ) async {
      dilAyari.value = d;
      t.view.physicalSize = const Size(360, 780);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final s = _Sahte()
        ..hatalar = [
          {
            'tur': 'kapanış: donma',
            'mesaj': '',
            'yer': 'at com.mapbox.maps.CokUzunBirSinifAdi.cokUzunBirIslev',
            'surum': 'abc1234',
            'sistem': 'Android 16',
            'adet': 3,
            'son': '2027-01-01',
          },
        ];
      await ac(t, s, yazi: 2);
      await t.scrollUntilVisible(
        find.textContaining('3× kapanış'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('3× kapanış: donma'), findsOneWidget);
      expect(find.textContaining('abc1234 · Android 16'), findsOneWidget);
      expect(find.byKey(const ValueKey('hatalari-kopyala')), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  }
}
