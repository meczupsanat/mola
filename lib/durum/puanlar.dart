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

  /// Kazanılan her puanın haberi; sunucuya eşitleme için.
  void Function(PuanOlayi olay)? olaylar;

  int _toplam = 0;
  double _metre = 0;
  double _artanMetre = 0;

  /// Yıllara göre yürüyüş (metre); "Yılın MOLA'sı" özeti için.
  final Map<int, double> _yilMetre = {};
  final List<PuanKaydi> _kayitlar = [];

  /// Bugünün yürüyüşü; gün değişince sıfırdan başlar.
  double _gunMetre = 0;
  String? _gun;

  /// Bugünün puanı ayrı tutulur: hareketli bir günde 30 kayıt sınırı
  /// sabah kazanılanı düşürmesin.
  int _gunPuan = 0;
  String? _puanGunu;

  /// Kalori tahmini için isteğe bağlı kilo; yalnız bu telefonda kalır.
  double? _kilo;
  double? get kilo => _kilo;

  void kiloAyarla(double? kilo) {
    _kilo = (kilo == null || kilo < 25 || kilo > 300) ? null : kilo;
    _degisti();
  }

  static String _gunu(DateTime t) => '${t.year}-${t.month}-${t.day}';

  /// Bugün yürünen yol (metre).
  double get bugunkuMetre => _gun == _gunu(_saat()) ? _gunMetre : 0;

  int get toplam => _toplam;

  /// Bugün kazanılan puan.
  int get bugunkuPuan => _puanGunu == _gunu(_saat()) ? _gunPuan : 0;

  /// Bugüne kadar puan getiren toplam yürüyüş.
  double get yuruyusMetresi => _metre;

  /// Bir yılda yürünen yol (metre).
  double yilinMetresi(int yil) => _yilMetre[yil] ?? 0;

  /// En yenisi başta, en fazla 30 kayıt.
  List<PuanKaydi> get kayitlar => List.unmodifiable(_kayitlar);

  /// Yürünen yol. Aynı günün yürüyüşü tek kayıtta toplanır.
  void yuruyus(double metre) {
    if (metre <= 0) return;
    final bugun = _gunu(_saat());
    if (_gun != bugun) {
      _gun = bugun;
      _gunMetre = 0;
    }
    _gunMetre += metre;
    _metre += metre;
    final yil = _saat().year;
    _yilMetre[yil] = (_yilMetre[yil] ?? 0) + metre;
    _artanMetre += metre;
    final kazanilan = (_artanMetre / metreBasina).floor();
    if (kazanilan == 0) {
      // Puan çıkmasa da bugünün yolu ve kalorisi güncellensin, kaybolmasın.
      _degisti();
      return;
    }
    _artanMetre -= kazanilan * metreBasina;
    final simdi = _saat();
    final ilk = _kayitlar.firstOrNull;
    if (ilk != null &&
        ilk.tur == PuanTuru.yuruyus &&
        ayniGun(ilk.zaman, simdi)) {
      olaylar?.call(
        PuanOlayi(PuanTuru.yuruyus, kazanilan, metre: kazanilan * metreBasina),
      );
      _kayitlar[0] = PuanKaydi(
        tur: PuanTuru.yuruyus,
        aciklama: '',
        puan: ilk.puan + kazanilan,
        zaman: simdi,
      );
      _toplam += kazanilan;
      _gunPuanEkle(kazanilan, simdi);
      _degisti();
    } else {
      _ekle(PuanTuru.yuruyus, '', kazanilan, metre: kazanilan * metreBasina);
    }
  }

  void _gunPuanEkle(int puan, DateTime simdi) {
    final bugun = _gunu(simdi);
    if (_puanGunu != bugun) {
      _puanGunu = bugun;
      _gunPuan = 0;
    }
    _gunPuan += puan;
  }

  /// Uğrama puanı her yer için bir kez verilir; işareti kaldırıp yeniden
  /// uğramak yeni puan getirmez.
  final Set<String> _odulluYerler = {};

  /// Şehir damga defterinde bir set tamamlanınca bir kez.
  static const damgaSetiPuani = 200;

  /// [anahtar] "gaziantep:hanlar" gibi; puan verildiyse true.
  bool damgaSeti(String anahtar, String setAdi) {
    if (!_odulluYerler.add('damga:$anahtar')) return false;
    _ekle(PuanTuru.damgaSeti, setAdi, damgaSetiPuani, mekanId: anahtar);
    return true;
  }

  /// Puan verildiyse true.
  bool ugrama(String yerAdi, {String? mekanId}) {
    if (mekanId != null && !_odulluYerler.add(mekanId)) return false;
    _ekle(PuanTuru.ugrama, yerAdi, ugramaPuani, mekanId: mekanId ?? yerAdi);
    return true;
  }

  /// Öneri haberinden sonra kalkıp yürüyünce (1. saatte 100, sonra 150).
  void kalkis(int puan) => _ekle(PuanTuru.kalkis, '', puan);

  /// Haberden sonraki 10 dakika içinde yola çıkınca.
  void hizliKalkis(int puan) => _ekle(PuanTuru.hizliKalkis, '', puan);

  /// Önerilen yeri seçip orada yeterince kalınca.
  void kesif(String yerAdi, int puan, {String? mekanId}) =>
      _ekle(PuanTuru.kesif, yerAdi, puan, mekanId: mekanId ?? yerAdi);

  void _ekle(
    PuanTuru tur,
    String aciklama,
    int puan, {
    String? mekanId,
    double? metre,
  }) {
    olaylar?.call(PuanOlayi(tur, puan, mekanId: mekanId, metre: metre));
    _toplam += puan;
    final simdi = _saat();
    _gunPuanEkle(puan, simdi);
    _kayitlar.insert(
      0,
      PuanKaydi(tur: tur, aciklama: aciklama, puan: puan, zaman: simdi),
    );
    if (_kayitlar.length > 30) _kayitlar.removeLast();
    _degisti();
  }

  /// "Verilerimi sil" sonrası: puanlar ve yürüyüş sayıları sıfırlanır.
  /// Kilo telefonda kalır; onu kullanıcı kendisi siler.
  void sifirla() {
    _toplam = 0;
    _metre = 0;
    _artanMetre = 0;
    _gunMetre = 0;
    _gun = null;
    _gunPuan = 0;
    _puanGunu = null;
    _yilMetre.clear();
    _odulluYerler.clear();
    _kayitlar.clear();
    _degisti();
  }

  /// Okuma bitmeden diske yazılmaz; yoksa eski puanlar yarım kayıtla
  /// ezilir. Okumadan önceki değişiklikler okuma bitince birlikte yazılır.
  bool _okundu = false;
  bool _okumadanDegisti = false;

  void _degisti() {
    if (depo != null && _yuklendi && !_okundu) {
      _okumadanDegisti = true;
      notifyListeners();
      return;
    }
    _yaz();
    notifyListeners();
  }

  void _yaz() {
    depo?.yaz(
      jsonEncode({
        'toplam': _toplam,
        'metre': _metre,
        'artan': _artanMetre,
        'gunMetre': _gunMetre,
        'yillar': {for (final e in _yilMetre.entries) '${e.key}': e.value},
        'gun': ?_gun,
        'kilo': ?_kilo,
        'odullu': _odulluYerler.toList(),
        'kayitlar': [for (final k in _kayitlar) k.json],
        'gunPuan': _gunPuan,
        'puanGunu': ?_puanGunu,
      }),
    );
  }

  bool _yuklendi = false;

  /// Kayıt bir kez okunur; ikinci çağrı puanları katlamaz.
  Future<void> yukle() async {
    if (_yuklendi) return;
    _yuklendi = true;
    try {
      await _oku();
    } finally {
      _okundu = true;
      if (_okumadanDegisti) _yaz();
      notifyListeners();
    }
  }

  Future<void> _oku() async {
    final ham = await depo?.oku();
    if (ham == null) return;
    try {
      final j = jsonDecode(ham) as Map<String, dynamic>;
      _toplam += (j['toplam'] as num?)?.toInt() ?? 0;
      final eskiMetre = (j['metre'] as num?)?.toDouble() ?? 0;
      _metre += eskiMetre;
      final yillar = j['yillar'];
      if (yillar is Map) {
        for (final e in yillar.entries) {
          final y = int.tryParse('${e.key}');
          if (y == null) continue;
          _yilMetre[y] =
              (_yilMetre[y] ?? 0) + ((e.value as num?)?.toDouble() ?? 0);
        }
      } else if (eskiMetre > 0) {
        // Yıllar tutulmadan önceki yürüyüş: deneme Aralık 2026'da başladı.
        _yilMetre[2026] = (_yilMetre[2026] ?? 0) + eskiMetre;
      }
      _artanMetre += (j['artan'] as num?)?.toDouble() ?? 0;
      final gun = j['gun'] as String?;
      if (gun != null && (_gun == null || _gun == gun)) {
        _gun = gun;
        _gunMetre += (j['gunMetre'] as num?)?.toDouble() ?? 0;
      }
      _kilo ??= (j['kilo'] as num?)?.toDouble();
      for (final id in (j['odullu'] as List?) ?? const []) {
        _odulluYerler.add('$id');
      }
      for (final k in (j['kayitlar'] as List?) ?? const []) {
        final kayit = PuanKaydi.jsondan(k as Map<String, dynamic>);
        if (kayit != null) _kayitlar.add(kayit);
      }
      _kayitlar.sort((a, b) => b.zaman.compareTo(a.zaman));
      if (_kayitlar.length > 30) _kayitlar.removeRange(30, _kayitlar.length);
      final puanGunu = j['puanGunu'] as String?;
      final bugun = _gunu(_saat());
      if (puanGunu != null) {
        if (puanGunu == bugun && (_puanGunu == null || _puanGunu == bugun)) {
          _puanGunu = bugun;
          _gunPuan += (j['gunPuan'] as num?)?.toInt() ?? 0;
        }
      } else {
        // Eski kayıt: bugünün puanı kayıtlardan sayılır.
        final eski = (j['kayitlar'] as List?) ?? const [];
        var t = 0;
        for (final k in eski) {
          final kayit = PuanKaydi.jsondan(k as Map<String, dynamic>);
          if (kayit != null && ayniGun(kayit.zaman, _saat())) t += kayit.puan;
        }
        if (t > 0) {
          _puanGunu = bugun;
          _gunPuan += t;
        }
      }
    } catch (_) {
      // Bozuk kayıt puanları sıfırlamaz; yalnız okunamaz.
    }
  }
}

/// Sunucuya gidecek tek puan olayı. Puanın kendisi bilgi içindir;
/// sunucu kendi kurallarıyla hesaplar.
class PuanOlayi {
  const PuanOlayi(this.tur, this.puan, {this.mekanId, this.metre});

  final PuanTuru tur;
  final int puan;
  final String? mekanId;
  final double? metre;
}

bool ayniGun(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// [oneri] eski sürümlerin kayıtları okunabilsin diye durur; artık
/// verilmez.
enum PuanTuru { yuruyus, ugrama, oneri, kalkis, hizliKalkis, kesif, damgaSeti }

class PuanKaydi {
  const PuanKaydi({
    required this.tur,
    required this.aciklama,
    required this.puan,
    required this.zaman,
  });

  final PuanTuru tur;

  /// Yalnız yerin adı; başlık o anki dile göre kurulur.
  final String aciklama;

  String get yazi => switch (tur) {
    PuanTuru.yuruyus => ceviri.yuruyus,
    PuanTuru.ugrama => aciklama,
    PuanTuru.oneri => ceviri.onerilenYuruyus0(aciklama),
    PuanTuru.kalkis => ceviri.molaYuruyusu,
    PuanTuru.hizliKalkis => ceviri.hemenKalktin,
    PuanTuru.kesif => ceviri.kesif0(aciklama),
    PuanTuru.damgaSeti => ceviri.damgaSeti0(aciklama),
  };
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
      aciklama: _eskiOnEkiAt('${j['aciklama']}', tur),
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

/// Eski kayıtlar başlığı o günün diliyle saklıyordu; yalnız yer adı kalsın.
String _eskiOnEkiAt(String a, PuanTuru tur) {
  if (tur == PuanTuru.yuruyus) return '';
  for (final on in const ['Önerilen yürüyüş: ', 'Suggested walk: ']) {
    if (a.startsWith(on)) return a.substring(on.length);
  }
  return a;
}
