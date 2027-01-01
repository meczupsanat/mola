import 'package:latlong2/latlong.dart';

import '../model/pilot_bolge.dart';
import 'sehir_sinirlari.dart';
import 'ornek_mekanlar.dart';

/// Gaziantep: veri şimdilik kaleden Zeugma'ya, Bey Mahallesi'nden
/// Tahmis'e uzanan Kültür Yolu'nda yoğun; şehrin geri kalanı doldukça
/// aynı yere eklenir.
const PilotBolge gaziantep = PilotBolge(
  id: 'gaziantep',
  ad: 'Gaziantep',
  aciklama: 'İslahiye\'den Karkamış\'a, Rumkale\'den Yesemek\'e bütün il',
  aciklamaEn: 'The whole province, from İslahiye to Karkamış and Rumkale',
  tanitim:
      'UNESCO Yaratıcı Şehirler Ağı\'nda 2015\'ten beri gastronomi şehri. '
      'Kale, hanlar ve bakırcılar çarşısı Kültür Yolu üzerinde yan yana.',
  tanitimEn:
      'A UNESCO Creative City of Gastronomy since 2015. The castle, the inns '
      'and the coppersmiths\' bazaar sit side by side on the Kültür Yolu.',
  merkez: gaziantepMerkez,
  // Çember yalnız kaba elemedir; şehri il sınırı belirler.
  kapsamMetre: 90000,
  sinir: gaziantepSiniri,
  sinirPayiMetre: 0,
  // Bütün il görünür (Müslüm, 1 Ocak 2027: "Gaziantep'i de diğer şehirler
  // gibi tam sınırına genişlet").
  acilisMerkezi: LatLng(37.09, 37.25),
  yakinlik: 8.25,
);

/// İstanbul: bütün il ve Adalar; yerler Tarihi Yarımada'da yoğun.
const PilotBolge istanbul = PilotBolge(
  id: 'istanbul',
  ad: 'İstanbul',
  aciklama: 'Silivri\'den Şile\'ye bütün şehir ve Adalar',
  aciklamaEn: 'The whole city from Silivri to Şile, and the islands',
  tanitim:
      'İstanbul\'un Tarihi Alanları 1985\'ten beri UNESCO Dünya Mirası '
      'Listesi\'nde. Silivri Kalesi\'nden Yedikule\'ye, Moda İskelesi\'nden '
      'Adalar\'a ve Şile Feneri\'ne uzanan bir kültür haritası.',
  tanitimEn:
      'The Historic Areas of Istanbul have been a UNESCO World Heritage site '
      'since 1985. The culture map runs from Silivri Castle to Yedikule, and '
      'from Moda Pier to the Princes\' Islands and Şile Lighthouse.',
  merkez: LatLng(41.0082, 28.9784),
  // Çember yalnız kaba elemedir; şehri il sınırı belirler.
  kapsamMetre: 110000,
  sinir: istanbulSiniri,
  // Bütün şehir görünür; ilçe grubuna dokununca yaklaşır (Müslüm, 31 Aralık
  // 2026: "harita daraltılmış gibi, onu açalım").
  yakinlik: 11,
);

/// Mersin: tüm Mersin ili (Tarsus'tan Anamur'a); harita şehir merkezinde açılır.
const PilotBolge mersin = PilotBolge(
  id: 'mersin',
  ad: 'Mersin',
  aciklama: 'Mersin, Tarsus, Erdemli, Silifke, Mut ve Anamur',
  aciklamaEn: 'Mersin, Tarsus, Erdemli, Silifke, Mut and Anamur',
  tanitim:
      'Yumuktepe\'den Tarsus\'a, Kızkalesi ve Kanlıdivane\'den Uzuncaburç, '
      'Alahan ve Anemurium\'a uzanan dokuz bin yıllık Kilikya mirası.',
  tanitimEn:
      'Nine thousand years of Cilician heritage stretching from Yumuktepe '
      'and Tarsus to Kızkalesi, Kanlıdivane, Uzuncaburç, Alahan and Anemurium.',
  merkez: LatLng(36.7955, 34.6200),
  kapsamMerkezi: LatLng(36.60, 33.92),
  // Çember yalnız kaba elemedir; şehri il sınırı belirler.
  kapsamMetre: 145000,
  sinir: mersinSiniri,
  acilisMerkezi: LatLng(36.71, 33.83),
  yakinlik: 7.5,
);

/// Verisi hazır olan şehirler, sırasıyla.
const List<PilotBolge> pilotBolgeler = [istanbul, gaziantep, mersin];
