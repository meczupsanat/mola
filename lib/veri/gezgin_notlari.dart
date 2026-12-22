import '../dil.dart';

/// Bir gezginin bir yer hakkında yazdığı. [aktarma] doğrudan alıntı
/// değil, sözlerin bir kaynaktan aktarılmış özetidir; tırnaksız gösterilir.
///
/// Kural (22 Aralık 2026): alıntılar yalnız kaynağı gösterilebilen
/// sözlerden seçilir; inanca, bir halka ya da bir yere hakaret eden,
/// alaycı ya da küçümseyen sözler girmez.
class GezginNotu {
  const GezginNotu({
    required this.gezgin,
    this.yil,
    this.baglamTr,
    this.baglamEn,
    required this.eserTr,
    required this.eserEn,
    required this.tr,
    required this.en,
    required this.kaynakAd,
    required this.kaynakAdres,
    this.aktarma = false,
  });

  final String gezgin;
  final int? yil;

  /// Alıntıdan önce gösterilen kısa bağlam, örneğin "Mevlid gecesi:".
  final String? baglamTr;
  final String? baglamEn;
  final String eserTr;
  final String eserEn;

  /// Türkçe çeviri ya da aktarma.
  final String tr;

  /// Özgün İngilizce söz ya da İngilizce aktarma.
  final String en;
  final String kaynakAd;
  final String kaynakAdres;
  final bool aktarma;

  String get metin {
    if (aktarma) return dil(tr, en);
    final b = baglamTr == null
        ? ''
        : '${dil(baglamTr!, baglamEn ?? baglamTr!)} ';
    return '$b“${dil(tr, en)}”';
  }

  String get imza =>
      '$gezgin${yil == null ? '' : ', $yil'} · ${dil(eserTr, eserEn)}';
}

const _twain = (
  'Mark Twain',
  'Yurtdışındaki Masumlar',
  'The Innocents Abroad',
  'The Innocents Abroad, 33. bölüm (Standard Ebooks)',
  'https://standardebooks.org/ebooks/mark-twain/the-innocents-abroad/text/chapter-33',
);
const _deAmicis = (
  'Edmondo De Amicis',
  'İstanbul',
  'Constantinople',
  'Edmondo De Amicis, Constantinople (Project Gutenberg)',
  'https://gutenberg.org/files/51728/51728-h/51728-h.htm',
);
const _ibnBattuta = (
  'İbn Battuta',
  'Seyahatname (Rıhle)',
  'Travels (Rihla)',
  'Ibn Battuta, Travels, çev. H. A. R. Gibb (Fordham Medieval Sourcebook)',
  'https://sourcebooks.web.fordham.edu/source/ibnbattuta-byzantium14C.asp',
);

/// Yer kimliğine göre gezgin notları.
final Map<String, GezginNotu> gezginNotlari = {
  'kapalicarsi': GezginNotu(
    gezgin: _twain.$1,
    yil: 1867,
    eserTr: _twain.$2,
    eserEn: _twain.$3,
    tr: 'Küçük dükkânlardan oluşan devasa bir arı kovanı.',
    en: 'A monstrous hive of little shops.',
    kaynakAd: _twain.$4,
    kaynakAdres: _twain.$5,
  ),
  'binbirdirek-sarnici': GezginNotu(
    gezgin: _twain.$1,
    yil: 1867,
    eserTr: _twain.$2,
    eserEn: _twain.$3,
    tr: 'Uzun, ince granit sütunlardan kusursuz bir orman.',
    en: 'A perfect wilderness of tall, slender, granite columns.',
    kaynakAd: _twain.$4,
    kaynakAdres: _twain.$5,
  ),
  'sultanahmet-camii': const GezginNotu(
    gezgin: 'Hans Christian Andersen',
    yil: 1841,
    eserTr: 'Bir Şairin Çarşısı',
    eserEn: 'A Poet\'s Bazaar',
    baglamTr: 'Mevlid gecesi, kandiller yanarken:',
    baglamEn: 'On the night of the Mawlid, with the lamps lit:',
    tr: 'Altı minaresiyle Ahmed Camii özel bir ihtişamla öne çıkıyordu.',
    en:
        'The Mosque of Ahmed with its six minarets, stood forth in '
        'especial splendour.',
    kaynakAd: 'Andersen in Istanbul: The Mawlid (Islamicana)',
    kaynakAdres: 'https://islamicana.com/tag/mawlid/',
  ),
  'suleymaniye-camii': GezginNotu(
    gezgin: _deAmicis.$1,
    yil: 1874,
    eserTr: _deAmicis.$2,
    eserEn: _deAmicis.$3,
    tr: 'Türk şairlerinin deyişiyle İstanbul\'un neşesi ve şanı.',
    en: 'Joy and glory of Stambul, as it is called by the Turkish poets.',
    kaynakAd: _deAmicis.$4,
    kaynakAdres: _deAmicis.$5,
  ),
  'topkapi-sarayi': GezginNotu(
    gezgin: _deAmicis.$1,
    yil: 1874,
    eserTr: _deAmicis.$2,
    eserEn: _deAmicis.$3,
    tr:
        'Bir korunun içine kapanmış, dünyadan ayrı, gizem ve hüzün dolu '
        'koca bir şehir.',
    en:
        'An entire city enclosed in a wood, shut off from the world, full '
        'of mystery and sadness.',
    kaynakAd: _deAmicis.$4,
    kaynakAdres: _deAmicis.$5,
  ),
  'ayasofya': GezginNotu(
    gezgin: _ibnBattuta.$1,
    yil: 1332,
    eserTr: _ibnBattuta.$2,
    eserEn: _ibnBattuta.$3,
    tr:
        'Rumların en büyük kiliselerinden biridir; öyle bir surla çevrilidir '
        'ki bir şehri andırır. … Bu kapı gümüş ve altın levhalarla kaplıdır.',
    en:
        'It is one of the greatest churches of the Greeks, and is encircled '
        'by a wall so that it looks as if it were a town. … This gate is '
        'covered with plaques of silver and gold.',
    kaynakAd: _ibnBattuta.$4,
    kaynakAdres: _ibnBattuta.$5,
  ),
  'osm-w708327980': GezginNotu(
    gezgin: _ibnBattuta.$1,
    yil: 1332,
    eserTr: _ibnBattuta.$2,
    eserEn: _ibnBattuta.$3,
    baglamTr: 'Galata\'daki Cenevizliler için:',
    baglamEn: 'Of the Genoese of Galata:',
    tr:
        'Hepsi tüccardır ve limanları dünyanın en büyük limanlarından '
        'biridir.',
    en:
        'They are all men of commerce and their harbour is one of the '
        'largest in the world.',
    kaynakAd: _ibnBattuta.$4,
    kaynakAdres: _ibnBattuta.$5,
  ),
  'gaziantep-kalesi': const GezginNotu(
    gezgin: 'Evliya Çelebi',
    yil: 1671,
    eserTr: 'Seyahatname, 9. kitap',
    eserEn: 'Book of Travels, volume 9',
    tr:
        'Evliya Çelebi\'ye göre kaleyi her biri ayrı mimaride 26 kule çevirir. '
        'Şehir için de "suyunun ve havasının hoşluğundan halkının yüzü '
        'kırmızı çehrelidir" der.',
    en:
        'Evliya Çelebi counted 26 towers around the castle, each built '
        'differently, and wrote that the town\'s fine water and air gave '
        'its people rosy cheeks.',
    kaynakAd:
        'Metin Kopar, Antep Literatüründe Seyahat Anlatıları, '
        'Ayıntâb Araştırmaları Dergisi, 2020',
    kaynakAdres: 'https://dergipark.org.tr/tr/download/article-file/1211746',
    aktarma: true,
  ),
  'osm-w23236783': const GezginNotu(
    gezgin: 'Evliya Çelebi',
    eserTr: 'Seyahatname, 1. kitap',
    eserEn: 'Book of Travels, volume 1',
    tr:
        'Evliya Çelebi\'nin anlattığına göre Hezarfen Ahmed Çelebi, '
        'Okmeydanı\'nda "kartal kanatları" ile denemeler yaptıktan sonra '
        'lodoslu bir günde bu kuleden uçup Üsküdar\'da Doğancılar '
        'Meydanı\'na indi. Sultan IV. Murad ona bir kese altın verdi, '
        'sonra Cezayir\'e sürdü. Tarihçiler bunu bir rivayet olarak anar.',
    en:
        'Evliya Çelebi tells how Hezarfen Ahmed Çelebi, after practising '
        'with "eagle wings", flew from this tower on a southwesterly wind '
        'and landed in Doğancılar Square in Üsküdar. Historians treat it '
        'as a legend.',
    kaynakAd: 'Mustafa Kaçar, "Hezarfen Ahmed Çelebi", TDV İslâm Ansiklopedisi',
    kaynakAdres: 'https://islamansiklopedisi.org.tr/hezarfen-ahmed-celebi',
    aktarma: true,
  ),
  'buyukcekmece-koprusu': const GezginNotu(
    gezgin: 'Evliya Çelebi',
    yil: 1651,
    eserTr: 'Seyahatname',
    eserEn: 'Book of Travels',
    tr:
        'Evliya Çelebi 1651\'de bu köprüden geçti, ona "ibretnümâ", yani '
        'görülmeye değer der ve "yirmi altı gözlü" diye yazar. Köprünün '
        'gerçekte 28 gözü var.',
    en:
        'Evliya Çelebi crossed this bridge in 1651, called it a sight '
        'worth seeing and wrote that it had 26 arches. It actually has 28.',
    kaynakAd: 'Semavi Eyice, "Büyükçekmece Köprüsü", TDV İslâm Ansiklopedisi',
    kaynakAdres: 'https://islamansiklopedisi.org.tr/buyukcekmece-koprusu',
    aktarma: true,
  ),
};
