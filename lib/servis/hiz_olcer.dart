import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../dil.dart';

/// Haritanın telefonda gerçekten kaç kare çizdiğini ölçer.
///
/// 3B harita derleme makinesinde görülemiyor; "kasıyor" sözünün nedeni
/// tahminle aranıyordu. Deneme notlarım sayfasından açılınca haritanın
/// üstünde küçük bir yazı durur: kare sayısı, bir karenin süresi ve
/// haritanın ekrana bağlanma biçimi (Müslüm, 1 Ocak 2027).
class HizOlcer extends ChangeNotifier {
  bool get acik => _acik;
  bool _acik = false;

  /// Harita 1: Android 14 katmanı, 2: doku.
  int baglama = 0;

  int? kare;
  int? enAz;
  int? sureMs;

  int? _bas;
  int? _son;
  var _sayi = 0;
  var _toplam = 0;

  void degistir() {
    _acik = !_acik;
    kare = enAz = sureMs = null;
    _sifirla();
    notifyListeners();
  }

  void _sifirla() {
    _bas = _son = null;
    _sayi = _toplam = 0;
  }

  /// Bir kare bitti; zamanlar mikrosaniyedir. Yalnız harita hareket
  /// ederken sayılır: duran harita kare çizmez, ara verilince baştan
  /// başlanır.
  void kareBitti(int bas, int bit) {
    if (!_acik) return;
    final son = _son;
    if (son != null && bit - son > 400000) _sifirla();
    _son = bit;
    final b = _bas ??= bit;
    _sayi++;
    _toplam += bit - bas;
    final gecen = bit - b;
    if (gecen < 1000000) return;
    final k = ((_sayi - 1) * 1000000 / gecen).round();
    kare = k;
    enAz = math.min(enAz ?? k, k);
    sureMs = (_toplam / _sayi / 1000).round();
    _bas = bit;
    _sayi = 1;
    _toplam = bit - bas;
    notifyListeners();
  }

  String get yazi => kare == null
      ? ceviri.haritayiKaydirHizOlculsun
      : ceviri.m0KareSaniyeEnAz1M2Ms(kare!, enAz!, sureMs!, baglama);
}

/// Uygulamanın tek ölçeri.
final hizOlcer = HizOlcer();
