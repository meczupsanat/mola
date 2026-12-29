import 'dart:math' as math;

import 'mekan.dart';

/// "Genelde sakin saatler" (Müslüm, 23 Aralık 2026: bir kerelik standart
/// bir bilgiyle başlansın, zamanla kendi verimizle yer değiştirsin).
///
/// Google'ın kalabalık verisi kullanılamaz; bu yüzden başlangıçta yer
/// türüne göre genel kurallar gösterilir ve hep "tahmini" diye yazılır.
/// Camilerde namaz vakitleri hesaplanır: vakit girdiğinde ve cuma öğlesi
/// cami kalabalık olur, vakit aralarında sakindir.

/// Namaz vakitleri (yerel saat). Güneşin konumundan hesaplanır: imsak
/// 18°, yatsı 17°, ikindi gölge boyu 1 (Diyanet'in kullandığı açılar).
/// Diyanet takviminden birkaç dakika sapabilir; yalnız "kalabalık olabilir"
/// uyarısı için kullanılır, ezan saati olarak gösterilmez.
class NamazVakitleri {
  const NamazVakitleri({
    required this.imsak,
    required this.ogle,
    required this.ikindi,
    required this.aksam,
    required this.yatsi,
  });

  final DateTime imsak;
  final DateTime ogle;
  final DateTime ikindi;
  final DateTime aksam;
  final DateTime yatsi;

  List<(String, String, DateTime)> get liste => [
    ('sabah', 'dawn', imsak),
    ('öğle', 'noon', ogle),
    ('ikindi', 'afternoon', ikindi),
    ('akşam', 'evening', aksam),
    ('yatsı', 'night', yatsi),
  ];
}

double _rad(double d) => d * math.pi / 180;
double _der(double r) => r * 180 / math.pi;

/// [gun] yerel tarihinde, verilen yerde namaz vakitleri. Kutup bölgelerinde
/// güneş o açıya inmezse null.
NamazVakitleri? namazVakitleri(DateTime gun, double enlem, double boylam) {
  // Gün Türkiye saatine göre seçilir; telefonu başka saat diliminde olan
  // gezginde de o günün vakitleri çıksın.
  final tr = gun.toUtc().add(const Duration(hours: 3));
  final utcGun = DateTime.utc(tr.year, tr.month, tr.day);
  final n = utcGun.difference(DateTime.utc(tr.year)).inDays + 1;
  final g = 2 * math.pi / 365 * (n - 1);
  final zamanDenklemi =
      229.18 *
      (0.000075 +
          0.001868 * math.cos(g) -
          0.032077 * math.sin(g) -
          0.014615 * math.cos(2 * g) -
          0.040849 * math.sin(2 * g));
  final sapma =
      0.006918 -
      0.399912 * math.cos(g) +
      0.070257 * math.sin(g) -
      0.006758 * math.cos(2 * g) +
      0.000907 * math.sin(2 * g) -
      0.002697 * math.cos(3 * g) +
      0.00148 * math.sin(3 * g);
  final fi = _rad(enlem);
  // Öğle: güneşin en yükseğe çıktığı an (UTC dakika).
  final ogleDk = 720 - 4 * boylam - zamanDenklemi;

  /// Güneşin ufkun [aci] derece altında (ya da [yukseklik] üstünde)
  /// olduğu saat açısı (derece).
  double? saatAcisi(double yukseklik) {
    final c =
        (math.sin(_rad(yukseklik)) - math.sin(fi) * math.sin(sapma)) /
        (math.cos(fi) * math.cos(sapma));
    if (c < -1 || c > 1) return null;
    return _der(math.acos(c));
  }

  final imsakA = saatAcisi(-18);
  final yatsiA = saatAcisi(-17);
  final aksamA = saatAcisi(-0.833);
  // İkindi: gölge boyu, cisim boyu artı öğledeki gölge.
  final ikindiYukseklik = _der(
    math.atan(1 / (1 + math.tan((fi - sapma).abs()))),
  );
  final ikindiA = saatAcisi(ikindiYukseklik);
  if (imsakA == null || yatsiA == null || aksamA == null || ikindiA == null) {
    return null;
  }
  DateTime an(double utcDk) =>
      utcGun.add(Duration(seconds: (utcDk * 60).round())).toLocal();
  return NamazVakitleri(
    imsak: an(ogleDk - 4 * imsakA),
    // Diyanet öğleyi güneşin tepe noktasından birkaç dakika sonra verir.
    ogle: an(ogleDk + 5),
    ikindi: an(ogleDk + 4 * ikindiA),
    aksam: an(ogleDk + 4 * aksamA),
    yatsi: an(ogleDk + 4 * yatsiA),
  );
}

/// Adından cami ya da mescit olduğu anlaşılan yer. İşletme (ör. adında
/// "Cami" geçen çay bahçesi) cami sayılmaz.
///
/// Ad cami sözüyle biter ya da "... Camii ve Külliyesi" gibi sürer: "Cami
/// Manzarası", "Balıklı Mescidi Kütüphanesi" cami sayılmaz; "Sinan Paşa
/// Camisi" sayılır.
bool camiMi(Mekan m) =>
    !m.tur.isletmeMi &&
    RegExp(
      r'(^|\s)(cami|camii|camisi|mescit|mescid|mescidi|mosque)'
      r'(\s+(ve\s.*|külliyesi.*|\(.*\))|,.*)?$',
    ).hasMatch(
      m.ad.trim().replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase(),
    );

/// Yerin genel sakinlik bilgisi: kalıcı bir satır ve varsa o anki uyarı.
class SakinlikTahmini {
  const SakinlikTahmini({
    required this.genelTr,
    required this.genelEn,
    this.simdiTr,
    this.simdiEn,
  });

  /// "Genelde sakin: ..." satırı.
  final String genelTr;
  final String genelEn;

  /// Şu an kalabalık olabileceği uyarısı; yoksa null.
  final String? simdiTr;
  final String? simdiEn;
}

/// Yer türüne göre tahmini sakin saatler. Bilgi verilecek bir kural yoksa
/// (ör. sahne, ulaşım) null.
SakinlikTahmini? sakinlikTahmini(Mekan m, DateTime simdi) {
  if (camiMi(m)) {
    final v = namazVakitleri(simdi, m.konum.latitude, m.konum.longitude);
    String? tr, en;
    if (v != null) {
      final trSaati = simdi.toUtc().add(const Duration(hours: 3));
      final cuma = trSaati.weekday == DateTime.friday;
      for (final (adTr, adEn, t) in v.liste) {
        // İmsak, sabah namazının kılındığı saat değil; o vakit için
        // kalabalık uyarısı verilmez.
        if (adTr == 'sabah') continue;
        final fark = simdi.difference(t).inMinutes;
        // Vakit girmeden 10 dakika önce ile 30 dakika sonrası arası;
        // cuma öğlesi daha uzun.
        final cumaOglesi = cuma && adTr == 'öğle';
        if (fark >= (cumaOglesi ? -45 : -10) &&
            fark <= (cumaOglesi ? 45 : 30)) {
          tr = cumaOglesi
              ? 'Şu an cuma namazı vakti; cami çok kalabalık olabilir.'
              : 'Şu an $adTr namazı vakti; cami kalabalık olabilir.';
          en = cumaOglesi
              ? 'It is Friday prayer time; the mosque may be very crowded.'
              : 'It is $adEn prayer time; the mosque may be busy.';
          break;
        }
      }
    }
    return SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): namaz vakitlerinin arası. Cuma öğlesi '
          'çok kalabalık olur.',
      genelEn:
          'Usually quiet (estimate): between prayer times. Friday noon is '
          'very busy.',
      simdiTr: tr,
      simdiEn: en,
    );
  }
  return switch (m.tur) {
    MekanTuru.muze || MekanTuru.tarihiAlan => const SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): hafta içi açılıştan sonraki ilk saat. '
          'Hafta sonu öğleden sonra kalabalık olur.',
      genelEn:
          'Usually quiet (estimate): the first hour after opening on '
          'weekdays. Weekend afternoons are busy.',
    ),
    MekanTuru.carsiPazar => const SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): hafta içi sabah. Cumartesi en kalabalık '
          'gündür.',
      genelEn:
          'Usually quiet (estimate): weekday mornings. Saturday is the '
          'busiest day.',
    ),
    MekanTuru.dogaAlani => const SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): hafta içi sabah ve öğle. Hafta sonu '
          'kalabalık olur.',
      genelEn:
          'Usually quiet (estimate): weekday mornings and middays. Weekends '
          'are busy.',
    ),
    MekanTuru.seyirNoktasi => const SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): hafta içi sabah. Gün batımında kalabalık '
          'olur.',
      genelEn: 'Usually quiet (estimate): weekday mornings. Sunset is busy.',
    ),
    MekanTuru.molaNoktasi || MekanTuru.zanaatAtolyesi => const SakinlikTahmini(
      genelTr:
          'Genelde sakin (tahmini): yemek saatlerinin dışı; öğle 12–14 ve '
          'akşam 19–21 kalabalık olur.',
      genelEn:
          'Usually quiet (estimate): outside meal times; 12–2 pm and '
          '7–9 pm are busy.',
    ),
    _ => null,
  };
}
