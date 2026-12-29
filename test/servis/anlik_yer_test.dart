import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/ekran/anlik_notlar.dart';
import 'package:mola/model/anlik_not.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/servis/anlik_yer.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  final yerler = [
    for (final m in pilotMekanlar)
      if (gaziantep.iceriyorMu(m.konum)) m,
  ];

  test('yakındaki MOLA yerine bağlanır, tam konum gitmez', () {
    final kale = yerler.firstWhere((m) => m.id == 'gaziantep-kalesi');
    final yaninda = LatLng(kale.konum.latitude + 0.0005, kale.konum.longitude);
    final y = anlikNotYeri(yaninda, yerler, gaziantep);
    expect(y.nokta, isNot(yaninda));
    expect(yerler.any((m) => m.ad == y.ad && m.konum == y.nokta), isTrue);
  });

  test('hiçbir yere yakın değilse şehrin adı ve merkezi', () {
    // Şehir merkezinden ~40 km güneybatı: yakında hiçbir MOLA yeri yok.
    final uzak = LatLng(
      gaziantep.merkez.latitude - 0.3,
      gaziantep.merkez.longitude - 0.3,
    );
    final y = anlikNotYeri(uzak, yerler, gaziantep);
    expect(y.ad, gaziantep.ad);
    expect(y.nokta, gaziantep.merkez);
  });

  test('üç "Doğru değil" notu soldurur', () {
    final n = AnlikNot(
      id: 1,
      yerAdi: 'Zincirli Bedesten',
      nokta: const LatLng(37, 37),
      metin: 'Kapı açık',
      zaman: DateTime(2026, 12, 26, 10),
      yanlis: 2,
    );
    expect(n.soldu, isFalse);
    expect(n.tepkiyle(yanlisDedi: true).soldu, isTrue);
  });

  test('zaman yazısı', () {
    final s = DateTime(2026, 12, 26, 12);
    expect(anlikNotZamani(s, simdi: s), 'şimdi');
    expect(
      anlikNotZamani(s.subtract(const Duration(minutes: 6)), simdi: s),
      '6 dk önce',
    );
    expect(
      anlikNotZamani(s.subtract(const Duration(hours: 5)), simdi: s),
      '5 sa önce',
    );
  });
}
