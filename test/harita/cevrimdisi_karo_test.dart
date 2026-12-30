import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/cevrimdisi_harita.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('her şehrin çevrimdışı haritası karo sınırına sığar', () {
    for (final b in pilotBolgeler) {
      final yerler = [
        for (final m in pilotMekanlar)
          if (b.iceriyorMu(m.konum)) m.konum,
      ];
      if (yerler.isEmpty) continue;
      final genelUst = cevrimdisiGenelSiniri(yerler);
      expect(genelUst, inInclusiveRange(10, 12), reason: b.id);
      final ust = cevrimdisiAyrintiSiniri(yerler);
      expect(ust, inInclusiveRange(13, 16), reason: b.id);
      expect(
        cevrimdisiKaroToplami(yerler, ust),
        lessThanOrEqualTo(cevrimdisiKaroSiniri),
        reason: b.id,
      );
      // ignore: avoid_print
      print(
        '${b.id}: ${yerler.length} yer, genel 8..$genelUst, ayrıntı en çok $ust, karo ${cevrimdisiKaroToplami(yerler, ust)}',
      );
    }
  });

  test('karo sayısı yakınlıkla artar', () {
    const kutu = (41.0, 28.9, 41.05, 29.0);
    expect(karoSayisi([kutu], 13, 13), lessThan(karoSayisi([kutu], 13, 14)));
  });
}
