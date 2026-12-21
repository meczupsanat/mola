import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mola/durum/puan_esitleyici.dart';
import 'package:mola/durum/puanlar.dart';
import 'package:mola/ekran/puanlarim.dart';
import 'package:mola/servis/sunucu.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

/// Sunucu kuralları telefondan farklı sonuç verebilir (ör. günlük sınır);
/// bu sahte sunucu her çağrıda sabit [toplam] döner.
MockClient sahte({required bool acik, int toplam = 0}) => MockClient((r) async {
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
  return http.Response('$toplam', 200);
});

PuanEsitleyici esitleyici(Puanlar p, MockClient istemci) => PuanEsitleyici(
  sunucu: Sunucu(ayar: ayar, istemci: istemci),
  puanlar: p,
  depo: BellekEsitlemeDeposu(),
);

void main() {
  test('sunucu yoksa telefondaki toplam gösterilir, not görünmez', () {
    final p = Puanlar()..kalkis(100);
    expect(gosterilenToplam(p, null), 100);
    expect(kayitYazisi(null), isNull);
  });

  test('sunucu yanıt verince sunucudaki toplam gösterilir', () async {
    final p = Puanlar()..kalkis(100);
    final e = esitleyici(p, sahte(acik: true, toplam: 90));
    await e.baslat();
    expect(gosterilenToplam(p, e), 90);
    expect(kayitYazisi(e), contains('kayıtlı'));
  });

  test(
    'internet yokken telefondaki toplam ve bekleme notu gösterilir',
    () async {
      final p = Puanlar()..kalkis(100);
      final e = esitleyici(p, sahte(acik: false));
      await e.baslat();
      expect(gosterilenToplam(p, e), 100);
      expect(kayitYazisi(e), contains('İnternete bağlanınca'));
    },
  );

  testWidgets('Puanlarım sunucudaki toplamı ve notu gösterir', (t) async {
    final p = Puanlar()..kalkis(100);
    final e = esitleyici(p, sahte(acik: true, toplam: 150));
    await t.runAsync(e.baslat);
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PuanlarimSayfasi(puanlar: p, esitleyici: e),
        ),
      ),
    );
    final toplam = t.widget<Text>(find.byKey(const ValueKey('puan-toplami')));
    expect(toplam.data, '150');
    expect(find.byKey(const ValueKey('puan-kayit-durumu')), findsOneWidget);
  });
}
