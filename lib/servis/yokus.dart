import 'dart:convert';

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
  });

  /// Toplam tırmanış (metre, yükseklik farkı).
  final double tirmanis;

  /// Eğimi [dikEgim] ve üstü olan yokuş yukarı yolun uzunluğu (metre).
  final double dikYokusMetre;

  /// En dik yokuş yukarı bölümün eğimi (yüzde).
  final double enDikEgim;

  /// Dik yokuşu olmayan, tırmanışı az yol.
  bool get duzMu => dikYokusMetre < 50 && tirmanis < 15;

  /// Rota kartındaki satır.
  String get yazi {
    if (duzMu) {
      return dil('Yokuşsuz, düz bir yol', 'A flat route, no steep hills');
    }
    final dik = dikYokusMetre >= 50
        ? dil(
            '${mesafeYazisi(_yuvarla(dikYokusMetre))} dik yokuş '
                '(en dik yerde %${enDikEgim.round()})',
            '${mesafeYazisi(_yuvarla(dikYokusMetre))} of steep uphill '
                '(${enDikEgim.round()}% at its steepest)',
          )
        : null;
    final toplam = dil(
      'toplam ${tirmanis.round()} m tırmanış',
      '${tirmanis.round()} m climb in total',
    );
    return dik == null
        ? dil('Hafif yokuş · $toplam', 'Gentle slopes · $toplam')
        : '$dik · $toplam';
  }

  static double _yuvarla(double m) => (m / 10).round() * 10.0;
}

/// Bu eğim ve üstü dik sayılır (yüzde). Tekerlekli sandalye rampası için
/// önerilen üst sınır yaklaşık %8; yürürken de bu eğim yorar.
const double dikEgim = 8;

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
  return sonuc.length > enFazla ? sonuc.sublist(0, enFazla) : sonuc;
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

/// Örnek noktaların yüksekliklerinden yokuş özetini çıkarır. Yükseklik
/// verisindeki küçük oynamalar (1 metreden az) tırmanış sayılmaz; uzun ve
/// hafif yokuşun küçük adımları ise toplanır.
YokusOzeti yokusOzeti(List<LatLng> noktalar, List<double> yukseklikler) {
  var tirmanis = 0.0, dik = 0.0, enDik = 0.0;
  final n = noktalar.length < yukseklikler.length
      ? noktalar.length
      : yukseklikler.length;
  // Son çukurdan bu yana yükselme 1 metreyi geçince tırmanış sayılır.
  var dip = n > 0 ? yukseklikler[0] : 0.0;
  for (var i = 1; i < n; i++) {
    final y = yukseklikler[i];
    if (y < dip) {
      dip = y;
    } else if (y - dip > 1) {
      tirmanis += y - dip;
      dip = y;
    }
    final fark = yukseklikler[i] - yukseklikler[i - 1];
    final yatay = metreArasi(noktalar[i - 1], noktalar[i]);
    if (yatay < 1) continue;
    final egim = fark / yatay * 100;
    if (egim >= dikEgim) {
      dik += yatay;
      if (egim > enDik) enDik = egim;
    }
  }
  return YokusOzeti(tirmanis: tirmanis, dikYokusMetre: dik, enDikEgim: enDik);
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
    if (noktalar.isEmpty || noktalar.length > 100) return null;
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
      return boslariDoldur([for (final x in e) x is num ? x.toDouble() : null]);
    } catch (_) {
      return null;
    }
  }
}
