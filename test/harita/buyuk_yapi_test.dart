import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/mapbox_zemin.dart';

void main() {
  test('büyük yapılar adından tanınır', () {
    for (final ad in [
      'Gaziantep Kalesi',
      'Rumeli Hisarı',
      'Topkapı Sarayı',
      'Kemikli Bedesten',
      'Millet Hanı',
      'Kapalıçarşı',
      'Süleymaniye Külliyesi',
    ]) {
      expect(buyukYapiMi(ad), isTrue, reason: ad);
    }
    for (final ad in ['Ayasofya', 'Hanri Atat Evi', 'Bekir Bey Mektebi']) {
      expect(buyukYapiMi(ad), isFalse, reason: ad);
    }
  });
}
