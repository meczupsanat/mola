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

  test('saati bilinmeyen yere saat uydurulmaz; kapılı yer gece önerilmez ve bildir notu alır', () {
    // Salı öğlen, Türkiye saati 12:00.
    final ogle = DateTime.utc(2026, 12, 22, 9);
    for (final m in pilotMekanlar) {
      if (m.kapali) continue;
      final kayitli = calismaSaatleri.containsKey(m.id);
      if (!kayitli) expect(m.saatler, isNull, reason: m.id);
      if (m.tur.kapisiVarMi && !kayitli) {
        expect(m.saatBilgisiYok || m.sahneSaatiGosteriye, isTrue, reason: m.id);
        // Çarşı ve atölye gündüz "saati bilinmiyor" notuyla önerilir,
        // gece önerilmez; öteki kapılı yerler hiç önerilmez.
        final notla = m.saatiBilinmeyenOnerilir;
        expect(m.onerilirMi(ogle), notla, reason: m.id);
        expect(m.onerilirMi(DateTime.utc(2026, 12, 22, 19)), isFalse);
      } else if (!m.tur.kapisiVarMi && !kayitli) {
        expect(m.saatBilgisiYok, isFalse, reason: m.id);
        expect(m.onerilirMi(ogle), isTrue, reason: m.id);
      }
    }
  });
}
