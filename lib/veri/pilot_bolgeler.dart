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
  aciklamaEn: 'Kültür Yolu and around',
  tanitim:
      'UNESCO Yaratıcı Şehirler Ağı\'nda 2015\'ten beri gastronomi şehri. '
      'Kale, hanlar ve bakırcılar çarşısı Kültür Yolu üzerinde yan yana.',
  tanitimEn:
      'A UNESCO Creative City of Gastronomy since 2015. The castle, the inns '
      'and the coppersmiths\' bazaar sit side by side on the Kültür Yolu.',
  merkez: gaziantepMerkez,
);

/// İstanbul: veri şimdilik Tarihi Yarımada'da; Kadıköy sonra gelecek.
const PilotBolge istanbul = PilotBolge(
  id: 'istanbul',
  ad: 'İstanbul',
  aciklama: 'Tarihi Yarımada',
  aciklamaEn: 'Historic Peninsula',
  tanitim:
      'İstanbul\'un Tarihi Alanları 1985\'ten beri UNESCO Dünya Mirası '
      'Listesi\'nde. Bizans\'ın ve Osmanlı\'nın izleri birkaç sokak içinde.',
  tanitimEn:
      'The Historic Areas of Istanbul have been a UNESCO World Heritage site '
      'since 1985. Byzantine and Ottoman traces lie within a few streets.',
  merkez: LatLng(41.0082, 28.9784),
  kapsamMetre: 40000,
  yakinlik: 14,
);

/// Verisi hazır olan şehirler, sırasıyla.
const List<PilotBolge> pilotBolgeler = [gaziantep, istanbul];
