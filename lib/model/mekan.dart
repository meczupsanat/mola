import 'package:latlong2/latlong.dart';

import 'kultur_puani.dart';

enum MekanTuru {
  tarihiAlan('Tarihî alan'),
  muze('Müze'),
  molaNoktasi('Mola noktası');

  const MekanTuru(this.etiket);
  final String etiket;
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
    this.kapali = false,
    this.kapaliNedeni,
    this.gezmeSuresiDk,
    this.ucret,
    this.erisilebilirlik,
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

  final KulturPuani? puan;

  /// Ses dosyasının yolu; henüz kaydı olmayan yerlerde boş.
  final String? sesYolu;

  /// Ziyaretçinin bilmesi gereken kısa not (ör. restorasyon).
  final String? not;

  /// Kriterden 6-7 alıp proje sahibinin elle onayladığı yer.
  final bool elleOnayli;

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

  /// Yaklaşık gezme süresi; veri yoksa türün ortalaması.
  int get gezmeSuresi =>
      gezmeSuresiDk ??
      switch (tur) {
        MekanTuru.tarihiAlan => 30,
        MekanTuru.muze => 60,
        MekanTuru.molaNoktasi => 40,
      };
}
