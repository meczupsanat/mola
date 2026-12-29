import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/dinlenme.dart';
import 'package:mola/model/mekan.dart';

/// Enlemde 0,001 derece yaklaşık 111 metre.
const burasi = LatLng(37.0, 37.38);

LatLng kuzey(double metre) =>
    LatLng(burasi.latitude + metre / 111000, burasi.longitude);

Mekan yer(String id, MekanTuru tur, double metre, {bool kapali = false}) =>
    Mekan(
      id: id,
      ad: id,
      tur: tur,
      konum: kuzey(metre),
      ozet: '',
      hikaye: '',
      kaynak: '',
      kapali: kapali,
    );

void main() {
  final t0 = DateTime(2026, 12, 19, 14);
  DateTime dk(int d) => t0.add(Duration(minutes: d));

  group('DinlenmeIzleyici', () {
    test('3 km yürüyünce bir kez haber verir', () {
      final d = DinlenmeIzleyici();
      d.yuruyus(1000, dk(0));
      d.yuruyus(1900, dk(14));
      expect(d.haberZamani(dk(20)), isFalse);
      d.yuruyus(150, dk(26));
      expect(d.haberZamani(dk(26)), isTrue);
      d.yuruyus(1000, dk(38));
      expect(d.haberZamani(dk(38)), isFalse, reason: 'bir yürüyüşte bir kez');
    });

    test('90 dakika yürüyünce de haber verir; az yol yetmez', () {
      final d = DinlenmeIzleyici();
      for (var i = 0; i < 10; i++) {
        d.yuruyus(100, dk(i * 10));
      }
      expect(d.haberZamani(dk(95)), isFalse, reason: '1 km az');
      d.yuruyus(600, dk(96));
      expect(d.haberZamani(dk(96)), isTrue);
    });

    test('15 dakika hiç yürünmediyse yürüyüş baştan sayılır', () {
      final d = DinlenmeIzleyici()..yuruyus(2500, dk(0));
      d.yuruyus(600, dk(30));
      expect(d.metre, 600);
      expect(d.haberZamani(dk(30)), isFalse);
    });

    test('15 dakika oturmak yürüyüşü baştan başlatır', () {
      final d = DinlenmeIzleyici()..yuruyus(2500, dk(0));
      d.oturus(const Duration(minutes: 10));
      expect(d.metre, 2500);
      d.oturus(const Duration(minutes: 15));
      expect(d.metre, 0);
      d.yuruyus(600, dk(40));
      expect(d.haberZamani(dk(45)), isFalse);
    });
  });

  test('dinlenmek için yalnız yakındaki açık lokanta, kafe ve parklar', () {
    final park = yer('park', MekanTuru.dogaAlani, 300);
    final yakinPark = yer('yakin-park', MekanTuru.dogaAlani, 100);
    final uzakPark = yer('uzak-park', MekanTuru.dogaAlani, 1500);
    final kapaliPark = yer('kapali', MekanTuru.dogaAlani, 50, kapali: true);
    final muze = yer('muze', MekanTuru.tarihiAlan, 80);
    final y = dinlenmeYerleri(
      burasi,
      [park, yakinPark, uzakPark, kapaliPark, muze],
      istenmeyen: {'yok'},
      simdi: t0,
    );
    expect(y.map((m) => m.id), ['yakin-park', 'park']);
    expect(
      dinlenmeYerleri(burasi, [park], istenmeyen: {'park'}, simdi: t0),
      isEmpty,
    );
  });

  test('dinlenme başlığı ve cümlesi', () {
    expect(
      dinlenmeBasligi(3140, const Duration(minutes: 50)),
      '3,1 km yürüdün',
    );
    expect(
      dinlenmeBasligi(1800, const Duration(minutes: 122)),
      '2 saattir yürüyorsun',
    );
    expect(
      dinlenmeBasligi(1800, const Duration(minutes: 100)),
      '1 saat 40 dakikadır yürüyorsun',
    );
    final park = yer('Gülhane', MekanTuru.dogaAlani, 400);
    expect(
      dinlenmeCumlesi(burasi, [park]),
      'Biraz oturup dinlenmeye ne dersin? 5 dk ötede Gülhane var.',
    );
    expect(dinlenmeCumlesi(burasi, []), 'Biraz oturup dinlenmeye ne dersin?');
  });

  test('keşiften sonra sıradaki yer: yakındaki, uğranmamış, başka türden', () {
    final gezilen = yer('kale', MekanTuru.tarihiAlan, 0);
    final yakinAyni = yer('han', MekanTuru.tarihiAlan, 100);
    final park = yer('park', MekanTuru.dogaAlani, 400);
    final uzak = yer('uzak', MekanTuru.seyirNoktasi, 2000);
    final hepsi = [gezilen, yakinAyni, park, uzak];
    expect(siradakiKesif(gezilen, hepsi, simdi: t0)?.id, 'park');
    expect(
      siradakiKesif(gezilen, hepsi, ugranan: {'park'}, simdi: t0)?.id,
      'han',
      reason: 'başka türden yer kalmayınca en yakını',
    );
    expect(
      siradakiKesif(gezilen, hepsi, ugranan: {'park', 'han'}, simdi: t0),
      isNull,
    );
  });
}
