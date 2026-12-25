import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/birlikte_yuruyus.dart';
import 'package:mola/servis/yuruyus_hatirlatici.dart';

void main() {
  final y = BirlikteYuruyus(
    id: 42,
    mekanId: 'bayazhan',
    mekanAdi: 'Bayazhan',
    zaman: DateTime(2027, 1, 9, 10, 30),
  );

  test('hatırlatma yürüyüşten 1 saat önce, geçmişte kalıyorsa yok', () {
    expect(
      YuruyusHatirlatici.zamani(y, DateTime(2027, 1, 8)),
      DateTime(2027, 1, 9, 9, 30),
    );
    expect(YuruyusHatirlatici.zamani(y, DateTime(2027, 1, 9, 9, 45)), isNull);
  });

  test('numara yürüyüş başına tek ve öteki bildirimlerin üstünde', () {
    expect(YuruyusHatirlatici.numara(42), 20042);
    expect(YuruyusHatirlatici.numara(10042), 20042 % 30000);
    expect(YuruyusHatirlatici.numara(9999), greaterThanOrEqualTo(20000));
  });

  test('gövde buluşma yerini söyler', () {
    expect(YuruyusHatirlatici.govdesi(y), contains('Bayazhan'));
  });
}
