import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/pilot_bolge.dart';
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:mola/veri/pilot_bolgeler.dart';

void main() {
  test('Gaziantep şehri merkezden uzaktaki yerleri de kapsar', () {
    for (final m in ornekMekanlar) {
      expect(gaziantep.iceriyorMu(m.konum), isTrue, reason: m.ad);
    }
    // Kültür Yolu'nun 3 km batısı (MSM) ve üniversite tarafı da içeride.
    expect(gaziantep.iceriyorMu(const LatLng(37.064121, 37.35125)), isTrue);
    expect(gaziantep.iceriyorMu(const LatLng(37.0405, 37.3197)), isTrue);
  });

  test('İstanbul şehri yarımadayı ve karşı kıyıyı kapsar', () {
    const icerde = {
      'Ayasofya': LatLng(41.0086, 28.9802),
      'Kariye (Chora)': LatLng(41.0312, 28.9391),
      'Kadıköy iskelesi': LatLng(40.9927, 29.0233),
    };
    icerde.forEach((ad, p) {
      expect(istanbul.iceriyorMu(p), isTrue, reason: ad);
    });
    expect(istanbul.iceriyorMu(gaziantepMerkez), isFalse);
  });

  test('Mersin şehri Tarsus\'tan Anamur\'a tüm ili kapsar ama Gaziantep\'le çakışmaz', () {
    const icerde = {
      'Tarsus': LatLng(36.9156, 34.8976),
      'Kızkalesi': LatLng(36.4564, 34.1481),
      'Silifke': LatLng(36.3767, 33.9156),
      'Alahan': LatLng(36.7794, 33.3656),
      'Anemurium': LatLng(36.0242, 32.8025),
    };
    icerde.forEach((ad, p) {
      expect(mersin.iceriyorMu(p), isTrue, reason: ad);
    });
    expect(mersin.iceriyorMu(gaziantepMerkez), isFalse);
    expect(mersin.iceriyorMu(const LatLng(37.1036, 36.6786)), isFalse);
  });

  test('bolgeBul konumun şehrini verir', () {
    expect(bolgeBul(pilotBolgeler, gaziantepMerkez)?.id, 'gaziantep');
    expect(
      bolgeBul(pilotBolgeler, const LatLng(41.0086, 28.9802))?.id,
      'istanbul',
    );
    expect(bolgeBul(pilotBolgeler, const LatLng(39.92, 32.85)), isNull);
    expect(bolgeBul(pilotBolgeler, null), isNull);
  });
}
