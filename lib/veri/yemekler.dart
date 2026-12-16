import '../model/alerjen.dart';

/// Yemek kataloğu. Yalnız verimizdeki yerlerin kendi metinlerinde adı geçen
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
    genelde: {Alerjen.sut},
    olabilir: _lavas,
  ),
  'patlican-kebabi': Yemek(
    id: 'patlican-kebabi',
    ad: 'Patlıcan kebabı',
    adEn: 'Aubergine kebab',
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
    genelde: {Alerjen.gluten},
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
    olabilir: _lavas,
  ),
  'simit-kebabi': Yemek(
    id: 'simit-kebabi',
    ad: 'Simit kebabı',
    adEn: 'Simit kebab (with fine bulgur)',
    genelde: {Alerjen.gluten},
  ),
  'kiyma-kebabi': Yemek(
    id: 'kiyma-kebabi',
    ad: 'Kıyma kebabı',
    adEn: 'Minced meat kebab',
    olabilir: _lavas,
  ),
  'beyran': Yemek(
    id: 'beyran',
    ad: 'Beyran',
    adEn: 'Beyran (lamb and rice soup)',
  ),
  'sogan-kebabi': Yemek(
    id: 'sogan-kebabi',
    ad: 'Soğan kebabı',
    adEn: 'Onion kebab',
    olabilir: _lavas,
  ),
  'lahmacun': Yemek(
    id: 'lahmacun',
    ad: 'Lahmacun',
    adEn: 'Lahmacun',
    genelde: {Alerjen.gluten},
    olabilir: {Alerjen.sut},
  ),
  'kelle-paca': Yemek(
    id: 'kelle-paca',
    ad: 'Kelle paça çorbası',
    adEn: 'Kelle paça soup',
    olabilir: {Alerjen.gluten, Alerjen.yumurta},
  ),
  'kulbasti': Yemek(
    id: 'kulbasti',
    ad: 'Kuzu kulbastı',
    adEn: 'Lamb cutlet',
    olabilir: _lavas,
  ),
  'ciger-kebabi': Yemek(
    id: 'ciger-kebabi',
    ad: 'Ciğer kebabı',
    adEn: 'Liver kebab',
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
};

/// Yerlerin metinlerinde adı geçen yemekleri.
const mekanYemekleri = <String, List<String>>{
  'tahmis-kahvesi': ['turk-kahvesi'],
  'kurukahveci-mehmet-efendi': ['turk-kahvesi'],
  'imam-cagdas': ['alinazik', 'patlican-kebabi', 'baklava'],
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
};

/// Menüsü sık değişen yerler: yemek yemek alerjen bilgisi verilemez.
const menusuDegisenler = {
  'havara-gogus-mutfagi',
  'mutfak-sanatlari-merkezi',
  'yesemek-gaziantep-mutfagi',
};

const alerjenKaynagi =
    'Alerjen grupları: Türk Gıda Kodeksi Etiketleme Yönetmeliği Ek-1. '
    'İçerik: yemeğin bilinen genel tarifi.';
