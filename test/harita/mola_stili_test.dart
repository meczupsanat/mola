import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/mola_stili.dart';

void main() {
  for (final isik in MolaIsik.values) {
    test('${isik.name}: açık standartta, Mapbox\'a özgü özellik yok', () {
      final metin = molaStiliJson(isik);
      final stil = jsonDecode(metin) as Map<String, dynamic>;
      expect(stil['version'], 8);
      // Geçiş gününde MapLibre aynı dosyayı açabilsin.
      expect(metin.contains('mapbox://'), isFalse);
      expect(metin.contains('"slot"'), isFalse);
      expect(metin.contains('emissive'), isFalse);
      expect(stil.containsKey('imports'), isFalse);
      final katmanlar = (stil['layers'] as List).cast<Map<String, dynamic>>();
      final idler = katmanlar.map((k) => k['id']).toList();
      expect(idler.toSet().length, idler.length);
      expect(idler, contains(molaBinaKatmani));
      expect(idler, contains(molaIlkYaziKatmani));
      // Yazılar binaların üstünde.
      expect(
        idler.indexOf(molaIlkYaziKatmani),
        greaterThan(idler.indexOf(molaBinaKatmani)),
      );
      for (final k in katmanlar) {
        if (k['type'] == 'background') continue;
        expect(k['source'], molaKaynak, reason: '${k['id']}');
      }
      // İşletme adları gösterilmez: poi katmanı yalnız duraklar için.
      final poi = katmanlar.where((k) => k['source-layer'] == 'poi');
      expect(poi.map((k) => k['id']), ['mola-yazi-durak']);
    });
  }

  test('dile göre ad seçilir', () {
    expect(molaStiliJson(MolaIsik.gece), contains('name:tr'));
    expect(molaStiliJson(MolaIsik.gece, dilKodu: 'en'), contains('name_en'));
    expect(molaStiliJson(MolaIsik.gece, dilKodu: 'ar'), contains('name:ar'));
  });

  test('altın bina katmanı ışığa göre renk alır', () {
    final gece = altinBinaKatmani(MolaIsik.gece, 'k');
    final gunduz = altinBinaKatmani(MolaIsik.gunduz, 'k');
    expect(
      (gece['paint']! as Map)['fill-extrusion-color'],
      isNot((gunduz['paint']! as Map)['fill-extrusion-color']),
    );
  });
}
