import '../dil.dart';
import '../model/alerjen.dart';
import '../veri/yemekler.dart';

List<Yemek> yemekleri(String mekanId) => [
  for (final id in mekanYemekleri[mekanId] ?? const <String>[])
    ?yemekKatalogu[id],
];

/// Bir yemeğin, seçilen hassasiyetlerle kesişimi.
({Set<Alerjen> genelde, Set<Alerjen> olabilir}) yemekDikkat(
  Yemek y,
  Set<Alerjen> hassasiyet,
) => (
  genelde: y.genelde.intersection(hassasiyet),
  olabilir: y.olabilir.intersection(hassasiyet),
);

enum MekanUyumu {
  /// Yemek bilgimiz yok ya da hassasiyet seçilmemiş.
  bilinmiyor,

  /// En az bir yemek seçilen alerjenleri ne genelde ne bazen içeriyor.
  uygunYemekVar,

  /// Hiçbir yemek tam uymuyor; ama en az biri seçilenleri yalnız "bazen"
  /// içeriyor. Öneride "içerebilir, mutlaka sor" denir, "uyar" denmez.
  sorulmali,

  /// Bildiğimiz bütün yemekler seçilenlerden birini genelde içeriyor.
  hepsiIcerir,
}

/// Yemeğin seçilenleri ne genelde ne bazen içermediği.
bool _temiz(Yemek y, Set<Alerjen> h) {
  final d = yemekDikkat(y, h);
  return d.genelde.isEmpty && d.olabilir.isEmpty;
}

MekanUyumu mekanUyumu(String mekanId, Set<Alerjen> hassasiyet) {
  // Menüsü sık değişen yerde elimizdeki yemekler o günün yemekleri olmayabilir;
  // "uyar" ya da "içerir" demeyiz.
  if (menusuDegisenler.contains(mekanId)) return MekanUyumu.bilinmiyor;
  final y = yemekleri(mekanId);
  if (hassasiyet.isEmpty || y.isEmpty) return MekanUyumu.bilinmiyor;
  if (y.any((e) => _temiz(e, hassasiyet))) return MekanUyumu.uygunYemekVar;
  if (y.any((e) => yemekDikkat(e, hassasiyet).genelde.isEmpty)) {
    return MekanUyumu.sorulmali;
  }
  return MekanUyumu.hepsiIcerir;
}

/// Seçilenleri ne genelde ne bazen içeren yemekler.
List<Yemek> icermeyenYemekler(String mekanId, Set<Alerjen> hassasiyet) => [
  for (final y in yemekleri(mekanId))
    if (_temiz(y, hassasiyet)) y,
];

String alerjenListesi(Iterable<Alerjen> a) => a.map((e) => e.kisa).join(', ');

/// Öneri satırına eklenen kısa ipucu; söylenecek bir şey yoksa boş.
String? alerjenIpucu(String mekanId, Set<Alerjen> hassasiyet) {
  switch (mekanUyumu(mekanId, hassasiyet)) {
    case MekanUyumu.uygunYemekVar:
      final y = icermeyenYemekler(mekanId, hassasiyet).first;
      if (arapcaMi) return '${y.adEn} يناسبك عادةً، لكن اسأل مع ذلك';
      return dil(
        '${y.ad} genelde sana uyar, yine de sor',
        '${y.adEn} usually suits you, still ask',
      );
    case MekanUyumu.sorulmali:
      final y = yemekleri(mekanId)
          .firstWhere((e) => yemekDikkat(e, hassasiyet).genelde.isEmpty);
      final o = alerjenListesi(yemekDikkat(y, hassasiyet).olabilir);
      if (arapcaMi) return '${y.adEn}: قد يحتوي على $o، اسأل دائمًا';
      return dil(
        '${y.ad}: $o içerebilir, mutlaka sor',
        '${y.adEn}: may contain $o, be sure to ask',
      );
    case MekanUyumu.bilinmiyor:
    case MekanUyumu.hepsiIcerir:
      return null;
  }
}

const mutlakaSor =
    'Tarif mekâna göre değişebilir, aynı mutfakta bulaşma da olabilir. '
    'Yemeden önce mekâna mutlaka sor.';
const mutlakaSorEn =
    'Recipes differ between places and cross-contact can happen in the '
    'same kitchen. Always ask the staff before eating.';
