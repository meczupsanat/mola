import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/hikayeler/hikayeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('her uzun hikâye haritadaki bir yere ait ve kaynaklı', () {
    final kimlikler = pilotMekanlar.map((m) => m.id).toSet();
    for (final e in uzunHikayeler.entries) {
      expect(kimlikler, contains(e.key), reason: e.key);
      expect(e.value.kaynaklar, isNotEmpty, reason: e.key);
      for (final k in e.value.kaynaklar) {
        expect(Uri.parse(k.adres).scheme, 'https', reason: '${e.key} ${k.ad}');
      }
      expect(e.value.metin.split(' ').length, greaterThan(120), reason: e.key);
      // Uzun hikâye kendi kısa hikâyesinden uzun olmalı.
      final m = pilotMekanlar.firstWhere((m) => m.id == e.key);
      expect(e.value.metin.length, greaterThan(m.hikaye.length), reason: e.key);
    }
  });

  test('Türkçede uzun hikâye, İngilizcede kısa hikâye okunur', () {
    final kale = pilotMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
    expect(kale.hikayeYazisi, uzunHikayeler['gaziantep-kalesi']!.metin);
    dilAyari.value = Dil.en;
    expect(kale.hikayeYazisi, isNot(uzunHikayeler['gaziantep-kalesi']!.metin));
  });

  test('Vikipedi kaynağı tanınır', () {
    final kale = uzunHikayeler['gaziantep-kalesi']!;
    expect(kale.vikipedi?.ad, contains('Vikipedi'));
    expect(uzunHikayeler['bakircilar-carsisi']!.vikipedi, isNull);
  });
}
