import '../model/calisma_saatleri.dart';

// Yerlerin çalışma saatleri, her biri kendi resmî kaynağından.
// Kaynağında saat bulunamayan yer buraya girmez; uygulama o yerde
// "saat bilgisi henüz doğrulanmadı" der. Saat uydurulmaz. Kaynak yalnız
// kış saatini veriyorsa yaz aylarında da "doğrulanmadı" denir.

const _tarih = '17 Aralık 2026';

const _acikAlan = 'Açık alan, kapısı yok';

final Map<String, CalismaSaatleri> calismaSaatleri = {
  // muze.gov.tr GZN01: her gün 08.30-17.00, gişe 16.30.
  // turkishmuseums.com: yaz (haziran-ekim) 08.30-21.00, gişe 20.30.
  'zeugma-mozaik-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('08:30', '21:00', sonGiris: '20:30')]),
    yazIlkAy: 6,
    yazSonAy: 10,
    kaynak: 'muze.gov.tr',
    dogrulandi: _tarih,
  ),
  // turkishmuseums.com: kış (1 ekim-1 nisan) 08.00-17.00, pazartesi kapalı.
  // Yaz saati kaynakta yok.
  'arkeoloji-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 9,
    yazBilinmiyor: true,
    kaynak: 'turkishmuseums.com',
    dogrulandi: _tarih,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // muze.gov.tr IAR01: her gün 09.00-18.30, gişe 17.30.
  // turkishmuseums.com: yaz (1 mayıs-1 ekim) 09.00-21.00, gişe 20.00.
  'arkeoloji-muzeleri': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30', sonGiris: '17:30')]),
    yaz: herGun([Aralik.saat('09:00', '21:00', sonGiris: '20:00')]),
    yazIlkAy: 5,
    yazSonAy: 9,
    kaynak: 'muze.gov.tr',
    dogrulandi: _tarih,
  ),
  // muze.gov.tr TIE01: her gün 09.00-18.30, gişe 17.30. Yaz saati yok.
  'turk-islam-eserleri-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30', sonGiris: '17:30')]),
    yazIlkAy: 4,
    yazSonAy: 10,
    yazBilinmiyor: true,
    kaynak: 'muze.gov.tr',
    dogrulandi: _tarih,
  ),
  // muze.gov.tr MRA01 (sayfanın 7 Ekim 2026 kopyası): her gün
  // 08.00-19.00, gişe 18.30, ücretsiz. Mevsim ayrımı yok.
  'mersin-ataturk-evi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:00', sonGiris: '18:30')]),
    yazBilinmiyor: true,
    kaynak: 'muze.gov.tr',
    dogrulandi: '18 Aralık 2026',
  ),
  // Kapısı olmayan, her saat görülebilen açık alanlar.
  for (final id in [
    'sultanahmet-meydani',
    'cemberlitas',
    'bozdogan-kemeri',
    'sehitler-abidesi',
    'bey-mahallesi',
  ])
    id: const CalismaSaatleri.herZamanAcik(
      kaynak: _acikAlan,
      dogrulandi: _tarih,
      not: 'Açık alan, her saat görülebilir.',
      notEn: 'Open space, can be seen at any hour.',
    ),
};
