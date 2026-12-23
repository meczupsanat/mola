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
  // İlçelerdeki Roma köprüleri ve anıt mezarlar için (Araban 61 km).
  kapsamMetre: 65000,
);

/// İstanbul: Tarihi Yarımada'da yoğun; Silivri'den Moda'ya uzanan hatta
/// yalnız öne çıkan tarihî ve kültürel yerler var.
const PilotBolge istanbul = PilotBolge(
  id: 'istanbul',
  ad: 'İstanbul',
  aciklama: 'Tarihi Yarımada ve Silivri-Moda hattı',
  aciklamaEn: 'Historic Peninsula and the Silivri-Moda line',
  tanitim:
      'İstanbul\'un Tarihi Alanları 1985\'ten beri UNESCO Dünya Mirası '
      'Listesi\'nde. Silivri Kalesi\'nden Sinan\'ın köprülerine, Yedikule\'den '
      'Moda İskelesi\'ne bir kültür hattı.',
  tanitimEn:
      'The Historic Areas of Istanbul have been a UNESCO World Heritage site '
      'since 1985. A culture line runs from Silivri Castle past Sinan\'s '
      'bridges and Yedikule to Moda Pier.',
  merkez: LatLng(41.0082, 28.9784),
  kapsamMetre: 66000,
  yakinlik: 14,
);

/// Mersin: veri şimdilik şehir merkezinde (Akdeniz, Yenişehir, Toroslar).
const PilotBolge mersin = PilotBolge(
  id: 'mersin',
  ad: 'Mersin',
  aciklama: 'Şehir merkezi',
  aciklamaEn: 'City centre',
  tanitim:
      'Şehrin ortasında dokuz bin yıllık Yumuktepe Höyüğü, sahile yakın '
      'müzeler ve Uray Caddesi\'nin 19. yüzyıl kiliseleri.',
  tanitimEn:
      'The nine-thousand-year-old Yumuktepe mound in the middle of the city, '
      'museums near the shore and the 19th-century churches of Uray Street.',
  merkez: LatLng(36.7955, 34.6200),
  kapsamMetre: 15000,
);

/// Verisi hazır olan şehirler, sırasıyla.
const List<PilotBolge> pilotBolgeler = [gaziantep, istanbul, mersin];
