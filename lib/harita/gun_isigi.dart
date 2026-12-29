import 'dart:math' as math;

/// Haritanın günün saatine göre ışığı.
///
/// Mapbox Standard stilinin dört ışığı vardır. Hangisinin yanacağı,
/// bulunulan yerin o günkü gün doğumu ve gün batımına göre seçilir; böylece
/// kışın erken kararan akşam da, yazın uzun gün de doğru görünür.
enum GunIsigi {
  safak('dawn'),
  gunduz('day'),
  aksam('dusk'),
  gece('night');

  const GunIsigi(this.mapboxAdi);

  /// Mapbox Standard stilindeki `lightPreset` değeri.
  final String mapboxAdi;
}

/// Gün doğumu ve batımı çevresinde şafak ya da akşam ışığının süreceği pay.
const isikGecisPayi = Duration(minutes: 45);

/// Verilen anda, verilen enlem ve boylamda gün doğumu ve gün batımı (UTC).
///
/// NOAA'nın sadeleştirilmiş güneş formülü kullanılır; hata birkaç dakikadır.
/// Kutup gününde ya da gecesinde güneş doğmaz veya batmazsa `null` döner.
({DateTime dogus, DateTime batis})? gunesSaatleri(
  DateTime an,
  double enlem,
  double boylam,
) {
  final utc = an.toUtc();
  final gun = DateTime.utc(utc.year, utc.month, utc.day);
  final yilinGunu = gun.difference(DateTime.utc(utc.year)).inDays + 1;
  final g = 2 * math.pi / 365 * (yilinGunu - 1);
  // Zaman denklemi (dakika) ve güneş sapması (radyan).
  final zamanDenklemi =
      229.18 *
      (0.000075 +
          0.001868 * math.cos(g) -
          0.032077 * math.sin(g) -
          0.014615 * math.cos(2 * g) -
          0.040849 * math.sin(2 * g));
  final sapma =
      0.006918 -
      0.399912 * math.cos(g) +
      0.070257 * math.sin(g) -
      0.006758 * math.cos(2 * g) +
      0.000907 * math.sin(2 * g) -
      0.002697 * math.cos(3 * g) +
      0.00148 * math.sin(3 * g);
  final fi = enlem * math.pi / 180;
  final cosSaatAcisi =
      math.cos(90.833 * math.pi / 180) / (math.cos(fi) * math.cos(sapma)) -
      math.tan(fi) * math.tan(sapma);
  if (!cosSaatAcisi.isFinite || cosSaatAcisi < -1 || cosSaatAcisi > 1) {
    return null;
  }
  final saatAcisi = math.acos(cosSaatAcisi) * 180 / math.pi;
  final ogle = 720 - 4 * boylam - zamanDenklemi;
  Duration dk(double d) => Duration(seconds: (d * 60).round());
  return (
    dogus: gun.add(dk(ogle - 4 * saatAcisi)),
    batis: gun.add(dk(ogle + 4 * saatAcisi)),
  );
}

/// Verilen anda haritanın ışığı.
GunIsigi gunIsigi(DateTime an, double enlem, double boylam) {
  final saatler = gunesSaatleri(an, enlem, boylam);
  final utc = an.toUtc();
  if (saatler == null) {
    // Kutup bölgeleri: yaz aylarında gündüz, kışın gece.
    final kuzeyYazi = utc.month >= 4 && utc.month <= 9;
    return (enlem >= 0) == kuzeyYazi ? GunIsigi.gunduz : GunIsigi.gece;
  }
  bool yakin(DateTime t) =>
      utc.isAfter(t.subtract(isikGecisPayi)) &&
      utc.isBefore(t.add(isikGecisPayi));
  if (yakin(saatler.dogus)) return GunIsigi.safak;
  if (yakin(saatler.batis)) return GunIsigi.aksam;
  // UTC günü yerel günden farklı olabilir (ör. doğuda sabah, UTC'de dün):
  // komşu günlerin gündüzü de denenir.
  for (final g in [
    gunesSaatleri(an.subtract(const Duration(days: 1)), enlem, boylam),
    gunesSaatleri(an.add(const Duration(days: 1)), enlem, boylam),
  ]) {
    if (g == null) continue;
    if (yakin(g.dogus)) return GunIsigi.safak;
    if (yakin(g.batis)) return GunIsigi.aksam;
    if (utc.isAfter(g.dogus) && utc.isBefore(g.batis)) return GunIsigi.gunduz;
  }
  if (utc.isAfter(saatler.dogus) && utc.isBefore(saatler.batis)) {
    return GunIsigi.gunduz;
  }
  return GunIsigi.gece;
}

/// Işığa göre yol renkleri: araç yolları geri çekilir, gündüz açık,
/// gece koyu tonlarda kalır.
Map<String, String> yolRenkleri(GunIsigi isik) => switch (isik) {
  GunIsigi.gunduz => const {
    'colorMotorways': '#C9CED4',
    'colorTrunks': '#C9CED4',
    'colorRoads': '#DADDE1',
  },
  GunIsigi.safak || GunIsigi.aksam => const {
    'colorMotorways': '#6B5B5A',
    'colorTrunks': '#6B5B5A',
    'colorRoads': '#7A6A66',
  },
  // Gece yolları uygulamanın gece mavisine yakın, lacivert tonda.
  GunIsigi.gece => const {
    'colorMotorways': '#2B3A6B',
    'colorTrunks': '#2B3A6B',
    'colorRoads': '#34467A',
  },
};
