import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/mekanlar/bati_kiyisi.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/semtler.dart';
import 'package:mola/veri/yemek_turleri.dart';

void main() {
  test('Silivri\'den Avcılar\'a yerlerin semti ve türü yazılı', () {
    final ilceler = <String>{};
    for (final m in batiKiyisiMekanlari) {
      final semt = yerSemtleri[m.id];
      expect(semt?.$2, isNotNull, reason: m.id);
      ilceler.add(semt!.$2!);
      if (m.tur == MekanTuru.molaNoktasi && !m.kamuTesisi) {
        expect(yemekTurleri[m.id], isNotNull, reason: m.id);
      }
    }
    expect(ilceler, {
      'Silivri',
      'Büyükçekmece',
      'Beylikdüzü',
      'Esenyurt',
      'Avcılar',
    });
  });

  test('yeni yer eldeki bir yerin ikizi değil', () {
    String sade(String s) => s.toLowerCase().split(' (').first;
    for (final m in batiKiyisiMekanlari) {
      final ikiz = pilotMekanlar.where(
        (o) =>
            o.id != m.id &&
            sade(o.ad) == sade(m.ad) &&
            yerSemtleri[o.id]?.$2 == yerSemtleri[m.id]?.$2,
      );
      expect(ikiz, isEmpty, reason: m.id);
    }
  });
}
