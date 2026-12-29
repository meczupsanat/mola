import 'dart:math';

import 'package:latlong2/latlong.dart';

/// [gun] günü [k] noktasında güneşin batış anı (UTC). NOAA'nın
/// basitleştirilmiş güneş formülüyle hesaplanır, birkaç dakika sapabilir;
/// internet gerektirmez. Kutup gecesi ya da gündüzünde null döner.
DateTime? gunBatimi(LatLng k, DateTime gun) {
  final yerel = DateTime(gun.year, gun.month, gun.day, 12);
  final gunSirasi = yerel.difference(DateTime(gun.year)).inDays + 1;
  final g = 2 * pi / 365 * (gunSirasi - 1);
  // Zaman denklemi (dk) ve güneşin sapma açısı (radyan).
  final zd =
      229.18 *
      (0.000075 +
          0.001868 * cos(g) -
          0.032077 * sin(g) -
          0.014615 * cos(2 * g) -
          0.040849 * sin(2 * g));
  final sapma =
      0.006918 -
      0.399912 * cos(g) +
      0.070257 * sin(g) -
      0.006758 * cos(2 * g) +
      0.000907 * sin(2 * g) -
      0.002697 * cos(3 * g) +
      0.00148 * sin(3 * g);
  final enlem = k.latitude * pi / 180;
  final kosHa =
      cos(90.833 * pi / 180) / (cos(enlem) * cos(sapma)) -
      tan(enlem) * tan(sapma);
  if (!kosHa.isFinite || kosHa < -1 || kosHa > 1) return null;
  final ha = acos(kosHa) * 180 / pi;
  // UTC dakika.
  final dakika = 720 - 4 * (k.longitude - ha) - zd;
  final utc = DateTime.utc(
    gun.year,
    gun.month,
    gun.day,
  ).add(Duration(seconds: (dakika * 60).round()));
  return utc;
}

/// Güneş batmadan önceki bir saat içinde miyiz?
bool gunBatimiYakinMi(LatLng k, DateTime simdi) {
  final b = gunBatimi(k, simdi);
  if (b == null) return false;
  final kalan = b.difference(simdi);
  return !kalan.isNegative && kalan <= const Duration(hours: 1);
}
