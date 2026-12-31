import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Rotayı görünen haritaya sığdırırken bırakılacak kenar boşlukları.
///
/// [ust] üstteki kutunun alt kenarı, [alt] alttaki pencerenin yüksekliği
/// (telefonun düğmeleri dahil). İkisi de ekranda ölçülür: 31 Aralık'a kadar
/// sabit 260 ve 200 kullanılıyordu, pencere bunlardan yüksek olunca rota
/// pencerenin altında kalıyordu. [sol] yatay telefonda pencerenin solda
/// kapladığı genişlik.
EdgeInsets rotaBoslugu(
  Size ekran, {
  required double ust,
  required double alt,
  double sol = 0,
}) {
  // Hedef pini noktanın üstüne doğru 60 piksel taşar; altta konum işaretinin
  // yarısı için pay kalır.
  var u = ust + 62;
  var a = alt + 34;
  // Kısa ekranda (yatay telefon, büyük yazı) paylar kısılır; harita alanı
  // yine de kutuların dışında kalır.
  final eksik = 140 - (ekran.height - u - a);
  if (eksik > 0) {
    u -= math.min(eksik * 0.6, 54);
    a -= math.min(eksik * 0.4, 28);
  }
  final sigan = ekran.height - 40;
  if (u + a > sigan && u + a > 0) {
    final oran = math.max(0, sigan) / (u + a);
    u *= oran;
    a *= oran;
  }
  // Sağdaki yuvarlak düğmeler rotanın ucunu örtmesin.
  final dar = ekran.width - sol < 260;
  return EdgeInsets.fromLTRB(sol + (dar ? 16 : 56), u, dar ? 16 : 92, a);
}

/// Yol tarifinde kameranın üst ve alt boşluğu: konum işareti, üstteki dönüş
/// şeridi ile alttaki süre şeridinin arasında kalan haritanın alt kısmında
/// durur; önü açık kalır.
({double ust, double alt}) takipBoslugu(
  double yukseklik, {
  required double ust,
  required double alt,
}) {
  final gorunen = math.max(0.0, yukseklik - ust - alt);
  // İşaret görünen alanın dörtte üçünde: kamera merkezi (ust + alt sınır) / 2
  // olduğundan üst boşluk görünen alanın yarısı kadar artar.
  return (ust: ust + gorunen * 0.5, alt: math.min(alt, yukseklik * 0.6));
}

/// İşaretin ekrandaki yüksekliği ([takipBoslugu] ile aynı yer).
double takipNoktasi(
  double yukseklik, {
  required double ust,
  required double alt,
}) => ust + math.max(0.0, yukseklik - ust - alt) * 0.75;
