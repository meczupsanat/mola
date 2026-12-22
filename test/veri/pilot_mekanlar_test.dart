import 'package:flutter_test/flutter_test.dart';
import 'package:mola/model/kultur_puani.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/calisma_saatleri.dart';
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

  test('her yerin puanı var; işletmeler eşikten geçer', () {
    for (final m in pilotMekanlar) {
      expect(m.puan, isNotNull, reason: '${m.id} puansız');
      // Müzeler ve tarihî yerler bölgedeyse doğrudan girer (16 Aralık 2026).
      if (m.tur != MekanTuru.molaNoktasi) continue;
      // Belediye ve bakanlık tesisleri eşiksiz girer (21 Aralık 2026).
      if (m.kamuTesisi) continue;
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
    // Elle onay yalnız eşiğe takılan işletmeler için anlamlı.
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

  test('kapalı yerler haritada kalır ve nedenleri yazılıdır', () {
    final kapalilar = pilotMekanlar.where((m) => m.kapali).toList();
    expect(kapalilar, isNotEmpty);
    for (final m in kapalilar) {
      expect(m.kapaliNedeni, isNotNull, reason: m.id);
    }
  });

  test('çalışma saati yazılan her yer haritada var', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final id in calismaSaatleri.keys) {
      expect(idler.contains(id), isTrue, reason: id);
    }
  });

  test(
    'kapılı yer saatsiz önerilmez, resmî yer ve MOLA noktası tahmini saat alır',
    () {
      // Salı öğlen, Türkiye saati 12:00.
      final ogle = DateTime.utc(2026, 12, 22, 9);
      final gece = DateTime.utc(2026, 12, 22, 20);
      for (final m in pilotMekanlar) {
        if (m.kapali) continue;
        final kayitli = calismaSaatleri.containsKey(m.id);
        final tahminiAlir = m.tur.resmiMi || m.tur == MekanTuru.molaNoktasi;
        if (tahminiAlir && !kayitli) {
          expect(m.saatler?.tahmini, isTrue, reason: m.id);
          expect(m.onerilirMi(ogle), isTrue, reason: m.id);
          expect(m.onerilirMi(gece), isFalse, reason: m.id);
        } else if (m.tur.kapisiVarMi && !kayitli) {
          expect(m.saatler, isNull, reason: m.id);
          expect(m.onerilirMi(ogle), isFalse, reason: m.id);
        } else if (!m.tur.kapisiVarMi && !kayitli) {
          expect(m.onerilirMi(ogle), isTrue, reason: m.id);
        }
      }
    },
  );
}
