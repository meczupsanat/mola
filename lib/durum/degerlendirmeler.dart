import '../model/ziyaretci_puani.dart';
import '../servis/sunucu.dart';

/// Değerlendirme gönderildi mi; olmadıysa neden.
enum DegerlendirmeSonucu { tamam, ziyaretGerekli, sinirDoldu, baglantiYok }

/// Yerlerin ziyaretçi değerlendirmelerini sunucudan alır ve gönderir.
/// Özetler 10 dakika saklanır; gönderince o yerin özeti yenilenir.
class DegerlendirmeDeposu {
  DegerlendirmeDeposu(
    this.sunucu, {
    DateTime Function()? saat,
    this.onbellekSuresi = const Duration(minutes: 10),
  }) : _saat = saat ?? DateTime.now;

  final Sunucu sunucu;
  final Duration onbellekSuresi;
  final DateTime Function() _saat;
  final Map<String, (DateTime, Future<DegerlendirmeOzeti?>)> _ozetler = {};

  /// Yerin özeti; sorulamazsa null.
  Future<DegerlendirmeOzeti?> ozet(String mekanId) {
    final simdi = _saat();
    final son = _ozetler[mekanId];
    if (son != null && simdi.difference(son.$1) < onbellekSuresi) {
      return son.$2;
    }
    final f = sunucu
        .degerlendirmeOzeti(mekanId)
        .then<DegerlendirmeOzeti?>(DegerlendirmeOzeti.jsondan)
        .catchError((Object _) {
          _ozetler.remove(mekanId);
          return null;
        });
    _ozetler[mekanId] = (simdi, f);
    return f;
  }

  /// Değerlendirmeyi gönderir. puanlar: başlık -> 1..4 (0 siler).
  Future<DegerlendirmeSonucu> gonder(
    String mekanId,
    Map<DegerlendirmeBasligi, int> puanlar,
  ) async {
    try {
      await sunucu.degerlendir(mekanId, {
        for (final e in puanlar.entries) e.key.name: e.value,
      });
      _ozetler.remove(mekanId);
      return DegerlendirmeSonucu.tamam;
    } on SunucuHatasi catch (h) {
      if (h.mesaj.contains('ziyaret')) {
        return DegerlendirmeSonucu.ziyaretGerekli;
      }
      if (h.mesaj.contains('sınır')) return DegerlendirmeSonucu.sinirDoldu;
      return DegerlendirmeSonucu.baglantiYok;
    } catch (_) {
      return DegerlendirmeSonucu.baglantiYok;
    }
  }
}

/// Uygulamanın deposu; sunucu yoksa null.
DegerlendirmeDeposu? degerlendirmeDeposu;
