import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/kalori.dart';

void main() {
  test('5 km orta tempolu yürüyüş, 70 kg: yaklaşık 266 kalori', () {
    // 3,8 MET x 70 kg x 1 saat
    expect(yakilanKalori(5000), 266);
  });

  test('kilo girilince tahmin kiloya göre değişir', () {
    expect(yakilanKalori(5000, kilo: 90), 342);
    expect(yakilanKalori(0, kilo: 90), 0);
  });
}
