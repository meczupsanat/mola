import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

List<String> idler(List<YakinMekan> l) => l.map((y) => y.mekan.id).toList();

void main() {
  test('kaleden 50 m içinde yalnız kale var', () {
    final l = yakindakiler(gaziantepMerkez, ornekMekanlar, yaricapMetre: 50);
    expect(idler(l), ['gaziantep-kalesi']);
    expect(l.first.metre, closeTo(0, 0.5));
  });

  test('500 m içinde kale, mutfak müzesi ve bedesten, yakından uzağa', () {
    final l = yakindakiler(gaziantepMerkez, ornekMekanlar, yaricapMetre: 500);
    expect(idler(l), [
      'gaziantep-kalesi',
      'emine-gogus-mutfak-muzesi',
      'zincirli-bedesten',
    ]);
  });

  test('yarıçap verilmezse hepsi döner', () {
    final l = yakindakiler(gaziantepMerkez, ornekMekanlar);
    expect(l.length, ornekMekanlar.length);
    for (var i = 1; i < l.length; i++) {
      expect(l[i].metre, greaterThanOrEqualTo(l[i - 1].metre));
    }
  });

  test('mesafe yazısı', () {
    expect(mesafeYazisi(49.6), '50 m');
    expect(mesafeYazisi(999), '999 m');
    expect(mesafeYazisi(1234), '1,2 km');
    expect(mesafeYazisi(950000), '950 km');
    dilAyari.value = Dil.ar;
    expect(mesafeYazisi(1234), '1٫2 كم');
    expect(mesafeYazisi(350), '350 م');
    dilAyari.value = Dil.tr;
  });

  test('yürüyüş dakikası yukarı yuvarlanır', () {
    expect(yuruyusDakikasi(0), 0);
    expect(yuruyusDakikasi(80), 1);
    expect(yuruyusDakikasi(81), 2);
    expect(yuruyusDakikasi(400), 5);
  });
}
