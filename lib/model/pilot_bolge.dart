import 'package:latlong2/latlong.dart';

/// MOLA'nın açık olduğu bir pilot bölge. Sayı sınırı yok: sınırın içindeki,
/// Kültür Kriteri'ni geçen her yer uygulamaya girer.
class PilotBolge {
  const PilotBolge({
    required this.id,
    required this.ad,
    required this.sehir,
    required this.merkez,
    required this.sinir,
    this.yakinlik = 15,
  });

  final String id;

  /// Ekranda görünen ad, ör. "Tarihi Yarımada".
  final String ad;
  final String sehir;
  final LatLng merkez;

  /// Sınırın köşeleri, sırayla. Son nokta ilkine bağlanır.
  final List<LatLng> sinir;

  /// Bölge seçilince haritanın yakınlaştırma düzeyi.
  final double yakinlik;

  /// Nokta sınırın içinde mi (ışın atma yöntemi).
  bool iceriyorMu(LatLng p) {
    var icinde = false;
    for (var i = 0, j = sinir.length - 1; i < sinir.length; j = i++) {
      final a = sinir[i];
      final b = sinir[j];
      final kesiyor =
          (a.latitude > p.latitude) != (b.latitude > p.latitude) &&
          p.longitude <
              (b.longitude - a.longitude) *
                      (p.latitude - a.latitude) /
                      (b.latitude - a.latitude) +
                  a.longitude;
      if (kesiyor) icinde = !icinde;
    }
    return icinde;
  }
}

/// Bir merkezin çevresinde [metre] yarıçaplı, [kose] köşeli yaklaşık daire.
List<LatLng> daireSiniri(LatLng merkez, double metre, {int kose = 32}) {
  const d = Distance();
  return [
    for (var i = 0; i < kose; i++) d.offset(merkez, metre, 360 * i / kose),
  ];
}

/// Verilen konumu içeren ilk bölge; hiçbiri içermiyorsa boş.
PilotBolge? bolgeBul(List<PilotBolge> bolgeler, LatLng? konum) {
  if (konum == null) return null;
  for (final b in bolgeler) {
    if (b.iceriyorMu(konum)) return b;
  }
  return null;
}

/// Haritanın sınırı çizerken kullandığı kapalı halka.
List<LatLng> kapaliHalka(List<LatLng> sinir) =>
    sinir.isEmpty ? sinir : [...sinir, sinir.first];
