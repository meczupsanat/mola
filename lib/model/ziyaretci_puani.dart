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

/// Bir yerin ziyaretçi puanı ve son dönemlerdeki gidişi; bütün yerler
/// için tek istekte gelir (harita sıralaması ve askıya alma).
class PuanGidisi {
  const PuanGidisi({
    required this.kisi,
    required this.puan,
    this.son30,
    this.son30Kisi = 0,
    this.onceki,
    this.oncekiKisi = 0,
    int? askiKisi,
    double? askiPuan,
  }) : askiKisi = askiKisi ?? kisi,
       askiPuan = askiPuan ?? puan;

  /// Değerlendiren kişi sayısı (en az 3).
  final int kisi;

  /// Ziyaretçilerin 10 üzerinden puanı.
  final double puan;

  /// Son 30 günün puanı; 3 kişiden azsa null.
  final double? son30;
  final int son30Kisi;

  /// 31-90 gün öncesinin puanı; 3 kişiden azsa null.
  final double? onceki;
  final int oncekiKisi;

  /// Askıya almada sayılan değerlendirenler: yerde 7 gün içinde bulunmuş
  /// ve hesabı değerlendirdiği gün en az 7 günlük olanlar. son30 ve
  /// onceki de yalnız bunlardan hesaplanır.
  final int askiKisi;
  final double? askiPuan;

  static PuanGidisi? jsondan(Object? j) {
    if (j is! Map) return null;
    final kisi = (j['kisi'] as num?)?.toInt() ?? 0;
    final puan = (j['puan'] as num?)?.toDouble();
    if (kisi < 3 || puan == null) return null;
    return PuanGidisi(
      kisi: kisi,
      puan: puan,
      son30: (j['son30'] as num?)?.toDouble(),
      son30Kisi: (j['son30_kisi'] as num?)?.toInt() ?? 0,
      onceki: (j['onceki'] as num?)?.toDouble(),
      oncekiKisi: (j['onceki_kisi'] as num?)?.toInt() ?? 0,
      // Eski sunucu bu alanı vermezse hiçbir yer askıya alınmaz.
      askiKisi: (j['aski_kisi'] as num?)?.toInt() ?? 0,
      askiPuan: (j['aski_puan'] as num?)?.toDouble(),
    );
  }
}

/// İşletmenin haritadaki durumu (Müslüm, 19 Aralık 2026: "Önce askıya
/// alınır ve daha sonra düzelme sağlanmazsa haritanın dışında bırakılır").
enum IsletmeDurumu { normal, askida, cikarildi }

/// Askıya alma eşiği: MOLA puanı 10 üzerinden bunun altına düşen işletme.
const askiEsigi = 5.0;

/// Askıya almak için gereken en az değerlendiren sayısı; birkaç kötü
/// değerlendirme bir yeri hemen askıya almasın.
const askiIcinEnAzKisi = 10;

/// İşletmenin durumu. Son 30 günde ve ondan önceki 60 günde de puan
/// eşiğin altındaysa düzelme olmamıştır: yer haritadan çıkar. Yalnız
/// birleşik puan düştüyse askıya alınır.
IsletmeDurumu isletmeDurumu({int? baslangic, PuanGidisi? gidis}) {
  final aski = gidis?.askiPuan;
  if (gidis == null || aski == null || gidis.askiKisi < askiIcinEnAzKisi) {
    return IsletmeDurumu.normal;
  }
  final ozet = DegerlendirmeOzeti(
    kisi: gidis.askiKisi,
    basliklar: {DegerlendirmeBasligi.kultur: 1 + aski / 10 * 3},
  );
  final p = molaPuani(baslangic: baslangic, ozet: ozet) ?? 10;
  if (p >= askiEsigi) return IsletmeDurumu.normal;
  final s = gidis.son30, o = gidis.onceki;
  if (s != null &&
      o != null &&
      s < askiEsigi &&
      o < askiEsigi &&
      gidis.son30Kisi >= 5 &&
      gidis.oncekiKisi >= 5) {
    return IsletmeDurumu.cikarildi;
  }
  return IsletmeDurumu.askida;
}

/// Haritadaki sıralama için puan: ziyaretçi gidişi varsa birleşik MOLA
/// puanı, yoksa başlangıç puanı.
double siralamaPuani({int? baslangic, PuanGidisi? gidis}) {
  if (gidis == null) return (baslangic ?? 0).toDouble();
  final ozet = DegerlendirmeOzeti(
    kisi: gidis.kisi,
    basliklar: {DegerlendirmeBasligi.kultur: 1 + gidis.puan / 10 * 3},
  );
  return molaPuani(baslangic: baslangic, ozet: ozet) ?? 0;
}
