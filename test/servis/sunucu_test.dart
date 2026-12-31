import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mola/servis/sunucu.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

Map<String, dynamic> oturumCevabi(String erisim, {String id = 'k1'}) => {
  'access_token': erisim,
  'refresh_token': 'yenile-$erisim',
  'expires_in': 3600,
  'user': {'id': id, 'is_anonymous': true},
};

void main() {
  test('adres ve anahtar yoksa sunucu kapalı', () async {
    const kapali = SunucuAyari(adres: '', anahtar: '');
    final s = Sunucu(
      ayar: kapali,
      istemci: MockClient((_) async => fail('istek gitmemeli')),
    );
    expect(kapali.acik, isFalse);
    expect(await s.hazirla(), isFalse);
  });

  test('ilk açılışta misafir hesap kurar ve oturumu saklar', () async {
    final istekler = <http.Request>[];
    final depo = BellekOturumDeposu();
    final s = Sunucu(
      ayar: ayar,
      depo: depo,
      istemci: MockClient((r) async {
        istekler.add(r);
        return http.Response(jsonEncode(oturumCevabi('e1')), 200);
      }),
    );
    expect(await s.hazirla(), isTrue);
    expect(istekler.single.url.path, '/auth/v1/signup');
    expect(istekler.single.headers['apikey'], 'acik');
    expect(s.oturum!.kullaniciId, 'k1');
    expect(s.oturum!.misafir, isTrue);
    expect(depo.veri, contains('e1'));

    // Kayıtlı oturum varken yeniden hesap kurulmaz.
    final s2 = Sunucu(
      ayar: ayar,
      depo: depo,
      istemci: MockClient((_) async => fail('istek gitmemeli')),
    );
    expect(await s2.hazirla(), isTrue);
    expect(s2.oturum!.erisim, 'e1');
  });

  test('internet yoksa false döner, hata fırlatmaz', () async {
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((_) async => throw http.ClientException('yok')),
    );
    expect(await s.hazirla(), isFalse);
  });

  test('puan ekleme oturum anahtarıyla RPC çağırır', () async {
    late http.Request rpc;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
        if (r.url.path == '/auth/v1/signup') {
          return http.Response(jsonEncode(oturumCevabi('e1')), 200);
        }
        rpc = r;
        return http.Response('123', 200);
      }),
    );
    expect(await s.puanEkle('ugrama', mekanId: 'han'), 123);
    expect(rpc.url.path, '/rest/v1/rpc/puan_ekle');
    expect(rpc.headers['Authorization'], 'Bearer e1');
    expect(jsonDecode(rpc.body), {
      'p_tur': 'ugrama',
      'p_mekan_id': 'han',
      'p_metre': null,
      'p_puan': null,
    });
  });

  test('teşekkür sayıları yerlere göre okunur', () async {
    late http.Request rpc;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
        if (r.url.path == '/auth/v1/signup') {
          return http.Response(jsonEncode(oturumCevabi('e1')), 200);
        }
        rpc = r;
        return http.Response(
          jsonEncode([
            {'hedef': 'a.jpg', 'sayi': 3, 'benim': true},
            {'hedef': 'b.jpg', 'sayi': 0, 'benim': false},
          ]),
          200,
        );
      }),
    );
    final t = await s.tesekkurSayilari('foto', ['a.jpg', 'b.jpg']);
    expect(rpc.url.path, '/rest/v1/rpc/tesekkur_sayilari');
    expect(jsonDecode(rpc.body), {
      'p_tur': 'foto',
      'p_hedefler': ['a.jpg', 'b.jpg'],
    });
    expect(t['a.jpg'], (3, true));
    expect(t['b.jpg'], (0, false));
  });

  test('401 gelince oturumu yeniler ve yeniden dener', () async {
    final yollar = <String>[];
    var rpcSayisi = 0;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
        yollar.add(r.url.path);
        if (r.url.path == '/auth/v1/signup') {
          return http.Response(jsonEncode(oturumCevabi('e1')), 200);
        }
        if (r.url.path == '/auth/v1/token') {
          expect(r.url.queryParameters['grant_type'], 'refresh_token');
          expect(jsonDecode(r.body), {'refresh_token': 'yenile-e1'});
          return http.Response(jsonEncode(oturumCevabi('e2')), 200);
        }
        rpcSayisi++;
        if (rpcSayisi == 1) return http.Response('{}', 401);
        expect(r.headers['Authorization'], 'Bearer e2');
        return http.Response('7', 200);
      }),
    );
    expect(await s.toplam(), 7);
    expect(yollar, [
      '/auth/v1/signup',
      '/rest/v1/rpc/puan_toplam',
      '/auth/v1/token',
      '/rest/v1/rpc/puan_toplam',
    ]);
  });

  test('süresi dolmak üzere olan oturum önceden yenilenir', () async {
    var simdi = DateTime(2026, 12, 21, 12);
    final yollar = <String>[];
    final s = Sunucu(
      ayar: ayar,
      saat: () => simdi,
      istemci: MockClient((r) async {
        yollar.add(r.url.path);
        if (r.url.path.startsWith('/auth/')) {
          return http.Response(
            jsonEncode(oturumCevabi('e${yollar.length}')),
            200,
          );
        }
        return http.Response('0', 200);
      }),
    );
    await s.toplam();
    simdi = simdi.add(const Duration(minutes: 59, seconds: 30));
    await s.toplam();
    expect(yollar, [
      '/auth/v1/signup',
      '/rest/v1/rpc/puan_toplam',
      '/auth/v1/token',
      '/rest/v1/rpc/puan_toplam',
    ]);
  });

  test(
    'verilerimi sil: önce fotoğraflar, sonra kayıt; oturum kapanır',
    () async {
      final istekler = <String>[];
      final silinen = <Object?>[];
      final depo = BellekOturumDeposu();
      final s = Sunucu(
        ayar: ayar,
        depo: depo,
        istemci: MockClient((r) async {
          istekler.add('${r.method} ${r.url.path}');
          if (r.url.path == '/auth/v1/signup') {
            return http.Response(jsonEncode(oturumCevabi('e1')), 200);
          }
          if (r.url.path == '/rest/v1/rpc/bildirim_fotograflarim') {
            return http.Response(jsonEncode(['k1/a.jpg', 'k1/b.jpg']), 200);
          }
          if (r.url.path == '/rest/v1/rpc/ses_kayitlarim') {
            return http.Response(jsonEncode(['k1/s.m4a']), 200);
          }
          if (r.url.path.startsWith('/storage/')) {
            silinen.add(jsonDecode(r.body));
            return http.Response('[]', 200);
          }
          return http.Response('', 204);
        }),
      );
      await s.hazirla();
      await s.verilerimiSil();
      expect(istekler, [
        'POST /auth/v1/signup',
        'POST /rest/v1/rpc/iceriklerimi_kaldir',
        'POST /rest/v1/rpc/bildirim_fotograflarim',
        'DELETE /storage/v1/object/bildirim-fotograflari',
        'POST /rest/v1/rpc/ses_kayitlarim',
        'DELETE /storage/v1/object/yerel-sesler',
        'POST /rest/v1/rpc/sarki_kayitlarim',
        'POST /rest/v1/rpc/verilerimi_sil',
      ]);
      expect(silinen, [
        {
          'prefixes': ['k1/a.jpg', 'k1/b.jpg'],
        },
        {
          'prefixes': ['k1/s.m4a'],
        },
      ]);
      expect(s.girisli, isFalse);
      expect(await depo.oku(), isNull);
    },
  );

  test('hiç hesap açılmadıysa verilerimi sil istek göndermez', () async {
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((_) async => fail('istek gitmemeli')),
    );
    await s.verilerimiSil();
    expect(s.girisli, isFalse);
  });

  test('aynı anda gelen 401lerde oturum bir kez yenilenir, silinmez', () async {
    var yenileme = 0;
    final depo = BellekOturumDeposu();
    final s = Sunucu(
      ayar: ayar,
      depo: depo,
      istemci: MockClient((r) async {
        if (r.url.path == '/auth/v1/signup') {
          return http.Response(jsonEncode(oturumCevabi('e1')), 200);
        }
        if (r.url.path == '/auth/v1/token') {
          yenileme++;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          // İkinci bir yenileme eski anahtarla gelirse sunucu reddederdi.
          if (yenileme > 1) return http.Response('{}', 400);
          return http.Response(jsonEncode(oturumCevabi('e2')), 200);
        }
        if (r.headers['Authorization'] == 'Bearer e1') {
          return http.Response('{}', 401);
        }
        return http.Response('7', 200);
      }),
    );
    expect(await s.hazirla(), isTrue);
    final sonuc = await Future.wait([s.toplam(), s.toplam()]);
    expect(sonuc, [7, 7]);
    expect(yenileme, 1);
    expect(s.oturum!.erisim, 'e2');
    expect(depo.veri, contains('e2'));
  });

  test(
    'fotoAdresi 401 alınca oturumu yenileyip imzalı adresi döndürür',
    () async {
      final depo = BellekOturumDeposu();
      final s = Sunucu(
        ayar: ayar,
        depo: depo,
        istemci: MockClient((r) async {
          if (r.url.path == '/auth/v1/signup') {
            return http.Response(jsonEncode(oturumCevabi('e1')), 200);
          }
          if (r.url.path == '/auth/v1/token') {
            return http.Response(jsonEncode(oturumCevabi('e2')), 200);
          }
          if (r.url.path ==
              '/storage/v1/object/sign/bildirim-fotograflari/k1/a.jpg') {
            if (r.headers['Authorization'] == 'Bearer e1') {
              return http.Response('{}', 401);
            }
            if (r.headers['Authorization'] == 'Bearer e2') {
              return http.Response(
                jsonEncode({
                  'signedURL':
                      '/object/sign/bildirim-fotograflari/k1/a.jpg?token=ok',
                }),
                200,
              );
            }
          }
          return http.Response('{}', 404);
        }),
      );
      expect(await s.hazirla(), isTrue);
      final adres = await s.fotoAdresi('k1/a.jpg');
      expect(
        adres,
        'https://ornek.supabase.co/storage/v1/object/sign/bildirim-fotograflari/k1/a.jpg?token=ok',
      );
      expect(s.oturum!.erisim, 'e2');
    },
  );
}
