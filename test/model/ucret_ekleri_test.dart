import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/ucret_ekleri.dart';

void main() {
  test('eklenen ücretler gerçek yerlere bağlı ve kaynaklı', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final e in ucretEkleri.entries) {
      expect(idler, contains(e.key));
      expect(e.value.$1, matches(RegExp(r'\((?!.*\().*(Ekim|Aralık) 2026\)')));
      expect(
        e.value.$2,
        matches(RegExp(r'\((?!.*\().*(October|December) 2026\)')),
      );
    }
  });

  test('Pera Müzesi panelinde ücret görünür', () {
    dilAyari.value = Dil.tr;
    final pera = pilotMekanlar.firstWhere((m) => m.id == 'osm-w112676117');
    expect(pera.ucretBiliniyor, isTrue);
    expect(pera.ucretYazisi, startsWith('Tam 450 TL'));
    dilAyari.value = Dil.en;
    expect(pera.ucretYazisi, startsWith('Full 450 TL'));
    dilAyari.value = Dil.tr;
  });
}
