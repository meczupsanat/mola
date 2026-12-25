import 'package:flutter_test/flutter_test.dart';
import 'package:mola/ekran/birlikte_yuruyus.dart';
import 'package:mola/model/birlikte_yuruyus.dart';

void main() {
  test('yürüyüş sunucudan okunur, katılım sayıyı değiştirir', () {
    final y = BirlikteYuruyus.jsondan({
      'id': 4,
      'mekan_id': 'bayazhan',
      'mekan_adi': 'Bayazhan',
      'rota': null,
      'rota_adi': null,
      'zaman': '2027-01-09T07:30:00Z',
      'not': 'Kapıda buluşalım',
      'katilimci': 3,
      'katildim': false,
      'benim': false,
    });
    expect(y.mekanAdi, 'Bayazhan');
    expect(y.katilimci, 3);
    final k = y.katilimDegistir();
    expect((k.katilimci, k.katildim), (4, true));
    expect(k.katilimDegistir().katilimci, 3);
  });

  test('gün ve saat okunur biçimde yazılır', () {
    expect(yuruyusZamani(DateTime(2027, 1, 9, 10, 30)), '9.1 Cumartesi 10.30');
  });
}
