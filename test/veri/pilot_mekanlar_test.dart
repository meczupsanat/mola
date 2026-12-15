import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/kultur_puani.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('her yerin kimliği tek', () {
    final idler = pilotMekanlar.map((m) => m.id).toList();
    expect(idler.toSet().length, idler.length);
  });

  test('her yer bir pilot bölgenin içinde', () {
    for (final m in pilotMekanlar) {
      expect(
        pilotBolgeler.any((b) => b.iceriyorMu(m.konum)),
        isTrue,
        reason: '${m.id} hiçbir pilot bölgenin içinde değil',
      );
    }
  });

  test('haritaya giren her yer Kültür Kriteri\'nden geçer', () {
    for (final m in pilotMekanlar) {
      expect(m.puan, isNotNull, reason: '${m.id} puansız');
      final karar = m.puan!.karar;
      expect(
        karar == KriterKarari.girer ||
            (karar == KriterKarari.elleBakilir && m.elleOnayli),
        isTrue,
        reason: '${m.id}: ${m.puan!.toplam} puan',
      );
    }
  });

  test('elle onaylananlar 6-7 alan yerlerdir', () {
    for (final m in pilotMekanlar.where((m) => m.elleOnayli)) {
      expect(m.puan!.karar, KriterKarari.elleBakilir, reason: m.id);
    }
  });

  test('elle bakılacaklar haritada değil', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final e in elleBakilacaklar) {
      expect(idler.contains(e.id), isFalse, reason: e.id);
    }
  });
}
