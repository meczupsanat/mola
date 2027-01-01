import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../servis/mesafe.dart';
import '../servis/yol_sade.dart';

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
      HizmetTuru.tuvalet => ceviri.umumiTuvalet,
      HizmetTuru.sarj => ceviri.akuluSandalyeSarjNoktasi,
      HizmetTuru.ulasim => ceviri.durak,
    };
  }

  String get turYazisi => switch (alt) {
    'havalimani' => ceviri.havalimani,
    'otogar' => ceviri.otogar,
    'minibus' => ceviri.minibusVeDolmusDuragi,
    'akulu' => ceviri.akuluSandalyeSarjNoktasi,
    _ => ceviri.umumiTuvalet,
  };

  /// Pencerede gösterilecek bilinen bilgiler; bilinmeyen satır yazılmaz,
  /// tahmin yürütülmez.
  List<String> get bilgiler => [
    if (tarif case (final tr, final en))
      arapcaMi ? 'المكان: $en' : dil('Yeri: $tr', 'Where: $en'),
    if (ucretYazisi != null)
      ceviri.ucret0('$ucretYazisi')
    else if (ucretli == true)
      ceviri.ucretli
    else if (ucretli == false)
      ceviri.ucretsiz,
    if (tur != HizmetTuru.ulasim && ucretli == null && ucretYazisi == null)
      ceviri.ucretBilgisiYok,
    if (tekerlekli == 'yes')
      ceviri.tekerlekliSandalyeyeUygun
    else if (tekerlekli == 'limited')
      ceviri.tekerlekliSandalyeyeKismenUygun
    else if (tekerlekli == 'no')
      ceviri.tekerlekliSandalyeyeUygunDegil,
    if (bebekBakim) ceviri.bebekBakimYeriVar,
    if (saat != null)
      saat == '24/7' ? ceviri.herZamanAcik : ceviri.saatler0('$saat'),
    if (kurum != null) ceviri.sorumluKurum0('$kurum'),
    if (not case (final tr, final en)) dil(tr, en),
    if (kaynak != null) ceviri.kaynak0('$kaynak'),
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
  final yol = sadeCizgi(rota);
  final cevre = YolCevresi(yol, rotaEsigi);
  bool rotaYakini(LatLng p) =>
      cevre.yakinOlabilir(p) && cizgiyeUzaklik(p, yol).metre <= rotaEsigi;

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

/// Yol boyunca oturacak yer ve tuvalet sayısı.
({int oturma, int tuvalet}) yolSayilari(
  List<LatLng> yol, {
  required List<(double, double)> oturmaYerleri,
  required List<HizmetNoktasi> hizmetler,
  double esik = 30,
}) {
  if (yol.length < 2) return (oturma: 0, tuvalet: 0);
  yol = sadeCizgi(yol);
  final cevre = YolCevresi(yol, 150);
  // Yolun kapladığı kutunun biraz genişi; uzaktaki noktalar hiç ölçülmez.
  var g = yol.first.latitude, k = g, b = yol.first.longitude, d = b;
  for (final p in yol) {
    if (p.latitude < g) g = p.latitude;
    if (p.latitude > k) k = p.latitude;
    if (p.longitude < b) b = p.longitude;
    if (p.longitude > d) d = p.longitude;
  }
  // Tuvalet 150 m'ye kadar sayılır: ön eleme de o kadar geniş (boylamda
  // 0,001 derece yalnız ~84 m ediyordu).
  const pay = 0.0025;
  bool kutuda(double la, double lo) =>
      la >= g - pay && la <= k + pay && lo >= b - pay && lo <= d + pay;
  bool yakin(LatLng p, double esik) =>
      cevre.yakinOlabilir(p) && cizgiyeUzaklik(p, yol).metre <= esik;
  var oturma = 0;
  for (final (la, lo) in oturmaYerleri) {
    if (kutuda(la, lo) && yakin(LatLng(la, lo), esik)) oturma += 1;
  }
  var tuvalet = 0;
  for (final h in hizmetler) {
    if (h.tur != HizmetTuru.tuvalet) continue;
    final p = h.konum;
    if (kutuda(p.latitude, p.longitude) && yakin(p, 150)) {
      tuvalet += 1;
    }
  }
  return (oturma: oturma, tuvalet: tuvalet);
}

/// Aynı sayılar tek cümleyle: "Yol boyunca 4 oturacak yer ve 1 tuvalet".
/// İkisi de yoksa boş döner.
String? yolNotu(
  List<LatLng> yol, {
  required List<(double, double)> oturmaYerleri,
  required List<HizmetNoktasi> hizmetler,
  double esik = 30,
}) => yolNotuYazisi(
  yolSayilari(
    yol,
    oturmaYerleri: oturmaYerleri,
    hizmetler: hizmetler,
    esik: esik,
  ),
);

String? yolNotuYazisi(({int oturma, int tuvalet}) sayi) {
  final (:oturma, :tuvalet) = sayi;
  if (oturma == 0 && tuvalet == 0) return null;
  final parcalar = [
    if (oturma > 0) ceviri.m0OturacakYer(oturma),
    if (tuvalet > 0) ceviri.m0Tuvalet(tuvalet),
  ];
  if (arapcaMi) {
    return 'على طول الطريق: ${parcalar.join(' و')}';
  }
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
