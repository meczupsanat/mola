import 'dart:convert';

import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../model/mekan.dart';
import '../servis/bildirim.dart' show gunAnahtari;
import '../servis/mesafe.dart';

/// Bir moladan sonra kullanıcının kendini nasıl hissettiği.
enum MolaHissi {
  dahaIyi('Daha iyi', 'Better'),
  ayni('Aynı', 'Same'),
  dahaYorgun('Daha yorgun', 'More tired');

  const MolaHissi(this._etiket, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);
}

/// Tek bir cevap: hangi türden bir yerde mola verildi, nasıl geldi.
///
/// Yalnız telefonda tutulur; ruh hâli sağlık verisine yakın sayılabileceği
/// için sunucuya gönderilmez.
class MolaHissiKaydi {
  MolaHissiKaydi({required this.zaman, required this.tur, required this.his});

  final DateTime zaman;
  final MekanTuru tur;
  final MolaHissi his;

  Map<String, Object> toJson() => {
    'z': zaman.toIso8601String(),
    't': tur.name,
    'h': his.name,
  };

  static MolaHissiKaydi? fromJson(Object? j) {
    if (j is! Map) return null;
    final z = DateTime.tryParse('${j['z']}');
    final t = MekanTuru.values.where((e) => e.name == j['t']).firstOrNull;
    final h = MolaHissi.values.where((e) => e.name == j['h']).firstOrNull;
    if (z == null || t == null || h == null) return null;
    return MolaHissiKaydi(zaman: z, tur: t, his: h);
  }
}

/// Uğranan yerden ayrılınca bir kez "Bu mola nasıl geldi?" diye sormak için
/// son uğranan yeri izler.
///
/// Soru günde en çok bir kez gelir; cevap verilmezse tekrar sorulmaz.
class MolaHissiIzleyici {
  /// Uğranan yerden bu kadar uzaklaşınca yola çıkılmış sayılır.
  static const ayrilmaMesafesi = 150.0;

  Mekan? _son;
  String? _sorulanGun;

  /// Bugün soru soruldu mu (kayıttan yüklenir).
  void soruldu(String? gun) => _sorulanGun = gun;
  String? get sorulanGun => _sorulanGun;

  /// Bir yere uğrandı; bugün henüz sorulmadıysa o yer izlenir.
  void ugradi(Mekan m, DateTime simdi) {
    if (_sorulanGun == gunAnahtari(simdi)) return;
    _son = m;
  }

  /// Bu konumla uğranan yerden ayrıldıysa o yeri bir kez döner.
  Mekan? konum(LatLng k, DateTime simdi) {
    final m = _son;
    if (m == null) return null;
    if (_sorulanGun == gunAnahtari(simdi)) {
      _son = null;
      return null;
    }
    if (metreArasi(k, m.konum) < ayrilmaMesafesi) return null;
    _son = null;
    _sorulanGun = gunAnahtari(simdi);
    return m;
  }
}

/// Mola cevapları: Puanlarım'daki haftalık tablo, gün sonu özeti ve
/// önerilerin ağırlığı bunlardan çıkar.
class MolaHisleri extends ChangeNotifier {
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

  MolaHisleri({this.depo});

  final MolaHissiDeposu? depo;

  /// Son 8 hafta tutulur.
  static const saklamaSuresi = Duration(days: 56);

  /// "Daha yorgun" dendikten sonra bu süre boyunca öneriler yakına kayar.
  static const yorgunlukSuresi = Duration(hours: 3);

  final List<MolaHissiKaydi> _kayitlar = [];
  final izleyici = MolaHissiIzleyici();

  List<MolaHissiKaydi> get kayitlar => List.unmodifiable(_kayitlar);

  void ekle(MolaHissiKaydi k) {
    _kayitlar.add(k);
    _kayitlar.removeWhere((e) => k.zaman.difference(e.zaman) > saklamaSuresi);
    _degisti();
  }

  /// Soru soruldu; cevap gelmese de bugün bir daha sorulmaz.
  void soruSoruldu() => _degisti();

  /// Bu haftanın (pazartesiden) cevapları.
  List<MolaHissiKaydi> hafta(DateTime simdi) {
    final bas = DateTime(
      simdi.year,
      simdi.month,
      simdi.day - (simdi.weekday - 1),
    );
    return [
      for (final k in _kayitlar)
        if (!k.zaman.isBefore(bas)) k,
    ];
  }

  /// Bugünün cevapları.
  List<MolaHissiKaydi> bugun(DateTime simdi) => [
    for (final k in _kayitlar)
      if (gunAnahtari(k.zaman) == gunAnahtari(simdi)) k,
  ];

  /// Son 8 haftada iyi gelen türler: iyi gelenlerin sayısı yorgun
  /// bırakanlardan fazla olan türler, iyi gelme sayısıyla.
  Map<MekanTuru, int> iyiGelenTurler() {
    final iyi = <MekanTuru, int>{};
    final yorgun = <MekanTuru, int>{};
    for (final k in _kayitlar) {
      if (k.his == MolaHissi.dahaIyi) iyi[k.tur] = (iyi[k.tur] ?? 0) + 1;
      if (k.his == MolaHissi.dahaYorgun) {
        yorgun[k.tur] = (yorgun[k.tur] ?? 0) + 1;
      }
    }
    return {
      for (final e in iyi.entries)
        if (e.value > (yorgun[e.key] ?? 0))
          e.key: e.value - (yorgun[e.key] ?? 0),
    };
  }

  /// Son cevap birkaç saat içinde "Daha yorgun" muydu?
  bool yorgunMu(DateTime simdi) {
    final son = _kayitlar.lastOrNull;
    return son != null &&
        son.his == MolaHissi.dahaYorgun &&
        simdi.difference(son.zaman) <= yorgunlukSuresi;
  }

  void sifirla() {
    _kayitlar.clear();
    izleyici.soruldu(null);
    _degisti();
  }

  void _degisti() {
    // Okuma sürerken yazılırsa diskteki cevaplar silinir; okuma bitince
    // yazılır.
    if (_yuklendi && !_okundu) {
      _okumadanDegisti = true;
    } else {
      _yaz();
    }
    notifyListeners();
  }

  void _yaz() =>
      depo?.yaz([for (final k in _kayitlar) k.toJson()], izleyici.sorulanGun);

  bool _yuklendi = false;
  bool _okundu = false;
  bool _okumadanDegisti = false;

  Future<void> yukle() async {
    if (_yuklendi) return;
    _yuklendi = true;
    try {
      final (liste, gun) = await depo?.oku() ?? (const <Object?>[], null);
      for (final j in liste) {
        if (MolaHissiKaydi.fromJson(j) case final k?) _kayitlar.add(k);
      }
      // Okumadan önce verilen cevaplar sona kalsın: sıra zamana göre.
      _kayitlar.sort((a, b) => a.zaman.compareTo(b.zaman));
      izleyici.soruldu(izleyici.sorulanGun ?? gun);
    } finally {
      _okundu = true;
      if (_okumadanDegisti) _yaz();
      notifyListeners();
    }
  }
}

/// Bir türün çoğul adı, haftalık cümle için.
String turCogulu(MekanTuru t) => switch (t) {
  MekanTuru.tarihiAlan => ceviri.tarihiYerler,
  MekanTuru.muze => ceviri.muzeler2,
  MekanTuru.molaNoktasi => ceviri.yemeIcmeYerleri,
  MekanTuru.dogaAlani => ceviri.parklar,
  MekanTuru.seyirNoktasi => ceviri.seyirNoktalari2,
  MekanTuru.sanatSahne => ceviri.sahneler2,
  MekanTuru.carsiPazar => ceviri.carsilar,
  MekanTuru.zanaatAtolyesi => ceviri.zanaatAtolyeleri2,
};

/// "Bu hafta 5 molanın 4'ü iyi geldi; en çok parklar ve müzeler."
/// Hiç cevap yoksa null.
String? haftalikMolaCumlesi(List<MolaHissiKaydi> hafta) {
  if (hafta.isEmpty) return null;
  final iyi = hafta.where((k) => k.his == MolaHissi.dahaIyi).toList();
  final n = hafta.length;
  final ilk = iyi.isEmpty
      ? ceviri.buHafta0MolaninHicbiriDaha(n)
      : arapcaMi
      ? 'أشعرتك ${iyi.length} من استراحاتك الـ$n هذا الأسبوع بتحسّن'
      : dil(
          'Bu hafta $n molanın ${iyi.length}\'${_ekKesme(iyi.length)} iyi geldi',
          '${iyi.length} of your $n breaks this week left you feeling better',
        );
  final sayac = <MekanTuru, int>{};
  for (final k in iyi) {
    sayac[k.tur] = (sayac[k.tur] ?? 0) + 1;
  }
  final turler = sayac.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  final enCok = [for (final e in turler.take(2)) turCogulu(e.key)];
  if (enCok.isEmpty) return '$ilk.';
  if (arapcaMi) return '$ilk؛ وأكثرها ${enCok.join(' و')}.';
  final ve = ceviri.ve;
  return ceviri.m0EnCok1(ilk, enCok.join(ve));
}

/// "4'ü", "5'i", "6'sı" gibi iyelik eki.
String _ekKesme(int n) {
  const ekler = {
    0: 'ı',
    1: 'i',
    2: 'si',
    3: 'ü',
    4: 'ü',
    5: 'i',
    6: 'sı',
    7: 'si',
    8: 'i',
    9: 'u',
  };
  if (n % 100 == 0 && n > 0) return 'ü';
  if (n % 10 == 0) {
    const onlar = {
      1: 'u',
      2: 'si',
      3: 'u',
      4: 'ı',
      5: 'si',
      6: 'ı',
      7: 'i',
      8: 'i',
      9: 'ı',
    };
    return onlar[(n ~/ 10) % 10] ?? 'ı';
  }
  return ekler[n % 10]!;
}

/// Gün sonu özetine eklenen cümle: bugün iyi gelen mola sayısı.
String? gunlukMolaCumlesi(List<MolaHissiKaydi> bugun) {
  final iyi = bugun.where((k) => k.his == MolaHissi.dahaIyi).length;
  if (iyi == 0) return null;
  return iyi == 1
      ? ceviri.bugunkuMolanIyiGeldi
      : ceviri.bugun0MolanIyiGeldi(iyi);
}

abstract class MolaHissiDeposu {
  Future<(List<Object?>, String?)> oku();
  Future<void> yaz(List<Map<String, Object>> kayitlar, String? sorulanGun);
}

class CihazMolaHissiDeposu implements MolaHissiDeposu {
  static const _kayit = 'mola.hisler';
  static const _gun = 'mola.hisler.sorulan';

  @override
  Future<(List<Object?>, String?)> oku() async {
    try {
      final t = await SharedPreferences.getInstance();
      final ham = t.getString(_kayit);
      final liste = ham == null ? const <Object?>[] : jsonDecode(ham);
      return (liste is List ? liste : const <Object?>[], t.getString(_gun));
    } catch (_) {
      return (const <Object?>[], null);
    }
  }

  @override
  Future<void> yaz(List<Map<String, Object>> kayitlar, String? gun) async {
    try {
      final t = await SharedPreferences.getInstance();
      await t.setString(_kayit, jsonEncode(kayitlar));
      if (gun == null) {
        await t.remove(_gun);
      } else {
        await t.setString(_gun, gun);
      }
    } catch (_) {}
  }
}

class BellekMolaHissiDeposu implements MolaHissiDeposu {
  List<Object?> kayitlar = [];
  String? gun;

  @override
  Future<(List<Object?>, String?)> oku() async => (kayitlar, gun);

  @override
  Future<void> yaz(List<Map<String, Object>> k, String? g) async {
    kayitlar = k;
    gun = g;
  }
}
