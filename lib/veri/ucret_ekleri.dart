// OpenStreetMap'ten gelen yerlerin giriş ücretleri, her biri müzenin kendi
// sitesinden (22-23 Aralık 2026). Bakanlık ve Müzekart dışındaki müzeler.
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
};
