import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mola/durum/puan_esitleyici.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/servis/sunucu.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

/// Supabase'i taklit eder: misafir hesap verir, puan_ekle çağrılarını
/// kaydeder. [acik] false iken internet yokmuş gibi davranır.
class SahteSunucu {
  bool acik = true;
  final List<Map<String, dynamic>> cagrilar = [];
  int toplam = 0;

  late final istemci = MockClient((r) async {
    if (!acik) throw http.ClientException('internet yok');
    if (r.url.path.startsWith('/auth/')) {
      return http.Response(
        jsonEncode({
          'access_token': 'e',
          'refresh_token': 'y',
          'expires_in': 3600,
          'user': {'id': 'k', 'is_anonymous': true},
        }),
        200,
      );
    }
    if (r.url.path.endsWith('/puan_toplam')) {
      return http.Response('$toplam', 200);
    }
    final j = jsonDecode(r.body) as Map<String, dynamic>;
    cagrilar.add(j);
    toplam += (j['p_puan'] as num?)?.toInt() ?? 1;
    return http.Response('$toplam', 200);
  });
}

void main() {
  test('ilk bağlantıda telefondaki toplam bir kez aktarılır', () async {
    final sahte = SahteSunucu();
    final puanlar = Puanlar()..kalkis(100);
    final depo = BellekEsitlemeDeposu();
    final e = PuanEsitleyici(
      sunucu: Sunucu(ayar: ayar, istemci: sahte.istemci),
      puanlar: puanlar,
      depo: depo,
    );
    await e.baslat();
    expect(sahte.cagrilar.single['p_tur'], 'aktarim');
    expect(sahte.cagrilar.single['p_puan'], 100);
    expect(e.sunucuToplami, 100);

    // Sonraki puanlar tek tek gider; aktarım tekrarlanmaz.
    puanlar.ugrama('Han', mekanId: 'han');
    await Future<void>.delayed(Duration.zero);
    await e.gonder();
    expect(sahte.cagrilar.map((c) => c['p_tur']), ['aktarim', 'ugrama']);
    expect(sahte.cagrilar.last['p_mekan_id'], 'han');
    e.dispose();
  });

  test('internet yokken olaylar bekler, kaybolmaz', () async {
    final sahte = SahteSunucu();
    final depo = BellekEsitlemeDeposu();
    final puanlar = Puanlar();
    final sunucu = Sunucu(ayar: ayar, istemci: sahte.istemci);
    final e = PuanEsitleyici(sunucu: sunucu, puanlar: puanlar, depo: depo);
    await e.baslat();
    sahte.acik = false;
    puanlar.kalkis(150);
    puanlar.kesif('Kale', 300, mekanId: 'kale');
    await Future<void>.delayed(Duration.zero);
    await e.gonder();
    expect(e.bekleyenSayisi, 2);
    e.dispose();

    // Uygulama yeniden açılınca sıradakiler gider.
    sahte.acik = true;
    final e2 = PuanEsitleyici(sunucu: sunucu, puanlar: Puanlar(), depo: depo);
    await e2.baslat();
    expect(sahte.cagrilar.map((c) => c['p_tur']), [
      'aktarim',
      'kalkis',
      'kesif',
    ]);
    expect(sahte.cagrilar[1]['p_puan'], 150);
    expect(sahte.cagrilar[2]['p_mekan_id'], 'kale');
    expect(e2.bekleyenSayisi, 0);
    e2.dispose();
  });

  test('yürüyüş olayları birleşip toplu gider', () async {
    final sahte = SahteSunucu();
    final puanlar = Puanlar();
    final e = PuanEsitleyici(
      sunucu: Sunucu(ayar: ayar, istemci: sahte.istemci),
      puanlar: puanlar,
      yuruyusBekleme: const Duration(milliseconds: 10),
    );
    await e.baslat();
    puanlar.yuruyus(120);
    puanlar.yuruyus(80);
    puanlar.yuruyus(5); // 10 metreyi doldurmadı, olay yok
    expect(e.bekleyenSayisi, 1);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final y = sahte.cagrilar.where((c) => c['p_tur'] == 'yuruyus').single;
    expect(y['p_metre'], 200);
    e.dispose();
  });
}
