import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/mekan.dart';
import '../veri/pilot_bolgeler.dart';
import 'mesafe.dart';
import 'ses_kontrol.dart';

/// Hikâye dinlenirken arkada çok kısık çalan şehir müziği.
///
/// Müzikler MOLA için üretildi (tool/ses/muzik_uret.py): İstanbul Hicaz,
/// Gaziantep Kürdi, Mersin Rast dizisinden sakin birer parça. Telifsiz.
/// Yalnız kullanıcı "Dinle"ye basıp anlatım çalarken çalar; kendiliğinden
/// hiç çalmaz.
const double arkaMuzikSesi = 0.12;

/// Yerin şehrine göre müzik; pilot şehirlerin dışında boş.
String? sehirMuzigi(Mekan m) {
  var enYakin = pilotBolgeler.first;
  var enAz = double.infinity;
  for (final b in pilotBolgeler) {
    final d = metreArasi(b.merkez, m.konum);
    if (d < enAz) {
      enAz = d;
      enYakin = b;
    }
  }
  if (!enYakin.iceriyorMu(m.konum) && enAz > 60000) return null;
  return 'assets/muzik/${enYakin.id}.mp3';
}

/// "Hikâyede müzik" ayarı; açık başlar, telefonda saklanır.
class MuzikAyari extends ValueNotifier<bool> {
  MuzikAyari() : super(true);

  static const _anahtar = 'mola.arka_muzik';

  Future<void> yukle() async {
    try {
      final p = await SharedPreferences.getInstance();
      value = p.getBool(_anahtar) ?? true;
    } catch (_) {}
  }

  Future<void> sec(bool acik) async {
    value = acik;
    try {
      await (await SharedPreferences.getInstance()).setBool(_anahtar, acik);
    } catch (_) {}
  }
}

final muzikAyari = MuzikAyari();

/// Müziği çalan taraf; testte sahtesi verilir.
abstract class MuzikCalar {
  Future<void> baslat(String asset);
  Future<void> duraklat();
  Future<void> durdur();
}

class GercekMuzikCalar implements MuzikCalar {
  AudioPlayer? _calar;
  String? _asset;

  @override
  Future<void> baslat(String asset) async {
    try {
      // Müzik telefonun ses odağını almaz; anlatımın sesi kesilmesin.
      final c = _calar ??= AudioPlayer(handleAudioSessionActivation: false);
      if (_asset != asset) {
        _asset = asset;
        await c.setAsset(asset);
        await c.setLoopMode(LoopMode.one);
        await c.setVolume(arkaMuzikSesi);
      }
      unawaited(c.play());
    } catch (_) {
      // Müzik çalınamazsa anlatım yine sürer.
    }
  }

  @override
  Future<void> duraklat() async {
    try {
      await _calar?.pause();
    } catch (_) {}
  }

  @override
  Future<void> durdur() async {
    final c = _calar;
    _calar = null;
    _asset = null;
    try {
      await c?.dispose();
    } catch (_) {}
  }
}

/// Anlatımın durumuna göre müziği açar, duraklatır, kapatır.
class ArkaMuzik {
  ArkaMuzik({MuzikCalar? calar, ValueListenable<bool>? ayar})
    : _calar = calar ?? GercekMuzikCalar(),
      _ayar = ayar ?? muzikAyari {
    // Menüden müzik açılıp kapanınca çalan anlatım hemen uyar.
    _ayar.addListener(_ayarDegisti);
  }

  final MuzikCalar _calar;
  final ValueListenable<bool> _ayar;
  SesDurumu? _sonDurum;
  Mekan? _sonMekan;

  void _ayarDegisti() {
    final d = _sonDurum, m = _sonMekan;
    if (d == null || m == null) return;
    durumDegisti(d, m);
  }

  bool _caliyor = false;

  void durumDegisti(SesDurumu d, Mekan m) {
    _sonDurum = d;
    _sonMekan = m;
    final asset = sehirMuzigi(m);
    if (d == SesDurumu.caliyor && _ayar.value && asset != null) {
      _caliyor = true;
      unawaited(_calar.baslat(asset));
    } else if (_caliyor) {
      _caliyor = false;
      unawaited(
        d == SesDurumu.duraklatildi ? _calar.duraklat() : _calar.durdur(),
      );
    }
  }

  void kapat() {
    _sonDurum = null;
    _sonMekan = null;
    _caliyor = false;
    unawaited(_calar.durdur());
  }
}
