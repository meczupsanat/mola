import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/paylasilan_rota_takibi.dart';
import 'package:mola/model/paylasilan_rota.dart';

void main() {
  test('sunucu cevabı rotaya dönüşür', () {
    final r = PaylasilanRota.jsondan({
      'id': 'abc',
      'ad': 'Hanlar arası',
      'duraklar': ['a', 'b', 'c'],
      'oy': 4,
      'yuruyen': 2,
      'oyum': true,
      'benim': false,
    });
    expect(r.duraklar, ['a', 'b', 'c']);
    expect(r.oy, 4);
    final o = r.oyuDegistir();
    expect(o.oy, 3);
    expect(o.oyum, isFalse);
  });

  test('rotanın yarısı gezilince yürünmüş sayılır', () {
    const d = ['a', 'b', 'c', 'd'];
    expect(rotaYurunduMu(d, (id) => id == 'a'), isFalse);
    expect(rotaYurunduMu(d, (id) => id == 'a' || id == 'c'), isTrue);
    expect(rotaYurunduMu(const ['a'], (_) => true), isFalse);
  });

  test('takip yarıyı geçince bir kez bildirir', () async {
    final t = PaylasilanRotaTakibi()
      ..al(const PaylasilanRota(id: 'x', ad: 'X', duraklar: ['a', 'b']));
    final bildirilen = <String>[];
    Future<void> bildir(String id) async => bildirilen.add(id);
    await t.kontrolEt((_) => false, bildir);
    expect(bildirilen, isEmpty);
    await t.kontrolEt((id) => id == 'a', bildir);
    await t.kontrolEt((id) => true, bildir);
    expect(bildirilen, ['x']);
  });
}
