import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';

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
  for (final o in ogeler) {
    final k = konum(o);
    final esik = pikselEsigi * pikselBasinaMetre(k.latitude, yakinlik);
    Kume<T>? bulunan;
    for (final kume in kumeler) {
      if (mesafe(konum(kume.bas), k) < esik) {
        bulunan = kume;
        break;
      }
    }
    if (bulunan == null) {
      kumeler.add(Kume(o, [o]));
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
  for (final k in adaylar) {
    Kume<T>? komsu;
    for (final s in sonuc) {
      if (piksel(s.bas, k.bas) < pikselEsigi * 0.8) {
        komsu = s;
        break;
      }
    }
    if (komsu == null) {
      sonuc.add(Kume(k.bas, [...k.uyeler]));
    } else {
      komsu.uyeler
        ..addAll(k.uyeler)
        ..sort((a, b) => sira[a]!.compareTo(sira[b]!));
    }
  }
  return sonuc;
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
  return dil('$ad · $adet yer', '$ad · $adet places');
}
