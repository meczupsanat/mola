import '../model/hazir_rota.dart';

/// Test için iki hazır rota. Duraklar sahada denenip Müslüm'ün onayıyla
/// kesinleşecek taslaklardır.
const List<HazirRota> hazirRotalar = [
  HazirRota(
    id: 'gaziantep-hanlar-bedestenler',
    sehirId: 'gaziantep',
    ad: 'Hanlar ve bedestenler',
    adEn: 'Inns and covered bazaars',
    ozet:
        'Kaleden çarşıya inen yol: kervanların konakladığı hanlar, bakırcıların '
        'çekiç sesi ve sonunda bir Tahmis kahvesi.',
    ozetEn:
        'The walk down from the castle to the bazaar: caravan inns, the sound '
        'of the coppersmiths and a coffee at Tahmis to finish.',
    duraklar: [
      'gaziantep-kalesi',
      'millet-hani',
      'gumruk-hani',
      'zincirli-bedesten',
      'bakircilar-carsisi',
      'kemikli-bedesten',
      'tahmis-kahvesi',
    ],
  ),
  HazirRota(
    id: 'istanbul-sultanahmet',
    sehirId: 'istanbul',
    ad: "Sultanahmet'in kalbi",
    adEn: 'The heart of Sultanahmet',
    ozet:
        'Ayasofya\'dan Küçük Ayasofya\'ya: iki sarnıç, Hipodrom ve '
        'Sultanahmet Camii birbirine birkaç dakikalık yürüyüşte.',
    ozetEn:
        'From Hagia Sophia to Little Hagia Sophia: two cisterns, the '
        'Hippodrome and the Blue Mosque, each a few minutes\' walk apart.',
    duraklar: [
      'ayasofya',
      'yerebatan-sarnici',
      'sultanahmet-meydani',
      'sultanahmet-camii',
      'turk-islam-eserleri-muzesi',
      'binbirdirek-sarnici',
      'kucuk-ayasofya',
    ],
  ),
  HazirRota(
    id: 'mersin-muzeler-hoyuk',
    sehirId: 'mersin',
    ad: 'Höyükten sahile',
    adEn: 'From the mound to the shore',
    ozet:
        'Dokuz bin yıllık Yumuktepe\'den sahildeki iki müzeye, oradan '
        'Atatürk Evi\'ne ve şehrin hafızasını tutan Kent Tarihi Müzesi\'ne.',
    ozetEn:
        'From nine-thousand-year-old Yumuktepe to the two museums by the '
        'shore, then on to the Atatürk House and the city history museum.',
    duraklar: [
      'yumuktepe-hoyugu',
      'mersin-arkeoloji-muzesi',
      'mersin-deniz-muzesi',
      'mersin-ataturk-evi',
      'mersin-kent-tarihi-muzesi',
    ],
  ),
  HazirRota(
    id: 'mersin-eski-carsi',
    sehirId: 'mersin',
    ad: 'Eski Mersin\'in sokakları',
    adEn: 'The streets of old Mersin',
    ozet:
        'Opera binasından Arap Kilisesi\'ne, Ulu Cami\'den Uray Caddesi\'ndeki '
        'Sen Antuan\'a: birkaç sokak içinde şehrin bütün yüzleri.',
    ozetEn:
        'From the opera house to the Arab Church, from Ulu Cami to Saint '
        'Anthony\'s on Uray Street: every face of the city within a few streets.',
    duraklar: [
      'mersin-opera',
      'mersin-ortodoks-kilisesi',
      'mersin-ataturk-evi',
      'mersin-ulu-camii',
      'mersin-kent-tarihi-muzesi',
      'sen-antuan-kilisesi',
    ],
  ),
];
