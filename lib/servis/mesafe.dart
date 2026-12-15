import 'package:latlong2/latlong.dart';

import '../model/mekan.dart';

const Distance _mesafe = Distance();

/// İki nokta arasındaki kuş uçuşu mesafe (metre).
double metreArasi(LatLng a, LatLng b) => _mesafe.as(LengthUnit.Meter, a, b);

/// Bir mekân ve kullanıcıya olan uzaklığı.
class YakinMekan {
  const YakinMekan(this.mekan, this.metre);
  final Mekan mekan;
  final double metre;
}

/// [konum] çevresindeki [yaricapMetre] içindeki mekânlar, yakından uzağa.
/// [yaricapMetre] boşsa tüm mekânlar döner.
List<YakinMekan> yakindakiler(
  LatLng konum,
  List<Mekan> mekanlar, {
  double? yaricapMetre,
}) {
  final sonuc = <YakinMekan>[];
  for (final m in mekanlar) {
    final d = metreArasi(konum, m.konum);
    if (yaricapMetre == null || d <= yaricapMetre) {
      sonuc.add(YakinMekan(m, d));
    }
  }
  sonuc.sort((a, b) => a.metre.compareTo(b.metre));
  return sonuc;
}

/// Ortalama yürüme hızıyla (4,8 km/sa) dakika cinsinden süre.
int yuruyusDakikasi(double metre) {
  if (metre <= 0) return 0;
  return (metre / 80).ceil();
}

/// "350 m" ya da "1,2 km" biçiminde gösterim.
String mesafeYazisi(double metre) {
  if (metre < 1000) return '${metre.round()} m';
  final km = (metre / 1000).toStringAsFixed(1).replaceAll('.', ',');
  return '$km km';
}
