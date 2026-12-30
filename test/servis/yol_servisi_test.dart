import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/yol_servisi.dart';

void main() {
  test('Mapbox adres yanıtı okunur', () {
    const govde = '''
{"features":[{"geometry":{"coordinates":[28.977,41.034]},
"properties":{"name":"İstiklal Caddesi","place_formatted":"Beyoğlu, İstanbul"}}]}''';
    final a = adresleriOku(govde);
    expect(a, hasLength(1));
    expect(a.first.ad, 'İstiklal Caddesi');
    expect(a.first.ayrinti, 'Beyoğlu, İstanbul');
    expect(a.first.konum, const LatLng(41.034, 28.977));
  });

  test('Mapbox yol yanıtı okunur; bozuk yanıt boş döner', () {
    const govde = '''
{"routes":[{"distance":1234.5,"duration":900,
"geometry":{"coordinates":[[37.38,37.06],[37.39,37.07]]}}]}''';
    final y = yoluOku(govde)!;
    expect(y.noktalar, hasLength(2));
    expect(y.metre, 1234.5);
    expect(y.dakika, 15);
    expect(yoluOku('{"routes":[]}'), isNull);
    expect(adresleriOku('{}'), isEmpty);
  });

  test('istek doğru adrese gider; hata olursa boş döner', () async {
    final gidenler = <Uri>[];
    final servis = MapboxYolServisi(
      'anahtar',
      istemci: MockClient((r) async {
        gidenler.add(r.url);
        return http.Response('{"features":[]}', 200);
      }),
    );
    await servis.adresAra('Zeugma', yakin: const LatLng(37.06123, 37.37987));
    // Önce yerleri de bulan Search Box, boşsa adres araması.
    expect(gidenler.map((u) => u.path), [
      '/search/searchbox/v1/forward',
      '/search/geocode/v6/forward',
    ]);
    expect(gidenler.first.queryParameters['proximity'], '37.38,37.06');
    expect(await servis.adresAra('ab'), isEmpty);

    final bozuk = MapboxYolServisi(
      'anahtar',
      istemci: MockClient((r) async => http.Response('', 500)),
    );
    expect(
      await bozuk.yolBul(
        const LatLng(37.06, 37.38),
        const LatLng(37.07, 37.39),
        UlasimTuru.yuruyus,
      ),
      isNull,
    );
  });

  test('Search Box yer bulursa adres araması yapılmaz', () async {
    final gidenler = <String>[];
    final servis = MapboxYolServisi(
      'anahtar',
      istemci: MockClient((r) async {
        gidenler.add(r.url.path);
        // Türkçe harfler, yanıt karakter seti yazmasa da bozulmamalı.
        return http.Response.bytes(
          utf8.encode(
            '''
{"type":"FeatureCollection","features":[{"type":"Feature",
"geometry":{"type":"Point","coordinates":[28.64,41.02]},
"properties":{"name":"Büyükçekmece Otogarı","place_formatted":"Büyükçekmece, İstanbul"}}]}''',
          ),
          200,
        );
      }),
    );
    final a = await servis.adresAra('otogar', yakin: const LatLng(41.02, 28.6));
    expect(a.single.ad, 'Büyükçekmece Otogarı');
    expect(gidenler, ['/search/searchbox/v1/forward']);
  });
}
