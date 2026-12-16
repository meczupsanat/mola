import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/harita_devri.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('toplu taşıma adresi hedefi ve türü taşır', () {
    final u = disHaritaAdresi(const LatLng(37.0662, 37.3833), DisUlasim.toplu);
    expect(u.host, 'www.google.com');
    expect(u.queryParameters['destination'], '37.0662,37.3833');
    expect(u.queryParameters['travelmode'], 'transit');
    expect(
      disHaritaAdresi(
        const LatLng(0, 0),
        DisUlasim.araba,
      ).queryParameters['travelmode'],
      'driving',
    );
  });

  test('çizgiye uzaklık: üstündeki nokta 0, yandaki nokta metresi kadar', () {
    const a = LatLng(37.0, 37.0);
    const b = LatLng(37.0, 37.01); // ~888 m doğu
    expect(
      cizgiyeUzaklik(const LatLng(37.0, 37.005), [a, b]).metre,
      lessThan(1),
    );
    final yan = cizgiyeUzaklik(const LatLng(37.001, 37.005), [a, b]);
    expect(yan.metre, closeTo(111, 2));
    expect(yan.sira, closeTo(0.5, 0.01));
  });

  test('yol üstündekiler yolda karşılaşma sırasıyla döner', () {
    Mekan yer(String id) => pilotMekanlar.firstWhere((m) => m.id == id);
    final kale = yer('gaziantep-kalesi');
    final bedesten = yer('zincirli-bedesten');
    const bas = LatLng(37.0390, 37.3170);
    final sonuc = yolUstundekiler(
      [bas, bedesten.konum, kale.konum],
      pilotMekanlar,
      esikMetre: 20,
      haric: kale.id,
    );
    expect(sonuc.map((m) => m.id), contains('zincirli-bedesten'));
    expect(sonuc.map((m) => m.id), isNot(contains('gaziantep-kalesi')));
  });

  test('Android adresi telefona harita seçtirir, adı ve konumu taşır', () {
    final u = geoAdresi(const LatLng(37.0662, 37.3833), ad: 'Gaziantep (Kale)');
    expect(u.scheme, 'geo');
    expect(u.toString(), startsWith('geo:37.0662,37.3833?q='));
    expect(Uri.decodeComponent(u.query), contains('(Gaziantep Kale)'));
  });
}
