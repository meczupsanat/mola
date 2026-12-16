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

  /// En az bir yemek seçilen alerjenleri genel tarifinde içermiyor.
  uygunYemekVar,

  /// Bildiğimiz bütün yemekler seçilenlerden birini genelde içeriyor.
  hepsiIcerir,
}

MekanUyumu mekanUyumu(String mekanId, Set<Alerjen> hassasiyet) {
  final y = yemekleri(mekanId);
  if (hassasiyet.isEmpty || y.isEmpty) return MekanUyumu.bilinmiyor;
  final uygun = y.any((e) => yemekDikkat(e, hassasiyet).genelde.isEmpty);
  return uygun ? MekanUyumu.uygunYemekVar : MekanUyumu.hepsiIcerir;
}

/// Seçilenleri genel tarifinde içermeyen yemekler.
List<Yemek> icermeyenYemekler(String mekanId, Set<Alerjen> hassasiyet) => [
  for (final y in yemekleri(mekanId))
    if (yemekDikkat(y, hassasiyet).genelde.isEmpty) y,
];

String alerjenListesi(Iterable<Alerjen> a) => a.map((e) => e.kisa).join(', ');

/// Öneri satırına eklenen kısa ipucu; söylenecek bir şey yoksa boş.
String? alerjenIpucu(String mekanId, Set<Alerjen> hassasiyet) {
  if (mekanUyumu(mekanId, hassasiyet) != MekanUyumu.uygunYemekVar) {
    return null;
  }
  final y = icermeyenYemekler(mekanId, hassasiyet).first;
  return dil(
    '${y.ad} genelde seçtiklerini içermez, yine de sor',
    '${y.adEn} usually has none of your picks, still ask',
  );
}

const mutlakaSor =
    'Tarif mekâna göre değişebilir, aynı mutfakta bulaşma da olabilir. '
    'Yemeden önce mekâna mutlaka sor.';
const mutlakaSorEn =
    'Recipes differ between places and cross-contact can happen in the '
    'same kitchen. Always ask the staff before eating.';
