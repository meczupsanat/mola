import 'package:flutter/foundation.dart';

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

  /// Bir değerlendirme gönderilince artar; puan rozetleri yeniden sorar.
  final degisti = ValueNotifier<int>(0);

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

  (DateTime, Future<Map<String, PuanGidisi>?>)? _tumu;

  /// "Verilerimi sil"den sonra: silinen hesabın değerlendirmeleri
  /// önbellekte kalmasın.
  void temizle() {
    _ozetler.clear();
    _tumu = null;
  }

  /// Bütün yerlerin puan gidişi; saatte bir yenilenir. Sorulamazsa (ör.
  /// internet yok) null: eldeki puanlar ve askılar silinmez.
  Future<Map<String, PuanGidisi>?> tumGidisler() {
    final simdi = _saat();
    final son = _tumu;
    if (son != null && simdi.difference(son.$1) < const Duration(hours: 1)) {
      return son.$2;
    }
    final f = sunucu
        .degerlendirmeOzetleri()
        .then<Map<String, PuanGidisi>?>((j) {
          final m = <String, PuanGidisi>{};
          for (final e in j.entries) {
            final g = PuanGidisi.jsondan(e.value);
            if (g != null) m[e.key] = g;
          }
          return m;
        })
        .catchError((Object _) {
          _tumu = null;
          return null;
        });
    _tumu = (simdi, f);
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
      _tumu = null;
      degisti.value++;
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

/// Bütün yerlerin ziyaretçi puan gidişi: harita sıralaması ve işletmelerin
/// askıya alınması buradan okunur.
final puanGidisleri = ValueNotifier<Map<String, PuanGidisi>>(const {});

/// Gidişleri sunucudan yeniler; depo saatte bir sorar, arada önbellekten.
Future<void> puanGidisleriniYenile([DegerlendirmeDeposu? depo]) async {
  final d = depo ?? degerlendirmeDeposu;
  if (d == null) return;
  final yeni = await d.tumGidisler();
  if (yeni == null) return;
  // Yalnız puan değil kişi sayısı ve askı da karşılaştırılır: 9. kişiden
  // 10. kişiye geçince askı eşiği aşılabilir.
  String ozet(PuanGidisi g) =>
      '${g.puan}|${g.kisi}|${g.son30}|${g.son30Kisi}|${g.onceki}|'
      '${g.oncekiKisi}|${g.askiKisi}|${g.askiPuan}';
  if (!mapEquals(
    yeni.map((k, v) => MapEntry(k, ozet(v))),
    puanGidisleri.value.map((k, v) => MapEntry(k, ozet(v))),
  )) {
    puanGidisleri.value = yeni;
  }
}
