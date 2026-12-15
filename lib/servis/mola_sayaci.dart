/// V1'deki 45 dakikalık mola sayacı.
///
/// Saat dışarıdan verilir; böylece testte zaman elle ilerletilebilir.
class MolaSayaci {
  MolaSayaci({
    this.sure = const Duration(minutes: 45),
    DateTime Function()? saat,
  }) : _saat = saat ?? DateTime.now;

  final Duration sure;
  final DateTime Function() _saat;
  DateTime? _baslangic;
  Duration _duraklatilmisGecen = Duration.zero;

  bool get calisiyor => _baslangic != null;

  void baslat() {
    _baslangic ??= _saat();
  }

  void duraklat() {
    final b = _baslangic;
    if (b == null) return;
    _duraklatilmisGecen += _saat().difference(b);
    _baslangic = null;
  }

  void sifirla() {
    _baslangic = null;
    _duraklatilmisGecen = Duration.zero;
  }

  Duration get gecen {
    final b = _baslangic;
    final simdiki = b == null ? Duration.zero : _saat().difference(b);
    return _duraklatilmisGecen + simdiki;
  }

  Duration get kalan {
    final k = sure - gecen;
    return k.isNegative ? Duration.zero : k;
  }

  bool get bitti => kalan == Duration.zero;

  /// "44:59" biçiminde.
  String get kalanYazisi {
    final k = kalan;
    final dk = k.inMinutes.toString().padLeft(2, '0');
    final sn = (k.inSeconds % 60).toString().padLeft(2, '0');
    return '$dk:$sn';
  }
}
