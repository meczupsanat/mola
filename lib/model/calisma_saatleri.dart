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
      sonGiris = sonGiris == null ? null : _dk(sonGiris);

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

/// Bir yerin resmî kaynaktan doğrulanmış çalışma saatleri.
class CalismaSaatleri {
  const CalismaSaatleri({
    required this.kis,
    this.yaz,
    this.yazIlkAy = 4,
    this.yazSonAy = 9,
    this.yazBilinmiyor = false,
    required this.kaynak,
    required this.dogrulandi,
    this.not,
    this.notEn,
  }) : herZaman = false,
       tahmini = false;

  /// Saati bulunamayan resmî yer (müze, kültür merkezi) için standart kurum
  /// saati: her gün 09.30-17.30. Uygulamada "tahmini saat" diye gösterilir;
  /// gerçek saat bulununca calisma_saatleri.dart'a yazılır ve bu kalkar
  /// (Müslüm'ün kararı, 19 Aralık 2026, test dönemi için).
  const CalismaSaatleri.tahmini()
    : kis = _standartHafta,
      yaz = null,
      yazIlkAy = 4,
      yazSonAy = 9,
      yazBilinmiyor = false,
      kaynak = 'Standart kurum saati',
      dogrulandi = '',
      not = null,
      notEn = null,
      herZaman = false,
      tahmini = true;

  static const _standartAralik = [Aralik(9 * 60 + 30, 17 * 60 + 30)];
  static const Hafta _standartHafta = {
    1: _standartAralik,
    2: _standartAralik,
    3: _standartAralik,
    4: _standartAralik,
    5: _standartAralik,
    6: _standartAralik,
    7: _standartAralik,
  };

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

  /// [simdi] cihazın saati; yerler Türkiye'de olduğu için Türkiye saatine
  /// (UTC+3) çevrilerek bakılır. Saat o mevsim için bilinmiyorsa boş.
  SaatDurumu? durum(DateTime simdi) {
    if (herZaman) return const SaatDurumu(Acik.acik);
    final t = simdi.toUtc().add(const Duration(hours: 3));
    if (yazBilinmiyor && yaz == null && _yazMi(t)) return null;
    final dk = t.hour * 60 + t.minute;
    // Dün gece yarısını aşan aralık hâlâ sürüyor olabilir.
    final dun = t.subtract(const Duration(days: 1));
    for (final a in _hafta(dun)[dun.weekday] ?? const <Aralik>[]) {
      if (a.kapanis > 24 * 60 && dk < a.kapanis - 24 * 60) {
        return _acikken(a, dk + 24 * 60);
      }
    }
    final bugun = _hafta(t)[t.weekday] ?? const <Aralik>[];
    for (final a in bugun) {
      if (dk >= a.acilis && dk < a.kapanis) return _acikken(a, dk);
    }
    // Kapalı: bir sonraki açılışı bul (en çok bir hafta ileri).
    for (final a in bugun) {
      if (a.acilis > dk) {
        return SaatDurumu(Acik.kapali, saat: a.acilis);
      }
    }
    for (var i = 1; i <= 7; i++) {
      final g = t.add(Duration(days: i));
      final ilk = _hafta(g)[g.weekday];
      if (ilk != null && ilk.isNotEmpty) {
        return SaatDurumu(
          Acik.kapali,
          saat: ilk.first.acilis,
          gunSonra: i,
          gun: g.weekday,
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
      sonGiris: a.sonGiris,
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
  });

  final Acik acik;

  /// Açıkken kapanış, kapalıyken bir sonraki açılış (dakika).
  final int? saat;
  final int? sonGiris;
  final int? kalanDk;

  /// Kapalıyken sonraki açılışın kaç gün sonra olduğu.
  final int gunSonra;
  final int? gun;

  /// Ziyaret edilebilir mi (öneriler kapalı yeri atlar).
  bool get gidilir => acik == Acik.acik || acik == Acik.kapanmakUzere;

  String get yazi => switch (acik) {
    Acik.acik =>
      saat == null
          ? dil('Şu an açık', 'Open now')
          : dil(
              'Şu an açık · kapanış ${_s(saat!)}',
              'Open now · closes at ${_s(saat!)}',
            ),
    Acik.kapanmakUzere =>
      sonGiris != null
          ? dil(
              'Son giriş ${_s(sonGiris!)}, $kalanDk dk kaldı',
              'Last entry ${_s(sonGiris!)}, $kalanDk min left',
            )
          : dil('$kalanDk dk sonra kapanıyor', 'Closes in $kalanDk min'),
    Acik.girisBitti => dil(
      'Girişler bitti · kapanış ${_s(saat!)}',
      'No more entry · closes at ${_s(saat!)}',
    ),
    Acik.kapali =>
      saat == null
          ? dil('Şu an kapalı', 'Closed now')
          : dil(
              'Şu an kapalı · açılış ${_ne()} ${_s(saat!)}',
              'Closed now · opens ${_neEn()} at ${_s(saat!)}',
            ),
  };

  String _ne() => switch (gunSonra) {
    0 => 'bugün',
    1 => 'yarın',
    _ => _gunler[gun! - 1],
  };

  String _neEn() => switch (gunSonra) {
    0 => 'today',
    1 => 'tomorrow',
    _ => 'on ${_gunlerEn[gun! - 1]}',
  };

  static const _gunler = [
    'pazartesi',
    'salı',
    'çarşamba',
    'perşembe',
    'cuma',
    'cumartesi',
    'pazar',
  ];
  static const _gunlerEn = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static String _s(int dk) =>
      '${(dk ~/ 60).toString().padLeft(2, '0')}:${(dk % 60).toString().padLeft(2, '0')}';
}
