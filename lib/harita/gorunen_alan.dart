import 'dart:math' as math;
import 'dart:ui';

import 'package:latlong2/latlong.dart';

import '../servis/mesafe.dart';

/// 3B haritada kameranın gördüğü yer.
///
/// Haritaya yalnız ekrandaki ve hemen yakınındaki pinler verilir. Önceden
/// ekranın ortasından 5-20 km'lik bir çember alınıyordu: Tarihi Yarımada'da
/// 318 pin çiziliyor, ekranda 75 kadarı görünüyordu (Müslüm'ün ölçümü,
/// 1 Ocak 2027: saniyede 20 kare). Ekranda görünen hiçbir pin eksilmez.
class GorunenAlan {
  const GorunenAlan({
    required this.merkez,
    required this.yakinlik,
    required this.ekran,
    this.yon = 0,
    this.egim = 0,
    this.kayma = 0,
  });

  /// Kameranın baktığı nokta.
  final LatLng merkez;

  /// 256 piksellik karo ölçeğinde yakınlık.
  final double yakinlik;
  final Size ekran;

  /// Yukarının baktığı yön ve kameranın eğimi (derece).
  final double yon;
  final double egim;

  /// Bakılan noktanın ekran ortasından aşağı kayması (piksel): yol
  /// tarifinde konum işareti altta durur, önü daha çok görünür.
  final double kayma;

  /// Mapbox'ın görüş açısında kamera, ekran boyunun bir buçuk katı
  /// uzaktadır.
  static const _uzaklik = 1.5;

  /// Ufka doğru bundan ötesi (piksel) pinsizdir; eğik haritada ufuktaki
  /// bütün şehir hesaba girmesin.
  static const _enUzak = 1600.0;

  static const _derece = math.pi / 180;

  /// [p] ekranda mı? [pay] 0,5 ise her kenardan yarım ekran ötesi de sayılır.
  bool iceriyorMu(LatLng p, {double pay = 0}) {
    final mp = metrePiksel(merkez.latitude, yakinlik);
    final dogu =
        (p.longitude - merkez.longitude) *
        111320 *
        math.cos(merkez.latitude * _derece) /
        mp;
    final kuzey = (p.latitude - merkez.latitude) * 111320 / mp;
    final s = math.sin(yon * _derece), c = math.cos(yon * _derece);
    final sag = dogu * c - kuzey * s;
    final ileri = dogu * s + kuzey * c;
    if (ileri > _enUzak * (1 + pay / 2)) return false;
    final d = _uzaklik * ekran.height;
    final derinlik = d + ileri * math.sin(egim * _derece);
    // Kameranın arkasında kalan yer.
    if (derinlik <= d * 0.05) return false;
    final x = sag * d / derinlik;
    final y = ileri * math.cos(egim * _derece) * d / derinlik;
    final yari = ekran.height / 2;
    return x.abs() <= ekran.width * (0.5 + pay) &&
        y <= yari + kayma + ekran.height * pay &&
        y >= -(yari - kayma) - ekran.height * pay;
  }

  /// Ekrandaki ([x], [y]) noktasının yeri; orta (0, 0), yukarı artı.
  LatLng _yer(double x, double y) {
    final d = _uzaklik * ekran.height;
    final payda = d * math.cos(egim * _derece) - y * math.sin(egim * _derece);
    // Ufkun üstü: en uzak pin çizgisi.
    final ileri = payda <= 0 ? _enUzak : math.min(_enUzak, y * d / payda);
    final derinlik = d + ileri * math.sin(egim * _derece);
    final sag = x * derinlik / d;
    final s = math.sin(yon * _derece), c = math.cos(yon * _derece);
    final mp = metrePiksel(merkez.latitude, yakinlik);
    final dogu = sag * c + ileri * s;
    final kuzey = ileri * c - sag * s;
    return LatLng(
      (merkez.latitude + kuzey * mp / 111320).clamp(-85, 85),
      (merkez.longitude +
              dogu * mp / (111320 * math.cos(merkez.latitude * _derece)))
          .clamp(-180, 180),
    );
  }

  /// [yeni] kamera, pinleri bu alana [pay] payla göre seçilmiş haritanın
  /// dışına taşıyor mu: taşıyorsa pinler yeniden seçilir.
  bool tasiyorMu(GorunenAlan yeni, {required double pay}) {
    final en = yeni.ekran.width / 2, boy = yeni.ekran.height / 2;
    for (final x in [-en, en]) {
      for (final y in [-boy + yeni.kayma, boy + yeni.kayma]) {
        if (!iceriyorMu(yeni._yer(x, y), pay: pay)) return true;
      }
    }
    return false;
  }
}
