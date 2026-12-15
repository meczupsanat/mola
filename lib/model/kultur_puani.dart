/// MOLA Kültür Kriteri'ne göre bir yerin kültürel değer puanı (0–10).
///
/// Beş alt ölçüt (12 Aralık 2026'da onaylandı):
/// - Tarihî derinlik 0–3 (yeme-içmede "Gelenek ve tarif sürekliliği" 0–3)
/// - Resmî tanınırlık 0–2
/// - Yerel kimliği temsil 0–2
/// - Hikâye gücü 0–2
/// - Özgünlük 0–1
class KulturPuani {
  KulturPuani({
    required this.derinlik,
    required this.resmiTaninirlik,
    required this.yerelKimlik,
    required this.hikayeGucu,
    required this.ozgunluk,
  }) {
    _aralikta('derinlik', derinlik, 3);
    _aralikta('resmiTaninirlik', resmiTaninirlik, 2);
    _aralikta('yerelKimlik', yerelKimlik, 2);
    _aralikta('hikayeGucu', hikayeGucu, 2);
    _aralikta('ozgunluk', ozgunluk, 1);
  }

  /// Tarihî derinlik; yeme-içme mola noktalarında gelenek ve tarif sürekliliği.
  final int derinlik;
  final int resmiTaninirlik;
  final int yerelKimlik;
  final int hikayeGucu;
  final int ozgunluk;

  int get toplam =>
      derinlik + resmiTaninirlik + yerelKimlik + hikayeGucu + ozgunluk;

  /// Kriterdeki eşik kuralı:
  /// 8–10 girer [Karar], 6–7 elle bakılır [Karar], 0–5 girmez [Öneri].
  KriterKarari get karar {
    final t = toplam;
    if (t >= 8) return KriterKarari.girer;
    if (t >= 6) return KriterKarari.elleBakilir;
    return KriterKarari.girmez;
  }

  static void _aralikta(String ad, int deger, int ust) {
    if (deger < 0 || deger > ust) {
      throw ArgumentError.value(deger, ad, '0 ile $ust arasında olmalı');
    }
  }
}

enum KriterKarari { girer, elleBakilir, girmez }
