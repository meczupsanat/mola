import 'dart:math' as math;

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
    this.acilisMerkezi,
    this.kapsamMerkezi,
    this.kapsamMetre = 30000,
    this.sinir,
    this.sinirPayiMetre = 2000,
    this.yakinlik = 15,
  });

  final String id;

  /// Ekranda görünen ad, ör. "Gaziantep".
  final String ad;

  /// Verinin şimdilik yoğunlaştığı yer, ör. "Silivri'den Şile'ye bütün şehir".
  final String aciklama;
  final String? aciklamaEn;

  /// Seçili dile göre açıklama.
  String get aciklamaYazisi => dil(aciklama, aciklamaEn ?? aciklama);

  /// Şehir sayfasının başındaki kısa tanıtım.
  final String? tanitim;
  final String? tanitimEn;
  String? get tanitimYazisi =>
      tanitim == null ? null : dil(tanitim!, tanitimEn ?? tanitim!);

  /// Şehrin merkezi; hava durumu ve yakınlık buradan ölçülür.
  final LatLng merkez;

  /// Bütün ilin göründüğü açılışta haritanın ortası; boşsa [merkez].
  final LatLng? acilisMerkezi;

  /// Uzaktan göz atarken haritanın ortası.
  LatLng get acilis => acilisMerkezi ?? merkez;

  /// Kapsam çemberinin merkezi; boşsa [merkez] kullanılır.
  final LatLng? kapsamMerkezi;

  /// Uzaktan göz atarken gösterilecek yerlerin merkeze en uzak mesafesi.
  /// Şehrin tamamını kapsayacak kadar geniş tutulur; bir sınır çizgisi
  /// değildir ve haritaya çizilmez.
  final double kapsamMetre;

  /// Şehrin gerçek sınırı (kapalı çokgenler); boşsa yalnız kapsam çemberi
  /// geçerlidir. Çember komşu illere taşıyorsa (Mersin: Adana, Karaman)
  /// kullanılır.
  final List<List<LatLng>>? sinir;

  /// Sınır çizgisi yaklaşık olduğu için dışında tanınan pay; kıyı ve
  /// adacıklar da böylece içeride kalır.
  final double sinirPayiMetre;

  /// Uzaktan göz atarken haritanın yakınlaştırma düzeyi.
  final double yakinlik;

  /// Nokta bu şehrin kapsamında mı.
  bool iceriyorMu(LatLng p) {
    if (metreArasi(kapsamMerkezi ?? merkez, p) > kapsamMetre) return false;
    final s = sinir;
    return s == null ||
        s.any((h) => _cokgende(h, p) || _uzaklik(h, p) <= sinirPayiMetre);
  }
}

/// Noktadan doğuya çizilen ışın çokgeni tek sayıda kesiyorsa içeridedir.
bool _cokgende(List<LatLng> s, LatLng p) {
  var icinde = false;
  for (var i = 0, j = s.length - 1; i < s.length; j = i++) {
    final a = s[i], b = s[j];
    if ((a.latitude > p.latitude) != (b.latitude > p.latitude) &&
        p.longitude <
            (b.longitude - a.longitude) *
                    (p.latitude - a.latitude) /
                    (b.latitude - a.latitude) +
                a.longitude) {
      icinde = !icinde;
    }
  }
  return icinde;
}

/// Noktanın çokgenin kenarlarına en kısa uzaklığı (metre).
double _uzaklik(List<LatLng> s, LatLng p) {
  const enlemMetre = 111000.0;
  final boylamMetre = 111320.0 * math.cos(p.latitude * math.pi / 180);
  double x(LatLng n) => (n.longitude - p.longitude) * boylamMetre;
  double y(LatLng n) => (n.latitude - p.latitude) * enlemMetre;
  var enAz = double.infinity;
  for (var i = 0, j = s.length - 1; i < s.length; j = i++) {
    final ax = x(s[j]), ay = y(s[j]);
    final dx = x(s[i]) - ax, dy = y(s[i]) - ay;
    final boy = dx * dx + dy * dy;
    final t = boy == 0 ? 0.0 : (-(ax * dx + ay * dy) / boy).clamp(0.0, 1.0);
    final ux = ax + t * dx, uy = ay + t * dy;
    enAz = math.min(enAz, math.sqrt(ux * ux + uy * uy));
  }
  return enAz;
}

/// Verilen konumu kapsayan ilk şehir; hiçbiri kapsamıyorsa boş.
PilotBolge? bolgeBul(List<PilotBolge> bolgeler, LatLng? konum) {
  if (konum == null) return null;
  for (final b in bolgeler) {
    if (b.iceriyorMu(konum)) return b;
  }
  return null;
}
