import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../servis/bildirim.dart' show gunAnahtari;

/// Haftada 5 gün hedefi; cezası yoktur.
///
/// En az 2 km yürünen ya da bir yer gezilen gün sayılır. Kaçırılan gün
/// hiçbir şeyi sıfırlamaz; hafta pazartesi baştan başlar. Bir de akşam
/// özetinin o gün gönderilip gönderilmediğini tutar.
class Seri extends ChangeNotifier {
  bool _kapandi = false;

  /// Ekran kapandıktan sonra biten okuma ya da yazma haber vermesin.
  @override
  void notifyListeners() {
    if (!_kapandi) super.notifyListeners();
  }

  @override
  void dispose() {
    _kapandi = true;
    super.dispose();
  }

  Seri({this.depo});

  final SeriDeposu? depo;

  static const haftalikHedef = 5;
  static const gunlukEnAzMetre = 2000.0;

  /// Gün sonu özeti bu saatte gelir (22.00'de gece sessizliği başlar).
  static const ozetSaati = 21;

  final Set<String> _aktifGunler = {};
  String? _ozetGunu;

  bool aktifMi(DateTime gun) => _aktifGunler.contains(gunAnahtari(gun));

  /// Bugün hedefe sayılacak kadar hareket olduysa günü işaretler.
  void bugun(DateTime simdi, {required double metre, required int gezilen}) {
    if (metre < gunlukEnAzMetre && gezilen == 0) return;
    if (_aktifGunler.add(gunAnahtari(simdi))) _degisti();
  }

  /// Bu haftanın pazartesisi.
  static DateTime haftaBasi(DateTime t) =>
      DateTime(t.year, t.month, t.day - (t.weekday - DateTime.monday));

  /// Bu haftanın 7 günü, pazartesiden pazara; sayılan günler doğru.
  List<bool> hafta(DateTime simdi) {
    final bas = haftaBasi(simdi);
    return [
      for (var i = 0; i < 7; i++)
        aktifMi(DateTime(bas.year, bas.month, bas.day + i)),
    ];
  }

  int haftalik(DateTime simdi) => hafta(simdi).where((g) => g).length;

  /// Akşam özeti zamanı geldi ve bugün henüz gönderilmedi mi; işaretlemez.
  /// Gösterecek bir şey yoksa özet o gün yine bekler (Gemini raporu).
  bool ozetBekliyor(DateTime simdi) =>
      simdi.hour >= ozetSaati && _ozetGunu != gunAnahtari(simdi);

  /// Akşam özeti zamanı geldiyse ve bugün gönderilmediyse bir kez doğru
  /// döner ve günü gönderildi işaretler.
  bool ozetZamani(DateTime simdi) {
    if (simdi.hour < ozetSaati) return false;
    final gun = gunAnahtari(simdi);
    if (_ozetGunu == gun) return false;
    _ozetGunu = gun;
    _degisti();
    return true;
  }

  void _degisti() {
    // Okuma sürerken yazılırsa diskteki günler silinir; okuma bitince yazılır.
    if (_yuklendi && !_okundu) {
      _okumadanDegisti = true;
    } else {
      _yaz();
    }
    notifyListeners();
  }

  void _yaz() => depo?.yaz([..._aktifGunler]..sort(), _ozetGunu);

  bool _yuklendi = false;
  bool _okundu = false;
  bool _okumadanDegisti = false;

  Future<void> yukle() async {
    if (_yuklendi) return;
    _yuklendi = true;
    try {
      final (gunler, ozet) = await depo?.oku() ?? (const <String>[], null);
      _aktifGunler.addAll(gunler);
      _ozetGunu ??= ozet;
    } finally {
      _okundu = true;
      if (_okumadanDegisti) _yaz();
      notifyListeners();
    }
  }
}

/// Akşam özetinin cümlesi; o gün hiç hareket yoksa null.
String? gunSonuOzeti({
  required double metre,
  required int gezilen,
  required int puan,
  required int haftalik,
  String? molaCumlesi,
}) {
  if (metre < 100 && gezilen == 0) return null;
  final parcalar = <String>[
    if (metre >= 100)
      dil(
        '${kmYazisi(metre)} km yürüdün',
        'you walked ${kmYazisi(metre, ingilizce: true)} km',
      ),
    if (gezilen > 0)
      dil('$gezilen yer keşfettin', 'you visited ${sayili(gezilen, 'place')}'),
    if (puan > 0) ceviri.m0PuanKazandin(puan),
  ];
  final cumle = switch (parcalar.length) {
    1 => parcalar.first,
    _ when arapcaMi =>
      '${parcalar.sublist(0, parcalar.length - 1).join('، ')} و'
          '${parcalar.last}',
    _ => ceviri.m0Ve1(
      parcalar.sublist(0, parcalar.length - 1).join(', '),
      parcalar.last,
    ),
  };
  final hafta = haftalik >= Seri.haftalikHedef
      ? ceviri.buHaftaninHedefiTamam
      : ceviri.buHafta01Gun2(haftalik, Seri.haftalikHedef);
  final mola = molaCumlesi == null ? '' : ' $molaCumlesi';
  if (arapcaMi) return 'اليوم $cumle.$mola $hafta';
  return ceviri.bugun012(cumle, mola, hafta);
}

/// 4200 → "4,2"; 3000 → "3".
String kmYazisi(double metre, {bool ingilizce = false}) {
  final s = (metre / 1000).toStringAsFixed(1);
  final kisa = s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
  return ingilizce ? kisa : kisa.replaceAll('.', ',');
}

abstract class SeriDeposu {
  Future<(List<String>, String?)> oku();
  Future<void> yaz(List<String> gunler, String? ozetGunu);
}

class CihazSeriDeposu implements SeriDeposu {
  static const _gunler = 'mola.seri.gunler';
  static const _ozet = 'mola.seri.ozet';

  @override
  Future<(List<String>, String?)> oku() async {
    try {
      final t = await SharedPreferences.getInstance();
      return (t.getStringList(_gunler) ?? const <String>[], t.getString(_ozet));
    } catch (_) {
      return (const <String>[], null);
    }
  }

  @override
  Future<void> yaz(List<String> gunler, String? ozetGunu) async {
    try {
      final t = await SharedPreferences.getInstance();
      // Yalnız son 8 hafta tutulur; daha eskisi seriye girmez.
      await t.setStringList(
        _gunler,
        gunler.length > 60 ? gunler.sublist(gunler.length - 60) : gunler,
      );
      if (ozetGunu != null) await t.setString(_ozet, ozetGunu);
    } catch (_) {}
  }
}

class BellekSeriDeposu implements SeriDeposu {
  List<String> gunler = [];
  String? ozet;

  @override
  Future<(List<String>, String?)> oku() async => (gunler, ozet);

  @override
  Future<void> yaz(List<String> g, String? o) async {
    gunler = g;
    ozet = o;
  }
}
