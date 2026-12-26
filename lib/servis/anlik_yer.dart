import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../veri/semtler.dart';
import 'mesafe.dart';

/// Bir anlık notun bağlanacağı yer: tam konum yerine en yakın MOLA yerinin
/// adı ve noktası (300 m içinde), yoksa o çevrenin semti (1,5 km içinde),
/// o da yoksa şehrin adı ve merkezi. Böylece notu yazanın nerede durduğu
/// metre metre görünmez.
({String ad, LatLng nokta}) anlikNotYeri(
  LatLng konum,
  List<Mekan> mekanlar,
  PilotBolge sehir,
) {
  Mekan? enYakin;
  var enKisa = double.infinity;
  for (final m in mekanlar) {
    final d = metreArasi(konum, m.konum);
    if (d < enKisa) {
      enKisa = d;
      enYakin = m;
    }
  }
  if (enYakin != null && enKisa <= 300) {
    return (ad: enYakin.ad, nokta: enYakin.konum);
  }
  if (enYakin != null && enKisa <= 1500) {
    final semt = yerSemtleri[enYakin.id]?.$1;
    if (semt != null && semt.isNotEmpty) {
      return (ad: semt, nokta: enYakin.konum);
    }
  }
  return (ad: sehir.ad, nokta: sehir.merkez);
}
