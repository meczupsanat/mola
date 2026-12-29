import 'package:latlong2/latlong.dart';

import '../model/alerjen.dart';
import '../model/mekan.dart';
import 'alerjen.dart';
import 'mesafe.dart';

/// "Kaç dakikam var?" için seçilebilen süreler (dakika).
const kacDakikaSecenekleri = [15, 30, 45, 60, 90, 120];

int _durakSuresi(Mekan m, int? hedefDakika) {
  if (hedefDakika != null &&
      hedefDakika <= 20 &&
      m.gezmeSuresiDk == null &&
      !m.tur.kapisiVarMi) {
    return m.gezmeSuresi < 10 ? m.gezmeSuresi : 10;
  }
  return m.gezmeSuresi;
}

/// Süreye sığan yerler, gezilecek sırayla (Gemini raporu; Müslüm, 29 Aralık
/// 2026: "yapılması gereken her şeyi"). Her adımda en yakın uygun yere
/// gidilir; o yere yürüme, gezme ve oradan başlangıca dönüş süreye sığmıyorsa
/// o yer alınmaz. Kapalı, uğranmış, istenmeyen, şu an önerilmeyen ve
/// seçilen alerjenleri bilinen her yemeğinde içeren yerler alınmaz.
List<Mekan> dakikaRotasi(
  LatLng baslangic,
  Iterable<Mekan> mekanlar,
  int dakika, {
  required DateTime simdi,
  Set<String> ugranan = const {},
  Set<String> istenmeyen = const {},
  Set<Alerjen> hassasiyet = const {},
  int enFazlaDurak = 6,
}) {
  final adaylar = [
    for (final m in mekanlar)
      if (!m.kapali &&
          !ugranan.contains(m.id) &&
          !istenmeyen.contains(m.id) &&
          m.onerilirMi(simdi) &&
          mekanUyumu(m.id, hassasiyet) != MekanUyumu.hepsiIcerir &&
          metreArasi(baslangic, m.konum) <= dakika * 80 / 2)
        m,
  ];
  final secilen = <Mekan>[];
  var konum = baslangic;
  var gecen = 0;
  while (secilen.length < enFazlaDurak) {
    Mekan? enYakin;
    var enKisa = double.infinity;
    for (final m in adaylar) {
      if (secilen.contains(m)) continue;
      final d = metreArasi(konum, m.konum);
      if (d >= enKisa) continue;
      final toplam =
          gecen +
          yuruyusDakikasi(d) +
          _durakSuresi(m, dakika) +
          yuruyusDakikasi(metreArasi(m.konum, baslangic));
      if (toplam > dakika) continue;
      enKisa = d;
      enYakin = m;
    }
    if (enYakin == null) break;
    gecen += yuruyusDakikasi(enKisa) + _durakSuresi(enYakin, dakika);
    konum = enYakin.konum;
    secilen.add(enYakin);
  }
  return secilen;
}

/// Seçilen yerlerle başlangıca dönüş dahil toplam süre (dakika).
int dakikaRotasiSuresi(
  LatLng baslangic,
  List<Mekan> duraklar, {
  int? hedefDakika,
}) {
  var konum = baslangic;
  var t = 0;
  for (final m in duraklar) {
    t +=
        yuruyusDakikasi(metreArasi(konum, m.konum)) +
        _durakSuresi(m, hedefDakika);
    konum = m.konum;
  }
  return t + yuruyusDakikasi(metreArasi(konum, baslangic));
}
