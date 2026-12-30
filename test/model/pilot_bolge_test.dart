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

  test('komşu iller Mersin sayılmaz, sınırdaki ilçeler ve kıyı sayılır', () {
    const disarida = {
      'Adana': LatLng(36.9914, 35.3308),
      'Karaman': LatLng(37.1811, 33.2150),
      'Ereğli': LatLng(37.5133, 34.0467),
      'Ermenek': LatLng(36.6406, 32.8878),
      'Pozantı': LatLng(37.4275, 34.8744),
      'Dipkarpaz': LatLng(35.6, 34.38),
    };
    disarida.forEach((ad, p) {
      expect(bolgeBul(pilotBolgeler, p), isNull, reason: ad);
    });
    const icerde = {
      'Mersin limanı': LatLng(36.795, 34.645),
      'Aydıncık': LatLng(36.1425, 33.3236),
      'Bozyazı': LatLng(36.108, 32.961),
      'Çamlıyayla': LatLng(37.168, 34.602),
      'Mut': LatLng(36.6433, 33.4378),
      'Gülnar': LatLng(36.3383, 33.4017),
      'Yenice': LatLng(36.97, 35.06),
    };
    icerde.forEach((ad, p) {
      expect(bolgeBul(pilotBolgeler, p)?.id, 'mersin', reason: ad);
    });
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
