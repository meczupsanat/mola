import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show NetworkImageLoadException;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'sunucu.dart';

/// Derlemenin kısa kimliği; hatanın hangi APK'da olduğunu gösterir.
const molaSurumu = String.fromEnvironment('MOLA_SURUM', defaultValue: 'yerel');

/// Telefondaki hata kaydı; testlerde ve yerel derlemede boş.
HataKaydi? uygulamaHataKaydi;

/// Uygulama hatalarını kişisel bilgi olmadan MOLA ekibine bildirir.
///
/// Gönderilen: hatanın türü, kodun neresinde olduğu, uygulama ve Android
/// sürümü. Ad, hesap numarası, konum ve kullanıcının yazdıkları kayda girmez
/// (bkz. [mesajiAyikla]); metni kişisel bilgi taşıyabilen hataların yalnız
/// türü yazılır. İnternet kesintileri hata sayılmaz.
class HataKaydi {
  HataKaydi({
    required this.gonder,
    this.surum = molaSurumu,
    this.sistem = '',
    this.bekleme = const Duration(seconds: 30),
  });

  /// Kayıtları sunucuya yazar; olmazsa hata fırlatır.
  final Future<void> Function(List<Map<String, Object>> kayitlar) gonder;
  final String surum;
  String sistem;
  final Duration bekleme;

  static const _anahtar = 'hata.sira.v1';
  static const _sonKapanis = 'hata.sonKapanis.v1';
  static const _kanal = MethodChannel('mola/uygulama');

  /// Sırada en çok bu kadar farklı hata durur; aynısı yalnız sayılır.
  static const enCok = 20;

  final List<Map<String, Object>> _sira = [];
  Timer? _zamanlayici;
  bool _gonderiliyor = false;

  List<Map<String, Object>> get bekleyenler => List.unmodifiable(_sira);

  /// Flutter'ın hata kancalarına bağlanır; öncekiler çalışmaya devam eder.
  void kancalariTak() {
    final onceki = FlutterError.onError;
    FlutterError.onError = (d) {
      if (!d.silent) ekle(d.exception, d.stack);
      onceki?.call(d);
    };
    final oncekiGenel = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (h, iz) {
      ekle(h, iz);
      return oncekiGenel?.call(h, iz) ?? false;
    };
  }

  /// Telefonda bekleyenleri ve Android'in tuttuğu kapanışları okur.
  Future<void> baslat() async {
    try {
      final p = await SharedPreferences.getInstance();
      final ham = p.getString(_anahtar);
      if (ham != null) {
        for (final k in jsonDecode(ham) as List) {
          _birlestir(Map<String, Object>.from(k as Map));
        }
      }
      sistem = await _kanal.invokeMethod<String>('sistem') ?? sistem;
      final l = await _kanal.invokeListMethod<Map<Object?, Object?>>(
        'kapanislar',
      );
      await kapanislariEkle(l ?? const []);
    } on Object {
      // Kanal yoksa (eski kurulum, başka sistem) yalnız Dart hataları yazılır.
    }
    if (_sira.isNotEmpty) _planla();
  }

  /// Çökme, donma ve bellek kapanışları; her biri bir kez yazılır.
  @visibleForTesting
  Future<void> kapanislariEkle(List<Map<Object?, Object?>> liste) async {
    final p = await SharedPreferences.getInstance();
    final son = p.getInt(_sonKapanis) ?? 0;
    var enYeni = son;
    for (final k in liste) {
      final zaman = (k['zaman'] as num?)?.toInt() ?? 0;
      if (zaman <= son) continue;
      if (zaman > enYeni) enYeni = zaman;
      _birlestir(_kayit('kapanış: ${k['neden']}', '', '${k['yer'] ?? ''}'));
    }
    if (enYeni == son) return;
    await p.setInt(_sonKapanis, enYeni);
    await _sakla();
  }

  void ekle(Object hata, StackTrace? iz) {
    if (_onemsiz(hata)) return;
    final yeni = _birlestir(
      _kayit('${hata.runtimeType}', mesajiAyikla(hata), iziAyikla(iz)),
    );
    // Her karede yinelenen hata telefonu yormasın: kayıt yalnız yeni hatada
    // ve gönderirken yazılır.
    if (yeni) unawaited(_sakla());
    _planla();
  }

  Map<String, Object> _kayit(String tur, String mesaj, String yer) => {
    'tur': _kisalt(tur, 80),
    'mesaj': _kisalt(mesaj, 200),
    'yer': _kisalt(yer, 1500),
    'surum': surum,
    'sistem': sistem,
    'adet': 1,
  };

  static String _kisalt(String s, int n) =>
      s.length <= n ? s : s.substring(0, n);

  /// Yeni bir hataysa true; aynısı sıradaysa yalnız sayısı artar.
  bool _birlestir(Map<String, Object> k) {
    for (final e in _sira) {
      if (e['tur'] == k['tur'] &&
          e['mesaj'] == k['mesaj'] &&
          e['yer'] == k['yer'] &&
          e['surum'] == k['surum']) {
        final toplam = (e['adet']! as int) + (k['adet']! as int);
        e['adet'] = toplam > 99999 ? 99999 : toplam;
        return false;
      }
    }
    if (_sira.length >= enCok) return false;
    _sira.add(k);
    return true;
  }

  static bool _onemsiz(Object h) =>
      h is SocketException ||
      h is HttpException ||
      h is TlsException ||
      h is TimeoutException ||
      h is http.ClientException ||
      h is NetworkImageLoadException ||
      h is SunucuHatasi;

  /// Hatanın metni, içinde kişisel bilgi kalmayacak biçimde.
  ///
  /// Yalnız kod hatalarının (Error) ilk satırı alınır; adres, e-posta ve
  /// bütün sayılar silinir. Değer taşıyanların (ArgumentError) ve bütün
  /// Exception'ların metni hiç alınmaz.
  static String mesajiAyikla(Object h) {
    if (h is PlatformException) return _temiz(h.code);
    if (h is ArgumentError) return _temiz(h.name?.toString() ?? '');
    if (h is NoSuchMethodError) {
      // Metnin devamında nesnelerin değerleri yazabilir.
      return _temiz(
        RegExp(r"The (method|getter|setter) '[^']*'").stringMatch('$h') ?? '',
      );
    }
    if (h is! Error) return '';
    return _temiz('$h');
  }

  static String _temiz(String s) => s
      .split('\n')
      .first
      .replaceAll(RegExp(r'\w+://\S+'), '<adres>')
      .replaceAll(RegExp(r'\S+@\S+'), '<e-posta>')
      .replaceAll(RegExp(r'\d+(?:[.,]\d+)*'), '#')
      .trim();

  /// Yığının ilk 10 satırı: yalnız işlev ve kod dosyası adları.
  static String iziAyikla(StackTrace? iz) {
    if (iz == null) return '';
    final satirlar = <String>[];
    for (final s in '$iz'.split('\n')) {
      final m = RegExp(r'^#\d+\s+(.*)$').firstMatch(s.trim());
      if (m == null) continue;
      satirlar.add(m[1]!);
      if (satirlar.length == 10) break;
    }
    return satirlar.join('\n');
  }

  void _planla() {
    _zamanlayici ??= Timer(bekleme, () {
      _zamanlayici = null;
      unawaited(simdiGonder());
    });
  }

  Future<void> simdiGonder() async {
    if (_gonderiliyor || _sira.isEmpty) return;
    _gonderiliyor = true;
    final gidenler = [for (final k in _sira) Map.of(k)];
    try {
      await gonder(gidenler);
      // Gönderirken yinelenen hatanın yeni sayısı sırada kalır.
      for (final g in gidenler) {
        for (final e in List.of(_sira)) {
          if (e['tur'] != g['tur'] ||
              e['mesaj'] != g['mesaj'] ||
              e['yer'] != g['yer'] ||
              e['surum'] != g['surum']) {
            continue;
          }
          final kalan = (e['adet']! as int) - (g['adet']! as int);
          kalan > 0 ? e['adet'] = kalan : _sira.remove(e);
        }
      }
    } on SunucuHatasi catch (h) {
      // Sunucunun almadığı kayıt sırayı kilitlemesin.
      if (h.durum >= 400 && h.durum < 500 && h.durum != 401) _sira.clear();
    } on Object {
      // İnternet yok; sonraki açılışta yeniden denenir.
    } finally {
      _gonderiliyor = false;
    }
    await _sakla();
  }

  /// "Verilerimi sil": gönderilmeyi bekleyenler atılır.
  Future<void> temizle() async {
    _zamanlayici?.cancel();
    _zamanlayici = null;
    _sira.clear();
    await _sakla();
  }

  Future<void> _sakla() async {
    try {
      final p = await SharedPreferences.getInstance();
      if (_sira.isEmpty) {
        await p.remove(_anahtar);
      } else {
        await p.setString(_anahtar, jsonEncode(_sira));
      }
    } on Object {
      // Kaydı saklayamamak uygulamayı durdurmasın.
    }
  }
}

/// Aynı hatanın toplamı; yalnız yönetici görür.
class HataOzeti {
  const HataOzeti({
    required this.tur,
    this.mesaj = '',
    this.yer = '',
    this.surum = '',
    this.sistem = '',
    this.adet = 1,
    this.son = '',
  });

  factory HataOzeti.jsondan(Map<String, dynamic> j) => HataOzeti(
    tur: '${j['tur']}',
    mesaj: '${j['mesaj'] ?? ''}',
    yer: '${j['yer'] ?? ''}',
    surum: '${j['surum'] ?? ''}',
    sistem: '${j['sistem'] ?? ''}',
    adet: (j['adet'] as num?)?.toInt() ?? 1,
    son: '${j['son'] ?? ''}',
  );

  final String tur;
  final String mesaj;
  final String yer;
  final String surum;
  final String sistem;
  final int adet;
  final String son;

  String get yazi => [
    '$adet× $tur${mesaj.isEmpty ? '' : ': $mesaj'}',
    [surum, sistem, son].where((x) => x.isNotEmpty).join(' · '),
    if (yer.isNotEmpty) yer,
  ].join('\n');
}
