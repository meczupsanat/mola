import 'package:latlong2/latlong.dart';

import '../veri/calisma_saatleri.dart';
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
  molaNoktasi('Mola noktası', 'Break spot'),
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

  /// Saati bulunamazsa standart kurum saati verilen resmî türler.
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
    this.gezmeSuresiDk,
    this.ucret,
    this.erisilebilirlik,
    this.adres,
  });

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

  /// Bildirimlerde davet cümlesi olarak kullanılan özet, sonundaki nokta
  /// olmadan. Yalnız "Cami." gibi tür adından ibaret özetlerde null döner;
  /// bildirim o zaman genel cümleyle kalır.
  String? get davetCumlesi {
    final o = ozetYazisi.trim();
    final kisa = o.endsWith('.') ? o.substring(0, o.length - 1) : o;
    return kisa.length < 25 ? null : kisa;
  }

  String? get notYazisi => not == null ? null : (_en?.not ?? not);
  String? get kapaliNedeniYazisi =>
      kapaliNedeni == null ? null : (_en?.kapaliNedeni ?? kapaliNedeni);
  String? get ucretYazisi => ucret == null ? null : (_en?.ucret ?? ucret);
  String? get erisilebilirlikYazisi => erisilebilirlik == null
      ? null
      : (_en?.erisilebilirlik ?? erisilebilirlik);

  /// Çalışma saatleri: kaynağından bulunduysa o; bulunamayan resmî yerde
  /// (müze, kültür merkezi) standart tahmini saat; öbür yerlerde boş.
  CalismaSaatleri? get saatler =>
      calismaSaatleri[id] ??
      (tur.resmiMi && !kapali ? const CalismaSaatleri.tahmini() : null);

  /// O an gidilip gezilebilir mi: kapalı değil ve saati biliniyorsa
  /// açık, kapanışa da en az yarım saat var. Kapısı olan yer (müze, sahne,
  /// çarşı, işletme, atölye) saati bilinmeden önerilmez; açık hava yerleri
  /// saatsiz de önerilir.
  bool onerilirMi(DateTime simdi) {
    if (kapali) return false;
    final s = saatler;
    if (s == null) return !tur.kapisiVarMi;
    final d = s.durum(simdi);
    if (d == null) return !tur.kapisiVarMi;
    return d.gidilir && (d.kalanDk == null || d.kalanDk! >= 30);
  }

  /// Yaklaşık gezme süresi; veri yoksa türün ortalaması.
  int get gezmeSuresi =>
      gezmeSuresiDk ??
      switch (tur) {
        MekanTuru.tarihiAlan => 30,
        MekanTuru.muze => 60,
        MekanTuru.molaNoktasi => 40,
        MekanTuru.dogaAlani => 45,
        MekanTuru.seyirNoktasi => 20,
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
