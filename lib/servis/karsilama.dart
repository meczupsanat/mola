import 'dart:convert';

import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import 'mesafe.dart';
import '../dil.dart';

/// Favori bir yerin bu kadar yakınına gelmek o semte dönmek sayılır.
const double semtMesafesi = 1000;

/// Bu kadar zamandır o semte uğramadıysan müdavim hatırlatıcısı gelir.
const Duration mudavimAraligi = Duration(days: 60);

/// İki karşılama: radarındaki yerlerin şehrine gelince ve aylar sonra
/// favori bir yerin semtine dönünce. Hepsi telefonda hesaplanır ve saklanır.
class Karsilama {
  Karsilama({this.depo});

  final KarsilamaDeposu? depo;

  bool _yuklendi = false;

  /// Son görülen şehir; boş metin "hiçbir pilot şehirde değil" demektir.
  String? _sonSehir;
  final Map<String, DateTime> _sonYakin = {};

  Future<void> yukle() async {
    final ham = await depo?.oku();
    if (ham != null) {
      try {
        final j = jsonDecode(ham) as Map<String, dynamic>;
        _sonSehir = j['sehir'] as String?;
        final y = (j['yakin'] as Map?) ?? const {};
        for (final e in y.entries) {
          final t = DateTime.tryParse('${e.value}');
          if (t != null) _sonYakin['${e.key}'] = t;
        }
      } catch (_) {
        // Bozuk kayıt karşılamayı yalnız bir kez kaçırır.
      }
    }
    _yuklendi = true;
  }

  /// Son şehre gelişte o şehirdeki sevilen yerler.
  List<Mekan> gelistekiSevilenler = const [];

  /// Şehre yeni gelindiyse radardaki (henüz uğranmamış) o şehrin yerleri.
  /// Aynı şehirde kaldıkça bir daha dönmez.
  ///
  /// Aynı gelişte o şehirdeki sevilen yerler [gelistekiSevilenler]'e yazılır.
  List<Mekan> sehreGelis(
    PilotBolge? sehir,
    List<Mekan> mekanlar, {
    required Set<String> radar,
    required Set<String> ugranan,
    Set<String> sevilen = const {},
  }) {
    gelistekiSevilenler = const [];
    if (!_yuklendi) return const [];
    final yeni = sehir?.id ?? '';
    final onceki = _sonSehir;
    if (yeni == onceki) return const [];
    _sonSehir = yeni;
    _kaydet();
    if (sehir == null) return const [];
    gelistekiSevilenler = [
      for (final m in mekanlar)
        if (sevilen.contains(m.id) && sehir.iceriyorMu(m.konum)) m,
    ];
    return [
      for (final m in mekanlar)
        if (radar.contains(m.id) &&
            !ugranan.contains(m.id) &&
            sehir.iceriyorMu(m.konum))
          m,
    ];
  }

  /// Aylar sonra semtine dönülen favori yerler, en yakın önce.
  List<Mekan> mudavim(LatLng k, List<Mekan> favoriler, DateTime simdi) {
    if (!_yuklendi) return const [];
    final donulen = <Mekan>[];
    var degisti = false;
    for (final f in favoriler) {
      if (metreArasi(k, f.konum) > semtMesafesi) continue;
      final son = _sonYakin[f.id];
      if (son != null && simdi.difference(son) >= mudavimAraligi) {
        donulen.add(f);
      }
      if (son == null || simdi.difference(son) > const Duration(hours: 1)) {
        _sonYakin[f.id] = simdi;
        degisti = true;
      }
    }
    if (degisti) _kaydet();
    donulen.sort(
      (a, b) => metreArasi(k, a.konum).compareTo(metreArasi(k, b.konum)),
    );
    return donulen;
  }

  void _kaydet() {
    depo?.yaz(
      jsonEncode({
        'sehir': _sonSehir,
        'yakin': {
          for (final e in _sonYakin.entries) e.key: e.value.toIso8601String(),
        },
      }),
    );
  }
}

/// Radar karşılamasının cümlesi.
String radarCumlesi(String sehir, List<Mekan> yerler) {
  final adlar = yerler.take(2).map((m) => m.ad).join(', ');
  final kalan = yerler.length - 2;
  return kalan > 0
      ? dil(
          'Listendeki $adlar ve $kalan yer daha seni bekliyor.',
          '$adlar and ${sayili(kalan, 'more place')} on your list are waiting for you.',
        )
      : dil(
          'Listendeki ${yerler.length == 1 ? 'yer' : 'yerler'} seni '
              'bekliyor: $adlar.',
          '${yerler.length == 1 ? 'A place' : 'Places'} on your list ${yerler.length == 1 ? 'is' : 'are'} waiting for you: $adlar.',
        );
}

/// Birden çok sevilen yerin yakınına dönülünce bildirimin cümlesi.
String sevdiklerCumlesi(List<Mekan> yerler) {
  final adlar = yerler.take(2).map((m) => m.ad).toList();
  final kalan = yerler.length - 2;
  if (kalan > 0) {
    if (arapcaMi) return '${adlar.join('، ')} و$kalan أماكن أخرى بانتظارك.';
    return dil(
      '${adlar.join(', ')} ve $kalan yer daha seni bekliyor.',
      '${adlar.join(', ')} and ${sayili(kalan, 'more place')} are waiting for you.',
    );
  }
  return dil(
    '${adlar.join(' ve ')} seni bekliyor.',
    '${adlar.join(' and ')} are waiting for you.',
  );
}

/// Müdavim hatırlatıcısının cümlesi.
String mudavimCumlesi(Mekan m, double metre) => dil(
  'Uzun zamandır uğramadın. ${m.ad} ${mesafeYazisi(metre)} ötende.',
  'You haven\'t been by in a long time. ${m.ad} is ${mesafeYazisi(metre)} away.',
);

abstract class KarsilamaDeposu {
  Future<String?> oku();
  Future<void> yaz(String veri);
}

class CihazKarsilamaDeposu implements KarsilamaDeposu {
  static const _anahtar = 'mola.karsilama';

  @override
  Future<String?> oku() async =>
      (await SharedPreferences.getInstance()).getString(_anahtar);

  @override
  Future<void> yaz(String veri) async =>
      (await SharedPreferences.getInstance()).setString(_anahtar, veri);
}

class BellekKarsilamaDeposu implements KarsilamaDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String v) async => veri = v;
}
