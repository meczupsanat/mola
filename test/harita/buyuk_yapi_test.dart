import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/mapbox_zemin.dart';

void main() {
  test('büyük yapılar Türkçe eklerle de bulunur', () {
    for (final ad in [
      'Gaziantep Kalesi',
      'İstanbul Surları',
      'Galata Surları',
      'Rumeli Hisarı',
      'Topkapı Sarayı',
      'Süleymaniye Külliyesi',
      'Zincirli Bedesten',
      'Kapalıçarşı',
      'Tütün Hanı',
      'Büyük Valide Han',
      'Kız Kalesi',
    ]) {
      expect(buyukYapiMi(ad), isTrue, reason: ad);
    }
  });

  test('içinde geçen benzer kelimeler büyük yapı sayılmaz', () {
    for (final ad in [
      'Nefise Hanım Çeşmesi',
      'Ciğerci Mustafa Kalealtı',
      'Surp Giragos Kilisesi',
      'Saraybosna Parkı',
    ]) {
      expect(buyukYapiMi(ad), isFalse, reason: ad);
    }
  });
}
