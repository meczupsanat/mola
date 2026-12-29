import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';
import '../model/mekan_fotografi.dart';
import '../veri/mekan_fotograflari.dart';
import '../veri/mekan_vikiveri.dart';
import 'mesafe.dart';

/// Vikiveri kaydının koordinatı haritadaki konumdan en çok bu kadar uzak
/// olabilir; daha uzaksa kayıt başka bir yapıya ait sayılır.
const double fotoKonumToleransiMetre = 400;

/// Wikimedia, istekte uygulamanın kim olduğunu söyleyen bir başlık ister.
const String wikimediaKimligi =
    'MOLA/1.0 (https://github.com/meczupsanat/mola) Flutter';

/// Tarihî ve kültürel yerlerin fotoğrafını Wikimedia'dan getirir.
///
/// Fotoğraf yalnızca Vikiveri kaydı yerin konumuyla örtüşüyorsa, Commons
/// yazarı ve lisansı okunabiliyorsa gösterilir. Bulunan fotoğraflar
/// telefonda saklanır; ikinci açılışta internet gerekmez.
class FotoServisi {
  FotoServisi({
    http.Client? istemci,
    Map<String, String>? kimlikler,
    Map<String, MekanFotografi>? gomulu,
  }) : _istemci = istemci ?? http.Client(),
       _kimlikler = kimlikler ?? mekanVikiveri,
       _gomulu = gomulu ?? (kimlikler == null ? gomuluFotograflar : const {});

  final http.Client _istemci;
  final Map<String, String> _kimlikler;

  /// Önceden doğrulanıp uygulamaya gömülen fotoğraflar; bunlar için
  /// internette arama yapılmaz.
  final Map<String, MekanFotografi> _gomulu;
  final Map<String, Future<MekanFotografi?>> _bekleyen = {};

  static const _saklamaOneki = 'foto.v2.';

  /// Uygulama boyunca tek servis kullanılır. Testlerde ağa çıkılmaz.
  static FotoServisi ortak = _testteMi()
      ? FotoServisi(kimlikler: const {})
      : FotoServisi();

  static bool _testteMi() {
    if (kIsWeb) return false;
    try {
      return Platform.environment.containsKey('FLUTTER_TEST');
    } catch (_) {
      return false;
    }
  }

  /// Bu yer için fotoğraf aranabilir mi?
  bool varMi(Mekan m) =>
      !m.tur.isletmeMi &&
      (_gomulu.containsKey(m.id) || _kimlikler.containsKey(m.id));

  /// Yerin fotoğrafı; yoksa ya da doğrulanamazsa boş döner.
  static final Future<MekanFotografi?> _yok = Future.value();

  Future<MekanFotografi?> getir(Mekan m) {
    // Aynı yer için hep aynı istek döner: yeniden çizimde fotoğraf
    // baştan beklenmez.
    if (!varMi(m)) return _yok;
    final hazir = _gomulu[m.id];
    if (hazir != null) {
      return _bekleyen.putIfAbsent(m.id, () => Future.value(hazir));
    }
    return _bekleyen.putIfAbsent(m.id, () => _bul(m));
  }

  Future<MekanFotografi?> _bul(Mekan m) async {
    SharedPreferences? depo;
    try {
      depo = await SharedPreferences.getInstance();
      final sakli = depo.getString('$_saklamaOneki${m.id}');
      if (sakli != null) {
        final f = MekanFotografi.fromJson(jsonDecode(sakli));
        if (f != null) return f;
      }
    } catch (_) {
      depo = null;
    }
    try {
      final dosya = await _vikiveridenDosya(m);
      if (dosya == null) return null;
      final foto = await _commonsBilgisi(dosya);
      if (foto != null && depo != null) {
        await depo.setString(
          '$_saklamaOneki${m.id}',
          jsonEncode(foto.toJson()),
        );
      }
      return foto;
    } catch (e) {
      debugPrint('Fotoğraf alınamadı (${m.id}): $e');
      // Ağ hatasında bir sonraki açılışta yeniden denensin.
      _bekleyen.remove(m.id);
      return null;
    }
  }

  Future<Map<String, dynamic>?> _json(Uri adres) async {
    final c = await _istemci
        .get(
          adres,
          headers: {
            'User-Agent': wikimediaKimligi,
            'Api-User-Agent': wikimediaKimligi,
          },
        )
        .timeout(const Duration(seconds: 12));
    // 404: gerçekten yok. Başka bir hata (ör. 429 "çok istek", 503) ağ hatası
    // gibi sayılır: yer "fotoğrafsız" diye işaretlenmez, sonra yeniden denenir.
    if (c.statusCode == 404) return null;
    if (c.statusCode != 200) {
      throw http.ClientException('HTTP ${c.statusCode}', adres);
    }
    final j = jsonDecode(utf8.decode(c.bodyBytes));
    return j is Map<String, dynamic> ? j : null;
  }

  Future<String?> _vikiveridenDosya(Mekan m) async {
    final kimlik = _kimlikler[m.id]!;
    final j = await _json(
      Uri.https('www.wikidata.org', '/wiki/Special:EntityData/$kimlik.json'),
    );
    return vikiveriDosyasi(j, m.konum);
  }

  Future<MekanFotografi?> _commonsBilgisi(String dosya) async {
    final j = await _json(
      Uri.https('commons.wikimedia.org', '/w/api.php', {
        'action': 'query',
        'format': 'json',
        'prop': 'imageinfo',
        'iiprop': 'url|extmetadata',
        'iiurlwidth': '900',
        'titles': 'File:$dosya',
        if (kIsWeb) 'origin': '*',
      }),
    );
    return commonsFotografi(j, dosya);
  }
}

/// Vikiveri kaydından fotoğraf dosyasının adını çıkarır. Kaydın koordinatı
/// yoksa ya da [konum]dan [fotoKonumToleransiMetre]'den uzaksa boş döner.
String? vikiveriDosyasi(Map<String, dynamic>? j, LatLng konum) {
  final varliklar = j?['entities'];
  if (varliklar is! Map || varliklar.isEmpty) return null;
  final kayit = varliklar.values.first;
  if (kayit is! Map) return null;
  final iddialar = kayit['claims'];
  if (iddialar is! Map) return null;

  Object? ilkDeger(String ozellik) {
    final liste = iddialar[ozellik];
    if (liste is! List || liste.isEmpty) return null;
    final ilk = liste.first;
    if (ilk is! Map) return null;
    final snak = ilk['mainsnak'];
    if (snak is! Map) return null;
    final veri = snak['datavalue'];
    return veri is Map ? veri['value'] : null;
  }

  final koordinat = ilkDeger('P625');
  if (koordinat is! Map) return null;
  final enlem = koordinat['latitude'], boylam = koordinat['longitude'];
  if (enlem is! num || boylam is! num) return null;
  final uzaklik = metreArasi(
    konum,
    LatLng(enlem.toDouble(), boylam.toDouble()),
  );
  if (uzaklik > fotoKonumToleransiMetre) return null;

  final dosya = ilkDeger('P18');
  return dosya is String && dosya.trim().isNotEmpty ? dosya.trim() : null;
}

/// Commons'ın verdiği fotoğraf adresini temizler: yalnız Wikimedia'nın
/// kendi resim sunucuları (upload ve thumb) kabul edilir, adresin sonuna
/// eklenen izleme parametreleri atılır. Commons 2026'da küçük resimleri
/// upload yerine thumb.wikimedia.org'dan vermeye başladı.
String? wikimediaAdresi(String adres) {
  final u = Uri.tryParse(adres);
  if (u == null || u.scheme != 'https') return null;
  if (u.host != 'upload.wikimedia.org' && u.host != 'thumb.wikimedia.org') {
    return null;
  }
  return u.replace(query: '').toString().replaceFirst(RegExp(r'\?$'), '');
}

/// Commons cevabından küçük fotoğrafın adresini, yazarını ve lisansını
/// çıkarır. Yazar ya da lisans yoksa fotoğraf kullanılmaz.
MekanFotografi? commonsFotografi(Map<String, dynamic>? j, String dosya) {
  final sayfalar = j?['query']?['pages'];
  if (sayfalar is! Map || sayfalar.isEmpty) return null;
  final sayfa = sayfalar.values.first;
  if (sayfa is! Map) return null;
  final bilgiler = sayfa['imageinfo'];
  if (bilgiler is! List || bilgiler.isEmpty) return null;
  final bilgi = bilgiler.first;
  if (bilgi is! Map) return null;
  final ham = bilgi['thumburl'] ?? bilgi['url'];
  if (ham is! String) return null;
  final adres = wikimediaAdresi(ham);
  if (adres == null) return null;
  final ek = bilgi['extmetadata'];
  if (ek is! Map) return null;
  String? alan(String ad) {
    final a = ek[ad];
    if (a is! Map) return null;
    final v = a['value'];
    return v is String ? htmlsizYazi(v) : null;
  }

  final lisans = alan('LicenseShortName');
  final yazar = alan('Artist') ?? alan('Credit');
  if (lisans == null || lisans.isEmpty) return null;
  if (yazar == null || yazar.isEmpty) return null;
  return MekanFotografi(
    adres: adres,
    dosya: dosya,
    yazar: yazar.length > 60 ? '${yazar.substring(0, 57)}…' : yazar,
    lisans: lisans,
  );
}

/// Commons'un HTML olarak verdiği yazar adını düz yazıya çevirir.
String htmlsizYazi(String html) => html
    .replaceAll(RegExp(r'<[^>]*>'), ' ')
    .replaceAll('&amp;', '&')
    .replaceAll('&quot;', '"')
    .replaceAll('&#39;', "'")
    .replaceAll('&nbsp;', ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();
