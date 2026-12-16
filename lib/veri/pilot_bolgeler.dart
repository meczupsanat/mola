import 'package:latlong2/latlong.dart';

import '../model/pilot_bolge.dart';
import 'ornek_mekanlar.dart';

/// Gaziantep: veri şimdilik kaleden Zeugma'ya, Bey Mahallesi'nden
/// Tahmis'e uzanan Kültür Yolu'nda yoğun; şehrin geri kalanı doldukça
/// aynı yere eklenir.
const PilotBolge gaziantep = PilotBolge(
  id: 'gaziantep',
  ad: 'Gaziantep',
  aciklama: 'Kültür Yolu ve çevresi',
  aciklamaEn: 'Kültür Yolu (Culture Route) and around',
  merkez: gaziantepMerkez,
);

/// İstanbul: veri şimdilik Tarihi Yarımada'da; Kadıköy sonra gelecek.
const PilotBolge istanbul = PilotBolge(
  id: 'istanbul',
  ad: 'İstanbul',
  aciklama: 'Tarihi Yarımada',
  aciklamaEn: 'Historic Peninsula',
  merkez: LatLng(41.0082, 28.9784),
  kapsamMetre: 40000,
  yakinlik: 14,
);

/// Verisi hazır olan şehirler, sırasıyla.
const List<PilotBolge> pilotBolgeler = [gaziantep, istanbul];
