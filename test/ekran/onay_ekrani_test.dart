import 'package:flutter_test/flutter_test.dart';
import 'package:mola/ekran/onay_ekrani.dart';
import 'package:mola/servis/sunucu.dart';

void main() {
  test('onay kontrol listesi üç madde', () {
    expect(onayKontrolleri.length, 3);
  });

  test('onay bekleyen JSON okunur', () {
    final b = OnayBekleyen.jsondan({
      'id': 7,
      'tur': 'bilgiYanlis',
      'mekan_id': 'zeugma-mozaik-muzesi',
      'mekan_adi': 'Zeugma',
      'not': 'kapı',
      'fotograflar': ['a/1.jpg', 'a/2.jpg'],
      'zaman': '2026-12-24T12:00:00Z',
    });
    expect(b.id, 7);
    expect(b.fotograflar, hasLength(2));
    expect(b.mekanId, 'zeugma-mozaik-muzesi');
  });
}
