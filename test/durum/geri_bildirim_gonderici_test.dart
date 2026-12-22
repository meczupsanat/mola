import 'dart:convert';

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
}
