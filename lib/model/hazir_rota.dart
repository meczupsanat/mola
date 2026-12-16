import '../dil.dart';

/// MOLA'nın önerdiği, tek dokunuşla Rotam'a aktarılabilen yürüyüş rotası.
class HazirRota {
  const HazirRota({
    required this.id,
    required this.sehirId,
    required this.ad,
    required this.adEn,
    required this.ozet,
    required this.ozetEn,
    required this.duraklar,
  });

  final String id;

  /// Rotanın ait olduğu pilot şehir.
  final String sehirId;
  final String ad;
  final String adEn;
  final String ozet;
  final String ozetEn;

  /// Yürüme sırasıyla durakların kimlikleri.
  final List<String> duraklar;

  String get adYazisi => dil(ad, adEn);
  String get ozetYazisi => dil(ozet, ozetEn);
}
