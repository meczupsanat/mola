import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/oneri.dart';

Oneri _o(int id, String baslik, {int evet = 0, int hayir = 0, int esik = 50}) =>
    Oneri(
      id: id,
      baslik: baslik,
      durum: 'oylamada',
      bitis: DateTime(2027, 1, 24),
      evet: evet,
      hayir: hayir,
      esik: esik,
    );

void main() {
  test('geçmek için eşik ve oy verenlerin üçte ikisi gerekir', () {
    expect(_o(1, 'a', evet: 40, hayir: 20).gecerDurumda, isTrue);
    expect(_o(1, 'a', evet: 39, hayir: 21).gecerDurumda, isFalse);
    expect(_o(1, 'a', evet: 30, hayir: 0).gecerDurumda, isFalse);
  });

  test('oy değişince sayılar düzelir', () {
    final o = _o(1, 'a', evet: 2, hayir: 1).oyla(1);
    expect((o.evet, o.hayir, o.oyum), (3, 1, 1));
    final p = o.oyla(-1);
    expect((p.evet, p.hayir, p.oyum), (2, 2, -1));
    final r = p.oyla(0);
    expect((r.evet, r.hayir, r.oyum), (2, 1, 0));
  });

  test('benzer öneriler başlıktaki kelimelerle bulunur', () {
    final l = [
      _o(1, 'Gece modu olsun'),
      _o(2, 'Haritada bisiklet yolları'),
      _o(3, 'Bisiklet kiralama noktaları gösterilsin'),
    ];
    expect(benzerOneriler('Bisiklet yolları haritada görünsün', l).first.id, 2);
    expect(benzerOneriler('Ses kaydı', l), isEmpty);
  });

  test('kalan gün yukarı yuvarlanır, biten oylamada sıfır', () {
    final o = _o(1, 'a');
    expect(o.kalanGun(DateTime(2027, 1, 23, 12)), 1);
    expect(o.kalanGun(DateTime(2027, 1, 25)), 0);
  });
}
