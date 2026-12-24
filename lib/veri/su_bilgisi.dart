import '../model/rahatlik.dart';

/// Şehirlerin şebeke suyu için resmî ağızdan söylenen, pilot bölge
/// kimliğine göre. Kaynağı olmayan şehir listede yoktur; uygulama
/// "resmî bir açıklama bulamadık" der.
const Map<String, SuBilgisi> suBilgileri = {
  'istanbul': SuBilgisi(
    tr:
        'İSKİ Genel Müdürü\'ne göre şebeke suyu güvenle içilebilir; yeter ki '
        'binanın deposu temiz, tesisatı eski olmasın (Kasım 2023).',
    en:
        'According to the head of İSKİ, the water utility, tap water is safe '
        'to drink as long as the building\'s tank is clean and its pipes are '
        'not old (November 2023).',
    kaynak: 'Cumhuriyet, 22 Kasım 2023 (İSKİ Genel Müdürü Şafak Başa)',
  ),
  'gaziantep': SuBilgisi(
    tr:
        'Sağlık Bakanı, Şubat 2023 depreminden sonra şehir merkezindeki '
        'şebeke suyunun içilebileceğini, Nurdağı ve İslahiye\'de içilmemesi '
        'gerektiğini söyledi. Daha yeni bir resmî açıklama bulamadık.',
    en:
        'After the February 2023 earthquake, the Health Minister said tap '
        'water in the city centre could be drunk, but not in Nurdağı and '
        'İslahiye. We found no more recent official statement.',
    kaynak: 'Türkiye Gazetesi, 26 Şubat 2023',
  ),
};
