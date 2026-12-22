import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/oneri_oylama.dart';
import 'package:mola/servis/sunucu.dart';

const ayar = SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'acik');

void main() {
  testWidgets('yakındaki öneri listelenir, oy sunucuya gider', (t) async {
    final oylar = <Map<String, dynamic>>[];
    var oyum = null as int?;
    final s = Sunucu(
      ayar: ayar,
      istemci: MockClient((r) async {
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
        if (r.url.path.endsWith('oneri_oyla')) {
          final g = jsonDecode(r.body) as Map<String, dynamic>;
          oylar.add(g);
          oyum = g['p_deger'] as int;
          return http.Response('', 204);
        }
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {
                'id': 7,
                'ad': 'Eski Çeşme',
                'enlem': 41.01,
                'boylam': 28.97,
                'evet': oyum == 1 ? 3 : 2,
                'hayir': 0,
                'oyum': oyum,
                'benim': false,
              },
            ]),
          ),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      }),
    );
    await t.pumpWidget(
      MaterialApp(
        home: OneriOylamaEkrani(sunucu: s, konum: const LatLng(41.0, 28.97)),
      ),
    );
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await t.pump();
    expect(find.text('Eski Çeşme'), findsOneWidget);
    expect(find.text('Olmalı · 2'), findsOneWidget);

    await t.tap(find.text('Olmalı · 2'));
    await t.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await t.pump();
    expect(oylar.single, {'p_oneri': 7, 'p_deger': 1});
    expect(find.text('Olmalı · 3'), findsOneWidget);
  });
}
