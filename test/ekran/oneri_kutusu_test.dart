import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/oneri_kutusu.dart';
import 'package:mola/servis/sunucu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('öneriler oylanır, benzer öneri yazarken çıkar', (tester) async {
    final oylar = <Map<String, dynamic>>[];
    final sunucu = Sunucu(
      ayar: const SunucuAyari(adres: 'https://ornek.supabase.co', anahtar: 'a'),
      istemci: MockClient((r) async {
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
        if (r.url.path.endsWith('/oneri_kutusu')) {
          return http.Response.bytes(
            utf8.encode(
              jsonEncode([
                {
                  'id': 1,
                  'baslik': 'Haritada bisiklet yolları',
                  'aciklama': '',
                  'durum': 'oylamada',
                  'oylama_bitis': '2027-01-20T00:00:00Z',
                  'evet': 10,
                  'hayir': 2,
                  'esik': 50,
                  'oyum': null,
                  'benim': false,
                },
                {
                  'id': 2,
                  'baslik': 'Gece modu',
                  'aciklama': '',
                  'durum': 'yapildi',
                  'oylama_bitis': '2026-12-01T00:00:00Z',
                  'evet': 80,
                  'hayir': 5,
                  'esik': 50,
                  'oyum': 1,
                  'benim': false,
                  'karar_notu': 'Ocak sürümünde geldi.',
                },
              ]),
            ),
            200,
          );
        }
        if (r.url.path.endsWith('/oneri_kutusu_oyla')) {
          oylar.add(jsonDecode(r.body) as Map<String, dynamic>);
          return http.Response('null', 200);
        }
        return http.Response('null', 200);
      }),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: OneriKutusuEkrani(
          sunucu: sunucu,
          saat: () => DateTime.utc(2027, 1, 10),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Haritada bisiklet yolları'), findsOneWidget);
    expect(
      find.text('12 oy · en az 50 gerekli · 10 gün kaldı'),
      findsOneWidget,
    );
    expect(find.text('Yapıldı'), findsOneWidget);
    expect(find.text('MOLA ekibi: Ocak sürümünde geldi.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('oneri-evet-1')));
    await tester.pumpAndSettle();
    expect(oylar.single, {'p_id': 1, 'p_deger': 1});
    expect(find.text('Evet · 11'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('oneri-yaz')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('oneri-baslik')),
      'Bisiklet yolları gösterilsin',
    );
    await tester.pump();
    expect(find.text('Bunu mu demek istedin?'), findsOneWidget);
  });
}
