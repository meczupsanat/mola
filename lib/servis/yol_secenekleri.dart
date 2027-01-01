import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'mesafe.dart';
import 'yol_sade.dart';
import 'yol_servisi.dart';

/// Bir yolu öbürlerinden ayıran özellik; haritadaki süre balonunda yazar.
enum YolOzelligi {
  enKisa,
  enDuz,
  enAydinlik,

  /// Vapurla öbürlerinden çok daha az gidiyor.
  enAzVapur,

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
    if (oburleri(
      i,
      (j) => yollar[j].vapurMetre > yollar[i].vapurMetre + 3000,
    )) {
      sonuc[i] = YolOzelligi.enAzVapur;
      continue;
    }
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

/// Haritada [nokta]ya dokununca seçilecek yolun sırası; dokunulan yerin
/// [esik] metre yakınında başka yol yoksa boş. Yolların ortak gittiği yerde
/// [secili] olan kalır.
int? dokunulanYol(
  List<Yol> yollar,
  LatLng nokta, {
  required int secili,
  required double esik,
}) {
  if (yollar.length < 2) return null;
  final uzak = [
    for (final y in yollar) cizgiyeUzaklik(nokta, sadeCizgi(y.noktalar)).metre,
  ];
  var yakin = 0;
  for (var i = 1; i < uzak.length; i++) {
    if (uzak[i] < uzak[yakin]) yakin = i;
  }
  if (uzak[yakin] > esik || yakin == secili) return null;
  if (secili >= 0 && uzak[secili] <= uzak[yakin] + esik / 4) return null;
  return yakin;
}

/// Süre balonunun ikinci satırı.
String yolOzelligiYazisi(YolOzelligi o, Yol y) => switch (o) {
  YolOzelligi.enKisa => ceviri.enKisa,
  YolOzelligi.enDuz => ceviri.enDuz,
  YolOzelligi.enAydinlik => ceviri.enAydinlik,
  YolOzelligi.enAzVapur => ceviri.enAzVapur,
  YolOzelligi.yok => mesafeYazisi(y.metre),
};

/// Süre şeritlerinin duracağı noktalar, [yollar] sırasıyla: her yolun
/// öbürlerinden en uzaklaştığı yer. Uçlar bütün yollarda ortak olduğundan
/// ilk ve son beşte biri dışarıda kalır. Tek yolda yolun ortasıdır.
///
/// Yollar birbirine çok yakın gidiyorsa (ör. şehirler arası) şeritler yol
/// boyunca aralanır; üst üste binip okunmaz olmazlar.
List<LatLng> balonYerleri(List<Yol> yollar) {
  final cizgiler = [for (final y in yollar) sadeCizgi(y.noktalar)];
  final koseler = kutuKoseleri([for (final c in cizgiler) ...c]);
  final aralik = koseler.isEmpty
      ? 0.0
      : metreArasi(koseler.first, koseler[2]) * 0.16;
  final sonuc = <LatLng>[];
  for (final (i, n) in cizgiler.indexed) {
    final obur = [
      for (final (j, c) in cizgiler.indexed)
        if (j != i) c,
    ];
    sonuc.add(_balonYeri(n, obur, sonuc, aralik));
  }
  return sonuc;
}

LatLng _balonYeri(
  List<LatLng> n,
  List<List<LatLng>> obur,
  List<LatLng> konan,
  double aralik,
) {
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

  if (obur.isEmpty || toplam == 0) return yer(0.5);
  // Önce ortaya yakın noktalar denenir: eşitlikte şerit ortada kalır.
  final adaylar = [
    for (final oran in const [
      0.5, 0.45, 0.55, 0.4, 0.6, 0.35, 0.65, 0.3, 0.7, 0.25, 0.75, 0.2, 0.8, //
    ])
      yer(oran),
  ];
  final ayrik = [
    for (final p in adaylar)
      if (konan.every((k) => metreArasi(k, p) >= aralik)) p,
  ];
  final secilecek = ayrik.isEmpty ? adaylar : ayrik;
  var enIyi = secilecek.first;
  var enUzak = -1.0;
  for (final p in secilecek) {
    final uzak = obur.map((c) => cizgiyeUzaklik(p, c).metre).reduce(math.min);
    if (uzak > enUzak + 5) {
      enUzak = uzak;
      enIyi = p;
    }
  }
  return enIyi;
}
