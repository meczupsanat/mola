import '../model/calisma_saatleri.dart';

// Yerlerin çalışma saatleri, her biri kendi resmî kaynağından.
// Kaynağında saat bulunamayan yer buraya girmez; o yerde saat uydurulmaz,
// panelde "saat bilgisi yok, gidersen bildir" yazar ve kapısı olan yer
// saati bilinmeden önerilmez (Müslüm, 24 Aralık 2026). Kaynak yalnız
// kış saatini veriyorsa yaz aylarında da "doğrulanmadı" denir.

const _tarih = '17 Aralık 2026';

const _acikAlan = 'Açık alan, kapısı yok';

const _google = 'Google Haritalar (wanderlog.com üzerinden)';

const _osm = 'OpenStreetMap katkıcıları';

const _tarih22 = '22 Aralık 2026';

/// Google Haritalar'da yerin kendi sayfasından okunan saatler.
const _googleHaritalar = 'Google Haritalar';
const _tarih01 = '1 Ocak 2027';
const _tarih02 = '2 Ocak 2027';

const _tarih23 = '23 Aralık 2026';

const _tarih31 = '31 Aralık 2026';

final Map<String, CalismaSaatleri> calismaSaatleri = {
  'ataturk-devrimleri-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'bagimsizlik-ve-kurulus-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'buyukcekmece-kultur-park': CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'deniz-canlilari-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'nostalji-muzesi-beylikduzu': CalismaSaatleri(
    kis: {
      for (final g in [2, 3, 5, 7]) g: [Aralik.saat('12:00', '18:00')],
      4: [Aralik.saat('12:00', '17:00')],
      6: [Aralik.saat('11:00', '18:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'pelit-cikolata-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'silivri-mubadele-muze-evi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'gurpinar-su-urunleri-hali': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
    not: '24 saat açık.',
    notEn: 'Open 24 hours.',
  ),
  'orhan-veli-sosyal-tesisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'kordonboyu-belediye-cay-bahcesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'celaliye-sosyal-tesisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'celaliye-camlik-sosyal-tesisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'zulfu-livaneli-sosyal-tesisi': CalismaSaatleri(
    kis: {
      for (final g in [1, 2, 3, 5, 6, 7]) g: [Aralik.saat('09:00', '19:30')],
      4: [Aralik.saat('09:00', '20:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'ibb-avcilar-sosyal-tesisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')], kapaliGunler: {2}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'balik-osman': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'buyukcekmece-ekmek-ici-koftecisi': CalismaSaatleri(
    kis: {
      ...herGun([Aralik.saat('10:30', '22:00')]),
      7: [Aralik.saat('11:30', '21:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'arslan-silivri-yogurdu': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'kofteci-osman-silivri': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'cardak-koftecisi-silivri': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'ulusar-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '18:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  'merkez-lokantasi-silivri': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '20:00')],
      for (var g = 2; g <= 7; g++) g: [Aralik.saat('10:00', '21:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih02,
  ),
  // muze.gov.tr GZN01: her gün 08.30-17.00, gişe 16.30.
  // turkishmuseums.com: yaz (1 mayıs-1 ekim) 08.30-19.00, gişe 18.30;
  // kış 08.00-17.00; pazartesi kapalı.
  'yusa-pir-sefa-turbesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '17:00')]),
    kaynak: 'Müslüm\'ün aktarımı (Google Haritalar kaydı)',
    dogrulandi: '23 Aralık 2026',
  ),
  // istanbul.com: "her gün, kabaca 08.00-19.30"; dinî bayramların ilk
  // günlerinde kapalı.
  'misir-carsisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:30')]),
    kapaliTatiller: const {Tatil.ramazanBayrami, Tatil.kurbanBayrami},
    kaynak: 'istanbul.com',
    dogrulandi: '24 Aralık 2026',
    not: 'Dinî bayramların ilk günlerinde kapalı.',
    notEn: 'Closed on the first days of religious holidays.',
  ),
  'karikatur-mizah-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')], kapaliGunler: {1}),
    kaynak: 'İBB Kütüphane ve Müzeler (ataturkkitapligi.ibb.gov.tr)',
    dogrulandi: '24 Aralık 2026',
  ),
  'elgiz-muzesi': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '17:00')],
      3: [Aralik.saat('10:00', '17:00')],
      4: [Aralik.saat('10:00', '17:00')],
      5: [Aralik.saat('10:00', '17:00')],
      6: [Aralik.saat('10:00', '16:00')],
    },
    kaynak: 'elgizmuseum.org',
    dogrulandi: '24 Aralık 2026',
    not: 'Resmî tatillerde kapalı; giriş ücretsiz.',
    notEn: 'Closed on public holidays; free entry.',
  ),
  // Cami her vakit ibadete açık; bunlar gezginlerin girdiği bölümün saatleri.
  // Resmî çizelge yok: iki gezi sitesi aynı saati veriyor, cuma arasında
  // ayrılıyorlar (12.00-14.00 ve 12.30-14.30), en geniş ara alındı. Yaz
  // saatinde anlaşamıyorlar, o yüzden yazın "bilinmiyor".
  'ayasofya': CalismaSaatleri(
    kis: {
      for (final g in const [1, 2, 3, 4, 6, 7])
        g: [Aralik.saat('09:00', '19:30', sonGiris: '19:00')],
      5: [
        Aralik.saat('09:00', '12:00'),
        Aralik.saat('14:30', '19:30', sonGiris: '19:00'),
      ],
    },
    yazBilinmiyor: true,
    kaynak: 'hagiasophia.com ve theistanbulinsider.com',
    dogrulandi: '30 Aralık 2026',
    not: 'Gezginlerin girdiği üst katın saatleri. Resmî çizelge yayımlanmıyor; cuma öğlen kapalı, bayramda ve ramazanda değişebilir.',
    notEn: 'Hours of the upper floor visitors enter. No official timetable is published; closed at midday on Fridays, and hours may change on religious holidays and in Ramadan.',
  ),
  'hafiza-15-temmuz': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30')], kapaliGunler: {1}),
    yaz: herGun([Aralik.saat('09:00', '19:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '24 Aralık 2026',
  ),
  'zeugma-antik-kenti': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00')], kapaliGunler: {1}),
    yaz: herGun(
      [Aralik.saat('08:30', '19:00', sonGiris: '18:30')],
      kapaliGunler: {1},
    ),
    yazIlkAy: 5,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '23 Aralık 2026',
  ),
  // turkishmuseums.com (Bakanlığın müze sayfası, 29 Aralık 2026): yaz
  // 1 nisan-1 ekim 08.30-21.00, gişe 20.30; kış 1 ekim-1 nisan 08.30-17.00,
  // gişe 16.30. Eski kayıttaki haziran-ekim yaz düzeni bununla çelişiyordu.
  'zeugma-mozaik-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('08:30', '21:00', sonGiris: '20:30')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '29 Aralık 2026',
  ),
  // turkishmuseums.com: kış (1 ekim-1 nisan) 08.00-17.00, pazartesi kapalı.
  // 29 Aralık 2026: sayfa yalnız 14 ağustos-1 ekim için 08.00-19.00 veriyor;
  // nisan-ağustos arası yazmıyor, o yüzden yaz saati bilinmiyor sayılır.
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
  // Eski Şark Eserleri Müzesi, Arkeoloji Müzeleri'nin parçası; aynı bilet ve saat.
  'osm-w103339340': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30', sonGiris: '17:30')]),
    yaz: herGun([Aralik.saat('09:00', '21:00', sonGiris: '20:00')]),
    yazIlkAy: 5,
    yazSonAy: 9,
    kaynak: 'muze.gov.tr (İstanbul Arkeoloji Müzeleri)',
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
  // millisaraylar.gov.tr Lokasyon/2: 09.00-17.30, gişe 17.00, salı kapalı;
  // yılbaşı ve Ramazan Bayramı 1. günü kapalı, Kurban Bayramı açık.
  // Aya İrini, Topkapı Sarayı'nın birinci avlusunda; gişesi ve kapalı
  // günleri sarayla aynı (millisaraylar.gov.tr, Topkapı sayfası).
  // arter.org.tr/saatler-bilet-bilgileri: salı-pazar 11.00-19.00, perşembe
  // 11.00-20.00; pazartesi ve 1 ocak kapalı.
  'osm-n9698150917': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('11:00', '19:00')],
      3: [Aralik.saat('11:00', '19:00')],
      4: [Aralik.saat('11:00', '20:00')],
      5: [Aralik.saat('11:00', '19:00')],
      6: [Aralik.saat('11:00', '19:00')],
      7: [Aralik.saat('11:00', '19:00')],
    },
    kapaliTatiller: const {Tatil.yilbasi},
    kaynak: 'arter.org.tr',
    dogrulandi: '23 Aralık 2026',
    not: 'Pazartesi ve 1 Ocak kapalı.',
    notEn: 'Closed on Mondays and 1 January.',
  ),
  // aragulermuzesi.com: salı-cumartesi 10.00-18.00, pazar 12.00-18.00,
  // pazartesi kapalı.
  'osm-n11985288314': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '18:00')],
      3: [Aralik.saat('10:00', '18:00')],
      4: [Aralik.saat('10:00', '18:00')],
      5: [Aralik.saat('10:00', '18:00')],
      6: [Aralik.saat('10:00', '18:00')],
      7: [Aralik.saat('12:00', '18:00')],
    },
    kaynak: 'aragulermuzesi.com',
    dogrulandi: '23 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // santralistanbul.org/en/visit: her gün 08.30-17.00; resmî tatiller ve
  // 1 ocak kapalı.
  'osm-w685291099': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00')]),
    kapaliTatiller: const {...Tatil.values},
    kaynak: 'santralistanbul.org',
    dogrulandi: '23 Aralık 2026',
    not: 'Resmî tatillerde ve 1 Ocak\'ta kapalı.',
    notEn: 'Closed on public holidays and 1 January.',
  ),
  // Google Haritalar'daki kapı levhası ve kureansiklopedi.com: salı, perşembe,
  // cumartesi 10.00-12.30 ve 13.30-16.30.
  'osm-w550086138': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '12:30'), Aralik.saat('13:30', '16:30')],
      4: [Aralik.saat('10:00', '12:30'), Aralik.saat('13:30', '16:30')],
      6: [Aralik.saat('10:00', '12:30'), Aralik.saat('13:30', '16:30')],
    },
    kaynak: 'Google Haritalar; kureansiklopedi.com',
    dogrulandi: '23 Aralık 2026',
    not: 'Yalnız salı, perşembe ve cumartesi açık.',
    notEn: 'Open only on Tuesdays, Thursdays and Saturdays.',
  ),
  // Google Haritalar'daki haftalık saatler (31 Aralık 2026; ad ve konum bizimkiyle tutuyor).
  'osm-w303803638': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: '1 Ocak 2027',
  ),
  'adalar-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: '31 Aralık 2026',
  ),
  'osm-w112174319': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 5; g++) g: [Aralik.saat('08:30', '17:30')],
      6: [Aralik.saat('08:30', '13:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: '31 Aralık 2026',
  ),
  // Google Haritalar'daki haftalık saatler (23 Aralık 2026).
  'gaziantep-zooloji-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-w1274399380': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-w110234148': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '16:00')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-w314202173': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-n5506396363': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '17:00')],
      2: [Aralik.saat('10:00', '17:00')],
      3: [Aralik.saat('10:00', '17:00')],
      4: [Aralik.saat('10:00', '17:00')],
      5: [Aralik.saat('10:00', '13:00')],
      7: [Aralik.saat('10:00', '17:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-n5244807623': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-n12395478630': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00', sonGiris: '17:00')]),
    kaynak: 'istanbulrobotmuzesi.com',
    dogrulandi: _tarih23,
  ),
  'osm-w1087432624': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')]),
    kaynak: 'sinematek.kadikoy.bel.tr',
    dogrulandi: _tarih23,
    not: 'Kütüphanenin saatleri; resmî tatillerde kapalı. Gösterimlere bilet mobilet.com\'dan alınır.',
    notEn: 'Library hours; closed on public holidays. Screening tickets are sold on mobilet.com.',
  ),
  'osm-w1508373585': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '16:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'osm-n3254468506': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('10:00', '16:00', sonGiris: '15:30')],
      kapaliGunler: {1},
    ),
    yaz: herGun([Aralik.saat('09:00', '17:30')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'istanbul.ktb.gov.tr',
    dogrulandi: _tarih23,
  ),
  'osm-n5112732265': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '16:30')], kapaliGunler: {6, 7}),
    kaynak: 'turkishmuseums.com',
    dogrulandi: _tarih23,
  ),
  // İBB Pembe Köşk Sosyal Tesisi: salı-pazar 08.30-23.00, pazartesi kapalı.
  'osm-w31790864': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'kayna-sabun-pekmez-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'udma-peynir-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  'milli-mucadele-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'ataturk-ani-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'devr-i-alem-para-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  'aya-irini': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {2},
    ),
    kapaliTatiller: const {Tatil.yilbasi, Tatil.ramazanBayrami},
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '23 Aralık 2026',
    not: 'Salı, yılbaşı ve Ramazan Bayramı\'nın ilk günü kapalı.',
    notEn:
        'Closed on Tuesdays, New Year\'s Day and the first day of Eid al-Fitr.',
  ),
  'topkapi-sarayi': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {2},
    ),
    kapaliTatiller: const {Tatil.yilbasi, Tatil.ramazanBayrami},
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Salı, yılbaşı ve Ramazan Bayramı\'nın ilk günü kapalı.',
    notEn:
        'Closed on Tuesdays, New Year\'s Day and the first day of Eid al-Fitr.',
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
    'galata-koprusu',
    'sogukcesme-sokagi',
    'kamondo-merdivenleri',
    'yilanli-sutun',
    'milyon-tasi',
    'dolmabahce-saat-kulesi',
    'tophane-saat-kulesi',
    'osm-n13415553542',
    'osm-w1209182351',
    'osm-n5001163522',
    'osm-n9813018692',
    'osm-n12149919696',
    'osm-w25935498',
    'osm-w178774134',
    'osm-w230063839',
    'osm-w467382409',
    'osm-w684303740',
    'osm-w1422856326',
    'osm-w875510870',
    'osm-w648707530',
    'osm-w597167828',
    'osm-w691833496',
    'osm-w1059942295',
    'osm-w1059942291',
    'osm-w1059942292',
    'osm-w240067842',
    'osm-w1059942293',
    'osm-n2201717708',
  ])
    id: const CalismaSaatleri.herZamanAcik(
      kaynak: _acikAlan,
      dogrulandi: _tarih,
      not: 'Açık alan, her saat görülebilir.',
      notEn: 'Open space, can be seen at any hour.',
    ),
  // millisaraylar.gov.tr Lokasyon/4: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-w61736367': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // millisaraylar.gov.tr Lokasyon/6: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-w230687140': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // millisaraylar.gov.tr Lokasyon/7: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-w312484207': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // millisaraylar.gov.tr Lokasyon/10: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-w48733129': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // millisaraylar.gov.tr Lokasyon/11: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-w175523076': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // millisaraylar.gov.tr Lokasyon/15: 09.00-17.30, gişe 17.00, Pazartesi kapalı.
  'osm-n6180706492': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı. Yılbaşı, Ramazan Bayramı ve Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays. Closed on New Year\'s Day and the first day of both Eids.',
  ),
  // muze.gov.tr GLT01 (sayfanın 27 Ekim 2026 kopyası): 09.00-18.30, gişe 17.30,
  // pazartesi kapalı. Yaz saati sayfada yok.
  'osm-w165718178': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '18:30', sonGiris: '17:30')],
      kapaliGunler: {1},
    ),
    kaynak: 'muze.gov.tr',
    dogrulandi: '20 Aralık 2026',
    yazIlkAy: 4,
    yazSonAy: 10,
    yazBilinmiyor: true,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // muze.gov.tr MOZ01: 09.00-19.00, gişe 18.30, kapalı gün yazılmamış.
  // Yaz saati sayfada yok.
  'osm-w1153966162': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '19:00', sonGiris: '18:30')]),
    kaynak: 'muze.gov.tr',
    dogrulandi: '20 Aralık 2026',
    yazIlkAy: 4,
    yazSonAy: 10,
    yazBilinmiyor: true,
  ),
  // muze.gov.tr HIS01: 09.00-17.00, gişe 16.00, pazartesi kapalı.
  // Yaz saati sayfada yok.
  'osm-r7318154': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:00', sonGiris: '16:00')],
      kapaliGunler: {1},
    ),
    kaynak: 'muze.gov.tr',
    dogrulandi: '20 Aralık 2026',
    yazIlkAy: 4,
    yazSonAy: 10,
    yazBilinmiyor: true,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // peramuzesi.org.tr/ziyaret: salı-cumartesi 10.00-19.00, cuma 10.00-22.00,
  // pazar 12.00-18.00; pazartesi, 1 ocak ve bayramların ilk günü kapalı.
  'osm-w112676117': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '19:00')],
      3: [Aralik.saat('10:00', '19:00')],
      4: [Aralik.saat('10:00', '19:00')],
      5: [Aralik.saat('10:00', '22:00')],
      6: [Aralik.saat('10:00', '19:00')],
      7: [Aralik.saat('12:00', '18:00')],
    },
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'peramuzesi.org.tr',
    dogrulandi: '20 Aralık 2026',
    not:
        'Pazartesi, 1 Ocak ve Ramazan ile Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays, 1 January and the first day of both Eids.',
  ),
  // sakipsabancimuzesi.org/ziyaret: salı-pazar 10.00-18.00, bilet satışı
  // kapanıştan 30 dk önce biter; pazartesi, 1 ocak ve bayramların ilk günü kapalı.
  'osm-n554083364': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'sakipsabancimuzesi.org',
    dogrulandi: '20 Aralık 2026',
    not:
        'Pazartesi, 1 Ocak ve Ramazan ile Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays, 1 January and the first day of both Eids.',
  ),
  // masumiyetmuzesi.org: salı-pazar 10.00-18.00, son giriş 17.30;
  // pazartesi, 1 ocak ve bayramların ilk günü kapalı.
  'osm-n3279398393': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
      kapaliGunler: {1},
    ),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'masumiyetmuzesi.org',
    dogrulandi: '20 Aralık 2026',
    not:
        'Pazartesi, 1 Ocak ve Ramazan ile Kurban Bayramı\'nın ilk günü kapalı.',
    notEn: 'Closed on Mondays, 1 January and the first day of both Eids.',
  ),
  // sadberkhanimmuzesi.org.tr/en/visit: 10.00-17.00; çarşamba, 1 ocak ve
  // bayramların ilk günü kapalı.
  'osm-w1112132469': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')], kapaliGunler: {3}),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'sadberkhanimmuzesi.org.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Çarşamba, 1 Ocak ve bayramların ilk günü kapalı.',
    notEn: 'Closed on Wednesdays, 1 January and the first day of religious holidays.',
  ),
  // rhm.org.tr/ziyaret: haftanın her günü 09.00-18.00; dinî bayramların
  // birinci günü ve 1 ocak kapalı.
  'osm-n5081442512': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'rhm.org.tr',
    dogrulandi: '20 Aralık 2026',
    not: '1 Ocak ve dinî bayramların ilk günü kapalı.',
    notEn: 'Closed on 1 January and the first day of religious holidays.',
  ),
  // panoramikmuze.com/Home/Ziyaret: pazartesi hariç her gün 08.30-16.30.
  'osm-w1153649968': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '16:30')], kapaliGunler: {1}),
    kaynak: 'panoramikmuze.com',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // miniaturk.com.tr/Home/Ziyaret: pazartesi hariç her gün 10.00-18.00.
  'osm-n1352425761': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    kaynak: 'miniaturk.com.tr',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // istanbuloyuncakmuzesi.com: pazartesi hariç hafta içi 10.00-18.00,
  // hafta sonu 10.00-18.30.
  'osm-w573564519': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:00', '18:00')],
      3: [Aralik.saat('10:00', '18:00')],
      4: [Aralik.saat('10:00', '18:00')],
      5: [Aralik.saat('10:00', '18:00')],
      6: [Aralik.saat('10:00', '18:30')],
      7: [Aralik.saat('10:00', '18:30')],
    },
    kaynak: 'istanbuloyuncakmuzesi.com',
    dogrulandi: '20 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // turkishmuseums.com (Mersin Müzesi): kış (1 ekim-1 nisan) 09.00-17.00, gişe 16.30;
  // yaz (1 nisan-30 eylül) 09.00-19.00, gişe 18.30. Kapalı gün yazmıyor.
  'mersin-arkeoloji-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('09:00', '19:00', sonGiris: '18:30')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '21 Aralık 2026',
  ),
  // turkishmuseums.com: kış (1 kasım-31 mart) 09.00-17.00, gişe 16.30; yaz (1 nisan-1 kasım)
  // hafta içi 09.00-17.00, cumartesi-pazar 10.00-18.00, gişe 17.30. Pazartesi kapalı.
  'mersin-deniz-muzesi': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:00', sonGiris: '16:30')],
      kapaliGunler: {1},
    ),
    yaz: {
      for (final g in [2, 3, 4, 5]) g: [Aralik.saat('09:00', '17:00')],
      for (final g in [6, 7])
        g: [Aralik.saat('10:00', '18:00', sonGiris: '17:30')],
    },
    yazIlkAy: 4,
    yazSonAy: 10,
    kapaliTatiller: yilbasiVeBayramlar,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi, 1 Ocak ve dinî bayramların ilk günü kapalı.',
    notEn:
        'Closed on Mondays, 1 January and the first day of religious holidays.',
  ),
  // İBB Kütüphane ve Müzeler: pazartesi hariç her gün 09.00-17.00, gişe 16.30. Yaz ayrımı yok.
  'tekfur-sarayi-muzesi': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:00', sonGiris: '16:30')],
      kapaliGunler: {1},
    ),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'ataturkkitapligi.ibb.gov.tr',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // turkishmuseums.com: yaz ve kış 09.00-17.00, gişe 17.00, pazartesi kapalı.
  'florya-ataturk-deniz-kosku': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // visit.istanbul: 09.00-16.00, pazartesi ve resmî tatillerde kapalı.
  'baris-manco-evi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '16:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'visit.istanbul',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi ve resmî tatillerde kapalı.',
    notEn: 'Closed on Mondays and public holidays.',
  ),
  // turkishmuseums.com: kış (1 ekim-1 nisan) 09.00-18.30, gişe 17.30;
  // yaz (1 nisan-1 ekim) 09.00-20.00, gişe 19.00. Kapalı gün yazmıyor.
  'osm-n5113620695': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30', sonGiris: '17:30')]),
    yaz: herGun([Aralik.saat('09:00', '20:00', sonGiris: '19:00')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '21 Aralık 2026',
  ),
  // İBB Kütüphane ve Müzeler: pazartesi hariç her gün 10.00-18.00.
  'osm-w286321642': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'ataturkkitapligi.ibb.gov.tr',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // İBB Kütüphane ve Müzeler: salı-pazar 09.00-17.00, pazartesi kapalı, giriş ücretsiz.
  'osm-w698165879': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {1}),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'ibb.gov.tr',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi kapalı. Giriş ücretsiz.',
    notEn: 'Closed on Mondays. Entry is free.',
  ),
  // turkishmuseums.com: salı-cuma 09.00-17.00, cumartesi-pazar 10.00-18.00,
  // gişe 16.00, pazartesi kapalı.
  'osm-w498861869': CalismaSaatleri(
    kis: {
      for (final g in [2, 3, 4, 5])
        g: [Aralik.saat('09:00', '17:00', sonGiris: '16:00')],
      for (final g in [6, 7])
        g: [Aralik.saat('10:00', '18:00', sonGiris: '16:00')],
    },
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '21 Aralık 2026',
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // Yıldız Sarayı: çarşamba hariç her gün 09.00-17.30 (Milli Saraylar, Eylül 2024
  // duyurusu); millisaraylar.gov.tr (31 Aralık 2026): gişe 09.00-17.00, çarşamba kapalı.
  'osm-w324022454': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('09:00', '17:30', sonGiris: '17:00')],
      kapaliGunler: {3},
    ),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'millisaraylar.gov.tr',
    dogrulandi: '31 Aralık 2026',
    not: 'Çarşamba kapalı.',
    notEn: 'Closed on Wednesdays.',
  ),
  // MOLA noktaları (22 Aralık 2026). Beltur ve İBB tesis sayfaları buradan
  // açılmadı; saatler Google Haritalar ya da OpenStreetMap kaydından.
  // Her gün 08.00-19.30.
  'kurukahveci-mehmet-efendi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:30')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // Her gün 08.00-24.00.
  'vefa-bozacisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // Beyti (Florya): pazartesi kapalı, öbür günler 11.30-23.30.
  'osm-w276462508': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:30', '23:30')], kapaliGunler: {1}),
    kaynak: _google,
    dogrulandi: _tarih22,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // Her gün 07.30-19.30.
  'katmerci-zekeriya-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:30', '19:30')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // İsmet Baba (Kuzguncuk): her gün 12.00-24.00.
  'osm-n3194787808': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // Her gün 09.00-24.00.
  'cigerci-mustafa-kalealti': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // Viktor Levi Şarap Evi: her gün 11.00-02.00.
  'osm-n2433671856': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '02:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Koço: her gün 12.00-24.00.
  'osm-n12710222661': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // İBB Altınboynuz Sosyal Tesisi: her gün 08.30-23.00.
  'osm-w1098835407': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Çatladıkapı Sosyal Tesisleri: her gün 08.30-22.00.
  'osm-n5244801831': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Cihangir Sosyal Tesisleri: her gün 08.30-23.00.
  'osm-n6731291717': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Beltur Beyaz Köşk (Emirgan): her gün 09.00-23.00.
  'osm-w498879777': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Beltur Sarı Köşk (Emirgan): her gün 09.00-22.00.
  'osm-n4494008806': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Beltur Restaurant: her gün 12.00-22.00.
  'osm-w880806758': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Beltur Kafe: her gün 07.00-22.00.
  'osm-w1238282129': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih22,
  ),
  // Beltur: pazartesi kapalı, öbür günler 10.00-22.00.
  'osm-w1256603244': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '22:00')], kapaliGunler: {1}),
    kaynak: _osm,
    dogrulandi: _tarih22,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  // Beltur Cafe: pazartesi-cumartesi 08.00-20.00, pazar 11.00-19.00.
  'osm-w1293290897': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 6; g++) g: [Aralik.saat('08:00', '20:00')],
      7: [Aralik.saat('11:00', '19:00')],
    },
    kaynak: _osm,
    dogrulandi: _tarih22,
    not: 'Pazar 11.00-19.00.',
    notEn: 'Sunday 11:00-19:00.',
  ),
  // İBB Florya Sosyal Tesisleri: her gün 08.30-23.00.
  'osm-n6169990786': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // Kireçburnu Fırını: pazar-perşembe 06.30-23.00, cuma-cumartesi 06.30-24.00.
  'osm-n13598186745': CalismaSaatleri(
    kis: {
      for (final g in [1, 2, 3, 4, 7]) g: [Aralik.saat('06:30', '23:00')],
      5: [Aralik.saat('06:30', '00:00')],
      6: [Aralik.saat('06:30', '00:00')],
    },
    kaynak: _google,
    dogrulandi: _tarih22,
  ),
  // 23 Aralık 2026: Google Haritalar'da her yerin kendi sayfasındaki
  // çalışma saatleri (Müslüm: "saatleri internetten çek").
  // Köroğlu Pide: her gün 07.00-03.00.
  'osm-n4349017704': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '03:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Belgradkapı Sosyal Tesisleri: salı-pazar 09.00-22.00, pazartesi kapalı.
  'osm-n5667641607': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // GOP Su Kemeri Sosyal Tesisi: salı-pazar 08.00-22.00, pazartesi kapalı.
  'osm-n13593970980': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Bayrampaşa Fatih Parkı Sosyal Tesisi: her gün 08.00-23.00.
  'osm-n6819427421': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Cankurtaran Sosyal Tesisleri: her gün 08.30-22.00.
  'osm-w109166402': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Fatih Topkapı Sosyal Tesisi: her gün 08.30-22.00.
  'osm-n5103810797': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Selçuklu Sosyal Tesisi: her gün 09.00-22.30.
  'osm-w499941961': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Küçükçekmece Belediyesi Sosyal Tesisi: her gün 09.00-22.30.
  'osm-w322474489': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Menekşe Sosyal Tesisi: her gün 08.30-22.30.
  'osm-w1063660813': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Bahçelievler Kuleli Sosyal Tesisi: her gün 09.00-23.00.
  'osm-w1533739472': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Gülhane: her gün 09.00-21.00.
  'osm-n9783089118': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Palanga: her gün 09.00-20.00.
  'osm-w1163670229': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Karaağaç: her gün 08.00-21.00.
  'osm-n12650644076': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Caddebostan: her gün 08.00-22.00.
  'osm-w235683640': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Göztepe 60. Yıl Parkı: her gün 08.00-19.00.
  'osm-n10276272703': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur (Yeşil Kır Sokağı): her gün 08.00-21.00.
  'osm-n11744988413': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Hacıosman: her gün 09.00-20.00.
  'osm-w989037101': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Avcılar İDO: her gün 08.30-21.30.
  'osm-w1183800502': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '21:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Avcılar Sahil Parkı: her gün 08.30-21.30.
  'osm-w1243540508': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '21:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Beltur Mini Florya: her gün 10.00-19.00.
  'osm-n11494512685': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '19:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // İBB Fethipaşa Sosyal Tesisi: her gün 08.30-23.00.
  'osm-w224944681': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // İBB Arnavutköy Sosyal Tesisi: salı-pazar 08.30-23.00, pazartesi kapalı.
  'osm-w1105929382': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Rami Park Sosyal Tesisleri: her gün 09.00-22.00.
  'osm-w1130850002': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // İBB Çamlıca Sosyal Tesisi: her gün 08.30-23.30.
  'osm-n6731310714': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Türkan Saylan Sosyal Tesisi: salı-pazar 09.00-22.00, pazartesi kapalı.
  'osm-w708288298': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Havara: her gün 08.00-19.30.
  'havara-gogus-mutfagi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Çıtır Lahmacun Salonu: her gün 10.00-22.00.
  'citir-lahmacun': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
  ),
  // Avcılar Belediyesi Firuzköy Sosyal Tesisi: salı-cuma 12.00-23.00,
  // cumartesi-pazar 09.30-23.00, pazartesi kapalı.
  'osm-w927026847': CalismaSaatleri(
    kis: {
      for (final g in [2, 3, 4, 5]) g: [Aralik.saat('12:00', '23:00')],
      6: [Aralik.saat('09:30', '23:00')],
      7: [Aralik.saat('09:30', '23:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih23,
    not: 'Pazartesi kapalı.',
    notEn: 'Closed on Mondays.',
  ),
  'okcular-tekkesi-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')], kapaliGunler: {1}),
    kaynak: 'okculartekkesimuzesi.com',
    dogrulandi: '24 Aralık 2026',
    not: 'Pazartesi kapalı. Giriş ücreti için müzenin sitesine bakın.',
    notEn: 'Closed on Mondays. See the museum\'s website for the entry fee.',
  ),
  'pera-palas-ataturk-odasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '11:00'), Aralik.saat('15:00', '16:00')]),
    kaynak: 'perapalace.com',
    dogrulandi: '24 Aralık 2026',
    not: 'Ziyaret 50 kişiyle sınırlı; bilet Passo\'dan.',
    notEn: 'Visits limited to 50 people; tickets via Passo.',
  ),
  'dondurmaci-halil': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'gulnar-oteli-gastronomi-konagi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'denizden-restoran-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'yoreden-kafe-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'memos-tantuni-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'bizden-kafe-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'tarsusi-kafe-mersin': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:00', '22:00')],
      2: [Aralik.saat('08:00', '22:00')],
      3: [Aralik.saat('08:00', '22:00')],
      4: [Aralik.saat('08:00', '22:00')],
      5: [Aralik.saat('08:00', '22:00')],
      6: [Aralik.saat('08:00', '23:00')],
      7: [Aralik.saat('08:00', '23:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'buyuksehir-belediye-kafe-mersin': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('07:00', '20:00')],
      2: [Aralik.saat('07:00', '20:00')],
      3: [Aralik.saat('07:00', '20:00')],
      4: [Aralik.saat('07:00', '20:00')],
      5: [Aralik.saat('07:00', '20:00')],
      6: [Aralik.saat('10:00', '20:00')],
      7: [Aralik.saat('10:00', '20:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'ahenk-kafe-tarsus': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'kervan-humus-tarsus': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  // Mersin: Bakanlığın müze sayfalarındaki yaz ve kış saatleri (turkishmuseums.com,
  // 30 Aralık 2026). Mersin Atatürk Evi'nde muze.gov.tr 08.00-19.00, bu site kış
  // 08.30-17.00 diyor; iki resmî kaynak çelişiyor; Google
  // kaydı esas alındı (Müslüm, 31 Aralık 2026).
  'cennet-cehennem-obruklari': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:15', '20:45')]),
    yazIlkAy: 5,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
    not: 'Nisan ayının saatleri müze sayfasında yazmıyor; gitmeden sor.',
    notEn: 'April hours are not given on the museum page; ask before you go.',
  ),
  'astim-magarasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:00', '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'narlikuyu-mozaik-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:15', '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'silifke-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:45', '17:15')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'uzuncaburc-diocaesarea': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:15', '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'alahan-manastiri': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:15', '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'aya-tekla-yeralti-kilisesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '16:45')]),
    yaz: herGun([Aralik.saat('08:15', '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  // Sayfada ekim hem yaza hem kışa yazılmış; ekimde erken kapanış esas alındı.
  'aziz-pavlus-kilisesi-tarsus': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '17:00', sonGiris: '16:50')]),
    yaz: herGun([Aralik.saat('08:15', '19:00', sonGiris: '18:50')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  // Sayfada ekim hem yaza hem kışa yazılmış; ekimde erken kapanış esas alındı.
  'aziz-pavlus-su-kuyusu': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '17:00', sonGiris: '16:50')]),
    yaz: herGun([Aralik.saat('08:15', '19:00', sonGiris: '18:50')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'tarsus-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00', sonGiris: '16:50')]),
    yaz: herGun([Aralik.saat('08:30', '19:00', sonGiris: '18:45')]),
    yazIlkAy: 4,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'kiz-kalesi-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('10:00', '19:00', sonGiris: '18:30')]),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'kanlidivane': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('10:00', '19:00', sonGiris: '18:30')]),
    yazIlkAy: 4,
    yazSonAy: 10,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'mamure-kalesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('09:00', '20:00', sonGiris: '19:30')]),
    yazIlkAy: 7,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'anemurium': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00', sonGiris: '16:30')]),
    yaz: herGun([Aralik.saat('09:00', '20:00', sonGiris: '19:30')]),
    yazIlkAy: 7,
    yazSonAy: 9,
    kaynak: 'turkishmuseums.com',
    dogrulandi: '30 Aralık 2026',
  ),
  'kirkkasik-bedesteni': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '19:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'islam-bilim-tarihi-muzesi-gaziantep': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    yaz: herGun([Aralik.saat('09:00', '18:00')]),
    kaynak: 'Google Haritalar / Gezimanya',
    dogrulandi: '30 Aralık 2026',
  ),
  'mekki-kutnu': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')]),
    yaz: herGun([Aralik.saat('09:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'yemenici-hayri-usta': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '19:00')],
      2: [Aralik.saat('09:00', '19:00')],
      3: [Aralik.saat('09:00', '19:00')],
      4: [Aralik.saat('09:00', '19:00')],
      5: [Aralik.saat('09:00', '19:00')],
      6: [Aralik.saat('09:00', '19:30')],
      7: [Aralik.saat('09:00', '18:30')],
    },
    yaz: {
      1: [Aralik.saat('09:00', '19:00')],
      2: [Aralik.saat('09:00', '19:00')],
      3: [Aralik.saat('09:00', '19:00')],
      4: [Aralik.saat('09:00', '19:00')],
      5: [Aralik.saat('09:00', '19:00')],
      6: [Aralik.saat('09:00', '19:30')],
      7: [Aralik.saat('09:00', '18:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'orkide-pastanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:00')]),
    yaz: herGun([Aralik.saat('07:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'boztoprak-baklava': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '23:00')]),
    yaz: herGun([Aralik.saat('07:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  'zeki-inal-baklava': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '17:00')],
      2: [Aralik.saat('09:30', '17:00')],
      3: [Aralik.saat('09:30', '17:00')],
      4: [Aralik.saat('09:30', '17:00')],
      5: [Aralik.saat('09:00', '17:00')],
      6: [Aralik.saat('09:00', '16:00')],
    },
    yaz: {
      1: [Aralik.saat('09:00', '17:00')],
      2: [Aralik.saat('09:30', '17:00')],
      3: [Aralik.saat('09:30', '17:00')],
      4: [Aralik.saat('09:30', '17:00')],
      5: [Aralik.saat('09:00', '17:00')],
      6: [Aralik.saat('09:00', '16:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
    not: 'Pazar kapalı.',
    notEn: 'Closed on Sundays.',
  ),
  'kasap-selcuk-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '21:30')]),
    yaz: herGun([Aralik.saat('11:00', '21:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: '30 Aralık 2026',
  ),
  // İstanbul'un köklü yeme içme yerleri (31 Aralık 2026). Kaynakları
  // çelişen ya da saati bulunamayanlara saat yazılmadı.
  'pandeli': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:30', '19:00')], kapaliGunler: {7}),
    kaynak: 'Michelin Rehberi (guide.michelin.com)',
    dogrulandi: _tarih31,
  ),
  'kanaat-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:30')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'yanyali-fehmi-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'sultanahmet-koftecisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '22:30')]),
    kaynak: 'Habertürk, 21 Eylül 2025',
    dogrulandi: _tarih31,
  ),
  'ali-baba-kuru-fasulye': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '21:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'siirt-seref-buryan': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '22:30')], kapaliGunler: {1}),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'uc-yildiz-sekerleme': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '19:30')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'bebek-badem-ezmesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'baylan-kadikoy': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'inci-pastanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'ayaspasa-rus-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:30', '23:30')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  '1924-istanbul': CalismaSaatleri(
    kis: herGun([Aralik.saat('16:00', '23:30')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'mandabatmaz': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '00:00')]),
    kaynak: 'mesprestiges.com',
    dogrulandi: _tarih31,
  ),
  'agora-meyhanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('13:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'beyaz-firin-kadikoy': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:45', '23:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'cemilzade-selamicesme': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:30', '20:00')],
      2: [Aralik.saat('09:30', '20:00')],
      3: [Aralik.saat('09:30', '20:00')],
      4: [Aralik.saat('09:30', '20:00')],
      5: [Aralik.saat('09:30', '20:00')],
      6: [Aralik.saat('09:30', '20:00')],
      7: [Aralik.saat('11:00', '19:00')],
    },
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'yuzyillik-markalar-muzesi': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('10:00', '13:45'), Aralik.saat('14:45', '18:00')],
      kapaliGunler: {1, 7},
    ),
    kaynak: 'yuzyillikmarkalarmuzesi.com',
    dogrulandi: _tarih31,
  ),
  'hasanpasa-firini': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:30', '21:30')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'ciya-sofrasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'fatih-sarmacisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: 'culinarybackstreets.com',
    dogrulandi: _tarih31,
  ),
  'asri-tursucu': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '20:30')],
      2: [Aralik.saat('10:00', '20:30')],
      3: [Aralik.saat('10:00', '20:30')],
      4: [Aralik.saat('10:00', '20:30')],
      5: [Aralik.saat('10:00', '20:30')],
      6: [Aralik.saat('10:00', '20:30')],
      7: [Aralik.saat('12:00', '19:30')],
    },
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'ozcan-tursu': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '20:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'nato-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '16:00')], kapaliGunler: {6, 7}),
    kaynak: 'KÜRE Ansiklopedi',
    dogrulandi: _tarih31,
  ),
  'giritli': CalismaSaatleri(
    kis: herGun([Aralik.saat('13:00', '00:00')]),
    kaynak: 'Michelin Rehberi',
    dogrulandi: _tarih31,
  ),
  'antiochia': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '23:00')], kapaliGunler: {7}),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'hacapuri-kadikoy': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('10:30', '21:00')],
      3: [Aralik.saat('10:30', '21:00')],
      4: [Aralik.saat('10:30', '21:00')],
      5: [Aralik.saat('10:30', '21:00')],
      6: [Aralik.saat('10:30', '21:00')],
      7: [Aralik.saat('09:30', '21:00')],
    },
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'dubb-indian': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '22:30')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'cok-cok-thai': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '23:00')]),
    kaynak: 'Michelin Rehberi',
    dogrulandi: _tarih31,
  ),
  'pizzeria-pera': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('12:00', '15:30'), Aralik.saat('17:00', '22:30')],
      2: [Aralik.saat('12:00', '15:30'), Aralik.saat('17:00', '22:30')],
      3: [Aralik.saat('12:00', '15:30'), Aralik.saat('17:00', '22:30')],
      4: [Aralik.saat('12:00', '15:30'), Aralik.saat('17:00', '22:30')],
      5: [Aralik.saat('12:00', '15:30'), Aralik.saat('17:00', '22:30')],
      6: [Aralik.saat('12:00', '22:30')],
    },
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'kafe-ara': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '23:30')],
      2: [Aralik.saat('09:00', '23:30')],
      3: [Aralik.saat('09:00', '23:30')],
      4: [Aralik.saat('09:00', '23:30')],
      5: [Aralik.saat('09:00', '23:30')],
      6: [Aralik.saat('10:00', '23:30')],
      7: [Aralik.saat('10:00', '23:30')],
    },
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'neolokal': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('18:00', '01:00')],
      3: [Aralik.saat('18:00', '01:00')],
      4: [Aralik.saat('18:00', '01:00')],
      5: [Aralik.saat('18:00', '01:00')],
      6: [Aralik.saat('18:00', '01:00')],
    },
    kaynak: 'Michelin Rehberi',
    dogrulandi: _tarih31,
  ),
  'omac-gaziantep': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '17:00')],
      2: [Aralik.saat('09:00', '17:00')],
      3: [Aralik.saat('09:00', '17:00')],
      4: [Aralik.saat('09:00', '17:00')],
      5: [Aralik.saat('09:00', '17:00')],
      6: [Aralik.saat('09:00', '17:00')],
      7: [Aralik.saat('09:00', '14:00')],
    },
    kaynak: 'omacgaziantep.com',
    dogrulandi: _tarih31,
  ),
  'kerebicci-hayri-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:15', '21:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'bedii-usta-tarsus': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'kiremithane-mersin': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'kelebek-restoran': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '01:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'kocak-baklava': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 6; g++) g: [Aralik.saat('07:00', '23:00')],
      7: [Aralik.saat('08:00', '23:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'durumcu-recep-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'durumcu-habes': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:30', '19:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'cigerci-ali-haydar': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '09:30')], kapaliGunler: {1, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'kusbeoglu-dukkani': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'sofioglu-tarsus': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '22:30')],
      for (var g = 2; g <= 7; g++) g: [Aralik.saat('08:00', '22:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'sekerci-hasan-yozgat': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:30')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'sekerci-akif': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '20:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'havana-pasta-gofret': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'tarsuslu-murat-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '18:30')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'yogurtcu-zekeriya': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 5; g++) g: [Aralik.saat('07:00', '20:00')],
      6: [Aralik.saat('08:00', '20:00')],
      7: [Aralik.saat('12:00', '18:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'balikci-sabahattin': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'ali-baba-balik': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'kor-agop': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '02:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'cumhuriyet-meyhanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'donerci-sahin-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '17:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'day-day-pastanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '16:00')], kapaliGunler: {5, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'halil-lahmacun': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:30', '20:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'karadeniz-doner': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '18:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'petek-tursulari': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:30')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'selvi-restoran': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '23:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'emek-kafe': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'itimat-sekercisi': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 6; g++) g: [Aralik.saat('07:30', '18:30')],
      7: [Aralik.saat('07:30', '17:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'ustun-palmie': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'savoy-pastanesi': CalismaSaatleri(
    kis: {
      for (var g = 1; g <= 6; g++) g: [Aralik.saat('07:00', '22:00')],
      7: [Aralik.saat('07:30', '22:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih01,
  ),
  'filibe-koftecisi': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '21:00')],
      2: [Aralik.saat('10:30', '21:00')],
      3: [Aralik.saat('10:30', '21:00')],
      4: [Aralik.saat('10:30', '21:00')],
      5: [Aralik.saat('10:30', '22:00')],
      6: [Aralik.saat('10:30', '22:00')],
    },
    kaynak: 'Habertürk, 21 Eylül 2025',
    dogrulandi: _tarih31,
  ),
  'haci-bekir-bahcekapi': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:00', '20:00')],
      2: [Aralik.saat('08:00', '20:00')],
      3: [Aralik.saat('08:00', '20:00')],
      4: [Aralik.saat('08:00', '20:00')],
      5: [Aralik.saat('08:00', '20:00')],
      6: [Aralik.saat('08:00', '20:00')],
      7: [Aralik.saat('09:00', '20:00')],
    },
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'altan-sekerleme': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:30', '19:00')],
      2: [Aralik.saat('08:30', '19:00')],
      3: [Aralik.saat('08:30', '19:00')],
      4: [Aralik.saat('08:30', '19:00')],
      5: [Aralik.saat('08:30', '19:00')],
      6: [Aralik.saat('08:30', '19:00')],
      7: [Aralik.saat('10:00', '18:00')],
    },
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  // İstanbul'un doğusu, kuzeyi ve Adalar (31 Aralık 2026).
  'osm-r14772149': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    kaynak: 'visit.istanbul',
    dogrulandi: _tarih31,
  ),
  'osm-n12312733427': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    kaynak: 'İBB Kütüphane ve Müzeler (ataturkkitapligi.ibb.gov.tr)',
    dogrulandi: _tarih31,
  ),
  'osm-w746217504': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '16:00')], kapaliGunler: {7}),
    kaynak: 'istanbul.com',
    dogrulandi: _tarih31,
  ),
  'osm-n13849744569': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '19:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-n8071687535': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-n13421558723': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '22:00')], kapaliGunler: {2}),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-w957567564': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-w239828609': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-n12306783601': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '20:00')]),
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-n12456058886': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('08:30', '17:00')],
      3: [Aralik.saat('08:30', '17:00')],
      4: [Aralik.saat('08:30', '17:00')],
      5: [Aralik.saat('08:30', '17:00')],
      6: [Aralik.saat('09:30', '18:00')],
      7: [Aralik.saat('09:30', '18:00')],
    },
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'osm-w1120989069': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:30', '17:00')],
      2: [Aralik.saat('08:30', '17:00')],
      3: [Aralik.saat('08:30', '17:00')],
      4: [Aralik.saat('08:30', '17:00')],
      5: [Aralik.saat('08:30', '17:00')],
      6: [Aralik.saat('09:30', '18:00')],
      7: [Aralik.saat('09:30', '18:00')],
    },
    kaynak: _osm,
    dogrulandi: _tarih31,
  ),
  'kiz-kulesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00', sonGiris: '17:00')]),
    kaynak: 'istanbul.com',
    dogrulandi: _tarih31,
    not: 'Salacak ve Karaköy\'den tekne kalkıyor; son dönüş 17.45. Kötü havada seferler değişebilir.',
    notEn: 'Boats leave from Salacak and Karaköy; the last one back is at 17:45. Sailings may change in bad weather.',
  ),
  'kilic-ali-pasa-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '16:00'), Aralik.saat('16:45', '23:30')]),
    kaynak: 'kilicalipasahamami.com',
    dogrulandi: _tarih31,
    not: '08.00-16.00 kadınlara, 16.45-23.30 erkeklere açık.',
    notEn: 'Women 08:00-16:00, men 16:45-23:30.',
  ),
  'zeyrek-cinili-hamam': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: 'zeyrekcinilihamam.com',
    dogrulandi: _tarih31,
    not:
        'Bunlar hamamın saatleri. Müze her gün 10.00-18.00; perşembe ücretsiz.',
    notEn: 'These are the hammam hours. The museum is open daily 10:00-18:00; free on Thursdays.',
  ),
  'cemberlitas-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:00', '00:00')]),
    kaynak: 'Time Out İstanbul (timeout.com)',
    dogrulandi: _tarih31,
  ),
  'galatasaray-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: 'Time Out İstanbul (timeout.com)',
    dogrulandi: _tarih31,
  ),
  'perili-kosk': CalismaSaatleri(
    kis: {
      6: [Aralik.saat('10:00', '19:00', sonGiris: '18:00')],
      7: [Aralik.saat('10:00', '19:00', sonGiris: '18:00')],
    },
    kaynak: 'nomadotravel.app; timeout.com',
    dogrulandi: _tarih31,
    not: 'Hafta içi ofis; yalnız cumartesi ve pazar gezilir.',
    notEn:
        'An office on weekdays; it can be visited only on Saturday and Sunday.',
  ),
  'casa-botter': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '19:00')], kapaliGunler: {1}),
    kaynak: 'İBB Kütüphane ve Müzeler (ataturkkitapligi.ibb.gov.tr)',
    dogrulandi: _tarih31,
  ),
  'bulgur-palas': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '19:00')], kapaliGunler: {1}),
    kaynak: 'İBB Kütüphane ve Müzeler (ataturkkitapligi.ibb.gov.tr)',
    dogrulandi: _tarih31,
    not: 'Sergi değişirken kısa süre kapanabiliyor.',
    notEn: 'It may close briefly while exhibitions change.',
  ),
  'feshane': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '20:00')], kapaliGunler: {1}),
    kaynak: 'İBB Kütüphane ve Müzeler (ataturkkitapligi.ibb.gov.tr)',
    dogrulandi: _tarih31,
  ),
  'ayasofya-tarih-deneyim-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '19:00')]),
    kaynak: 'turkishmuseums.com',
    dogrulandi: _tarih31,
  ),
  'orhan-kemal-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '17:30')], kapaliGunler: {7}),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'haci-abdullah-lokantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')]),
    kaynak: 'Time Out İstanbul (timeout.com)',
    dogrulandi: _tarih31,
  ),
  'hunkar-nisantasi': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:30', '22:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'develi-samatya': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'goreme-muhallebicisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _google,
    dogrulandi: _tarih31,
  ),
  'matbah': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:30')]),
    kaynak: 'Time Out İstanbul (timeout.com)',
    dogrulandi: _tarih31,
  ),
  'hayvore': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '23:00')]),
    kaynak: 'foodle.pro',
    dogrulandi: _tarih31,
  ),
  'sehzade-cag-kebap': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '22:30')],
      2: [Aralik.saat('10:00', '22:30')],
      3: [Aralik.saat('10:00', '22:30')],
      4: [Aralik.saat('10:00', '22:30')],
      5: [Aralik.saat('10:00', '22:30')],
      6: [Aralik.saat('10:00', '22:30')],
      7: [Aralik.saat('11:00', '22:00')],
    },
    kaynak: 'foodle.pro',
    dogrulandi: _tarih31,
  ),
  'jash': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('11:00', '00:00')],
      2: [Aralik.saat('11:00', '00:00')],
      3: [Aralik.saat('11:00', '00:00')],
      4: [Aralik.saat('11:00', '00:00')],
      5: [Aralik.saat('11:00', '00:00')],
      6: [Aralik.saat('11:00', '00:00')],
      7: [Aralik.saat('09:30', '00:00')],
    },
    kaynak: 'Time Out İstanbul (timeout.com)',
    dogrulandi: _tarih31,
  ),
  'karakoy-gulluoglu': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('07:00', '01:00')],
      2: [Aralik.saat('07:00', '01:00')],
      3: [Aralik.saat('07:00', '01:00')],
      4: [Aralik.saat('07:00', '01:00')],
      5: [Aralik.saat('07:00', '01:00')],
      6: [Aralik.saat('08:00', '01:00')],
      7: [Aralik.saat('08:00', '01:00')],
    },
    kaynak: 'galatahub.com',
    dogrulandi: _tarih31,
  ),
  'kosk-kebap': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'katmerci-abdo-usta': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'cafer-erol-kadikoy': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'sariyer-borekcisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '23:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kanlica-ismail-aga-kahvesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'hafiz-mustafa-bahcekapi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '01:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'nuri-toplar': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('07:00', '19:30')],
      2: [Aralik.saat('07:00', '19:30')],
      3: [Aralik.saat('07:00', '19:30')],
      4: [Aralik.saat('07:00', '19:30')],
      5: [Aralik.saat('07:00', '19:30')],
      6: [Aralik.saat('07:00', '19:30')],
      7: [Aralik.saat('09:00', '18:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'safa-meyhanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '00:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'yesilkoy-roma-dondurmacisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '01:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'karakoy-ozsut': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kuzguncuk-firini': CalismaSaatleri(
    kis: herGun([Aralik.saat('06:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'odabasi-ciborekcisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '18:00')], kapaliGunler: {5}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Cuma günü kapalı görünüyor; gideceksen önce ara.',
    notEn: 'It appears to be closed on Fridays; call before you go.',
  ),
  'madam-despina': CalismaSaatleri(
    kis: herGun([Aralik.saat('13:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'taksim-maksemi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'ebristan': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '17:30')],
      2: [Aralik.saat('09:00', '17:30')],
      3: [Aralik.saat('09:00', '17:30')],
      4: [Aralik.saat('09:00', '17:30')],
      5: [Aralik.saat('09:00', '17:30')],
      6: [Aralik.saat('09:00', '17:30')],
      7: [Aralik.saat('09:00', '18:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'caferaga-medresesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'fenerbahce-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '16:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Stadyum turuyla birlikte geziliyor; maç günleri değişebilir.',
    notEn:
        'Visited together with the stadium tour; it may change on match days.',
  ),
  'nakipoglu-kamera-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'catalca-mubadele-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'istanbul-su-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'beykoz-cam-billur-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'zofia-rizi-ani-evi': CalismaSaatleri(
    kis: herGun(
      [Aralik.saat('10:00', '13:00'), Aralik.saat('14:00', '17:00')],
      kapaliGunler: {1, 2, 3, 4, 5},
    ),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'sait-faik-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:30', '16:30')], kapaliGunler: {1, 2}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'besiktas-kedi-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kartal-masal-muzesi': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('08:30', '17:00')],
      3: [Aralik.saat('08:30', '17:00')],
      4: [Aralik.saat('08:30', '17:00')],
      5: [Aralik.saat('08:30', '17:00')],
      6: [Aralik.saat('09:00', '17:00')],
      7: [Aralik.saat('09:00', '17:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'turhan-muzesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '16:30')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'mersin-ataturk-evi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '16:30')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w260976707': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w303491953': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n11421909485': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n6781245102': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n12067075329': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:45')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n2447596593': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '19:00')],
      2: [Aralik.saat('08:00', '21:00')],
      3: [Aralik.saat('08:00', '21:00')],
      4: [Aralik.saat('08:00', '21:00')],
      5: [Aralik.saat('08:00', '21:00')],
      6: [Aralik.saat('08:00', '21:00')],
      7: [Aralik.saat('08:00', '21:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w1159054863': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:30', '20:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w1526122192': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n4535633095': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n4550664590': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n5288048362': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '21:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n10197481592': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n12103960362': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:30')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w244121058': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w550794811': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '21:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w589328110': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w957567566': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('10:00', '19:00')],
      2: [Aralik.saat('08:00', '21:00')],
      3: [Aralik.saat('08:00', '21:00')],
      4: [Aralik.saat('08:00', '21:00')],
      5: [Aralik.saat('08:00', '21:00')],
      6: [Aralik.saat('08:00', '21:00')],
      7: [Aralik.saat('08:00', '21:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w976859112': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '20:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w1216656156': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '21:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n12750032727': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:00', '21:00')],
      2: [Aralik.saat('08:00', '21:00')],
      3: [Aralik.saat('08:00', '21:00')],
      4: [Aralik.saat('08:00', '21:00')],
      5: [Aralik.saat('08:00', '21:00')],
      6: [Aralik.saat('08:00', '20:30')],
      7: [Aralik.saat('09:00', '20:30')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w1102509232': CalismaSaatleri(
    kis: herGun([Aralik.saat('12:00', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n6260682189': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n6662592985': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:15')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n11790117569': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n13040486382': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w973333876': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'yerebatan-sarnici': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30'), Aralik.saat('19:30', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: '19.30-22.00 gece gezisi; bileti ayrı.',
    notEn: '19:30-22:00 is the evening visit with a separate ticket.',
  ),
  'kariye-camii': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Cami olarak kullanılıyor; namaz vakitlerinde ve cuma günü girilemeyebilir.',
    notEn: 'It is used as a mosque; you may not be able to enter at prayer times and on Fridays.',
  ),
  'binbirdirek-sarnici': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '17:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Özel etkinlik günlerinde kapanabiliyor.',
    notEn: 'It may close for private events.',
  ),
  'cagaloglu-hamami': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '22:00')],
      2: [Aralik.saat('09:00', '22:00')],
      3: [Aralik.saat('09:00', '22:00')],
      4: [Aralik.saat('09:00', '22:00')],
      5: [Aralik.saat('09:00', '23:00')],
      6: [Aralik.saat('09:00', '23:00')],
      7: [Aralik.saat('09:00', '23:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'yedikule-hisari': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'hurrem-sultan-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'suleymaniye-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'yenikapi-mevlevihanesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:30')], kapaliGunler: {6, 7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'sahaflar-carsisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:30', '18:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w25512785': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w569917144': CalismaSaatleri(
    kis: herGun([Aralik.saat('11:00', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'gumruk-hani': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '19:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'hisvahan': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'bakircilar-carsisi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '20:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kemikli-bedesten': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '19:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'tutun-hani-gaziantep': CalismaSaatleri(
    kis: herGun([Aralik.saat('10:00', '23:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'millet-hani': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'karkamis-antik-kenti': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'sen-antuan-kilisesi': CalismaSaatleri(
    kis: {
      2: [Aralik.saat('09:00', '17:00')],
      3: [Aralik.saat('09:00', '17:00')],
      4: [Aralik.saat('09:00', '17:00')],
      5: [Aralik.saat('09:00', '17:00')],
      6: [Aralik.saat('09:00', '17:00')],
      7: [Aralik.saat('14:30', '17:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Pazar sabahı ayin var.',
    notEn: 'There is a service on Sunday mornings.',
  ),
  'buyuk-valide-han': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('06:00', '20:00')],
      2: [Aralik.saat('06:00', '20:00')],
      3: [Aralik.saat('06:00', '20:00')],
      4: [Aralik.saat('06:00', '20:00')],
      5: [Aralik.saat('06:00', '20:00')],
      6: [Aralik.saat('08:00', '20:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'moda-iskelesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '21:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'İskeledeki kütüphanenin saatleri.',
    notEn: 'Hours of the library in the pier building.',
  ),
  'ii-mahmud-turbesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '18:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'telli-baba': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('09:00', '17:00')],
      2: [Aralik.saat('09:00', '17:00')],
      3: [Aralik.saat('09:00', '17:00')],
      4: [Aralik.saat('09:00', '17:00')],
      5: [Aralik.saat('09:00', '17:00')],
      6: [Aralik.saat('09:00', '17:00')],
      7: [Aralik.saat('09:00', '18:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'naib-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('05:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'sire-hani': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kurkcu-hani-gaziantep': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:15', '19:00')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'budeyri-hani': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'yuzukcu-hani': CalismaSaatleri(
    kis: {
      1: [Aralik.saat('08:00', '19:30')],
      2: [Aralik.saat('08:00', '19:30')],
      3: [Aralik.saat('08:00', '19:30')],
      4: [Aralik.saat('08:00', '19:30')],
      5: [Aralik.saat('08:00', '19:30')],
      6: [Aralik.saat('08:00', '19:30')],
      7: [Aralik.saat('10:00', '18:00')],
    },
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'kurkcu-han': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '18:30')], kapaliGunler: {7}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'narmanli-han': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'pierre-loti-tepesi': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
    not: 'Tepedeki kahvenin saatleri; tepe her saat açık.',
    notEn: 'Hours of the café; the hill itself is open at any hour.',
  ),
  'cihangir-simit-firini': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'rami-kislasi': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'cicek-pasaji': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'cengelkoy-cinaralti': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  // Çinili Köşk, Arkeoloji Müzeleri'nin parçası; aynı bilet ve saat.
  'cinili-kosk': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '18:30', sonGiris: '17:30')]),
    yaz: herGun([Aralik.saat('09:00', '21:00', sonGiris: '20:00')]),
    yazIlkAy: 5,
    yazSonAy: 9,
    kaynak: 'muze.gov.tr',
    dogrulandi: _tarih,
  ),
  'sahmeran-hamami': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:30')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'eshab-i-kehf-tarsus': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:00', '19:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w516901046': CalismaSaatleri(
    kis: herGun([Aralik.saat('08:30', '17:00')], kapaliGunler: {1}),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w569310851': CalismaSaatleri(
    kis: herGun([Aralik.saat('07:00', '22:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w883967369': CalismaSaatleri(
    kis: herGun([Aralik.saat('09:00', '00:00')]),
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'gulhane-parki': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-r20448972': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-n9062385891': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
  'osm-w1356249623': const CalismaSaatleri.herZamanAcik(
    kaynak: _googleHaritalar,
    dogrulandi: _tarih31,
  ),
};
