import 'dart:math' as math;

/// Ziyaretçilerin değerlendirdiği başlıklar.
enum DegerlendirmeBasligi { kultur, deneyim, erisilebilirlik, fiyat, lezzet }

/// Değerlendirme ölçeği: 1 Kötü, 2 İdare eder, 3 İyi, 4 Çok iyi.
const degerlendirmeEnAz = 1, degerlendirmeEnCok = 4;

/// Başlangıç puanının kaç değerlendirme kadar ağırlığı olduğu. 5 iken 20
/// değerlendirmeden sonra puanın beşte dördünü ziyaretçiler belirler.
const baslangicAgirligi = 5;

/// Sunucudan gelen bir yerin değerlendirme özeti.
class DegerlendirmeOzeti {
  const DegerlendirmeOzeti({
    this.kisi = 0,
    this.basliklar = const {},
    this.benim = const {},
  });

  /// Değerlendiren kişi sayısı; 3'ten azsa sunucu 0 der.
  final int kisi;

  /// Başlık başına ortalama (1-4); en az 3 kişinin değerlendirdiği başlıklar.
  final Map<DegerlendirmeBasligi, double> basliklar;

  /// Bu hesabın kendi değerlendirmesi.
  final Map<DegerlendirmeBasligi, int> benim;

  static DegerlendirmeBasligi? _baslik(String ad) =>
      DegerlendirmeBasligi.values.where((b) => b.name == ad).firstOrNull;

  factory DegerlendirmeOzeti.jsondan(Map<String, dynamic> j) {
    final b = <DegerlendirmeBasligi, double>{};
    for (final e in (j['basliklar'] as Map? ?? const {}).entries) {
      final k = _baslik('${e.key}');
      if (k != null && e.value is num) b[k] = (e.value as num).toDouble();
    }
    final m = <DegerlendirmeBasligi, int>{};
    for (final e in (j['benim'] as Map? ?? const {}).entries) {
      final k = _baslik('${e.key}');
      if (k != null && e.value is num) m[k] = (e.value as num).toInt();
    }
    return DegerlendirmeOzeti(
      kisi: (j['kisi'] as num? ?? 0).toInt(),
      basliklar: b,
      benim: m,
    );
  }

  /// Ziyaretçilerin 10 üzerinden puanı; özet yoksa null.
  double? get ziyaretciPuani {
    if (kisi < 3 || basliklar.isEmpty) return null;
    final ort =
        basliklar.values.reduce((a, b) => a + b) / basliklar.values.length;
    return (ort - degerlendirmeEnAz) /
        (degerlendirmeEnCok - degerlendirmeEnAz) *
        10;
  }
}

/// Gösterilecek MOLA puanı (0-10): başlangıç puanı ile ziyaretçi puanının
/// ağırlıklı ortalaması. Değerlendirme arttıkça ziyaretçilerin payı büyür.
double? molaPuani({int? baslangic, DegerlendirmeOzeti? ozet}) {
  final z = ozet?.ziyaretciPuani;
  if (z == null) return baslangic?.toDouble();
  if (baslangic == null) return z;
  final n = ozet!.kisi;
  final p = (baslangicAgirligi * baslangic + n * z) / (baslangicAgirligi + n);
  return math.max(0, math.min(10, p));
}

/// Ölçekteki bir değerin adı.
String degerAdiTr(int d) => switch (d) {
  1 => 'Kötü',
  2 => 'İdare eder',
  3 => 'İyi',
  _ => 'Çok iyi',
};

String degerAdiEn(int d) => switch (d) {
  1 => 'Poor',
  2 => 'Fair',
  3 => 'Good',
  _ => 'Very good',
};
