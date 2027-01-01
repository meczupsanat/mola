import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

/// Şehirler arası yolun hesapları.
///
/// İstanbul'dan Mersin'e bisiklet yolu on binlerce noktadan oluşur. Ekran
/// her yenilendiğinde bütün noktalar bütün yerlerle ölçülüyor, telefon
/// yarım dakika donuyordu (Müslüm, 1 Ocak 2027). Burada üç çare var:
/// hesaplar yolun sadeleşmiş hâliyle yapılır, yola uzak yerler tek bakışta
/// elenir ve bir kez bulunan sonuç akılda tutulur.

const _enlemMetresi = 110574.0;
const _boylamMetresi = 111320.0;

/// Bundan az noktalı çizgi olduğu gibi kalır.
const sadeNoktaSiniri = 1500;

final _sadeler = Expando<List<LatLng>>();

/// Çizginin hesaplar için sadeleşmiş hâli; aynı çizgi için bir kez bulunur.
/// Sapma yolun uzunluğuyla büyür ama 20 metreyi geçmez.
List<LatLng> sadeCizgi(List<LatLng> cizgi) {
  if (cizgi.length <= sadeNoktaSiniri) return cizgi;
  return _sadeler[cizgi] ??= sadelestir(
    cizgi,
    (cizgi.length / sadeNoktaSiniri * 2).clamp(2, 20).toDouble(),
  );
}

/// Douglas-Peucker: çizgiden [sapma] metreden az ayrılan noktalar atılır.
List<LatLng> sadelestir(List<LatLng> n, double sapma) {
  if (n.length < 3) return n;
  final kos = math.cos(
    (n.first.latitude + n.last.latitude) / 2 * math.pi / 180,
  );
  final x = [for (final p in n) p.longitude * _boylamMetresi * kos];
  final y = [for (final p in n) p.latitude * _enlemMetresi];
  final kalsin = List.filled(n.length, false)
    ..[0] = true
    ..[n.length - 1] = true;
  final sira = <(int, int)>[(0, n.length - 1)];
  while (sira.isNotEmpty) {
    final (a, b) = sira.removeLast();
    final dx = x[b] - x[a], dy = y[b] - y[a];
    final boy2 = dx * dx + dy * dy;
    var enUzak = sapma * sapma;
    var yer = -1;
    for (var i = a + 1; i < b; i++) {
      var t = boy2 == 0
          ? 0.0
          : ((x[i] - x[a]) * dx + (y[i] - y[a]) * dy) / boy2;
      t = t.clamp(0.0, 1.0);
      final ex = x[i] - x[a] - t * dx, ey = y[i] - y[a] - t * dy;
      final u = ex * ex + ey * ey;
      if (u > enUzak) {
        enUzak = u;
        yer = i;
      }
    }
    if (yer < 0) continue;
    kalsin[yer] = true;
    if (yer - a > 1) sira.add((a, yer));
    if (b - yer > 1) sira.add((yer, b));
  }
  return [
    for (var i = 0; i < n.length; i++)
      if (kalsin[i]) n[i],
  ];
}

/// Çizginin çevresini karelere ayırır: bir yerin çizgiye [esik] metreden
/// yakın olamayacağını çizgiyi dolaşmadan söyler. "Olabilir" denen yer
/// ayrıca ölçülmelidir.
class YolCevresi {
  YolCevresi(List<LatLng> cizgi, double esik) : _kenar = esik * 1.4 {
    if (cizgi.isEmpty) return;
    var g = 90.0, k = -90.0;
    for (final p in cizgi) {
      g = math.min(g, p.latitude);
      k = math.max(k, p.latitude);
    }
    _kos = math.max(0.01, math.cos((g + k) / 2 * math.pi / 180));
    var onceki = _yer(cizgi.first);
    _isaretle(onceki);
    for (final p in cizgi.skip(1)) {
      final q = _yer(p);
      final dx = q.$1 - onceki.$1, dy = q.$2 - onceki.$2;
      // Yarım eşikte bir işaret: aradan kare atlanmaz.
      final adim = (math.sqrt(dx * dx + dy * dy) / (esik / 2)).ceil();
      for (var i = 1; i <= adim; i++) {
        _isaretle((onceki.$1 + dx * i / adim, onceki.$2 + dy * i / adim));
      }
      onceki = q;
    }
  }

  final double _kenar;
  double _kos = 1;
  final _kareler = <(int, int)>{};

  (double, double) _yer(LatLng p) =>
      (p.longitude * _boylamMetresi * _kos, p.latitude * _enlemMetresi);

  void _isaretle((double, double) q) =>
      _kareler.add(((q.$1 / _kenar).floor(), (q.$2 / _kenar).floor()));

  bool yakinOlabilir(LatLng p) {
    final q = _yer(p);
    final a = (q.$1 / _kenar).floor(), b = (q.$2 / _kenar).floor();
    for (var i = a - 1; i <= a + 1; i++) {
      for (var j = b - 1; j <= b + 1; j++) {
        if (_kareler.contains((i, j))) return true;
      }
    }
    return false;
  }
}

/// Noktaları çevreleyen kutunun dört köşesi. Haritayı bir yola sığdırmak
/// için yeter; on binlerce noktayı haritaya göndermek ekranı donduruyordu.
List<LatLng> kutuKoseleri(Iterable<LatLng> noktalar) {
  if (noktalar.isEmpty) return const [];
  var g = 90.0, k = -90.0, b = 180.0, d = -180.0;
  for (final p in noktalar) {
    g = math.min(g, p.latitude);
    k = math.max(k, p.latitude);
    b = math.min(b, p.longitude);
    d = math.max(d, p.longitude);
  }
  return [LatLng(g, b), LatLng(k, b), LatLng(k, d), LatLng(g, d)];
}

/// Son hesabı aklında tutar: [anahtar] aynı nesnelerden oluştukça yeniden
/// hesaplanmaz.
class Bellek<T> {
  List<Object?>? _anahtar;
  late T _deger;

  T al(List<Object?> anahtar, T Function() hesapla) {
    final e = _anahtar;
    if (e != null && e.length == anahtar.length) {
      var ayni = true;
      for (var i = 0; ayni && i < e.length; i++) {
        ayni = identical(e[i], anahtar[i]) || e[i] == anahtar[i];
      }
      if (ayni) return _deger;
    }
    _deger = hesapla();
    _anahtar = anahtar;
    return _deger;
  }
}
