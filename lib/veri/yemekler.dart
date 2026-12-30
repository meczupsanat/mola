import '../model/alerjen.dart';

/// Yemek kataloğu. Etli yemeklerde "et" (Alerjen.et) genel tarife göre
/// işaretli; vejetaryen ve vegan seçimi bunu kullanır.
/// Yalnız verimizdeki yerlerin kendi metinlerinde adı geçen
/// yemekler var. Alerjenler yemeğin bilinen genel tarifinden; mekânın
/// kendi tarifi farklı olabilir.
const _lavas = {Alerjen.gluten};

const yemekKatalogu = <String, Yemek>{
  'turk-kahvesi': Yemek(
    id: 'turk-kahvesi',
    ad: 'Türk kahvesi',
    adEn: 'Turkish coffee',
  ),
  'alinazik': Yemek(
    id: 'alinazik',
    ad: 'Alinazik',
    adEn: 'Alinazik',
    genelde: {Alerjen.et, Alerjen.sut},
    olabilir: _lavas,
  ),
  'patlican-kebabi': Yemek(
    id: 'patlican-kebabi',
    ad: 'Patlıcan kebabı',
    adEn: 'Aubergine kebab',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'baklava': Yemek(
    id: 'baklava',
    ad: 'Baklava',
    adEn: 'Baklava',
    genelde: {Alerjen.gluten, Alerjen.sut, Alerjen.kuruyemis},
    olabilir: {Alerjen.yumurta},
  ),
  'bey-kebabi': Yemek(
    id: 'bey-kebabi',
    ad: 'Bey kebabı',
    adEn: 'Bey kebab',
    genelde: {Alerjen.et, Alerjen.gluten},
    olabilir: {Alerjen.sut},
  ),
  'humus': Yemek(
    id: 'humus',
    ad: 'Humus',
    adEn: 'Hummus',
    genelde: {Alerjen.susam},
  ),
  'kusleme': Yemek(
    id: 'kusleme',
    ad: 'Küşleme',
    adEn: 'Küşleme (lamb fillet)',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'simit-kebabi': Yemek(
    id: 'simit-kebabi',
    ad: 'Simit kebabı',
    adEn: 'Simit kebab (with fine bulgur)',
    genelde: {Alerjen.et, Alerjen.gluten},
  ),
  'kiyma-kebabi': Yemek(
    id: 'kiyma-kebabi',
    ad: 'Kıyma kebabı',
    adEn: 'Minced meat kebab',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'beyran': Yemek(
    id: 'beyran',
    ad: 'Beyran',
    adEn: 'Beyran (lamb and rice soup)',
    genelde: {Alerjen.et},
  ),
  'sogan-kebabi': Yemek(
    id: 'sogan-kebabi',
    ad: 'Soğan kebabı',
    adEn: 'Onion kebab',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'lahmacun': Yemek(
    id: 'lahmacun',
    ad: 'Lahmacun',
    adEn: 'Lahmacun',
    genelde: {Alerjen.et, Alerjen.gluten},
    olabilir: {Alerjen.sut},
  ),
  'kelle-paca': Yemek(
    id: 'kelle-paca',
    ad: 'Kelle paça çorbası',
    adEn: 'Kelle paça soup',
    genelde: {Alerjen.et},
    olabilir: {Alerjen.gluten, Alerjen.yumurta},
  ),
  'kulbasti': Yemek(
    id: 'kulbasti',
    ad: 'Kuzu kulbastı',
    adEn: 'Lamb cutlet',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'ciger-kebabi': Yemek(
    id: 'ciger-kebabi',
    ad: 'Ciğer kebabı',
    adEn: 'Liver kebab',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'katmer': Yemek(
    id: 'katmer',
    ad: 'Katmer',
    adEn: 'Katmer',
    genelde: {Alerjen.gluten, Alerjen.sut, Alerjen.kuruyemis},
  ),
  'boza': Yemek(
    id: 'boza',
    ad: 'Boza',
    adEn: 'Boza',
    olabilir: {Alerjen.gluten},
  ),
  'tantuni': Yemek(
    id: 'tantuni',
    ad: 'Tantuni',
    adEn: 'Tantuni',
    genelde: {Alerjen.et},
    olabilir: _lavas,
  ),
  'cezerye': Yemek(
    id: 'cezerye',
    ad: 'Cezerye',
    adEn: 'Cezerye',
    genelde: {Alerjen.kuruyemis},
  ),
  'dondurma': Yemek(
    id: 'dondurma',
    ad: 'Dondurma',
    adEn: 'Ice cream',
    genelde: {Alerjen.sut},
    // Külah, fıstıklı ve yumurtalı çeşitler.
    olabilir: {Alerjen.gluten, Alerjen.kuruyemis, Alerjen.yumurta},
  ),
  // Kervan Humus: en sade çeşidi bile tereyağlı, pastırmalısı da var.
  'tereyagli-humus': Yemek(
    id: 'tereyagli-humus',
    ad: 'Tereyağlı sıcak humus',
    adEn: 'Hot hummus with butter',
    genelde: {Alerjen.susam, Alerjen.sut},
    olabilir: {Alerjen.et},
  ),
  'kerebic': Yemek(
    id: 'kerebic',
    ad: 'Kerebiç',
    adEn: 'Kerebiç',
    genelde: {Alerjen.gluten, Alerjen.kuruyemis},
  ),
};

/// Yerlerin metinlerinde adı geçen yemekleri.
const mekanYemekleri = <String, List<String>>{
  'tahmis-kahvesi': ['turk-kahvesi'],
  'kurukahveci-mehmet-efendi': ['turk-kahvesi'],
  'imam-cagdas': ['alinazik', 'patlican-kebabi', 'lahmacun', 'baklava'],
  'firik-by-acioglu': ['bey-kebabi', 'humus'],
  'elmacipazari-gulluoglu': ['baklava'],
  'kebapci-halil-usta': ['kusleme', 'simit-kebabi'],
  'yesemek-gaziantep-mutfagi': ['beyran', 'sogan-kebabi'],
  'culcuoglu-et-lokantasi': ['kiyma-kebabi', 'patlican-kebabi', 'simit-kebabi'],
  'kadir-usta': ['lahmacun', 'kusleme', 'alinazik'],
  'citir-lahmacun': ['lahmacun'],
  'yener-usta': ['kelle-paca', 'kulbasti'],
  'lokus-ciger': ['ciger-kebabi'],
  'cigerci-mustafa-kalealti': ['ciger-kebabi', 'katmer', 'lahmacun'],
  'metanet-lokantasi': ['beyran'],
  'katmerci-zekeriya-usta': ['katmer'],
  'vefa-bozacisi': ['boza'],
  'dondurmaci-halil': ['dondurma', 'cezerye', 'kerebic'],
  'memos-tantuni-mersin': ['tantuni'],
  'kervan-humus-tarsus': ['tereyagli-humus'],
  'orkide-pastanesi': ['katmer', 'dondurma'],
  'boztoprak-baklava': ['baklava'],
  'zeki-inal-baklava': ['baklava'],
  'kasap-selcuk-usta': ['kulbasti', 'kiyma-kebabi'],
  'kosk-kebap': ['kiyma-kebabi', 'simit-kebabi'],
};

/// Menüsü sık değişen yerler: yemek yemek alerjen bilgisi verilemez.
const menusuDegisenler = {
  'havara-gogus-mutfagi',
  'mutfak-sanatlari-merkezi',
  'yesemek-gaziantep-mutfagi',
  'gulnar-oteli-gastronomi-konagi',
  'denizden-restoran-mersin',
};

const alerjenKaynagi =
    'Alerjen grupları: Türk Gıda Kodeksi Etiketleme Yönetmeliği Ek-1. '
    'İçerik: yemeğin bilinen genel tarifi.';
