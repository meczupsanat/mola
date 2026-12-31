import 'dart:math' as math;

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
    expect(sonuc.map((y) => y.mekan.id), contains('zincirli-bedesten'));
    expect(sonuc.map((y) => y.mekan.id), isNot(contains('gaziantep-kalesi')));
  });

  test('yalnız yolun 200 metre yakınındaki yer yolda sayılır', () {
    final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
    // Kalenin kuzeyinden doğu-batı geçen, verilen uzaklıktaki yol.
    List<LatLng> yol(double metre) => [
      for (final d in [-0.01, 0.0, 0.01])
        LatLng(kale.konum.latitude + metre / 111320, kale.konum.longitude + d),
    ];
    final yakin = yolUstundekiler(yol(190), [kale]);
    expect(yakin.single.mekan.id, kale.id);
    expect(yakin.single.metre, closeTo(190, 2));
    expect(yolUstundekiler(yol(210), [kale]), isEmpty);
    expect(yolUstundekiler(const [], [kale]), isEmpty);
    // Kuzey-güney yolda boylam farkı da doğru ölçülür.
    final boylam =
        190 / (111320 * math.cos(kale.konum.latitude * math.pi / 180));
    final dikey = [
      for (final d in [-0.01, 0.01])
        LatLng(kale.konum.latitude + d, kale.konum.longitude + boylam),
    ];
    expect(yolUstundekiler(dikey, [kale]), hasLength(1));
  });

  test('Android adresi telefona harita seçtirir, adı ve konumu taşır', () {
    final u = geoAdresi(const LatLng(37.0662, 37.3833), ad: 'Gaziantep (Kale)');
    expect(u.scheme, 'geo');
    expect(u.toString(), startsWith('geo:37.0662,37.3833?q='));
    expect(Uri.decodeComponent(u.query), contains('(Gaziantep Kale)'));
  });
}
