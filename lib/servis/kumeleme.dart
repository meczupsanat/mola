import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'yol_sade.dart';

/// Haritada birbirine çok yakın düşen pinleri tek bir pinde toplar.
///
/// Çarşı gibi sık yerlerde pinler üst üste biner, dokunuş yanlış yere gider.
/// Bu yüzden ekranda [pikselEsigi]'nden yakın olan yerler bir kümeye girer.
/// Kümenin başında en önemli yer durur, pinin üstünde kaç yer olduğu yazar.
class Kume<T> {
  Kume(this.bas, this.uyeler);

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
/// Pinleri birleştirme mesafesi (ekran pikseli). Sokak ölçeğinde pinler
/// ayrı durur; şehir ölçeğine uzaklaştıkça daha büyük gruplar oluşur.
double kumeEsigi(double yakinlik) {
  if (yakinlik >= 15) return 40;
  if (yakinlik <= 12) return 64;
  return 40 + (15 - yakinlik) * 8;
}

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

/// Haritanın hangi ölçekte nasıl toplandığı.
enum GrupOlcegi {
  /// Şehir ölçeği: yerler ilçelerine göre toplanır.
  ilce,

  /// Semt ölçeği: yerler mahallelerine göre toplanır.
  mahalle,

  /// Sokak ölçeği: yerler tek tek görünür, yalnız üst üste binenler birleşir.
  tek,
}

GrupOlcegi grupOlcegi(double yakinlik) {
  if (yakinlik < 13) return GrupOlcegi.ilce;
  if (yakinlik < 15) return GrupOlcegi.mahalle;
  return GrupOlcegi.tek;
}

/// Yerleri uzaktayken ilçelerine, biraz yaklaşınca mahallelerine göre
/// toplar; yakından bakarken [kumele] gibi tek tek bırakır.
///
/// [ogeler] önem sırasıyla verilmeli; her grubun pininde en değerli yer
/// durur. Kalabalık bir grubun ikinci değerli yeri de, ilkinden yeterince
/// uzaksa, kendi başına görünür kalır. Semti bilinmeyen yerler ekrandaki
/// yakınlıklarına göre toplanır. Sonunda üst üste binen grup pinleri de
/// birleşir; ekranda okunmayan pin kalmaz.
List<Kume<T>> semtleKumele<T>(
  List<T> ogeler,
  LatLng Function(T) konum,
  (String?, String?)? Function(T) semt, {
  required double yakinlik,
  double pikselEsigi = 40,
  int ikinciIcinEnAz = 6,
}) {
  final olcek = grupOlcegi(yakinlik);
  if (olcek == GrupOlcegi.tek) {
    return kumele(ogeler, konum, yakinlik: yakinlik, pikselEsigi: pikselEsigi);
  }
  final sira = <T, int>{};
  for (var i = 0; i < ogeler.length; i++) {
    sira[ogeler[i]] = i;
  }
  final gruplar = <String, List<T>>{};
  final sahipsiz = <T>[];
  for (final o in ogeler) {
    final s = semt(o);
    final ilce = s?.$2;
    if (ilce == null) {
      sahipsiz.add(o);
      continue;
    }
    final anahtar = olcek == GrupOlcegi.ilce ? ilce : '$ilce|${s?.$1 ?? '-'}';
    (gruplar[anahtar] ??= []).add(o);
  }

  const mesafe = Distance();
  double piksel(T a, T b) {
    final ka = konum(a);
    return mesafe(ka, konum(b)) / pikselBasinaMetre(ka.latitude, yakinlik);
  }

  final adaylar = <Kume<T>>[];
  for (final uyeler in gruplar.values) {
    final bas = uyeler.first;
    // İlçenin yerleri ekrana yayılmışsa ("Yavuzeli · 5 yer" kümesine
    // dokununca olduğu gibi) tek pinde tutulmaz, kendi yerlerinde görünür.
    if (uyeler.length > 1 &&
        _ekranaYayilmisMi(
          uyeler.map(konum),
          pikselBasinaMetre(konum(bas).latitude, yakinlik),
        )) {
      adaylar.addAll(
        kumele(uyeler, konum, yakinlik: yakinlik, pikselEsigi: pikselEsigi),
      );
      continue;
    }
    if (uyeler.length >= ikinciIcinEnAz) {
      final ikinci = uyeler[1];
      if (piksel(bas, ikinci) > pikselEsigi * 2) {
        adaylar.add(
          Kume(bas, [
            for (final u in uyeler)
              if (u != ikinci) u,
          ]),
        );
        adaylar.add(Kume(ikinci, [ikinci]));
        continue;
      }
    }
    adaylar.add(Kume(bas, [...uyeler]));
  }
  adaylar.addAll(
    kumele(sahipsiz, konum, yakinlik: yakinlik, pikselEsigi: pikselEsigi),
  );
  adaylar.sort((a, b) => sira[a.bas]!.compareTo(sira[b.bas]!));

  // Üst üste binen pinler birleşir; daha değerli olan baş kalır.
  final sonuc = <Kume<T>>[];
  final izgara = _izgaraKur<T>(
    adaylar.map((k) => konum(k.bas)),
    yakinlik,
    pikselEsigi * 0.8,
  );
  for (final k in adaylar) {
    final yer = konum(k.bas);
    final komsu = izgara.ilk(
      yer,
      (s) => piksel(s.bas, k.bas) < pikselEsigi * 0.8,
    );
    if (komsu == null) {
      final yeni = Kume(k.bas, [...k.uyeler]);
      sonuc.add(yeni);
      izgara.ekle(yer, yeni);
    } else {
      komsu.uyeler
        ..addAll(k.uyeler)
        ..sort((a, b) => sira[a]!.compareTo(sira[b]!));
    }
  }
  return sonuc;
}

/// Bir ilçenin yerleri telefon ekranını enine ya da boyuna kaplıyorsa grup
/// dağılır. Kümeye dokununca harita yerleri tam bu kadar geniş gösterir
/// (en dar telefonda bile).
bool _ekranaYayilmisMi(Iterable<LatLng> noktalar, double metrePiksel) {
  const d = Distance();
  final k = kutuKoseleri(noktalar);
  return d(k[0], k[3]) > 200 * metrePiksel || d(k[0], k[1]) > 300 * metrePiksel;
}

/// Grup pininin altına yazılan ad: ilçe ölçeğinde "Fatih · 24 yer",
/// mahalle ölçeğinde "Balat · 6 yer". Tek yerde ve sokak ölçeğinde boş.
String? grupEtiketi(GrupOlcegi olcek, (String?, String?)? semt, int adet) {
  if (adet < 2 || semt == null) return null;
  final ad = switch (olcek) {
    GrupOlcegi.ilce => semt.$2,
    GrupOlcegi.mahalle => semt.$1 ?? semt.$2,
    GrupOlcegi.tek => null,
  };
  if (ad == null || ad.isEmpty) return null;
  return ceviri.m01Yer(ad, adet);
}
