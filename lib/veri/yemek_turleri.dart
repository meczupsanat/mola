import '../dil.dart';
import '../model/mekan.dart';

/// Yeme-içme yerlerinin gerçekte ne olduğu (22 Aralık 2026, Müslüm:
/// ortak bir ad uydurulmasın, her yerde kendi türü yazsın). Türler yerin
/// kendi özetinden alındı. Listede olmayan yer adından bulunur: belediye
/// ve Beltur tesisleri "Sosyal tesis", çay bahçeleri "Çay bahçesi".
const Map<String, (String, String)> yemekTurleri = {
  'tahmis-kahvesi': ('Tarihî kahvehane', 'Historic coffeehouse'),
  'imam-cagdas': ('Kebapçı ve baklavacı', 'Kebab and baklava house'),
  'firik-by-acioglu': ('Restoran', 'Restaurant'),
  'elmacipazari-gulluoglu': ('Baklavacı', 'Baklava shop'),
  'kebapci-halil-usta': ('Kebapçı', 'Kebab house'),
  'yesemek-gaziantep-mutfagi': ('Esnaf lokantası', 'Home-style eatery'),
  'havara-gogus-mutfagi': ('Restoran', 'Restaurant'),
  'culcuoglu-et-lokantasi': ('Et lokantası', 'Grill house'),
  'kadir-usta': ('Esnaf lokantası', 'Home-style eatery'),
  'citir-lahmacun': ('Lahmacuncu', 'Lahmacun house'),
  'yener-usta': ('Lokanta', 'Eatery'),
  'lokus-ciger': ('Ciğerci', 'Liver kebab house'),
  'cigerci-mustafa-kalealti': ('Ciğerci', 'Liver kebab house'),
  'mutfak-sanatlari-merkezi': ('Mutfak merkezi', 'Culinary centre'),
  'metanet-lokantasi': ('Lokanta', 'Eatery'),
  'katmerci-zekeriya-usta': ('Katmerci', 'Katmer shop'),
  'boztoprak-baklava': ('Baklavacı', 'Baklava shop'),
  'zeki-inal-baklava': ('Baklavacı', 'Baklava shop'),
  'kasap-selcuk-usta': ('Kasap ve ocakbaşı', 'Butcher and grill'),
  'kosk-kebap': ('Kebapçı', 'Kebab house'),
  'osm-n2433671856': ('Şarap evi', 'Wine house'),
  'osm-n12710222661': ('Balık lokantası', 'Fish restaurant'),
  'osm-n13598186745': ('Fırın', 'Bakery'),
  'osm-n4349017704': ('Pideci', 'Pide house'),
  'osm-n3127714813': ('Pastane', 'Patisserie'),
  'osm-n5718234621': ('Meyhane', 'Meyhane'),
  'osm-w276462508': ('Kebapçı', 'Kebab house'),
  'osm-n3194787808': ('Balık lokantası', 'Fish restaurant'),
  'kurukahveci-mehmet-efendi': ('Kahve kavurucu', 'Coffee roaster'),
  'vefa-bozacisi': ('Bozacı', 'Boza shop'),
  'orkide-pastanesi': ('Pastane', 'Patisserie'),
  'kervan-humus-tarsus': ('Humusçu', 'Hummus house'),
  'dondurmaci-halil': ('Dondurmacı ve cezeryeci', 'Ice cream and cezerye shop'),
  'gulnar-oteli-gastronomi-konagi': (
    'Belediye gastronomi konağı',
    'Municipal gastronomy house',
  ),
  'memos-tantuni-mersin': ('Tantunici', 'Tantuni house'),
};

/// Alkol servisi işinin merkezinde olan yerler (meyhane, şarap evi).
/// "Alkol servis edilen yerleri önerme" seçiliyken önerilmez.
const alkolluYerler = {'osm-n5718234621', 'osm-n2433671856'};

/// Yerin pinde ve pencerede yazan türü. Yeme-içme yerlerinde yerin
/// kendi türü, öbürlerinde genel tür adı.
String turYazisi(Mekan m) {
  if (m.tur != MekanTuru.molaNoktasi) return m.tur.etiket;
  final t = yemekTurleri[m.id];
  if (t != null) return dil(t.$1, t.$2);
  final ad = m.ad.toLowerCase();
  if (m.kamuTesisi && !ad.contains('çay bahçe') ||
      ad.contains('beltur') ||
      ad.contains('sosyal tesis') ||
      ad.contains('belediye')) {
    return dil('Sosyal tesis', 'Social facility');
  }
  if (ad.contains('çay bahçe')) return dil('Çay bahçesi', 'Tea garden');
  if (ad.contains('et lokanta')) return dil('Et lokantası', 'Meat restaurant');
  if (ad.contains('lokanta') ||
      ad.contains('ev yemek') ||
      ad.contains('esnaf')) {
    return dil('Esnaf lokantası', 'Tradesmen\'s restaurant');
  }
  return m.tur.etiket;
}
