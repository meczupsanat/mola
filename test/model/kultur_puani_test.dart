import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/kultur_puani.dart';

KulturPuani puan(int a, int b, int c, int d, int e) => KulturPuani(
      derinlik: a,
      resmiTaninirlik: b,
      yerelKimlik: c,
      hikayeGucu: d,
      ozgunluk: e,
    );

void main() {
  test('Gaziantep Kalesi örneği 10 alır ve girer', () {
    final p = puan(3, 2, 2, 2, 1);
    expect(p.toplam, 10);
    expect(p.karar, KriterKarari.girer);
  });

  test('8 ve üstü girer', () {
    expect(puan(3, 1, 2, 1, 1).karar, KriterKarari.girer);
  });

  test('6–7 sınırda, elle bakılır (MSM örneği)', () {
    expect(puan(2, 0, 2, 1, 1).karar, KriterKarari.elleBakilir);
    expect(puan(2, 1, 2, 1, 1).karar, KriterKarari.elleBakilir);
  });

  test('0–5 girmez', () {
    expect(puan(1, 0, 1, 1, 0).karar, KriterKarari.girmez);
    expect(puan(0, 0, 0, 0, 0).karar, KriterKarari.girmez);
  });

  test('alt ölçüt sınırı aşılırsa hata verir', () {
    expect(() => puan(4, 0, 0, 0, 0), throwsArgumentError);
    expect(() => puan(0, 3, 0, 0, 0), throwsArgumentError);
    expect(() => puan(0, 0, 0, 0, 2), throwsArgumentError);
    expect(() => puan(-1, 0, 0, 0, 0), throwsArgumentError);
  });
}
