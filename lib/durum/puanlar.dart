import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';

/// Yürüdükçe ve keşfettikçe biriken MOLA puanı. İleride anlaşmalı mola
/// noktalarında hediye ve indirime dönüşecek; V1'de yalnız birikir.
class Puanlar extends ChangeNotifier {
  Puanlar({this.depo, DateTime Function()? saat})
    : _saat = saat ?? DateTime.now;

  final PuanDeposu? depo;
  final DateTime Function() _saat;

  /// 10 metre yürüyüş 1 puan.
  static const metreBasina = 10.0;
  static const ugramaPuani = 50;
  static const oneriPuani = 200;

  int _toplam = 0;
  double _metre = 0;
  double _artanMetre = 0;
  final List<PuanKaydi> _kayitlar = [];

  int get toplam => _toplam;

  /// Bugüne kadar puan getiren toplam yürüyüş.
  double get yuruyusMetresi => _metre;

  /// En yenisi başta, en fazla 30 kayıt.
  List<PuanKaydi> get kayitlar => List.unmodifiable(_kayitlar);

  /// Yürünen yol. Aynı günün yürüyüşü tek kayıtta toplanır.
  void yuruyus(double metre) {
    if (metre <= 0) return;
    _metre += metre;
    _artanMetre += metre;
    final kazanilan = (_artanMetre / metreBasina).floor();
    if (kazanilan == 0) return;
    _artanMetre -= kazanilan * metreBasina;
    final simdi = _saat();
    final ilk = _kayitlar.firstOrNull;
    if (ilk != null &&
        ilk.tur == PuanTuru.yuruyus &&
        ayniGun(ilk.zaman, simdi)) {
      _kayitlar[0] = PuanKaydi(
        tur: PuanTuru.yuruyus,
        aciklama: dil('Yürüyüş', 'Walk'),
        puan: ilk.puan + kazanilan,
        zaman: simdi,
      );
      _toplam += kazanilan;
      _degisti();
    } else {
      _ekle(PuanTuru.yuruyus, dil('Yürüyüş', 'Walk'), kazanilan);
    }
  }

  void ugrama(String yerAdi) => _ekle(PuanTuru.ugrama, yerAdi, ugramaPuani);

  /// Önerilen yeri gezip oturduğun yere dönünce.
  void oneriTamam(String yerAdi) => _ekle(
    PuanTuru.oneri,
    dil('Önerilen yürüyüş: $yerAdi', 'Suggested walk: $yerAdi'),
    oneriPuani,
  );

  void _ekle(PuanTuru tur, String aciklama, int puan) {
    _toplam += puan;
    _kayitlar.insert(
      0,
      PuanKaydi(tur: tur, aciklama: aciklama, puan: puan, zaman: _saat()),
    );
    if (_kayitlar.length > 30) _kayitlar.removeLast();
    _degisti();
  }

  void _degisti() {
    depo?.yaz(
      jsonEncode({
        'toplam': _toplam,
        'metre': _metre,
        'artan': _artanMetre,
        'kayitlar': [for (final k in _kayitlar) k.json],
      }),
    );
    notifyListeners();
  }

  Future<void> yukle() async {
    final ham = await depo?.oku();
    if (ham == null) return;
    try {
      final j = jsonDecode(ham) as Map<String, dynamic>;
      _toplam += (j['toplam'] as num?)?.toInt() ?? 0;
      _metre += (j['metre'] as num?)?.toDouble() ?? 0;
      _artanMetre += (j['artan'] as num?)?.toDouble() ?? 0;
      for (final k in (j['kayitlar'] as List?) ?? const []) {
        final kayit = PuanKaydi.jsondan(k as Map<String, dynamic>);
        if (kayit != null) _kayitlar.add(kayit);
      }
      _kayitlar.sort((a, b) => b.zaman.compareTo(a.zaman));
      notifyListeners();
    } catch (_) {
      // Bozuk kayıt puanları sıfırlamaz; yalnız okunamaz.
    }
  }
}

bool ayniGun(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

enum PuanTuru { yuruyus, ugrama, oneri }

class PuanKaydi {
  const PuanKaydi({
    required this.tur,
    required this.aciklama,
    required this.puan,
    required this.zaman,
  });

  final PuanTuru tur;
  final String aciklama;
  final int puan;
  final DateTime zaman;

  Map<String, Object> get json => {
    'tur': tur.name,
    'aciklama': aciklama,
    'puan': puan,
    'zaman': zaman.toIso8601String(),
  };

  static PuanKaydi? jsondan(Map<String, dynamic> j) {
    final tur = PuanTuru.values.where((t) => t.name == j['tur']).firstOrNull;
    final zaman = DateTime.tryParse('${j['zaman']}');
    if (tur == null || zaman == null) return null;
    return PuanKaydi(
      tur: tur,
      aciklama: '${j['aciklama']}',
      puan: (j['puan'] as num?)?.toInt() ?? 0,
      zaman: zaman,
    );
  }
}

abstract class PuanDeposu {
  Future<String?> oku();
  Future<void> yaz(String veri);
}

class CihazPuanDeposu implements PuanDeposu {
  static const _anahtar = 'mola.puanlar';

  @override
  Future<String?> oku() async =>
      (await SharedPreferences.getInstance()).getString(_anahtar);

  @override
  Future<void> yaz(String veri) async =>
      (await SharedPreferences.getInstance()).setString(_anahtar, veri);
}

class BellekPuanDeposu implements PuanDeposu {
  String? veri;

  @override
  Future<String?> oku() async => veri;

  @override
  Future<void> yaz(String v) async => veri = v;
}
