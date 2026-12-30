import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('yalnız uzman mağaracıların girebildiği düdenler haritada yok', () {
    final idler = {for (final m in pilotMekanlar) m.id};
    expect(idler, isNot(contains('peynirlikonu-magarasi')));
    expect(idler, isNot(contains('cukurpinar-magarasi')));
  });

  test('Adamkayalar inişinin tehlikesi üç dilde yazıyor', () {
    final m = pilotMekanlar.firstWhere((m) => m.id == 'adamkayalar');
    dilAyari.value = Dil.tr;
    expect(m.notYazisi, contains('tehlikeli'));
    dilAyari.value = Dil.en;
    expect(m.notYazisi, contains('dangerous'));
    dilAyari.value = Dil.ar;
    expect(m.notYazisi, contains('وخطِر'));
  });
}
