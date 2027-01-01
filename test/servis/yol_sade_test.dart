import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/yol_sade.dart';

void main() {
  final r = Random(7);
  final uzun = [
    for (var i = 0; i <= 20000; i++)
      LatLng(
        41.0 - 4.2 * i / 20000 + 0.01 * sin(i / 90),
        29.0 + 5.6 * i / 20000 + r.nextDouble() * 2e-5,
      ),
  ];

  test('kısa çizgi olduğu gibi kalır', () {
    final c = uzun.take(200).toList();
    expect(identical(sadeCizgi(c), c), isTrue);
  });

  test('uzun çizgi sadeleşir, yoldan 20 metreden az ayrılır', () {
    final s = sadeCizgi(uzun);
    expect(s.length, lessThan(uzun.length ~/ 4));
    expect(s.first, uzun.first);
    expect(s.last, uzun.last);
    for (var i = 0; i < uzun.length; i += 499) {
      expect(cizgiyeUzaklik(uzun[i], s).metre, lessThan(21));
    }
    // Aynı yol için bir kez bulunur.
    expect(identical(sadeCizgi(uzun), s), isTrue);
  });

  test('yola yakın yer elenmez, uzaktakiler elenir', () {
    final c = sadeCizgi(uzun);
    for (final esik in [30.0, 200.0, 5000.0]) {
      final cevre = YolCevresi(c, esik);
      var elenen = 0;
      for (var i = 0; i < 1500; i++) {
        final k = uzun[r.nextInt(uzun.length)];
        final p = LatLng(
          k.latitude + (r.nextDouble() - 0.5) * esik / 5000,
          k.longitude + (r.nextDouble() - 0.5) * esik / 5000,
        );
        final yakin = cizgiyeUzaklik(p, c).metre <= esik;
        final olabilir = cevre.yakinOlabilir(p);
        if (yakin) expect(olabilir, isTrue, reason: '$esik $p');
        if (!olabilir) elenen++;
      }
      expect(elenen, greaterThan(100));
    }
  });

  test('bellek aynı anahtarda yeniden hesaplamaz', () {
    final b = Bellek<int>();
    var sayi = 0;
    final liste = [1];
    int al(List<Object?> a) => b.al(a, () => ++sayi);
    expect(al([liste, 200.0]), 1);
    expect(al([liste, 200.0]), 1);
    expect(al([liste, 100.0]), 2);
    expect(
      al([
        [1],
        100.0,
      ]),
      3,
    );
  });
}
