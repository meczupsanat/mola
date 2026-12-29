import '../durum/okuma_hizi.dart';

import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import 'ses_kontrol.dart';
import 'seslendirici.dart';
import '../dil.dart';

/// Buluttaki mp3 kaydını indirmeden, akışla çalar.
class AkisSesKontrol extends SesKontrol {
  AkisSesKontrol({required String url, required String metin})
    // ignore: prefer_initializing_formals
    : _url = url,
      super(metin) {
    _abonelikler.addAll([
      _calar.positionStream.listen(
        (k) => guncelle(konum: k, okunanParca: oranlaParca(k, sure)),
      ),
      _calar.durationStream.listen((s) {
        if (s != null) guncelle(sure: s);
      }),
      _calar.playerStateStream.listen((d) {
        if (d.processingState == ProcessingState.completed) {
          guncelle(durum: SesDurumu.bitti);
        } else if (d.playing) {
          guncelle(durum: SesDurumu.caliyor);
        } else if (durum == SesDurumu.caliyor) {
          guncelle(durum: SesDurumu.duraklatildi);
        }
      }),
    ]);
    _yuklendi = _yukle();
  }

  final String _url;

  Future<void> _yukle() =>
      _calar.setUrl(_url).then((_) {}).catchError((Object _) {
        guncelle(durum: SesDurumu.hata);
      });

  @override
  Future<void> yenidenDene() async {
    guncelle(durum: SesDurumu.hazir);
    _yuklendi = _yukle();
    await oynat();
  }

  final _calar = AudioPlayer();
  final _abonelikler = <StreamSubscription<Object?>>[];
  late Future<void> _yuklendi;

  @override
  bool get ileriGeriVar => true;

  @override
  String get kaynakYazisi => ceviri.sesKaydi;

  @override
  Future<void> oynat() async {
    if (!await acilisiCal()) return;
    await _yuklendi;
    if (durum == SesDurumu.hata) return;
    if (durum == SesDurumu.bitti) await _calar.seek(Duration.zero);
    unawaited(_calar.play());
  }

  @override
  Future<void> duraklat() => _calar.pause();

  @override
  Future<void> atla(Duration fark) async {
    var hedef = konum + fark;
    if (hedef.isNegative) hedef = Duration.zero;
    final s = sure;
    if (s != null && hedef > s) hedef = s;
    await _calar.seek(hedef);
  }

  /// Kayıtta cümle zamanları yok; cümlenin metindeki yerine göre atlar.
  @override
  Future<void> cumledenBasla(int sira) async {
    await _yuklendi;
    final s = sure;
    if (durum == SesDurumu.hata || s == null || parcalar.isEmpty) return;
    final oran = sira.clamp(0, parcalar.length - 1) / parcalar.length;
    await _calar.seek(s * oran);
    unawaited(_calar.play());
  }

  @override
  void dispose() {
    for (final a in _abonelikler) {
      a.cancel();
    }
    _calar.dispose();
    super.dispose();
  }
}

/// Kaydı olmayan yerde hikâyeyi cihazın Türkçe sesiyle okur.
///
/// Durdurulunca okunan cümleden yeniden başlar.
class CihazSesiKontrol extends SesKontrol {
  CihazSesiKontrol({required String metin}) : super(metin) {
    // Telefonun ses motoru ve olay bildirimleri tektir; yol tarifi
    // konuşurken gelen bildirimler bu hikâyeye işlenmez.
    _tts
      ..setStartHandler(() {
        if (_calan) guncelle(durum: SesDurumu.caliyor);
      })
      ..setProgressHandler((_, baslangic, _, _) {
        if (_calan) {
          guncelle(okunanParca: _parcaBul(_basladigiKarakter + baslangic));
        }
      })
      ..setCompletionHandler(() {
        if (!_calan) return;
        // Hikâye parça parça okunur; sıradaki parça varsa sürer.
        if (_parcaSonu < parcalar.length) {
          final sonraki = _parcaSonu;
          guncelle(okunanParca: sonraki);
          unawaited(_oku(sonraki));
          return;
        }
        _calan = false;
        if (identical(etkin, this)) etkin = null;
        guncelle(durum: SesDurumu.bitti, okunanParca: 0);
      })
      ..setErrorHandler((_) {
        if (!_calan) return;
        _calan = false;
        guncelle(durum: SesDurumu.hata);
      });
  }

  /// Şu an okunan hikâye; yol tarifi konuşmadan önce durdurulur.
  static CihazSesiKontrol? etkin;

  final _tts = FlutterTts();
  int _basladigiKarakter = 0;
  int _parcaSonu = 0;
  bool _calan = false;

  /// Bir seferde okunan en uzun metin: Android 4.000 karakterden uzununu
  /// okumaz; tarayıcı uzun cümlede yarıda susar, orada cümle cümle okunur.
  static const _enUzun = 3500;

  int _parcaBul(int karakter) {
    var toplam = 0;
    for (var i = 0; i < parcalar.length; i++) {
      toplam += parcalar[i].length + 1;
      if (karakter < toplam) return i;
    }
    return parcalar.length - 1;
  }

  @override
  bool get ileriGeriVar => false;

  @override
  String get kaynakYazisi => ceviri.cihazinSesiyleOkunuyorSesKaydiYakinda;

  @override
  Future<void> oynat() async {
    if (parcalar.isEmpty) return;
    if (!await acilisiCal()) return;
    final onceki = etkin;
    if (onceki != null && !identical(onceki, this)) await onceki.duraklat();
    final bas = durum == SesDurumu.bitti ? 0 : okunanParca;
    _calan = true;
    etkin = this;
    guncelle(durum: SesDurumu.caliyor, okunanParca: bas);
    await _oku(bas);
  }

  Future<void> _oku(int bas) async {
    _basladigiKarakter = parcalar
        .take(bas)
        .fold<int>(0, (t, p) => t + p.length + 1);
    var son = bas + 1;
    var uzunluk = parcalar[bas].length;
    while (!kIsWeb &&
        son < parcalar.length &&
        uzunluk + parcalar[son].length + 1 <= _enUzun) {
      uzunluk += parcalar[son].length + 1;
      son++;
    }
    _parcaSonu = son;
    final okunacak = parcalar.sublist(bas, son).join(' ');
    await _tts.setLanguage(sesDili(okunacak));
    await _tts.setSpeechRate(okumaHiziAyari.value.cihazOrani);
    await _tts.speak(okunacak);
  }

  @override
  Future<void> duraklat() async {
    if (!_calan) return;
    _calan = false;
    if (identical(etkin, this)) etkin = null;
    await _tts.stop();
    guncelle(durum: SesDurumu.duraklatildi);
  }

  @override
  void dispose() {
    final caliyordu = _calan;
    _calan = false;
    if (identical(etkin, this)) etkin = null;
    if (caliyordu) _tts.stop();
    super.dispose();
  }
}

/// Mekânın kaydı varsa akış, yoksa cihaz sesi.
SesKontrol sesKontrolKur({
  required String? sesUrl,
  required String metin,
  Future<void> Function()? acilis,
  Future<void> Function()? acilisiKes,
}) =>
    (sesUrl == null
          ? CihazSesiKontrol(metin: metin)
          : AkisSesKontrol(url: sesUrl, metin: metin))
      ..acilis = acilis
      ..acilisiKes = acilisiKes;
