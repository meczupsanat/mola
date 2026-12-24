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
}
