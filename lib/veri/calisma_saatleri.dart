import '../model/calisma_saatleri.dart';

// Yerlerin çalışma saatleri, her biri kendi resmî kaynağından.
// Kaynağında saat bulunamayan yer buraya girmez. Müze ve kültür merkezi
// gibi resmî yerlere uygulama standart kurum saatini "tahmini" diye
// gösterir; öbür yerler saati bilinmeden önerilmez. Kaynak yalnız
// kış saatini veriyorsa yaz aylarında da "doğrulanmadı" denir.

const _tarih = '17 Aralık 2026';

const _acikAlan = 'Açık alan, kapısı yok';

const _google = 'Google Haritalar (wanderlog.com üzerinden)';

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
  // Google Haritalar'daki saatler, Wanderlog sayfası üzerinden okundu
  // (Müslüm'ün kararı, 19 Aralık 2026). Kaynağın kopya tarihi yanında.
  // 20 Aralık 2026: resmî sitelerde yeniden arandı. İstanbul Modern
  // (istanbulmodern.org) ve İmam Çağdaş (MICHELIN Rehberi) resmî kaynaktan
  // doğrulandı. Diğerlerinin resmî sitesinde saat yok; Google kaynağı kaldı.
  'panorama-25-aralik-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00')]),
    kaynak: _google,
    dogrulandi: '5 Ekim 2026',
  ),
  'hamam-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')]),
    kaynak: _google,
    dogrulandi: '23 Ekim 2026',
  ),
  'oyun-oyuncak-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')]),
    kaynak: _google,
    dogrulandi: '23 Ekim 2026',
  ),
  'ali-ihsan-gogus-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '19:00')]),
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
  ),
  'imam-cagdas': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: 'MICHELIN Rehberi (guide.michelin.com)',
    dogrulandi: '20 Aralık 2026',
  ),
  'yesemek-gaziantep-mutfagi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '21:00')]),
    kaynak: _google,
    dogrulandi: '28 Kasım 2026',
  ),
  'tahmis-kahvesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _google,
    dogrulandi: '20 Kasım 2026',
  ),
  'firik-by-acioglu': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('16:30', '00:00')],
      2: [Aralik.saat('16:30', '00:00')],
      3: [Aralik.saat('16:30', '00:00')],
      4: [Aralik.saat('16:30', '00:00')],
      5: [Aralik.saat('16:30', '00:00')],
      6: [Aralik.saat('15:00', '00:00')],
    },
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'elmacipazari-gulluoglu': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:30', '18:30')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'kebapci-halil-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '18:30')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: '16 Ekim 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'culcuoglu-et-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:30', '21:00')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: '17 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'metanet-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '17:00')]),
    kaynak: _google,
    dogrulandi: '26 Kasım 2026',
  ),
  'kadir-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:00', '22:00')]),
    kaynak: _google,
    dogrulandi: '7 Aralık 2026',
  ),
  'yener-usta': const CalismaSaatleri.herZamanAcik(
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: '24 saat açık.',
    notEn: 'Open 24 hours.',
  ),
  'lokus-ciger': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '21:00')], kapaliGunler: {1}),
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  'mutfak-sanatlari-merkezi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '21:00')], kapaliGunler: {2}),
    kaynak: _google,
    dogrulandi: '3 Aralık 2026',
    not: 'Salı kapalı.',
    notEn: 'Closed on Tuesdays.',
  ),
  // Millî Saraylar İdaresi: gişeler 13 Ekim 2026'dan beri 17.00'de
  // kapanıyor (alomaliye.com, 7 Ekim 2026). Kapanış saati resmî kaynakta yok.
  'topkapi-sarayi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {2}),
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: 'Salı kapalı.',
    notEn: 'Closed on Tuesdays.',
  ),
  'kapalicarsi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '19:00')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: '18 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  // istanbulmodern.org: pazartesi kapalı; giriş kapanıştan 30 dk önce biter.
  'istanbul-modern': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      3: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      4: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      5: [Aralik.saat('10:00', '20:00', sonGiris: '19:30')],
      6: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      7: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
    },
    kaynak: 'istanbulmodern.org',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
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
