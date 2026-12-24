import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/sehir_sarkisi.dart';

void main() {
  final s = SehirSarkisi.jsondan({
    'id': 1,
    'eser_adi': 'Antep türküsü',
    'gorunen_ad': 'Gezgin',
    'tur': 'anonim',
    'yol': 'k/1.mp3',
    'oy': 4,
  });

  test('JSON okunur', () {
    expect(s.ozgun, isFalse);
    expect(s.oy, 4);
  });

  test('oy verip geri almak sayıyı değiştirir', () {
    final v = s.oyuDegistir(true);
    expect(v.oy, 5);
    expect(v.oyladim, isTrue);
    expect(v.oyuDegistir(false).oy, 4);
    expect(v.oyuDegistir(true).oy, 5);
  });
}
