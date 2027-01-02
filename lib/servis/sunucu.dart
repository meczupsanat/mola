import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../durum/yer_duzeltmeleri.dart';
import '../model/katki.dart';
import '../model/odul.dart';
import '../model/birlikte_yuruyus.dart';
import '../model/oneri.dart';
import '../model/anlik_not.dart';
import '../model/paylasilan_rota.dart';
import '../model/sehir_sarkisi.dart';
import '../model/sikayet.dart';
import '../model/yerel_yer.dart';

/// Derlemede verilen sunucu adresi ve herkese açık anahtar. İkisi de
/// yoksa uygulama bugünkü gibi yalnız telefonda çalışır.
class SunucuAyari {
  const SunucuAyari({required this.adres, required this.anahtar});

  static const derleme = SunucuAyari(
    adres: String.fromEnvironment('SUPABASE_URL'),
    anahtar: String.fromEnvironment('SUPABASE_KEY'),
  );

  final String adres;

  /// Supabase'in herkese açık (publishable/anon) anahtarı; gizli değildir.
  final String anahtar;

  bool get acik => adres.isNotEmpty && anahtar.isNotEmpty;
}

/// Sunucudaki oturum. Misafir oturum telefona bağlıdır, e-posta istemez.
class Oturum {
  const Oturum({
    required this.erisim,
    required this.yenileme,
    required this.bitis,
    required this.kullaniciId,
    required this.misafir,
  });

  final String erisim;
  final String yenileme;
  final DateTime bitis;
  final String kullaniciId;
  final bool misafir;

  Map<String, dynamic> get json => {
    'erisim': erisim,
    'yenileme': yenileme,
    'bitis': bitis.toUtc().toIso8601String(),
    'kullanici': kullaniciId,
    'misafir': misafir,
  };

  static Oturum? jsondan(Map<String, dynamic> j) {
    final erisim = j['erisim'], yenileme = j['yenileme'];
    final bitis = DateTime.tryParse('${j['bitis']}');
    final id = j['kullanici'];
    if (erisim is! String || yenileme is! String || bitis == null) {
      return null;
    }
    if (id is! String) return null;
    return Oturum(
      erisim: erisim,
      yenileme: yenileme,
      bitis: bitis,
      kullaniciId: id,
      misafir: j['misafir'] != false,
    );
  }

  /// Supabase Auth cevabından (access_token, refresh_token, user).
  static Oturum? cevaptan(Map<String, dynamic> j, DateTime simdi) {
    final erisim = j['access_token'], yenileme = j['refresh_token'];
    final kullanici = j['user'];
    if (erisim is! String || yenileme is! String) return null;
    if (kullanici is! Map || kullanici['id'] is! String) return null;
    final saniye = (j['expires_in'] as num?)?.toInt() ?? 3600;
    return Oturum(
      erisim: erisim,
      yenileme: yenileme,
      bitis: simdi.add(Duration(seconds: saniye)),
      kullaniciId: kullanici['id'] as String,
      misafir: kullanici['is_anonymous'] != false,
    );
  }
}

abstract class OturumDeposu {
  Future<String?> oku();
  Future<void> yaz(String? veri);
}

class CihazOturumDeposu implements OturumDeposu {
  static const _anahtar = 'mola.oturum';

  @override
  Future<String?> oku() async =>
      (await SharedPreferences.getInstance()).getString(_anahtar);

  @override
  Future<void> yaz(String? veri) async {
    final t = await SharedPreferences.getInstance();
    if (veri == null) {
      await t.remove(_anahtar);
    } else {
      await t.setString(_anahtar, veri);
    }
  }
}

class BellekOturumDeposu implements OturumDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String? v) async => veri = v;
}

class SunucuHatasi implements Exception {
  const SunucuHatasi(this.durum, this.mesaj);
  final int durum;
  final String mesaj;

  @override
  String toString() => 'SunucuHatasi($durum): $mesaj';
}

/// Bir gezginin bir yer için kaydettiği, onaylanmış ses.
typedef YerSesi = ({String yol, int sure, String mekanId, DateTime zaman});

/// MOLA sunucusu (Supabase) ile konuşan ince katman. Ek paket gerekmez:
/// giriş ve puan işlevleri düz HTTP ile çağrılır.
class Sunucu {
  Sunucu({
    required this.ayar,
    http.Client? istemci,
    OturumDeposu? depo,
    DateTime Function()? saat,
  }) : _istemci = istemci ?? http.Client(),
       _depo = depo ?? BellekOturumDeposu(),
       _saat = saat ?? DateTime.now;

  final SunucuAyari ayar;
  final http.Client _istemci;
  final OturumDeposu _depo;
  final DateTime Function() _saat;

  static const _zamanAsimi = Duration(seconds: 15);

  Oturum? _oturum;
  Oturum? get oturum => _oturum;
  bool get girisli => _oturum != null;

  Future<void>? _hazirlik;

  /// Kayıtlı oturumu açar; yoksa misafir hesap kurar. İnternet yoksa
  /// false döner, uygulama telefonda çalışmayı sürdürür.
  Future<bool> hazirla() {
    if (!ayar.acik) return Future.value(false);
    _hazirlik ??= _hazirla().whenComplete(() => _hazirlik = null);
    return _hazirlik!.then((_) => girisli);
  }

  Future<void> _hazirla() async {
    if (_oturum == null) {
      final ham = await _depo.oku();
      if (ham != null) {
        try {
          _oturum = Oturum.jsondan(jsonDecode(ham) as Map<String, dynamic>);
        } catch (_) {
          _oturum = null;
        }
      }
    }
    if (_oturum != null) return;
    try {
      final j = await _auth('signup', const {});
      await _oturumAc(j);
    } catch (_) {
      // İnternet yok ya da sunucu kapalı; sonra yeniden denenir.
    }
  }

  Future<void> _oturumAc(Map<String, dynamic> cevap) async {
    final o = Oturum.cevaptan(cevap, _saat());
    if (o == null) throw const SunucuHatasi(0, 'Oturum cevabı okunamadı');
    _oturum = o;
    await _depo.yaz(jsonEncode(o.json));
  }

  Map<String, String> get _ortakBasliklar => {
    'apikey': ayar.anahtar,
    'Content-Type': 'application/json',
  };

  Uri _adres(String yol) {
    final kok = ayar.adres.endsWith('/')
        ? ayar.adres.substring(0, ayar.adres.length - 1)
        : ayar.adres;
    return Uri.parse('$kok$yol');
  }

  Future<Map<String, dynamic>> _auth(
    String yol,
    Map<String, dynamic> govde,
  ) async {
    final c = await _istemci
        .post(
          _adres('/auth/v1/$yol'),
          headers: _ortakBasliklar,
          body: jsonEncode(govde),
        )
        .timeout(_zamanAsimi);
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    return jsonDecode(utf8.decode(c.bodyBytes)) as Map<String, dynamic>;
  }

  /// Süren yenileme: aynı anda gelen istekler aynı yenilemeyi bekler;
  /// ikinci bir yenileme eski anahtarla gidip oturumu silmez.
  Future<void>? _yenileniyor;

  Future<void> _yenile() {
    final s = _yenileniyor;
    if (s != null) return s;
    final f = _yenileBir().whenComplete(() => _yenileniyor = null);
    _yenileniyor = f;
    return f;
  }

  Future<void> _yenileBir() async {
    final o = _oturum;
    if (o == null) return;
    try {
      final j = await _auth('token?grant_type=refresh_token', {
        'refresh_token': o.yenileme,
      });
      await _oturumAc(j);
    } on SunucuHatasi catch (h) {
      // Yenileme anahtarı geçersizse oturum biter; sonra yeni misafir
      // hesap kurulur. Bu arada oturum değiştiyse dokunulmaz.
      if (h.durum >= 400 && h.durum < 500 && identical(_oturum, o)) {
        _oturum = null;
        await _depo.yaz(null);
      }
      rethrow;
    }
  }

  /// Geçerli bir oturum döner; süresi dolduysa yeniler ya da yeniden açar.
  Future<Oturum> _aktifOturum({bool yenile = false}) async {
    if (!await hazirla()) throw const SunucuHatasi(0, 'Sunucuya bağlanılamadı');
    final o = _oturum;
    if (o == null) throw const SunucuHatasi(0, 'Oturum açılamadı');
    if (yenile || o.bitis.isBefore(_saat().add(const Duration(minutes: 1)))) {
      await _yenile();
      if (_oturum == null && !await hazirla()) {
        throw const SunucuHatasi(0, 'Oturum yenilenemedi');
      }
    }
    final guncel = _oturum;
    if (guncel == null) throw const SunucuHatasi(0, 'Oturum açılamadı');
    return guncel;
  }

  /// Yürüyüş yolu geçidi (functions/yol). Yol servisinin anahtarı yalnız
  /// sunucuda durur; uygulama oturumuyla buraya sorar.
  Uri get yolGecidi => _adres('/functions/v1/yol');

  /// Geçide gidecek başlıklar; sunucuya ulaşılamazsa null.
  Future<Map<String, String>?> gecitBasliklari({bool yenile = false}) async {
    try {
      final o = await _aktifOturum(yenile: yenile);
      return {..._ortakBasliklar, 'Authorization': 'Bearer ${o.erisim}'};
    } on SunucuHatasi {
      return null;
    }
  }

  Future<Object?> _rpc(String islev, Map<String, dynamic> govde) async {
    var o = await _aktifOturum();
    Future<http.Response> cagir() => _istemci
        .post(
          _adres('/rest/v1/rpc/$islev'),
          headers: {..._ortakBasliklar, 'Authorization': 'Bearer ${o.erisim}'},
          body: jsonEncode(govde),
        )
        .timeout(_zamanAsimi);
    var c = await cagir();
    if (c.statusCode == 401) {
      o = await _aktifOturum(yenile: true);
      c = await cagir();
    }
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    // Değer döndürmeyen işlevlerin cevabı boş gelir.
    if (c.bodyBytes.isEmpty) return null;
    return jsonDecode(utf8.decode(c.bodyBytes));
  }

  /// Puanı sunucu hesaplar; dönen sayı hesabın yeni toplamıdır.
  Future<int> puanEkle(
    String tur, {
    String? mekanId,
    double? metre,
    int? puan,
  }) async {
    final c = await _rpc('puan_ekle', {
      'p_tur': tur,
      'p_mekan_id': mekanId,
      'p_metre': metre,
      'p_puan': puan,
    });
    return (c as num).toInt();
  }

  Future<int> toplam() async =>
      ((await _rpc('puan_toplam', const {})) as num).toInt();

  /// Harcanabilir puan: kazanılan toplamdan alınan ödüller düşülür.
  Future<int> bakiye() async =>
      ((await _rpc('puan_bakiye', const {})) as num).toInt();

  /// Açık ödüller, ucuzdan pahalıya.
  Future<List<Odul>> odulListesi() async => [
    for (final r
        in ((await _rpc('odul_listesi', const {})) as List? ?? const []))
      Odul.jsondan(Map<String, dynamic>.from(r as Map)),
  ];

  /// Alınan ödüller ve kodları, yeniden eskiye.
  Future<List<AlinanOdul>> odullerim() async => [
    for (final r in ((await _rpc('odullerim', const {})) as List? ?? const []))
      AlinanOdul.jsondan(Map<String, dynamic>.from(r as Map)),
  ];

  /// Ödülü alır, kasada gösterilecek 6 haneli kodu döner.
  Future<String> odulAl(String odul) async =>
      '${await _rpc('odul_al', {'p_odul': odul})}';

  /// Bugün bu yerde durulduğunu bildirir; aynı gün ikinci kez sayılmaz.
  Future<void> ziyaretEt(String mekanId) async {
    await _rpc('ziyaret_et', {'p_mekan_id': mekanId});
  }

  /// Eksik yer, yanlış bilgi ya da "kültürel değil" bildirimi.
  /// [fotograflar], [fotografYukle]'nin döndürdüğü depo yollarıdır.
  Future<void> geriBildirimGonder({
    required String tur,
    String? mekanId,
    String? mekanAdi,
    double? enlem,
    double? boylam,
    String not = '',
    List<String> fotograflar = const [],
    bool fotoIzni = false,
  }) async {
    await _rpc('geri_bildirim_gonder', {
      'p_tur': tur,
      'p_mekan_id': mekanId,
      'p_mekan_adi': mekanAdi,
      'p_enlem': enlem,
      'p_boylam': boylam,
      'p_not': not,
      if (fotograflar.isNotEmpty) 'p_fotograflar': fotograflar,
      if (fotograflar.isNotEmpty) 'p_foto_izni': fotoIzni,
    });
  }

  static const fotoDeposu = 'bildirim-fotograflari';
  static const sesDeposu = 'yerel-sesler';
  static const sarkiDeposu = 'sehir-sarkilari';

  /// "Verilerimi sil": önce bildirim fotoğraflarını depodan, sonra
  /// sunucudaki bütün kaydı ve adsız hesabı siler. Telefondaki oturum da
  /// kapanır; sonraki bağlantıda yepyeni bir misafir hesap açılır. Hiç hesap
  /// açılmamışsa silinecek bir şey yoktur.
  Future<void> verilerimiSil() async {
    if (!ayar.acik) return;
    if (_oturum == null) {
      final ham = await _depo.oku();
      if (ham == null) return;
    }
    // Yayın kayıtları kaldırılır ki onaylı dosyalar da depodan silinebilsin.
    await _rpc('iceriklerimi_kaldir', const {});
    // Önce depodaki dosyalar (fotoğraf, ses, şarkı), sonra kayıt.
    for (final (islev, depo) in const [
      ('bildirim_fotograflarim', fotoDeposu),
      ('ses_kayitlarim', sesDeposu),
      ('sarki_kayitlarim', sarkiDeposu),
    ]) {
      final yollar =
          ((await _rpc(islev, const {})) as List?)?.cast<String>() ??
          const <String>[];
      if (yollar.isEmpty) continue;
      final o = await _aktifOturum();
      final c = await _istemci
          .delete(
            _adres('/storage/v1/object/$depo'),
            headers: {
              ..._ortakBasliklar,
              'Authorization': 'Bearer ${o.erisim}',
            },
            body: jsonEncode({'prefixes': yollar}),
          )
          .timeout(const Duration(seconds: 30));
      if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    }
    await _rpc('verilerimi_sil', const {});
    _oturum = null;
    await _depo.yaz(null);
  }

  /// Küçültülmüş bir JPEG'i kapalı fotoğraf deposuna, hesabın kendi
  /// klasörüne yükler; depodaki yolunu döndürür. Fotoğrafları yalnız
  /// MOLA ekibi görür.
  Future<String> fotografYukle(Uint8List jpeg) async {
    var o = await _aktifOturum();
    final ad =
        '${_saat().toUtc().millisecondsSinceEpoch}-'
        '${Random().nextInt(1 << 30).toRadixString(36)}.jpg';
    String yol() => '${o.kullaniciId}/$ad';
    Future<http.Response> cagir() => _istemci
        .post(
          _adres('/storage/v1/object/$fotoDeposu/${yol()}'),
          headers: {
            'apikey': ayar.anahtar,
            'Authorization': 'Bearer ${o.erisim}',
            'Content-Type': 'image/jpeg',
            'x-upsert': 'false',
          },
          body: jpeg,
        )
        .timeout(const Duration(seconds: 60));
    var c = await cagir();
    if (c.statusCode == 401 || c.statusCode == 403) {
      o = await _aktifOturum(yenile: true);
      c = await cagir();
    }
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    return yol();
  }

  /// Bulunulan yerde, yazılı kaynağı olmayan bir yeri anlatır; kaydın
  /// numarasını döndürür.
  Future<int?> yerelYerOner({
    required String sehir,
    required String ad,
    required String anlatim,
    required double enlem,
    required double boylam,
  }) async {
    final c = await _rpc('yerel_yer_oner', {
      'p_sehir': sehir,
      'p_ad': ad,
      'p_anlatim': anlatim,
      'p_enlem': enlem,
      'p_boylam': boylam,
    });
    return c is num ? c.toInt() : null;
  }

  /// Kendi gönderdiğinin altında görünecek adı yazar (tur: 'foto', 'ses',
  /// 'yer'). Boş ad, yazılanı siler.
  Future<void> kasifAdiYaz(String tur, List<String> hedefler, String ad) async {
    await _rpc('kasif_adi_yaz', {
      'p_tur': tur,
      'p_hedefler': hedefler,
      'p_ad': ad,
    });
  }

  /// Yayındaki katkıların kâşif adları; adını yazmayan listede yoktur.
  Future<Map<String, String>> kasifAdlari(
    String tur,
    List<String> hedefler,
  ) async {
    final sonuc = <String, String>{};
    // Sunucu bir istekte en çok 100 kayda bakar.
    for (var i = 0; i < hedefler.length; i += 100) {
      final c = await _rpc('kasif_adlari_getir', {
        'p_tur': tur,
        'p_hedefler': hedefler.sublist(i, min(i + 100, hedefler.length)),
      });
      for (final r in (c as List? ?? const [])) {
        sonuc['${(r as Map)['hedef']}'] = '${r['ad']}';
      }
    }
    return sonuc;
  }

  Future<List<YerelYer>> sehirYerelYerleri(String sehir) async {
    final c = await _rpc('sehir_yerel_yerleri', {'p_sehir': sehir});
    return [
      for (final r in (c as List? ?? const []))
        YerelYer.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> yerelYerDogrula(int id) async {
    await _rpc('yerel_yer_dogrula', {'p_id': id});
  }

  Future<void> yerelYerSikayet(int id) async {
    await _rpc('yerel_yer_sikayet', {'p_id': id});
  }

  Future<List<YerelYer>> onayBekleyenYerelYerler() async {
    final c = await _rpc('onay_bekleyen_yerel_yerler', const {});
    return [
      for (final r in (c as List? ?? const []))
        YerelYer.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> yerelYerKarar(int id, bool onay) async {
    await _rpc('yerel_yer_karar', {'p_id': id, 'p_onay': onay});
  }

  /// Bir dosyayı hesabın kendi klasörüne yükler; depodaki yolunu döndürür.
  Future<String> _dosyaYukle(
    String depo,
    Uint8List veri,
    String uzanti,
    String tur,
  ) async {
    var o = await _aktifOturum();
    final ad =
        '${_saat().toUtc().millisecondsSinceEpoch}-'
        '${Random().nextInt(1 << 30).toRadixString(36)}.$uzanti';
    String yol() => '${o.kullaniciId}/$ad';
    Future<http.Response> cagir() => _istemci
        .post(
          _adres('/storage/v1/object/$depo/${yol()}'),
          headers: {
            'apikey': ayar.anahtar,
            'Authorization': 'Bearer ${o.erisim}',
            'Content-Type': tur,
            'x-upsert': 'false',
          },
          body: veri,
        )
        .timeout(const Duration(seconds: 120));
    var c = await cagir();
    if (c.statusCode == 401) {
      o = await _aktifOturum(yenile: true);
      c = await cagir();
    }
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    return yol();
  }

  /// Şarkıyı (mp3 ya da m4a) gönderir; yönetici onayından sonra oylamaya
  /// açılır. beyan: eser ve kayıt kendisinin ya da eser anonim; izin: MOLA'ya
  /// ücretsiz, süresiz yayın izni.
  Future<void> sarkiGonder({
    required String sehir,
    required String eserAdi,
    required String gorunenAd,
    required bool ozgun,
    required Uint8List ses,
    required bool mp3,
    required bool beyan,
    required bool izin,
  }) async {
    final yol = await _dosyaYukle(
      sarkiDeposu,
      ses,
      mp3 ? 'mp3' : 'm4a',
      mp3 ? 'audio/mpeg' : 'audio/mp4',
    );
    await _rpc('sarki_gonder', {
      'p_sehir': sehir,
      'p_eser_adi': eserAdi,
      'p_gorunen_ad': gorunenAd,
      'p_tur': ozgun ? 'ozgun' : 'anonim',
      'p_yol': yol,
      'p_beyan': beyan,
      'p_izin': izin,
    });
  }

  Future<List<SehirSarkisi>> sehirSarkilari(String sehir) async {
    final c = await _rpc('sehir_sarkilari_listesi', {'p_sehir': sehir});
    return [
      for (final r in (c as List? ?? const []))
        SehirSarkisi.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Bu ayın şarkısı: geçen ay en çok oy alan. Henüz seçilmediyse ya da
  /// sunucu eskiyse null.
  Future<SehirSarkisi?> sehrinSarkisi(String sehir) async {
    try {
      final c = await _rpc('sehrin_sarkisi', {'p_sehir': sehir});
      final l = c as List? ?? const [];
      return l.isEmpty
          ? null
          : SehirSarkisi.jsondan(Map<String, dynamic>.from(l.first as Map));
    } on SunucuHatasi catch (h) {
      if (h.durum == 404) return null;
      rethrow;
    }
  }

  Future<void> sarkiOyla(int id, bool oy) async {
    await _rpc('sarki_oyla', {'p_id': id, 'p_oy': oy});
  }

  Future<void> sarkiTelifBildir(int id) async {
    await _rpc('sarki_telif_bildir', {'p_id': id});
  }

  Future<List<SehirSarkisi>> onayBekleyenSarkilar() async {
    final c = await _rpc('onay_bekleyen_sarkilar', const {});
    return [
      for (final r in (c as List? ?? const []))
        SehirSarkisi.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> sarkiKarar(int id, bool onay) async {
    await _rpc('sarki_karar', {'p_id': id, 'p_onay': onay});
  }

  /// Kaydedilen sesi (m4a) hesabın klasörüne yükler, sonra onaya gönderir.
  /// izin: "Ses benim; MOLA yerin sayfasında yayınlayabilir". Depodaki yolunu
  /// döndürür.
  Future<String> sesGonder({
    required String mekanId,
    required String mekanAdi,
    required Uint8List ses,
    required int sureSn,
    required bool izin,
  }) async {
    var o = await _aktifOturum();
    final ad =
        '${_saat().toUtc().millisecondsSinceEpoch}-'
        '${Random().nextInt(1 << 30).toRadixString(36)}.m4a';
    String yol() => '${o.kullaniciId}/$ad';
    Future<http.Response> cagir() => _istemci
        .post(
          _adres('/storage/v1/object/$sesDeposu/${yol()}'),
          headers: {
            'apikey': ayar.anahtar,
            'Authorization': 'Bearer ${o.erisim}',
            'Content-Type': 'audio/mp4',
            'x-upsert': 'false',
          },
          body: ses,
        )
        .timeout(const Duration(seconds: 90));
    var c = await cagir();
    if (c.statusCode == 401) {
      o = await _aktifOturum(yenile: true);
      c = await cagir();
    }
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    await _rpc('ses_gonder', {
      'p_mekan_id': mekanId,
      'p_mekan_adi': mekanAdi,
      'p_yol': yol(),
      'p_sure_sn': sureSn,
      'p_izin': izin,
    });
    return yol();
  }

  /// Bir yerin onaylı sesleri: (depo yolu, süre).
  Future<List<(String, int)>> mekanSesleri(String mekanId) async {
    final c = await _rpc('mekan_sesleri', {'p_mekan_id': mekanId});
    return [
      for (final r in (c as List? ?? const []))
        ('${(r as Map)['yol']}', (r['sure_sn'] as num).toInt()),
    ];
  }

  Future<List<OnayBekleyenSes>> onayBekleyenSesler() async {
    final c = await _rpc('onay_bekleyen_sesler', const {});
    return [
      for (final r in (c as List? ?? const []))
        OnayBekleyenSes.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> sesKarar(int id, bool onay) async {
    await _rpc('ses_karar', {'p_id': id, 'p_onay': onay});
  }

  /// Bir şehrin yaklaşan birlikte yürüyüşleri.
  /// Şehrin son 3 günlük anlık notları, yenisi önce.
  Future<List<AnlikNot>> anlikNotlar(String sehir) async {
    final c = await _rpc('anlik_notlar', {'p_sehir': sehir});
    return [
      for (final r in (c as List? ?? const []))
        AnlikNot.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Notu yazar; notun bağlandığı yerin adı ve noktası gider, yazanın tam
  /// konumu gitmez.
  Future<void> anlikNotYaz({
    required String sehir,
    required String yerAdi,
    required LatLng nokta,
    required String metin,
  }) async {
    await _rpc('anlik_not_yaz', {
      'p_sehir': sehir,
      'p_yer': yerAdi,
      'p_enlem': nokta.latitude,
      'p_boylam': nokta.longitude,
      'p_metin': metin,
    });
  }

  /// Teşekkür ya da "Doğru değil"; ikinci dokunuş geri alır. Yeni durumu
  /// döner.
  Future<bool> anlikNotTepki(int not, {required bool yanlis}) async {
    final c = await _rpc('anlik_not_tepki', {
      'p_not': not,
      'p_tur': yanlis ? 'yanlis' : 'tesekkur',
    });
    return c == true;
  }

  Future<List<BirlikteYuruyus>> sehirYuruyusleri(String sehir) async {
    final c = await _rpc('sehir_yuruyusleri', {'p_sehir': sehir});
    return [
      for (final r in (c as List? ?? const []))
        BirlikteYuruyus.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> yuruyusAc({
    required String sehir,
    required String mekanId,
    required String mekanAdi,
    String? rota,
    required DateTime zaman,
    String not = '',
  }) async {
    await _rpc('yuruyus_ac', {
      'p_sehir': sehir,
      'p_mekan_id': mekanId,
      'p_mekan_adi': mekanAdi,
      'p_rota': rota,
      'p_zaman': zaman.toUtc().toIso8601String(),
      'p_not': not,
    });
  }

  Future<void> yuruyuseKatil(int id, bool katil) async {
    await _rpc('yuruyuse_katil', {'p_id': id, 'p_katil': katil});
  }

  Future<void> yuruyusIptal(int id) async {
    await _rpc('yuruyus_iptal', {'p_id': id});
  }

  Future<void> yuruyusSikayet(int id) async {
    await _rpc('yuruyus_sikayet', {'p_id': id});
  }

  /// Öneri kutusu: oylamadakiler önce, sonra sonuçlananlar.
  Future<List<Oneri>> oneriKutusu() async {
    final c = await _rpc('oneri_kutusu', const {});
    return [
      for (final r in (c as List? ?? const []))
        Oneri.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Yeni öneri yazar ve 30 günlük oylamaya açar.
  Future<int> oneriYaz(String baslik, String aciklama) async => ((await _rpc(
    'oneri_yaz',
    {'p_baslik': baslik, 'p_aciklama': aciklama},
  )) as num).toInt();

  /// Öneriye oy: 1 evet, -1 hayır, 0 oyu geri al.
  Future<void> oneriKutusuOyla(int id, int deger) async {
    await _rpc('oneri_kutusu_oyla', {'p_id': id, 'p_deger': deger});
  }

  /// Yönetici kararı: yapiliyor, yapildi, yapilmayacak ya da gizli.
  Future<void> oneriKarar(int id, String durum, String not) async {
    await _rpc('oneri_karar', {'p_id': id, 'p_durum': durum, 'p_not': not});
  }

  /// Bu hesabın onaylı katkı sayısı (reddedilenler düşülmüş); unvan buradan.
  Future<int> onayliKatkim() async =>
      ((await _rpc('onayli_katkim', const {})) as num?)?.toInt() ?? 0;

  /// Kullanıcının kendi katkıları ve durumları.
  Future<List<Katki>> katkilarim() async {
    final c = await _rpc('katkilarim', const {});
    return [
      for (final r in (c as List? ?? const []))
        Katki.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Bu hesap yönetici mi (onay ekranını görebilir mi)?
  Future<bool> yoneticiMi() async =>
      (await _rpc('yonetici_mi', const {})) == true;

  /// Yönetici kodu doğruysa bu hesap yönetici olur. Saatte en çok 5 deneme.
  Future<bool> yoneticiOl(String kod) async =>
      (await _rpc('yonetici_ol', {'p_kod': kod})) == true;

  /// Yöneticinin bakacağı şikâyetler; gizlenenler ve çok şikâyet alan önce.
  Future<List<SikayetEdilen>> sikayetKuyrugu() async {
    final c = await _rpc('sikayet_kuyrugu', const {});
    return [
      for (final r in (c as List? ?? const []))
        SikayetEdilen.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Şikâyet kararı: [kalsin] ise içerik görünür kalır ve bir daha
  /// kendiliğinden gizlenmez; değilse kaldırılır.
  Future<void> sikayetKarar(SikayetEdilen s, bool kalsin) async {
    await _rpc('sikayet_karar', {
      'p_tur': s.tur,
      'p_id': s.id,
      'p_kalsin': kalsin,
    });
  }

  /// Yayın koruması açık mı, yönetici kodu yeterince uzun mu.
  Future<KorumaDurumu> korumaDurumu() async {
    final c = await _rpc('koruma_durumu', const {});
    return KorumaDurumu.jsondan(
      c is Map ? Map<String, dynamic>.from(c) : const {},
    );
  }

  /// Kişisel bilgi taşımayan hata kayıtları.
  Future<void> hataYaz(List<Map<String, Object>> kayitlar) async {
    if (!await hazirla()) throw const SunucuHatasi(0, '');
    await _rpc('hata_yaz', {'p_kayitlar': kayitlar});
  }

  /// Yalnız yönetici görür.
  Future<List<Map<String, dynamic>>> hataOzeti() async => [
    for (final h in (await _rpc('hata_ozeti', const {}) as List? ?? const []))
      Map<String, dynamic>.from(h as Map),
  ];

  /// Yerin başında duran kullanıcının önerdiği doğru nokta; yönetici
  /// onaylamadan harita değişmez.
  Future<void> yerDuzeltOner({
    required String mekanId,
    required String mekanAdi,
    required LatLng yeni,
    required LatLng eski,
  }) async {
    await _rpc('yer_duzelt_oner', {
      'p_mekan_id': mekanId,
      'p_mekan_adi': mekanAdi,
      'p_enlem': yeni.latitude,
      'p_boylam': yeni.longitude,
      'p_eski_enlem': eski.latitude,
      'p_eski_boylam': eski.longitude,
    });
  }

  /// Onay bekleyen nokta önerileri; yalnız yönetici görür.
  Future<List<YerDuzeltmesi>> bekleyenYerDuzeltmeleri() async => [
    for (final h
        in (await _rpc('yer_duzeltme_kuyrugu', const {}) as List? ?? const []))
      YerDuzeltmesi.jsondan(Map<String, dynamic>.from(h as Map)),
  ];

  Future<void> yerDuzeltmeKarar(int id, bool onay) async {
    await _rpc('yer_duzeltme_karar', {'p_id': id, 'p_onay': onay});
  }

  /// Onaylanmış noktalar.
  Future<List<Map<String, dynamic>>> onayliYerDuzeltmeleri() async => [
    for (final h
        in (await _rpc('yer_duzeltmeleri_oku', const {}) as List? ?? const []))
      Map<String, dynamic>.from(h as Map),
  ];

  Future<void> korumaAyarla(bool acik) async {
    await _rpc('koruma_ayarla', {'p_acik': acik});
  }

  /// Onay bekleyen, gönderenin izin verdiği fotoğraflı bildirimler.
  Future<List<OnayBekleyen>> onayBekleyenFotograflar() async {
    final c = await _rpc('onay_bekleyen_fotograflar', const {});
    return [
      for (final r in (c as List? ?? const []))
        OnayBekleyen.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Seçilen fotoğrafları onaylar (boşsa bildirimin fotoğrafları reddedilir).
  Future<void> fotoKarar(int id, List<String> secilenler) async {
    await _rpc('foto_karar', {'p_id': id, 'p_secilenler': secilenler});
  }

  /// Bir yerin onaylanmış fotoğraflarının depo yolları, en yeni önce.
  Future<List<String>> mekanFotograflari(String mekanId) async {
    final c = await _rpc('mekan_fotograflari', {'p_mekan_id': mekanId});
    return [for (final y in (c as List? ?? const [])) '$y'];
  }

  /// Şehirdeki yerlerin onaylı fotoğrafları, en yeni önce: (yol, yer).
  Future<List<(String, String)>> sehirFotograflari(
    List<String> mekanlar,
  ) async {
    final c = await _rpc('sehir_fotograflari', {'p_mekanlar': mekanlar});
    return [
      for (final r in (c as List? ?? const []))
        ('${(r as Map)['yol']}', '${r['mekan_id']}'),
    ];
  }

  /// Yerlerin onaylı ses kayıtları, en yeni önce. Eski sunucu bu işlevi
  /// bilmez (404); o zaman liste boştur, hata sayılmaz.
  Future<List<YerSesi>> sehirSesleri(List<String> mekanlar) async {
    final Object? c;
    try {
      c = await _rpc('sehir_sesleri', {'p_mekanlar': mekanlar});
    } on SunucuHatasi catch (e) {
      if (e.durum == 404) return const [];
      rethrow;
    }
    return [
      for (final r in (c as List? ?? const []))
        (
          yol: '${(r as Map)['yol']}',
          sure: (r['sure_sn'] as num).toInt(),
          mekanId: '${r['mekan_id']}',
          zaman: DateTime.parse('${r['zaman']}').toLocal(),
        ),
    ];
  }

  /// Kapalı depodaki bir fotoğraf için bir saatlik imzalı adres.
  Future<String> fotoAdresi(String yol, {String depo = fotoDeposu}) async {
    var o = await _aktifOturum();
    Future<http.Response> cagir() => _istemci
        .post(
          _adres('/storage/v1/object/sign/$depo/$yol'),
          headers: {..._ortakBasliklar, 'Authorization': 'Bearer ${o.erisim}'},
          body: jsonEncode({'expiresIn': 3600}),
        )
        .timeout(_zamanAsimi);
    var c = await cagir();
    if (c.statusCode == 401) {
      o = await _aktifOturum(yenile: true);
      c = await cagir();
    }
    if (c.statusCode >= 300) throw SunucuHatasi(c.statusCode, c.body);
    final imzali = (jsonDecode(utf8.decode(c.bodyBytes)) as Map)['signedURL'];
    return _adres('/storage/v1$imzali').toString();
  }

  /// Rotayı paylaşır; yeni rotanın kimliğini döner. Ad uygunsuzsa ya da
  /// günlük sınır dolduysa sunucu reddeder.
  Future<String> rotaPaylas(
    String sehir,
    String ad,
    List<String> duraklar,
    List<String> adlar,
  ) async =>
      '${await _rpc('rota_paylas', {'p_sehir': sehir, 'p_ad': ad, 'p_duraklar': duraklar, 'p_adlar': adlar})}';

  /// Bir şehrin gezgin rotaları, en çok oy alan önce.
  Future<List<PaylasilanRota>> sehirRotalari(String sehir) async {
    final c = await _rpc('sehir_rotalari', {'p_sehir': sehir});
    return [
      for (final r in (c as List? ?? const []))
        PaylasilanRota.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Onaylı bir fotoğrafa ya da yerel anlatıcı sesine teşekkür (ya da geri al).
  Future<void> tesekkurEt(String tur, String hedef, bool ver) async {
    await _rpc('tesekkur_et', {'p_tur': tur, 'p_hedef': hedef, 'p_ver': ver});
  }

  /// İçeriklerin teşekkür sayıları ve bu hesabın teşekkür edip etmediği.
  Future<Map<String, (int, bool)>> tesekkurSayilari(
    String tur,
    List<String> hedefler,
  ) async {
    final c = await _rpc('tesekkur_sayilari', {
      'p_tur': tur,
      'p_hedefler': hedefler,
    });
    return {
      for (final r in (c as List? ?? const []))
        '${(r as Map)['hedef']}': (
          (r['sayi'] as num?)?.toInt() ?? 0,
          r['benim'] == true,
        ),
    };
  }

  /// Bir yerin bu ayki kapağı: geçen ay en çok teşekkür alan gezgin
  /// fotoğrafının depo yolu; yoksa null.
  Future<String?> mekanKapagi(String mekanId) async {
    final c = await _rpc('mekan_kapagi', {'p_mekan_id': mekanId});
    return c is String && c.isNotEmpty ? c : null;
  }

  /// Bu hesabın paylaşımlarına [son]dan beri verilen teşekkür sayısı.
  Future<int> yeniTesekkurler(DateTime son) async {
    final c = await _rpc('yeni_tesekkurler', {
      'p_son': son.toUtc().toIso8601String(),
    });
    return (c as num?)?.toInt() ?? 0;
  }

  Future<void> rotaOyla(String id, bool oy) async {
    await _rpc('rota_oyla', {'p_id': id, 'p_oy': oy});
  }

  /// Rotanın yarısı gezilince çağrılır; paylaşana bir kez 10 puan.
  Future<void> rotaYurudum(String id) async {
    await _rpc('rota_yurudum', {'p_id': id});
  }

  Future<void> rotaSikayet(String id) async {
    await _rpc('rota_sikayet', {'p_id': id});
  }

  Future<void> rotaSil(String id) async {
    await _rpc('rota_sil', {'p_id': id});
  }

  /// Yakındaki (yaklaşık 10 km) bekleyen eksik yer önerileri.
  Future<List<YerOnerisi>> yakinOneriler(double enlem, double boylam) async {
    final c = await _rpc('yakin_oneriler', {
      'p_enlem': enlem,
      'p_boylam': boylam,
    });
    return [
      for (final r in (c as List? ?? const []))
        YerOnerisi.jsondan(Map<String, dynamic>.from(r as Map)),
    ];
  }

  /// Öneriye oy verir: 1 "haritada olmalı", -1 "olmamalı".
  Future<void> oneriOyla(int oneri, int deger) async {
    await _rpc('oneri_oyla', {'p_oneri': oneri, 'p_deger': deger});
  }

  /// Bir yeri başlık başlık değerlendirir (1-4; 0 siler). Son 7 gün içinde
  /// o yerde ziyaret kaydı yoksa sunucu reddeder.
  Future<int> degerlendir(String mekanId, Map<String, int> puanlar) async =>
      ((await _rpc('degerlendir', {
        'p_mekan_id': mekanId,
        'p_puanlar': puanlar,
      })) as num?)?.toInt() ??
      0;

  /// Yerin değerlendirme özeti (ham JSON).
  Future<Map<String, dynamic>> degerlendirmeOzeti(String mekanId) async {
    final c = await _rpc('degerlendirme_ozeti', {'p_mekan_id': mekanId});
    return c is Map ? Map<String, dynamic>.from(c) : const {};
  }

  /// Bütün yerlerin değerlendirme özetleri (ham JSON): mekan id -> özet.
  Future<Map<String, dynamic>> degerlendirmeOzetleri() async {
    final c = await _rpc('degerlendirme_ozetleri', const {});
    return c is Map ? Map<String, dynamic>.from(c) : const {};
  }

  /// Kalp: yeri adsız hesapla sever ya da sevgiyi geri alır; yeni sayı.
  Future<int> yeriSev(String mekanId, bool sev) async =>
      ((await _rpc('yeri_sev', {'p_mekan_id': mekanId, 'p_sev': sev})) as num?)
          ?.toInt() ??
      0;

  /// Yeri seven kişi sayısı.
  Future<int> yerSevenSayisi(String mekanId) async =>
      ((await _rpc('yer_seven_sayisi', {'p_mekan_id': mekanId})) as num?)
          ?.toInt() ??
      0;

  /// Bugün bu yerde duran kişi sayısı; 3'ten azsa 0.
  Future<int> bugunBuradaydilar(String mekanId) async =>
      ((await _rpc('bugun_buradaydilar', {'p_mekan_id': mekanId})) as num?)
          ?.toInt() ??
      0;
}

/// Uygulamanın sunucusu; derlemede adresi verilmediyse null.
Sunucu? uygulamaSunucusu;

/// "Verilerimi sil"den sonra telefondaki puanları ve bekleyen sıraları
/// temizler; uygulama açılırken bağlanır.
Future<void> Function()? telefondakiKaydiSifirla;

/// Oylamada gösterilen bir eksik yer önerisi.
class YerOnerisi {
  const YerOnerisi({
    required this.id,
    required this.ad,
    required this.enlem,
    required this.boylam,
    required this.evet,
    required this.hayir,
    this.oyum,
    this.benim = false,
  });

  final int id;
  final String ad;
  final double enlem;
  final double boylam;
  final int evet;
  final int hayir;

  /// Bu hesabın oyu: 1, -1 ya da henüz yok.
  final int? oyum;

  /// Öneriyi bu hesap mı yaptı.
  final bool benim;

  factory YerOnerisi.jsondan(Map<String, dynamic> j) => YerOnerisi(
    id: (j['id'] as num).toInt(),
    ad: '${j['ad'] ?? ''}',
    enlem: (j['enlem'] as num).toDouble(),
    boylam: (j['boylam'] as num).toDouble(),
    evet: (j['evet'] as num? ?? 0).toInt(),
    hayir: (j['hayir'] as num? ?? 0).toInt(),
    oyum: (j['oyum'] as num?)?.toInt(),
    benim: j['benim'] == true,
  );
}

/// Onay ekranında bekleyen bir fotoğraflı bildirim.
class OnayBekleyen {
  const OnayBekleyen({
    required this.id,
    required this.tur,
    required this.mekanId,
    required this.mekanAdi,
    required this.not,
    required this.fotograflar,
    required this.zaman,
  });

  factory OnayBekleyen.jsondan(Map<String, dynamic> j) => OnayBekleyen(
    id: (j['id'] as num).toInt(),
    tur: '${j['tur'] ?? ''}',
    mekanId: j['mekan_id'] as String?,
    mekanAdi: j['mekan_adi'] as String?,
    not: '${j['not'] ?? ''}',
    fotograflar: [
      for (final f in (j['fotograflar'] as List? ?? const [])) '$f',
    ],
    zaman: DateTime.tryParse('${j['zaman']}') ?? DateTime.now(),
  );

  final int id;
  final String tur;
  final String? mekanId;
  final String? mekanAdi;
  final String not;
  final List<String> fotograflar;
  final DateTime zaman;
}

/// Onay ekranında bekleyen bir ses kaydı.
class OnayBekleyenSes {
  const OnayBekleyenSes({
    required this.id,
    required this.mekanId,
    required this.mekanAdi,
    required this.yol,
    required this.sureSn,
  });

  factory OnayBekleyenSes.jsondan(Map<String, dynamic> j) => OnayBekleyenSes(
    id: (j['id'] as num).toInt(),
    mekanId: '${j['mekan_id']}',
    mekanAdi: j['mekan_adi'] as String?,
    yol: '${j['yol']}',
    sureSn: (j['sure_sn'] as num).toInt(),
  );

  final int id;
  final String mekanId;
  final String? mekanAdi;
  final String yol;
  final int sureSn;
}
