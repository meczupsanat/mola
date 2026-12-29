import 'dart:convert';
import 'dart:math' as math;

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../model/alerjen.dart';
import '../model/mekan.dart';
import 'alerjen.dart';
import 'mesafe.dart';

/// Hava önerilerinin dayandığı yayımlanmış eşikler:
/// - Sıcak: ABD Ulusal Hava Servisi (NWS) hissedilen sıcaklık sınıfları:
///   27-32 °C dikkat, 32-39 °C aşırı dikkat, 39-52 °C tehlike,
///   52 °C ve üstü aşırı tehlike (weather.gov/ama/HeatIndex).
/// - Soğuk: Kanada Çevre Bakanlığı (ECCC) rüzgâr soğuğu sınıfları:
///   0 ile -9 düşük, -10 ile -27 orta, -28 ile -39 yüksek, -40 ve altı
///   çok yüksek risk. Rüzgâr soğuğu yalnız hava 0 °C ya da altındayken ve
///   rüzgâr 5 km/sa ya da üstündeyken hesaplanır.
/// - Güneş: ABD Çevre Koruma Ajansı (EPA) UV indeksi: 3-7 koruma gerekir,
///   8 ve üstü ekstra koruma gerekir.
/// - Bisiklet rüzgârı: Beaufort ölçeği (5 sert, 6 kuvvetli rüzgâr).
/// MOLA bu eşiklerle konuşur ama sağlık uygulaması değildir; dil ölçülü kalır.
const havaKaynaklari =
    'NWS hissedilen sıcaklık sınıfları, ECCC rüzgâr soğuğu sınıfları, '
    'EPA UV indeksi, bisiklet için Beaufort rüzgâr ölçeği.';

/// Bir saatlik hava tahmini.
class HavaSaati {
  const HavaSaati({
    required this.zaman,
    required this.sicaklik,
    required this.hissedilen,
    this.uv = 0,
    this.yagisOlasiligi = 0,
    this.ruzgar = 0,
  });

  final DateTime zaman;

  /// Hava sıcaklığı (°C).
  final double sicaklik;

  /// Nem ve rüzgârla birlikte hissedilen sıcaklık (°C).
  final double hissedilen;

  final double uv;

  /// Yüzde.
  final int yagisOlasiligi;

  /// 10 m'de rüzgâr hızı (km/sa).
  final double ruzgar;

  SicakRiski get sicakRiski => sicakRiskiBul(hissedilen);

  /// ECCC tanımıyla rüzgâr soğuğu; tanım dışında boş.
  double? get ruzgarSogugu => ruzgarSoguguHesapla(sicaklik, ruzgar);

  SogukRiski get sogukRiski => sogukRiskiBul(ruzgarSogugu);
}

enum SicakRiski { yok, dikkat, asiriDikkat, tehlike, asiriTehlike }

enum SogukRiski { yok, dusuk, orta, yuksek, cokYuksek }

/// NWS sınıfları (hissedilen sıcaklık, °C).
SicakRiski sicakRiskiBul(double hissedilen) {
  if (hissedilen >= 52) return SicakRiski.asiriTehlike;
  if (hissedilen >= 39) return SicakRiski.tehlike;
  if (hissedilen >= 32) return SicakRiski.asiriDikkat;
  if (hissedilen >= 27) return SicakRiski.dikkat;
  return SicakRiski.yok;
}

/// Kanada ve ABD'nin ortak rüzgâr soğuğu formülü. ECCC'nin tanımına göre
/// yalnız hava 0 °C ya da altındayken ve rüzgâr en az 5 km/sa iken.
double? ruzgarSoguguHesapla(double sicaklik, double ruzgar) {
  if (sicaklik > 0 || ruzgar < 5) return null;
  final v = math.pow(ruzgar, 0.16);
  return 13.12 + 0.6215 * sicaklik - 11.37 * v + 0.3965 * sicaklik * v;
}

/// ECCC sınıfları. Rüzgâr soğuğu yoksa (hava 0 °C üstü ya da rüzgâr yok)
/// risk de yok sayılır.
SogukRiski sogukRiskiBul(double? ruzgarSogugu) {
  final r = ruzgarSogugu;
  if (r == null || r > 0) return SogukRiski.yok;
  if (r <= -40) return SogukRiski.cokYuksek;
  if (r <= -28) return SogukRiski.yuksek;
  if (r <= -10) return SogukRiski.orta;
  return SogukRiski.dusuk;
}

/// Hissedilen sıcaklık bu değerin altına inince sıcak bir mola önerilir.
/// Bu bir sağlık eşiği değil, rahatlık içindir: ECCC'ye göre 0 ile -9
/// arası "rahatsızlıkta hafif artış" demektir.
const double soguktaMolaEsigi = 0;

/// Bir anın hava durumu: gezerken öneri gerekir mi?
enum HavaZorlugu { yok, sicak, soguk }

HavaZorlugu havaZorlugu(HavaSaati h) {
  if (h.sicakRiski.index >= SicakRiski.asiriDikkat.index) {
    return HavaZorlugu.sicak;
  }
  if (h.hissedilen <= soguktaMolaEsigi ||
      h.sogukRiski.index >= SogukRiski.orta.index) {
    return HavaZorlugu.soguk;
  }
  return HavaZorlugu.yok;
}

/// [simdi]'ye en yakın saatin tahmini.
HavaSaati? simdikiHava(List<HavaSaati> saatler, DateTime simdi) {
  HavaSaati? enYakin;
  var fark = const Duration(hours: 2);
  for (final h in saatler) {
    final d = h.zaman.difference(simdi).abs();
    if (d < fark) {
      fark = d;
      enYakin = h;
    }
  }
  return enYakin;
}

/// Dışarı çıkmadan önce okunacak kısa not.
class HazirlikNotu {
  const HazirlikNotu({required this.baslik, required this.satirlar});
  final String baslik;
  final List<String> satirlar;
}

String _saat(DateTime t) => '${t.hour.toString().padLeft(2, '0')}.00';

/// Ardışık saatleri birleştirir; aradaki rahat saatler kapsanmaz:
/// "12.00-15.00 ve 17.00 civarı".
String _aralik(List<HavaSaati> s) {
  final gruplar = <List<HavaSaati>>[];
  for (final h in s) {
    final son = gruplar.lastOrNull;
    if (son != null &&
        h.zaman.difference(son.last.zaman) <= const Duration(hours: 1)) {
      son.add(h);
    } else {
      gruplar.add([h]);
    }
  }
  String tek(List<HavaSaati> g) => g.length == 1
      ? dil('${_saat(g.first.zaman)} civarı', 'around ${_saat(g.first.zaman)}')
      : dil(
          '${_saat(g.first.zaman)}-${_saat(g.last.zaman.add(const Duration(hours: 1)))} arası',
          'between ${_saat(g.first.zaman)} and '
              '${_saat(g.last.zaman.add(const Duration(hours: 1)))}',
        );
  final parcalar = gruplar.map(tek).toList();
  if (parcalar.length == 1) return parcalar.single;
  final ve = dil(' ve ', ' and ');
  return '${parcalar.sublist(0, parcalar.length - 1).join(', ')}$ve${parcalar.last}';
}

int _yuvarla(double d) => d.round();

/// Günün kalan gezme saatlerine (08.00-22.00) bakar. Akşam 20.00'den sonra
/// ertesi günü hazırlar.
HazirlikNotu? hazirlikNotu(List<HavaSaati> saatler, DateTime simdi) {
  final yarin = simdi.hour >= 20;
  final gun = yarin ? simdi.add(const Duration(days: 1)) : simdi;
  final baslangic = yarin
      ? DateTime(gun.year, gun.month, gun.day, 8)
      : DateTime(simdi.year, simdi.month, simdi.day, math.max(simdi.hour, 8));
  final bitis = DateTime(gun.year, gun.month, gun.day, 22);
  final gunun = [
    for (final h in saatler)
      if (!h.zaman.isBefore(baslangic) && h.zaman.isBefore(bitis)) h,
  ];
  if (gunun.isEmpty) return null;

  final satirlar = <String>[];

  // Sıcak: en az "aşırı dikkat" olan saatler.
  final sicak = [
    for (final h in gunun)
      if (h.sicakRiski.index >= SicakRiski.asiriDikkat.index) h,
  ];
  if (sicak.isNotEmpty) {
    final enSicak = sicak.map((h) => h.hissedilen).reduce(math.max);
    final tehlike = sicak.any(
      (h) => h.sicakRiski.index >= SicakRiski.tehlike.index,
    );
    satirlar.add(
      dil(
        '${_aralik(sicak)} hissedilen sıcaklık ${_yuvarla(enSicak)}°C. '
            'Yanına su al, bu saatlerde gölgede ya da içeride dinlenmek '
            'sana iyi gelecektir.'
            '${tehlike ? ' Uzun yürüyüşleri sabaha ya da akşama bırak.' : ''}',
        'Feels like ${_yuvarla(enSicak)}°C ${_aralik(sicak)}. '
            'Take water with you; resting in the shade or indoors in '
            'these hours will do you good.'
            '${tehlike ? ' Save long walks for the morning or evening.' : ''}',
      ),
    );
  }

  // Soğuk: hissedilen 0 °C ve altı ya da rüzgâr soğuğu orta risk.
  final soguk = [
    for (final h in gunun)
      if (h.hissedilen <= soguktaMolaEsigi ||
          h.sogukRiski.index >= SogukRiski.orta.index)
        h,
  ];
  if (soguk.isNotEmpty) {
    final enSoguk = soguk.map((h) => h.hissedilen).reduce(math.min);
    final orta = soguk.any((h) => h.sogukRiski.index >= SogukRiski.orta.index);
    satirlar.add(
      dil(
        '${_aralik(soguk)} hissedilen sıcaklık ${_yuvarla(enSoguk)}°C. '
            'Kat kat giyin, bere ve eldiven al.'
            '${orta ? ' Uzun süre dışarıda kalırsan arada sıcak bir yerde '
                      'mola ver.' : ''}',
        'Feels like ${_yuvarla(enSoguk)}°C ${_aralik(soguk)}. '
            'Dress in layers and take a hat and gloves.'
            '${orta ? ' If you stay out long, take breaks somewhere warm.' : ''}',
      ),
    );
  }

  // Güneş: EPA'ya göre 3 ve üstü koruma, 8 ve üstü ekstra koruma.
  final enYuksekUv = gunun.map((h) => h.uv).reduce(math.max);
  if (enYuksekUv >= 8) {
    satirlar.add(
      dil(
        'Güneş çok güçlü (UV ${_yuvarla(enYuksekUv)}). Şapka, güneş gözlüğü '
            've güneş kremi; öğle saatlerinde gölgeyi seç.',
        'The sun is very strong (UV ${_yuvarla(enYuksekUv)}). Hat, '
            'sunglasses and sunscreen; choose the shade around midday.',
      ),
    );
  } else if (enYuksekUv >= 3) {
    satirlar.add(
      dil(
        'Güneş orta-güçlü (UV ${_yuvarla(enYuksekUv)}). Şapka ve güneş '
            'kremi iyi olur.',
        'The sun is moderate to strong (UV ${_yuvarla(enYuksekUv)}). '
            'A hat and sunscreen are a good idea.',
      ),
    );
  }

  // Yağmur: olasılık %60 ve üstü.
  final yagisli = [
    for (final h in gunun)
      if (h.yagisOlasiligi >= 60) h,
  ];
  if (yagisli.isNotEmpty) {
    final enYagisli = yagisli.reduce(
      (a, b) => b.yagisOlasiligi > a.yagisOlasiligi ? b : a,
    );
    final enYuksek = enYagisli.yagisOlasiligi;
    satirlar.add(
      dil(
        '${_aralik(yagisli)} yağmur bekleniyor, en yüksek olasılık '
            '%$enYuksek (${_saat(enYagisli.zaman)}). Şemsiye al.',
        'Rain is likely ${_aralik(yagisli)}, up to $enYuksek% '
            '(${_saat(enYagisli.zaman)}). Take an umbrella.',
      ),
    );
  }

  final enDusuk = gunun.map((h) => h.hissedilen).reduce(math.min);
  final enYuksek = gunun.map((h) => h.hissedilen).reduce(math.max);
  if (satirlar.isEmpty) {
    satirlar.add(
      dil(
        'Hissedilen sıcaklık ${_yuvarla(enDusuk)}-${_yuvarla(enYuksek)}°C. '
            'Bugün hava gezmeye çok uygun.',
        'Feels like ${_yuvarla(enDusuk)}-${_yuvarla(enYuksek)}°C. '
            'A great day for exploring.',
      ),
    );
  }
  return HazirlikNotu(
    baslik: yarin
        ? dil('Yarın çıkmadan önce', 'Before you head out tomorrow')
        : dil('Bugün çıkmadan önce', 'Before you head out today'),
    satirlar: satirlar,
  );
}

/// Hava zorlaşınca yürüme mesafesinde sığınılacak yerler: en yakın açık
/// müze (içerisi serin ya da sıcak) ve en yakın mola noktası (bir şey içip
/// dinlenmek için). En fazla iki yer, yakından uzağa.
List<Mekan> havaSiginaklari(
  LatLng k,
  Iterable<Mekan> mekanlar, {
  Set<String> istenmeyen = const {},
  Set<Alerjen> hassasiyet = const {},
  double enUzak = 800,
  DateTime? simdi,
}) {
  Mekan? enYakin(MekanTuru tur, {bool uyumlu = false}) {
    Mekan? sec;
    var d = enUzak;
    for (final m in mekanlar) {
      if (m.tur != tur || m.kapali || istenmeyen.contains(m.id)) continue;
      if (simdi != null && !m.onerilirMi(simdi)) continue;
      if (uyumlu && mekanUyumu(m.id, hassasiyet) == MekanUyumu.hepsiIcerir) {
        continue;
      }
      final x = metreArasi(k, m.konum);
      if (x <= d) {
        d = x;
        sec = m;
      }
    }
    return sec;
  }

  final secilen = [
    ?enYakin(MekanTuru.muze),
    ?(enYakin(MekanTuru.molaNoktasi, uyumlu: true) ??
        enYakin(MekanTuru.molaNoktasi)),
  ];
  secilen.sort(
    (a, b) => metreArasi(k, a.konum).compareTo(metreArasi(k, b.konum)),
  );
  return secilen;
}

/// Gezerken hava zorlaşınca gösterilen öneri.
({String baslik, String govde}) havaOnerisi(
  HavaSaati h,
  LatLng k,
  List<Mekan> siginaklar,
) {
  final sicak = havaZorlugu(h) == HavaZorlugu.sicak;
  final derece = h.hissedilen.round();
  final baslik = sicak
      ? dil(
          'Hava çok sıcak: hissedilen $derece°C',
          'It is very hot: feels like $derece°C',
        )
      : dil(
          'Hava soğuk: hissedilen $derece°C',
          'It is cold: feels like $derece°C',
        );
  if (siginaklar.isEmpty) {
    return (
      baslik: baslik,
      govde: sicak
          ? dil(
              'Bir süre gölgede dinlenmek ve su içmek sana iyi gelecektir.',
              'Resting in the shade for a while and drinking water will do you good.',
            )
          : dil(
              'Sıcak bir yerde kısa bir mola vermek sana iyi gelecektir.',
              'A short break somewhere warm will do you good.',
            ),
    );
  }
  final ilk = siginaklar.first;
  final dk = yuruyusDakikasi(metreArasi(k, ilk.konum));
  final ne = switch ((ilk.tur, sicak)) {
    (MekanTuru.muze, true) => dil('içerisi serin', 'it is cool inside'),
    (MekanTuru.muze, false) => dil('içerisi sıcak', 'it is warm inside'),
    (_, true) => dil(
      'oturup soğuk bir şey içebilirsin',
      'you can sit down with a cold drink',
    ),
    (_, false) => dil(
      'oturup sıcak bir şey içebilirsin',
      'you can sit down with a hot drink',
    ),
  };
  return (
    baslik: baslik,
    govde: dil(
      '$dk dk ötede ${ilk.ad}, $ne. Biraz dinlenmek sana iyi gelecektir.',
      '${ilk.ad} is $dk min away and $ne. A little rest will do you good.',
    ),
  );
}

/// Hava tahminini getiren servis.
abstract class HavaServisi {
  /// Önümüzdeki iki günün saatlik tahmini; alınamazsa boş.
  Future<List<HavaSaati>?> tahmin(LatLng k);
}

/// Open-Meteo'nun ücretsiz, anahtarsız tahmin servisi.
class OpenMeteoHavaServisi implements HavaServisi {
  OpenMeteoHavaServisi({http.Client? istemci})
    : _istemci = istemci ?? http.Client();

  final http.Client _istemci;

  @override
  Future<List<HavaSaati>?> tahmin(LatLng k) async {
    final adres = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': k.latitude.toStringAsFixed(2),
      'longitude': k.longitude.toStringAsFixed(2),
      'hourly':
          'temperature_2m,apparent_temperature,uv_index,'
          'precipitation_probability,wind_speed_10m',
      'timezone': 'auto',
      'forecast_days': '2',
    });
    try {
      final c = await _istemci.get(adres).timeout(const Duration(seconds: 10));
      if (c.statusCode != 200) return null;
      return openMeteoCoz(jsonDecode(c.body) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}

/// Open-Meteo yanıtını saatlere çevirir. Saatler yerin yerel saatidir.
List<HavaSaati>? openMeteoCoz(Map<String, dynamic> j) {
  final s = j['hourly'];
  if (s is! Map<String, dynamic>) return null;
  final zaman = s['time'];
  if (zaman is! List) return null;
  double sayi(String ad, int i) {
    final l = s[ad];
    if (l is! List || i >= l.length || l[i] == null) return 0;
    return (l[i] as num).toDouble();
  }

  final sonuc = <HavaSaati>[];
  for (var i = 0; i < zaman.length; i++) {
    final t = DateTime.tryParse('${zaman[i]}');
    if (t == null) continue;
    // Sıcaklığı boş gelen saat 0 derece sayılmaz, atlanır.
    bool bos(String ad) {
      final l = s[ad];
      return l is! List || i >= l.length || l[i] == null;
    }

    if (bos('apparent_temperature') || bos('temperature_2m')) continue;
    sonuc.add(
      HavaSaati(
        zaman: t,
        sicaklik: sayi('temperature_2m', i),
        hissedilen: sayi('apparent_temperature', i),
        uv: sayi('uv_index', i),
        yagisOlasiligi: sayi('precipitation_probability', i).round(),
        ruzgar: sayi('wind_speed_10m', i),
      ),
    );
  }
  return sonuc;
}

/// Anlık bir etkinliğin hava açısından durumu.
enum Uygunluk {
  iyi('İyi', 'Good'),
  sinirli('Sınırlı', 'Limited'),
  kotu('Kötü', 'Poor');

  const Uygunluk(this._etiket, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);
}

/// Bisiklet için rüzgâr eşikleri (km/sa), Beaufort ölçeğinden: 5 "sert
/// rüzgâr" 29 km/sa'da, 6 "kuvvetli rüzgâr" 39 km/sa'da başlar.
const double bisikletRuzgarSinirli = 29;
const double bisikletRuzgarKotu = 39;

/// Şu anki saat için yürüyüş, bisiklet ve keşif durumu, nedenleriyle.
class AnlikDurum {
  const AnlikDurum({
    required this.yuruyus,
    required this.bisiklet,
    required this.kesif,
    required this.nedenler,
  });

  final Uygunluk yuruyus;
  final Uygunluk bisiklet;
  final Uygunluk kesif;

  /// Durumu belirleyen kısa nedenler ("hissedilen 34°C" gibi).
  final List<String> nedenler;
}

Uygunluk _kotusu(Uygunluk a, Uygunluk b) => a.index >= b.index ? a : b;

AnlikDurum anlikDurum(HavaSaati h) {
  final nedenler = <String>[];
  final his = _yuvarla(h.hissedilen);

  var yuruyus = Uygunluk.iyi;
  void yuruyusIcin(Uygunluk u, String neden) {
    if (u == Uygunluk.iyi) return;
    yuruyus = _kotusu(yuruyus, u);
    nedenler.add(neden);
  }

  final sicak = h.sicakRiski;
  if (sicak.index >= SicakRiski.tehlike.index) {
    yuruyusIcin(Uygunluk.kotu, dil('hissedilen $his°C', 'feels like $his°C'));
  } else if (sicak == SicakRiski.asiriDikkat) {
    yuruyusIcin(
      Uygunluk.sinirli,
      dil('hissedilen $his°C', 'feels like $his°C'),
    );
  }
  final soguk = h.sogukRiski;
  if (soguk.index >= SogukRiski.yuksek.index) {
    yuruyusIcin(Uygunluk.kotu, dil('hissedilen $his°C', 'feels like $his°C'));
  } else if (soguk == SogukRiski.orta || h.hissedilen <= soguktaMolaEsigi) {
    yuruyusIcin(
      Uygunluk.sinirli,
      dil('hissedilen $his°C', 'feels like $his°C'),
    );
  }
  final yagis = dil(
    'yağış olasılığı %${h.yagisOlasiligi}',
    '${h.yagisOlasiligi}% chance of rain',
  );
  if (h.yagisOlasiligi >= 70) {
    yuruyusIcin(Uygunluk.kotu, yagis);
  } else if (h.yagisOlasiligi >= 40) {
    yuruyusIcin(Uygunluk.sinirli, yagis);
  }
  if (h.uv >= 8) {
    yuruyusIcin(Uygunluk.sinirli, 'UV ${_yuvarla(h.uv)}');
  }

  var bisiklet = yuruyus;
  void bisikletIcin(Uygunluk u, String neden) {
    if (u == Uygunluk.iyi) return;
    if (u.index > bisiklet.index) bisiklet = u;
    // Yürüyüş zaten kötü olsa da bisiklete özgü neden (buz, rüzgâr) yazılır.
    if (!nedenler.contains(neden)) nedenler.add(neden);
  }

  final ruzgar = dil(
    'rüzgâr ${_yuvarla(h.ruzgar)} km/sa',
    'wind ${_yuvarla(h.ruzgar)} km/h',
  );
  if (h.ruzgar >= bisikletRuzgarKotu) {
    bisikletIcin(Uygunluk.kotu, ruzgar);
  } else if (h.ruzgar >= bisikletRuzgarSinirli) {
    bisikletIcin(Uygunluk.sinirli, ruzgar);
  }
  if (h.sicaklik <= 1 && h.yagisOlasiligi >= 40) {
    bisikletIcin(Uygunluk.kotu, dil('buzlanma olabilir', 'possible ice'));
  } else if (h.yagisOlasiligi >= 60) {
    bisikletIcin(Uygunluk.kotu, yagis);
  } else if (h.yagisOlasiligi >= 30) {
    bisikletIcin(Uygunluk.sinirli, yagis);
  }

  // Keşif içerideki yerlerle de sürer; yalnız en aşırı havada kötüdür.
  final kesif =
      sicak == SicakRiski.asiriTehlike || soguk == SogukRiski.cokYuksek
      ? Uygunluk.kotu
      : yuruyus == Uygunluk.iyi
      ? Uygunluk.iyi
      : Uygunluk.sinirli;

  return AnlikDurum(
    yuruyus: yuruyus,
    bisiklet: bisiklet,
    kesif: kesif,
    nedenler: nedenler,
  );
}

/// Şeride ve sayfaya yazılan tek cümlelik özet.
String anlikOzet(AnlikDurum d) {
  final kesif = switch (d.kesif) {
    Uygunluk.iyi => dil('Keşif için iyi', 'Good for exploring'),
    Uygunluk.sinirli => dil(
      'Keşif sınırlı: içerideki yerler daha rahat',
      'Exploring is limited: indoor places are more comfortable',
    ),
    Uygunluk.kotu => dil(
      'Dışarı çıkmamak sana iyi gelecektir',
      'Staying in will do you good',
    ),
  };
  if (d.nedenler.isEmpty) return '$kesif.';
  return '$kesif (${d.nedenler.join(', ')}).';
}
