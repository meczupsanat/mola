import 'package:material_ui/material_ui.dart';

/// Rotam'daki yerlerin sırayla gezilmesi: duraklar ve sıradaki durak.
///
/// Harita ekranından ayrıldı (19 Aralık 2026). Yerler kimlikleriyle tutulur;
/// yerin kendisini ekran bulur.
class RotamYuruyusu extends ChangeNotifier {
  List<String>? _duraklar;
  int _sira = 0;

  /// Yürüyüş sürüyor mu.
  bool get suruyor => _duraklar != null;

  /// Bütün durakların kimlikleri; yürüyüş yoksa boş.
  List<String> get duraklar => _duraklar ?? const [];

  /// Şu anki durağın sırası (0'dan).
  int get sira => _sira;

  /// Sıradaki ve sonraki durakların kimlikleri.
  List<String> get kalanlar =>
      _duraklar == null ? const [] : _duraklar!.skip(_sira).toList();

  bool iceriyorMu(String id) => _duraklar?.contains(id) ?? false;

  void basla(List<String> idler) {
    if (idler.isEmpty) return;
    _duraklar = List.unmodifiable(idler);
    _sira = 0;
    notifyListeners();
  }

  /// [id]'li durağa geçer.
  void duragaGec(String id) {
    final d = _duraklar;
    if (d == null) return;
    final i = d.indexOf(id);
    if (i < 0) return;
    _sira = i;
    notifyListeners();
  }

  void bitir() {
    if (_duraklar == null && _sira == 0) return;
    _duraklar = null;
    _sira = 0;
    notifyListeners();
  }
}
