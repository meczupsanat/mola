import 'dart:async';

import 'package:flutter/foundation.dart';

import '../model/anlik_not.dart';
import '../servis/sunucu.dart';

/// Ana ekran için Şehrin nabzı: bulunulan şehrin anlık notlarını birkaç
/// dakikada bir okur. Son yarım saatte not varsa küre atar; en yeni üç not
/// haritada birkaç saniye balon olarak görünür, sonra solar.
class SehrinNabzi extends ChangeNotifier {
  SehrinNabzi({
    required this.sunucu,
    DateTime Function()? saat,
    this.yenilemeAraligi = const Duration(minutes: 2),
    this.balonSuresi = const Duration(seconds: 10),
  }) : _saat = saat ?? DateTime.now;

  final Sunucu sunucu;
  final DateTime Function() _saat;
  final Duration yenilemeAraligi;

  /// Not bu kadar yeniyse "canlı" sayılır.
  static const canliSure = Duration(minutes: 30);

  /// Balon ilk görüldükten sonra bu kadar kalır.
  final Duration balonSuresi;

  static const enFazlaBalon = 3;

  String? _sehir;
  List<AnlikNot> _notlar = const [];
  final Set<int> _gorulen = {};
  final Set<int> _solan = {};
  int? _acik;
  Timer? _yenileme;
  final List<Timer> _solmalar = [];
  bool _kapandi = false;

  String? get sehir => _sehir;
  List<AnlikNot> get notlar => _notlar;
  int? get acikNot => _acik;

  bool _yeni(AnlikNot n) => !n.soldu && _saat().difference(n.zaman) < canliSure;

  /// Son yarım saatte bu şehirde not var mı.
  bool get canli => _notlar.any(_yeni);

  /// Haritada şu an görünecek balonlar: açılmış olan hep, ötekiler ilk
  /// görüldükten sonra [balonSuresi] boyunca.
  List<AnlikNot> get balonlar {
    return [
      for (final n in _notlar)
        if (n.id == _acik || (_yeni(n) && !_solan.contains(n.id))) n,
    ].take(enFazlaBalon).toList();
  }

  AnlikNot? get acik {
    for (final n in _notlar) {
      if (n.id == _acik) return n;
    }
    return null;
  }

  /// Bulunulan şehir değişince notlar yeniden okunur.
  void sehriSec(String id) {
    if (_sehir == id) return;
    _sehir = id;
    _notlar = const [];
    _acik = null;
    _yenileme?.cancel();
    _yenileme = Timer.periodic(yenilemeAraligi, (_) => yenile());
    unawaited(yenile());
  }

  Future<void> yenile() async {
    final s = _sehir;
    if (s == null) return;
    try {
      final l = await sunucu.anlikNotlar(s);
      if (_kapandi || s != _sehir) return;
      final yeniler = [
        for (final n in l)
          if (_gorulen.add(n.id)) n.id,
      ];
      _notlar = l;
      notifyListeners();
      if (yeniler.isNotEmpty) {
        // İlk görülen notlar birkaç saniye balon olarak kalır, sonra solar.
        _solmalar.add(
          Timer(balonSuresi, () {
            if (_kapandi) return;
            _solan.addAll(yeniler);
            notifyListeners();
          }),
        );
      }
    } catch (_) {
      // İnternet yoksa küre sakin kalır.
    }
  }

  /// Balona dokununca açılır (büyür), yeniden dokununca kapanır.
  void ac(int id) {
    _acik = _acik == id ? null : id;
    notifyListeners();
  }

  void kapat() {
    if (_acik == null) return;
    _acik = null;
    notifyListeners();
  }

  /// Teşekkür ya da "Doğru değil" sonrası notun yeni hâli.
  void guncelle(AnlikNot yeni) {
    _notlar = [for (final n in _notlar) n.id == yeni.id ? yeni : n];
    notifyListeners();
  }

  @override
  void dispose() {
    _kapandi = true;
    _yenileme?.cancel();
    for (final t in _solmalar) {
      t.cancel();
    }
    super.dispose();
  }
}
