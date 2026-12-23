import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/ziyaretci_puani.dart';

void main() {
  test('özet yoksa başlangıç puanı gösterilir', () {
    expect(molaPuani(baslangic: 8), 8);
    expect(molaPuani(baslangic: 8, ozet: const DegerlendirmeOzeti()), 8);
    expect(molaPuani(), isNull);
  });

  test('3 kişiden az değerlendirme puanı değiştirmez', () {
    final o = DegerlendirmeOzeti.jsondan({
      'kisi': 0,
      'basliklar': {},
      'benim': {'kultur': 4},
    });
    expect(o.ziyaretciPuani, isNull);
    expect(o.benim[DegerlendirmeBasligi.kultur], 4);
    expect(molaPuani(baslangic: 6, ozet: o), 6);
  });

  test('değerlendirme arttıkça ziyaretçilerin payı büyür', () {
    // Hepsi "Çok iyi" (4) → ziyaretçi puanı 10.
    DegerlendirmeOzeti ozet(int kisi) => DegerlendirmeOzeti(
      kisi: kisi,
      basliklar: const {
        DegerlendirmeBasligi.kultur: 4,
        DegerlendirmeBasligi.deneyim: 4,
      },
    );
    expect(ozet(3).ziyaretciPuani, 10);
    final az = molaPuani(baslangic: 6, ozet: ozet(3))!;
    final cok = molaPuani(baslangic: 6, ozet: ozet(20))!;
    expect(az, closeTo((5 * 6 + 3 * 10) / 8, 1e-9));
    expect(cok, closeTo((5 * 6 + 20 * 10) / 25, 1e-9));
    expect(cok, greaterThan(az));
  });

  test('başlangıç puanı yoksa ziyaretçi puanı kullanılır', () {
    const o = DegerlendirmeOzeti(
      kisi: 4,
      basliklar: {DegerlendirmeBasligi.fiyat: 2.5},
    );
    expect(molaPuani(ozet: o), closeTo(5, 1e-9));
  });

  test('bilinmeyen başlık yok sayılır', () {
    final o = DegerlendirmeOzeti.jsondan({
      'kisi': 5,
      'basliklar': {'kultur': 3, 'uydurma': 1},
    });
    expect(o.basliklar.keys, [DegerlendirmeBasligi.kultur]);
  });
}
