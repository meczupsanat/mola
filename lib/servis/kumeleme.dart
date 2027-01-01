import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

/// Haritadaki bir grubun hangi kademede olduğu.
enum GrupKademesi { il, ilce, semt, yer }

/// Haritada birbirine çok yakın düşen pinleri tek bir pinde toplar.
///
/// Çarşı gibi sık yerlerde pinler üst üste biner, dokunuş yanlış yere gider.
/// Bu yüzden ekranda [pikselEsigi]'nden yakın olan yerler bir kümeye girer.
/// Kümenin başında en önemli yer durur, pinin üstünde kaç yer olduğu yazar.
class Kume<T> {
  Kume(
    this.bas,
    this.uyeler, {
    this.kademe = GrupKademesi.yer,
    this.adlar = const [],
    this.konum,
    this.bagliYer,
  });

  /// Grubun kademesi ve adları; ilki en önemli semtin ya da ilçenin adıdır.
  final GrupKademesi kademe;
  final List<String> adlar;

  /// Pinin haritadaki yeri; boşsa baştaki yerin konumu.
  final LatLng? konum;

  /// Pin adı okunsun diye yana kaydıysa asıl yeri; ince bir çizgiyle bağlanır.
  final LatLng? bagliYer;

  /// Kümenin pininde gösterilen yer.
  final T bas;

  /// Baş dahil kümedeki bütün yerler, önem sırasıyla.
  final List<T> uyeler;

  bool get tekMi => uyeler.length == 1;
}

/// Web Mercator'da bir pikselin kaç metre tuttuğu.
double pikselBasinaMetre(double enlem, double yakinlik) =>
    156543.03392 * math.cos(enlem * math.pi / 180) / math.pow(2, yakinlik);

/// Pinleri yaklaşık [_kenar] metrelik karelere ayırır; bir pinin komşusu
/// bütün listede değil yalnız çevresindeki dokuz karede aranır. "Tümü"
/// seçiliyken İstanbul'da 900'den çok yer var: herkesi herkesle ölçmek her
/// ekran yenilemesinde haritayı donduruyordu (Müslüm, 31 Aralık 2026).
class _Izgara<T> {
  _Izgara(double metre, double enlem)
    : _enlemAdim = metre / 110500,
      _boylamAdim = metre / (111320 * math.cos(enlem * math.pi / 180) * 0.98);

  final double _enlemAdim;
  final double _boylamAdim;
  final _kareler = <(int, int), List<(int, T)>>{};
  var _sayi = 0;

  (int, int) _kare(LatLng p) =>
      ((p.latitude / _enlemAdim).floor(), (p.longitude / _boylamAdim).floor());

  void ekle(LatLng p, T oge) => (_kareler[_kare(p)] ??= []).add((_sayi++, oge));

  /// Çevredeki [uygun] ögelerden ilk eklenen; yoksa boş.
  T? ilk(LatLng p, bool Function(T) uygun) {
    final (e, b) = _kare(p);
    (int, T)? bulunan;
    for (var i = e - 1; i <= e + 1; i++) {
      for (var j = b - 1; j <= b + 1; j++) {
        for (final o in _kareler[(i, j)] ?? const []) {
          if (bulunan != null && o.$1 > bulunan.$1) break;
          if (uygun(o.$2)) {
            bulunan = o;
            break;
          }
        }
      }
    }
    return bulunan?.$2;
  }
}

/// Karelerin, listedeki en uzun pin aralığını (en güneydeki enlem) kapsayan
/// kenarı.
_Izgara<Kume<T>> _izgaraKur<T>(
  Iterable<LatLng> konumlar,
  double yakinlik,
  double piksel,
) {
  var guney = 90.0, kuzey = 0.0;
  for (final k in konumlar) {
    guney = math.min(guney, k.latitude.abs());
    kuzey = math.max(kuzey, k.latitude.abs());
  }
  return _Izgara(piksel * pikselBasinaMetre(guney, yakinlik) * 1.02, kuzey);
}

/// [ogeler] önem sırasıyla verilmeli (en önemli ilk).
/// Yakınlık [birlesmeyiBirak] ve üstündeyse hiçbir yer birleşmez.
List<Kume<T>> kumele<T>(
  List<T> ogeler,
  LatLng Function(T) konum, {
  required double yakinlik,
  double pikselEsigi = 40,
  double birlesmeyiBirak = 18,
}) {
  if (yakinlik >= birlesmeyiBirak) {
    return [
      for (final o in ogeler) Kume(o, [o]),
    ];
  }
  const mesafe = Distance();
  final kumeler = <Kume<T>>[];
  final izgara = _izgaraKur<T>(ogeler.map(konum), yakinlik, pikselEsigi);
  for (final o in ogeler) {
    final k = konum(o);
    final esik = pikselEsigi * pikselBasinaMetre(k.latitude, yakinlik);
    final bulunan = izgara.ilk(k, (b) => mesafe(konum(b.bas), k) < esik);
    if (bulunan == null) {
      final yeni = Kume(o, [o]);
      kumeler.add(yeni);
      izgara.ekle(k, yeni);
    } else {
      bulunan.uyeler.add(o);
    }
  }
  return kumeler;
}
