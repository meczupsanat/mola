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
    Uri? giden;
    final servis = MapboxYolServisi(
      'anahtar',
      istemci: MockClient((r) async {
        giden = r.url;
        return http.Response('{"features":[]}', 200);
      }),
    );
    await servis.adresAra('Zeugma', yakin: const LatLng(37.06, 37.38));
    expect(giden!.path, '/search/geocode/v6/forward');
    expect(giden!.queryParameters['proximity'], '37.38,37.06');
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
}
