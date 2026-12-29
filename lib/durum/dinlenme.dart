import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../model/alerjen.dart';
import '../model/mekan.dart';
import '../servis/alerjen.dart';
import '../servis/mesafe.dart';

/// Uzun yürüyüşte oturup dinlenmeyi önermek için yürüyüşü izler.
///
/// Durmadan 3 km ya da 90 dakika yürüyene bir kez dinlenme önerilir.
/// 15 dakika aynı yerde oturmak ya da araca binmek yürüyüşü bitirir; bir
/// sonraki yürüyüş baştan sayılır.
class DinlenmeIzleyici {
  static const mesafe = 3000.0;
  static const sure = Duration(minutes: 90);
  static const dinlenmeSuresi = Duration(minutes: 15);

  /// Süreye bakılarak öneri verilmesi için bu kadar yol da yürünmüş olmalı;
  /// 90 dakika aynı sokakta oyalanmak yürüyüş sayılmaz.
  static const sureIcinEnAzMetre = 1500.0;

  DateTime? _bas;
  DateTime? _sonAdim;
  double _metre = 0;
  bool _haberVerildi = false;

  double get metre => _metre;
  Duration gecen(DateTime simdi) =>
      _bas == null ? Duration.zero : simdi.difference(_bas!);

  /// Yürüme hızında gidilen yol.
  void yuruyus(double metre, DateTime simdi) {
    if (metre <= 0) return;
    // 15 dakikadır yürünmediyse (konum gelmese de) dinlenilmiş sayılır.
    final son = _sonAdim;
    if (son != null && simdi.difference(son) >= dinlenmeSuresi) sifirla();
    _sonAdim = simdi;
    _bas ??= simdi;
    _metre += metre;
  }

  /// Aynı yerde ne zamandır oturulduğu; 15 dakika dolunca dinlenilmiş sayılır.
  void oturus(Duration oturulan) {
    if (oturulan >= dinlenmeSuresi) sifirla();
  }

  void sifirla() {
    _bas = null;
    _sonAdim = null;
    _metre = 0;
    _haberVerildi = false;
  }

  /// Bu yürüyüşte dinlenme önerme zamanı geldiyse bir kez doğru döner.
  bool haberZamani(DateTime simdi) {
    if (_haberVerildi || _bas == null) return false;
    final uzun = _metre >= mesafe;
    final suren = gecen(simdi) >= sure && _metre >= sureIcinEnAzMetre;
    if (!uzun && !suren) return false;
    _haberVerildi = true;
    return true;
  }
}

/// Dinlenmek için oturulacak yer türleri: lokanta, kafe ve parklar.
const dinlenmeTurleri = {MekanTuru.molaNoktasi, MekanTuru.dogaAlani};

/// Dinlenme önerisinde aranan en uzak yer (yaklaşık 12 dk yürüme).
const double dinlenmeMesafesi = 1000;

/// Yakındaki açık, istenmeyen olmayan oturacak yerler; yakından uzağa en
/// fazla üç tane. Seçilen alerjenlerin hepsini içeren yerler sona kalır.
List<Mekan> dinlenmeYerleri(
  LatLng k,
  Iterable<Mekan> mekanlar, {
  Set<String> istenmeyen = const {},
  Set<Alerjen> hassasiyet = const {},
  required DateTime simdi,
}) {
  final adaylar = [
    for (final m in mekanlar)
      if (dinlenmeTurleri.contains(m.tur) &&
          !istenmeyen.contains(m.id) &&
          m.onerilirMi(simdi) &&
          metreArasi(k, m.konum) <= dinlenmeMesafesi)
        m,
  ];
  bool uymaz(Mekan m) => mekanUyumu(m.id, hassasiyet) == MekanUyumu.hepsiIcerir;
  adaylar.sort((a, b) {
    final ua = uymaz(a), ub = uymaz(b);
    if (ua != ub) return ua ? 1 : -1;
    // Yeşil mola: oturacak yer olarak önce MOLA noktaları, sonra parklar.
    final ia = a.tur == MekanTuru.molaNoktasi;
    final ib = b.tur == MekanTuru.molaNoktasi;
    if (ia != ib) return ia ? -1 : 1;
    return metreArasi(k, a.konum).compareTo(metreArasi(k, b.konum));
  });
  return adaylar.take(3).toList();
}

/// Dinlenme önerisinin başlığı: ne kadar yüründüğü.
String dinlenmeBasligi(double metre, Duration gecen) {
  if (metre >= DinlenmeIzleyici.mesafe) {
    final km = (metre / 1000).toStringAsFixed(1).replaceAll('.0', '');
    return dil(
      '${km.replaceAll('.', ',')} km yürüdün',
      'You\'ve walked $km km',
    );
  }
  final s = gecen.inHours;
  final dk = gecen.inMinutes % 60;
  // Arapça cümle "منذ"i kendisi koyar; süre yalın yazılır (çift "منذ" olmasın).
  if (arapcaMi) {
    final sa = s == 1 ? 'ساعة' : (s == 2 ? 'ساعتين' : '$s ساعات');
    return ceviri.m0Yuruyorsun(dk < 5 ? sa : '$sa و$dk دقيقة');
  }
  final sure = dk < 5
      ? dil('$s saattir', sayili(s, 'hour'))
      : dil(
          '$s saat $dk dakikadır',
          '${sayili(s, 'hour')} ${sayili(dk, 'minute')}',
        );
  return ceviri.m0Yuruyorsun(sure);
}

/// Dinlenme önerisinin cümlesi.
String dinlenmeCumlesi(
  LatLng k,
  List<Mekan> yerler, {
  Map<String, Mekan> yesil = const {},
}) {
  final giris = ceviri.birazOturupDinlenmeyeNeDersin;
  if (yerler.isEmpty) return giris;
  final ilk = yerler.first;
  final dk = yuruyusDakikasi(metreArasi(k, ilk.konum));
  final diger = yerler.length - 1;
  final ek = diger > 0
      ? (arapcaMi
            ? '، وبالقرب منه $diger ${diger == 1 ? 'مكان آخر' : 'أماكن أخرى'}'
            : dil(
                ', yakınında $diger yer daha',
                ', and ${sayili(diger, 'more place')} nearby',
              ))
      : '';
  final park = yesil[ilk.id];
  final parkEki = park == null ? '' : ceviri.yaninda0DaVar(park.ad);
  return ceviri.m01DkOtede2Var3(giris, dk, ilk.ad, ek, parkEki);
}

/// Bir yer gezildikten sonra önerilecek sıradaki yer: yakındaki, açık,
/// henüz uğranmamış; mümkünse gezilenden farklı türde.
Mekan? siradakiKesif(
  Mekan gezilen,
  Iterable<Mekan> mekanlar, {
  Set<String> ugranan = const {},
  Set<String> istenmeyen = const {},
  required DateTime simdi,
  double enUzak = 1500,
}) {
  final adaylar =
      [
        for (final m in mekanlar)
          if (m.id != gezilen.id &&
              !ugranan.contains(m.id) &&
              !istenmeyen.contains(m.id) &&
              m.onerilirMi(simdi) &&
              metreArasi(gezilen.konum, m.konum) <= enUzak)
            m,
      ]..sort(
        (a, b) => metreArasi(
          gezilen.konum,
          a.konum,
        ).compareTo(metreArasi(gezilen.konum, b.konum)),
      );
  return adaylar.where((m) => m.tur != gezilen.tur).firstOrNull ??
      adaylar.firstOrNull;
}
