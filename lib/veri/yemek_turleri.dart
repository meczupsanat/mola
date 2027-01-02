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
  // İstanbul'un köklü yerleri (31 Aralık 2026).
  'pandeli': ('Tarihî lokanta', 'Historic restaurant'),
  'kanaat-lokantasi': ('Esnaf lokantası', 'Tradesmen\'s restaurant'),
  'yanyali-fehmi-lokantasi': ('Tarihî lokanta', 'Historic restaurant'),
  'haci-abdullah-lokantasi': ('Tarihî lokanta', 'Historic restaurant'),
  'sultanahmet-koftecisi': ('Köfteci', 'Köfte house'),
  'filibe-koftecisi': ('Köfteci', 'Köfte house'),
  'ali-baba-kuru-fasulye': ('Kuru fasulyeci', 'White bean house'),
  'siirt-seref-buryan': ('Büryancı', 'Büryan house'),
  'cafer-erol-kadikoy': ('Şekerci', 'Confectioner'),
  'haci-bekir-bahcekapi': ('Şekerci', 'Confectioner'),
  'uc-yildiz-sekerleme': ('Şekerci', 'Confectioner'),
  'bebek-badem-ezmesi': ('Şekerci', 'Confectioner'),
  'baylan-kadikoy': ('Pastane', 'Patisserie'),
  'inci-pastanesi': ('Pastane', 'Patisserie'),
  'hunkar-nisantasi': ('Tarihî lokanta', 'Historic restaurant'),
  'ayaspasa-rus-lokantasi': ('Rus lokantası', 'Russian restaurant'),
  '1924-istanbul': ('Rus lokantası', 'Russian restaurant'),
  'karakoy-gulluoglu': ('Baklavacı', 'Baklava shop'),
  'sariyer-borekcisi': ('Börekçi', 'Börek shop'),
  'mandabatmaz': ('Kahveci', 'Coffee house'),
  'agora-meyhanesi': ('Meyhane', 'Meyhane'),
  'hasanpasa-firini': ('Fırın', 'Bakery'),
  'ciya-sofrasi': ('Yöresel lokanta', 'Regional restaurant'),
  'develi-samatya': ('Kebapçı', 'Kebab house'),
  'fatih-sarmacisi': ('Tatlıcı', 'Dessert shop'),
  'nuri-toplar': ('Kahve kavurucu', 'Coffee roaster'),
  'asri-tursucu': ('Turşucu', 'Pickle shop'),
  'ozcan-tursu': ('Turşucu', 'Pickle shop'),
  'nato-lokantasi': ('Esnaf lokantası', 'Home-style eatery'),
  'safa-meyhanesi': ('Meyhane', 'Meyhane'),
  'yesilkoy-roma-dondurmacisi': ('Dondurmacı', 'Ice cream shop'),
  'karakoy-ozsut': ('Muhallebici', 'Milk pudding shop'),
  'matbah': ('Osmanlı mutfağı', 'Ottoman cuisine'),
  'sehzade-cag-kebap': ('Cağ kebapçı', 'Cağ kebab house'),
  'kuzguncuk-firini': ('Fırın', 'Bakery'),
  'goreme-muhallebicisi': ('Muhallebici', 'Milk pudding shop'),
  'hayvore': ('Karadeniz lokantası', 'Black Sea restaurant'),
  'cengelkoy-cinaralti': ('Çay bahçesi', 'Tea garden'),
  'cihangir-simit-firini': ('Simit fırını', 'Simit bakery'),
  'odabasi-ciborekcisi': ('Çiğbörekçi', 'Çiğbörek shop'),
  'giritli': ('Girit mutfağı', 'Cretan cuisine'),
  'madam-despina': ('Rum meyhanesi', 'Rum meyhane'),
  'jash': ('Ermeni mutfağı', 'Armenian cuisine'),
  'antiochia': ('Hatay mutfağı', 'Hatay cuisine'),
  'hacapuri-kadikoy': ('Gürcü mutfağı', 'Georgian cuisine'),
  'dubb-indian': ('Hint mutfağı', 'Indian cuisine'),
  'cok-cok-thai': ('Tay mutfağı', 'Thai cuisine'),
  'pizzeria-pera': ('İtalyan mutfağı', 'Italian cuisine'),
  'kafe-ara': ('Kahve', 'Café'),
  'neolokal': ('Yeni Anadolu mutfağı', 'New Anatolian cuisine'),
  'omac-gaziantep': ('Antep ev mutfağı', 'Antep home cooking'),
  'katmerci-abdo-usta': ('Katmerci', 'Katmer shop'),
  'sakip-usta': ('Beyrancı ve paçacı', 'Beyran and trotter soup house'),
  'kerebicci-hayri-usta': ('Kerebiççi', 'Kerebiç shop'),
  'bedii-usta-tarsus': ('Kebapçı', 'Kebab house'),
  'kiremithane-mersin': ('Akdeniz mutfağı', 'Mediterranean cuisine'),
  'balik-osman': ('Balık lokantası', 'Fish restaurant'),
  'arslan-silivri-yogurdu': ('Yoğurtçu', 'Yoghurt shop'),
  'kofteci-osman-silivri': ('Köfteci', 'Köfte house'),
  'cardak-koftecisi-silivri': ('Köfteci', 'Köfte house'),
  'buyukcekmece-ekmek-ici-koftecisi': ('Köfteci', 'Köfte house'),
  'ulusar-lokantasi': ('Esnaf lokantası', 'Home-style eatery'),
  'merkez-lokantasi-silivri': ('Esnaf lokantası', 'Home-style eatery'),
  'kelebek-restoran': ('Beyrancı ve paçacı', 'Beyran and paça house'),
  'kocak-baklava': ('Baklavacı', 'Baklava shop'),
  'durumcu-recep-usta': ('Dürümcü', 'Wrap shop'),
  'durumcu-habes': ('Dürümcü', 'Wrap shop'),
  'cigerci-ali-haydar': ('Ciğerci', 'Liver kebab house'),
  'kusbeoglu-dukkani': ('Yöresel ürün dükkânı', 'Local produce shop'),
  'sofioglu-tarsus': ('Lahmacuncu', 'Lahmacun house'),
  'sekerci-hasan-yozgat': ('Şekerci', 'Confectioner'),
  'sekerci-akif': ('Şekerci', 'Confectioner'),
  'havana-pasta-gofret': ('Pastane', 'Patisserie'),
  'tarsuslu-murat-usta': ('Çorbacı', 'Soup shop'),
  'yogurtcu-zekeriya': ('Yoğurtçu', 'Yoghurt shop'),
  'osmanin-yeri-karsambac': ('Karsambaççı', 'Snow-dessert shop'),
  'balikci-sabahattin': ('Balık lokantası', 'Fish restaurant'),
  'ali-baba-balik': ('Balık lokantası', 'Fish restaurant'),
  'kor-agop': ('Meyhane', 'Meyhane'),
  'cumhuriyet-meyhanesi': ('Meyhane', 'Meyhane'),
  'donerci-sahin-usta': ('Dönerci', 'Döner shop'),
  'day-day-pastanesi': ('Pastane', 'Patisserie'),
  'halil-lahmacun': ('Lahmacuncu', 'Lahmacun house'),
  'karadeniz-doner': ('Dönerci', 'Döner shop'),
  'petek-tursulari': ('Turşucu', 'Pickle shop'),
  'selvi-restoran': ('Esnaf lokantası', 'Home-style eatery'),
  'emek-kafe': ('Kıyı kahvesi', 'Waterside café'),
  'itimat-sekercisi': ('Şekerci', 'Confectioner'),
  'ustun-palmie': ('Pastane', 'Patisserie'),
  'savoy-pastanesi': ('Pastane', 'Patisserie'),
  'altan-sekerleme': ('Şekerci', 'Confectioner'),
  'beyaz-firin-kadikoy': ('Fırın ve pastane', 'Bakery and patisserie'),
  'hafiz-mustafa-bahcekapi': (
    'Şekerci ve tatlıcı',
    'Confectioner and dessert shop',
  ),
  'cemilzade-selamicesme': ('Şekerci', 'Confectioner'),
  'kanlica-ismail-aga-kahvesi': ('Tarihî kahvehane', 'Historic coffeehouse'),
};

/// Alkol servisi işinin merkezinde olan yerler (meyhane, şarap evi).
/// "Alkol servis edilen yerleri önerme" seçiliyken önerilmez.
const alkolluYerler = {
  'kor-agop',
  'cumhuriyet-meyhanesi',
  'balikci-sabahattin',
  'balik-osman',
  'ali-baba-balik',
  'selvi-restoran',
  'osm-n5718234621',
  'osm-n2433671856',
  'agora-meyhanesi',
  'ayaspasa-rus-lokantasi',
  '1924-istanbul',
  'safa-meyhanesi',
  'madam-despina',
  'jash',
};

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
