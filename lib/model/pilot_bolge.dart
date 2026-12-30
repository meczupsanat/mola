import 'package:latlong2/latlong.dart';

import '../servis/mesafe.dart';
import '../dil.dart';

/// MOLA'nın verisinin hazır olduğu bir pilot şehir.
///
/// Bu bir çit değildir. Çit her zaman kullanıcının bulunduğu yerdedir ve
/// yarıçapını kullanıcı seçer; orada yer yoksa haritada hiçbir şey çıkmaz.
/// Pilot şehir yalnız iki işe yarar: verinin nerede toplandığını söyler ve
/// kullanıcı başka bir yerdeyken o şehre "uzaktan göz atmasını" sağlar.
class PilotBolge {
  const PilotBolge({
    required this.id,
    required this.ad,
    required this.aciklama,
    this.aciklamaEn,
    this.tanitim,
    this.tanitimEn,
    required this.merkez,
    this.kapsamMerkezi,
    this.kapsamMetre = 30000,
    this.yakinlik = 15,
  });

  final String id;

  /// Ekranda görünen ad, ör. "Gaziantep".
  final String ad;

  /// Verinin şimdilik yoğunlaştığı yer, ör. "Kültür Yolu ve çevresi".
  final String aciklama;
  final String? aciklamaEn;

  /// Seçili dile göre açıklama.
  String get aciklamaYazisi => dil(aciklama, aciklamaEn ?? aciklama);

  /// Şehir sayfasının başındaki kısa tanıtım.
  final String? tanitim;
  final String? tanitimEn;
  String? get tanitimYazisi =>
      tanitim == null ? null : dil(tanitim!, tanitimEn ?? tanitim!);

  /// Uzaktan göz atarken haritanın açıldığı nokta.
  final LatLng merkez;

  /// Kapsam çemberinin merkezi; boşsa [merkez] kullanılır.
  final LatLng? kapsamMerkezi;

  /// Uzaktan göz atarken gösterilecek yerlerin merkeze en uzak mesafesi.
  /// Şehrin tamamını kapsayacak kadar geniş tutulur; bir sınır çizgisi
  /// değildir ve haritaya çizilmez.
  final double kapsamMetre;

  /// Uzaktan göz atarken haritanın yakınlaştırma düzeyi.
  final double yakinlik;

  /// Nokta bu şehrin kapsamında mı.
  bool iceriyorMu(LatLng p) =>
      metreArasi(kapsamMerkezi ?? merkez, p) <= kapsamMetre;
}

/// Verilen konumu kapsayan ilk şehir; hiçbiri kapsamıyorsa boş.
PilotBolge? bolgeBul(List<PilotBolge> bolgeler, LatLng? konum) {
  if (konum == null) return null;
  for (final b in bolgeler) {
    if (b.iceriyorMu(konum)) return b;
  }
  return null;
}
