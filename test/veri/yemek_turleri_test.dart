import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/yemek_turleri.dart';

void main() {
  setUp(() => dilAyari.value = Dil.tr);

  test('her yeme-içme yerinde kendi türü yazar', () {
    final yemek = pilotMekanlar.where((m) => m.tur == MekanTuru.molaNoktasi);
    expect(yemek, isNotEmpty);
    for (final m in yemek) {
      final t = turYazisi(m);
      expect(t, isNot('Yeme içme'), reason: m.ad);
      expect(t.toLowerCase(), isNot(contains('mola')), reason: m.ad);
    }
  });

  test('örnekler', () {
    Mekan bul(String id) => pilotMekanlar.firstWhere((m) => m.id == id);
    expect(turYazisi(bul('imam-cagdas')), 'Kebapçı ve baklavacı');
    expect(turYazisi(bul('tahmis-kahvesi')), 'Tarihî kahvehane');
    expect(turYazisi(bul('vefa-bozacisi')), 'Bozacı');
    final muze = pilotMekanlar.firstWhere((m) => m.tur == MekanTuru.muze);
    expect(turYazisi(muze), muze.tur.etiket);
  });

  test('listedeki her kimlik gerçek bir yeme-içme yeri', () {
    final idler = {
      for (final m in pilotMekanlar)
        if (m.tur == MekanTuru.molaNoktasi) m.id,
    };
    for (final id in yemekTurleri.keys) {
      expect(idler, contains(id));
    }
  });
}
