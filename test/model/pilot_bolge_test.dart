import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/pilot_bolge.dart';
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:mola/veri/pilot_bolgeler.dart';

void main() {
  test('Gaziantep örnek yerlerinin hepsi Kültür Yolu içinde', () {
    for (final m in ornekMekanlar) {
      expect(gaziantepKulturYolu.iceriyorMu(m.konum), isTrue, reason: m.ad);
    }
  });

  test('Tarihi Yarımada simge yapıları içeriyor', () {
    const icerde = {
      'Ayasofya': LatLng(41.0086, 28.9802),
      'Sultanahmet Camii': LatLng(41.0054, 28.9768),
      'Topkapı Sarayı': LatLng(41.0115, 28.9834),
      'Kapalıçarşı': LatLng(41.0107, 28.9681),
      'Süleymaniye Camii': LatLng(41.0162, 28.9639),
      'Kariye (Chora)': LatLng(41.0312, 28.9391),
    };
    icerde.forEach((ad, p) {
      expect(tarihiYarimada.iceriyorMu(p), isTrue, reason: ad);
    });
  });

  test('karşı kıyılar yarımadaya girmez', () {
    const disarda = {
      'Galata Kulesi': LatLng(41.0256, 28.9741),
      'Kadıköy iskelesi': LatLng(40.9927, 29.0233),
      'Zeytinburnu': LatLng(40.9943, 28.9036),
    };
    disarda.forEach((ad, p) {
      expect(tarihiYarimada.iceriyorMu(p), isFalse, reason: ad);
    });
  });

  test('bolgeBul konumun bölgesini verir', () {
    expect(
      bolgeBul(pilotBolgeler, gaziantepMerkez)?.id,
      'gaziantep-kultur-yolu',
    );
    expect(
      bolgeBul(pilotBolgeler, const LatLng(41.0086, 28.9802))?.id,
      'istanbul-tarihi-yarimada',
    );
    expect(bolgeBul(pilotBolgeler, const LatLng(39.92, 32.85)), isNull);
    expect(bolgeBul(pilotBolgeler, null), isNull);
  });
}
