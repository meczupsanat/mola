import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

/// Haritada birbirine çok yakın düşen pinleri tek bir pinde toplar.
///
/// Çarşı gibi sık yerlerde pinler üst üste biner, dokunuş yanlış yere gider.
/// Bu yüzden ekranda [pikselEsigi]'nden yakın olan yerler bir kümeye girer.
/// Kümenin başında en önemli yer durur, pinin üstünde kaç yer olduğu yazar.
class Kume<T> {
  Kume(this.bas, this.uyeler);

  /// Kümenin pininde gösterilen yer.
  final T bas;

  /// Baş dahil kümedeki bütün yerler, önem sırasıyla.
  final List<T> uyeler;

  bool get tekMi => uyeler.length == 1;
}

/// Web Mercator'da bir pikselin kaç metre tuttuğu.
double pikselBasinaMetre(double enlem, double yakinlik) =>
    156543.03392 * math.cos(enlem * math.pi / 180) / math.pow(2, yakinlik);

/// [ogeler] önem sırasıyla verilmeli (en önemli ilk).
/// Yakınlık [birlesmeyiBirak] ve üstündeyse hiçbir yer birleşmez.
/// Pinleri birleştirme mesafesi (ekran pikseli). Sokak ölçeğinde pinler
/// ayrı durur; şehir ölçeğine uzaklaştıkça daha büyük gruplar oluşur.
double kumeEsigi(double yakinlik) {
  if (yakinlik >= 15) return 40;
  if (yakinlik <= 12) return 64;
  return 40 + (15 - yakinlik) * 8;
}

List<Kume<T>> kumele<T>(
  List<T> ogeler,
  LatLng Function(T) konum, {
  required double yakinlik,
  double pikselEsigi = 40,
  double birlesmeyiBirak = 18,
}) {
  if (yakinlik >= birlesmeyiBirak) {
    return [
      for (final o in ogeler) Kume(o, [o]),
    ];
  }
  const mesafe = Distance();
  final kumeler = <Kume<T>>[];
  for (final o in ogeler) {
    final k = konum(o);
    final esik = pikselEsigi * pikselBasinaMetre(k.latitude, yakinlik);
    Kume<T>? bulunan;
    for (final kume in kumeler) {
      if (mesafe(konum(kume.bas), k) < esik) {
        bulunan = kume;
        break;
      }
    }
    if (bulunan == null) {
      kumeler.add(Kume(o, [o]));
    } else {
      bulunan.uyeler.add(o);
    }
  }
  return kumeler;
}
