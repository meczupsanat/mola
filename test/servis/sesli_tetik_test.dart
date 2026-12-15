import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/sesli_tetik.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

/// Kaleden kuzeye [metre] uzaklıktaki nokta (yaklaşık).
LatLng kaleninKuzeyi(double metre) =>
    const Distance().offset(gaziantepMerkez, metre, 0);

void main() {
  test('50 m içine girince bir kez tetiklenir', () {
    final t = SesliTetik();
    expect(t.guncelle(kaleninKuzeyi(120), ornekMekanlar), isEmpty);
    final girilen = t.guncelle(kaleninKuzeyi(40), ornekMekanlar);
    expect(girilen.map((m) => m.id), ['gaziantep-kalesi']);
    expect(t.guncelle(kaleninKuzeyi(20), ornekMekanlar), isEmpty);
    expect(t.icerdeMi('gaziantep-kalesi'), isTrue);
  });

  test('sınırda gidip gelince tekrar tetiklenmez', () {
    final t = SesliTetik();
    t.guncelle(kaleninKuzeyi(45), ornekMekanlar);
    expect(t.guncelle(kaleninKuzeyi(58), ornekMekanlar), isEmpty);
    expect(t.guncelle(kaleninKuzeyi(48), ornekMekanlar), isEmpty);
  });

  test('yeterince uzaklaşıp geri gelince yeniden tetiklenir', () {
    final t = SesliTetik();
    t.guncelle(kaleninKuzeyi(10), ornekMekanlar);
    t.guncelle(kaleninKuzeyi(90), ornekMekanlar);
    expect(t.icerdeMi('gaziantep-kalesi'), isFalse);
    expect(t.guncelle(kaleninKuzeyi(10), ornekMekanlar).map((m) => m.id), [
      'gaziantep-kalesi',
    ]);
  });
}
