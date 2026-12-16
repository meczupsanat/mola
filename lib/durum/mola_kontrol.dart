import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../servis/mola_sayaci.dart';

/// 45 dakikalık mola sayacını saniye saniye yürütür; harita ve mekân içi
/// mod aynı sayacı izler.
class MolaKontrol extends ChangeNotifier {
  MolaKontrol({DateTime Function()? saat, Duration? sure})
    : sayac = MolaSayaci(saat: saat, sure: sure ?? const Duration(minutes: 45));

  final MolaSayaci sayac;
  Timer? _saniye;
  String? _mekanAdi;
  bool _bitisDuyuruldu = false;

  bool get calisiyor => sayac.calisiyor;
  bool get bitti => sayac.bitti;
  String get kalanYazisi => sayac.kalanYazisi;

  /// Molanın verildiği yer; elle başlatıldıysa boş.
  String? get mekanAdi => _mekanAdi;

  /// 0 ile 1 arası: dairesel göstergenin dolu kısmı (kalan süre).
  double get kalanOrani =>
      (sayac.kalan.inMilliseconds / sayac.sure.inMilliseconds).clamp(0.0, 1.0);

  /// Süre dolduğunda yalnız bir kez doğru döner (titreşim ve mesaj için).
  bool bitisiAl() {
    if (bitti && !_bitisDuyuruldu) {
      _bitisDuyuruldu = true;
      return true;
    }
    return false;
  }

  void baslat({String? mekanAdi}) {
    if (bitti) sifirla();
    if (mekanAdi != null) _mekanAdi = mekanAdi;
    sayac.baslat();
    _saniye ??= Timer.periodic(const Duration(seconds: 1), (_) => _tik());
    notifyListeners();
  }

  void duraklat() {
    sayac.duraklat();
    _durdurZamanlayici();
    notifyListeners();
  }

  void sifirla() {
    sayac.sifirla();
    _durdurZamanlayici();
    _mekanAdi = null;
    _bitisDuyuruldu = false;
    notifyListeners();
  }

  void degistir() => calisiyor ? duraklat() : baslat();

  /// Süre dolunca "15 dk daha": sayaç kaldığı yerden sürer.
  void uzat([Duration ek = const Duration(minutes: 15)]) {
    sayac.uzat(ek);
    _bitisDuyuruldu = false;
    sayac.baslat();
    _saniye ??= Timer.periodic(const Duration(seconds: 1), (_) => _tik());
    notifyListeners();
  }

  void _tik() {
    if (sayac.bitti) {
      sayac.duraklat();
      _durdurZamanlayici();
    }
    notifyListeners();
  }

  void _durdurZamanlayici() {
    _saniye?.cancel();
    _saniye = null;
  }

  @override
  void dispose() {
    _durdurZamanlayici();
    super.dispose();
  }
}
