import '../dil.dart';

/// Gün içinde açık olunan bir aralık, gece yarısından dakika olarak.
/// [kapanis] 24:00'ü geçebilir (ör. 01:00 için 25 * 60).
class Aralik {
  const Aralik(this.acilis, this.kapanis, {this.sonGiris});

  /// "09:00", "17:30" gibi yazımdan kurar.
  Aralik.saat(String acilis, String kapanis, {String? sonGiris})
    : acilis = _dk(acilis),
      kapanis = _dk(kapanis) <= _dk(acilis)
          ? _dk(kapanis) + 24 * 60
          : _dk(kapanis),
      // Gece yarısını aşan aralıkta son giriş de ertesi güne düşebilir
      // (18:00-02:00, son giriş 01:00).
      sonGiris = sonGiris == null
          ? null
          : (_dk(sonGiris) < _dk(acilis)
                ? _dk(sonGiris) + 24 * 60
                : _dk(sonGiris));

  final int acilis;
  final int kapanis;

  /// Gişenin kapandığı saat; bilinmiyorsa boş.
  final int? sonGiris;

  static int _dk(String s) {
    final p = s.split(':');
    return int.parse(p[0]) * 60 + int.parse(p[1]);
  }
}

/// Bir haftalık düzen: haftanın günü (1 pazartesi … 7 pazar) → aralıklar.
/// Listede olmayan gün kapalıdır.
typedef Hafta = Map<int, List<Aralik>>;

/// Her gün aynı saatlerde açık bir hafta; [kapaliGunler] dışında.
Hafta herGun(List<Aralik> araliklar, {Set<int> kapaliGunler = const {}}) => {
  for (var g = 1; g <= 7; g++)
    if (!kapaliGunler.contains(g)) g: araliklar,
};

/// Yerin kapalı olabildiği tatiller.
enum Tatil {
  yilbasi,

  /// Ramazan Bayramı'nın birinci günü.
  ramazanBayrami,

  /// Kurban Bayramı'nın birinci günü.
  kurbanBayrami,

  /// Öteki resmî tatiller: ulusal günler ve bayramların kalan günleri.
  resmi,
}

/// "1 Ocak ve dinî bayramların ilk günü kapalı" diyen yerler.
const yilbasiVeBayramlar = {
  Tatil.yilbasi,
  Tatil.ramazanBayrami,
  Tatil.kurbanBayrami,
};

/// Bayramların birinci günü (ay, gün) ve kaç gün sürdüğü; Diyanet takviminden
/// (cnnturk.com, 1 Ocak 2027'de bakıldı). Listede olmayan yılda bayram günü
/// tahmin edilmez; her aralık ayında sonraki yıl eklenir.
const _ramazanBayramlari = {2027: (3, 9)};
const _kurbanBayramlari = {2027: (5, 16)};

/// Günü değişmeyen resmî tatiller, yılbaşı dışında (ay, gün).
const _ulusalGunler = {(4, 23), (5, 1), (5, 19), (7, 15), (8, 30), (10, 29)};

/// [t] (Türkiye saatiyle) bir tatile denk geliyorsa hangisi.
Tatil? tatilGunu(DateTime t) {
  if (t.month == 1 && t.day == 1) return Tatil.yilbasi;
  final gun = DateTime.utc(t.year, t.month, t.day);
  int? kacinci((int, int)? ilk) => ilk == null
      ? null
      : gun.difference(DateTime.utc(t.year, ilk.$1, ilk.$2)).inDays;
  final ramazan = kacinci(_ramazanBayramlari[t.year]);
  if (ramazan == 0) return Tatil.ramazanBayrami;
  final kurban = kacinci(_kurbanBayramlari[t.year]);
  if (kurban == 0) return Tatil.kurbanBayrami;
  if (ramazan != null && ramazan > 0 && ramazan < 3 ||
      kurban != null && kurban > 0 && kurban < 4 ||
      _ulusalGunler.contains((t.month, t.day))) {
    return Tatil.resmi;
  }
  return null;
}

/// Bir yerin resmî kaynaktan doğrulanmış çalışma saatleri.
class CalismaSaatleri {
  const CalismaSaatleri({
    required this.kis,
    this.yaz,
    this.yazIlkAy = 4,
    this.yazSonAy = 9,
    this.yazBilinmiyor = false,
    this.kapaliTatiller = const {},
    required this.kaynak,
    required this.dogrulandi,
    this.not,
    this.notEn,
  }) : herZaman = false,
       tahmini = false;

  /// Duvarı, kapısı olmayan, her saat gezilebilen yer (meydan, sokak).
  const CalismaSaatleri.herZamanAcik({
    required this.kaynak,
    required this.dogrulandi,
    this.not,
    this.notEn,
  }) : kis = const {},
       yaz = null,
       yazIlkAy = 4,
       yazSonAy = 9,
       yazBilinmiyor = false,
       kapaliTatiller = const {},
       herZaman = true,
       tahmini = false;

  /// Kış düzeni; yaz düzeni yoksa bütün yıl geçerli.
  final Hafta kis;

  /// Yaz düzeni: [yazIlkAy] ayının başından [yazSonAy] ayının sonuna.
  final Hafta? yaz;
  final int yazIlkAy;
  final int yazSonAy;

  /// Kaynak yalnız kış saatlerini veriyor: yaz aylarında saat bilinmez
  /// sayılır, kış saati yaza taşınmaz.
  final bool yazBilinmiyor;

  /// Kaynağın kapalı dediği tatiller; boşsa tatilde de haftalık saat geçer.
  final Set<Tatil> kapaliTatiller;

  bool _yazMi(DateTime t) => t.month >= yazIlkAy && t.month <= yazSonAy;

  final bool herZaman;

  /// Saat bir kaynaktan değil, standart kurum saatinden geliyor.
  final bool tahmini;

  /// Saatlerin alındığı resmî sayfa ya da kurum.
  final String kaynak;

  /// Kaynağa bakıldığı gün (ör. "17 Aralık 2026").
  final String dogrulandi;

  /// Bayram, namaz vakti gibi kısa açıklama.
  final String? not;
  final String? notEn;

  String? get notYazisi => not == null ? null : dil(not!, notEn ?? not!);

  Hafta _hafta(DateTime t) {
    final y = yaz;
    if (y == null) return kis;
    return _yazMi(t) ? y : kis;
  }

  /// [t] gününün aralıkları; yerin kapalı olduğu tatilde boş.
  List<Aralik> _gun(DateTime t) =>
      kapaliTatiller.isNotEmpty && kapaliTatiller.contains(tatilGunu(t))
      ? const []
      : _hafta(t)[t.weekday] ?? const [];

  /// [simdi] cihazın saati; yerler Türkiye'de olduğu için Türkiye saatine
  /// (UTC+3) çevrilerek bakılır. Saat o mevsim için bilinmiyorsa boş.
  SaatDurumu? durum(DateTime simdi) {
    if (herZaman) return const SaatDurumu(Acik.acik);
    final t = simdi.toUtc().add(const Duration(hours: 3));
    if (yazBilinmiyor && yaz == null && _yazMi(t)) return null;
    final dk = t.hour * 60 + t.minute;
    // Dün gece yarısını aşan aralık hâlâ sürüyor olabilir.
    final dun = t.subtract(const Duration(days: 1));
    for (final a in _gun(dun)) {
      if (a.kapanis > 24 * 60 && dk < a.kapanis - 24 * 60) {
        return _acikken(a, dk + 24 * 60);
      }
    }
    final bugun = _gun(t);
    for (final a in bugun) {
      if (dk >= a.acilis && dk < a.kapanis) return _acikken(a, dk);
    }
    // Kapalı: bir sonraki açılışı bul (en çok iki hafta ileri).
    for (final a in bugun) {
      if (a.acilis > dk) {
        return SaatDurumu(Acik.kapali, saat: a.acilis);
      }
    }
    // Haftada bir gün açık yer tatile denk gelirse sıradaki haftaya bakılır.
    for (var i = 1; i <= 14; i++) {
      final g = t.add(Duration(days: i));
      // Yaz saati bilinmiyorsa yaz ayına düşen günün açılışı da bilinmez;
      // kış saati yazılmaz.
      if (yazBilinmiyor && yaz == null && _yazMi(g)) {
        return const SaatDurumu(Acik.kapali);
      }
      final ilk = _gun(g);
      if (ilk.isNotEmpty) {
        return SaatDurumu(
          Acik.kapali,
          saat: ilk.first.acilis,
          gunSonra: i,
          gun: g.weekday,
          gunYaz: i > 1 || dk < ilk.first.acilis,
        );
      }
    }
    return const SaatDurumu(Acik.kapali);
  }

  SaatDurumu _acikken(Aralik a, int dk) {
    final son = a.sonGiris ?? a.kapanis;
    if (dk >= son) {
      return SaatDurumu(Acik.girisBitti, saat: a.kapanis % (24 * 60));
    }
    final kalan = son - dk;
    return SaatDurumu(
      kalan <= 45 ? Acik.kapanmakUzere : Acik.acik,
      saat: a.kapanis % (24 * 60),
      sonGiris: a.sonGiris == null ? null : a.sonGiris! % (24 * 60),
      kalanDk: kalan,
    );
  }
}

enum Acik { acik, kapanmakUzere, girisBitti, kapali }

/// Bir yerin şu anki durumu ve yazısı.
class SaatDurumu {
  const SaatDurumu(
    this.acik, {
    this.saat,
    this.sonGiris,
    this.kalanDk,
    this.gunSonra = 0,
    this.gun,
    this.gunYaz = false,
  });

  final Acik acik;

  /// Açıkken kapanış, kapalıyken bir sonraki açılış (dakika).
  final int? saat;
  final int? sonGiris;
  final int? kalanDk;

  /// Kapalıyken sonraki açılışın kaç gün sonra olduğu.
  final int gunSonra;
  final int? gun;

  /// Açılış saatinin yanına gün yazılır mı? Sıradaki açılış belliyse yazılmaz
  /// (akşam "açılış 09:00"); bugün o saat geçmeden gün boyu kapalı olan yerde
  /// ya da açılış daha ileriyse yazılır, yoksa insan boşuna gider.
  final bool gunYaz;

  /// Ziyaret edilebilir mi (öneriler kapalı yeri atlar).
  bool get gidilir => acik == Acik.acik || acik == Acik.kapanmakUzere;

  String get yazi => switch (acik) {
    Acik.acik =>
      saat == null ? ceviri.suAnAcik : ceviri.suAnAcikKapanis0(_s(saat!)),
    Acik.kapanmakUzere =>
      sonGiris != null
          ? ceviri.sonGiris01DkKaldi(_s(sonGiris!), '$kalanDk')
          : ceviri.m0DkSonraKapaniyor('$kalanDk'),
    Acik.girisBitti => ceviri.girislerBittiKapanis0(_s(saat!)),
    Acik.kapali =>
      saat == null
          ? ceviri.suAnKapali
          : ceviri.kapaliAcilis0(gunYaz ? '${_ne()} ${_s(saat!)}' : _s(saat!)),
  };

  String _ne() => switch (gunSonra) {
    1 => yarinYazisi,
    _ => gunAdi(gun!),
  };

  static String _s(int dk) =>
      '${(dk ~/ 60).toString().padLeft(2, '0')}:${(dk % 60).toString().padLeft(2, '0')}';
}

String get yarinYazisi => arapcaMi ? 'غدًا' : dil('yarın', 'tomorrow');

/// Haftanın günü, cümle içinde: 1 pazartesi … 7 pazar.
String gunAdi(int gun) =>
    arapcaMi ? _gunlerAr[gun - 1] : dil(_gunler[gun - 1], _gunlerEn[gun - 1]);

const _gunler = [
  'pazartesi',
  'salı',
  'çarşamba',
  'perşembe',
  'cuma',
  'cumartesi',
  'pazar',
];
const _gunlerEn = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];
const _gunlerAr = [
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];
