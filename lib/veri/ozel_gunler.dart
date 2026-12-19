import '../dil.dart';

/// Yerlere bağlı yıl dönümleri. O gün geldiğinde bağlı yer öneride ilk
/// sıraya geçer ve bildirim o günle açılır. Yalnız kaynağı olan tarihler
/// yazılır.
class OzelGun {
  const OzelGun({
    required this.ay,
    required this.gun,
    required this.mekanlar,
    required this.metin,
    required this.metinEn,
    required this.kaynak,
  });

  final int ay;
  final int gun;

  /// Bu güne bağlı yerlerin kimlikleri.
  final Set<String> mekanlar;
  final String metin;
  final String metinEn;
  final String kaynak;

  String get yazi => dil(metin, metinEn);

  bool bugunMu(DateTime t) => t.month == ay && t.day == gun;
}

const ozelGunler = <OzelGun>[
  OzelGun(
    ay: 12,
    gun: 25,
    mekanlar: {'panorama-25-aralik-muzesi', 'sehitler-abidesi'},
    metin: 'Bugün Gaziantep\'in kurtuluşunun yıl dönümü (25 Aralık 1921).',
    metinEn:
        'Today is the anniversary of Gaziantep\'s liberation '
        '(25 December 1921).',
    kaynak: 'TÜBA, Kurtuluş Savaşı\'nda Gaziantep; Haber7, 25 Aralık 2024',
  ),
  OzelGun(
    ay: 1,
    gun: 3,
    mekanlar: {'mersin-kent-tarihi-muzesi'},
    metin: 'Bugün Mersin\'in kurtuluşunun yıl dönümü (3 Ocak 1922).',
    metinEn:
        'Today is the anniversary of Mersin\'s liberation '
        '(3 January 1922).',
    kaynak: 'T.C. Aile ve Sosyal Hizmetler Bakanlığı Mersin; Haberler.com',
  ),
  OzelGun(
    ay: 10,
    gun: 6,
    mekanlar: {'osm-n2329194003'},
    metin: 'Bugün İstanbul\'un kurtuluşunun yıl dönümü (6 Ekim 1923).',
    metinEn:
        'Today is the anniversary of Istanbul\'s liberation '
        '(6 October 1923).',
    kaynak: 'Cumhuriyet, NTV, Sözcü; anma Taksim\'de yapılır',
  ),
];

/// [t] gününe ait özel günler.
List<OzelGun> bugunkuOzelGunler(DateTime t) => [
  for (final g in ozelGunler)
    if (g.bugunMu(t)) g,
];

/// [mekanId] bugün özel bir güne bağlıysa o gün.
OzelGun? mekaninOzelGunu(String mekanId, DateTime t) {
  for (final g in bugunkuOzelGunler(t)) {
    if (g.mekanlar.contains(mekanId)) return g;
  }
  return null;
}
