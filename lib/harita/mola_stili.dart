/// MOLA'nın kendi harita görünümü.
///
/// Açık stil standardında (MapLibre/Mapbox GL stil şeması, sürüm 8)
/// yazılır; Mapbox'a özgü hiçbir özellik kullanılmaz: `slot`, ışık
/// ayarları, `emissive` ve `mapbox://` adresleri yok. Böylece aynı dosya
/// bugün Mapbox'ın telefondaki çiziciyle, geçiş gününde MapLibre ile
/// açılır (Müslüm, 23 Aralık 2026: "mapbox ile yaptığımız her şey daha
/// sonra kendi haritamızda geçebilecek şekilde olmalı").
///
/// Harita verisi OpenFreeMap'in OpenStreetMap karolarıdır (OpenMapTiles
/// şeması): ücretsiz, anahtarsız, ticari kullanıma açık.
///
/// Bu dosya Flutter'a bağlı değildir; `dart run tool/harita/stil_yaz.dart`
/// ile önizleme için JSON'a da yazılır.
library;

import 'dart:convert';

/// Haritanın günün saatine göre dört ışığı. [GunIsigi] ile aynı sıra.
enum MolaIsik { safak, gunduz, aksam, gece }

/// Bir ışığın renkleri.
class MolaPaleti {
  const MolaPaleti({
    required this.kara,
    required this.su,
    required this.suKiyi,
    required this.park,
    required this.orman,
    required this.mezarlik,
    required this.bina,
    required this.binaUst,
    required this.binaKenar,
    required this.araYol,
    required this.anaYol,
    required this.otoyol,
    required this.yolKenar,
    required this.yaya,
    required this.ray,
    required this.yazi,
    required this.yaziHale,
    required this.yerAdi,
    required this.suAdi,
    required this.altinBina,
    required this.binaOpaklik,
  });

  final String kara;
  final String su;
  final String suKiyi;
  final String park;
  final String orman;
  final String mezarlik;
  final String bina;
  final String binaUst;
  final String binaKenar;
  final String araYol;
  final String anaYol;
  final String otoyol;
  final String yolKenar;

  /// Yaya yolları, patikalar, merdivenler: haritanın en parlak çizgisi.
  final String yaya;
  final String ray;
  final String yazi;
  final String yaziHale;

  /// Şehir, semt ve mahalle adları.
  final String yerAdi;
  final String suAdi;

  /// MOLA yerlerinin binaları.
  final String altinBina;
  final double binaOpaklik;
}

/// Gece: uygulamanın gece mavisi ve parlak altını. Yaya yolları altın
/// ışık gibi; araç yolları lacivertte geri çekilir.
const _gece = MolaPaleti(
  kara: '#0A2438',
  su: '#020E19',
  suKiyi: '#CB8F40',
  park: '#0B3A33',
  orman: '#0A332E',
  mezarlik: '#0B2F2C',
  bina: '#10304A',
  binaUst: '#1B4766',
  binaKenar: '#163C58',
  araYol: '#1B3A58',
  anaYol: '#22406A',
  otoyol: '#2B3A6B',
  yolKenar: '#04182A',
  yaya: '#E6A24A',
  ray: '#3A5070',
  yazi: '#C9D6E3',
  yaziHale: '#03192A',
  yerAdi: '#F7E3A3',
  suAdi: '#5A86AC',
  altinBina: '#F0B055',
  binaOpaklik: 0.9,
);

/// Akşam: gece mavisine dönen mor tonlu alacakaranlık.
const _aksam = MolaPaleti(
  kara: '#22263F',
  su: '#0F1730',
  suKiyi: '#CB8F40',
  park: '#2A443F',
  orman: '#263E3A',
  mezarlik: '#283A3A',
  bina: '#2E3050',
  binaUst: '#45426A',
  binaKenar: '#383858',
  araYol: '#3E4062',
  anaYol: '#4C4B72',
  otoyol: '#5A4F78',
  yolKenar: '#1A1C32',
  yaya: '#F0B055',
  ray: '#56577A',
  yazi: '#EADBC8',
  yaziHale: '#1A1C32',
  yerAdi: '#F7E3A3',
  suAdi: '#7E95C2',
  altinBina: '#F0B055',
  binaOpaklik: 0.88,
);

/// Gündüz: eski bir şehir haritasının parşömen tonu; su sakin mavi,
/// yaya yolları bakır altını.
const _gunduz = MolaPaleti(
  kara: '#EFE6D2',
  su: '#A6CADB',
  suKiyi: '#C27A2C',
  park: '#CADDB5',
  orman: '#B7D19E',
  mezarlik: '#D3DDC2',
  bina: '#E0D3BA',
  binaUst: '#E9DEC8',
  binaKenar: '#CDBEA2',
  araYol: '#FFFFFF',
  anaYol: '#F7EBD2',
  otoyol: '#EBD6AA',
  yolKenar: '#D6C7AA',
  yaya: '#C27A2C',
  ray: '#B9AE98',
  yazi: '#3C3830',
  yaziHale: '#FBF5E8',
  yerAdi: '#03192A',
  suAdi: '#3D6E8C',
  altinBina: '#D9963A',
  binaOpaklik: 0.92,
);

/// Şafak: gündüzün pembe ve gri tonlu ilk ışığı.
const _safak = MolaPaleti(
  kara: '#E2D3CC',
  su: '#93B2C8',
  suKiyi: '#C27A2C',
  park: '#BACAAE',
  orman: '#A9BE9C',
  mezarlik: '#C6CEBA',
  bina: '#D3C1B8',
  binaUst: '#DECEC6',
  binaKenar: '#BFAAA0',
  araYol: '#F4EAE4',
  anaYol: '#EEDDD2',
  otoyol: '#E2C8B4',
  yolKenar: '#C4B0A6',
  yaya: '#C27A2C',
  ray: '#AE9F98',
  yazi: '#3D3236',
  yaziHale: '#F6EEEA',
  yerAdi: '#2A2140',
  suAdi: '#46708C',
  altinBina: '#D9963A',
  binaOpaklik: 0.92,
);

MolaPaleti molaPaleti(MolaIsik isik) => switch (isik) {
  MolaIsik.safak => _safak,
  MolaIsik.gunduz => _gunduz,
  MolaIsik.aksam => _aksam,
  MolaIsik.gece => _gece,
};

/// Harita verisinin adresi: OpenFreeMap'in dünya karoları.
const molaKaroAdresi = 'https://tiles.openfreemap.org/planet';
const molaYaziTipiAdresi =
    'https://tiles.openfreemap.org/fonts/{fontstack}/{range}.pbf';
const molaAtif =
    '<a href="https://openfreemap.org">OpenFreeMap</a> '
    '© <a href="https://www.openmaptiles.org/">OpenMapTiles</a> '
    '© <a href="https://www.openstreetmap.org/copyright">'
    'OpenStreetMap katkıcıları</a>';

/// Kaynak adı; uygulamanın katmanları da bu kaynaktan sorgular.
const molaKaynak = 'mola-osm';

/// 3B bina katmanı; altın boyama için bu katmandaki binalar sorgulanır.
const molaBinaKatmani = 'mola-binalar-3b';

/// Uygulamanın kendi katmanları (sis, çit, rota) bu katmanın altına
/// eklenir; yazılar onların üstünde kalır.
const molaIlkYaziKatmani = 'mola-yazi-su';

/// Yer adının dile göre seçimi: önce o dildeki ad, yoksa yerel ad.
List<Object> _ad(String dilKodu) => switch (dilKodu) {
  'en' => [
    'coalesce',
    ['get', 'name:en'],
    ['get', 'name_en'],
    ['get', 'name:latin'],
    ['get', 'name'],
  ],
  'ar' => [
    'coalesce',
    ['get', 'name:ar'],
    ['get', 'name'],
  ],
  _ => [
    'coalesce',
    ['get', 'name:tr'],
    ['get', 'name'],
  ],
};

List<Object> _yakinlikla(List<num> duraklar) => [
  'interpolate',
  ['exponential', 1.5],
  ['zoom'],
  ...duraklar,
];

List<Object> _sinifta(List<String> siniflar) => [
  'match',
  ['get', 'class'],
  siniflar,
  true,
  false,
];

/// MOLA stilinin tamamı. [dilKodu] yazıların dili: `tr`, `en`, `ar`.
Map<String, Object> molaStili(MolaIsik isik, {String dilKodu = 'tr'}) {
  final p = molaPaleti(isik);
  const yazi = ['Noto Sans Regular'];
  const kalin = ['Noto Sans Bold'];
  const egik = ['Noto Sans Italic'];
  final ad = _ad(dilKodu);

  Map<String, Object> yol(
    String id,
    List<String> siniflar,
    String renk,
    List<num> genislik, {
    int minzoom = 0,
    double opaklik = 1,
    bool kenar = false,
  }) => {
    'id': id,
    'type': 'line',
    'source': molaKaynak,
    'source-layer': 'transportation',
    'minzoom': minzoom,
    'filter': [
      'all',
      _sinifta(siniflar),
      [
        '!=',
        ['get', 'brunnel'],
        'tunnel',
      ],
      [
        '==',
        ['geometry-type'],
        'LineString',
      ],
    ],
    'layout': {'line-cap': 'round', 'line-join': 'round'},
    'paint': {
      'line-color': renk,
      'line-opacity': opaklik,
      'line-width': _yakinlikla([
        for (var i = 0; i < genislik.length; i++)
          i.isEven ? genislik[i] : genislik[i] + (kenar ? 1.6 : 0),
      ]),
    },
  };

  return {
    'version': 8,
    'name': 'MOLA ${isik.name}',
    'metadata': {'mola:isik': isik.name},
    'sources': {
      molaKaynak: {
        'type': 'vector',
        'url': molaKaroAdresi,
        'attribution': molaAtif,
      },
    },
    'glyphs': molaYaziTipiAdresi,
    'layers': [
      {
        'id': 'mola-kara',
        'type': 'background',
        'paint': {'background-color': p.kara},
      },
      {
        'id': 'mola-orman',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'landcover',
        'filter': _sinifta(['wood', 'forest']),
        'paint': {'fill-color': p.orman, 'fill-opacity': 0.8},
      },
      {
        'id': 'mola-cimen',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'landcover',
        'filter': _sinifta(['grass', 'farmland', 'wetland']),
        'paint': {'fill-color': p.park, 'fill-opacity': 0.55},
      },
      {
        'id': 'mola-mezarlik',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'landuse',
        'filter': _sinifta(['cemetery']),
        'paint': {'fill-color': p.mezarlik, 'fill-opacity': 0.8},
      },
      {
        'id': 'mola-park',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'park',
        'paint': {'fill-color': p.park, 'fill-opacity': 0.85},
      },
      {
        'id': 'mola-su',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'water',
        'filter': [
          '!=',
          ['get', 'brunnel'],
          'tunnel',
        ],
        'paint': {'fill-color': p.su},
      },
      // Kıyılar ince bir altın çizgiyle: şehir uzaktan da MOLA'nın
      // renginde okunur.
      {
        'id': 'mola-kiyi',
        'type': 'line',
        'source': molaKaynak,
        'source-layer': 'water',
        'filter': [
          '!=',
          ['get', 'brunnel'],
          'tunnel',
        ],
        'paint': {
          'line-color': p.suKiyi,
          'line-opacity': [
            'interpolate',
            ['linear'],
            ['zoom'],
            8,
            0.25,
            14,
            0.45,
          ],
          'line-width': _yakinlikla([8, 0.4, 16, 1.4]),
        },
      },
      {
        'id': 'mola-dere',
        'type': 'line',
        'source': molaKaynak,
        'source-layer': 'waterway',
        'minzoom': 11,
        'paint': {
          'line-color': p.su,
          'line-width': _yakinlikla([11, 0.6, 18, 4]),
        },
      },
      {
        'id': 'mola-bina-duz',
        'type': 'fill',
        'source': molaKaynak,
        'source-layer': 'building',
        'minzoom': 13,
        'maxzoom': 15,
        'paint': {
          'fill-color': p.bina,
          'fill-outline-color': p.binaKenar,
          'fill-opacity': [
            'interpolate',
            ['linear'],
            ['zoom'],
            13,
            0,
            14,
            0.8,
          ],
        },
      },
      // Araç yolları geri çekilir: ince, kenarsız, düşük karşıtlık.
      yol(
        'mola-yol-ara-kenar',
        ['minor', 'service'],
        p.yolKenar,
        [13, 0.5, 18, 9],
        minzoom: 13,
        kenar: true,
      ),
      yol(
        'mola-yol-ara',
        ['minor', 'service'],
        p.araYol,
        [13, 0.5, 18, 9],
        minzoom: 13,
      ),
      yol(
        'mola-yol-ana-kenar',
        ['primary', 'secondary', 'tertiary'],
        p.yolKenar,
        [9, 0.6, 18, 14],
        minzoom: 9,
        kenar: true,
      ),
      yol(
        'mola-yol-ana',
        ['primary', 'secondary', 'tertiary'],
        p.anaYol,
        [9, 0.6, 18, 14],
        minzoom: 9,
      ),
      yol(
        'mola-otoyol',
        ['motorway', 'trunk'],
        p.otoyol,
        [6, 0.6, 18, 16],
        opaklik: 0.9,
      ),
      {
        'id': 'mola-ray',
        'type': 'line',
        'source': molaKaynak,
        'source-layer': 'transportation',
        'minzoom': 12,
        'filter': _sinifta(['rail', 'transit']),
        'paint': {
          'line-color': p.ray,
          'line-width': _yakinlikla([12, 0.6, 18, 2.4]),
          'line-dasharray': [3, 2],
        },
      },
      // Yürüyen öncelikli: yaya yolları, patikalar, yaya sokakları
      // haritanın en parlak çizgisi.
      {
        'id': 'mola-yaya',
        'type': 'line',
        'source': molaKaynak,
        'source-layer': 'transportation',
        'minzoom': 13,
        'filter': [
          'all',
          _sinifta(['path', 'pedestrian', 'track']),
          [
            '!=',
            ['get', 'subclass'],
            'steps',
          ],
        ],
        'layout': {'line-cap': 'round', 'line-join': 'round'},
        'paint': {
          'line-color': p.yaya,
          // Yaya sokakları belirgin; kaldırım ve patikalar daha soluk,
          // harita bir devre kartı gibi görünmesin.
          'line-opacity': [
            'interpolate',
            ['linear'],
            ['zoom'],
            13,
            [
              'match',
              ['get', 'class'],
              'pedestrian',
              0.5,
              0.2,
            ],
            16,
            [
              'match',
              ['get', 'class'],
              'pedestrian',
              0.95,
              0.55,
            ],
          ],
          'line-width': [
            'interpolate',
            ['exponential', 1.5],
            ['zoom'],
            13,
            [
              'match',
              ['get', 'class'],
              'pedestrian',
              1.2,
              0.5,
            ],
            18,
            [
              'match',
              ['get', 'class'],
              'pedestrian',
              7,
              3,
            ],
          ],
        },
      },
      {
        'id': 'mola-merdiven',
        'type': 'line',
        'source': molaKaynak,
        'source-layer': 'transportation',
        'minzoom': 15,
        'filter': [
          '==',
          ['get', 'subclass'],
          'steps',
        ],
        'paint': {
          'line-color': p.yaya,
          'line-opacity': 0.9,
          'line-width': _yakinlikla([15, 2, 18, 6]),
          'line-dasharray': [0.4, 0.4],
        },
      },
      // Kutu biçimli 3B binalar: OpenStreetMap'teki yükseklik ya da kat
      // sayısıyla yükselir.
      {
        'id': molaBinaKatmani,
        'type': 'fill-extrusion',
        'source': molaKaynak,
        'source-layer': 'building',
        'minzoom': 14.5,
        'filter': [
          '!=',
          ['get', 'hide_3d'],
          true,
        ],
        'paint': {
          'fill-extrusion-color': [
            'interpolate',
            ['linear'],
            [
              'coalesce',
              ['get', 'render_height'],
              6,
            ],
            0,
            p.bina,
            40,
            p.binaUst,
          ],
          'fill-extrusion-height': [
            'interpolate',
            ['linear'],
            ['zoom'],
            14.5,
            0,
            15.5,
            [
              'coalesce',
              ['get', 'render_height'],
              6,
            ],
          ],
          'fill-extrusion-base': [
            'coalesce',
            ['get', 'render_min_height'],
            0,
          ],
          'fill-extrusion-opacity': p.binaOpaklik,
          'fill-extrusion-vertical-gradient': true,
        },
      },
      {
        'id': molaIlkYaziKatmani,
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'water_name',
        'layout': {
          'text-field': ad,
          'text-font': egik,
          'text-size': 12,
          'text-letter-spacing': 0.1,
        },
        'paint': {
          'text-color': p.suAdi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1,
        },
      },
      {
        'id': 'mola-yazi-sokak',
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'transportation_name',
        'minzoom': 14,
        'layout': {
          'symbol-placement': 'line',
          'text-field': ad,
          'text-font': yazi,
          'text-size': _yakinlikla([14, 10, 18, 13]),
          'text-max-angle': 30,
        },
        'paint': {
          'text-color': p.yazi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1.2,
        },
      },
      // Durak adları: yalnız raylı sistem ve vapur; işletme adı yok.
      {
        'id': 'mola-yazi-durak',
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'poi',
        'minzoom': 14,
        'filter': _sinifta(['railway', 'ferry_terminal']),
        'layout': {
          'text-field': ad,
          'text-font': yazi,
          'text-size': 11,
          'text-max-width': 8,
        },
        'paint': {
          'text-color': p.yazi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1.2,
          'text-opacity': 0.85,
        },
      },
      {
        'id': 'mola-yazi-mahalle',
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'place',
        'minzoom': 12,
        'filter': _sinifta(['suburb', 'quarter', 'neighbourhood']),
        'layout': {
          'text-field': ad,
          'text-font': yazi,
          'text-size': _yakinlikla([12, 11, 16, 14]),
          // Büyük harfe çevirme Türkçe "i"yi "I" yapıyordu (FATIH); adlar
          // olduğu gibi, harf aralığıyla yazılır.
          'text-letter-spacing': 0.08,
          'text-max-width': 8,
        },
        'paint': {
          'text-color': p.yerAdi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1.2,
          'text-opacity': 0.75,
        },
      },
      {
        'id': 'mola-yazi-kasaba',
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'place',
        'filter': _sinifta(['town', 'village']),
        'layout': {
          'text-field': ad,
          'text-font': yazi,
          'text-size': _yakinlikla([8, 11, 14, 15]),
        },
        'paint': {
          'text-color': p.yerAdi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1.4,
        },
      },
      {
        'id': 'mola-yazi-sehir',
        'type': 'symbol',
        'source': molaKaynak,
        'source-layer': 'place',
        'maxzoom': 14,
        'filter': _sinifta(['city']),
        'layout': {
          'text-field': ad,
          'text-font': kalin,
          'text-size': _yakinlikla([4, 12, 12, 20]),
        },
        'paint': {
          'text-color': p.yerAdi,
          'text-halo-color': p.yaziHale,
          'text-halo-width': 1.6,
        },
      },
    ],
  };
}

/// [molaStili]'nin JSON metni.
String molaStiliJson(MolaIsik isik, {String dilKodu = 'tr'}) =>
    jsonEncode(molaStili(isik, dilKodu: dilKodu));

/// MOLA yerlerinin altın binaları için katman. Binaların şekli
/// [molaBinaKatmani]'ndan sorgulanıp [kaynak]'a GeoJSON olarak konur;
/// böylece hiçbir harita motoruna özgü "seçili bina" özelliği gerekmez.
Map<String, Object> altinBinaKatmani(MolaIsik isik, String kaynak) => {
  'id': 'mola-altin-bina',
  'type': 'fill-extrusion',
  'source': kaynak,
  'paint': {
    'fill-extrusion-color': molaPaleti(isik).altinBina,
    'fill-extrusion-height': [
      '+',
      [
        'coalesce',
        ['get', 'render_height'],
        6,
      ],
      0.4,
    ],
    'fill-extrusion-base': [
      'coalesce',
      ['get', 'render_min_height'],
      0,
    ],
    'fill-extrusion-opacity': 0.95,
    'fill-extrusion-vertical-gradient': true,
  },
};
