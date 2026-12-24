import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/yerel_yer.dart';

void main() {
  YerelYer yer(Map<String, dynamic> ek) => YerelYer.jsondan({
    'id': 3,
    'ad': 'Kuştam ırmağı',
    'anlatim': 'Köylülerin anlattığına göre burada eskiden...',
    'enlem': 37.1,
    'boylam': 37.9,
    'durum': 'dogrulama',
    'dogrulama': 1,
    ...ek,
  });

  test('başkasının yeri doğrulanabilir', () {
    expect(yer({}).dogrulanabilir, isTrue);
  });

  test('kendi yerini ya da doğruladığını yeniden doğrulayamaz', () {
    expect(yer({'benim': true}).dogrulanabilir, isFalse);
    expect(yer({'dogruladim': true}).dogrulanabilir, isFalse);
  });

  test('incelemedeki ya da onaylı yer doğrulanmaz', () {
    expect(yer({'durum': 'onay'}).dogrulanabilir, isFalse);
    expect(yer({'durum': 'onaylandi'}).onaylandi, isTrue);
  });
}
