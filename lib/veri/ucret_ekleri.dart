// OpenStreetMap'ten gelen yerlerin giriş ücretleri, her biri müzenin kendi
// sitesinden (22-23 Aralık 2026). Millî Saraylar'a bağlı yerler
// millisaraylar.gov.tr'deki kendi sayfasından (23 Aralık 2026).
// Ücretler sık değişir; kaynağıyla birlikte gösterilir.

/// Yerin kimliği: (Türkçe, İngilizce) ücret yazısı.
const Map<String, (String, String)> ucretEkleri = {
  'osm-w324022454': (
    'Yerli ziyaretçi 175 TL, yabancı 900 TL, 7-25 yaş öğrenci 60 TL. 0-6 yaş ücretsiz. Müzekart Harem, Hasbahçe ve Küçük Mabeyn dışında geçer. (millisaraylar.gov.tr, Aralık 2026)',
    'Turkish visitors 175 TL, foreign visitors 900 TL, students aged 7-25 60 TL. Free for ages 0-6. Museum Pass valid except in the Harem, Hasbahçe and Küçük Mabeyn. (millisaraylar.gov.tr, December 2026)',
  ),
  'yildiz-porselen-fabrikasi': (
    'El dekor bölümü: yerli ziyaretçi 100 TL, yabancı 300 TL, indirimli 50 TL. (millisaraylar.gov.tr, Aralık 2026)',
    'Hand-decoration section: Turkish visitors 100 TL, foreign visitors 300 TL, discounted 50 TL. (millisaraylar.gov.tr, December 2026)',
  ),
  'deniz-canlilari-muzesi': (
    'Ücretsiz. (Google Haritalar, Ocak 2027)',
    'Free. (Google Maps, January 2027)',
  ),
  'kandilli-rasathanesi-muzesi': (
    'Ücretsiz; randevuyla ziyaret edilir. (Boğaziçi Üniversitesi, Aralık 2026)',
    'Free; visits by appointment. (Boğaziçi University, December 2026)',
  ),
  // Cami; ücret yalnız yabancı ziyaretçinin girdiği üst kat için. T.C.
  // vatandaşının üst kat ücreti resmî kaynakta bulunamadı.
  'ayasofya': (
    'İbadet ücretsiz, üst kat yabancı ziyaretçi 25 €. (istanbul.com, Ekim '
        '2026)',
    'Free for worship, upper floor €25 for foreign visitors. (istanbul.com, '
        'October 2026)',
  ),
  'osm-w498861869': (
    'Yetişkin 60 TL; sanat tarihi, arkeoloji ve müzecilik öğrencileri 30 TL. 18 yaş altı ve 65 yaş üstü T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 60 TL; art history, archaeology and museum studies students 30 TL. Free for Turkish citizens under 18 and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'hafiza-15-temmuz': (
    'Giriş ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Free entry. (turkishmuseums.com, December 2026)',
  ),
  'osm-w103339340': (
    'Yetişkin 200 TL, yabancı ziyaretçi 15 €. 18 yaş altı ve 65 yaş üstü T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €15. Free for Turkish citizens under 18 and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'arkeoloji-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 4 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €4. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'zeugma-mozaik-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 12 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €12. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'osm-w165718178': (
    'Yetişkin 200 TL, yabancı ziyaretçi 7 €; sanat tarihi, arkeoloji ve '
        'müzecilik öğrencileri 50 TL. 18 yaş altı ve 65 yaş üstü T.C. '
        'vatandaşları ücretsiz. Bazı bölümleri restorasyonda. '
        '(turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €7; art history, archaeology and museum '
        'studies students 50 TL. Free for Turkish citizens under 18 and 65 and '
        'over. Some sections are under restoration. (turkishmuseums.com, '
        'December 2026)',
  ),
  'osm-w23236783': (
    'Yetişkin 300 TL, yabancı ziyaretçi 30 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 300 TL, foreign visitors €30. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'osm-r7318154': (
    'Yetişkin 200 TL, yabancı ziyaretçi 6 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. Pazartesi kapalı. (turkishmuseums.com, '
        'Aralık 2026)',
    'Adults 200 TL, foreign visitors €6. Free for Turkish citizens under 18 '
        'and 65 and over. Closed on Mondays. (turkishmuseums.com, December '
        '2026)',
  ),
  'osm-n5113620695': (
    'Yetişkin 200 TL, yabancı ziyaretçi 10 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €10. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'mersin-arkeoloji-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 4 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €4. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'zeugma-antik-kenti': (
    'Yetişkin 200 TL, yabancı ziyaretçi 5 €. 8-18 yaş ve 65 yaş üstü T.C. '
        'vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €5. Free for Turkish citizens aged 8 to '
        '18 and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'mersin-deniz-muzesi': (
    'Yetişkin 90 TL. 65 yaş üstü T.C. vatandaşı ve bazı ziyaretçi grupları '
        'ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 90 TL. Free for Turkish citizens aged 65 and over and some other '
        'visitor groups. (turkishmuseums.com, December 2026)',
  ),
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
  'osm-w1112132469': (
    'Yetişkin 450 TL; Müzekart+ ve Museum Pass sahiplerine 300 TL; öğrenci 100 TL. Öğretmen, 65 yaş üstü, engelli ziyaretçi ve 7 yaş altına ücretsiz. (sadberkhanimmuzesi.org.tr, Aralık 2026)',
    'Adults 450 TL; 300 TL for Müzekart+ and Museum Pass holders; students 100 TL. Free for teachers, over-65s, disabled visitors and children under 7. (sadberkhanimmuzesi.org.tr, December 2026)',
  ),
  'osm-n5081442512': (
    'Tam 300 TL, indirimli 150 TL. Perşembe günleri tüm öğrencilere ücretsiz; Müzekart+ ile yılda bir kez ücretsiz. (rhm.org.tr, Aralık 2026)',
    'Full 300 TL, discounted 150 TL. Free for all students on Thursdays; free once a year with Müzekart+. (rhm.org.tr, December 2026)',
  ),
  'osm-n9698150917': (
    'Sergi girişi tam 450 TL, 65 yaş üstü ve öğretmene 250 TL. 24 yaş altına ve engelli ziyaretçiye ücretsiz; Perşembe günleri herkese ücretsiz. (arter.org.tr, Aralık 2026)',
    'Exhibition entry 450 TL, 250 TL for over-65s and teachers. Free under 24 and for disabled visitors; free for everyone on Thursdays. (arter.org.tr, December 2026)',
  ),
  'osm-n12395478630': (
    'Gişede tam 550 TL, indirimli 440 TL (7-25 yaş öğrenci, 3 yaş üstü çocuk); internetten 330 TL. (istanbulrobotmuzesi.com, Aralık 2026)',
    'At the desk 550 TL, reduced 440 TL (students aged 7-25, children over 3); 330 TL online. (istanbulrobotmuzesi.com, December 2026)',
  ),
  'osm-n5112732265': (
    'Ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Free. (turkishmuseums.com, December 2026)',
  ),
  'osm-w260976707': (
    'Ücretsiz. (isbank.com.tr, Aralık 2026)',
    'Free. (isbank.com.tr, December 2026)',
  ),
  'osm-w685291099': (
    'Ücretsiz; yalnız rehberli turlar ücretli. (santralistanbul.org, Aralık 2026)',
    'Free; only guided tours are paid. (santralistanbul.org, December 2026)',
  ),
  'osm-n11985288314': (
    'Ücretsiz. (aragulermuzesi.com, Aralık 2026)',
    'Free. (aragulermuzesi.com, December 2026)',
  ),
  'osm-w573564519': (
    'Tam 350 TL; 3 yaş üstü çocuk, öğrenci, öğretmen ve 65 yaş üstüne 200 TL. (istanbuloyuncakmuzesi.com, Aralık 2026)',
    'Full 350 TL; 200 TL for children over 3, students, teachers and over-65s. (istanbuloyuncakmuzesi.com, December 2026)',
  ),
  'cennet-cehennem-obruklari': (
    'Yetişkin 200 TL, yabancı ziyaretçi 12 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €12. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'astim-magarasi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 12 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €12. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'narlikuyu-mozaik-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'silifke-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'uzuncaburc-diocaesarea': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'aziz-pavlus-kilisesi-tarsus': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'aziz-pavlus-su-kuyusu': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'tarsus-muzesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'kiz-kalesi-mersin': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'kanlidivane': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'mamure-kalesi': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'anemurium': (
    'Yetişkin 200 TL, yabancı ziyaretçi 3 €. 18 yaş altı ve 65 yaş üstü '
        'T.C. vatandaşları ücretsiz. (turkishmuseums.com, Aralık 2026)',
    'Adults 200 TL, foreign visitors €3. Free for Turkish citizens under 18 '
        'and 65 and over. (turkishmuseums.com, December 2026)',
  ),
  'alahan-manastiri': (
    'Ücretsiz. (Kültür ve Turizm Bakanlığı 2027 tarife listesi, Aralık 2026)',
    'Free. (Ministry of Culture and Tourism 2027 price list, December 2026)',
  ),
  'aya-tekla-yeralti-kilisesi': (
    'Ücretsiz. (Kültür ve Turizm Bakanlığı 2027 tarife listesi, Aralık 2026)',
    'Free. (Ministry of Culture and Tourism 2027 price list, December 2026)',
  ),
  'silifke-ataturk-evi': (
    'Ücretsiz. (muze.gov.tr, Aralık 2026)',
    'Free. (muze.gov.tr, December 2026)',
  ),
  'yesemek-tas-ocagi': (
    'Ücretsiz. (muze.gov.tr, Aralık 2026)',
    'Free. (muze.gov.tr, December 2026)',
  ),
  'islam-bilim-tarihi-muzesi-gaziantep': (
    'Ücretsiz. (Google Haritalar / Gezimanya, Aralık 2026)',
    'Free. (Google Maps / Gezimanya, December 2026)',
  ),
};
