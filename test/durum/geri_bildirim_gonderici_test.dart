import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mola/durum/geri_bildirim_gonderici.dart';
import 'package:mola/durum/test_notlari.dart';
import 'package:mola/servis/sunucu.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

Map<String, dynamic> oturum() => {
  'access_token': 'e1',
  'refresh_token': 'y1',
  'expires_in': 3600,
  'user': {'id': 'k1', 'is_anonymous': true},
};

void main() {
  test(
    'eksik yer bildirimi sunucuya gider; internet yokken sırada bekler',
    () async {
      var internet = false;
      final govdeler = <Map<String, dynamic>>[];
      final s = Sunucu(
        ayar: ayar,
        istemci: MockClient((r) async {
          if (!internet) throw http.ClientException('yok');
          if (r.url.path == '/auth/v1/signup') {
            return http.Response(jsonEncode(oturum()), 200);
          }
          govdeler.add(jsonDecode(r.body) as Map<String, dynamic>);
          return http.Response('', 204);
        }),
      );
      final notlar = TestNotlari();
      final depo = BellekSiraDeposu();
      final g = GeriBildirimGonderici(sunucu: s, notlar: notlar, depo: depo);
      await g.baslat();

      notlar.bildir(
        GeriBildirimTuru.eksikYer,
        enlem: 41.0,
        boylam: 28.9,
        not: 'Burada eski bir çeşme var',
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(g.bekleyenSayisi, 1);
      expect(depo.veri, contains('eksikYer'));

      internet = true;
      await g.gonder();
      expect(g.bekleyenSayisi, 0);
      expect(govdeler.single['p_tur'], 'eksikYer');
      expect(govdeler.single['p_enlem'], 41.0);
      expect(govdeler.single['p_not'], 'Burada eski bir çeşme var');
    },
  );
  test('fotoğraflı bildirim: önce fotoğraflar kendi klasörüne yüklenir, '
      'sonra yollarıyla bildirim gider', () async {
    final yuklemeler = <String>[];
    Map<String, dynamic>? govde;
    var yuklemeHatasi = true;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
        if (r.url.path == '/auth/v1/signup') {
          return http.Response(jsonEncode(oturum()), 200);
        }
        if (r.url.path.startsWith('/storage/v1/object/')) {
          if (yuklemeHatasi) {
            yuklemeHatasi = false;
            throw http.ClientException('kesildi');
          }
          expect(r.headers['Content-Type'], 'image/jpeg');
          yuklemeler.add(r.url.path);
          return http.Response('{}', 200);
        }
        govde = jsonDecode(r.body) as Map<String, dynamic>;
        return http.Response('', 204);
      }),
    );
    final notlar = TestNotlari();
    final depo = BellekSiraDeposu();
    final g = GeriBildirimGonderici(sunucu: s, notlar: notlar, depo: depo);
    await g.baslat();

    notlar.bildir(
      GeriBildirimTuru.bilgiYanlis,
      mekanId: 'zeugma-antik-kenti',
      fotograflar: [
        Uint8List.fromList([1, 2]),
        Uint8List.fromList([3, 4]),
      ],
      fotoIzni: true,
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    // İlk yükleme internet kesilince yarıda kaldı; bildirim sırada.
    expect(g.bekleyenSayisi, 1);
    await g.gonder();
    expect(g.bekleyenSayisi, 0);
    expect(yuklemeler, hasLength(2));
    expect(
      yuklemeler.every(
        (y) => y.startsWith('/storage/v1/object/bildirim-fotograflari/k1/'),
      ),
      isTrue,
    );
    final yollar = (govde!['p_fotograflar'] as List).cast<String>();
    expect(yollar, hasLength(2));
    expect(yollar.every((y) => y.startsWith('k1/')), isTrue);
    expect(govde!['p_foto_izni'], isTrue);
    // Telefondaki not listesine fotoğraf yazılmaz.
    expect(notlar.bildirimler.single.json.containsKey('fotolar'), isFalse);
  });

  test('sunucu fotoğrafı almazsa bildirimin kendisi yine gider', () async {
    Map<String, dynamic>? govde;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
        if (r.url.path.startsWith('/auth/v1/')) {
          return http.Response(jsonEncode(oturum()), 200);
        }
        if (r.url.path.startsWith('/storage/v1/object/')) {
          return http.Response('{"statusCode":"403"}', 400);
        }
        govde = jsonDecode(r.body) as Map<String, dynamic>;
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
      GeriBildirimTuru.bilgiYanlis,
      not: 'Merdiven çökmüş, tehlikeli',
      fotograflar: [
        Uint8List.fromList([1, 2]),
      ],
      fotoIzni: true,
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(govde?['p_not'], 'Merdiven çökmüş, tehlikeli');
    expect(govde?.containsKey('p_fotograflar'), isFalse);
    expect(g.bekleyenSayisi, 0);
  });
}
