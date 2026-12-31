import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'mesafe.dart';
import 'yol_servisi.dart';

/// Bir yolu öbürlerinden ayıran özellik; haritadaki süre balonunda yazar.
enum YolOzelligi {
  enKisa,
  enDuz,
  enAydinlik,

  /// Belirgin bir üstünlüğü yok; balonda uzunluğu yazar.
  yok,
}

/// Aynı yere giden yolların ayırt edici özellikleri, [yollar] sırasıyla.
///
/// En kısa yol hep "en kısa"dır. Ondan uzun bir yola "en aydınlık" ya da
/// "en düz" ancak bütün öbür yollardan belirgin biçimde iyiyse yazılır:
/// ölçülmeyen bir yol varken üstünlük söylenmez.
List<YolOzelligi> yolOzellikleri(List<Yol> yollar, List<double?> aydinlik) {
  final sonuc = List.filled(yollar.length, YolOzelligi.yok);
  if (yollar.length < 2) return sonuc;
  var kisa = 0;
  for (var i = 1; i < yollar.length; i++) {
    if (yollar[i].metre < yollar[kisa].metre) kisa = i;
  }
  sonuc[kisa] = YolOzelligi.enKisa;
  bool oburleri(int i, bool Function(int j) iyi) => [
    for (var j = 0; j < yollar.length; j++)
      if (j != i) j,
  ].every(iyi);
  for (var i = 0; i < yollar.length; i++) {
    if (i == kisa) continue;
    final a = i < aydinlik.length ? aydinlik[i] : null;
    if (a != null &&
        oburleri(i, (j) {
          final b = j < aydinlik.length ? aydinlik[j] : null;
          return b != null && a >= b + 0.05;
        })) {
      sonuc[i] = YolOzelligi.enAydinlik;
      continue;
    }
    final y = yollar[i].yokus;
    if (y != null &&
        oburleri(i, (j) {
          final b = yollar[j].yokus;
          return b != null &&
              y.dikYokusMetre <= b.dikYokusMetre &&
              y.tirmanis + 5 <= b.tirmanis;
        })) {
      sonuc[i] = YolOzelligi.enDuz;
    }
  }
  return sonuc;
}

/// Süre balonunun ikinci satırı.
String yolOzelligiYazisi(YolOzelligi o, Yol y) => switch (o) {
  YolOzelligi.enKisa => ceviri.enKisa,
  YolOzelligi.enDuz => ceviri.enDuz,
  YolOzelligi.enAydinlik => ceviri.enAydinlik,
  YolOzelligi.yok => mesafeYazisi(y.metre),
};

/// Süre balonunun duracağı nokta: yolun, öbür yollardan en uzaklaştığı yer.
/// Uçlar bütün yollarda ortak olduğundan ilk ve son beşte biri dışarıda
/// kalır. Başka yol yoksa yolun ortasıdır.
LatLng balonYeri(Yol yol, Iterable<Yol> digerleri) {
  final n = yol.noktalar;
  final uzunluklar = [0.0];
  for (var i = 1; i < n.length; i++) {
    uzunluklar.add(uzunluklar.last + metreArasi(n[i - 1], n[i]));
  }
  final toplam = uzunluklar.last;
  LatLng yer(double oran) {
    final hedef = toplam * oran;
    for (var i = 1; i < n.length; i++) {
      if (uzunluklar[i] < hedef) continue;
      final parca = uzunluklar[i] - uzunluklar[i - 1];
      final t = parca == 0 ? 0.0 : (hedef - uzunluklar[i - 1]) / parca;
      return LatLng(
        n[i - 1].latitude + (n[i].latitude - n[i - 1].latitude) * t,
        n[i - 1].longitude + (n[i].longitude - n[i - 1].longitude) * t,
      );
    }
    return n.last;
  }

  final obur = [
    for (final d in digerleri)
      if (!identical(d, yol)) d.noktalar,
  ];
  if (obur.isEmpty || toplam == 0) return yer(0.5);
  // Önce ortaya yakın noktalar denenir: eşitlikte balon ortada kalır.
  var enIyi = yer(0.5);
  var enUzak = -1.0;
  for (final oran in const [
    0.5, 0.45, 0.55, 0.4, 0.6, 0.35, 0.65, 0.3, 0.7, 0.25, 0.75, 0.2, 0.8, //
  ]) {
    final p = yer(oran);
    final uzak = obur.map((c) => cizgiyeUzaklik(p, c).metre).reduce(math.min);
    if (uzak > enUzak + 5) {
      enUzak = uzak;
      enIyi = p;
    }
  }
  return enIyi;
}
