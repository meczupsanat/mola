import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/ors_yol.dart';
import 'package:mola/servis/vapur_hatlari.dart';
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
    expect(z.merdiven, 1);
    expect(z.ilkMerdiven, 0);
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

  test(
    'servis hata verirse yürüyüşte ve bisiklette Mapbox kullanılır',
    () async {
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
    },
  );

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

  /// Son parçası vapurla geçilen yol; [vapur] yanlışsa aynı yol karadan.
  Map<String, Object?> vapurluYol({bool vapur = true}) => {
    'geometry': {
      'coordinates': [
        [28.9700, 41.0080],
        [28.9705, 41.0080],
        [28.9710, 41.0080],
        [29.0200, 40.9950],
        [29.0205, 40.9950],
      ],
    },
    'properties': {
      'summary': {'distance': 4570.0, 'duration': 3290.0},
      'segments': [
        {
          'steps': [
            {
              'distance': 85.0,
              'duration': 61.0,
              'type': 11,
              'instruction': 'Doğuya yürüyün',
              'way_points': [0, 2],
            },
            {
              'distance': 4400.0,
              'duration': 3168.0,
              'type': 1,
              'name': 'Kadıköy - Eminönü',
              'instruction': 'Kadıköy - Eminönü tarafına doğru sağa dönün',
              'way_points': [2, 3],
            },
            {
              'distance': 85.0,
              'duration': 61.0,
              'type': 0,
              'name': '-',
              'instruction': 'Sola dönün',
              'way_points': [3, 4],
            },
            {
              'distance': 0.0,
              'type': 10,
              'instruction': 'Vardınız',
              'way_points': [4, 4],
            },
          ],
        },
      ],
      'extras': {
        'waytype': {
          'values': [
            [0, 2, 7],
            [2, 3, vapur ? 9 : 7],
            [3, 4, 7],
          ],
        },
      },
    },
  };

  test('vapurla geçilen parça ayrılır, "Vapura bin" denir ve süresi yürüme '
      'hızıyla sayılmaz', () {
    final y = orsYollariniOku(
      jsonEncode({
        'features': [vapurluYol()],
      }),
    ).single;
    final v = y.vapurlar.single;
    expect((v.ad, v.bas, v.son), ('Kadıköy - Eminönü', 2, 3));
    expect(v.metre, closeTo(4370, 100));
    expect(y.parcalar.map((p) => (p.noktalar.length, p.vapur)), [
      (3, false),
      (2, true),
      (2, false),
    ]);
    expect(y.adimlar.map((a) => a.vapurMu), [false, true, false, false]);
    expect(y.adimlar[1].komut, 'Kadıköy - Eminönü vapuruna bin');
    // 4,4 km saatte 15 km ile 18 dakika, üstüne 2 dakika yürüyüş.
    expect(y.saniye / 60, closeTo(19.6, 0.5));
  });

  test('karadan yol varsa vapurlu yol gösterilmez, yoksa kalır', () async {
    Future<List<Yol>> sor(List<bool> vapurlular) => OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => false,
      istemci: MockClient(
        (r) async => http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'features': [for (final v in vapurlular) vapurluYol(vapur: v)],
            }),
          ),
          200,
        ),
      ),
    ).yollarBul(_a, _b, UlasimTuru.yuruyus);
    final karma = await sor([true, false, true]);
    expect(karma.single.vapurlar, isEmpty);
    expect(karma.single.parcalar.single.noktalar, hasLength(5));
    expect(await sor([true, true]), hasLength(2));
  });

  test('servisin ilk yoldan kopyaladığı bilgi öteki yola yazılmaz', () {
    final ilk = (_yanit['features']! as List).first as Map;
    Map<String, Object?> oteki(List<List<double>> k, {String ad = '-'}) => {
      'geometry': {'coordinates': k},
      'properties': {
        'summary': {'distance': 900.0, 'duration': 700.0},
        'segments': [
          {
            'steps': [
              {
                'distance': 900.0,
                'type': 11,
                'name': ad,
                'instruction': 'Yürüyün',
                'way_points': [0, k.length - 1],
              },
            ],
          },
        ],
        'extras': (ilk['properties'] as Map)['extras'],
      },
    };
    const kisa = [
      [28.9700, 41.0080],
      [28.9705, 41.0085],
      [28.9710, 41.0085],
      [28.9715, 41.0085],
      [28.9720, 41.0080],
    ];
    const uzun = [
      [28.9700, 41.0080],
      [28.9900, 41.0080],
      [28.9720, 41.0080],
    ];
    List<Yol> oku(Object? y) => orsYollariniOku(
      jsonEncode({
        'features': [ilk, y],
      }),
    );
    final yollar = oku(oteki(kisa));
    expect(yollar, hasLength(2));
    expect(yollar[0].zemin, isNotNull);
    expect(yollar[1].zemin, isNull);
    // Denizden geçtiği belli olan ya da vapur hattı adı taşıyan yol elenir.
    expect(oku(oteki(uzun)), hasLength(1));
    expect(oku(oteki(kisa, ad: 'Sirkeci - Harem')), hasLength(1));
    // İlk yol vapurluysa türü bilinmeyen yol karadan sayılmaz.
    final vapurlu = vapurluYol();
    final kopya = oteki(kisa);
    (kopya['properties']! as Map)['extras'] =
        (vapurlu['properties']! as Map)['extras'];
    final v = vapursuzlariSec(
      orsYollariniOku(
        jsonEncode({
          'features': [vapurlu, kopya],
        }),
      ),
    );
    expect(v.single.vapurlar, hasLength(1));
  });

  test('yokuş yolun kendi yüksekliğinden okunur; yükseklik yoksa boştur', () {
    final y = vapurluYol(vapur: false);
    expect(
      orsYollariniOku(
        jsonEncode({
          'features': [y],
        }),
      ).single.yokus,
      isNull,
    );
    final k = (y['geometry']! as Map)['coordinates'] as List;
    for (final (i, x) in k.indexed) {
      (x as List).add([5.0, 5.0, 5.0, 65.0, 65.0][i]);
    }
    final o = orsYollariniOku(
      jsonEncode({
        'features': [y],
      }),
    ).single;
    expect(o.noktalar, hasLength(5));
    expect(o.yokus!.tirmanis, closeTo(60, 2));
  });

  test('Boğaz iki yakayı ayırır', () {
    const bati = {
      'Yenikapı': LatLng(41.0045, 28.95),
      'Beşiktaş': LatLng(41.0409, 29.0076),
      'Sarıyer': LatLng(41.167, 29.050),
      'Silivri': LatLng(41.073, 28.246),
      'Tekirdağ': LatLng(40.978, 27.511),
      'Gelibolu': LatLng(40.411, 26.670),
      'Edirne': LatLng(41.677, 26.556),
    };
    const dogu = {
      'Üsküdar': LatLng(41.0279, 29.0155),
      'Kadıköy': LatLng(40.991, 29.025),
      'Beykoz': LatLng(41.134, 29.092),
      'Bursa': LatLng(40.183, 29.067),
      'Çanakkale': LatLng(40.146, 26.408),
      'Mersin': LatLng(36.795, 34.627),
      'Rumkale': LatLng(37.272, 37.838),
    };
    bati.forEach((ad, k) => expect(bogazinDogusunda(k), isFalse, reason: ad));
    dogu.forEach((ad, k) => expect(bogazinDogusunda(k), isTrue, reason: ad));
  });

  test('karşıya uzak yolda en az vapurlu yol önce gelir', () async {
    final istekler = <Map<String, Object?>>[];
    OrsYolServisi servis({bool kisaVar = true}) => OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => false,
      istemci: MockClient((r) async {
        final g = (jsonDecode(r.body) as Map).cast<String, Object?>();
        istekler.add(g);
        final k = (g['coordinates']! as List).cast<List>();
        if (g['vapursuz'] == true && !kisaVar) return http.Response('{}', 502);
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'features': [
                {
                  'geometry': {'coordinates': k},
                  'properties': {
                    'summary': {'distance': 1000.0, 'duration': 600.0},
                    'segments': [
                      {
                        'steps': [
                          {
                            'distance': 1000.0,
                            'duration': 600.0,
                            'type': 11,
                            'name': 'Yol',
                            'instruction': 'Git',
                            'way_points': [0, 1],
                          },
                        ],
                      },
                    ],
                    'extras': {
                      'waytype': {
                        'values': [
                          [0, 1, g['vapursuz'] == true ? 1 : 9],
                        ],
                      },
                    },
                  },
                },
              ],
            }),
          ),
          200,
        );
      }),
    );
    const yenikapi = LatLng(41.0045, 28.95), rumkale = LatLng(37.272, 37.838);
    final yollar = await servis().yollarBul(
      yenikapi,
      rumkale,
      UlasimTuru.bisiklet,
    );
    expect(yollar, hasLength(2));
    expect(yollar.first.vapurMetre, lessThan(2500));
    expect(yollar.last.vapurMetre, greaterThan(100000));
    expect(istekler.map((g) => g['profil']).toSet(), {'cycling-regular'});
    expect(istekler.where((g) => g['vapursuz'] == true), hasLength(2));
    // Bisiklette basamak ve zemin anlatılmaz.
    expect(yollar.every((y) => y.zemin == null), isTrue);
    // Scooter aynı yolu daha kısa sürede gider.
    final scooter = await servis().yollarBul(
      yenikapi,
      rumkale,
      UlasimTuru.scooter,
    );
    expect(scooter.first.saniye, lessThan(yollar.first.saniye));
    // Dönüşte iskeleler ters sırada.
    istekler.clear();
    await servis().yollarBul(rumkale, yenikapi, UlasimTuru.bisiklet);
    expect(
      istekler.any(
        (g) => ((g['coordinates']! as List).last as List).last == 41.0282,
      ),
      isTrue,
    );
    // Karadan parça bulunamazsa servisin kendi yolu kalır.
    expect(
      await servis(kisaVar: false)
          .yollarBul(yenikapi, rumkale, UlasimTuru.bisiklet),
      hasLength(1),
    );
    // Aynı yakada ek istek gitmez.
    istekler.clear();
    await servis().yollarBul(
      const LatLng(41.0279, 29.0155),
      rumkale,
      UlasimTuru.bisiklet,
    );
    expect(istekler, hasLength(1));
  });

  test('karşıya yürüyüşte aktarmasız hat adıyla yazar; servise vapurlu yol '
      'hiç sorulmaz', () async {
    final istekler = <Map<String, Object?>>[];
    OrsYolServisi servis({bool kara = true}) => OrsYolServisi(
      _gecit,
      ic: _Mapbox(),
      basamaksiz: () => false,
      istemci: MockClient((r) async {
        final g = (jsonDecode(r.body) as Map).cast<String, Object?>();
        istekler.add(g);
        final vapursuz = g['vapursuz'] == true;
        if (vapursuz && !kara) return http.Response('{}', 502);
        Map<String, Object?> yol(List<List<int>> turler) => {
          'geometry': {
            'coordinates': [
              for (var i = 0; i < 5; i++)
                [
                  for (var k = 0; k < 2; k++)
                    ((g['coordinates']! as List)[0] as List)[k] as num,
                  i,
                ],
            ],
          },
          'properties': {
            'summary': {'distance': 800.0, 'duration': 600.0},
            'segments': [
              {
                'steps': [
                  for (final (i, ad) in [
                    'Yol',
                    'Uzun Boğaz Turu',
                    'Ara',
                    'Kadıköy - Eminönü',
                  ].indexed)
                    {
                      'distance': 200.0,
                      'duration': 150.0,
                      'type': i == 0 ? 11 : 6,
                      'name': ad,
                      'instruction': 'Git',
                      'way_points': [i, i + 1],
                    },
                  {
                    'distance': 0.0,
                    'type': 10,
                    'instruction': 'Vardınız',
                    'way_points': [4, 4],
                  },
                ],
              },
            ],
            'extras': {
              'waytype': {'values': turler},
            },
          },
        };
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'features': vapursuz
                  ? [
                      yol([
                        [0, 3, 1],
                        [3, 4, 8],
                      ]),
                    ]
                  : [
                      // İki vapur, sonra tek vapur.
                      yol([
                        [0, 1, 1],
                        [1, 2, 9],
                        [2, 3, 1],
                        [3, 4, 9],
                      ]),
                      yol([
                        [0, 1, 1],
                        [1, 2, 9],
                        [2, 4, 1],
                      ]),
                    ],
            }),
          ),
          200,
        );
      }),
    );
    const ayasofya = LatLng(41.00858, 28.98017);
    const camlica = LatLng(41.01624, 29.06394);
    final y = await servis().yollarBul(ayasofya, camlica, UlasimTuru.yuruyus);
    expect(istekler.every((g) => g['vapursuz'] == true), isTrue);
    expect(y.first.vapurlar.single.ad, 'Eminönü - Üsküdar');
    expect(y.every((e) => e.vapurlar.length == 1), isTrue);
    // 600 + 900 + 600 saniye; vapurun süresi hattın kendi süresidir.
    expect(y.first.saniye, 2100);
    expect(y.first.adimlar.map((a) => a.komut), [
      'Git',
      'Git',
      'Git',
      'Git',
      'Eminönü - Üsküdar vapuruna bin',
      "Üsküdar İskelesi'nde in, yola devam et",
      'Git',
      'Git',
      'Git',
      'Vardınız',
    ]);
    expect(y.first.yokus, isNotNull);
    expect(y.first.zemin!.merdiven, 2);
    expect(y.first.zemin!.ilkMerdiven, lessThan(800));
    expect(y.first.parcalar.map((p) => p.vapur), [false, true, false]);

    // Bisiklet ve scooter da aynı kuralla; vapur hızlanmaz.
    final b = await servis().yollarBul(ayasofya, camlica, UlasimTuru.bisiklet);
    final s = await servis().yollarBul(ayasofya, camlica, UlasimTuru.scooter);
    expect(b.single.vapurlar.single.ad, isNotEmpty);
    final vapur = b.single.vapurlar.single.saniye;
    expect(s.single.saniye, closeTo(1200 * 0.8 + vapur, 1));

    // Karadaki parça bulunamazsa servisin aktarmasız yolu kalır; gezi
    // turunun adı hat diye yazılmaz.
    final yedek = await servis(kara: false)
        .yollarBul(ayasofya, camlica, UlasimTuru.yuruyus);
    expect(yedek.single.vapurlar.single.ad, '');
  });
}
