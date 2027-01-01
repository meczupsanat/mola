import 'package:flutter/widgets.dart';

import 'dart:math' as math;

import 'package:latlong2/latlong.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/kamera_boslugu.dart';

void main() {
  test('rota iki kutunun arasında kalır', () {
    final b = rotaBoslugu(const Size(360, 780), ust: 104, alt: 320);
    expect(b.top, greaterThanOrEqualTo(104));
    expect(b.bottom, greaterThanOrEqualTo(320));
    expect(780 - b.vertical, greaterThan(140));
  });

  test('kısa ekranda paylar kısılır ama kutuların altına girilmez', () {
    final b = rotaBoslugu(const Size(320, 568), ust: 120, alt: 270);
    expect(b.top, greaterThanOrEqualTo(120));
    expect(b.bottom, greaterThanOrEqualTo(270));
  });

  test('kutular ekranı kaplasa bile boşluk ekrandan büyük olmaz', () {
    for (final h in [0.0, 30.0, 200.0, 360.0]) {
      final b = rotaBoslugu(Size(780, h), ust: 200, alt: 330);
      expect(b.vertical, lessThanOrEqualTo(h < 40 ? 0.001 : h));
      expect(b.isNonNegative, isTrue);
    }
  });

  test('yatay telefonda soldaki pencerenin sağı kullanılır', () {
    final b = rotaBoslugu(const Size(780, 360), ust: 24, alt: 48, sol: 390);
    expect(b.left, greaterThan(390));
    expect(780 - b.horizontal, greaterThan(150));
  });

  test('yolda işaret iki şeridin arasında, alt kısımda durur', () {
    const boy = 780.0, ust = 160.0, alt = 120.0;
    final y = takipNoktasi(boy, ust: ust, alt: alt);
    expect(y, inExclusiveRange(ust, boy - alt));
    expect(y, greaterThan((ust + boy - alt) / 2));
    // Dar alanda işaret alttaki şeride değmez.
    final dar = takipNoktasi(640, ust: 179, alt: 308);
    expect(dar, lessThanOrEqualTo(640 - 308 - 48));
    // Mapbox'ın boşlukla bulduğu merkez aynı yerdir.
    final b = takipBoslugu(boy, ust: ust, alt: alt);
    expect((b.ust + boy - b.alt) / 2, closeTo(y, 0.01));
  });

  test('uzun rota büyük pencerede de görünen alana sığar', () {
    // Müslüm'ün ekranı: İstanbul-Rumkale, bisiklet penceresi 465 dp.
    const ekran = Size(360, 780);
    const rota = [
      LatLng(41.02, 28.65),
      LatLng(40.60, 29.30),
      LatLng(37.27, 37.84),
    ];
    Offset ekranda(LatLng p, LatLng m, double z) {
      double y(LatLng n) {
        final s = math.sin(n.latitude * math.pi / 180);
        return 0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi);
      }

      final d = 256 * math.pow(2, z);
      return Offset(
        ekran.width / 2 + (p.longitude - m.longitude) / 360 * d,
        ekran.height / 2 + (y(p) - y(m)) * d,
      );
    }

    for (final alt in [120.0, 250.0, 465.0]) {
      final k = sigdirmaKamerasi(
        rota,
        ekran,
        rotaBoslugu(ekran, ust: 104, alt: alt),
      )!;
      for (final p in rota) {
        final o = ekranda(p, k.merkez, k.yakinlik);
        expect(o.dy, inInclusiveRange(104, ekran.height - alt), reason: '$alt');
        // Sağdaki yuvarlak düğmeler 68 dp yer kaplar.
        expect(o.dx, inInclusiveRange(40, ekran.width - 84), reason: '$alt');
      }
    }
    // Tek nokta en yakın ölçekte ortalanır; boş liste hata vermez.
    expect(
      sigdirmaKamerasi(rota.take(1).toList(), ekran, EdgeInsets.zero)!.yakinlik,
      17,
    );
    expect(sigdirmaKamerasi(const [], ekran, EdgeInsets.zero), isNull);
  });
}
