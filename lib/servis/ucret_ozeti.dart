/// Ücret yazısını yer penceresindeki küçük çerçeveye sığan kısa bir özet ile
/// geri kalan ayrıntıya ayırır: "Yetişkin 200 TL, yabancı ziyaretçi 12 €." ve
/// "18 yaş altı ... (turkishmuseums.com, Aralık 2026)".
///
/// Özet ilk cümlede, noktalı virgülde ya da parantezde biter. Kalan parça tek
/// başına anlamlı değilse ayrıntıda yazının tamamı döner; bilgi kaybolmaz.
(String ozet, String? ayrinti) ucretOzeti(String yazi) {
  final tam = yazi.trim();
  final son = _bitis
      .allMatches(tam)
      .where((m) => !_kisaltmaMi(tam, m))
      .firstOrNull;
  if (son == null) return (_kisalt(_noktasiz(tam)), null);
  final ozet = _kisalt(_noktasiz(tam.substring(0, son.start)));
  final kalan = tam.substring(son.end).trim();
  if (kalan.isEmpty) return (ozet, null);
  // Yalnız kaynağın adı kaldıysa neyin kaynağı olduğu da yazar.
  final kendiBasina = son[0]!.startsWith('.') && !kalan.startsWith('(');
  return (ozet, kendiBasina ? kalan : tam);
}

/// Cümle sonu, noktalı virgül ya da parantez başı.
final _bitis = RegExp(r'\.\s+|;\s+|\s+(?=\()');

/// "T.C. vatandaşı" ya da "Sk. 5" cümle sonu değildir: noktadan önce tek
/// harf durur ya da arkadan küçük harf gelir.
bool _kisaltmaMi(String s, Match m) {
  if (!m[0]!.startsWith('.')) return false;
  final once = s.substring(0, m.start);
  if (RegExp(r'(^|[\s.(])\p{L}$', unicode: true).hasMatch(once)) return true;
  return RegExp(r'^\p{Ll}', unicode: true).hasMatch(s.substring(m.end));
}

String _noktasiz(String s) => s.trim().replaceFirst(RegExp(r'\.$'), '');

/// Çerçevede yer açar: "yabancı ziyaretçi 12 €" yerine "yabancı 12 €".
String _kisalt(String s) => s.replaceAllMapped(
  RegExp(r'([Yy])abancı ziyaretçi(?=\s\d)'),
  (m) => '${m[1]}abancı',
);
