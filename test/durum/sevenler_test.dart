import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/sevenler.dart';
import 'package:mola/ekran/kac_kisi_sevdi.dart';
import 'package:mola/ekran/kvkk.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:shared_preferences/shared_preferences.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

/// Kalpleri tutan küçük sahte sunucu; [baska] öbür kişilerin kalbidir.
class SahteSunucu {
  SahteSunucu({this.baska = 0});

  final int baska;
  final Set<String> benim = {};
  final List<String> cagrilar = [];
  bool internetVar = true;
  int? hata;

  late final sunucu = Sunucu(
    ayar: ayar,
    istemci: MockClient((r) async {
      if (!internetVar) throw http.ClientException('yok');
      if (r.url.path == '/auth/v1/signup') {
        return http.Response(
          jsonEncode({
            'access_token': 'e1',
            'refresh_token': 'y1',
            'expires_in': 3600,
            'user': {'id': 'k1', 'is_anonymous': true},
          }),
          200,
        );
      }
      final j = jsonDecode(r.body) as Map;
      final id = j['p_mekan_id'] as String;
      cagrilar.add('${r.url.pathSegments.last}:$id:${j['p_sev']}');
      if (hata case final h?) return http.Response('{"message":"x"}', h);
      if (j['p_sev'] case final bool sev) {
        sev ? benim.add(id) : benim.remove(id);
      }
      return http.Response('${baska + (benim.contains(id) ? 1 : 0)}', 200);
    }),
  );
}

Future<void> bekle() => Future<void>.delayed(const Duration(milliseconds: 40));

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() {
    sevgiDeposu = null;
    dilAyari.value = Dil.tr;
  });

  test('kalbe dokununca gider, geri alınca silinir', () async {
    final s = SahteSunucu(baska: 4);
    final d = sevgiDeposu = SevgiDeposu(s.sunucu);
    final l = Listelerim();
    expect(await d.sayi('ayasofya'), 4);
    l.favoriDegistir('ayasofya');
    expect(await d.sayi('ayasofya'), 5);
    await bekle();
    expect(s.benim, {'ayasofya'});
    l.favoriDegistir('ayasofya');
    await bekle();
    expect(s.benim, isEmpty);
    expect(await d.sayi('ayasofya'), 4);
  });

  test('internet yoksa sırada bekler, açılışta son hâli gider', () async {
    final s = SahteSunucu()..internetVar = false;
    final d = SevgiDeposu(s.sunucu)
      ..degistir('a', true)
      ..degistir('b', true)
      ..degistir('b', false);
    await bekle();
    expect(await d.sayi('a'), 0);
    s.internetVar = true;
    // Uygulama yeniden açıldı.
    await SevgiDeposu(s.sunucu).yukle();
    expect(s.benim, {'a'});
    expect(s.cagrilar, ['yeri_sev:a:true', 'yeri_sev:b:false']);
    s.cagrilar.clear();
    await SevgiDeposu(s.sunucu).yukle();
    expect(s.cagrilar, isEmpty);
  });

  test('sunucunun reddettiği kayıt sırayı tıkamaz', () async {
    final s = SahteSunucu()..hata = 400;
    final d = SevgiDeposu(s.sunucu)..degistir('a', true);
    await bekle();
    s
      ..hata = null
      ..cagrilar.clear();
    d.degistir('b', true);
    await bekle();
    expect(s.cagrilar, ['yeri_sev:b:true']);
  });

  test('eskiden sevilen yerler gönderilmez', () async {
    final s = SahteSunucu();
    sevgiDeposu = SevgiDeposu(s.sunucu);
    await sevgiDeposu!.yukle();
    expect(s.cagrilar, isEmpty);
  });

  test(
    '"Verilerimi sil"den sonra bekleyen kalp yeni hesaba yazılmaz',
    () async {
      final s = SahteSunucu()..internetVar = false;
      final d = SevgiDeposu(s.sunucu)..degistir('a', true);
      await bekle();
      await d.temizle();
      s.internetVar = true;
      await SevgiDeposu(s.sunucu).yukle();
      expect(s.cagrilar, isEmpty);
    },
  );

  testWidgets('sayı yer sayfasında görünür, sıfırsa hiç yer kaplamaz', (
    t,
  ) async {
    final s = SahteSunucu();
    final d = SevgiDeposu(s.sunucu);
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: KacKisiSevdi(mekanId: 'a', depo: d),
        ),
      ),
    );
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('kac-kisi-sevdi')), findsNothing);
    d.degistir('a', true);
    await t.pumpAndSettle();
    expect(find.text('1 kişi sevdi'), findsOneWidget);
    d.degistir('a', false);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('kac-kisi-sevdi')), findsNothing);
  });

  test('gizlilik metni kalbin sunucuya yazıldığını söyler', () {
    String metin() => KvkkEkrani.bolumler.map((b) => b.$2).join('\n');
    expect(metin(), contains('Kalbe dokunduğun yer adsız hesabınla sunucuya'));
    dilAyari.value = Dil.en;
    expect(metin(), contains('When you tap the heart'));
    dilAyari.value = Dil.ar;
    expect(metin(), contains('عندما تلمس القلب'));
  });

  test('sunucu kimin sevdiğini döndürmez, tablo doğrudan okunamaz', () {
    final sql = File('supabase/migrations/20261231170000_yer_sevenleri.sql')
        .readAsStringSync();
    expect(sql, contains('revoke all on public.yer_sevenleri from anon, auth'));
    expect(sql, isNot(contains('returns table')));
  });
}
