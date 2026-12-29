import 'package:latlong2/latlong.dart';

import '../dil.dart';

/// Kültür yeri olmayan ama yolda işe yarayan noktalar. MOLA puanı vermez,
/// hikâyesi yoktur; haritayı kalabalıklaştırmamak için seyrek görünür.
enum HizmetTuru {
  /// Otogar, havalimanı, ilçe ve köy minibüs durakları.
  ulasim,

  /// Akülü sandalye ve scooter şarj noktası.
  sarj,

  /// Umumi tuvalet.
  tuvalet,
}

class HizmetNoktasi {
  const HizmetNoktasi({
    required this.id,
    required this.tur,
    required this.alt,
    required this.ad,
    required this.konum,
    this.ucretli,
    this.ucretYazisi,
    this.tekerlekli,
    this.saat,
    this.bebekBakim = false,
    this.kaynak,
    this.tarif,
    this.not,
    this.kurum,
  });

  final String id;
  final HizmetTuru tur;

  /// Ulaşımda 'havalimani', 'otogar', 'minibus'; tuvalette 'tuvalet';
  /// şarjda 'akulu'.
  final String alt;

  /// Kaynakta yazan ad; tuvaletlerde çoğu zaman boştur.
  final String ad;
  final LatLng konum;

  /// Kaynakta ücretli olup olmadığı yazıyorsa.
  final bool? ucretli;

  /// Kaynakta yazan ücret (ör. "5 TL").
  final String? ucretYazisi;

  /// Tekerlekli sandalye: 'yes', 'limited', 'no'; bilinmiyorsa boş.
  final String? tekerlekli;

  /// Açık olduğu saatler, kaynağın yazdığı biçimde.
  final String? saat;

  /// Bebek bakım yeri var.
  final bool bebekBakim;

  /// OpenStreetMap dışında bir kaynaktan geldiyse adı.
  final String? kaynak;

  /// Kaynağın yazdığı yer tarifi (ör. "SANKO Park yanı"), Türkçe ve İngilizce.
  final (String, String)? tarif;

  /// Pencerede gösterilecek not (ör. konumun yaklaşık olduğu), Türkçe ve
  /// İngilizce.
  final (String, String)? not;

  /// Kaynağın yazdığı sorumlu kurum (ör. "Beşiktaş Belediyesi").
  final String? kurum;

  String get gorunenAd {
    if (ad.isNotEmpty) return ad;
    return switch (tur) {
      HizmetTuru.tuvalet => dil('Umumi tuvalet', 'Public toilet'),
      HizmetTuru.sarj => dil(
        'Akülü sandalye şarj noktası',
        'Wheelchair charging point',
      ),
      HizmetTuru.ulasim => dil('Durak', 'Stop'),
    };
  }

  String get turYazisi => switch (alt) {
    'havalimani' => dil('Havalimanı', 'Airport'),
    'otogar' => dil('Otogar', 'Bus terminal'),
    'minibus' => dil('Minibüs ve dolmuş durağı', 'Minibus stop'),
    'akulu' => dil('Akülü sandalye şarj noktası', 'Wheelchair charging point'),
    _ => dil('Umumi tuvalet', 'Public toilet'),
  };

  /// Pencerede gösterilecek bilinen bilgiler; bilinmeyen satır yazılmaz,
  /// tahmin yürütülmez.
  List<String> get bilgiler => [
    if (tarif case (final tr, final en)) dil('Yeri: $tr', 'Where: $en'),
    if (ucretYazisi != null)
      dil('Ücret: $ucretYazisi', 'Fee: $ucretYazisi')
    else if (ucretli == true)
      dil('Ücretli', 'Paid')
    else if (ucretli == false)
      dil('Ücretsiz', 'Free'),
    if (tur != HizmetTuru.ulasim && ucretli == null && ucretYazisi == null)
      dil('Ücret bilgisi yok', 'No fee information'),
    if (tekerlekli == 'yes')
      dil('Tekerlekli sandalyeye uygun', 'Wheelchair accessible')
    else if (tekerlekli == 'limited')
      dil('Tekerlekli sandalyeye kısmen uygun', 'Partly wheelchair accessible')
    else if (tekerlekli == 'no')
      dil('Tekerlekli sandalyeye uygun değil', 'Not wheelchair accessible'),
    if (bebekBakim) dil('Bebek bakım yeri var', 'Baby changing available'),
    if (saat != null)
      saat == '24/7'
          ? dil('Her zaman açık', 'Open 24 hours')
          : dil('Saatler: $saat', 'Hours: $saat'),
    if (kurum != null) dil('Sorumlu kurum: $kurum', 'Responsible body: $kurum'),
    if (not case (final tr, final en)) dil(tr, en),
    if (kaynak != null) dil('Kaynak: $kaynak', 'Source: $kaynak'),
  ];
}

/// Haritada hangi hizmet noktaları görünür.
///
/// Seçili çipteki tür her yakınlıkta görünür. Çip seçili değilken ulaşım ve
/// şarj yalnız yakına bakınca (yakınlık 15 ve üstü) görünür; tuvaletler ise
/// yalnız rotanın yakınındaysa.
List<HizmetNoktasi> gorunenHizmetler(
  List<HizmetNoktasi> tum, {
  required LatLng merkez,
  required double yaricapMetre,
  required double yakinlik,
  Set<HizmetTuru> secili = const {},
  List<LatLng> rota = const [],
  double rotaEsigi = 150,
  required double Function(LatLng, LatLng) metre,
}) {
  bool rotaYakini(LatLng p) {
    for (var i = 0; i < rota.length; i += 1) {
      if (metre(rota[i], p) <= rotaEsigi) return true;
    }
    return false;
  }

  return [
    for (final h in tum)
      if (secili.isNotEmpty)
        if (secili.contains(h.tur) && metre(merkez, h.konum) <= yaricapMetre)
          h
        else
          ...[]
      else if (h.tur == HizmetTuru.tuvalet)
        if (rota.isNotEmpty && rotaYakini(h.konum)) h else ...[]
      // Tümü seçiliyken şarj noktaları her yakınlıkta görünür (seyrekler);
      // ulaşım yalnız yakından bakınca.
      else if ((h.tur == HizmetTuru.sarj || yakinlik >= 15) &&
          metre(merkez, h.konum) <= yaricapMetre)
        h,
  ];
}

/// Yol boyunca oturacak yer ve tuvalet sayısı; rota kartında tek satır.
/// Yalnız yürüyüş rotasında anlamlıdır. İkisi de yoksa boş döner.
String? yolNotu(
  List<LatLng> yol, {
  required List<(double, double)> oturmaYerleri,
  required List<HizmetNoktasi> hizmetler,
  required double Function(LatLng, LatLng) metre,
  double esik = 30,
}) {
  if (yol.length < 2) return null;
  // Yolun kapladığı kutunun biraz genişi; uzaktaki noktalar hiç ölçülmez.
  var g = yol.first.latitude, k = g, b = yol.first.longitude, d = b;
  for (final p in yol) {
    if (p.latitude < g) g = p.latitude;
    if (p.latitude > k) k = p.latitude;
    if (p.longitude < b) b = p.longitude;
    if (p.longitude > d) d = p.longitude;
  }
  const pay = 0.001;
  bool kutuda(double la, double lo) =>
      la >= g - pay && la <= k + pay && lo >= b - pay && lo <= d + pay;
  bool yakin(LatLng p) => yol.any((y) => metre(y, p) <= esik);
  var oturma = 0;
  for (final (la, lo) in oturmaYerleri) {
    if (kutuda(la, lo) && yakin(LatLng(la, lo))) oturma += 1;
  }
  var tuvalet = 0;
  for (final h in hizmetler) {
    if (h.tur != HizmetTuru.tuvalet) continue;
    final p = h.konum;
    if (kutuda(p.latitude, p.longitude) && yol.any((y) => metre(y, p) <= 150)) {
      tuvalet += 1;
    }
  }
  if (oturma == 0 && tuvalet == 0) return null;
  final parcalar = [
    if (oturma > 0) dil('$oturma oturacak yer', '$oturma places to sit'),
    if (tuvalet > 0) dil('$tuvalet tuvalet', '$tuvalet toilets'),
  ];
  return dil(
    'Yol boyunca ${parcalar.join(' ve ')}',
    'Along the way: ${parcalar.join(' and ')}',
  );
}

/// Uzaktan bakarken üst üste binen hizmet pinlerini seyreltir: ekranda
/// yaklaşık [piksel] genişliğindeki her karede her türden tek pin kalır
/// (Gemini raporu: hizmet pinleri kümelensin). Yakından (16 ve üstü)
/// hepsi görünür.
List<HizmetNoktasi> seyrekHizmetler(
  List<HizmetNoktasi> liste, {
  required double yakinlik,
  double piksel = 44,
}) {
  if (yakinlik >= 16 || liste.length < 2) return liste;
  // 256 piksellik karo, yakınlıkta 2^z karoya bölünür.
  final derece = 360 / (256 * (1 << yakinlik.floor())) * piksel;
  final gorulen = <(HizmetTuru, int, int)>{};
  return [
    for (final h in liste)
      if (gorulen.add((
        h.tur,
        (h.konum.latitude / derece).floor(),
        (h.konum.longitude / derece).floor(),
      )))
        h,
  ];
}
