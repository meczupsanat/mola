import '../dil.dart';
import '../model/mekan.dart';
import '../veri/semtler.dart';

/// Şehir defterinde bir semtin sayfası: o semtteki bütün MOLA yerleri ve
/// kaçına uğranıldığı. Semti bilinmeyen yerler "Diğer yerler" sayfasında.
class SemtSayfasi {
  SemtSayfasi({
    required this.ad,
    required this.ilce,
    required this.gezilen,
    required this.gezilmeyen,
    required this.son,
  });

  /// Semt (mahalle) adı; bilinmiyorsa null.
  final String? ad;
  final String? ilce;

  /// Uğranan yerler, en yenisi önce.
  final List<Mekan> gezilen;
  final List<Mekan> gezilmeyen;

  /// Bu semtteki en son uğrama.
  final DateTime? son;

  int get toplam => gezilen.length + gezilmeyen.length;
  bool get tamam => gezilmeyen.isEmpty;

  String get baslik => ad ?? ceviri.digerYerler;

  String get sayi => tamam
      ? (toplam == 1 ? ceviri.tekYeriTamam : ceviri.m0YerinHepsiTamam(toplam))
      : ceviri.m0Yerin1Tanesi(toplam, gezilen.length);
}

/// "Balat Mahallesi" gibi adları "Balat" olarak gösterir.
String semtAdi(String ad) {
  for (final ek in const [' Mahallesi', ' Mah.', ' mahallesi']) {
    if (ad.endsWith(ek)) return ad.substring(0, ad.length - ek.length).trim();
  }
  return ad;
}

/// Uğranılmış en az bir yeri olan semtlerin sayfaları, en son uğranan
/// semt önce. [semtler] verilmezse OpenStreetMap'ten bulunan liste kullanılır.
List<SemtSayfasi> semtSayfalari({
  required List<Mekan> yerler,
  required DateTime? Function(String id) ugrama,
  required bool Function(String id) ugrandiMi,
  Map<String, (String?, String?)> semtler = yerSemtleri,
}) {
  final gruplar = <String, List<Mekan>>{};
  final ilceler = <String, String?>{};
  for (final m in yerler) {
    // Semt sayfası "gezilmeyen" diye tehlikeli yere çağırmaz.
    if (m.tehlikeli) continue;
    final (mahalle, ilce) = semtler[m.id] ?? (null, null);
    final ad = mahalle == null ? '' : semtAdi(mahalle);
    final anahtar = ad.isEmpty ? '' : '$ad|${ilce ?? ''}';
    gruplar.putIfAbsent(anahtar, () => []).add(m);
    // "Diğer yerler" birçok ilçeden yer toplar; altına tek ilçe yazılmaz.
    ilceler[anahtar] = anahtar.isEmpty ? null : ilce;
  }
  final sayfalar = <SemtSayfasi>[];
  for (final MapEntry(key: anahtar, value: liste) in gruplar.entries) {
    final gezilen = [
      for (final m in liste)
        if (ugrandiMi(m.id)) m,
    ];
    if (gezilen.isEmpty) continue;
    final gezilmeyen = [
      for (final m in liste)
        if (!ugrandiMi(m.id)) m,
    ];
    gezilen.sort((a, b) {
      final za = ugrama(a.id), zb = ugrama(b.id);
      if (za == null && zb == null) return a.ad.compareTo(b.ad);
      if (za == null) return 1;
      if (zb == null) return -1;
      return zb.compareTo(za);
    });
    sayfalar.add(
      SemtSayfasi(
        ad: anahtar.isEmpty ? null : anahtar.split('|').first,
        ilce: ilceler[anahtar],
        gezilen: gezilen,
        gezilmeyen: gezilmeyen,
        son: ugrama(gezilen.first.id),
      ),
    );
  }
  sayfalar.sort((a, b) {
    // "Diğer yerler" en sonda.
    if (a.ad == null) return 1;
    if (b.ad == null) return -1;
    final za = a.son, zb = b.son;
    if (za == null && zb == null) return a.baslik.compareTo(b.baslik);
    if (za == null) return 1;
    if (zb == null) return -1;
    return zb.compareTo(za);
  });
  return sayfalar;
}
