import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:latlong2/latlong.dart';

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
  return EdgeInsets.fromLTRB(sol + (dar ? 16 : 56), u, dar ? 16 : 104, a);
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
  // Kamera merkezi (ust + alt sınır) / 2 olduğundan üst boşluk, işaretin
  // ortadan aşağı kayacağı yolun iki katı kadar artar.
  return (
    ust: ust + gorunen * (2 * _isaretOrani(gorunen) - 1),
    alt: math.min(alt, yukseklik * 0.6),
  );
}

/// İşaretin ekrandaki yüksekliği ([takipBoslugu] ile aynı yer).
double takipNoktasi(
  double yukseklik, {
  required double ust,
  required double alt,
}) {
  final gorunen = math.max(0.0, yukseklik - ust - alt);
  return ust + gorunen * _isaretOrani(gorunen);
}

/// İşaret görünen alanın dörtte üçünde durur; alan darsa alttaki şeride
/// değmesin diye yukarı kayar, ama ortanın üstüne çıkmaz.
double _isaretOrani(double gorunen) =>
    gorunen <= 0 ? 0.5 : math.max(0.5, math.min(0.75, 1 - 48 / gorunen));

/// [noktalar]ı ekranın [bosluk] dışında kalan alanına sığdıran kamera: ekranın
/// ortasına gelecek yer ve yakınlık (256 piksellik karo ölçeği).
///
/// Mapbox'ın kendi sığdırması uzun yolda ve büyük pencerede yanıt vermiyor,
/// harita yerinden kıpırdamadan rota pencerenin altında kalıyordu (Müslüm,
/// 1 Ocak 2027: Rumkale'ye bisiklet). Hesap bizde olunca iki haritada da
/// aynı sonuç çıkar.
({LatLng merkez, double yakinlik})? sigdirmaKamerasi(
  List<LatLng> noktalar,
  Size ekran,
  EdgeInsets bosluk, {
  double enFazla = 17,
}) {
  if (noktalar.isEmpty || ekran.isEmpty) return null;
  final n = [for (final p in noktalar) dunyaNoktasi(p)];
  final sol = n.map((o) => o.dx).reduce(math.min);
  final sag = n.map((o) => o.dx).reduce(math.max);
  final ust = n.map((o) => o.dy).reduce(math.min);
  final alt = n.map((o) => o.dy).reduce(math.max);
  final en = math.max(40.0, ekran.width - bosluk.horizontal);
  final boy = math.max(40.0, ekran.height - bosluk.vertical);
  final buyutme = math.min(
    sag - sol < 1e-9 ? double.infinity : en / (sag - sol),
    alt - ust < 1e-9 ? double.infinity : boy / (alt - ust),
  );
  final z = buyutme.isInfinite
      ? enFazla
      : math.min(enFazla, math.log(buyutme / 256) / math.ln2);
  final dunya = 256 * math.pow(2, z);
  // Görünen alanın ortası ekranın ortası değildir; fark kadar kaydırılır.
  final ox = (sol + sag) / 2 - (bosluk.left - bosluk.right) / 2 / dunya;
  final oy = (ust + alt) / 2 - (bosluk.top - bosluk.bottom) / 2 / dunya;
  return (merkez: yeryuzuNoktasi(Offset(ox, oy)), yakinlik: z);
}

/// [p]nin Web Mercator'da 0-1 arası bir karedeki yeri.
Offset dunyaNoktasi(LatLng p) {
  final s = math.sin(p.latitude.clamp(-85.05, 85.05) * math.pi / 180);
  return Offset(
    (p.longitude + 180) / 360,
    0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi),
  );
}

/// [dunyaNoktasi]nın tersi.
LatLng yeryuzuNoktasi(Offset o) {
  final e = math.exp((0.5 - o.dy.clamp(0.0, 1.0)) * 2 * math.pi);
  return LatLng(
    (2 * math.atan(e) - math.pi / 2) * 180 / math.pi,
    (o.dx * 360 - 180).clamp(-180.0, 180.0),
  );
}
