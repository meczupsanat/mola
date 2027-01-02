import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:latlong2/latlong.dart';

import '../durum/semt_sayfalari.dart' show semtAdi;
import '../harita/gorunen_alan.dart';
import '../harita/kamera_boslugu.dart';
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

/// Grup pinlerinin altına yazılan kısa adlar: ilçe ölçeğinde "Fatih", semt
/// ölçeğinde "Balat". Kaç yer olduğu pinin köşesinde durur, adın yanına
/// yazılmaz (Müslüm, 2 Ocak 2027: "haritada uzun uzun yer adları var").
///
/// Bir ad ekranda bir kez yazar. Dağılan ilçenin ikinci grubu semtinin adını
/// alır; o da yazılmışsa adsız kalır.
Map<Kume<T>, String> grupAdlari<T>(
  List<Kume<T>> kumeler,
  GrupOlcegi olcek,
  (String?, String?)? Function(T) semt,
) {
  if (olcek == GrupOlcegi.tek) return const {};
  final adlar = Map<Kume<T>, String>.identity();
  final yazilan = <String>{};
  for (final k in kumeler) {
    if (k.tekMi) continue;
    final s = semt(k.bas);
    final mahalle = s?.$1 == null ? null : semtAdi(s!.$1!);
    final sirayla = olcek == GrupOlcegi.ilce
        ? [s?.$2, mahalle]
        : [mahalle, s?.$2];
    for (final ad in sirayla) {
      if (ad == null || ad.isEmpty || !yazilan.add(ad)) continue;
      adlar[k] = ad;
      break;
    }
  }
  return adlar;
}

/// [adlar]dan boş yere sığanlar ve yazının ortasının pinin ucuna göre yeri.
/// Ad pinin altına ortalanır, yanı doluysa sağa ya da sola kayar; yine
/// sığmazsa yazılmaz. Ne bir pine ne de daha önemli bir ada biner. [kumeler]de
/// sonra gelen grup daha önemlidir.
Map<Kume<T>, ({String ad, Offset yer})> bosaSiganAdlar<T>(
  List<Kume<T>> kumeler,
  Map<Kume<T>, String> adlar,
  LatLng Function(T) konum,
  double yakinlik,
) {
  final sonuc = Map<Kume<T>, ({String ad, Offset yer})>.identity();
  if (adlar.isEmpty) return sonuc;
  final olcek = 256 * math.pow(2, yakinlik).toDouble();
  final yerler = {
    for (final k in kumeler) k: dunyaNoktasi(konum(k.bas)) * olcek,
  };
  final dolu = [
    for (final p in yerler.values) Rect.fromLTWH(p.dx - 24, p.dy - 52, 54, 52),
  ];
  for (final k in kumeler.reversed) {
    final ad = adlar[k];
    if (ad == null) continue;
    final en = ad.length * 6.8 + 6;
    for (final yer in [
      const Offset(0, 10),
      Offset(en / 2, 10),
      Offset(-en / 2, 10),
    ]) {
      final kutu = Rect.fromCenter(
        center: yerler[k]! + yer,
        width: en,
        height: 15,
      );
      if (dolu.any(kutu.overlaps)) continue;
      dolu.add(kutu);
      sonuc[k] = (ad: ad, yer: yer);
      break;
    }
  }
  return sonuc;
}

/// Haritanın bakacağı yer: ekranın ortası ve yakınlık.
typedef HaritaGorusu = ({LatLng merkez, double yakinlik});

/// Bu kadar yere kadar grubun hepsi ekrana sığdırılır.
const kumeSigdirmaSiniri = 12;

/// Grup pinine dokununca harita bu kadar yaklaşır: ilçeler, sonra semtler,
/// sonra sokaklar açılır.
const kumeAdimi = 2.0;

/// Kalabalık grupta bundan az yaklaşmak dokunuşu boşa harcar.
const kumeEnAzAdim = 1.2;

/// Tek dokunuşta en çok bu kadar yaklaşılır; göz nereye inildiğini izler.
const kumeEnCokAdim = 4.0;

/// [k] grubuna dokununca gidilecek görüş. Yerler en yakında da ayrılmıyorsa
/// (ör. kale ve içindeki müze) boş döner, seçim listesi açılır.
///
/// Az yerli grubun hepsi ekranda kalır: Yavuzeli'ne dokununca Rumkale
/// görünürken öteki yerler ekranın dışında kalıyordu (Müslüm, 1 Ocak 2027).
/// Kalabalık grup sığıyorsa yine hepsi, sığmıyorsa pinin çevresi görünür;
/// ekran grubun dışındaki boşluğa kaymaz. [kumelet] verilen ölçekte haritadaki
/// grupları kurar; dokunulan grup aynı kalacaksa biraz daha yaklaşılır,
/// dokunuş boşa gitmez.
HaritaGorusu? kumeyeYaklas<T>(
  Kume<T> k,
  LatLng Function(T) konum,
  double yakinlik,
  Size ekran,
  EdgeInsets bosluk, {
  required List<Kume<T>> Function(double yakinlik) kumelet,
  double Function(double yakinlik) egim = _egimsiz,
}) {
  final yerler = [for (final u in k.uyeler) konum(u)];
  if (yakinlik >= 16.5 || ayrilmazMi(yerler)) return null;
  final sigan = sigdirmaKamerasi(kutuKoseleri(yerler), ekran, bosluk)!;
  final enCok = math.min(17.0, yakinlik + kumeEnCokAdim);
  final uyeler = k.uyeler.toSet();
  Iterable<Kume<T>> parcalar(double z) =>
      kumelet(z).where((g) => g.uyeler.any(uyeler.contains));
  bool ayniMi(double z) => parcalar(z).length < 2;

  /// [z] ölçeğinde dokunulan gruptan ekranda kalanlar: 2 bütün pinler, 1
  /// bütün yerler (biri komşu pinin altında olabilir), 0 eksik ya da grup
  /// hiç açılmamış.
  int kalan(double z) {
    final p = parcalar(z);
    if (p.length < 2) return 0;
    final alan = GorunenAlan(
      merkez: sigan.merkez,
      yakinlik: z,
      ekran: ekran,
      egim: egim(z),
    );
    if (p.every((g) => alan.iceriyorMu(konum(g.bas)))) return 2;
    return yerler.every(alan.iceriyorMu) ? 1 : 0;
  }

  final azMi = k.uyeler.length <= kumeSigdirmaSiniri;
  final enAz = yakinlik + (azMi ? 0.3 : kumeEnAzAdim);
  // Hepsini gösteren en yakın ölçek. Eğik haritada alt kenar daralır,
  // ekranın dışında kalan olursa biraz geri çekilir. Az yerli grup ekrana
  // ucu ucuna sığıyorsa kenar payı da kullanılır.
  final olcekler = [
    for (var z = math.min(enCok, sigan.yakinlik); z > enAz; z -= 0.1) z,
    if (azMi)
      for (
        var z = math.max(enAz, sigan.yakinlik + 0.05);
        z < math.min(enCok, sigan.yakinlik + 0.8);
        z += 0.1
      )
        z,
  ];
  double? yedek;
  for (final z in olcekler) {
    final n = kalan(z);
    if (n == 2) return (merkez: sigan.merkez, yakinlik: z);
    if (n == 1) yedek ??= z;
  }
  if (yedek != null) return (merkez: sigan.merkez, yakinlik: yedek);
  var z = math.min(enCok, yakinlik + kumeAdimi);
  while (z < enCok && ayniMi(z)) {
    z = math.min(enCok, z + 0.25);
  }
  return (merkez: _ortala(yerler, konum(k.bas), z, ekran, bosluk), yakinlik: z);
}

double _egimsiz(double _) => 0;

/// [z] ölçeğinde ekranın ortası: yerler sığıyorsa ortaları, sığmıyorsa [pin].
/// Ekran yerlerin dışındaki boşluğa taşmaz.
LatLng _ortala(
  List<LatLng> yerler,
  LatLng pin,
  double z,
  Size ekran,
  EdgeInsets bosluk,
) {
  final olcek = 256 * math.pow(2, z).toDouble();
  final n = [for (final y in yerler) dunyaNoktasi(y) * olcek];
  final p = dunyaNoktasi(pin) * olcek;
  double orta(double Function(Offset) eksen, double yer) {
    final a = n.map(eksen).reduce(math.min), b = n.map(eksen).reduce(math.max);
    return b - a <= yer
        ? (a + b) / 2
        : eksen(p).clamp(a + yer / 2, b - yer / 2);
  }

  final x = orta((o) => o.dx, ekran.width - bosluk.horizontal);
  final y = orta((o) => o.dy, ekran.height - bosluk.vertical);
  return yeryuzuNoktasi(
    Offset(
      (x - (bosluk.left - bosluk.right) / 2) / olcek,
      (y - (bosluk.top - bosluk.bottom) / 2) / olcek,
    ),
  );
}

/// Yerler en yakın ölçekte de üst üste mi kalıyor (ör. kale ve içindeki
/// müze)? Öyleyse yaklaşmak boşunadır, seçim listesi hemen açılır.
bool ayrilmazMi(List<LatLng> uyeler) =>
    kumele(uyeler, (p) => p, yakinlik: 17).length == 1;
