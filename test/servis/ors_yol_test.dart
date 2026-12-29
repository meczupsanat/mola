import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/ors_yol.dart';
import 'package:mola/servis/yol_servisi.dart';

// Dört noktalı bir yol: ilk parça basamak, son parça Arnavut kaldırımı.
final _yanit = {
  'type': 'FeatureCollection',
  'features': [
    {
      'type': 'Feature',
      'geometry': {
        'type': 'LineString',
        'coordinates': [
          [28.9700, 41.0080],
          [28.9705, 41.0080],
          [28.9710, 41.0080],
          [28.9720, 41.0080],
        ],
      },
      'properties': {
        'summary': {'distance': 170.0, 'duration': 130.0},
        'segments': [
          {
            'steps': [
              {
                'distance': 40.0,
                'type': 11,
                'instruction': 'Doğuya yürüyün',
                'way_points': [0, 1],
              },
              {
                'distance': 130.0,
                'type': 1,
                'instruction': 'Sağa dönün',
                'way_points': [1, 3],
              },
              {
                'distance': 0.0,
                'type': 10,
                'instruction': 'Vardınız',
                'way_points': [3, 3],
              },
            ],
          },
        ],
        'extras': {
          'waytype': {
            'values': [
              [0, 1, 8],
              [1, 3, 3],
            ],
          },
          'surface': {
            'values': [
              [0, 2, 3],
              [2, 3, 5],
            ],
          },
        },
      },
    },
  ],
};

class _Mapbox extends YolServisi {
  int cagri = 0;
  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];
  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    cagri += 1;
    return Yol(noktalar: [a, b], metre: 100, saniye: 80);
  }
}

const _a = LatLng(41.0080, 28.9700);
const _b = LatLng(41.0080, 28.9720);

final _gecit = YolGecidi(
  adres: Uri.parse('https://ornek.supabase.co/functions/v1/yol'),
  basliklar: ({bool yenile = false}) async => {
    'Authorization': 'Bearer oturum',
  },
);

void main() {
  test('OpenRouteService yanıtından yol, adımlar ve zemin okunur', () {
    final yollar = orsYollariniOku(jsonEncode(_yanit));
    expect(yollar, hasLength(1));
    final y = yollar.single;
    expect(y.metre, 170);
    expect(y.noktalar, hasLength(4));
    expect(y.adimlar.map((a) => a.tur), ['depart', 'turn', 'arrive']);
    expect(y.adimlar[1].yon, 'right');
    expect(y.adimlar.last.varisMi, isTrue);
    final z = y.zemin!;
    expect(z.basamakMetre, greaterThan(30));
    expect(z.arnavutMetre, greaterThan(70));
    expect(z.temizMi, isFalse);
    expect(z.yazi, startsWith('Basamaklar var'));
    expect(z.yazi, contains('Arnavut kaldırımı'));
  });

  test('basamaksız seçiliyse tekerlekli sandalye profiliyle istenir', () async {
    final istenen = <String>[];
    final s = OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => true,
      istemci: MockClient((r) async {
        istenen.add((jsonDecode(r.body) as Map)['profil'] as String);
        expect(r.url.path, '/functions/v1/yol');
        expect(r.headers['Authorization'], 'Bearer oturum');
        return http.Response.bytes(utf8.encode(jsonEncode(_yanit)), 200);
      }),
    );
    final y = await s.yolBul(_a, _b, UlasimTuru.yuruyus);
    expect(istenen.single, 'wheelchair');
    expect(y!.zemin, isNotNull);
  });

  test('servis hata verirse ya da yürüyüş değilse Mapbox kullanılır', () async {
    final mapbox = _Mapbox();
    final s = OrsYolServisi(
      _gecit,
      ic: mapbox,
      basamaksiz: () => false,
      istemci: MockClient((r) async => http.Response('sınır doldu', 429)),
    );
    expect(await s.yolBul(_a, _b, UlasimTuru.yuruyus), isNotNull);
    expect(await s.yolBul(_a, _b, UlasimTuru.bisiklet), isNotNull);
    expect(mapbox.cagri, 2);
  });

  test('basamaksız yol bulunamazsa yedek yol işaretlenir', () async {
    final s = OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => true,
      istemci: MockClient((r) async => http.Response('sınır doldu', 429)),
    );
    final y = await s.yolBul(_a, _b, UlasimTuru.yuruyus);
    expect(y!.basamaksizDogrulanamadi, isTrue);
    // Yokuş eklense de işaret kaybolmaz.
    expect(y.yokusla(null).basamaksizDogrulanamadi, isTrue);
    final normal = OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => false,
      istemci: MockClient((r) async => http.Response('sınır doldu', 429)),
    );
    final n = await normal.yolBul(_a, _b, UlasimTuru.yuruyus);
    expect(n!.basamaksizDogrulanamadi, isFalse);
  });

  test('temiz yol tek cümleyle yazılır', () {
    expect(const YolZemini().yazi, 'Basamaksız, düzgün zeminli bir yol');
  });

  test('sunucuya ulaşılamazsa Mapbox yolu kullanılır, istek gitmez', () async {
    final mapbox = _Mapbox();
    final s = OrsYolServisi(
      YolGecidi(
        adres: Uri.parse('https://ornek.supabase.co/functions/v1/yol'),
        basliklar: ({bool yenile = false}) async => null,
      ),
      ic: mapbox,
      basamaksiz: () => false,
      istemci: MockClient((_) async => fail('istek gitmemeli')),
    );
    expect(await s.yolBul(_a, _b, UlasimTuru.yuruyus), isNotNull);
    expect(mapbox.cagri, 1);
  });

  test('oturumun süresi dolmuşsa bir kez yenilenip yeniden sorulur', () async {
    var yenilendi = 0;
    final s = OrsYolServisi(
      YolGecidi(
        adres: Uri.parse('https://ornek.supabase.co/functions/v1/yol'),
        basliklar: ({bool yenile = false}) async {
          if (yenile) yenilendi++;
          return {'Authorization': yenile ? 'Bearer yeni' : 'Bearer eski'};
        },
      ),
      ic: _Mapbox(),
      basamaksiz: () => false,
      istemci: MockClient((r) async {
        if (r.headers['Authorization'] == 'Bearer eski') {
          return http.Response('{}', 401);
        }
        return http.Response.bytes(utf8.encode(jsonEncode(_yanit)), 200);
      }),
    );
    final y = await s.yolBul(_a, _b, UlasimTuru.yuruyus);
    expect(yenilendi, 1);
    expect(y!.zemin, isNotNull);
  });
}
