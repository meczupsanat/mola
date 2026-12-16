import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/pilot_mekanlar_en.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('her yerin İngilizcesi var ve Türkçesiyle aynı alanları taşıyor', () {
    for (final m in pilotMekanlar) {
      final en = mekanCevirileri[m.id];
      expect(en, isNotNull, reason: m.id);
      expect(en!.ozet, isNotEmpty, reason: m.id);
      expect(en.hikaye, isNotEmpty, reason: m.id);
      expect(en.not != null, m.not != null, reason: '${m.id} not');
      expect(
        en.kapaliNedeni != null,
        m.kapaliNedeni != null,
        reason: '${m.id} kapaliNedeni',
      );
      expect(en.ucret != null, m.ucret != null, reason: '${m.id} ucret');
      expect(
        en.erisilebilirlik != null,
        m.erisilebilirlik != null,
        reason: '${m.id} erisilebilirlik',
      );
    }
    final idler = {for (final m in pilotMekanlar) m.id};
    expect(mekanCevirileri.keys.where((k) => !idler.contains(k)), isEmpty);
  });

  test('yerin metni seçili dile göre gelir', () {
    final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
    expect(kale.ozetYazisi, kale.ozet);
    dilAyari.value = Dil.en;
    expect(kale.ozetYazisi, startsWith('A castle'));
    expect(kale.hikayeYazisi, contains('6 February 2023'));
    expect(kale.notYazisi, isNotNull);
    expect(kale.tur.etiket, 'Historic site');
  });
}
