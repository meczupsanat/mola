import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/ziyaret_sayaci.dart';
import 'package:mola/ekran/bugun_buradaydilar.dart';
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
    'aynı gün aynı yer bir kez bildirilir; sayı önbellekten gelir',
    () async {
      final rpc = <String>[];
      final s = Sunucu(
        ayar: ayar,
        istemci: MockClient((r) async {
          if (r.url.path == '/auth/v1/signup') {
            return http.Response(jsonEncode(oturum()), 200);
          }
          rpc.add('${r.url.pathSegments.last} ${r.body}');
          if (r.url.path.endsWith('ziyaret_et')) return http.Response('', 204);
          return http.Response('4', 200);
        }),
      );
      final z = ZiyaretSayaci(s);
      final t = DateTime(2026, 12, 22, 12);
      z.ugradi('ayasofya', t);
      z.ugradi('ayasofya', t.add(const Duration(minutes: 5)));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(rpc.where((x) => x.startsWith('ziyaret_et')).length, 1);
      expect(rpc.first, contains('"p_mekan_id":"ayasofya"'));

      expect(await z.bugun('ayasofya', t), 4);
      expect(await z.bugun('ayasofya', t.add(const Duration(minutes: 1))), 4);
      expect(rpc.where((x) => x.startsWith('bugun_buradaydilar')).length, 1);

      // Ertesi gün yeniden bildirilir.
      z.ugradi('ayasofya', t.add(const Duration(days: 1)));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(rpc.where((x) => x.startsWith('ziyaret_et')).length, 2);
    },
  );

  test('internet yoksa sayı 0, hata fırlatmaz', () async {
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((_) async => throw http.ClientException('yok')),
    );
    final z = ZiyaretSayaci(s);
    z.ugradi('ayasofya', DateTime(2026, 12, 22));
    expect(await z.bugun('ayasofya', DateTime(2026, 12, 22)), 0);
  });

  for (final (cevap, gorunur) in [('4', true), ('0', false)]) {
    testWidgets('sayı $cevap iken yazı ${gorunur ? 'görünür' : 'görünmez'}', (
      t,
    ) async {
      final s = Sunucu(
        ayar: ayar,
        istemci: MockClient((r) async {
          if (r.url.path == '/auth/v1/signup') {
            return http.Response(jsonEncode(oturum()), 200);
          }
          return http.Response(cevap, 200);
        }),
      );
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BugunBuradaydilar(
              mekanId: 'ayasofya',
              sayac: ZiyaretSayaci(s),
            ),
          ),
        ),
      );
      await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await t.pump();
      expect(
        find.text('Bugün 4 kişi buradaydı'),
        gorunur ? findsOneWidget : findsNothing,
      );
    });
  }
}
