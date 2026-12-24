import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/rahatlik.dart';
import 'package:mola/veri/rahatlik.dart';
import 'package:mola/veri/su_bilgisi.dart';

IlceRahatligi _ilce(String ad, int nufus, int deger) => IlceRahatligi(
  il: 'Test',
  ilce: ad,
  nufus: nufus,
  sayim: {for (final o in RahatlikOlcutu.values) o: deger},
);

void main() {
  test('nüfusa göre çok olan ilçe yüksek, az olan düşük puan alır', () {
    final az = _ilce('Az', 100000, 1);
    final orta = _ilce('Orta', 100000, 5);
    final cok = _ilce('Çok', 100000, 20);
    final p = rahatlikPuanlari([az, orta, cok]);
    expect(ilcePuani(p, cok), 100);
    expect(ilcePuani(p, orta), 50);
    expect(ilcePuani(p, az), 0);
  });

  test('nüfusu bilinmeyen ilçe puan almaz', () {
    const bilinmeyen = IlceRahatligi(
      il: 'Test',
      ilce: 'X',
      nufus: null,
      sayim: {},
    );
    final p = rahatlikPuanlari([
      bilinmeyen,
      _ilce('A', 1000, 1),
      _ilce('B', 1000, 2),
    ]);
    expect(ilcePuani(p, bilinmeyen), isNull);
  });

  test(
    'veri dosyası dolu, her ilçede en az bir sayım var, su bilgisi kaynaklı',
    () {
      expect(ilceRahatliklari, isNotEmpty);
      for (final i in ilceRahatliklari) {
        expect(i.sayim.values.any((v) => v > 0), isTrue, reason: i.ilce);
      }
      for (final s in suBilgileri.values) {
        expect(s.kaynak, isNotEmpty);
      }
    },
  );
}
