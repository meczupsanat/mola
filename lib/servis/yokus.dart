import 'dart:convert';
import 'dart:math' as math;

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'mesafe.dart';

/// Bir yürüyüş yolunun yokuş özeti.
class YokusOzeti {
  const YokusOzeti({
    required this.tirmanis,
    required this.dikYokusMetre,
    required this.enDikEgim,
    this.tepeEgim = 0,
    this.tepeYeri,
  });

  /// Toplam tırmanış (metre, yükseklik farkı).
  final double tirmanis;

  /// Eğimi [dikEgim] ve üstü olan yokuş yukarı yolun uzunluğu (metre).
  final double dikYokusMetre;

  /// En dik yokuş yukarı bölümün eğimi (yüzde).
  final double enDikEgim;

  /// Dik sayılmasa da yolun en eğimli çıkışı (yüzde) ve yolun başından
  /// uzaklığı (metre); rota penceresinin ayrıntısında yazar.
  final double tepeEgim;
  final double? tepeYeri;

  /// Dik yokuşu olmayan, tırmanışı az yol.
  bool get duzMu => dikYokusMetre < 50 && tirmanis < 15;

  /// Dik yeri yok ve toplam tırmanış da az. Şehirler arası yolun 5000 metre
  /// tırmanışına "hafif" denmez (Müslüm, 1 Ocak 2027).
  bool get hafifMi => dikYokusMetre < 50 && tirmanis < 300;

  /// Rota kartındaki satır.
  String get yazi {
    if (duzMu) {
      return ceviri.yokussuzDuzBirYol;
    }
    final dik = dikYokusMetre >= 50
        ? ceviri.m0DikYokusEnDikYerde(
            mesafeYazisi(_yuvarla(dikYokusMetre)),
            enDikEgim.round(),
          )
        : null;
    final toplam = ceviri.toplam0MTirmanis(tirmanis.round());
    if (dik != null) return '$dik · $toplam';
    return hafifMi
        ? ceviri.hafifYokus0(toplam)
        : '${ceviri.yokusluYol} · $toplam';
  }

  static double _yuvarla(double m) => (m / 10).round() * 10.0;
}

/// Bu eğim ve üstü dik sayılır (yüzde). Tekerlekli sandalye rampası için
/// önerilen üst sınır yaklaşık %8; yürürken de bu eğim yorar.
const double dikEgim = 8;

/// Eğimin ölçüldüğü en kısa yatay uzunluk (metre).
const double egimPenceresi = 30;

/// Yolu yaklaşık eşit aralıklı noktalara böler; servise bir seferde en çok
/// [enFazla] nokta gider.
List<LatLng> yoluOrnekle(
  List<LatLng> noktalar, {
  double aralik = 40,
  int enFazla = 100,
}) {
  if (noktalar.length < 2) return List.of(noktalar);
  var toplam = 0.0;
  for (var i = 1; i < noktalar.length; i++) {
    toplam += metreArasi(noktalar[i - 1], noktalar[i]);
  }
  final adim = toplam / (enFazla - 1) > aralik
      ? toplam / (enFazla - 1)
      : aralik;
  final sonuc = <LatLng>[noktalar.first];
  var kalan = adim;
  for (var i = 1; i < noktalar.length; i++) {
    var a = noktalar[i - 1];
    final b = noktalar[i];
    var d = metreArasi(a, b);
    while (d >= kalan && d > 0) {
      final t = kalan / d;
      a = LatLng(
        a.latitude + (b.latitude - a.latitude) * t,
        a.longitude + (b.longitude - a.longitude) * t,
      );
      sonuc.add(a);
      d -= kalan;
      kalan = adim;
    }
    kalan -= d;
  }
  if (sonuc.last != noktalar.last) sonuc.add(noktalar.last);
  // Fazla nokta çıkarsa varış noktası kesilmez; sondan önceki atılır.
  return sonuc.length > enFazla
      ? [...sonuc.sublist(0, enFazla - 1), noktalar.last]
      : sonuc;
}

/// Servisten boş gelen yükseklikleri komşu değerle doldurur; tek bir boş
/// değer bütün ölçümü düşürmesin (Gemini raporu). Hepsi boşsa null.
List<double>? boslariDoldur(List<double?> d) {
  final ilk = d.indexWhere((x) => x != null);
  if (ilk < 0) return null;
  var son = d[ilk]!;
  return [
    for (final x in d)
      if (x != null) son = x else son,
  ];
}

/// Yükseklikleri yolun üstünde komşularıyla ortalar. Open-Meteo'nun verisi
/// binaların damını da ölçüyor: düz sahilde bile "140 metre tırmanış"
/// çıkıyordu (31 Aralık 2026, Florya; araziye göre 21 metre).
List<double> yukseltiyiYumusat(List<double> h) => h.length < 5
    ? h
    : [
        for (var i = 0; i < h.length; i++)
          () {
            final p = h.sublist(
              i == 0 ? 0 : i - 1,
              i + 2 > h.length ? h.length : i + 2,
            );
            return p.reduce((a, b) => a + b) / p.length;
          }(),
      ];

/// Köşelerinin yüksekliği bilinen yolun yokuş özeti. Köşeler çok sık ya da
/// çok seyrek olabilir; önce 40 metrede bir ara yükseklik okunur.
YokusOzeti yoldanYokusOzeti(List<LatLng> noktalar, List<double> h) {
  const adim = 40.0;
  final n = <LatLng>[noktalar.first], y = <double>[h.first];
  var kalan = adim;
  for (var i = 1; i < noktalar.length; i++) {
    final a = noktalar[i - 1], b = noktalar[i];
    final d = metreArasi(a, b);
    var gidilen = 0.0;
    while (d - gidilen >= kalan) {
      gidilen += kalan;
      final t = gidilen / d;
      n.add(
        LatLng(
          a.latitude + (b.latitude - a.latitude) * t,
          a.longitude + (b.longitude - a.longitude) * t,
        ),
      );
      y.add(h[i - 1] + (h[i] - h[i - 1]) * t);
      kalan = adim;
    }
    kalan -= d - gidilen;
  }
  n.add(noktalar.last);
  y.add(h.last);
  // Yükseklik verisi basamak basamak değişiyor; eğim en az 80 metrede
  // ölçülmezse tek basamak "%40 yokuş" görünür.
  return yokusOzeti(n, y, pencereMetre: 80);
}

/// Örnek noktaların yüksekliklerinden yokuş özetini çıkarır. Yükseklik
/// verisindeki küçük oynamalar (1 metreden az) tırmanış sayılmaz; uzun ve
/// hafif yokuşun küçük adımları ise toplanır.
YokusOzeti yokusOzeti(
  List<LatLng> noktalar,
  List<double> yukseklikler, {
  double pencereMetre = egimPenceresi,
}) {
  var tirmanis = 0.0, dik = 0.0, enDik = 0.0, tepe = 0.0;
  double? tepeYeri;
  final n = noktalar.length < yukseklikler.length
      ? noktalar.length
      : yukseklikler.length;
  // Son çukurdan bu yana yükselme 1 metreyi geçince tırmanış sayılır.
  var dip = n > 0 ? yukseklikler[0] : 0.0;
  final birikim = <double>[0];
  final yukseklik = <double>[if (n > 0) yukseklikler[0]];
  for (var i = 1; i < n; i++) {
    final y = yukseklikler[i];
    if (y < dip) {
      dip = y;
    } else if (y - dip > 1) {
      tirmanis += y - dip;
      dip = y;
    }
    final yatay = metreArasi(noktalar[i - 1], noktalar[i]);
    if (yatay < 1) continue;
    birikim.add(birikim.last + yatay);
    yukseklik.add(y);
    // Eğim en az 30 metrelik pencerede ölçülür: kısa bir parçadaki
    // yükseklik verisi oynaması dik yokuş sanılmasın.
    var j = birikim.length - 2;
    while (j > 0 && birikim.last - birikim[j] < pencereMetre) {
      j--;
    }
    final pencere = birikim.last - birikim[j];
    if (pencere < pencereMetre) continue;
    final egim = (y - yukseklik[j]) / pencere * 100;
    if (egim > tepe) {
      tepe = egim;
      tepeYeri = birikim.last - pencere / 2;
    }
    if (egim >= dikEgim) {
      dik += yatay;
      if (egim > enDik) enDik = egim;
    }
  }
  return YokusOzeti(
    tirmanis: tirmanis,
    dikYokusMetre: dik,
    enDikEgim: enDik,
    tepeEgim: tepe,
    tepeYeri: tepeYeri,
  );
}

/// Yollar arasından yokuşu en az olanı seçer. Yokuşsuz yol çok uzunsa
/// (ilkinden %40'tan fazla) ilk yol kalır.
int enAzYokuslu(List<(double metre, YokusOzeti ozet)> yollar) {
  if (yollar.isEmpty) return -1;
  final ilk = yollar.first.$1;
  var en = 0;
  for (var i = 1; i < yollar.length; i++) {
    final (m, o) = yollar[i];
    if (m > ilk * 1.4) continue;
    final e = yollar[en].$2;
    final daha =
        o.dikYokusMetre < e.dikYokusMetre - 20 ||
        (o.dikYokusMetre <= e.dikYokusMetre + 20 &&
            o.tirmanis < e.tirmanis - 5);
    if (daha) en = i;
  }
  return en;
}

/// Noktaların deniz seviyesinden yüksekliği.
abstract class YukseklikServisi {
  Future<List<double>?> yukseklikler(List<LatLng> noktalar);
}

/// Open-Meteo yükseklik servisi (Copernicus 90 m sayısal yükseklik modeli).
/// Hava durumunu da buradan alıyoruz; anahtar istemez. Yalnız rotanın
/// noktaları gider; kim olduğun gitmez.
class OpenMeteoYukseklik implements YukseklikServisi {
  OpenMeteoYukseklik({http.Client? istemci})
    : _istemci = istemci ?? http.Client();

  final http.Client _istemci;

  @override
  Future<List<double>?> yukseklikler(List<LatLng> noktalar) async {
    if (noktalar.isEmpty) return null;
    // Servis bir istekte en çok 100 nokta alır; uzun yol parça parça sorulur.
    final sonuc = <double?>[];
    for (var i = 0; i < noktalar.length; i += 100) {
      final p = await _parca(
        noktalar.sublist(i, math.min(i + 100, noktalar.length)),
      );
      // Yarım ölçümle tırmanış az çıkar; hiç yazmamak daha doğru.
      if (p == null) return null;
      sonuc.addAll(p);
    }
    return boslariDoldur(sonuc);
  }

  Future<List<double?>?> _parca(List<LatLng> noktalar) async {
    String yaz(Iterable<double> d) =>
        d.map((x) => x.toStringAsFixed(5)).join(',');
    final adres = Uri.https('api.open-meteo.com', '/v1/elevation', {
      'latitude': yaz(noktalar.map((n) => n.latitude)),
      'longitude': yaz(noktalar.map((n) => n.longitude)),
    });
    try {
      final c = await _istemci.get(adres).timeout(const Duration(seconds: 8));
      if (c.statusCode != 200) return null;
      final j = jsonDecode(c.body);
      final e = j is Map ? j['elevation'] : null;
      if (e is! List || e.length != noktalar.length) return null;
      return [for (final x in e) x is num ? x.toDouble() : null];
    } catch (_) {
      return null;
    }
  }
}
