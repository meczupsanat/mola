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
];
