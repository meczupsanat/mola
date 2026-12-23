// OpenStreetMap'ten gelen yerlerin giriş ücretleri, her biri müzenin kendi
// sitesinden (22-23 Aralık 2026). Millî Saraylar'a bağlı yerler
// millisaraylar.gov.tr'deki kendi sayfasından (23 Aralık 2026).
// Ücretler sık değişir; kaynağıyla birlikte gösterilir.

/// Yerin kimliği: (Türkçe, İngilizce) ücret yazısı.
const Map<String, (String, String)> ucretEkleri = {
  'osm-n554083364': (
    'Tam 450 TL, indirimli (öğretmen, 65 yaş üstü, 18 yaş üstü öğrenci) '
        '330 TL, öğrenci 225 TL. Salı günleri, 12 yaş ve altı ile engelli '
        'ziyaretçi ve bir refakatçisi ücretsiz. (sakipsabancimuzesi.org, '
        'Aralık 2026)',
    'Full 450 TL, concession (teachers, 65+, students over 18) 330 TL, '
        'student 225 TL. Free on Tuesdays, for children 12 and under, and '
        'for disabled visitors with one companion. (sakipsabancimuzesi.org, '
        'December 2026)',
  ),
  'osm-w112676117': (
    'Tam 450 TL, öğrenci, öğretmen ve 60 yaş üstü 250 TL. Cuma 18.00-22.00 '
        'herkese, çarşamba öğrencilere ücretsiz; 12 yaş ve altı ile engelli '
        'ziyaretçi ve bir refakatçisi ücretsiz. (peramuseum.org, Aralık 2026)',
    'Full 450 TL; students, teachers and 60+ 250 TL. Free for everyone on '
        'Fridays 18:00-22:00 and for students on Wednesdays; free for '
        'children 12 and under and for disabled visitors with one companion. '
        '(peramuseum.org, December 2026)',
  ),
  'osm-n3279398393': (
    'T.C. vatandaşına 400 TL (öğrenci, öğretmen, 65 yaş üstü 200 TL), '
        'yabancıya 800 TL. 12 yaş altı ve engelli ziyaretçi ücretsiz. '
        '(masumiyetmuzesi.org, Aralık 2026)',
    'Turkish citizens 400 TL (students, teachers, 65+ 200 TL), foreign '
        'visitors 800 TL. Free for children under 12 and disabled visitors. '
        '(masumiyetmuzesi.org, December 2026)',
  ),
  'osm-n1352425761': (
    'Tam 330 TL. 6 yaş ve altı, engelli ziyaretçi ve bir yakını, 65 yaş '
        'üstü T.C. vatandaşı ücretsiz; ücretsiz bilet yalnız gişeden. '
        '(miniaturk.com.tr, Aralık 2026)',
    'Full 330 TL. Free for children 6 and under, disabled visitors with one '
        'relative, and Turkish citizens 65+; free tickets only at the booth. '
        '(miniaturk.com.tr, December 2026)',
  ),
  'osm-w1153649968': (
    'Tam 330 TL, öğrenci ve öğretmen 90 TL, yabancıya 900 TL. '
        '(panoramikmuze.com, Aralık 2026)',
    'Full 330 TL, students and teachers 90 TL, foreign visitors 900 TL. '
        '(panoramikmuze.com, December 2026)',
  ),
  'topkapi-sarayi': (
    'Saray, Harem ve Aya İrini kombine bilet: T.C. vatandaşına 500 TL, yabancıya 2.750 TL, indirimli 250 TL. Yalnız Harem 400 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Combined ticket for the palace, Harem and Hagia Irene: Turkish citizens 500 TL, foreign visitors 2,750 TL, discounted 250 TL. Harem alone 400 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'aya-irini': (
    'T.C. vatandaşına 350 TL, yabancıya 1.050 TL, indirimli 150 TL; Topkapı kombine biletine dahil. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 350 TL, foreign visitors 1,050 TL, discounted 150 TL; included in the Topkapı combined ticket. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-w61736367': (
    'T.C. vatandaşına 200 TL, yabancıya 800 TL, indirimli 100 TL, yalnız bahçe 100 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 200 TL, foreign visitors 800 TL, discounted 100 TL, garden only 100 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-w230687140': (
    'Kasır: T.C. vatandaşına 120 TL, yabancıya 300 TL, indirimli 60 TL. Mesire alanı 250 TL, 12 yaş altına ücretsiz. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Pavilion: Turkish citizens 120 TL, foreign visitors 300 TL, discounted 60 TL. Picnic grounds 250 TL, free under 12. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-w312484207': (
    'T.C. vatandaşına 100 TL, yabancıya 280 TL, indirimli 50 TL, yalnız bahçe 60 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 100 TL, foreign visitors 280 TL, discounted 50 TL, garden only 60 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-w48733129': (
    'T.C. vatandaşına 80 TL, yabancıya 280 TL, indirimli 50 TL, yalnız bahçe 50 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 80 TL, foreign visitors 280 TL, discounted 50 TL, garden only 50 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-w175523076': (
    'T.C. vatandaşına 200 TL, yabancıya 600 TL, indirimli 100 TL; yalnız bahçe 100 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 200 TL, foreign visitors 600 TL, discounted 100 TL; garden only 100 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-n6180706492': (
    'T.C. vatandaşına 80 TL, yabancıya 280 TL, indirimli 50 TL. 0-6 yaş ücretsiz; 7-25 yaş öğrenciye indirimli bilet. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish citizens 80 TL, foreign visitors 280 TL, discounted 50 TL. Free for ages 0-6; discounted tickets for students aged 7-25. (millisaraylar.gov.tr, December 2026)',
  ),
  'osm-n3254468506': (
    'Ücretsiz. (Kültür ve Turizm Bakanlığı tarife listesi, Aralık 2026)',
    'Free. (Ministry of Culture and Tourism price list, December 2026)',
  ),
};
