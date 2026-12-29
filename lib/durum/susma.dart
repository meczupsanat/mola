import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:shared_preferences/shared_preferences.dart';

/// Bildirimin arka plan işinin susma bitişini açık uygulamaya ilettiği kapı.
const susmaKapisi = 'mola.susma';

/// Öneri bildirimindeki "1 saat sus" düğmesinin yükü.
const susBirSaatYuku = 'sus-1-saat';

/// Öneri bildirimindeki "Bugün sus" düğmesinin yükü.
const susBugunYuku = 'sus-bugun';

/// Gece hareketsizlik haberi gitmez: 22.00'den sabah 08.00'e kadar.
bool geceMi(DateTime t) => t.hour < 8 || t.hour >= 22;

/// Kullanıcının hareketsizlik haberlerini bir süre susturması.
///
/// Bildirim düğmesine uygulama arka plandayken de basılabildiği için bitiş
/// zamanı telefonda saklanır. Uygulama açıksa arka plan işi haberi
/// [susmaKapisi] üzerinden hemen yollar; uygulama yeniden açılınca kayıt
/// okunur.
class Susma {
  Susma({this.depo});

  final SusmaDeposu? depo;
  DateTime? _bitis;
  ReceivePort? _kapi;

  /// Arka plan işinin haberini dinlemeye başlar.
  void dinle() {
    if (kIsWeb || _kapi != null) return;
    final k = ReceivePort();
    IsolateNameServer.removePortNameMapping(susmaKapisi);
    if (!IsolateNameServer.registerPortWithName(k.sendPort, susmaKapisi)) {
      k.close();
      return;
    }
    _kapi = k;
    k.listen((m) {
      final b = m is String ? DateTime.tryParse(m) : null;
      if (b != null && (_bitis == null || b.isAfter(_bitis!))) {
        _bitis = b;
        // Bu işin kendi kaydı da güncel kalsın.
        depo?.yaz(b);
      }
    });
  }

  void birak() {
    if (kIsWeb) return;
    _kapi?.close();
    _kapi = null;
    IsolateNameServer.removePortNameMapping(susmaKapisi);
  }

  DateTime? get bitis => _bitis;

  bool susuyorMu(DateTime simdi) {
    final b = _bitis;
    return b != null && simdi.isBefore(b);
  }

  /// Bildirim düğmesinin yükünü uygular; tanınmayan yükte false döner.
  bool uygula(String yuk, DateTime simdi) {
    final b = susmaBitisi(yuk, simdi);
    if (b == null) return false;
    _bitis = b;
    depo?.yaz(b);
    return true;
  }

  /// Arka planda basılan düğmenin kaydını okur.
  Future<void> yenile() async {
    final b = await depo?.oku();
    if (b != null && (_bitis == null || b.isAfter(_bitis!))) _bitis = b;
  }
}

/// [yuk] için susmanın biteceği an: 1 saat sonra ya da gece yarısı.
DateTime? susmaBitisi(String yuk, DateTime simdi) => switch (yuk) {
  susBirSaatYuku => simdi.add(const Duration(hours: 1)),
  susBugunYuku => DateTime(simdi.year, simdi.month, simdi.day + 1),
  _ => null,
};

abstract class SusmaDeposu {
  Future<DateTime?> oku();
  Future<void> yaz(DateTime bitis);
}

class CihazSusmaDeposu implements SusmaDeposu {
  static const anahtar = 'mola.susma.bitis';

  @override
  Future<DateTime?> oku() async {
    try {
      final t = await SharedPreferences.getInstance();
      final v = t.getString(anahtar);
      return v == null ? null : DateTime.tryParse(v);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> yaz(DateTime bitis) async {
    try {
      final t = await SharedPreferences.getInstance();
      await t.setString(anahtar, bitis.toIso8601String());
    } catch (_) {}
  }
}

class BellekSusmaDeposu implements SusmaDeposu {
  DateTime? veri;

  @override
  Future<DateTime?> oku() async => veri;

  @override
  Future<void> yaz(DateTime bitis) async => veri = bitis;
}
