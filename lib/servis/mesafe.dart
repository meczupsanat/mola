import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../model/mekan.dart';
import 'yol_sade.dart';

const Distance _mesafe = Distance();

/// İki nokta arasındaki kuş uçuşu mesafe (metre).
double metreArasi(LatLng a, LatLng b) => _mesafe.as(LengthUnit.Meter, a, b);

/// Bir mekân ve kullanıcıya olan uzaklığı.
class YakinMekan {
  const YakinMekan(this.mekan, this.metre);
  final Mekan mekan;
  final double metre;
}

/// [konum] çevresindeki [yaricapMetre] içindeki mekânlar, yakından uzağa.
/// [yaricapMetre] boşsa tüm mekânlar döner.
List<YakinMekan> yakindakiler(
  LatLng konum,
  List<Mekan> mekanlar, {
  double? yaricapMetre,
}) {
  final sonuc = <YakinMekan>[];
  for (final m in mekanlar) {
    final d = metreArasi(konum, m.konum);
    if (yaricapMetre == null || d <= yaricapMetre) {
      sonuc.add(YakinMekan(m, d));
    }
  }
  sonuc.sort((a, b) => a.metre.compareTo(b.metre));
  return sonuc;
}

/// Bir pikselin yerdeki karşılığı (metre); 256 piksellik karo ölçeği.
double metrePiksel(double enlem, double yakinlik) =>
    156543.03 * math.cos(enlem * math.pi / 180) / math.pow(2, yakinlik);

/// 3B haritaya yalnız ekranın çevresindeki pinler verilir, rota açıkken de:
/// "Tümü" seçiliyken İstanbul'un bin kadar pinini birden çizmek haritayı
/// kasıyordu (Müslüm, 31 Aralık 2026). Yarıçap ekranın gösterdiği yerin en
/// az iki katıdır; kaydırınca oradakiler gelir. İlçe ölçeğinde (13'ten
/// uzak) yerler zaten birkaç grupta toplanır: sınır yok.
double? pinYaricapi(double yakinlik) => yakinlik < 13
    ? null
    : (5000 * math.pow(2, 15 - yakinlik)).clamp(2000, 20000).toDouble();

/// Kamera, pinlerin son seçildiği [eski] noktadan yarıçapın üçte biri kadar
/// uzaklaştıysa pinler yenilenir; kenardaki pinler görünmeden önce gelir.
bool pinlerTazelensinMi(LatLng? eski, LatLng yeni, double yakinlik) {
  final r = pinYaricapi(yakinlik);
  return r != null && (eski == null || metreArasi(eski, yeni) > r / 3);
}

/// Ortalama yürüme hızıyla (4,8 km/sa) dakika cinsinden süre.
int yuruyusDakikasi(double metre) {
  if (metre <= 0) return 0;
  return (metre / 80).ceil();
}

/// "42 dk", "5 sa" ya da "5 sa 52 dk" biçiminde süre.
String dakikaYazisi(int dakika) => dakika < 60
    ? ceviri.m0Dk(dakika)
    : dakika % 60 == 0
    ? ceviri.m0Sa(dakika ~/ 60)
    : ceviri.m0Sa1Dk(dakika ~/ 60, dakika % 60);

/// "350 m" ya da "1,2 km" biçiminde gösterim.
String mesafeYazisi(double metre) {
  if (metre < 1000) {
    return arapcaMi ? '${metre.round()} م' : '${metre.round()} m';
  }
  // Yüz kilometreden sonra ondalık bir şey söylemez.
  final km = (metre / 1000).toStringAsFixed(metre < 99950 ? 1 : 0);
  // Arapçada ondalık ayıracı nokta değil "٫".
  if (arapcaMi) return '${km.replaceAll('.', '٫')} كم';
  if (ingilizceMi) return '$km km';
  return '${km.replaceAll('.', ',')} km';
}

/// Bir noktanın bir çizgiye (rota) en kısa uzaklığı (metre) ve çizgi boyunca
/// nerede olduğu (0 başı, büyüdükçe sona doğru).
({double metre, double sira}) cizgiyeUzaklik(LatLng p, List<LatLng> cizgi) {
  if (cizgi.isEmpty) return (metre: double.infinity, sira: 0);
  if (cizgi.length == 1) return (metre: metreArasi(p, cizgi.first), sira: 0);
  // Kısa mesafelerde düzlem yaklaşımı yeterince doğrudur.
  const r = 6371000.0;
  final kos = math.cos(p.latitude * math.pi / 180);
  double x(LatLng a) => (a.longitude - p.longitude) * math.pi / 180 * r * kos;
  double y(LatLng a) => (a.latitude - p.latitude) * math.pi / 180 * r;
  var enIyi = double.infinity;
  var sira = 0.0;
  for (var i = 0; i < cizgi.length - 1; i++) {
    final ax = x(cizgi[i]), ay = y(cizgi[i]);
    final bx = x(cizgi[i + 1]), by = y(cizgi[i + 1]);
    final dx = bx - ax, dy = by - ay;
    final uzunluk2 = dx * dx + dy * dy;
    var t = uzunluk2 == 0 ? 0.0 : -(ax * dx + ay * dy) / uzunluk2;
    t = t.clamp(0.0, 1.0);
    final px = ax + t * dx, py = ay + t * dy;
    final d = math.sqrt(px * px + py * py);
    if (d < enIyi) {
      enIyi = d;
      sira = i + t;
    }
  }
  return (metre: enIyi, sira: sira);
}

/// Bir yer rotaya bundan yakınsa "yolda" sayılır. Çit mesafesinden
/// bağımsızdır (Müslüm, 31 Aralık 2026: "200 metre yap 100 çok az oldu").
const double yolUstuMetresi = 200;

/// Yoldayken bir yer bundan yakınsa "Hemen yanında" yazar.
const double yanindaMetresi = 100;

/// Yol üstündeki bir yer ve yolun çizgisine uzaklığı.
typedef YoldakiYer = ({Mekan mekan, double metre});

/// Rotanın [esikMetre] yakınındaki yerler, yolda karşılaşılma sırasıyla.
List<YoldakiYer> yolUstundekiler(
  List<LatLng> cizgi,
  List<Mekan> mekanlar, {
  double esikMetre = yolUstuMetresi,
  String? haric,
}) {
  if (cizgi.isEmpty) return const [];
  cizgi = sadeCizgi(cizgi);
  final cevre = YolCevresi(cizgi, esikMetre);
  // Yolun çevresindeki kutunun dışında kalanlar tek tek ölçülmez.
  var enAz = cizgi.first.latitude, enCok = enAz;
  var boyAz = cizgi.first.longitude, boyCok = boyAz;
  for (final p in cizgi) {
    enAz = math.min(enAz, p.latitude);
    enCok = math.max(enCok, p.latitude);
    boyAz = math.min(boyAz, p.longitude);
    boyCok = math.max(boyCok, p.longitude);
  }
  final enPay = esikMetre / 110000;
  final kosinus = math.cos(math.max(enAz.abs(), enCok.abs()) * math.pi / 180);
  final boyPay = enPay / math.max(kosinus, 0.01);
  final bulunan = <(YoldakiYer, double)>[];
  for (final m in mekanlar) {
    if (m.id == haric) continue;
    final k = m.konum;
    if (k.latitude < enAz - enPay ||
        k.latitude > enCok + enPay ||
        k.longitude < boyAz - boyPay ||
        k.longitude > boyCok + boyPay) {
      continue;
    }
    if (!cevre.yakinOlabilir(k)) continue;
    final u = cizgiyeUzaklik(k, cizgi);
    if (u.metre <= esikMetre) {
      bulunan.add(((mekan: m, metre: u.metre), u.sira));
    }
  }
  bulunan.sort((a, b) => a.$2.compareTo(b.$2));
  return [for (final b in bulunan) b.$1];
}

/// [yolUstundekiler]'in birkaç parçalı yol için olanı (ör. vapurdan önceki ve
/// sonraki yürüyüş). Yer, en yakın geçilen parçada bir kez sayılır.
List<YoldakiYer> parcalarUstundekiler(
  Iterable<List<LatLng>> parcalar,
  List<Mekan> mekanlar, {
  double esikMetre = yolUstuMetresi,
  String? haric,
}) {
  final enYakin = <String, YoldakiYer>{};
  for (final p in parcalar) {
    for (final y in yolUstundekiler(
      p,
      mekanlar,
      esikMetre: esikMetre,
      haric: haric,
    )) {
      final eski = enYakin[y.mekan.id];
      if (eski == null || y.metre < eski.metre) enYakin[y.mekan.id] = y;
    }
  }
  return enYakin.values.toList();
}

/// Durakları [bas] noktasından başlayarak hep en yakın bir sonrakine
/// giderek sıralar. [bas] boşsa ilk durak yerinde kalır.
List<Mekan> enKisaSira(LatLng? bas, List<Mekan> duraklar) {
  final kalan = [...duraklar];
  final sonuc = <Mekan>[];
  var nerede = bas;
  if (nerede == null && kalan.isNotEmpty) {
    sonuc.add(kalan.removeAt(0));
    nerede = sonuc.first.konum;
  }
  while (kalan.isNotEmpty) {
    final burasi = nerede!;
    kalan.sort(
      (a, b) =>
          metreArasi(burasi, a.konum).compareTo(metreArasi(burasi, b.konum)),
    );
    final m = kalan.removeAt(0);
    sonuc.add(m);
    nerede = m.konum;
  }
  return sonuc;
}
