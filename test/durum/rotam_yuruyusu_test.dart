import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/rotam_yuruyusu.dart';

void main() {
  test('duraklar sırayla geçilir, bitince yürüyüş kapanır', () {
    final r = RotamYuruyusu();
    expect(r.suruyor, isFalse);
    r.basla(['a', 'b', 'c']);
    expect(r.kalanlar, ['a', 'b', 'c']);
    r.duragaGec('b');
    expect(r.sira, 1);
    expect(r.kalanlar, ['b', 'c']);
    expect(r.iceriyorMu('c'), isTrue);
    r.bitir();
    expect(r.suruyor, isFalse);
    expect(r.kalanlar, isEmpty);
  });

  test('boş liste yürüyüş başlatmaz, bilinmeyen durak yok sayılır', () {
    final r = RotamYuruyusu()..basla([]);
    expect(r.suruyor, isFalse);
    r
      ..basla(['a'])
      ..duragaGec('x');
    expect(r.sira, 0);
  });
}
