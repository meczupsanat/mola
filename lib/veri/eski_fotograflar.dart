import '../dil.dart';

/// "O zaman ve şimdi": bir yerin telif süresi dolmuş eski fotoğrafı.
/// Fotoğraflar Wikimedia Commons'tan, yalnız Commons'un kamu malı ya da
/// CC0 olarak işaretlediği dosyalardan seçildi (22 Aralık 2026) ve
/// assets/eski_foto altında uygulamayla gelir.
class EskiFoto {
  const EskiFoto({
    required this.tarih,
    required this.tr,
    required this.en,
    required this.ceken,
    required this.lisans,
    required this.commons,
  });

  /// Fotoğrafın tarihi, kaynağın verdiği gibi ("1888", "1880–1900").
  final String tarih;
  final String tr;
  final String en;
  final String ceken;

  /// Commons'taki lisans işareti: "Kamu malı" ya da "CC0".
  final String lisans;

  /// Fotoğrafın Wikimedia Commons sayfası.
  final String commons;

  String varlik(String id) => 'assets/eski_foto/$id.jpg';
  String get aciklama => dil(tr, en);
  String get imza => '$ceken · $tarih';
  String get kaynak => dil(
    'Wikimedia Commons, ${lisans == 'CC0' ? 'CC0' : 'kamu malı'}',
    'Wikimedia Commons, ${lisans == 'CC0' ? 'CC0' : 'public domain'}',
  );
}

const String _c = 'https://commons.wikimedia.org/wiki/File:';

const Map<String, EskiFoto> eskiFotograflar = {
  'ayasofya': EskiFoto(
    tarih: '1880–1900',
    tr: 'Ayasofya ve önündeki meydan.',
    en: 'Hagia Sophia and the square before it.',
    ceken: 'Abdullah Frères',
    lisans: 'Kamu malı',
    commons: '${_c}Ayas1.jpg',
  ),
  'suleymaniye-camii': EskiFoto(
    tarih: '1913',
    tr: 'Mahallenin damları üzerinden Süleymaniye.',
    en: 'The Süleymaniye above the rooftops of its neighbourhood.',
    ceken: 'Hermann Barth',
    lisans: 'Kamu malı',
    commons: '${_c}Mosqu%C3%A9e_de_Sule%C3%AFman_-_Barth_Hermann_-_1913.jpg',
  ),
  'osm-w23236783': EskiFoto(
    tarih: '1889–1900',
    tr: 'Galata Kulesi\'ne çıkan sokak.',
    en: 'The street leading up to the Galata Tower.',
    ceken: 'Sébah & Joaillier',
    lisans: 'Kamu malı',
    commons:
        '${_c}Tour_de_Galata_-_DPLA_-_4bb09cf261ef4e72ba4d845081787b3f.jpg',
  ),
  'sultanahmet-camii': EskiFoto(
    tarih: '1890',
    tr: 'Hipodromdan Sultanahmet Camii; solda Dikilitaş. Renklendirilmiş fotokrom baskı.',
    en: 'The Sultan Ahmed Mosque from the Hippodrome, with the Obelisk on the left; a coloured photochrom print.',
    ceken: 'Library of Congress',
    lisans: 'Kamu malı',
    commons:
        '${_c}Mosque_of_Sultan_Ahmet_I,_Istanbul,_Turkey_LOC_4210471537.jpg',
  ),
  'yeni-cami': EskiFoto(
    tarih: '1890',
    tr: 'Yeni Cami ve Eminönü çarşısı; renklendirilmiş fotokrom baskı.',
    en: 'The New Mosque and the Eminönü market; a coloured photochrom print.',
    ceken: 'Library of Congress',
    lisans: 'Kamu malı',
    commons:
        '${_c}Yeni_Cami_mosque_and_Emin%C3%B6n%C3%BC_bazaar,_Constantinople,_Turkey_LCCN2003653120.tif',
  ),
  'osm-w61736367': EskiFoto(
    tarih: '1870',
    tr: 'Denizden Beylerbeyi Sarayı.',
    en: 'Beylerbeyi Palace seen from the water.',
    ceken: 'Guillaume Berggren',
    lisans: 'Kamu malı',
    commons: '${_c}Palais_de_Beylerbey_-_G._Berggren._LCCN2003677057.tif',
  ),
  'rustem-pasa-camii': EskiFoto(
    tarih: '1888',
    tr: 'Caminin çinili son cemaat yeri.',
    en: 'The tiled portico of the mosque.',
    ceken: 'Sébah & Joaillier',
    lisans: 'Kamu malı',
    commons:
        '${_c}Cour_de_la_Mosqu%C3%A9e_Rustem-Pacha_-_S%C3%A9bah_%26_Joaillier._LCCN2003688282.jpg',
  ),
  'sultanahmet-meydani': EskiFoto(
    tarih: '1842–1844',
    tr:
        'Dikilitaş ve minareler, bir dagerreyotip. İstanbul\'da çekilmiş en '
        'erken fotoğraflardan biri.',
    en:
        'The obelisk and minarets, a daguerreotype; one of the earliest '
        'photographs taken in Istanbul.',
    ceken: 'Joseph-Philibert Girault de Prangey',
    lisans: 'Kamu malı',
    commons:
        '${_c}104._Constantinople._Hyppodr%C3%B4me_-_btv1b6903470t_(1_of_2).jpg',
  ),
  'osm-r7318154': EskiFoto(
    tarih: '1913',
    tr: 'Hisarın kulesi ve dibindeki ahşap ev; renkli otokrom.',
    en: 'The fortress tower and a wooden house below it; a colour autochrome.',
    ceken: 'Auguste Léon (Albert Kahn Müzesi)',
    lisans: 'CC0',
    commons: '${_c}Le_ch%C3%A2teau_-_A2314.jpg',
  ),
  'kucuk-ayasofya': EskiFoto(
    tarih: '1888',
    tr: 'Caminin içinden, kemerler ve üst galeri.',
    en: 'Inside the mosque: the arches and the upper gallery.',
    ceken: 'Sébah & Joaillier',
    lisans: 'Kamu malı',
    commons:
        '${_c}Petite_Ste_Sophie_-_S%C3%A9bah_%26_Joaillier._LCCN2004666789.jpg',
  ),
  'binbirdirek-sarnici': EskiFoto(
    tarih: '1913',
    tr: 'Sarnıcın içi, sütunlar arasından.',
    en: 'Inside the cistern, among the columns.',
    ceken: 'Hermann Barth',
    lisans: 'Kamu malı',
    commons: '${_c}Citerne_de_1001_Colonnes_-_Barth_Hermann_-_1913.jpg',
  ),
  'osm-w24826707': EskiFoto(
    tarih: '1913',
    tr: 'Denizden Dolmabahçe Sarayı.',
    en: 'Dolmabahçe Palace seen from the water.',
    ceken: 'Hermann Barth',
    lisans: 'Kamu malı',
    commons: '${_c}Palais_de_Dolma-Bagtch%C3%A9_-_Barth_Hermann_-_1913.jpg',
  ),
  'topkapi-sarayi': EskiFoto(
    tarih: '1880',
    tr:
        'Süleymaniye minaresinden Sarayburnu: solda ağaçlar arasında Topkapı '
        'Sarayı, sağda Ayasofya ve Nuruosmaniye.',
    en:
        'Seraglio Point from a Süleymaniye minaret: Topkapı Palace among the '
        'trees on the left, Hagia Sophia and Nuruosmaniye on the right.',
    ceken: 'Abdullah Frères',
    lisans: 'Kamu malı',
    commons:
        '${_c}Aerial_view_of_Istanbul_showing_Topkap%C4%B1_Saray%C4%B1_(palace),_and_Ayasofya_and_Nuruosmaniye_mosques;_probably_taken_from_a_minaret_of_the_S%C3%BCleymaniye_Camii_(mosque)_LCCN2003677080.jpg',
  ),
  'gaziantep-kalesi': EskiFoto(
    tarih: '1850',
    tr: 'Ovadan Ayıntap ve höyüğün üstündeki kale; fotoğraf değil, gravür.',
    en:
        'Ayntab and the citadel on its mound, seen from the plain; an '
        'engraving, not a photograph.',
    ceken: 'F. R. Chesney, London',
    lisans: 'Kamu malı',
    commons:
        '${_c}Ayntab_in_the_19th_century,_from_F._R._Chesney,_The_Expedition_for_the_Survey_of_the_Rivers_Euphrates_and_Tigris,_London_1850.jpg',
  ),
};
