import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/tema.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('büyük harf: Türkçede noktalı İ, İngilizcede düz I', () {
    dilAyari.value = Dil.tr;
    expect(buyukHarf('tarihî alan'), 'TARİHÎ ALAN');
    dilAyari.value = Dil.en;
    expect(buyukHarf('historic site'), 'HISTORIC SITE');
  });
}
