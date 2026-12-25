import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/foto_servisi.dart';
import 'package:mola/veri/mekan_vikiveri.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> vikiveri(double enlem, double boylam, String dosya) => {
  'entities': {
    'Q1': {
      'claims': {
        'P625': [
          {
            'mainsnak': {
              'datavalue': {
                'value': {'latitude': enlem, 'longitude': boylam},
              },
            },
          },
        ],
        'P18': [
          {
            'mainsnak': {
              'datavalue': {'value': dosya},
            },
          },
        ],
      },
    },
  },
};

Map<String, dynamic> commons({
  String adres = 'https://upload.wikimedia.org/a/b/900px-Yapi.jpg',
  String? yazar = '<a href="//x">Ayşe &amp; Ali</a>',
  String? lisans = 'CC BY-SA 4.0',
}) => {
  'query': {
    'pages': {
      '12': {
        'imageinfo': [
          {
            'thumburl': adres,
            'extmetadata': {
              if (yazar != null) 'Artist': {'value': yazar},
              if (lisans != null) 'LicenseShortName': {'value': lisans},
            },
          },
        ],
      },
    },
  },
};

void main() {
  const konum = LatLng(40.9935646, 28.9237576);

  test('Vikiveri kaydı yakınsa fotoğraf dosyası alınır', () {
    expect(
      vikiveriDosyasi(vikiveri(40.9937, 28.9235, 'Yedikule.jpg'), konum),
      'Yedikule.jpg',
    );
  });

  test('Vikiveri kaydı başka bir yerdeyse fotoğraf kullanılmaz', () {
    expect(
      vikiveriDosyasi(vikiveri(41.0100, 28.9800, 'Baska.jpg'), konum),
      isNull,
    );
  });

  test('koordinatı olmayan kayıt güvenilmez sayılır', () {
    final j = vikiveri(0, 0, 'X.jpg');
    (j['entities']['Q1']['claims'] as Map).remove('P625');
    expect(vikiveriDosyasi(j, konum), isNull);
  });

  test('Commons cevabından yazar ve lisans okunur, HTML temizlenir', () {
    final f = commonsFotografi(commons(), 'Yapi.jpg')!;
    expect(f.yazar, 'Ayşe & Ali');
    expect(f.lisans, 'CC BY-SA 4.0');
    expect(f.kunye, 'Ayşe & Ali · CC BY-SA 4.0 · Wikimedia Commons');
  });

  test('lisansı ya da yazarı olmayan fotoğraf gösterilmez', () {
    expect(commonsFotografi(commons(lisans: null), 'Y.jpg'), isNull);
    expect(commonsFotografi(commons(yazar: null), 'Y.jpg'), isNull);
  });

  test('Wikimedia dışından gelen adres kabul edilmez', () {
    expect(
      commonsFotografi(commons(adres: 'https://kotu.example/x.jpg'), 'Y.jpg'),
      isNull,
    );
  });

  test('servis iki adımı birleştirir ve sonucu saklar', () async {
    SharedPreferences.setMockInitialValues({});
    final mekan = pilotMekanlar.firstWhere((m) => m.id == 'yedikule-hisari');
    var istek = 0;
    final istemci = MockClient((r) async {
      istek++;
      final govde = r.url.host == 'www.wikidata.org'
          ? vikiveri(40.9937, 28.9235, 'Yedikule.jpg')
          : commons();
      return http.Response.bytes(utf8.encode(jsonEncode(govde)), 200);
    });
    final servis = FotoServisi(
      istemci: istemci,
      kimlikler: {'yedikule-hisari': 'Q632795'},
    );
    final f = await servis.getir(mekan);
    expect(f?.dosya, 'Yedikule.jpg');
    expect(istek, 2);
    // Yeni bir servis telefondaki kayıttan okur, ağa çıkmaz.
    final ikinci = FotoServisi(
      istemci: istemci,
      kimlikler: {'yedikule-hisari': 'Q632795'},
    );
    expect((await ikinci.getir(mekan))?.dosya, 'Yedikule.jpg');
    expect(istek, 2);
  });

  test('çok istek (429) fotoğrafsız sayılmaz, sonra yeniden denenir', () async {
    SharedPreferences.setMockInitialValues({});
    final mekan = pilotMekanlar.firstWhere((m) => m.id == 'yedikule-hisari');
    var reddet = true;
    final istemci = MockClient((r) async {
      if (reddet) return http.Response('çok istek', 429);
      final govde = r.url.host == 'www.wikidata.org'
          ? vikiveri(40.9937, 28.9235, 'Yedikule.jpg')
          : commons();
      return http.Response.bytes(utf8.encode(jsonEncode(govde)), 200);
    });
    final servis = FotoServisi(
      istemci: istemci,
      kimlikler: {'yedikule-hisari': 'Q632795'},
    );
    expect(await servis.getir(mekan), isNull);
    reddet = false;
    expect((await servis.getir(mekan))?.dosya, 'Yedikule.jpg');
  });

  test('fotoğraf listesi yalnızca tarihî ve kültürel yerleri içerir', () {
    final yerler = {for (final m in pilotMekanlar) m.id: m};
    for (final e in mekanVikiveri.entries) {
      final m = yerler[e.key];
      expect(m, isNotNull, reason: '${e.key} pilot yerlerde yok');
      expect(m!.tur, isNot(MekanTuru.molaNoktasi), reason: e.key);
      expect(e.value, matches(RegExp(r'^Q\d+$')), reason: e.key);
    }
  });

  test('Commons thumb sunucusu kabul edilir, izleme parametreleri atılır', () {
    expect(
      wikimediaAdresi(
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e4/A.jpg/960px-A.jpg?utm_source=commons.wikimedia.org&utm_campaign=imageinfo',
      ),
      'https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e4/A.jpg/960px-A.jpg',
    );
    expect(
      wikimediaAdresi(
        'https://upload.wikimedia.org/wikipedia/commons/a/ab/A.jpg',
      ),
      'https://upload.wikimedia.org/wikipedia/commons/a/ab/A.jpg',
    );
    expect(wikimediaAdresi('https://ornek.com/A.jpg'), isNull);
    expect(wikimediaAdresi('http://upload.wikimedia.org/A.jpg'), isNull);
  });
}
