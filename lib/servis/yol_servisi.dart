import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import 'ors_yol.dart';
import 'vapur_hatlari.dart';
import 'yol_tarifi.dart';
import 'yokus.dart';

/// Adres aramasında bulunan bir yer (sokak, semt, kurum...).
class Adres {
  const Adres({required this.ad, required this.ayrinti, required this.konum});

  /// Kısa ad, ör. "İstiklal Caddesi".
  final String ad;

  /// Uzun yazım, ör. "Beyoğlu, İstanbul".
  final String ayrinti;
  final LatLng konum;
}

/// MOLA'nın kendisinin çizdiği, yolda bir şey fark ettiren yavaş yolculuk
/// türleri. Araba ve toplu taşıma telefonun harita uygulamasına devredilir
/// (bkz. harita_devri.dart).
enum UlasimTuru {
  yuruyus('Yürüyerek', 'walking', 'yürüme', en: ('On foot', 'walk')),
  bisiklet('Bisikletle', 'cycling', 'bisiklet', en: ('By bike', 'by bike')),

  /// Elektrikli scooter bisiklet yollarını kullanır; biraz daha hızlıdır.
  scooter(
    'Scooterla',
    'cycling',
    'scooter',
    sureCarpani: 0.8,
    en: ('By scooter', 'by scooter'),
  );

  const UlasimTuru(
    this._etiket,
    this.mapboxAdi,
    this._kisa, {
    this.sureCarpani = 1,
    required this.en,
  });
  final String _etiket;
  final String mapboxAdi;
  final (String, String) en;
  String get etiket => dil(_etiket, en.$1);

  /// "yaklaşık 12 dk bisiklet" gibi yazılarda kullanılır.
  final String _kisa;
  String get kisa => dil(_kisa, en.$2);

  /// Mapbox'ın verdiği süreye uygulanan çarpan.
  final double sureCarpani;
}

/// Yolun vapurla geçilen parçası: [Yol.noktalar] içinde [bas]'tan [son]'a.
class VapurParcasi {
  const VapurParcasi({
    required this.ad,
    required this.bas,
    required this.son,
    required this.metre,
    this.sure,
  });

  /// Hattın adı, ör. "Kadıköy - Eminönü"; bilinmiyorsa boş.
  final String ad;
  final int bas;
  final int son;
  final double metre;

  /// Hattın bilinen süresi (saniye).
  final double? sure;

  /// Yolculuk süresi; hattın süresi bilinmiyorsa saatte 15 kilometreyle.
  double get saniye => sure ?? metre / (15 / 3.6);
}

/// A noktasından B noktasına bulunan yol.
class Yol {
  const Yol({
    required this.noktalar,
    required this.metre,
    required this.saniye,
    this.adimlar = const [],
    this.yokus,
    this.zemin,
    this.vapurlar = const [],
    this.basamaksizDogrulanamadi = false,
  });

  /// Basamak ve zemin bilgisi; yalnız OpenRouteService yollarında var.
  final YolZemini? zemin;

  /// Vapurla geçilen parçalar. Karadan yol varken vapurlu yol seçilmez;
  /// yalnız başka yol yoksa (ör. Kadıköy, Adalar) doludur ve ekranda söylenir.
  final List<VapurParcasi> vapurlar;

  /// Basamaksız yol istendi ama bulunamadı; bu yol basamaklı olabilir.
  /// Kullanıcıya rota kartında söylenir, sessizce geçilmez.
  final bool basamaksizDogrulanamadi;

  Yol _degisik({
    double? saniye,
    YokusOzeti? Function()? yokus,
    bool? basamaksizDogrulanamadi,
  }) => Yol(
    noktalar: noktalar,
    metre: metre,
    saniye: saniye ?? this.saniye,
    adimlar: adimlar,
    yokus: yokus == null ? this.yokus : yokus(),
    zemin: zemin,
    vapurlar: vapurlar,
    basamaksizDogrulanamadi:
        basamaksizDogrulanamadi ?? this.basamaksizDogrulanamadi,
  );

  Yol basamaksizBulunamadi() => _degisik(basamaksizDogrulanamadi: true);

  /// Yürüyüş yolunun yokuş özeti; ölçülemediyse boş.
  final YokusOzeti? yokus;

  Yol yokusla(YokusOzeti? o) => _degisik(yokus: () => o);

  /// Dönüş dönüş yol tarifi; servis vermediyse boştur.
  final List<YolAdimi> adimlar;

  /// Haritaya çizilecek çizgi.
  final List<LatLng> noktalar;
  final double metre;
  final double saniye;

  int get dakika => (saniye / 60).ceil();

  /// Vapurla geçilen toplam metre.
  double get vapurMetre => vapurlar.fold(0, (t, v) => t + v.metre);

  /// Aynı yol, başka süreyle (bisiklet ve scooter aynı yolu kullanır).
  Yol sureyle(double s) => _degisik(saniye: s);

  /// Karada [carpan] kadar süren aynı yol; vapurun süresi değişmez.
  Yol hizla(double carpan) {
    final v = math.min(saniye, vapurlar.fold(0.0, (t, v) => t + v.saniye));
    return sureyle((saniye - v) * carpan + v);
  }

  /// Yolun parçaları, sırasıyla: karada gidilenler ve vapurla geçilenler.
  /// Vapur yoksa tek parçadır.
  ///
  /// Aynı yol için hep aynı listeler döner: harita değişmeyen çizgiyi
  /// yeniden çizmez.
  List<({List<LatLng> noktalar, bool vapur})> get parcalar =>
      _parcaBellegi[noktalar] ??= _parcala();

  static final _parcaBellegi =
      Expando<List<({List<LatLng> noktalar, bool vapur})>>();

  List<({List<LatLng> noktalar, bool vapur})> _parcala() {
    if (vapurlar.isEmpty) return [(noktalar: noktalar, vapur: false)];
    final sonuc = <({List<LatLng> noktalar, bool vapur})>[];
    var i = 0;
    void ekle(int bas, int son, bool vapur) {
      if (son > bas) {
        sonuc.add((noktalar: noktalar.sublist(bas, son + 1), vapur: vapur));
      }
    }

    for (final v in vapurlar) {
      ekle(i, v.bas, false);
      ekle(v.bas, v.son, true);
      i = v.son;
    }
    ekle(i, noktalar.length - 1, false);
    return sonuc;
  }
}

/// Duraklara uğrayan yol: [parcalar] art arda eklenir, aralarındaki uçlar
/// [duraklar] adıyla birer adım olur. Yokuş bütün yol için yeniden ölçülür.
Yol yollariBirlestir(
  List<Yol> parcalar,
  List<String> duraklar, {
  String? inis,
}) {
  assert(parcalar.length == duraklar.length + 1);
  final noktalar = <LatLng>[];
  final adimlar = <YolAdimi>[];
  final vapurlar = <VapurParcasi>[];
  var metre = 0.0, saniye = 0.0;
  for (final (i, y) in parcalar.indexed) {
    final kayma = noktalar.length;
    noktalar.addAll(y.noktalar);
    for (final v in y.vapurlar) {
      vapurlar.add(
        VapurParcasi(
          ad: v.ad,
          bas: v.bas + kayma,
          son: v.son + kayma,
          metre: v.metre,
          sure: v.sure,
        ),
      );
    }
    metre += y.metre;
    saniye += y.saniye;
    for (final (j, a) in y.adimlar.indexed) {
      // Durağa varış, sonraki parçanın "yola çık" adımında söylenir.
      if (a.varisMi && i < parcalar.length - 1) continue;
      adimlar.add(
        j == 0 && i > 0 && !a.vapurMu
            ? YolAdimi(
                komut: inis ?? ceviri.duraginYol0(duraklar[i - 1]),
                metre: a.metre,
                konum: a.konum,
                tur: YolAdimi.durakTuru,
                yolAdi: duraklar[i - 1],
              )
            : a,
      );
    }
  }
  final zeminler = [for (final y in parcalar) ?y.zemin];
  double? ilkMerdiven;
  var gecen = 0.0;
  for (final y in parcalar) {
    if (y.zemin?.ilkMerdiven case final m? when ilkMerdiven == null) {
      ilkMerdiven = gecen + m;
    }
    gecen += y.metre;
  }
  return Yol(
    noktalar: noktalar,
    metre: metre,
    saniye: saniye,
    adimlar: adimlar,
    vapurlar: vapurlar,
    zemin: zeminler.length < parcalar.length
        ? null
        : YolZemini(
            basamakMetre: zeminler.fold(0, (t, z) => t + z.basamakMetre),
            arnavutMetre: zeminler.fold(0, (t, z) => t + z.arnavutMetre),
            bozukMetre: zeminler.fold(0, (t, z) => t + z.bozukMetre),
            merdiven: zeminler.fold(0, (t, z) => t + z.merdiven),
            ilkMerdiven: ilkMerdiven,
          ),
    yokus: _yokuslariBirlestir(parcalar),
    basamaksizDogrulanamadi: parcalar.any((y) => y.basamaksizDogrulanamadi),
  );
}

/// Parçaların yokuşu toplanır; birininki bilinmiyorsa boş.
YokusOzeti? _yokuslariBirlestir(List<Yol> parcalar) {
  var tirmanis = 0.0, dik = 0.0, enDik = 0.0, tepe = 0.0, gecen = 0.0;
  double? yer;
  for (final p in parcalar) {
    final y = p.yokus;
    if (y == null) return null;
    tirmanis += y.tirmanis;
    dik += y.dikYokusMetre;
    enDik = math.max(enDik, y.enDikEgim);
    if (y.tepeYeri case final t? when y.tepeEgim > tepe) {
      tepe = y.tepeEgim;
      yer = gecen + t;
    }
    gecen += p.metre;
  }
  return YokusOzeti(
    tirmanis: tirmanis,
    dikYokusMetre: dik,
    enDikEgim: enDik,
    tepeEgim: tepe,
    tepeYeri: yer,
  );
}

const _duz = YokusOzeti(tirmanis: 0, dikYokusMetre: 0, enDikEgim: 0);

/// İskeleye giden yol, vapur ve iskeleden sonraki yol tek yol olur.
Yol vapurlaBirlestir(Yol gidis, VapurHatti h, Yol varis) {
  final m = h.metre, s = h.dakika * 60.0;
  final vapur = Yol(
    noktalar: h.cizgi,
    metre: m,
    saniye: s,
    yokus: _duz,
    zemin: const YolZemini(),
    vapurlar: [
      VapurParcasi(
        ad: h.ad,
        bas: 0,
        son: h.cizgi.length - 1,
        metre: m,
        sure: s,
      ),
    ],
    adimlar: [
      YolAdimi(
        komut: vapurKomutu(h.ad),
        metre: m,
        konum: h.cizgi.first,
        tur: YolAdimi.vapurTuru,
        yolAdi: h.ad,
      ),
    ],
  );
  // İskelenin dibindeki kısa parçanın zemini ve yokuşu yoktur.
  Yol tam(Yol y) => y.metre >= 40
      ? y
      : Yol(
          noktalar: y.noktalar,
          metre: y.metre,
          saniye: y.saniye,
          adimlar: y.adimlar,
          yokus: y.yokus ?? _duz,
          zemin: y.zemin ?? const YolZemini(),
        );
  return yollariBirlestir(
    [tam(gidis), vapur, tam(varis)],
    [h.bas, h.son],
    inis: ceviri.m0IskelesindeIn(h.son),
  );
}

/// Tek vapurla gidilebiliyorsa aktarmalı yollar elenir (Müslüm, 2 Ocak 2027:
/// "birinci vapura binip 2. vapurla gidiyor, sonra orada vapur değiştirip
/// karşıya mı geçiyor").
List<Yol> aktarmasizlariSec(List<Yol> yollar) {
  if (yollar.isEmpty) return yollar;
  final enAz = yollar.map((y) => y.vapurlar.length).reduce(math.min);
  return [
    for (final y in yollar)
      if (y.vapurlar.length == enAz) y,
  ];
}

/// Karadan giden yol varken vapurlu yollar elenir (Müslüm, 31 Aralık 2026:
/// yürüyüş çizgisi Bakırköy'den Yenikapı'ya denizin üstünden gidiyordu).
/// Hepsi vapurluysa oldukları gibi kalır.
List<Yol> vapursuzlariSec(List<Yol> yollar) {
  final kara = [
    for (final y in yollar)
      if (y.vapurlar.isEmpty) y,
  ];
  return kara.isEmpty ? yollar : kara;
}

/// MOLA'yı standart harita gibi de kullanmak için: adres arama ve yol tarifi.
abstract class YolServisi {
  /// [yakin] verilirse ona yakın sonuçlar öne gelir.
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin});

  /// Yol bulunamazsa boş döner; ekran düz çizgiye geri düşer.
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur);

  /// Seçenekli yollar (ilk en iyisi). Servis seçenek vermiyorsa tek yol.
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final y = await yolBul(a, b, tur);
    return y == null ? const [] : [y];
  }
}

/// Mapbox'ın arama ve yol tarifi servisleri. Anahtar derlemede verilir
/// (GitHub'daki MAPBOX_TOKEN gizli değeri); koda yazılmaz.
class MapboxYolServisi extends YolServisi {
  MapboxYolServisi(this.anahtar, {http.Client? istemci})
    : _istemci = istemci ?? http.Client();

  final String anahtar;
  final http.Client _istemci;

  static const _ortamAnahtari = String.fromEnvironment('MAPBOX_TOKEN');

  /// Anahtar yoksa servis de yoktur; arama yalnız MOLA yerlerinde yapılır.
  static YolServisi? varsa() =>
      _ortamAnahtari.isEmpty ? null : MapboxYolServisi(_ortamAnahtari);

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async {
    final q = sorgu.trim();
    if (q.length < 3) return const [];
    final ortak = {
      'q': q,
      'language': arapcaMi ? 'ar' : (ingilizceMi ? 'en' : 'tr'),
      'limit': '5',
      // Yakındaki sonuçlar öne gelsin yeter: konum yaklaşık bir kilometreye
      // yuvarlanır, tam yeri Mapbox'a gitmez.
      if (yakin != null)
        'proximity':
            '${yakin.longitude.toStringAsFixed(2)},'
            '${yakin.latitude.toStringAsFixed(2)}',
      'access_token': anahtar,
    };
    // Önce Search Box: otogar, havalimanı, cami gibi yerleri de bulur.
    // Sonuç gelmezse yalnız adres arayan Geocoding'e düşülür.
    final yerler = await _ara('/search/searchbox/v1/forward', ortak);
    if (yerler.isNotEmpty) return yerler;
    return _ara('/search/geocode/v6/forward', ortak);
  }

  Future<List<Adres>> _ara(String yol, Map<String, String> sorgu) async {
    try {
      final c = await _istemci
          .get(Uri.https('api.mapbox.com', yol, sorgu))
          .timeout(const Duration(seconds: 8));
      if (c.statusCode != 200) return const [];
      return adresleriOku(utf8.decode(c.bodyBytes));
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    final y = await _yollar(a, b, tur, alternatif: false);
    return y.isEmpty ? null : y.first;
  }

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) =>
      _yollar(a, b, tur, alternatif: true);

  Future<List<Yol>> _yollar(
    LatLng a,
    LatLng b,
    UlasimTuru tur, {
    required bool alternatif,
  }) async {
    // Şehirler arası yolda seçenekler birkaç megabayt daha indirir; tek yol
    // yeter.
    alternatif = alternatif && !_sehirlerArasi(a, b);
    var yollar = await _sor(a, b, tur, alternatif: alternatif);
    if (yollar.isNotEmpty && yollar.every((y) => y.vapurlar.isNotEmpty)) {
      // Karadan yol var mı diye bir kez daha sorulur. Baştan sorulmaz:
      // Kadıköy gibi yerlerde Mapbox vapuru yine kullanır ama iskeleyi
      // değiştirip yolu 40 kilometreye uzatır; o zaman ilk yanıt kalır.
      final kara = await _sor(a, b, tur, alternatif: alternatif, kara: true);
      if (kara.any((y) => y.vapurlar.isEmpty)) yollar = kara;
    }
    yollar = aktarmasizlariSec(vapursuzlariSec(yollar));
    if (tur.sureCarpani == 1) return yollar;
    return [for (final yol in yollar) yol.hizla(tur.sureCarpani)];
  }

  Future<List<Yol>> _sor(
    LatLng a,
    LatLng b,
    UlasimTuru tur, {
    required bool alternatif,
    bool kara = false,
  }) async {
    final adres = Uri.https(
      'api.mapbox.com',
      '/directions/v5/mapbox/${tur.mapboxAdi}/'
          '${a.longitude},${a.latitude};${b.longitude},${b.latitude}',
      {
        'geometries': 'geojson',
        'overview': 'full',
        'steps': 'true',
        if (alternatif) 'alternatives': 'true',
        if (kara) 'exclude': 'ferry',
        'language': arapcaMi ? 'ar' : (ingilizceMi ? 'en' : 'tr'),
        'access_token': anahtar,
      },
    );
    try {
      final c = await _istemci
          .get(adres)
          .timeout(Duration(seconds: _sehirlerArasi(a, b) ? 25 : 8));
      if (c.statusCode != 200) return const [];
      return await _yollariArkadaOku(c.bodyBytes);
    } catch (_) {
      return const [];
    }
  }
}

bool _sehirlerArasi(LatLng a, LatLng b) =>
    const Distance()(a, b) > sehirlerArasiMetre;

/// Kuş uçuşu bundan uzak yol şehirler arası sayılır (metre).
const double sehirlerArasiMetre = 80000;

/// Büyük yanıt ayrı bir iş parçacığında okunur; okunurken ekran donmaz.
Future<List<Yol>> _yollariArkadaOku(Uint8List govde) => govde.length < 200000
    ? Future.value(yollariOku(utf8.decode(govde)))
    : compute(_yollariOkuDille, (govde, dilAyari.value));

List<Yol> _yollariOkuDille((Uint8List, Dil) g) {
  // Ayrı iş parçacığı uygulamanın dilini bilmez; vapur adımı o dilde yazılır.
  dilAyari.value = g.$2;
  return yollariOku(utf8.decode(g.$1));
}

/// Mapbox Search Box ve Geocoding v6 yanıtlarını okur (ikisi de GeoJSON).
List<Adres> adresleriOku(String govde) {
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['features'] is! List) return const [];
  final sonuc = <Adres>[];
  for (final f in veri['features'] as List) {
    if (f is! Map) continue;
    final ozellik = f['properties'];
    final geo = f['geometry'];
    if (ozellik is! Map || geo is! Map || geo['coordinates'] is! List) continue;
    final k = geo['coordinates'] as List;
    if (k.length < 2) continue;
    sonuc.add(
      Adres(
        ad: (ozellik['name'] ?? '').toString(),
        ayrinti: (ozellik['place_formatted'] ?? ozellik['full_address'] ?? '')
            .toString(),
        konum: LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
      ),
    );
  }
  return sonuc;
}

/// Mapbox Directions v5 yanıtını okur (ilk yol).
Yol? yoluOku(String govde) {
  final y = yollariOku(govde);
  return y.isEmpty ? null : y.first;
}

/// Mapbox Directions v5 yanıtındaki bütün yollar.
List<Yol> yollariOku(String govde) {
  final veri = jsonDecode(govde);
  if (veri is! Map || veri['routes'] is! List) return const [];
  return [
    for (final y in veri['routes'] as List)
      if (y is Map) ?_yolOku(y),
  ];
}

Yol? _yolOku(Map y) {
  final geo = y['geometry'];
  if (geo is! Map || geo['coordinates'] is! List) return null;
  final noktalar = [
    for (final k in geo['coordinates'] as List)
      if (k is List && k.length >= 2)
        LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
  ];
  if (noktalar.length < 2) return null;
  return Yol(
    noktalar: noktalar,
    metre: (y['distance'] as num? ?? 0).toDouble(),
    saniye: (y['duration'] as num? ?? 0).toDouble(),
    adimlar: adimlariOku(y),
    vapurlar: _vapurlar(y, noktalar),
  );
}

/// Mapbox yolundaki vapur adımlarının çizgideki yeri.
List<VapurParcasi> _vapurlar(Map yol, List<LatLng> noktalar) {
  final bacaklar = yol['legs'];
  if (bacaklar is! List) return const [];
  final sonuc = <VapurParcasi>[];
  var imlec = 0;
  // Adımın ucu çizginin bir köşesidir; yuvarlama payıyla en yakını aranır.
  int? bul(Object? k) {
    if (k is! List || k.length < 2) return null;
    final en = (k[1] as num).toDouble(), boy = (k[0] as num).toDouble();
    for (var i = imlec; i < noktalar.length; i++) {
      if ((noktalar[i].latitude - en).abs() < 1.5e-5 &&
          (noktalar[i].longitude - boy).abs() < 1.5e-5) {
        return i;
      }
    }
    return null;
  }

  for (final b in bacaklar) {
    if (b is! Map || b['steps'] is! List) continue;
    for (final a in b['steps'] as List) {
      if (a is! Map || a['mode'] != 'ferry') continue;
      final geo = a['geometry'];
      final k = geo is Map ? geo['coordinates'] : null;
      if (k is! List || k.length < 2) continue;
      final bas = bul(k.first);
      if (bas == null) continue;
      imlec = bas + 1;
      final son = bul(k.last);
      if (son == null) continue;
      imlec = son;
      sonuc.add(
        VapurParcasi(
          ad: yolAdiOku(a['name']),
          bas: bas,
          son: son,
          metre: (a['distance'] as num? ?? 0).toDouble(),
        ),
      );
    }
  }
  return sonuc;
}
