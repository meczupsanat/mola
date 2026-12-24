import '../model/paylasilan_rota.dart';

/// Şehir sayfasından alınan gezgin rotası. Rotanın yarısı gezilince
/// sunucuya bir kez "yürüdüm" denir; paylaşan 10 puan alır.
class PaylasilanRotaTakibi {
  String? _id;
  List<String> _duraklar = const [];
  bool _bildirildi = false;

  String? get id => _id;

  void al(PaylasilanRota rota) {
    _id = rota.id;
    _duraklar = List.unmodifiable(rota.duraklar);
    _bildirildi = false;
  }

  /// Uğrama değişince çağrılır; yarı gezildiyse [bildir] bir kez çalışır.
  Future<void> kontrolEt(
    bool Function(String) ugradiMi,
    Future<void> Function(String id) bildir,
  ) async {
    final id = _id;
    if (id == null || _bildirildi) return;
    if (!rotaYurunduMu(_duraklar, ugradiMi)) return;
    _bildirildi = true;
    try {
      await bildir(id);
    } catch (_) {
      _bildirildi = false;
    }
  }
}

/// Uygulama boyunca tek takip.
final paylasilanRotaTakibi = PaylasilanRotaTakibi();
