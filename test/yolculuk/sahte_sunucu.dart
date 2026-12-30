// Yolculuk testleri için bellekte çalışan sahte Supabase: misafir hesap,
// puan, paylaşılan rotalar, birlikte yürüyüşler ve öneri kutusu.
// Bilinmeyen işlevlere boş cevap döner (gerçek sunucuda "değer yok").
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mola/servis/sunucu.dart';

class SahteSupabase {
  final cagrilar = <String>[];
  final rotalar = <Map<String, dynamic>>[];
  final yuruyusler = <Map<String, dynamic>>[];
  final oneriler = <Map<String, dynamic>>[];
  final notlar = <Map<String, dynamic>>[];
  final fotograflar = <Map<String, dynamic>>[];
  final puanlar = <String, int>{};
  final sarkilar = <Map<String, dynamic>>[];
  final yereller = <Map<String, dynamic>>[];
  final sesler = <Map<String, dynamic>>[];

  /// Bu ayın şarkısı; boşsa henüz seçilmemiş.
  final ayinSarkisi = <Map<String, dynamic>>[];

  /// Kâşif adları: 'tür:hedef' → ad.
  final kasifler = <String, String>{};

  /// Bu işlevler sunucuda henüz yok (404).
  final yok = <String>{};

  /// Bu işlevler sunucu hatası verir; '*' hepsi demektir.
  final bozuk = <String>{};
  var _sira = 0;

  int get puanToplami => puanlar.values.fold(0, (a, b) => a + b);

  Sunucu sunucu() => Sunucu(
    ayar: const SunucuAyari(
      adres: 'https://sahte.supabase.co',
      anahtar: 'acik',
    ),
    istemci: MockClient(_cevapla),
  );

  http.Response _json(Object? o) => http.Response.bytes(
    utf8.encode(jsonEncode(o)),
    200,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );

  Future<http.Response> _cevapla(http.Request r) async {
    final yol = r.url.path;
    if (yol.startsWith('/auth/v1/')) {
      return _json({
        'access_token': 'erisim',
        'refresh_token': 'yenile',
        'expires_in': 36000,
        'user': {'id': 'gezgin-1', 'is_anonymous': true},
      });
    }
    if (!yol.startsWith('/rest/v1/rpc/')) return http.Response('', 200);
    final islev = yol.substring('/rest/v1/rpc/'.length);
    cagrilar.add(islev);
    if (bozuk.contains('*') || bozuk.contains(islev)) {
      return http.Response('{"message":"yok"}', 503);
    }
    if (yok.contains(islev)) {
      return http.Response('{"code":"PGRST202"}', 404);
    }
    final g = r.body.isEmpty
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(jsonDecode(r.body) as Map);
    switch (islev) {
      case 'puan_ekle':
        final tur = '${g['p_tur']}';
        final anahtar = '$tur:${g['p_mekan_id'] ?? _sira++}';
        final puan = switch (tur) {
          'ugrama' => 50,
          'kesif' => 300,
          'damga_seti' => 200,
          'yuruyus' => ((g['p_metre'] as num?) ?? 0) ~/ 10,
          _ => (g['p_puan'] as num?)?.toInt() ?? 0,
        };
        puanlar.putIfAbsent(anahtar, () => puan);
        return _json(puanToplami);
      case 'puan_toplam':
      case 'puan_bakiye':
        return _json(puanToplami);
      case 'yonetici_mi':
        return _json(false);
      case 'rota_paylas':
        final id = 'rota-${rotalar.length + 1}';
        rotalar.add({
          'id': id,
          'sehir': g['p_sehir'],
          'ad': g['p_ad'],
          'duraklar': g['p_duraklar'],
          'oy': 0,
          'yuruyen': 0,
          'oyum': false,
          'benim': true,
        });
        return _json(id);
      case 'sehir_rotalari':
        return _json([
          for (final x in rotalar)
            if (x['sehir'] == g['p_sehir']) x,
        ]);
      case 'yuruyus_ac':
        yuruyusler.add({
          'id': yuruyusler.length + 1,
          'sehir': g['p_sehir'],
          'mekan_id': g['p_mekan_id'],
          'mekan_adi': g['p_mekan_adi'],
          'rota': g['p_rota'],
          'rota_adi': rotalar
              .where((x) => x['id'] == g['p_rota'])
              .map((x) => x['ad'])
              .firstOrNull,
          'zaman': g['p_zaman'],
          'olusturma': DateTime.now().toUtc().toIso8601String(),
          'not': g['p_not'] ?? '',
          'katilimci': 1,
          'katildim': true,
          'benim': true,
        });
        return http.Response('', 200);
      case 'sehir_yuruyusleri':
        return _json([
          for (final x in yuruyusler)
            if (x['sehir'] == g['p_sehir']) x,
        ]);
      case 'sehir_sarkilari_listesi':
        return _json(sarkilar);
      case 'sehrin_sarkisi':
        return _json(ayinSarkisi);
      case 'kasif_adi_yaz':
        for (final h in g['p_hedefler'] as List) {
          kasifler['${g['p_tur']}:$h'] = '${g['p_ad']}';
        }
        return http.Response('', 204);
      case 'kasif_adlari_getir':
        return _json([
          for (final h in g['p_hedefler'] as List)
            if (kasifler['${g['p_tur']}:$h'] case final ad?)
              {'hedef': h, 'ad': ad},
        ]);
      case 'yerel_yer_oner':
        return _json(7);
      case 'sehir_yerel_yerleri':
        return _json(yereller);
      case 'oneri_yaz':
        final id = oneriler.length + 1;
        oneriler.add({
          'id': id,
          'baslik': g['p_baslik'],
          'aciklama': g['p_aciklama'],
          'durum': 'oylamada',
          'oylama_bitis': DateTime.utc(2027, 2, 8).toIso8601String(),
          'evet': 0,
          'hayir': 0,
          'esik': 50,
          'oyum': 0,
          'benim': true,
        });
        return _json(id);
      case 'oneri_kutusu':
        return _json(oneriler);
      case 'anlik_not_yaz':
        final id = notlar.length + 1;
        notlar.insert(0, {
          'id': id,
          'sehir': g['p_sehir'],
          'yer_adi': g['p_yer'],
          'enlem': g['p_enlem'],
          'boylam': g['p_boylam'],
          'metin': g['p_metin'],
          'olusturma': DateTime.now().toUtc().toIso8601String(),
          'tesekkur': 0,
          'yanlis': 0,
          'benim': true,
        });
        return _json(id);
      case 'anlik_notlar':
        return _json([
          for (final x in notlar)
            if (x['sehir'] == g['p_sehir']) x,
        ]);
      case 'sehir_fotograflari':
        final istenen = (g['p_mekanlar'] as List).toSet();
        return _json([
          for (final f in fotograflar)
            if (istenen.contains(f['mekan_id'])) f,
        ]);
      case 'sehir_sesleri':
        final istenen = (g['p_mekanlar'] as List).toSet();
        return _json([
          for (final s in sesler)
            if (istenen.contains(s['mekan_id'])) s,
        ]);
      case 'anlik_not_tepki':
        return _json(true);
      default:
        return http.Response('', 200);
    }
  }
}
