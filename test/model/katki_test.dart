import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/katki.dart';

void main() {
  test('durum ve tür adları', () {
    final k = Katki.jsondan({
      'tur': 'sarki',
      'baslik': 'Türkü',
      'durum': 'oylamada',
      'zaman': '2026-12-24T10:00:00Z',
    });
    expect(k.turAdi.$1, 'Şarkı');
    expect(k.durumAdi.$1, 'Oylamada');
    expect(
      Katki.jsondan({'tur': 'foto', 'durum': 'bekliyor'}).durumAdi.$1,
      'İnceleniyor',
    );
  });

  test('onaylı katkıyla unvan: 5 kâşif, 20 şehir bilgesi', () {
    expect(Unvan.icin(0), Unvan.gezgin);
    expect(Unvan.icin(4), Unvan.gezgin);
    expect(Unvan.icin(5), Unvan.kasif);
    expect(Unvan.icin(19), Unvan.kasif);
    expect(Unvan.icin(20), Unvan.bilge);
    expect(Unvan.gezgin.sonraki, Unvan.kasif);
    expect(Unvan.bilge.sonraki, isNull);
  });
}
