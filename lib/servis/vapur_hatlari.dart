import 'package:latlong2/latlong.dart';

import 'mesafe.dart';

/// İki iskele arasında aktarmasız giden bir vapur hattı.
///
/// Yol servisi açık haritadaki vapur çizgilerini yürünecek yol gibi birbirine
/// ekliyor: Eminönü'nden Üsküdar'a Beşiktaş üzerinden gidiyor, hattın adına
/// da "Uzun Boğaz Turu" diyordu (2 Ocak 2027'de ölçüldü). Karşıya geçişte
/// vapur bu listeden seçilir, servisten yalnız iskeleye kadar olan ve
/// iskeleden sonraki yol sorulur.
class VapurHatti {
  const VapurHatti(this.bas, this.son, this.dakika, this.cizgi);

  /// İskelelerin adı, ör. "Eminönü" ve "Üsküdar".
  final String bas;
  final String son;

  /// Yolculuk süresi; iskelede bekleme içinde değildir.
  final int dakika;

  /// Denizdeki yolu; ilk ve son nokta iskelelerdir.
  final List<LatLng> cizgi;

  String get ad => '$bas - $son';

  double get metre {
    var t = 0.0;
    for (var i = 1; i < cizgi.length; i++) {
      t += metreArasi(cizgi[i - 1], cizgi[i]);
    }
    return t;
  }

  VapurHatti get tersi => VapurHatti(son, bas, dakika, cizgi.reversed.toList());
}

/// Denizle ayrılan kara parçaları.
enum Kara { avrupa, anadolu, kinaliada, burgazada, heybeliada, buyukada }

// Çizgiler OpenStreetMap'teki vapur hatlarından sadeleştirildi
// (© OpenStreetMap katkıcıları, 2 Ocak 2027). Hatlar Şehir Hatları'nın sefer
// sayfasından, süreler feribotseferleri.com.tr'den bakıldı (2 Ocak 2027).
const _bogaz = [
  VapurHatti('Eminönü', 'Üsküdar', 15, [
    LatLng(41.0180, 28.9741),
    LatLng(41.0276, 29.0106),
    LatLng(41.0276, 29.0148),
  ]),
  VapurHatti('Karaköy', 'Üsküdar', 15, [
    LatLng(41.0211, 28.9768),
    LatLng(41.0232, 28.9870),
    LatLng(41.0276, 29.0106),
    LatLng(41.0276, 29.0148),
  ]),
  VapurHatti('Eminönü', 'Kadıköy', 20, [
    LatLng(41.0183, 28.9732),
    LatLng(41.0190, 28.9799),
    LatLng(41.0190, 28.9952),
    LatLng(41.0165, 28.9999),
    LatLng(41.0093, 29.0014),
    LatLng(40.9960, 29.0100),
    LatLng(40.9937, 29.0221),
    LatLng(40.9930, 29.0230),
  ]),
  VapurHatti('Karaköy', 'Kadıköy', 20, [
    LatLng(41.0211, 28.9768),
    LatLng(41.0233, 28.9880),
    LatLng(41.0221, 28.9952),
    LatLng(41.0177, 28.9990),
    LatLng(41.0088, 29.0013),
    LatLng(40.9955, 29.0100),
    LatLng(40.9928, 29.0228),
  ]),
  VapurHatti('Beşiktaş', 'Üsküdar', 10, [
    LatLng(41.0413, 29.0078),
    LatLng(41.0282, 29.0159),
  ]),
  VapurHatti('Beşiktaş', 'Kadıköy', 20, [
    LatLng(41.0400, 29.0057),
    LatLng(41.0384, 29.0073),
    LatLng(41.0204, 29.0008),
    LatLng(41.0118, 29.0022),
    LatLng(41.0014, 29.0090),
    LatLng(40.9948, 29.0189),
    LatLng(40.9918, 29.0215),
  ]),
  VapurHatti('Kabataş', 'Üsküdar', 20, [
    LatLng(41.0339, 28.9942),
    LatLng(41.0340, 28.9955),
    LatLng(41.0280, 29.0158),
  ]),
  VapurHatti('Kabataş', 'Kadıköy', 20, [
    LatLng(41.0355, 28.9942),
    LatLng(41.0169, 29.0009),
    LatLng(41.0110, 29.0022),
    LatLng(41.0012, 29.0089),
    LatLng(40.9949, 29.0185),
    LatLng(40.9931, 29.0225),
  ]),
  VapurHatti('Aşiyan', 'Küçüksu', 15, [
    LatLng(41.0810, 29.0551),
    LatLng(41.0833, 29.0665),
    LatLng(41.0807, 29.0641),
    LatLng(41.0797, 29.0649),
  ]),
  VapurHatti('İstinye', 'Çubuklu', 15, [
    LatLng(41.1134, 29.0576),
    LatLng(41.1125, 29.0592),
    LatLng(41.1085, 29.0819),
  ]),
  VapurHatti('Sarıyer', 'Anadolu Kavağı', 20, [
    LatLng(41.1663, 29.0576),
    LatLng(41.1646, 29.0621),
    LatLng(41.1726, 29.0763),
    LatLng(41.1816, 29.0752),
    LatLng(41.1734, 29.0879),
  ]),
];

/// Adalar vapuru bu sırayla uğrar; iki ada arası 15 dakikadır.
const _adalar = [
  (Kara.kinaliada, 'Kınalıada'),
  (Kara.burgazada, 'Burgazada'),
  (Kara.heybeliada, 'Heybeliada'),
  (Kara.buyukada, 'Büyükada'),
];
const _adaArasi = [
  [
    LatLng(40.9102, 29.0558),
    LatLng(40.8985, 29.0678),
    LatLng(40.8930, 29.0710),
    LatLng(40.8825, 29.0723),
    LatLng(40.8811, 29.0708),
  ],
  [
    LatLng(40.8811, 29.0708),
    LatLng(40.8793, 29.0765),
    LatLng(40.8888, 29.0915),
    LatLng(40.8893, 29.0961),
    LatLng(40.8834, 29.1047),
    LatLng(40.8800, 29.1044),
    LatLng(40.8780, 29.1007),
  ],
  [
    LatLng(40.8780, 29.1007),
    LatLng(40.8770, 29.1067),
    LatLng(40.8768, 29.1198),
    LatLng(40.8749, 29.1283),
  ],
];
const _kabatasKinali = [
  LatLng(41.0355, 28.9942),
  LatLng(41.0169, 28.9985),
  LatLng(41.0085, 29.0000),
  LatLng(40.9898, 29.0114),
  LatLng(40.9783, 29.0120),
  LatLng(40.9593, 29.0292),
  LatLng(40.9132, 29.0564),
  LatLng(40.9102, 29.0558),
];
const _kadikoyKinali = [
  LatLng(40.9918, 29.0215),
  LatLng(40.9931, 29.0151),
  LatLng(40.9922, 29.0130),
  LatLng(40.9786, 29.0132),
  LatLng(40.9597, 29.0304),
  LatLng(40.9139, 29.0573),
  LatLng(40.9102, 29.0558),
];
const _bostanciAda = [
  VapurHatti('Bostancı', 'Kınalıada', 25, [
    LatLng(40.9516, 29.0943),
    LatLng(40.9491, 29.0958),
    LatLng(40.9379, 29.0900),
    LatLng(40.9125, 29.0580),
    LatLng(40.9102, 29.0558),
  ]),
  VapurHatti('Bostancı', 'Burgazada', 40, [
    LatLng(40.9516, 29.0943),
    LatLng(40.9491, 29.0958),
    LatLng(40.8900, 29.0745),
    LatLng(40.8825, 29.0723),
    LatLng(40.8811, 29.0708),
  ]),
  VapurHatti('Bostancı', 'Heybeliada', 30, [
    LatLng(40.9516, 29.0943),
    LatLng(40.9491, 29.0958),
    LatLng(40.8842, 29.1060),
    LatLng(40.8800, 29.1050),
    LatLng(40.8780, 29.1007),
  ]),
  VapurHatti('Bostancı', 'Büyükada', 35, [
    LatLng(40.9516, 29.0943),
    LatLng(40.9497, 29.0967),
    LatLng(40.9382, 29.0999),
    LatLng(40.8767, 29.1285),
    LatLng(40.8749, 29.1283),
  ]),
];

Kara _karasi(String iskele) => switch (iskele) {
  'Kınalıada' => Kara.kinaliada,
  'Burgazada' => Kara.burgazada,
  'Heybeliada' => Kara.heybeliada,
  'Büyükada' => Kara.buyukada,
  'Kabataş' => Kara.avrupa,
  _ => Kara.anadolu,
};

List<LatLng> _ekle(List<LatLng> bas, int ada, int son) => [
  ...bas,
  for (var i = ada; i < son; i++) ..._adaArasi[i].skip(1),
];

/// [a] karasından [b] karasına giden aktarmasız hatlar, gidiş yönünde.
List<VapurHatti> hatlar(Kara a, Kara b) {
  if (a == b) return const [];
  if (a.index > b.index) return [for (final h in hatlar(b, a)) h.tersi];
  if (b == Kara.anadolu) return _bogaz;
  final son = _adalar.indexWhere((x) => x.$1 == b);
  final ad = _adalar[son].$2;
  final ilk = _adalar.indexWhere((x) => x.$1 == a);
  if (ilk >= 0) {
    return [
      VapurHatti(
        _adalar[ilk].$2,
        ad,
        15 * (son - ilk),
        _ekle(_adaArasi[ilk], ilk + 1, son),
      ),
    ];
  }
  if (a == Kara.avrupa) {
    return [
      VapurHatti('Kabataş', ad, 45 + 15 * son, _ekle(_kabatasKinali, 0, son)),
    ];
  }
  return [
    for (final h in _bostanciAda)
      if (_karasi(h.son) == b) h,
    VapurHatti('Kadıköy', ad, 35 + 15 * son, _ekle(_kadikoyKinali, 0, son)),
  ];
}

/// Boğaz'ın ortası, güneyden kuzeye: (enlem, boylam).
const _orta = [
  (40.90, 28.95),
  (41.00, 28.995),
  (41.03, 29.012),
  (41.05, 29.040),
  (41.085, 29.060),
  (41.12, 29.075),
  (41.15, 29.060),
  (41.18, 29.085),
  (41.23, 29.130),
];

/// Nokta Boğaz'ın Anadolu yakasında mı? Marmara'nın güneyi ve ülkenin geri
/// kalanı da doğu sayılır; Trakya batıdır.
bool bogazinDogusunda(LatLng p) {
  // Marmara'nın güneyi doğudadır; Trakya kıyısı ve Gelibolu Yarımadası batıda.
  if (p.latitude < _orta.first.$1) {
    final trakya =
        p.latitude > 40.5 && p.longitude < 27.5 ||
        p.latitude > 40.03 && p.longitude < 26.2 + (p.latitude - 40.03) * 1.45;
    return !trakya;
  }
  for (var i = 1; i < _orta.length; i++) {
    final (e1, b1) = _orta[i - 1];
    final (e2, b2) = _orta[i];
    if (p.latitude <= e2) {
      return p.longitude > b1 + (b2 - b1) * (p.latitude - e1) / (e2 - e1);
    }
  }
  return p.longitude > _orta.last.$2;
}

/// Noktanın bulunduğu kara.
Kara karasi(LatLng p) {
  bool kutuda(double g, double k, double b, double d) =>
      p.latitude > g && p.latitude < k && p.longitude > b && p.longitude < d;
  if (kutuda(40.902, 40.917, 29.036, 29.061)) return Kara.kinaliada;
  if (kutuda(40.871, 40.890, 29.050, 29.0745)) return Kara.burgazada;
  if (kutuda(40.862, 40.890, 29.0745, 29.107)) return Kara.heybeliada;
  if (kutuda(40.840, 40.880, 29.107, 29.138)) return Kara.buyukada;
  return bogazinDogusunda(p) ? Kara.anadolu : Kara.avrupa;
}

/// Denizi geçmek için en uygun hatlar, en iyisi önce; aynı karadaysa boş.
/// [hiz] karadaki hızdır (metre/dakika). Sıralama tahminidir: iskelelere
/// olan uzaklık kuş uçuşu alınıp yol payı eklenir. [enKisa] şehirler arası
/// yol içindir: denizde en az giden tek hat verilir.
List<VapurHatti> enUygunHatlar(
  LatLng a,
  LatLng b, {
  required double hiz,
  int enFazla = 2,
  bool enKisa = false,
}) {
  var h = hatlar(karasi(a), karasi(b));
  if (h.isEmpty) return const [];
  if (enKisa) {
    final enAz = h.map((x) => x.metre).reduce((x, y) => x < y ? x : y);
    h = [
      for (final x in h)
        if (x.metre <= enAz + 1000) x,
    ];
    enFazla = 1;
  }
  double sure(VapurHatti x) =>
      (metreArasi(a, x.cizgi.first) + metreArasi(x.cizgi.last, b)) *
          1.35 /
          hiz +
      x.dakika;
  final sira = [for (final x in h) (x, sure(x))]
    ..sort((x, y) => x.$2.compareTo(y.$2));
  // İkinci hat ancak çok uzatmıyorsa gösterilir.
  return [
    for (final (x, s) in sira)
      if (s <= sira.first.$2 * 1.35 + 5) x,
  ].take(enFazla).toList();
}
