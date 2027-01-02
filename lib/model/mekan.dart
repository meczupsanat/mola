import 'package:latlong2/latlong.dart';

import '../veri/uzak_guncellemeler.dart';
import '../veri/calisma_saatleri.dart';
import '../veri/osm_erisim.dart';
import '../veri/ucret_ekleri.dart';
import '../veri/hikayeler/hikayeler.dart';
import '../veri/pilot_mekanlar_en.dart';
import 'calisma_saatleri.dart';
import 'kultur_puani.dart';
import 'uzun_hikaye.dart';
import '../veri/arapca.dart';
import '../dil.dart';

enum MekanTuru {
  tarihiAlan('Tarihî alan', 'Historic site'),
  muze('Müze', 'Museum'),
  molaNoktasi('Yeme içme', 'Food and drink'),
  dogaAlani('Park ve doğa', 'Park & nature'),
  seyirNoktasi('Seyir noktası', 'Viewpoint'),
  sanatSahne('Sanat ve sahne', 'Arts & stage'),
  carsiPazar('Çarşı ve pazar', 'Bazaar & market'),
  zanaatAtolyesi('Zanaat atölyesi', 'Craft workshop');

  const MekanTuru(this._etiket, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);

  /// Haritada altın tarihî ışıkla gösterilen türler.
  bool get tarihiMi => this == tarihiAlan || this == muze;

  /// İşletme olan türler: Kültür Kriteri'nden geçer, fotoğrafı yalnız
  /// işletmenin kendisinden ya da kullanıcıdan gelir.
  bool get isletmeMi => this == molaNoktasi || this == zanaatAtolyesi;

  /// Kapısı ve çalışma saati olan türler: saati bilinmeden önerilmez.
  bool get kapisiVarMi =>
      this == muze ||
      this == sanatSahne ||
      this == carsiPazar ||
      this == molaNoktasi ||
      this == zanaatAtolyesi;

  /// Resmî kurum türleri (müze, sahne).
  bool get resmiMi => this == muze || this == sanatSahne;

  /// Hava kötüyken içine girilip korunulabilen türler.
  bool get icMekanMi =>
      this == muze ||
      this == molaNoktasi ||
      this == sanatSahne ||
      this == zanaatAtolyesi;
}

/// Haritadaki bir kültürel nokta.
class Mekan {
  const Mekan({
    required this.id,
    required this.ad,
    required this.tur,
    required this.konum,
    required this.ozet,
    required this.hikaye,
    required this.kaynak,
    this.puan,
    this.sesYolu,
    this.not,
    this.elleOnayli = false,
    this.kamuTesisi = false,
    this.kapali = false,
    this.kapaliNedeni,
    this.tehlikeli = false,
    this.gezmeSuresiDk,
    this.ucret,
    this.erisilebilirlik,
    this.adres,
  }) : assert(!tehlikeli || (kapali && kapaliNedeni != null));

  /// Haritadaki noktası düzeltilmiş aynı yer.
  Mekan konumla(LatLng yeni) => Mekan(
    id: id,
    ad: ad,
    tur: tur,
    konum: yeni,
    ozet: ozet,
    hikaye: hikaye,
    kaynak: kaynak,
    puan: puan,
    sesYolu: sesYolu,
    not: not,
    elleOnayli: elleOnayli,
    kamuTesisi: kamuTesisi,
    kapali: kapali,
    kapaliNedeni: kapaliNedeni,
    tehlikeli: tehlikeli,
    gezmeSuresiDk: gezmeSuresiDk,
    ucret: ucret,
    erisilebilirlik: erisilebilirlik,
    adres: adres,
  );

  final String id;
  final String ad;
  final MekanTuru tur;
  final LatLng konum;

  /// Alt panelde görünen bir iki cümle.
  final String ozet;

  /// Detay ekranında okunan, ileride sesli dinletilecek hikâye.
  final String hikaye;

  /// Bilginin ve koordinatın alındığı yer.
  final String kaynak;

  /// Açık adres (mahalle, cadde, numara, ilçe); bilinmiyorsa boş.
  final String? adres;

  final KulturPuani? puan;

  /// Ses dosyasının yolu; henüz kaydı olmayan yerlerde boş.
  final String? sesYolu;

  /// Ziyaretçinin bilmesi gereken kısa not (ör. restorasyon).
  final String? not;

  /// Kriterden 6-7 alıp proje sahibinin elle onayladığı yer.
  final bool elleOnayli;

  /// Belediye ya da bakanlık tesisi (sosyal tesis, Beltur, çay bahçesi).
  /// Kent lokantaları girmez. Uygun fiyatlı ve denetlendiği için puan eşiği aranmaz
  /// (Müslüm, 21 Aralık 2026).
  final bool kamuTesisi;

  /// Yer şu an ziyarete kapalı. Kapalı yerler de haritada durur;
  /// kullanıcı dokununca kapalı olduğunu ve nedenini görür.
  final bool kapali;

  /// Kapalı olmasının bilinen nedeni; bilinmiyorsa boş.
  final String? kapaliNedeni;

  /// Yalnız uzmanların girebildiği, hayatî tehlikesi olan yer (ör. derin
  /// düden). Haritada uyarısıyla durur (Müslüm, 30 Aralık 2026) ama
  /// uygulama kimseyi oraya çağırmaz: önerilmez, yol tarifi düğmesi ve
  /// uğrama puanı yoktur. [kapali] da işaretlenir, nedeni tehlikeyi anlatır.
  final bool tehlikeli;

  /// Yerin rahatça gezilmesi için gereken yaklaşık süre (dakika);
  /// bilinmiyorsa türüne göre bir tahmin kullanılır ([gezmeSuresi]).
  final int? gezmeSuresiDk;

  /// Giriş ücreti, resmî kaynaktan doğrulandığı biçimiyle
  /// (ör. "Ücretsiz", "Müzekart geçerli"). Bilinmiyorsa boş.
  final String? ucret;

  /// Tekerlekli sandalye, merdiven, rampa gibi erişim bilgisi.
  /// Bilinmiyorsa boş.
  final String? erisilebilirlik;

  MekanCevirisi? get _en => ingilizceMi ? mekanCevirileri[id] : null;

  /// Seçili dildeki metinler. İngilizcesi yoksa Türkçesi gösterilir.
  /// Arapçada özetin çevirisi varsa o, yoksa İngilizcesi gösterilir.
  String get ozetYazisi {
    final en = _en?.ozet;
    if (arapcaMi && en != null) return arapcaOzetler[en] ?? en;
    return en ?? ozet;
  }

  /// Uzun hikâye Türkçe yazıldığı için yalnız Türkçede okunur; İngilizcede
  /// kısa çeviri ya da kısa hikâye kalır.
  /// "Yerinde yavaş bak" bildiriminin cümlesi. Uzun hikâyeler yalnız
  /// Türkçe olduğu için başka dillerde ve ayrıntısı olmayan yerde null.
  String? get bakmaCumlesi {
    if (ingilizceMi) return null;
    final metin = uzunHikaye?.metin;
    return metin == null ? null : bakmaAyrintisi(metin);
  }

  UzunHikaye? get uzunHikaye => uzunHikayeler[id];

  String get hikayeYazisi {
    final en = _en?.hikaye;
    // Arapçada yalnız "özet + OpenStreetMap notu" biçimindeki kısa hikâyeler
    // çevrilir; yazılmış uzun hikâyeler İngilizce kalır.
    if (arapcaMi && en != null && _en!.ozet + osmHikayeEkiEn == en) {
      final ar = arapcaOzetler[_en!.ozet];
      if (ar != null) return ar + osmHikayeEkiAr;
    }
    return en ?? (ingilizceMi ? hikaye : uzunHikaye?.metin ?? hikaye);
  }

  /// Bildirimlerde davet cümlesi, sonundaki nokta olmadan. Özet yeterince
  /// uzunsa özet; "Cami." gibi kısa bir özette Türkçe uzun hikâyeden
  /// ilgi çekici bir cümle. İkisi de yoksa null döner, bildirim genel
  /// cümleyle kalır.
  String? get davetCumlesi {
    final o = ozetYazisi.trim();
    final kisa = o.endsWith('.') ? o.substring(0, o.length - 1) : o;
    if (kisa.length >= 25) return kisa;
    if (dilAyari.value != Dil.tr) return null;
    final metin = uzunHikaye?.metin;
    if (metin == null) return null;
    final c = hikayeKancasi(metin);
    if (c == null) return null;
    return c.endsWith('.') ? c.substring(0, c.length - 1) : c;
  }

  /// Arapçası yazılmış notlar (güvenlik uyarıları gibi) Arapça, öbürleri
  /// İngilizce gösterilir.
  String? get notYazisi {
    if (not == null) return null;
    final ar = arapcaMi ? arapcaMetinler[not] : null;
    return ar ?? _en?.not ?? not;
  }

  String? get kapaliNedeniYazisi {
    if (kapaliNedeni == null) return null;
    final ar = arapcaMi ? arapcaMetinler[kapaliNedeni] : null;
    return ar ?? _en?.kapaliNedeni ?? kapaliNedeni;
  }

  String? get ucretYazisi {
    if (uzakUcretler.containsKey(id)) {
      final u = uzakUcretler[id];
      if (u == null) return null;
      return ingilizceMi ? (uzakUcretlerEn[id] ?? u) : u;
    }
    if (ucret != null) return _en?.ucret ?? ucret;
    final e = ucretEkleri[id];
    return e == null ? null : dil(e.$1, e.$2);
  }

  /// Ücret biliniyor mu: elle yazılmış ya da müzenin sitesinden eklenmiş.
  bool get ucretBiliniyor => uzakUcretler.containsKey(id)
      ? uzakUcretler[id] != null
      : ucret != null || ucretEkleri.containsKey(id);
  String? get erisilebilirlikYazisi {
    if (erisilebilirlik != null) {
      return _en?.erisilebilirlik ?? erisilebilirlik;
    }
    final w = osmTekerlekli[id];
    if (w == null) return null;
    final tuvalet = osmUygunTuvalet.contains(id)
        ? ceviri.tekerlekliSandalyeyeUygunTuvaletiVar
        : '';
    final giris = switch (w) {
      'yes' => ceviri.girisiTekerlekliSandalyeyeUygun,
      'limited' => ceviri.girisiKismenUygunBirBasamakYa,
      _ => ceviri.giristeBasamakVarTekerlekliSandalyeyleGirilemiyor,
    };
    return '$giris$tuvalet ${ceviri.openstreetmap}';
  }

  /// Erişim bilgisi elle yazılmış ya da OpenStreetMap'ten gelmiş mi.
  bool get erisimBiliniyor =>
      erisilebilirlik != null || osmTekerlekli.containsKey(id);

  /// Çalışma saatleri: yalnız kaynağından bulunduysa. Bulunamayan yerde
  /// saat uydurulmaz; yer panelinde "saat bilgisi yok, gidersen bildir"
  /// notu çıkar (Müslüm, 24 Aralık 2026).
  CalismaSaatleri? get saatler =>
      uzakSaatler.containsKey(id) ? uzakSaatler[id] : calismaSaatleri[id];

  /// Saati bilinmeyen, kapısı olan ve kapalı olmayan yer: panelde
  /// "gidersen bize bildir" notu gösterilir.
  bool get saatBilgisiYok =>
      !kapali &&
      tur.kapisiVarMi &&
      tur != MekanTuru.sanatSahne &&
      saatler == null;

  /// Saati bilinmeyen sahne: kapısı gösteriye göre açılır.
  bool get sahneSaatiGosteriye =>
      !kapali && tur == MekanTuru.sanatSahne && saatler == null;

  /// O an gidilip gezilebilir mi: kapalı değil ve saati biliniyorsa
  /// açık, kapanışa da en az yarım saat var. Kapısı olan yer (müze, sahne,
  /// çarşı, işletme, atölye) saati bilinmeden önerilmez; açık hava yerleri
  /// saatsiz de önerilir.
  bool onerilirMi(DateTime simdi) {
    if (kapali) return false;
    final s = saatler;
    final d = s?.durum(simdi);
    if (d == null) {
      // Saati bilinmeyen çarşı ve atölye gündüz "saati bilinmiyor" notuyla
      // önerilir (Gemini raporu, Müslüm 29 Aralık: "yapılması gereken her
      // şeyi"); saat yazılmaz. Gece önerilmez.
      if (saatiBilinmeyenOnerilir) {
        final saat = simdi.toUtc().add(const Duration(hours: 3)).hour;
        return saat >= 10 && saat < 18;
      }
      return !tur.kapisiVarMi;
    }
    return d.gidilir && (d.kalanDk == null || d.kalanDk! >= 30);
  }

  /// Saati bilinmediği hâlde gündüz önerilen yer: öneride "saati
  /// bilinmiyor" notu çıkar.
  bool get saatiBilinmeyenOnerilir =>
      (tur == MekanTuru.carsiPazar || tur == MekanTuru.zanaatAtolyesi) &&
      saatler == null;

  /// Yaklaşık gezme süresi; veri yoksa türün ortalaması.
  int get gezmeSuresi =>
      gezmeSuresiDk ??
      switch (tur) {
        MekanTuru.tarihiAlan => 30,
        MekanTuru.muze => 60,
        MekanTuru.molaNoktasi => 40,
        MekanTuru.dogaAlani => 45,
        MekanTuru.seyirNoktasi => 10,
        MekanTuru.sanatSahne => 60,
        MekanTuru.carsiPazar => 45,
        MekanTuru.zanaatAtolyesi => 30,
      };
}

/// Bir yerin metinlerinin İngilizcesi (bkz. veri/pilot_mekanlar_en.dart).
class MekanCevirisi {
  const MekanCevirisi({
    required this.ozet,
    required this.hikaye,
    this.not,
    this.kapaliNedeni,
    this.ucret,
    this.erisilebilirlik,
  });

  final String ozet;
  final String hikaye;
  final String? not;
  final String? kapaliNedeni;
  final String? ucret;
  final String? erisilebilirlik;
}

/// Hikâyede merak uyandıran kelimeler; bildirimde bunlardan birini taşıyan
/// cümle tercih edilir.
const _kancaKelimeleri = [
  'anlatılır',
  'anlatılana göre',
  'rivayet',
  'derler',
  'efsane',
  'söylenir',
  'ilginç',
  'şaşırtıcı',
  'ilk ',
  'en eski',
  'en büyük',
  'en uzun',
  'en küçük',
  'hâlâ',
  'yüzyıldır',
  'yıldır',
];

/// Önceki cümleye yaslanan, tek başına okununca anlamı eksik kalan
/// başlangıçlar.
final _bagliBaslangic = RegExp(
  r'^(Yani|Ama|Ancak|Fakat|Ve|Bu yüzden|Bunun|Bu da|O da|Onun|Oysa|Üstelik|Sonra) ',
);

/// Türkçe küçük harf: "İ" noktalı i, "I" noktasız ı olur.
String _kucuk(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

/// Cümle sonu. "Prof. Dr.", "Hz." gibi kısaltmalardan ve "4. Murad" gibi
/// sıra sayılarından bölünmez (dört haneli yıl cümle sonu sayılır).
final _cumleSonu = RegExp(
  r'(?<=[a-zçğıöşü0-9)"”][.!?])'
  r'(?<!\b(?:Prof|Dr|Doç|Yrd|Av|Op|St|Hz|Mr|Mrs|Ms|vb|vs|bkz|yy|No|Sn|Alb|Gen|Org)\.)'
  r'(?<!(?:^|[^0-9])[0-9]{1,2}\.)'
  r'\s+(?=[A-ZÇĞİÖŞÜ"“0-9])',
);

/// Yerinde bakılabilecek, gözle görülen ayrıntıları anlatan kelimeler.
const _bakmaKelimeleri = [
  'kapı',
  'kitabe',
  'çini',
  'kubbe',
  'minare',
  'mihrap',
  'minber',
  'pencere',
  'sütun',
  'kemer',
  'avlu',
  'şadırvan',
  'duvar',
  'tavan',
  'oyma',
  'kabartma',
  'motif',
  'süsleme',
  'mozaik',
  'fresk',
  'mermer',
  'revak',
  'sebil',
  'çeşme',
  'burç',
  'vitray',
  'kakma',
  'sedef',
  'işleme',
  'yazıt',
  'armayı',
  'arması',
  'merdiven',
  'balkon',
  'cephesi',
];

/// Bakma kelimeleri yalnız kelime başında aranır ("Marmara" içindeki
/// "arma" gibi yanlış eşleşmeler olmasın).
final _bakmaDeseni = RegExp(
  '(^|[^a-zçğıöşüâîû])(${_bakmaKelimeleri.join('|')})',
);

/// Artık orada görülemeyen ya da olmayan bir şeyi anlatan cümleler bakma
/// haberine konmaz.
const _bakmaDisi = [
  ' yok',
  'değil',
  'kaldırıldı',
  'yıkıldı',
  'yıktırıl',
  'kayboldu',
  'taşındı',
  'götürüldü',
  'sergileniyor',
  'maddede',
  'ydü',
  'ydı',
  'vardı',
  ' var:',
  'urdu',
  'bilinmiyor',
];

/// Geçmiş zamanla biten cümle ("kondu.", "verdi."): bugün görülene
/// işaret etmiyorsa bakma haberine konmaz.
final _gecmisSonu = RegExp(r'[dt][ıiuü][.!]?$');
final _bugunIsareti = RegExp('hâlâ|bugün|görül');

/// Şimdi orada görülebileceğini anlatan, bakmaya çağıran ifadeler.
const _bakmaIpuclari = [
  'hâlâ',
  'bugün',
  'görül',
  'dikkat',
  'bak',
  'durur',
  'yer alır',
  'üzerinde',
  'üstünde',
];

/// Uzun hikâyeden "yerinde yavaş bak" bildirimi için tek cümle: gözle
/// görülen bir ayrıntıyı (kapı, kitabe, çini...) anlatan, tek başına
/// okunabilen cümle. Böyle bir cümle yoksa null.
String? bakmaAyrintisi(String metin) {
  String? enIyi;
  var enIyiPuan = 0;
  for (final p in metin.split('\n')) {
    for (final ham in p.split(_cumleSonu)) {
      final c = ham.trim();
      if (c.length < 40 ||
          c.length > 190 ||
          c.endsWith(':') ||
          _bagliBaslangic.hasMatch(c)) {
        continue;
      }
      final k = _kucuk(c);
      if (_bakmaDisi.any(k.contains)) continue;
      if (_gecmisSonu.hasMatch(k) && !_bugunIsareti.hasMatch(k)) continue;
      final gorsel = _bakmaDeseni.allMatches(k).length;
      if (gorsel == 0) continue;
      final puan = gorsel * 2 + _bakmaIpuclari.where(k.contains).length;
      if (puan > enIyiPuan) {
        enIyi = c;
        enIyiPuan = puan;
      }
    }
  }
  return enIyi;
}

/// Uzun hikâyeden bildirime uygun tek cümle: ilk on iki cümle içinde merak
/// uyandıran kelime taşıyan ilki, yoksa uygun uzunluktaki ilk cümle.
String? hikayeKancasi(String metin) {
  final cumleler = [
    for (final p in metin.split('\n'))
      for (final c in p.split(_cumleSonu))
        if (c.trim().length >= 40 &&
            c.trim().length <= 170 &&
            !c.trim().endsWith(':') &&
            !_bagliBaslangic.hasMatch(c.trim()))
          c.trim(),
  ];
  if (cumleler.isEmpty) return null;
  for (final c in cumleler.take(12)) {
    final k = _kucuk(c);
    if (_kancaKelimeleri.any(k.contains)) return c;
  }
  return cumleler.first;
}
