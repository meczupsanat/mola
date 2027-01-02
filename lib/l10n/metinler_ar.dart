// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'metinler.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class MetinlerAr extends Metinler {
  MetinlerAr([String locale = 'ar']) : super(locale);

  @override
  String yilinMolaSi0(Object p0) {
    return 'عامك مع MOLA: $p0';
  }

  @override
  String m0KmYurudum(Object p0) {
    return 'مشيت $p0 كم';
  }

  @override
  String m0YerKesfettim(Object p0) {
    return 'اكتشفت $p0 مكانًا';
  }

  @override
  String enCokDolastigimSemt0(Object p0) {
    return 'الحي الذي تجولت فيه أكثر: $p0';
  }

  @override
  String ilkDuragim0(Object p0) {
    return 'محطتي الأولى: $p0';
  }

  @override
  String get sut => 'حليب';

  @override
  String get yumurta => 'بيض';

  @override
  String get kuruyemis => 'مكسرات';

  @override
  String get yerFistigi => 'فول سوداني';

  @override
  String get susam => 'سمسم';

  @override
  String get soya => 'صويا';

  @override
  String get balik => 'سمك';

  @override
  String get kabukluDenizUrunu => 'قشريات';

  @override
  String get yumusakca => 'رخويات';

  @override
  String get kereviz => 'كرفس';

  @override
  String get hardal => 'خردل';

  @override
  String get sulfit => 'كبريتيت';

  @override
  String get aciBakla => 'ترمس';

  @override
  String get et => 'لحم';

  @override
  String get tekerlekliSandalyeyeUygunTuvaletiVar =>
      ' توجد دورة مياه مناسبة للكراسي المتحركة.';

  @override
  String get girisiTekerlekliSandalyeyeUygun =>
      'المدخل مناسب للكراسي المتحركة.';

  @override
  String get girisiKismenUygunBirBasamakYa =>
      'المدخل مناسب جزئيًا: قد توجد درجة أو ممر ضيق.';

  @override
  String get giristeBasamakVarTekerlekliSandalyeyleGirilemiyor =>
      'توجد درجات عند المدخل؛ لا يمكن الدخول بكرسي متحرك.';

  @override
  String get openstreetmap => '(OpenStreetMap)';

  @override
  String get umumiTuvalet => 'دورة مياه عامة';

  @override
  String get akuluSandalyeSarjNoktasi => 'نقطة شحن الكراسي الكهربائية';

  @override
  String get durak => 'محطة';

  @override
  String get havalimani => 'المطار';

  @override
  String get otogar => 'محطة الحافلات';

  @override
  String get minibusVeDolmusDuragi => 'موقف الحافلات الصغيرة';

  @override
  String ucret0(Object p0) {
    return 'الرسوم: $p0';
  }

  @override
  String get ucretli => 'مدفوع';

  @override
  String get ucretsiz => 'مجاني';

  @override
  String get ucretBilgisiYok => 'لا توجد معلومات عن الرسوم';

  @override
  String get tekerlekliSandalyeyeUygun => 'مناسب للكراسي المتحركة';

  @override
  String get tekerlekliSandalyeyeKismenUygun => 'مناسب جزئيًا للكراسي المتحركة';

  @override
  String get tekerlekliSandalyeyeUygunDegil => 'غير مناسب للكراسي المتحركة';

  @override
  String get bebekBakimYeriVar => 'يوجد مكان لتغيير حفاضات الأطفال';

  @override
  String get herZamanAcik => 'مفتوح دائمًا';

  @override
  String saatler0(Object p0) {
    return 'الساعات: $p0';
  }

  @override
  String sorumluKurum0(Object p0) {
    return 'الجهة المسؤولة: $p0';
  }

  @override
  String kaynak0(Object p0) {
    return 'المصدر: $p0';
  }

  @override
  String m0Tuvalet(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 دورة مياه',
      few: '$p0 دورات مياه',
      two: 'دورتا مياه',
      one: 'دورة مياه واحدة',
    );
    return '$_temp0';
  }

  @override
  String get hanlar => 'الخانات';

  @override
  String get hamamlar => 'الحمّامات';

  @override
  String get kiliseler => 'الكنائس';

  @override
  String get sinagoglar => 'المعابد اليهودية';

  @override
  String get camiler => 'المساجد';

  @override
  String get kalelerVeSurlar => 'القلاع والأسوار';

  @override
  String get cesmelerVeSebiller => 'النوافير والسبل';

  @override
  String get turbeler => 'الأضرحة';

  @override
  String get konaklarVeKoskler => 'القصور والبيوت التاريخية';

  @override
  String get muzeler => 'المتاحف';

  @override
  String get carsilarVePazarlar => 'الأسواق';

  @override
  String get seyirNoktalari => 'نقاط المشاهدة';

  @override
  String get parklarVeDoga => 'الحدائق والطبيعة';

  @override
  String get sahneler => 'المسارح';

  @override
  String get zanaatAtolyeleri => 'ورش الحرف';

  @override
  String get lezzetDuraklari => 'محطات المذاق';

  @override
  String m0OyEnAz1Gerekli(Object p0, Object p1, Object p2) {
    return '$p0 صوت · المطلوب $p1 على الأقل · بقي $p2 يوم';
  }

  @override
  String get suAnAcik => 'مفتوح';

  @override
  String suAnAcikKapanis0(Object p0) {
    return 'مفتوح - يغلق $p0';
  }

  @override
  String sonGiris01DkKaldi(Object p0, Object p1) {
    return 'آخر دخول $p0، بقي $p1 دقيقة';
  }

  @override
  String m0DkSonraKapaniyor(Object p0) {
    return 'يغلق بعد $p0 دقيقة';
  }

  @override
  String girislerBittiKapanis0(Object p0) {
    return 'انتهى الدخول - يغلق $p0';
  }

  @override
  String kapaliAcilis0(String p0) {
    return 'مغلق - يفتح $p0';
  }

  @override
  String get suAnKapali => 'مغلق';

  @override
  String get hikayesiniDinlemekIcinDokun => 'المس للاستماع إلى قصته.';

  @override
  String get yakindakiHikayeler => 'قصص قريبة';

  @override
  String get birKulturNoktasinin50MetreYakinina =>
      'عندما تقترب 50 مترًا من معلم ثقافي';

  @override
  String get varis => 'الوصول';

  @override
  String get baskaBirHaritaUygulamasiylaGidilenHedefe =>
      'مرة واحدة، عند وصولك إلى وجهة ذهبت إليها بتطبيق خرائط آخر';

  @override
  String get karsilama => 'الترحيب';

  @override
  String get gitmekIstediginYerlerinSehrineGelinceYa =>
      'عند وصولك إلى مدينة الأماكن على قائمة الأماكن التي تريد زيارتها، أو عودتك إلى حي مكان مفضل بعد أشهر';

  @override
  String get yuruyusOnerisi => 'اقتراح مشي';

  @override
  String get uzunSureAyniYerdeKalincaYakindaki =>
      'مرة واحدة مع أماكن قريبة، عندما تبقى طويلًا في المكان نفسه';

  @override
  String m0Yanindasin(Object p0) {
    return 'أنت بجانب $p0';
  }

  @override
  String get dinle => 'استمع';

  @override
  String varmakUzeresin0(Object p0) {
    return 'أوشكت على الوصول: $p0';
  }

  @override
  String get m1SaatSus => 'إيقاف لمدة ساعة';

  @override
  String get bugunSus => 'إيقاف لليوم';

  @override
  String get gunSonuOzeti => 'ملخص نهاية اليوم';

  @override
  String get aksamOGunYuruduysenYaDa =>
      'مرة واحدة مساءً، إذا مشيت أو زرت مكانًا في ذلك اليوم';

  @override
  String get hava => 'الطقس';

  @override
  String get cikmadanOnceHavaNotuVeGezerken =>
      'ملاحظة عن الطقس قبل خروجك، واقتراح عندما يصعب الطقس أثناء التجول';

  @override
  String get sesKaydi => 'تسجيل صوتي';

  @override
  String get cihazinSesiyleOkunuyorSesKaydiYakinda =>
      'يُقرأ بصوت جهازك؛ التسجيل الصوتي قريبًا';

  @override
  String m0Civari(Object p0) {
    return 'نحو $p0';
  }

  @override
  String m01Arasi(Object p0, Object p1) {
    return 'بين $p0 و$p1';
  }

  @override
  String get ve => ' و';

  @override
  String gunesCokGucluUv0Sapka(Object p0) {
    return 'الشمس قوية جدًا (UV $p0). قبعة ونظارة شمسية وواقٍ من الشمس؛ اختر الظل وقت الظهيرة.';
  }

  @override
  String gunesOrtaGucluUv0Sapka(Object p0) {
    return 'الشمس متوسطة القوة (UV $p0). القبعة والواقي من الشمس فكرة جيدة.';
  }

  @override
  String m0YagmurBekleniyorEnYuksekOlasilik(Object p0, Object p1, Object p2) {
    return 'يُتوقع مطر $p0، وأعلى احتمال $p1% ($p2). خذ مظلة.';
  }

  @override
  String hissedilenSicaklik01CBugun(Object p0, Object p1) {
    return 'الحرارة المحسوسة $p0-$p1°م. الطقس اليوم مناسب جدًا للتجول.';
  }

  @override
  String get yarinCikmadanOnce => 'قبل خروجك غدًا';

  @override
  String get bugunCikmadanOnce => 'قبل خروجك اليوم';

  @override
  String havaCokSicakHissedilen0C(Object p0) {
    return 'الطقس حار جدًا: المحسوسة $p0°م';
  }

  @override
  String havaSogukHissedilen0C(Object p0) {
    return 'الطقس بارد: المحسوسة $p0°م';
  }

  @override
  String get birSureGolgedeDinlenmekVeSu =>
      'الراحة في الظل قليلًا وشرب الماء سيفيدانك.';

  @override
  String get sicakBirYerdeKisaBirMola => 'استراحة قصيرة في مكان دافئ ستفيدك.';

  @override
  String get icerisiSerin => 'الداخل بارد';

  @override
  String get icerisiSicak => 'الداخل دافئ';

  @override
  String get oturupSogukBirSeyIcebilirsin => 'يمكنك الجلوس وتناول مشروب بارد';

  @override
  String get oturupSicakBirSeyIcebilirsin => 'يمكنك الجلوس وتناول مشروب ساخن';

  @override
  String m0DkOtede12Biraz(Object p0, Object p1, Object p2) {
    return 'على بعد $p0 دقيقة $p1، $p2. استراحة قصيرة ستفيدك.';
  }

  @override
  String hissedilen0C(Object p0) {
    return 'المحسوسة $p0°م';
  }

  @override
  String yagisOlasiligi0(Object p0) {
    return 'احتمال الهطول $p0%';
  }

  @override
  String ruzgar0KmSa(Object p0) {
    return 'الرياح $p0 كم/س';
  }

  @override
  String get buzlanmaOlabilir => 'قد يتكون جليد';

  @override
  String get kesifIcinIyi => 'مناسب للاستكشاف';

  @override
  String get kesifSinirliIceridekiYerlerDahaRahat =>
      'الاستكشاف محدود: الأماكن الداخلية أكثر راحة';

  @override
  String get disariCikmamakSanaIyiGelecektir => 'البقاء في الداخل سيفيدك';

  @override
  String m0MetreSonra1(Object p0, Object p1) {
    return 'بعد $p0 متر $p1';
  }

  @override
  String get molaYuruyuste => 'MOLA يمشي معك';

  @override
  String get yakindakiHikayeleriHaberVermekIcinKonumun =>
      'يُتابَع موقعك لإخبارك بالقصص القريبة.';

  @override
  String get yuruyus => 'مشي';

  @override
  String get yokussuzDuzBirYol => 'طريق مستوٍ بلا منحدرات شديدة';

  @override
  String m0DikYokusEnDikYerde(Object p0, Object p1) {
    return '$p0 منحدر شديد (أشد ميل %$p1)';
  }

  @override
  String toplam0MTirmanis(Object p0) {
    return 'صعود إجمالي $p0 م';
  }

  @override
  String hafifYokus0(Object p0) {
    return 'منحدر خفيف · $p0';
  }

  @override
  String get mapboxOpenstreetmapKatkicilari =>
      '© Mapbox © مساهمو OpenStreetMap';

  @override
  String get haritaAnahtariYokOpenstreetmapKatkicilari =>
      'لا يوجد مفتاح خريطة · © مساهمو OpenStreetMap';

  @override
  String m1SaatSonra0OnundeBulusuyorsunuz(Object p0) {
    return 'تلتقون بعد ساعة عند $p0.';
  }

  @override
  String get birlikteYuruyus => 'نمشي معًا';

  @override
  String bugunBirYerSecmekYerine0(Object p0, Object p1, Object p2) {
    return 'بدل اختيار مكان اليوم، امشِ باتجاه $p0؛ ستمر خلال $p1 دقيقة بـ$p2 من أماكن MOLA.';
  }

  @override
  String bugunBirYerSecmekYerine02(Object p0, Object p1, Object p2) {
    return 'بدل اختيار مكان اليوم، امشِ نحو $p0؛ ستمر خلال $p1 دقيقة بـ$p2 من أماكن MOLA.';
  }

  @override
  String m0Buradasin(Object p0) {
    return 'أنت هنا $p0';
  }

  @override
  String m0Yaninda1VarOnceParkta(Object p0, Object p1) {
    return '$p0 بجانبه $p1؛ تمشَّ في الحديقة أولًا ثم استرح هنا.';
  }

  @override
  String get kisaBirYuruyusIyiGelir => 'المشي القصير مفيد.';

  @override
  String m0Kalkip10DakikaYurursenPuan(Object p0) {
    return '$p0 إذا قمت ومشيت 10 دقائق تكسب نقاطًا.';
  }

  @override
  String m0123DkOtede(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
    Object p5,
  ) {
    return '$p0$p1: $p2. على بعد $p3 دقيقة$p4. $p5';
  }

  @override
  String m01DkOtede2Var(Object p0, Object p1, Object p2, Object p3, Object p4) {
    return '$p0على بعد $p1 دقيقة يوجد $p2$p3. $p4';
  }

  @override
  String m01DkOtede2Var2(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
  ) {
    return '$p0 على بعد $p1 دقيقة يوجد $p2$p3. $p4';
  }

  @override
  String m0DkYurume(Object p0) {
    return '$p0 دقيقة مشيًا';
  }

  @override
  String yaklasik0DkGezilir(Object p0) {
    return 'تستغرق زيارته نحو $p0 دقيقة';
  }

  @override
  String get saatiBilinmiyorGidersenBizeYaz =>
      'المواعيد غير معروفة، أخبرنا إن ذهبت';

  @override
  String yaninda0(Object p0) {
    return 'بجانب $p0';
  }

  @override
  String molaIle0YerineGidiyorumTahmini(Object p0, Object p1) {
    return 'أنا في طريقي إلى $p0 مع MOLA. وقت وصولي المتوقع $p1.';
  }

  @override
  String suAnBuradayim0(Object p0) {
    return 'أنا هنا الآن: $p0';
  }

  @override
  String gidecegimYer0(Object p0) {
    return 'المكان الذي سأذهب إليه: $p0';
  }

  @override
  String yolunCoguAydinlatilmisSokaklardanGeciyor0(Object p0) {
    return 'معظم الطريق في شوارع مضاءة ($p0٪)';
  }

  @override
  String yolun0KadariAydinlatmasizOlarakKayitli(Object p0) {
    return 'نحو $p0٪ من الطريق مسجل بلا إضاءة';
  }

  @override
  String yolunBirKismindaAydinlatmaBilinmiyorAydinlik(Object p0) {
    return 'الإضاءة غير معروفة في جزء من الطريق؛ الجزء المضاء $p0٪';
  }

  @override
  String uzunZamandirUgramadin01Otende(Object p0, Object p1) {
    return 'لم تزره منذ مدة طويلة. $p0 على بعد $p1 منك.';
  }

  @override
  String get hikayesiniDinliyorsun => 'تستمع إلى حكايته';

  @override
  String get yolKaynagi =>
      'الطريق: openrouteservice.org من HeiGIT · © مساهمو OpenStreetMap';

  @override
  String m0Cevresi(Object p0) {
    return 'محيط $p0';
  }

  @override
  String m01Yer(Object p0, Object p1) {
    return '$p0 · $p1 أماكن';
  }

  @override
  String get basamaksizDuzgunZeminliBirYol => 'طريق بلا درجات وأرضيته مستوية';

  @override
  String get basamaklarVar => 'توجد درجات';

  @override
  String m0MArnavutKaldirimi(Object p0) {
    return '$p0 م من الحجارة المرصوفة';
  }

  @override
  String m0MToprakYaDaBozuk(Object p0) {
    return '$p0 م تراب أو أرضية وعرة';
  }

  @override
  String bugun0KisiBuradaydi(Object p0) {
    return 'كان هنا اليوم $p0 أشخاص';
  }

  @override
  String konumunAraniyorSimdilik0YerleriGosteriliyor(Object p0) {
    return 'جارٍ تحديد موقعك؛ تُعرض حاليًا أماكن $p0.';
  }

  @override
  String konumunAlinamadi0YerleriGosteriliyor(Object p0) {
    return 'تعذر الحصول على موقعك؛ تُعرض أماكن $p0.';
  }

  @override
  String get neGormekIstersin => 'ماذا تريد أن ترى؟';

  @override
  String get birdenFazlaSecebilirsin => 'يمكنك اختيار أكثر من واحد.';

  @override
  String get goster => 'عرض';

  @override
  String get neKadarUzagaBakayim => 'إلى أي مدى أبحث؟';

  @override
  String get buMesafedekiYerlerHaritadaGorunur =>
      'تظهر على الخريطة الأماكن ضمن هذه المسافة.';

  @override
  String get cevremeDon => 'العودة إلى ما حولي';

  @override
  String get uzaktanGozAt => 'تصفح عن بعد';

  @override
  String get molaHerZamanBulundugunYerinCevresini =>
      'يعرض MOLA دائمًا ما حول موقعك. يمكنك من هنا تصفح أماكن مدينة أخرى.';

  @override
  String get haritadaBirNoktaSec => 'اختر نقطة على الخريطة';

  @override
  String get sectiginYerKonumunSayilirCitOraya =>
      'يُعد المكان الذي تختاره موقعك؛ ويُقام السياج هناك.';

  @override
  String get sehirSayfasi => 'صفحة المدينة';

  @override
  String get kisaBirYuruyuseNeDersin => 'ما رأيك في مشي قصير؟';

  @override
  String biriniSecipOradaBirazGezersen0(Object p0) {
    return 'إذا اخترت واحدًا وتجولت فيه قليلًا تكسب $p0 نقطة.';
  }

  @override
  String get tamam1SaatYuruyusOnerisiGondermeyecegim =>
      'حسنًا، لن أرسل اقتراحات مشي لمدة ساعة.';

  @override
  String get tamamBugunYuruyusOnerisiGondermeyecegim =>
      'حسنًا، لن أرسل اقتراحات مشي اليوم.';

  @override
  String get gideceklerinListesindekiYerlerBuSehirde =>
      'أماكن من قائمتك موجودة في هذه المدينة.';

  @override
  String get buSehriSanaSevdirenYerler => 'أماكن جعلتك تحب هذه المدينة';

  @override
  String get sevdiklerinListesindekiYerlerBuSehirde =>
      'أماكن من مفضلتك موجودة في هذه المدينة.';

  @override
  String get onceGideceklerinSonraSevdiklerin =>
      'أولًا الأماكن التي تريد زيارتها، ثم الأماكن التي تحبها.';

  @override
  String get listedenCikar => 'إزالة من القائمة';

  @override
  String get sevdiklerim => 'مفضلاتي';

  @override
  String get henuzSevdiginBirYerYokBir =>
      'لا توجد مفضلات بعد. يمكنك لمس \"أضف إلى المفضلة\" في صفحة أي مكان.';

  @override
  String get gideceklerim => 'أماكن أريد زيارتها';

  @override
  String get henuzYerYokBirYerinSayfasinda =>
      'لا أماكن بعد. إذا لمست \"أريد الذهاب\" في صفحة مكان، سيخبرك MOLA عند وصولك إلى تلك المدينة.';

  @override
  String m0DkYurume1(Object p0, Object p1) {
    return '$p0 دقيقة مشيًا · $p1';
  }

  @override
  String get buSehirdeSevdiginVeGitmekIstedigin =>
      'في هذه المدينة أماكن تحبها وأماكن تريد زيارتها';

  @override
  String get buSehirdeGitmekIstediginYerlerVar =>
      'في هذه المدينة أماكن تريد زيارتها';

  @override
  String get buSehirdeSevdiginYerlerVar => 'في هذه المدينة أماكن تحبها';

  @override
  String get yakindaEskiBirDostunVar => 'مكان مفضل قديم قريب منك';

  @override
  String get ac => 'تشغيل';

  @override
  String m0DamgaDefterinde1SetiTamamlandi(Object p0, Object p1, Object p2) {
    return 'اكتملت مجموعة \"$p1\" في دفتر أختام $p0: $p2 نقطة.';
  }

  @override
  String m0BuMolaNasilGeldi(Object p0) {
    return '$p0: كيف كانت هذه الاستراحة؟';
  }

  @override
  String kalkipYurudun0PuanKazandin(Object p0) {
    return 'قمت ومشيت: كسبت $p0 نقطة.';
  }

  @override
  String hemenKalktiginIcin0PuanDaha(Object p0) {
    return '$p0 نقطة إضافية لأنك قمت فورًا.';
  }

  @override
  String m0Kesfedildi1PuanKazandin(Object p0, Object p1) {
    return 'اكتشفت $p0: كسبت $p1 نقطة.';
  }

  @override
  String m0Siradaki12DkOtede(Object p0, Object p1, Object p2) {
    return '$p0 التالي: $p1، على بعد $p2 دقيقة.';
  }

  @override
  String get gotur => 'خذني';

  @override
  String get gununOzeti => 'يومك';

  @override
  String get kartiGor => 'اعرض البطاقة';

  @override
  String get kaynakOpenstreetmapKatkicilari =>
      'المصدر: المساهمون في OpenStreetMap';

  @override
  String get beniOrayaGotur => 'خذني إلى هناك';

  @override
  String get yakindakiYerler => 'أماكن قريبة';

  @override
  String get suAnCevrendeGosterilecekBirYer =>
      'لا توجد أماكن لعرضها حولك الآن.';

  @override
  String haritadaki0YerEnYakindanUzaga(Object p0) {
    return '$p0 مكانًا على الخريطة، من الأقرب إلى الأبعد.';
  }

  @override
  String get birazDinlenmeyeNeDersin => 'ما رأيك في استراحة قصيرة؟';

  @override
  String get yakindakiAcikLokantaKafeVeParklar =>
      'مطاعم ومقاهٍ وحدائق مفتوحة قريبة.';

  @override
  String dinleniyor0(Object p0) {
    return 'يُستمع إليه: $p0';
  }

  @override
  String duraklatildi0(Object p0) {
    return 'متوقف مؤقتًا: $p0';
  }

  @override
  String get duraklat => 'إيقاف مؤقت';

  @override
  String get surdur => 'متابعة';

  @override
  String get durdur => 'إيقاف';

  @override
  String get gununHatirasi => 'ذكرى اليوم';

  @override
  String get paylas => 'مشاركة';

  @override
  String get kmYurudun => 'كم مشيتها';

  @override
  String get yerKesfettin => 'أماكن اكتشفتها';

  @override
  String get puan => 'نقطة';

  @override
  String ve0YerDaha(Object p0) {
    return 'و$p0 أماكن أخرى';
  }

  @override
  String get bugunBedeniniYuruttunYarinBirMuhur =>
      'حرّكت جسدك اليوم؛ ختمٌ ينتظرك غدًا.';

  @override
  String get sehrinNabzi => 'نبض المدينة';

  @override
  String m0YakindaYeniNotVar(Object p0) {
    return '$p0، توجد ملاحظات جديدة قريبة';
  }

  @override
  String get sehreKatki => 'المساهمة في المدينة';

  @override
  String get gonderdiklerinBaskaGezginlerinSehriDahaIyi =>
      'ما ترسله يساعد الرحالة الآخرين على معرفة المدينة أكثر. يراجع فريق MOLA الصور والأصوات والأماكن والأغاني قبل نشرها. ترى حالتها في نقاطي > مساهماتي.';

  @override
  String get vazgec => 'إلغاء';

  @override
  String get devam => 'متابعة';

  @override
  String get katkilarim => 'مساهماتي';

  @override
  String m01OnayliKatkiYerelAnlatim(Object p0, Object p1) {
    return '$p0 · $p1 مساهمة معتمدة. تأكيدك للحكايات المحلية يُحسب مرتين.';
  }

  @override
  String m01OnayliKatki2Olmana(Object p0, Object p1, Object p2, Object p3) {
    return '$p0 · $p1 مساهمة معتمدة. بقي $p3 لتصبح $p2.';
  }

  @override
  String get henuzBirKatkinYokSunlariGonderebilirsin =>
      'لا مساهمات لك بعد. يمكنك إرسال ما يلي:';

  @override
  String molaKulturPuani10Uzerinden0(Object p0) {
    return 'تقييم MOLA الثقافي $p0 من 10';
  }

  @override
  String mola010(Object p0) {
    return 'MOLA $p0/10';
  }

  @override
  String get suAnZiyareteKapali => 'مغلق أمام الزوار الآن';

  @override
  String get tehlikeli => 'خطر';

  @override
  String get girmeHayatiTehlikeVar => 'لا تدخل: خطر على الحياة';

  @override
  String get nedeniBilinmiyor => 'السبب غير معروف.';

  @override
  String get oyunGonderilemediInternetBaglantiniKontrolEt =>
      'تعذّر إرسال صوتك؛ تحقّق من اتصالك بالإنترنت.';

  @override
  String get yerOnerileri => 'اقتراحات الأماكن';

  @override
  String get kasiflerinYakinindaOnerdigiYerlerHaritadaOlmali =>
      'أماكن اقترحها المستكشفون قربك. هل يجب أن تكون على الخريطة؟ تصويتك لا يحسم الأمر؛ يطّلع فريق MOLA على الأصوات عند القرار وفق معيار الثقافة.';

  @override
  String get onerilerYuklenemediInternetBaglantiniKontrolEt =>
      'تعذّر تحميل الاقتراحات؛ تحقّق من اتصالك بالإنترنت.';

  @override
  String get yakinindaOylanacakOneriYokBiriMenudeki =>
      'لا توجد اقتراحات للتصويت قربك.\n\nعندما يقترح أحدهم مكانًا غير موجود على الخريطة عبر \"أبلغ عن مكان ناقص\" في القائمة، يظهر هنا. يصوّت المستكشفون القريبون بـ \"يجب\" أو \"لا يجب\"؛ والاقتراح الذي ينال أصواتًا كافية يُرسل إلى فريق MOLA للمراجعة.\n\nلمسارات الرحالة والحكايات المحلية وأغنية المدينة انظر \"مشاركات الرحالة\" في القائمة.';

  @override
  String seninOnerin0Olmali1Olmamali(Object p0, Object p1) {
    return 'اقتراحك · $p0 نعم، $p1 لا';
  }

  @override
  String olmali0(Object p0) {
    return 'نعم · $p0';
  }

  @override
  String olmamali0(Object p0) {
    return 'لا · $p0';
  }

  @override
  String get yemek => 'الطعام';

  @override
  String get erisim => 'الوصول';

  @override
  String get iletisim => 'التواصل';

  @override
  String get yol => 'الطريق';

  @override
  String get yardim => 'المساعدة';

  @override
  String get seninIcin => 'لك';

  @override
  String get gosterKarti => 'بطاقة العرض';

  @override
  String get birCumleyeDokunEkraniKarsindakineGoster =>
      'المس جملة واعرض الشاشة على من أمامك.';

  @override
  String get kendiCumleniYaz => 'اكتب جملتك';

  @override
  String get yazdiklarin => 'جملك';

  @override
  String get kapat => 'إغلاق';

  @override
  String rotam0(Object p0) {
    return 'مساري · $p0';
  }

  @override
  String get rotam => 'مساري';

  @override
  String get listelerim => 'قوائمي';

  @override
  String get listelerimSevdiklerimVeGideceklerim =>
      'قوائمي: المفضلة وما أريد زيارته';

  @override
  String get sehirDefterim => 'دفتر مدينتي';

  @override
  String get konumum => 'موقعي';

  @override
  String tesekkurler0(Object p0) {
    return 'شكرًا · $p0';
  }

  @override
  String get tesekkurler => 'شكرًا';

  @override
  String get tesekkurEt => 'قل شكرًا';

  @override
  String get menuyeDon => 'العودة إلى القائمة';

  @override
  String get hassasiyetlerim => 'حساسياتي';

  @override
  String get sectikleriniYerOnerirkenVeYemekleriGosterirken =>
      'آخذ اختياراتك بعين الاعتبار عند اقتراح الأماكن وعرض الأطباق. تبقى هذه المعلومات على هذا الهاتف فقط.';

  @override
  String get beslenme => 'النظام الغذائي';

  @override
  String get herSey => 'كل شيء';

  @override
  String get alkolServisEdilenYerleriOnerme =>
      'لا تقترح الأماكن التي تقدّم الكحول';

  @override
  String get meyhaneVeSarapEviGibiYerler =>
      'لا تدخل أماكن مثل الحانات وبيوت النبيذ في الاقتراحات والتنبيهات، وتبقى ظاهرة على الخريطة.';

  @override
  String get yuruyus2 => 'مشي';

  @override
  String get yokuslardanKacin => 'تجنّب المنحدرات الشديدة';

  @override
  String get yolTarifindeBirkacYolArasindanEn =>
      'أختار من بين عدة طرق الطريق الأقل صعودًا؛ وإن طال كثيرًا أبقى على الطريق الأقصر.';

  @override
  String get basamaksizYol => 'طريق بلا درجات';

  @override
  String get yolTarifindeBasamaklardanVeBozukZeminden =>
      'أختار في الإرشاد الطريق الذي يتجنب الدرجات والأرضية الوعرة.';

  @override
  String get alerjenler => 'مسببات الحساسية';

  @override
  String get yemeklerVeAlerjenler => 'الأطباق ومسببات الحساسية';

  @override
  String get menuSikDegisiyorOGununYemekleri =>
      'القائمة تتغير كثيرًا؛ اسأل المكان عن أطباق اليوم.';

  @override
  String get hassasiyetleriniMenudenSecersenSanaGoreUyaririm =>
      'إذا اخترت حساسياتك من القائمة فسأنبهك بحسبها.';

  @override
  String get genelde => 'عادةً: ';

  @override
  String get bazen => 'أحيانًا: ';

  @override
  String get genelTarifindeBilinenBirAlerjenYok =>
      'لا يوجد مسبب حساسية معروف في وصفته المعتادة';

  @override
  String genelde0Icerir(Object p0) {
    return 'يحتوي عادةً على $p0';
  }

  @override
  String bazen0IcerirMutlakaSor(Object p0) {
    return 'يحتوي أحيانًا على $p0، اسأل دائمًا';
  }

  @override
  String get sectiklerineGeneldeUyar => 'يناسب اختياراتك عادةً';

  @override
  String get puanlarinGuvenleKayitli => 'نقاطك محفوظة بأمان.';

  @override
  String get interneteBaglanincaPuanlarinKaydedilecek =>
      'ستُحفظ نقاطك عند الاتصال بالإنترنت.';

  @override
  String get puanlarim => 'نقاطي';

  @override
  String puan0Yurudun(Object p0) {
    return 'نقطة · مشيت $p0';
  }

  @override
  String get her10MetreYuruyus1Puan => 'نقطة واحدة لكل 10 أمتار مشي';

  @override
  String ugradiginHerYeniYer0Puan(Object p0) {
    return '$p0 نقطة لكل مكان جديد تزوره';
  }

  @override
  String uzunOturustanSonraKalkip10Dakika(Object p0, Object p1) {
    return '$p0 نقطة عندما تقوم وتمشي 10 دقائق بعد جلوس طويل؛ و$p1 في الساعتين الثانية والثالثة';
  }

  @override
  String haberdenSonraki10DakikadaKalkarsan0(Object p0) {
    return '$p0 نقطة إضافية إذا قمت خلال 10 دقائق من التنبيه';
  }

  @override
  String onerilenYeriSecipOradaGezince0(Object p0) {
    return '$p0 نقطة عندما تختار المكان المقترح وتتجول فيه';
  }

  @override
  String get odullerYakindaPuanlarinMolaDostuYerlerde =>
      'المكافآت قريبًا: ستتحول نقاطك إلى هدايا وخصومات في نقاط الاستراحة الشريكة.';

  @override
  String get sonKazandiklarin => 'آخر ما كسبته';

  @override
  String get kilon => 'وزنك';

  @override
  String istegeBagliYalnizBuTelefondaKalir(Object p0) {
    return 'اختياري. يبقى على هذا الهاتف فقط؛ إذا تركته فارغًا أحسبه $p0 كغ.';
  }

  @override
  String get temizle => 'مسح';

  @override
  String get kaydet => 'حفظ';

  @override
  String bugun0YurudunYaklasik1Kalori(Object p0, Object p1) {
    return 'مشيت اليوم $p0، وحرقت نحو $p1 سعرة حرارية.';
  }

  @override
  String get ortalamaBirYuruyuseGoreTahmindir => 'تقدير مبني على مشي متوسط.';

  @override
  String get kilonuGirersenTahminSanaGoreOlur => 'أدخل وزنك ليكون التقدير أدق';

  @override
  String kilo0KgDegistir(Object p0) {
    return 'الوزن: $p0 كغ · تغيير';
  }

  @override
  String buHafta01Gun(Object p0, Object p1) {
    return 'هذا الأسبوع $p0/$p1 أيام';
  }

  @override
  String get enAz2KmYurudugunYa =>
      'تُحسب الأيام التي تمشي فيها 2 كم على الأقل أو تزور فيها مكانًا. يبدأ الأسبوع من جديد يوم الاثنين.';

  @override
  String buBirDenemeOduluTestDoneminde(Object p0) {
    return 'هذه جائزة تجريبية؛ ليس لها مقابل في أي متجر خلال فترة التجربة. تُخصم $p0 نقطة من رصيدك، ولا يتغير مجموع النقاط التي كسبتها.';
  }

  @override
  String get al => 'احصل عليه';

  @override
  String get kasadaBuKoduGoster => 'أظهر هذا الرمز عند الصندوق';

  @override
  String get denemeKoduGercekKasadaQrOlacak =>
      'رمز تجريبي: سيكون رمز QR عند الصندوق الحقيقي.';

  @override
  String get tamam => 'حسنًا';

  @override
  String get puaninBuOduleYetmiyor => 'نقاطك لا تكفي لهذه المكافأة.';

  @override
  String get odulAlinamadi => 'تعذّر الحصول على المكافأة.';

  @override
  String get odullerDeneme => 'المكافآت (تجريبية)';

  @override
  String m0PuanHarcanabilir(Object p0) {
    return '$p0 نقطة قابلة للصرف';
  }

  @override
  String get denemeDonemindeOdullerDenemedirMolaDostu =>
      'المكافآت تجريبية في فترة الاختبار؛ ستتحول إلى هدايا وخصومات حقيقية مع انضمام أماكن أصدقاء MOLA.';

  @override
  String get odullereSuAnUlasilamiyor => 'تعذّر الوصول إلى المكافآت الآن.';

  @override
  String m0Puan(Object p0) {
    return '$p0 نقطة';
  }

  @override
  String get aldiklarin => 'ما حصلت عليه';

  @override
  String yilinMolaSi02(Object p0) {
    return 'عامك مع MOLA: $p0';
  }

  @override
  String enCokDolastiginSemt0(Object p0) {
    return 'أكثر حيّ تجولت فيه: $p0';
  }

  @override
  String enSevdiginTur0(Object p0) {
    return 'نوعك المفضل: $p0';
  }

  @override
  String yilinIlkDuragi0(Object p0) {
    return 'أول محطة في العام: $p0';
  }

  @override
  String get sarkiAcilamadi => 'تعذّر فتح الأغنية.';

  @override
  String get telifBildirimi => 'بلاغ حقوق نشر';

  @override
  String m0BaskasinaAitBirEserYa(Object p0) {
    return 'هل \"$p0\" عمل أو تسجيل يخص شخصًا آخر؟ سيُراجع بلاغك؛ وبعد بلاغين تُخفى الأغنية حتى تنتهي المراجعة.';
  }

  @override
  String get bildir => 'أبلغ';

  @override
  String get bildiriminAlindi => 'وصل بلاغك.';

  @override
  String get gonderilemedi => 'تعذّر الإرسال.';

  @override
  String get tesekkurlerSarkinIncelendiktenSonraOylamayaAcilir =>
      'شكرًا. تُفتح أغنيتك للتصويت بعد مراجعتها.';

  @override
  String get sehrinSarkisi => 'أغنية المدينة';

  @override
  String get gezginlerinKendiSarkilariYaDaKendi =>
      'أغانٍ كتبها الرحالة أو أعمال شعبية غنّوها بأنفسهم.';

  @override
  String get henuzSarkiYok => 'لا أغاني بعد.';

  @override
  String get ozgun => 'أصلية';

  @override
  String get anonimKendiSeslendirmesi => 'شعبية، بصوته';

  @override
  String get oyVer => 'صوّت';

  @override
  String get telifBildir => 'أبلغ عن حقوق نشر';

  @override
  String get sarkiniGonder => 'أرسل أغنيتك';

  @override
  String get dosyaEnCok8MbOlabilir => 'يجب ألا يتجاوز حجم الملف 8 ميغابايت.';

  @override
  String get addaUygunsuzBirSozVar => 'في الاسم كلمة غير لائقة.';

  @override
  String get eserinAdi => 'اسم العمل';

  @override
  String get gorunecekAd => 'الاسم الظاهر';

  @override
  String get takmaAdDaOlabilir => 'يمكن أن يكون اسمًا مستعارًا.';

  @override
  String get kendiSarkim => 'أغنيتي';

  @override
  String get anonimBirEseriBenSeslendirdim => 'غنّيت عملًا شعبيًا';

  @override
  String get dosyaSecMp3M4a => 'اختر ملفًا (mp3، m4a)';

  @override
  String get eserVeKayitBanaAitYa =>
      'العمل والتسجيل لي أو العمل شعبي. لم أستخدم توزيع أو موسيقى أو تسجيل شخص آخر.';

  @override
  String get molaNinBuKaydiUygulamadaUcretsiz =>
      'أسمح لـ MOLA بنشر هذا التسجيل في التطبيق مجانًا وبلا مدة. قد يُزال التسجيل إذا وصلت شكوى حقوق نشر.';

  @override
  String get gonder => 'إرسال';

  @override
  String get anonim => 'شعبية';

  @override
  String m0TelifBildirimiyleGizlendi(Object p0) {
    return ' · أُخفيت ببلاغات حقوق نشر عددها $p0';
  }

  @override
  String get reddet => 'رفض';

  @override
  String get oylamayaAc => 'افتح للتصويت';

  @override
  String get yoneticiKodu => 'رمز المشرف';

  @override
  String get koduYaz => 'اكتب الرمز';

  @override
  String get gonder2 => 'إرسال';

  @override
  String get buTelefonArtikYonetici => 'هذا الهاتف صار الآن مشرفًا.';

  @override
  String get kodYanlis => 'الرمز خاطئ.';

  @override
  String get cokFazlaDenemeOlduBirSaat =>
      'محاولات كثيرة جدًا؛ حاول مجددًا بعد ساعة.';

  @override
  String get sunucuyaUlasilamadi => 'تعذّر الوصول إلى الخادم.';

  @override
  String get kullanicilaraNotIstegeBagli => 'ملاحظة للمستخدمين (اختيارية)';

  @override
  String get onayBekleyenler => 'بانتظار الموافقة';

  @override
  String get fotograflar => 'الصور';

  @override
  String get listeAlinamadi => 'تعذّر جلب القائمة.';

  @override
  String get onayBekleyenFotografYok => 'لا توجد صور بانتظار الموافقة.';

  @override
  String get sesler => 'التسجيلات الصوتية';

  @override
  String get onayBekleyenSesYok => 'لا توجد تسجيلات بانتظار الموافقة.';

  @override
  String get sarkilar => 'الأغاني';

  @override
  String get onayBekleyenSarkiYok => 'لا توجد أغانٍ بانتظار الموافقة.';

  @override
  String get gecenOneriler => 'المقترحات المقبولة';

  @override
  String get kararBekleyenOneriYok => 'لا توجد مقترحات بانتظار القرار.';

  @override
  String get yapiliyor => 'قيد التنفيذ';

  @override
  String get yapildi => 'تم';

  @override
  String get yapilmayacak => 'لن يُنفَّذ';

  @override
  String get gizle => 'إخفاء';

  @override
  String get yerelAnlatimYerleri => 'أماكن الروايات المحلية';

  @override
  String get onayBekleyenYerYok => 'لا توجد أماكن بانتظار الموافقة.';

  @override
  String get kaydedilemedi => 'تعذّر الحفظ.';

  @override
  String get onayla => 'موافقة';

  @override
  String get yerBelirtilmemis => 'لم يُحدَّد مكان';

  @override
  String get buBildirimBirYereBagliDegil =>
      'هذا البلاغ غير مرتبط بمكان؛ يمكن رفضه فقط.';

  @override
  String get henuzGezginFotografiYokYukaridakiFotograf =>
      'لا توجد صور من الرحالة بعد. يمكنك إضافة صورة من الأعلى؛ تظهر هنا بعد الموافقة، والصورة الأكثر شكرًا تصبح غلاف هذا المكان طوال الشهر التالي.';

  @override
  String get ayinEnCokTesekkurAlanFotografi =>
      'الصورة الأكثر شكرًا هذا الشهر تصبح غلاف هذا المكان طوال الشهر القادم ويكسب صاحبها 100 نقطة.';

  @override
  String get burayaUgrayincaFotograflaraTesekkurEdebilirsin =>
      'يمكنك شكر الصور بعد زيارة هذا المكان.';

  @override
  String get ayinKapagiGezginFotografi => 'غلاف الشهر · صورة مسافر';

  @override
  String get m500MetreCevrendeVeUgradiginYerlerde =>
      'لا توجد بعد صور معتمدة للمسافرين ضمن 500 متر منك أو في الأماكن التي زرتها. يمكنك إضافة صورة من \"صورة\" في صفحة أي مكان؛ وبعد اعتمادها يُصوَّت عليها هنا. الصورة الأكثر شكرًا في الشهر تصبح غلاف ذلك المكان طوال الشهر التالي ويكسب صاحبها 100 نقطة.';

  @override
  String get buSehirdeHenuzOnayliGezginFotografi =>
      'لا توجد بعد صور معتمدة للمسافرين في هذه المدينة. يمكنك إضافة صورة من \"صورة\" في صفحة أي مكان؛ وبعد اعتمادها يُصوَّت عليها هنا. الصورة الأكثر شكرًا في الشهر تصبح غلاف ذلك المكان طوال الشهر التالي ويكسب صاحبها 100 نقطة.';

  @override
  String get m500MetreCevrendekiVeUgradiginYerler =>
      'الأماكن ضمن 500 متر حولك والتي زرتها';

  @override
  String get begendiginFotografaTesekkurEtAyinEn =>
      'اشكر الصور التي تعجبك. الصورة الأكثر شكرًا في الشهر تصبح غلاف ذلك المكان طوال الشهر التالي ويكسب صاحبها 100 نقطة.';

  @override
  String get buYereUgrayincaYaDaYakinindayken =>
      'يمكنك شكر صور هذا المكان بعد زيارته أو وأنت بقربه.';

  @override
  String get yuruVeKesfet => 'امشِ واستكشف';

  @override
  String get molaCevrendekiTarihiVeKulturelYerleri =>
      'يعرض MOLA على الخريطة الأماكن التاريخية والثقافية من حولك، والحرفيين الذين لديهم حكاية. والباقي تكتشفه مشيًا، ناظرًا إلى المدينة لا إلى الشاشة.';

  @override
  String get konumunCevrendekiYerleriBulmakVeYuruyusunu =>
      'يُستخدم موقعك على الهاتف للعثور على الأماكن من حولك وتحويل مشيك إلى نقاط. للطقس والبحث عن عنوان يذهب موقعك التقريبي إلى تلك الخدمة، وللاتجاهات يذهب طرفا المسار؛ التفاصيل في الخصوصية ضمن القائمة.';

  @override
  String get herYerinBirHikayesiVarDinle =>
      'لكل مكان حكاية. المس زر استمع، وضع الهاتف في جيبك وانظر حولك؛ يواصل السرد حتى توقفه أنت.';

  @override
  String get molaVer => 'خذ استراحة';

  @override
  String get yurudukceVeYeniYerlerKesfettikcePuan =>
      'كلما مشيت واكتشفت أماكن جديدة جمعت نقاطًا. ستتحول نقاطك لاحقًا إلى هدايا وخصومات في أماكن أصدقاء MOLA.';

  @override
  String get bildirimlerBirYereYaklastigindaYaDa =>
      'الإشعارات لتنبيهك عندما تقترب من مكان أو تجلس طويلًا؛ وتأتي قليلة خلال اليوم.';

  @override
  String get gec => 'تخطي';

  @override
  String get kesfetmeyeBasla => 'ابدأ الاستكشاف';

  @override
  String get ileri => 'التالي';

  @override
  String get tahmisKahvesiNe50MKaldi => 'بقي 50 م إلى مقهى تحميس';

  @override
  String get kesifPuani => 'نقاط الاستكشاف';

  @override
  String get ayrintilar => 'التفاصيل';

  @override
  String get birazDinlen => 'استرح قليلًا';

  @override
  String get yurumeMesafesindeIcerideDinlenebileceginYerler =>
      'أماكن على مسافة مشي يمكنك الاستراحة فيها في الداخل';

  @override
  String get suAn => 'الآن';

  @override
  String get havaTahminineSuAnUlasilamiyorInternet =>
      'تعذّر الوصول إلى توقعات الطقس الآن. افتح هذه الصفحة مجددًا عند عودة الإنترنت لتتحدث.';

  @override
  String get kaynakOpenMeteo => 'المصدر: Open-Meteo';

  @override
  String m0HenuzMuhurYok(Object p0) {
    return '$p0: لا ختم بعد';
  }

  @override
  String m0AltinMuhurHikayesiYerindeDinlendi(Object p0) {
    return '$p0: ختم ذهبي، استُمعت قصته في المكان';
  }

  @override
  String m0Muhur(Object p0) {
    return '$p0: ختم';
  }

  @override
  String get mikrofonIzniVerilmedi => 'لم يُمنح إذن الميكروفون.';

  @override
  String get kayitCokKisaOldu => 'التسجيل قصير جدًا.';

  @override
  String get tesekkurlerSesIncelendiktenSonraYerinSayfasinda =>
      'شكرًا. يُنشر الصوت في صفحة المكان وفي التدفق بعد مراجعته.';

  @override
  String m0KendiSesinleAnlat(Object p0) {
    return '$p0: احكِ بصوتك';
  }

  @override
  String get buraninHikayesiniYaDaSeninBildigini =>
      'احكِ قصة هذا المكان أو ما تعرفه عنه؛ دقيقتان على الأكثر. يراجعها فريق MOLA؛ إن لم تكن هناك مشكلة تُضاف روايتك إلى MOLA وتُسمع في صفحة المكان وفي التدفق وتكسب 100 نقطة. لا تذكر في التسجيل اسمك أو عنوانك أو معلومات شخص آخر.';

  @override
  String get kaydiBaslat => 'ابدأ التسجيل';

  @override
  String get yenidenKaydet => 'سجّل من جديد';

  @override
  String get sesBenimMolaNinBuKaydi =>
      'الصوت صوتي. أسمح لـ MOLA بنشر هذا التسجيل في صفحة المكان وفي التدفق.';

  @override
  String get gezginlerinSesinden => 'بأصوات الرحالة';

  @override
  String anlatim0(Object p0) {
    return 'حكاية $p0';
  }

  @override
  String get buYeriKendiSesinleAnlat => 'احكِ عن هذا المكان بصوتك';

  @override
  String get sesAcilamadi => 'تعذّر فتح الصوت.';

  @override
  String get sevdiklerimde => 'في المفضلة';

  @override
  String get sevdiklerimeEkle => 'أضف إلى المفضلة';

  @override
  String get gideceklerimde => 'في قائمة أماكني القادمة';

  @override
  String get gitmekIstiyorum => 'أريد الذهاب';

  @override
  String get haritadaGor => 'عرض على الخريطة';

  @override
  String get dahaFazla => 'المزيد';

  @override
  String get ugradinGeriAl => 'زرته · تراجع';

  @override
  String get ugradim => 'كنت هنا';

  @override
  String get gitmekIstemiyorum => 'لا أريد الذهاب';

  @override
  String get rotamda => 'في مساري';

  @override
  String get rotamaEkle => 'أضف إلى مساري';

  @override
  String get kapali => 'مغلق';

  @override
  String get acik => 'مفتوح';

  @override
  String acikKapanis0(Object p0) {
    return 'مفتوح · يغلق $p0';
  }

  @override
  String get kapanmakUzere => 'على وشك الإغلاق';

  @override
  String get buradasin => 'أنت هنا';

  @override
  String m01Dk(Object p0, Object p1) {
    return '$p0 · $p1 د';
  }

  @override
  String m0DkGezi(Object p0) {
    return '~$p0 د زيارة';
  }

  @override
  String get saatBilgisiHenuzYokGidersenKapidaki =>
      'لا تتوفر ساعات العمل بعد. إذا زرت المكان، أخبرنا بالساعات المكتوبة على الباب.';

  @override
  String get kapisiGosteriSaatlerineGoreAcilirProgramina =>
      'يُفتح بحسب مواعيد العروض؛ راجع برنامجه.';

  @override
  String saatler01(Object p0, Object p1) {
    return 'الساعات: $p0، $p1';
  }

  @override
  String yaklasik0DkGezilirTahmini(Object p0) {
    return 'تستغرق زيارته نحو $p0 دقيقة (تقديري)';
  }

  @override
  String yaklasik0DkGezilir2(Object p0) {
    return 'تستغرق زيارته نحو $p0 دقيقة';
  }

  @override
  String get henuzDogrulanmadi => 'لم يُتحقق بعد: ';

  @override
  String get acilisSaatleri => 'ساعات العمل';

  @override
  String get ucret => 'الرسوم';

  @override
  String get erisim2 => 'إمكانية الوصول';

  @override
  String get saatiBilinmeyenYerlerBuFiltredeGosterilmiyor =>
      'الأماكن غير المعروفة مواعيدها لا تظهر في هذا المرشّح.';

  @override
  String get suAnOlmadiInternetiniKontrolEdip =>
      'لم ينجح ذلك الآن، تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String m0RotaniTamamladinAfiyetleKeyifle(Object p0) {
    return '$p0: أكملت مسارك. هنيئًا لك.';
  }

  @override
  String m0TamamSiradakiDurak1(Object p0, Object p1) {
    return 'انتهى $p0. المحطة التالية: $p1.';
  }

  @override
  String varmakUzeresin01(Object p0, Object p1) {
    return 'أوشكت على الوصول: $p0. $p1';
  }

  @override
  String get haritaUygulamasiAcilamadi => 'تعذر فتح تطبيق الخرائط.';

  @override
  String get yereBak => 'انظر إلى المكان';

  @override
  String m0YanindasinHikayesiniDinlemekIsterMisin(Object p0) {
    return 'أنت بجانب $p0. هل تريد الاستماع إلى قصته؟';
  }

  @override
  String get haritaYerleriListeOlarakDinlemekIcin =>
      'خريطة. لسماع الأماكن كقائمة استخدم زر الأماكن القريبة.';

  @override
  String get bulundugunYer => 'موقعك';

  @override
  String get aradiginAdres => 'العنوان الذي بحثت عنه';

  @override
  String get sectiginNokta => 'النقطة المختارة';

  @override
  String get birYerAra => 'ابحث عن مكان';

  @override
  String get birYerYaDaAdresAra => 'ابحث عن مكان أو عنوان';

  @override
  String get aramayiKapat => 'إغلاق البحث';

  @override
  String get aramayiTemizle => 'مسح البحث';

  @override
  String get molaYeri => 'مكان MOLA';

  @override
  String molaYeri0(Object p0) {
    return 'مكان MOLA · $p0';
  }

  @override
  String get takipDurduSurdur => 'التتبع متوقف · استئناف';

  @override
  String get sectiginNokta2 => 'النقطة المختارة';

  @override
  String get cevrem => 'ما حولي';

  @override
  String get kategori => 'الفئة';

  @override
  String m0Filtre(Object p0) {
    return '$p0 مرشحات';
  }

  @override
  String get eksikYeriNisangahinAltinaGetir =>
      'ضع المكان الناقص تحت علامة التصويب.';

  @override
  String get haritayiKaydirNisangahiIstediginYereGetir =>
      'حرّك الخريطة لتضع علامة التصويب حيث تريد.';

  @override
  String get burasi => 'هنا';

  @override
  String get burayiSec => 'اختر هذا المكان';

  @override
  String get buBolgeninYerleriHazirlaniyor => 'يجري تجهيز أماكن هذه المنطقة.';

  @override
  String m0CevrendeSimdilikBirYerYok(Object p0) {
    return 'لا يوجد حاليًا مكان ضمن $p0 حولك. يمكنك توسيع المسافة.';
  }

  @override
  String get cevrendeSimdilikBirMolaYeriYok => 'لا يوجد مكان MOLA حولك حاليًا.';

  @override
  String get gozAt => 'تصفح';

  @override
  String m0YerlerineUzaktanBakiyorsunKonumDugmesi(Object p0) {
    return 'أنت تتصفح أماكن $p0 عن بعد. زر الموقع يعيدك إلى ما حولك.';
  }

  @override
  String get uzaktanBakiyorsun => 'أنت تنظر من بعيد';

  @override
  String get konumAraniyor => 'جارٍ تحديد الموقع';

  @override
  String get konumYok => 'لا يوجد موقع';

  @override
  String get ac2 => 'تشغيل';

  @override
  String get izinVer => 'السماح';

  @override
  String get tekrarDene => 'أعد المحاولة';

  @override
  String get beniIzle => 'تتبعني';

  @override
  String get konumumaDon => 'العودة إلى موقعي';

  @override
  String rotamDurak01(Object p0, Object p1) {
    return 'مساري · المحطة $p0/$p1';
  }

  @override
  String get kvkkAydinlatmaMetni =>
      'نص الإفصاح وفق قانون حماية البيانات الشخصية (KVKK)';

  @override
  String get simdi => 'الآن';

  @override
  String m0DkOnce(Object p0) {
    return 'قبل $p0 دقيقة';
  }

  @override
  String m0SaOnce(Object p0) {
    return 'قبل $p0 ساعة';
  }

  @override
  String m0GunOnce(Object p0) {
    return 'قبل $p0 يوم';
  }

  @override
  String get ikiNotArasindaBirDakikaOlmali => 'يجب أن تمر دقيقة بين ملاحظتين.';

  @override
  String get nottaUygunOlmayanBirSozVar => 'في الملاحظة كلمة غير لائقة.';

  @override
  String get notGonderilemedi => 'تعذّر إرسال الملاحظة.';

  @override
  String get suAnOlmadiBirazSonraDene => 'لم ينجح ذلك الآن، حاول بعد قليل.';

  @override
  String get notBirakmakIcinBuSehirdeOlman =>
      'لترك ملاحظة يجب أن تكون في هذه المدينة وأن يكون موقعك مفعّلًا. يمكنك قراءة الملاحظات على أي حال.';

  @override
  String get merhabaGezginBuradaSuAnNe =>
      'مرحبًا أيها المسافر، ماذا يحدث هنا الآن؟';

  @override
  String get kisaBirNotYazCevredekilerGorsun =>
      'اكتب ملاحظة قصيرة يراها من حولك';

  @override
  String get tamKonumunGosterilmezYalnizYerinAdi =>
      'لا يظهر موقعك الدقيق، بل اسم المكان فقط. تبقى الملاحظات 3 أيام على الأكثر. لا تعليقات؛ شكرًا أو غير صحيح.';

  @override
  String get notlarSuAnYuklenemedi => 'تعذّر تحميل الملاحظات الآن.';

  @override
  String get buSehirdeSonUcGundeNot =>
      'لا ملاحظات في هذه المدينة خلال الأيام الثلاثة الماضية. اترك أول ملاحظة.';

  @override
  String get gezginlerArtikDogruOlmadiginiSoyluyor =>
      'يقول المسافرون إنها لم تعد صحيحة.';

  @override
  String tesekkur0(Object p0) {
    return 'شكرًا $p0';
  }

  @override
  String get tesekkur => 'شكرًا';

  @override
  String get dogruDegil => 'غير صحيح';

  @override
  String seninNotun0Tesekkur(Object p0) {
    return 'ملاحظتك · $p0 شكر';
  }

  @override
  String get seninNotun => 'ملاحظتك';

  @override
  String get kucult => 'تصغير';

  @override
  String oZaman0(Object p0) {
    return 'في ذلك الزمن · $p0';
  }

  @override
  String get oZaman => 'في الماضي';

  @override
  String get simdi2 => 'الآن';

  @override
  String m0Yuzde1OZaman(Object p0, Object p1) {
    return '$p0: $p1 بالمئة من الماضي';
  }

  @override
  String get gezginNotu => 'ملاحظة رحّالة';

  @override
  String get buYerinSarkisi => 'أغنية هذا المكان';

  @override
  String get menu => 'القائمة';

  @override
  String hava0DereceHissediliyorYuruyus1(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
  ) {
    return 'الحرارة المحسوسة $p0 درجة. المشي $p1، الدراجة $p2، الاستكشاف $p3.';
  }

  @override
  String m0Uzakta(Object p0) {
    return 'على بعد $p0';
  }

  @override
  String get suAnKapali2 => 'مغلق الآن';

  @override
  String get ugradin => 'زرته';

  @override
  String yaklasik0Dk(Object p0) {
    return 'نحو $p0 دقيقة';
  }

  @override
  String yaklasik0Sa(Object p0) {
    return 'نحو $p0 ساعة';
  }

  @override
  String yaklasik0Sa1Dk(Object p0, Object p1) {
    return 'نحو $p0 ساعة و$p1 دقيقة';
  }

  @override
  String m0RotalarimAEklendiVeRotam(Object p0) {
    return 'أُضيف \"$p0\" إلى مساراتي وصار مساري.';
  }

  @override
  String sehrinNabzi0(Object p0) {
    return 'نبض المدينة · $p0';
  }

  @override
  String get rota => 'مسار';

  @override
  String get yuruyus3 => 'مشي';

  @override
  String get anlatim => 'حكاية';

  @override
  String get fotograf => 'صور';

  @override
  String get sarki => 'أغنية';

  @override
  String get oneri => 'اقتراح';

  @override
  String get molaIcinAklinaGelenBirFikri =>
      'اقترح فكرة لـ MOLA ودع المسافرين الآخرين يصوتون عليها.';

  @override
  String get oneriKutusuMolaIcinOnerOyla => 'صندوق الاقتراحات: اقترح وصوّت';

  @override
  String hosGeldinBuSehirdeSeni0(Object p0) {
    return 'أهلًا بك. في هذه المدينة $p0 مكانًا بانتظارك.';
  }

  @override
  String tekrarHosGeldinBuSehirde0(Object p0) {
    return 'أهلًا بعودتك. زرت $p0 مكانًا في هذه المدينة.';
  }

  @override
  String get molaNinRotalari => 'مسارات MOLA';

  @override
  String get kaydir => 'اسحب ←';

  @override
  String m0DamgaDefterimMola1(Object p0, Object p1) {
    return 'دفتر طوابعي في $p0 (MOLA)\n$p1';
  }

  @override
  String get damgaDefterin => 'دفتر أختامك';

  @override
  String m01Set(Object p0, Object p1) {
    return '$p0 / $p1 مجموعة';
  }

  @override
  String get birSimgeyeDokunSetAcilsinUgradigin =>
      'المس رمزًا لتفتح مجموعته. كل مكان تزوره ختم.';

  @override
  String get birSimgeyeDokunSetAcilsinTamamladigin =>
      'المس رمزًا لتفتح مجموعته. كل مجموعة تكملها 200 نقطة.';

  @override
  String m01Damgadan2(Object p0, Object p1, Object p2) {
    return '$p0: $p2 من $p1 أختام';
  }

  @override
  String get tamamlandi => 'اكتمل';

  @override
  String get tarihi => 'تاريخي';

  @override
  String get muze => 'متحف';

  @override
  String get lezzet => 'مذاق';

  @override
  String get doga => 'طبيعة';

  @override
  String get seyir => 'إطلالة';

  @override
  String get sahne => 'مسرح';

  @override
  String get carsi => 'سوق';

  @override
  String get zanaat => 'حِرفة';

  @override
  String get yer => 'مكان';

  @override
  String suAnKapaliDurak0(Object p0) {
    return 'محطة مغلقة الآن: $p0';
  }

  @override
  String get rotamaAl => 'اجعله مساري';

  @override
  String m0YerDahaSeniBekliyor(Object p0) {
    return '+$p0 أماكن أخرى بانتظارك';
  }

  @override
  String indiriliyor0(Object p0) {
    return 'جارٍ التنزيل… $p0%';
  }

  @override
  String get indirmeYarimKaldiBaglantiniKontrolEdip =>
      'توقف التنزيل؛ تحقق من اتصالك وحاول مجددًا.';

  @override
  String get cevrimdisiHaritaInternetsizYerlerIcinTelefona =>
      'خريطة بلا إنترنت: نزّلها إلى الهاتف للأماكن بلا تغطية';

  @override
  String get sil => 'حذف';

  @override
  String get indir => 'تنزيل';

  @override
  String get buSehirdeHenuzBirYerGezmedin =>
      'لم تزر أي مكان في هذه المدينة بعد؛ ستتجمع هنا الأماكن التي تزورها.';

  @override
  String m0Yerin1TanesiniGezdin2(Object p0, Object p1, Object p2) {
    return 'زرت $p1 من $p0 أماكن$p2';
  }

  @override
  String get rahatlik => 'الراحة';

  @override
  String get puanYok => 'لا تقييم';

  @override
  String get sebekeSuyuIcinResmiBirAciklama =>
      'لم نجد بيانًا رسميًا عن مياه الشبكة.';

  @override
  String puanTuikNufusunaGoreBankTuvalet(Object p0) {
    return 'تُحسب الدرجة من عدد المقاعد ودورات المياه ومياه الشرب والنوافير والحدائق ومواقف ذوي الإعاقة نسبةً إلى عدد السكان حسب هيئة الإحصاء التركية. الأعداد هي المسجلة في OpenStreetMap ($p0)؛ وقد تبدو منخفضة لأن بعض الأحياء غير مسجلة كاملة. لا تُستخدم بيانات الجريمة.';
  }

  @override
  String get paylasmakIcinRotamABuSehirden =>
      'للمشاركة أضف إلى مساري مكانين على الأقل من هذه المدينة.';

  @override
  String get rotanaBirAdVer => 'سمِّ مسارك';

  @override
  String get ornekHanlarArasi => 'مثال: بين الخانات';

  @override
  String get rotanPaylasildiBaskasiYurudukcePuanKazanacaksin =>
      'تمت مشاركة مسارك. ستكسب نقاطًا كلما مشى فيه غيرك.';

  @override
  String get rotaAdindaUygunsuzBirSozVar => 'في اسم المسار كلمة غير لائقة.';

  @override
  String get rotaPaylasilamadi => 'تعذرت مشاركة المسار.';

  @override
  String molaRotasi0123(Object p0, Object p1, Object p2, Object p3) {
    return 'مسار MOLA: $p0 ($p1)\n$p2\n$p3';
  }

  @override
  String get tesekkurlerMolaEkibiBakacak => 'شكرًا، سيراجع فريق MOLA الأمر.';

  @override
  String get sikayetGonderilemedi => 'تعذّر إرسال الشكوى.';

  @override
  String get gezginlerinRotalari => 'مسارات الرحالة';

  @override
  String get rotamiPaylas => 'شارك مساري';

  @override
  String get enCokOyAlanRotalarOne =>
      'تتقدم المسارات الأكثر تصويتًا. كلما مشى غيرك مسارك كسبت نقاطًا.';

  @override
  String get rotalaraSuAnUlasilamiyor => 'لا يمكن الوصول إلى المسارات الآن.';

  @override
  String get buSehirdeHenuzPaylasilanRotaYok =>
      'لا توجد مسارات مشتركة في هذه المدينة بعد. كن أول من يشارك.';

  @override
  String m0Durak12KisiYurudu(Object p0, Object p1, Object p2) {
    return '$p0 محطات · $p1 · مشى $p2 شخص';
  }

  @override
  String get rotayiAl => 'خذ المسار';

  @override
  String get birlikteYuru => 'امشوا معًا';

  @override
  String get sikayetEt => 'إبلاغ';

  @override
  String get yalnizBuTelefondaTutulur => 'يُحفظ على هذا الهاتف فقط.';

  @override
  String get kulturVeTarih => 'الثقافة والتاريخ';

  @override
  String get deneyim => 'التجربة';

  @override
  String get erisilebilirlik => 'سهولة الوصول';

  @override
  String get fiyatinaDeger => 'يستحق سعره';

  @override
  String get lezzet2 => 'المذاق';

  @override
  String get tesekkurlerDegerlendirmenKaydedildi => 'شكرًا، حُفظ تقييمك.';

  @override
  String get degerlendirmekIcinBuYeriSon7 =>
      'لتقييم هذا المكان يجب أن تكون قد زرته خلال الأيام السبعة الأخيرة.';

  @override
  String get bugunlukDegerlendirmeSiniriDolduYarinYeniden =>
      'بلغت حد التقييمات لليوم، يمكنك المحاولة غدًا.';

  @override
  String get suAnGonderilemediInternetGelinceYeniden =>
      'تعذّر الإرسال الآن، أعد المحاولة عند عودة الإنترنت.';

  @override
  String get ziyaretciDegerlendirmeleriSonZamanlardaDustuMola =>
      'انخفضت تقييمات الزوار مؤخرًا. تراجع MOLA هذا المكان؛ وإن لم تتحسن فسيُزال من الخريطة.';

  @override
  String ziyaretciler0Kisi(Object p0) {
    return 'الزوار ($p0 شخص)';
  }

  @override
  String get degerlendirmeniDegistir => 'غيّر تقييمك';

  @override
  String get burayiDegerlendir => 'قيّم هذا المكان';

  @override
  String get istediginBasliklariSecBosBiraktiklarinGonderilmez =>
      'اختر العناوين التي تريدها؛ ما تتركه فارغًا لا يُرسل.';

  @override
  String get buFotografAcilamadiBaskaBirTane =>
      'تعذّر فتح هذه الصورة، هل تجرّب صورة أخرى؟';

  @override
  String eklenenFotograf0(Object p0) {
    return 'الصورة المضافة $p0';
  }

  @override
  String get fotografiCikar => 'إزالة الصورة';

  @override
  String get fotografEkle => 'إضافة صورة';

  @override
  String get fotografCek => 'التقاط صورة';

  @override
  String get fotograflarBenimMolaYerinSayfasindaKullanabilir =>
      'الصور لي؛ يمكن لـ MOLA استخدامها في صفحة المكان وفي التدفق.';

  @override
  String get fotografinKonumVeCihazBilgisiGonderilmeden =>
      'تُحذف معلومات الموقع والجهاز من الصورة قبل إرسالها. لا تُستخدم الصور التي تظهر فيها وجوه أو لوحات سيارات.';

  @override
  String anlikNot01(Object p0, Object p1) {
    return 'ملاحظة حية، $p0: $p1';
  }

  @override
  String get dogruDegil2 => 'غير صحيح';

  @override
  String get tumNotlar => 'كل الملاحظات';

  @override
  String get sevdiklerimeEkleDersenAylarSonraYakinindan =>
      'إذا أضفته إلى المفضلة فسأذكّرك عندما تمر بقربه بعد أشهر. وإذا اخترت \"أريد الذهاب\" فسأخبرك عند وصولك إلى تلك المدينة.';

  @override
  String get konumunBilinmiyorKonumGelinceSureyeGore =>
      'موقعك غير معروف؛ يمكنني اختيار الأماكن حسب المدة عندما يصل الموقع.';

  @override
  String get kacDakikamVar => 'كم دقيقة لديّ؟';

  @override
  String get yurumeGezmeVeBurayaDonusBu =>
      'المشي والزيارة والعودة إلى هنا تتسع لهذه المدة.';

  @override
  String m0Dk(Object p0) {
    return '$p0 دقيقة';
  }

  @override
  String m0Sa(Object p0) {
    return '$p0 ساعة';
  }

  @override
  String m0Sa1Dk(Object p0, Object p1) {
    return '$p0 ساعة و$p1 دقيقة';
  }

  @override
  String get buSureyeSiganYakinBirYer =>
      'لم أجد مكانًا قريبًا يتسع لهذه المدة؛ والمشي القصير مفيد أيضًا.';

  @override
  String m0DakikalikTur(Object p0) {
    return 'جولة $p0 دقيقة';
  }

  @override
  String m0YerRotamDaDonusDahil(Object p0, Object p1) {
    return '$p0 أماكن في مساري؛ نحو $p1 دقيقة مع العودة.';
  }

  @override
  String get birYerinKartindakiRotamaEkleIle =>
      'أضف محطات عبر \"أضف إلى مساري\" في بطاقة المكان.';

  @override
  String m0DurakSiralamakIcinBasiliTutup(Object p0) {
    return '$p0 محطات. اضغط مطولًا واسحب لإعادة الترتيب.';
  }

  @override
  String get rotadanCikar => 'إزالة من المسار';

  @override
  String get enKisaSirayaDiz => 'رتب حسب أقصر طريق';

  @override
  String get kayitli => 'محفوظ';

  @override
  String get rotamaBasla => 'ابدأ مساري';

  @override
  String get gitmekIstemediklerim => 'أماكن لا أريد الذهاب إليها';

  @override
  String get buYerlerHaritadaGorunmezVeYanlarindan =>
      'هذه الأماكن لا تظهر على الخريطة ولا يُشغَّل صوت عند مرورك بجانبها.';

  @override
  String get haritadanKaldirdiginYerYok => 'لم تُزل أي مكان من الخريطة.';

  @override
  String get geriGetir => 'إعادة';

  @override
  String get tesekkurler3GezginBurayiBiliyorumDeyince =>
      'شكرًا. حين يقول 3 رحالة \"أعرف هذا المكان\" يذهب إلى المراجعة.';

  @override
  String get metindeUygunsuzBirSozVar => 'في النص كلمة غير لائقة.';

  @override
  String get yerelAnlatimlar => 'حكايات محلية';

  @override
  String get henuzAnlatilanBirYerYok => 'لم يُوصف أي مكان بعد.';

  @override
  String get bulundugunYeriAnlat => 'صف المكان الذي أنت فيه';

  @override
  String get birYeriAnlatmakIcinOYerde => 'لوصف مكان يجب أن تكون فيه.';

  @override
  String get inceleniyor => 'قيد المراجعة';

  @override
  String dogrulama01(Object p0, Object p1) {
    return 'التأكيد: $p0/$p1';
  }

  @override
  String get burayiBiliyorum => 'أعرف هذا المكان';

  @override
  String get dogruladin => 'أكّدته';

  @override
  String get yerinAdi => 'اسم المكان';

  @override
  String get neAnlatilir => 'ماذا يُوصف؟';

  @override
  String get konumSuAnkiYerindenAlinir => 'يُؤخذ الموقع من مكانك الحالي.';

  @override
  String m0YonundeIlerle(Object p0) {
    return 'تقدم باتجاه $p0';
  }

  @override
  String get tarifiBitir => 'إنهاء الاتجاهات';

  @override
  String m0Yaklasik1Dk2(Object p0, Object p1, Object p2) {
    return '$p0 · نحو $p1 $p2';
  }

  @override
  String get yolAraniyor => 'جارٍ البحث عن طريق…';

  @override
  String get konumunBilinmiyorYolKonumunGelinceCizilir =>
      'موقعك غير معروف؛ سيظهر المسار عند وصوله.';

  @override
  String kusUcusu0YurumekIcinUzun(Object p0) {
    return '$p0 في خط مستقيم · طريق طويل للمشي';
  }

  @override
  String kusUcusu0Yaklasik1Dk(Object p0, Object p1) {
    return '$p0 في خط مستقيم · نحو $p1 مشيًا';
  }

  @override
  String rota0(Object p0) {
    return 'المسار: $p0';
  }

  @override
  String get basamaksizYolSuAnBulunamadiBu =>
      'تعذّر العثور على طريق بلا درجات الآن؛ قد توجد درجات في هذا الطريق.';

  @override
  String get rotayiKapat => 'إغلاق المسار';

  @override
  String get yolaCik => 'انطلق';

  @override
  String get rotamiGonder => 'أرسل مساري';

  @override
  String get yolUstundeBirMolaYeriVar => 'يوجد مكان MOLA على الطريق:';

  @override
  String yolUstunde0MolaYeriVar(Object p0) {
    return 'يوجد $p0 من أماكن MOLA على الطريق:';
  }

  @override
  String get topluTasimaylaGit => 'اذهب بالمواصلات العامة';

  @override
  String get arabaylaGit => 'اذهب بالسيارة';

  @override
  String get buDuragiAtla => 'تخطَّ هذه المحطة';

  @override
  String get varincaMolaSanaHaberVerecek => 'سينبهك MOLA عند وصولك.';

  @override
  String kusUcusu0(Object p0) {
    return '$p0 في خط مستقيم';
  }

  @override
  String get yolTarifi => 'الاتجاهات';

  @override
  String get adresiKapat => 'إغلاق العنوان';

  @override
  String m0RotasiniPaylas(Object p0) {
    return 'شارك مسار \"$p0\"';
  }

  @override
  String get mesajlaGonder => 'أرسل كرسالة';

  @override
  String get duraklarinAdlariBirMesajOlarakGider =>
      'تُرسل أسماء المحطات في رسالة';

  @override
  String molaRotam01(Object p0, Object p1) {
    return 'مساري في MOLA: $p0\n$p1';
  }

  @override
  String get gezginlerlePaylas => 'شارك مع الرحالة';

  @override
  String get sehrinNabzindaGorunurYuruyenOldukcaPuan =>
      'يظهر في نبض المدينة؛ تكسب نقاطًا كلما مشى فيه أحد';

  @override
  String m0Kaydedildi(Object p0) {
    return 'تم حفظ \"$p0\".';
  }

  @override
  String m0Silindi(Object p0) {
    return 'تم حذف \"$p0\".';
  }

  @override
  String get geriAl => 'تراجع';

  @override
  String get rotalarim => 'مساراتي';

  @override
  String get suAnkiRotan => 'مسارك الحالي';

  @override
  String get rotanBosBirYerinPenceresindekiRotama =>
      'مسارك فارغ. أضف محطات من زر \"أضف إلى مساري\" في نافذة أي مكان، أو ابدأ أحد المسارات أدناه.';

  @override
  String m0Durak1(Object p0, Object p1) {
    return '$p0 محطات · $p1';
  }

  @override
  String get basla => 'ابدأ';

  @override
  String get duzenle => 'عدّل';

  @override
  String get kayitliRotalarin => 'مساراتك المحفوظة';

  @override
  String get henuzKayitliRotanYokRotaniKaydedebilir =>
      'لا توجد مسارات محفوظة بعد. يمكنك حفظ مسارك أو أخذ أحد مسارات صفحة المدينة.';

  @override
  String get buRotaninYerleriArtikHaritadaYok =>
      'أماكن هذا المسار لم تعد على الخريطة.';

  @override
  String get sil2 => 'حذف';

  @override
  String get yuruyusIptalEdildi => 'أُلغيت المشية.';

  @override
  String get iptalEdilemedi => 'تعذّر الإلغاء.';

  @override
  String get yuruyusunAcildiKatilanlarSaatiVeBulusma =>
      'فُتحت مشيتك. يرى المنضمون الوقت ومكان اللقاء.';

  @override
  String get saatEnAz1SaatEn =>
      'يجب أن يكون الموعد بعد ساعة على الأقل وخلال 30 يومًا.';

  @override
  String get nottaUygunsuzBirSozVar => 'في الملاحظة كلمة غير لائقة.';

  @override
  String get ayniAndaEnCok3Yuruyus => 'يمكنك فتح 3 مشيات كحد أقصى في وقت واحد.';

  @override
  String get yuruyusAcilamadi => 'تعذّر فتح المشية.';

  @override
  String get yuruyusAc => 'افتح مشية';

  @override
  String get bulusmaYeriHerZamanBirMola =>
      'مكان اللقاء دائمًا مكان من MOLA. لا يُشارَك الموقع المباشر، ولا يظهر من ينضم.';

  @override
  String get yuruyuslerYuklenemedi => 'تعذّر تحميل المشيات.';

  @override
  String get yaklasanYuruyusYokIlkiniSenAc =>
      'لا توجد مشيات قادمة. افتح أولها.';

  @override
  String bulusma0(Object p0) {
    return 'اللقاء: $p0';
  }

  @override
  String m0KisiKatiliyor(Object p0) {
    return '$p0 ينضمون';
  }

  @override
  String m0KisiSevdi(Object p0) {
    return 'عدد من أحبّوه: $p0';
  }

  @override
  String get iptalEt => 'إلغاء';

  @override
  String get katiliyorsun => 'أنت منضم';

  @override
  String get katil => 'انضم';

  @override
  String get bulusmaYeriMolaYeri => 'مكان اللقاء (مكان من MOLA)';

  @override
  String get gunVeSaatSec => 'اختر اليوم والساعة';

  @override
  String get kisaNotIstegeBagli => 'ملاحظة قصيرة (اختياري)';

  @override
  String get m10SaniyeGeri => 'رجوع 10 ثوانٍ';

  @override
  String get yenidenDene => 'أعد المحاولة';

  @override
  String get m10SaniyeIleri => 'تقديم 10 ثوانٍ';

  @override
  String get sesAcilamadiInternetBaglantiniKontrolEdip =>
      'تعذر تشغيل الصوت. تحقق من اتصالك بالإنترنت وأعد المحاولة.';

  @override
  String get arkadaMuzikAcik => 'الموسيقى في الخلفية تعمل';

  @override
  String get arkadaMuzikKapali => 'الموسيقى في الخلفية متوقفة';

  @override
  String get buCumledenDinlemekIcinDokun => 'المس للاستماع من هذه الجملة';

  @override
  String get oyGonderilemedi => 'تعذّر إرسال الصوت.';

  @override
  String get onerin30GunlukOylamayaAcildi =>
      'فُتح اقتراحك للتصويت لمدة 30 يومًا.';

  @override
  String get onerideUygunsuzBirSozVar => 'في الاقتراح كلمة غير لائقة.';

  @override
  String get m30GundeEnCok3Oneri =>
      'يمكنك فتح 3 اقتراحات كحد أقصى خلال 30 يومًا.';

  @override
  String get oneriGonderilemedi => 'تعذّر إرسال الاقتراح.';

  @override
  String get oneriKutusu => 'صندوق الاقتراحات';

  @override
  String get oner => 'اقترح';

  @override
  String get molaIleIlgiliNeIstersenOner =>
      'اقترح أي شيء يخص MOLA. يُصوَّت على اقتراحك 30 يومًا؛ وإذا قال ثلثا المصوّتين نعم وكانت الأصوات كافية يدرسه فريق MOLA.';

  @override
  String get onerilerYuklenemediInternetGelinceAsagiCekip =>
      'تعذّر تحميل الاقتراحات. اسحب للأسفل للتحديث عند عودة الإنترنت.';

  @override
  String get henuzOneriYokIlkOneriyiSen =>
      'لا توجد اقتراحات بعد. كن أول من يقترح.';

  @override
  String get oylamada => 'قيد التصويت';

  @override
  String get sonuclananlar => 'المحسومة';

  @override
  String molaEkibi0(Object p0) {
    return 'فريق MOLA: $p0';
  }

  @override
  String seninOnerin0Evet1Hayir(Object p0, Object p1) {
    return 'اقتراحك · $p0 نعم، $p1 لا';
  }

  @override
  String evet0(Object p0) {
    return 'نعم · $p0';
  }

  @override
  String hayir0(Object p0) {
    return 'لا · $p0';
  }

  @override
  String get neOnerirsin => 'ماذا تقترح؟';

  @override
  String get kisacaOnerin => 'اقتراحك باختصار';

  @override
  String get bunuMuDemekIstedin => 'هل تقصد أحد هذه؟';

  @override
  String get evetDe => 'صوّت بنعم';

  @override
  String get birazAnlatIstegeBagli => 'احكِ قليلًا (اختياري)';

  @override
  String get tarihiYer => 'موقع تاريخي';

  @override
  String get muze2 => 'متحف';

  @override
  String get yemeIcme => 'طعام وشراب';

  @override
  String get baska => 'أخرى';

  @override
  String get eksikBirYerBildir => 'أبلغ عن مكان ناقص';

  @override
  String get sectiginNoktadakiYerinAdiniYazVe =>
      'اكتب اسم المكان في النقطة التي اخترتها واختر نوعه.';

  @override
  String get notunIstegeBagli => 'ملاحظتك (اختيارية)';

  @override
  String get onceEnAzBirFotografEkle => 'أضف صورة واحدة على الأقل أولًا.';

  @override
  String get fotograflariGondermekIcinKutuyuIsaretleYa =>
      'لإرسال الصور ضع علامة في المربع أو أزل الصور.';

  @override
  String get tesekkurlerNotunMolaEkibineIletildi =>
      'شكرًا، أُرسلت ملاحظتك إلى فريق MOLA.';

  @override
  String get buYerHakkinda => 'عن هذا المكان';

  @override
  String get kulturelDegil => 'ليس ثقافيًا';

  @override
  String get bilgiYanlis => 'معلومة خاطئة';

  @override
  String get fotografPaylas => 'شارك صورة';

  @override
  String get sehrinNabziKuresi => 'كرة نبض المدينة';

  @override
  String get kucuk => 'صغير';

  @override
  String get buyuk => 'كبير';

  @override
  String get acilDurum112 => 'الطوارئ: 112';

  @override
  String get aramaEkrani112YaziliAcilirAramayi =>
      'تُفتح شاشة الاتصال وعليها 112، وأنت من يبدأ المكالمة';

  @override
  String get kadesKadinDestekUygulamasiYukluyseUygulama =>
      'KADES: تطبيق دعم المرأة. إن كان مثبتًا يُفتح التطبيق، وإلا صفحة التنزيل.';

  @override
  String get kadesKadinDestekUygulamasi => 'KADES، تطبيق دعم المرأة';

  @override
  String get kesif => 'استكشاف';

  @override
  String get kesfinVeMolaNinRotalari => 'استكشافك ومسارات MOLA';

  @override
  String get anlikNotlarRotalarYuruyuslerAnlatimlarSarki =>
      'ملاحظات فورية، مسارات، مشي جماعي، حكايات، أغنية';

  @override
  String get cikmadanOnceBilmenGerekenler => 'ما تحتاج معرفته قبل خروجك';

  @override
  String get sureyeSiganYerleriSiraylaRotamA =>
      'أضع الأماكن التي تتسع لها المدة في مساري بالترتيب';

  @override
  String get esnafaYaDaGorevliyeGostereceginHazir =>
      'جمل جاهزة تعرضها على البائع أو الموظف';

  @override
  String get topluluk => 'المجتمع';

  @override
  String get yerOnerileriniOyla => 'صوّت على اقتراحات الأماكن';

  @override
  String get eksikYerBildirimlerindeOnerilenYerler =>
      'الأماكن المقترحة في بلاغات الأماكن الناقصة';

  @override
  String get molaIcinOnerOnerileriOyla => 'اقترح لـ MOLA وصوّت على الاقتراحات';

  @override
  String get eksikYerBildir => 'أبلغ عن مكان ناقص';

  @override
  String get haritadaOlmasiGerekenBirYer => 'مكان يجب أن يكون على الخريطة';

  @override
  String get benim => 'الخاص بي';

  @override
  String get suAnkiRotanVeKaydettiginRotalar =>
      'مسارك الحالي والمسارات التي حفظتها';

  @override
  String get gununHatirasi2 => 'ذكرى اليوم';

  @override
  String get bugunUgradiginYerlerinKarti => 'بطاقة الأماكن التي زرتها اليوم';

  @override
  String get gezdiginYerlerSemtSemtBulundugunSehir =>
      'الأماكن التي زرتها حيًّا حيًّا؛ مدينتك الحالية أولًا';

  @override
  String get sevdiklerimVeGideceklerim => 'المفضلة وأماكن أريد زيارتها';

  @override
  String get kaydettiginYerler => 'الأماكن التي حفظتها';

  @override
  String get alerjenleriniSecOnerilerdeDikkateAlalim =>
      'اختر مسببات الحساسية لديك لنراعيها في الاقتراحات';

  @override
  String get ayarlar => 'الإعدادات';

  @override
  String get gorunum => 'المظهر';

  @override
  String get gunduz => 'نهاري';

  @override
  String get gece => 'ليلي';

  @override
  String get guneseGore => 'حسب الشمس';

  @override
  String get okumaHizi => 'سرعة القراءة';

  @override
  String get yavas => 'بطيئة';

  @override
  String get normal => 'عادية';

  @override
  String get hizli => 'سريعة';

  @override
  String get dil => 'اللغة';

  @override
  String get muzekartImVar => 'لدي بطاقة المتاحف (Müzekart)';

  @override
  String get gectigiYerlerdeUcretsizGirisiGosteririm =>
      'أُظهر الدخول المجاني حيث تُقبل البطاقة';

  @override
  String get molaHaritaGorunumuDeneme => 'مظهر خريطة MOLA (تجريبي)';

  @override
  String get openstreetmapIleCizilenKendiHaritamiz =>
      'خريطتنا الخاصة المرسومة ببيانات OpenStreetMap';

  @override
  String get konumTakibiniSurdur => 'استئناف تتبع الموقع';

  @override
  String get konumTakibiniDuraklat => 'إيقاف تتبع الموقع مؤقتًا';

  @override
  String get yakindakiYerleriYenidenHaberVeririm =>
      'سأنبهك إلى الأماكن القريبة مجددًا';

  @override
  String get pilKorunurBuSiradaYakindakiYerleri =>
      'يوفر البطارية؛ لن أنبهك إلى الأماكن القريبة خلال ذلك';

  @override
  String get gizlilik => 'الخصوصية';

  @override
  String get konumunVeVerilerinNereyeGider => 'إلى أين يذهب موقعك وبياناتك';

  @override
  String get molaNedir => 'ما هو MOLA؟';

  @override
  String get tanitimiYenidenGor => 'شاهد التعريف مجددًا';

  @override
  String get denemeNotlarim => 'ملاحظات اختباري';

  @override
  String get bildirimlerinVeMolaOlcumu => 'بلاغاتك وقياس الاستراحة';

  @override
  String get denemeNotlariSilinsinMi => 'هل تريد حذف ملاحظات الاختبار؟';

  @override
  String get butunBildirimlerinVeMolaOlcumuBu =>
      'ستُحذف جميع بلاغاتك وقياس الاستراحة من هذا الهاتف. لا يمكن التراجع عن ذلك.';

  @override
  String get notlariSil => 'حذف الملاحظات';

  @override
  String get bildirimlerinIncelensinDiyeMolaEkibineDe =>
      'تصل بلاغاتك أيضًا إلى فريق MOLA لمراجعتها. يبقى قياس الاستراحة على هذا الهاتف فقط؛ عند لمس \"إرسال\" تختار أنت مكان مشاركته.';

  @override
  String get masaKalkisOlcumu => 'قياس القيام عن الطاولة';

  @override
  String get saatlikOturusHaberi => 'تنبيهات الجلوس كل ساعة';

  @override
  String get kalkipYuruyen => 'قام ومشى';

  @override
  String get gosterilenOneri => 'الاقتراحات المعروضة';

  @override
  String get oneriyeGidilen => 'الاقتراحات المتبعة';

  @override
  String bildirimlerin0(Object p0) {
    return 'بلاغاتك ($p0)';
  }

  @override
  String get henuzYokBirYerinSayfasindakiBu =>
      'لا شيء بعد. يمكنك الإضافة من قسم \"عن هذا المكان\" في صفحة المكان، أو عبر \"أبلغ عن مكان ناقص\" في القائمة.';

  @override
  String get buNotuSil => 'حذف هذه الملاحظة';

  @override
  String get verilerinSilinsinMi => 'هل تريد حذف بياناتك؟';

  @override
  String get sunucudakiPuanlarinUgradiginYerlerDegerlendirmelerinOylarin =>
      'تُحذف نقاطك على الخادم والأماكن التي زرتها وتقييماتك وقلوبك وأصواتك وبلاغاتك وصور بلاغاتك؛ ويُغلق حسابك المجهول. وتُصفَّر أيضًا نقاطك وإجابات الاستراحة على الهاتف. لا يمكن التراجع عن ذلك.\n\nتبقى القوائم على هذا الهاتف (ومنها مفضلاتك) واختياراتك في حساسياتي ووزنك كما هي.';

  @override
  String get kaydinSilindiYenidenKullanirsanYeniBir =>
      'حُذف سجلك. إذا استخدمت التطبيق مجددًا يُفتح حساب مجهول جديد.';

  @override
  String get silinemediInternetiniKontrolEdipYenidenDener =>
      'تعذّر الحذف؛ هل تتحقق من اتصالك بالإنترنت وتحاول مجددًا؟';

  @override
  String get konumunTelefondaIslenir => 'لا يحتفظ MOLA بموقعك';

  @override
  String get haritaGoruntusuInternettenGelir => 'صور الخريطة تأتي من الإنترنت';

  @override
  String get haritaParcalariHaritaServisindenIndirilirBu =>
      'تُنزَّل أجزاء الخريطة من خدمة الخرائط. لذلك قد ترى الخدمة المنطقة التي تنظر إليها؛ لكنها لا تعرف من أنت.';

  @override
  String get aramaVeYolTarifi => 'البحث والاتجاهات';

  @override
  String get birAdresAradigindaYazdiginKelimelerHarita =>
      'عندما تبحث عن عنوان تذهب الكلمات التي تكتبها وموقع مقرَّب إلى نحو كيلومتر واحد إلى خدمة الخرائط (Mapbox). في اتجاهات المشي والدراجة والسكوتر يذهب طرفا المسار إلى OpenRouteService، أو إلى Mapbox إذا لم يُجب. وتذهب نقاط على المسار إلى Open-Meteo لمعرفة المنحدرات. للسيارة والنقل العام يُفتح المسار في تطبيق الخرائط على هاتفك.';

  @override
  String get havaDurumu => 'حالة الطقس';

  @override
  String get havaIcinYaklasikKonumunBirKilometre =>
      'لمعرفة الطقس يذهب موقعك التقريبي (مقربًا إلى نحو كيلومتر) إلى خدمة الطقس Open-Meteo. لا تُرسَل هويتك.';

  @override
  String get listelerin => 'قوائمك';

  @override
  String get sevdiklerinGideceklerinSectiginAlerjenlerGirdiginKilo =>
      'تُحفظ قائمة الأماكن التي تريد زيارتها ومسببات الحساسية التي تختارها والوزن الذي تدخله وإجاباتك عن \"كيف كانت هذه الاستراحة؟\" على هذا الهاتف فقط، وتُحذف إذا حذفت التطبيق. والأماكن التي تلمس قلبها تُسجَّل أيضًا على الخادم دون اسم، ليظهر عدد من أحبّوها.';

  @override
  String get puanlarinSunucudaSaklanir => 'نقاطك محفوظة على الخادم';

  @override
  String get puanlarinKaybolmasinDiyeMolaSanaAdsiz =>
      'كي لا تضيع نقاطك يفتح لك MOLA حساب ضيف بلا اسم؛ لا يُطلب اسمك ولا بريدك الإلكتروني ولا رقم هاتفك. يحفظ الخادم نوع كل نقطة وعددها، والمكان الذي زرته، والمسافة التي مشيتها، واليوم.';

  @override
  String get bugunBuradaydilar => 'كانوا هنا اليوم';

  @override
  String get birYerdeBirkacDakikaDuruncaSunucuya =>
      'عندما تبقى في مكان بضع دقائق يذهب إلى الخادم اسم المكان واليوم فقط؛ لا يذهب موقعك ولا الساعة ولا هويتك. تُحذف هذه السجلات بعد 7 أيام. ولا يُعرض العدد للآخرين إلا إذا زار المكان 3 أشخاص على الأقل في ذلك اليوم.';

  @override
  String get paylastiklarin => 'ما تشاركه';

  @override
  String get paylastiginRotaYerelAnlatimYeriFotograf =>
      'تُحفَظ المسارات وأماكن الحكايات المحلية والصور والأصوات والأغاني التي تشاركها على الخادم مع حسابك المجهول. تُراجَع الصور والأصوات والأغاني والأماكن المحلية أولًا. يمكنك حذفها كلها عبر \"احذف بياناتي\" في الخصوصية.';

  @override
  String get degerlendirmelerin => 'تقييماتك';

  @override
  String get birYeriDegerlendirirsenSectiginBasliklarAdsiz =>
      'إذا قيّمت مكانًا تُحفظ العناوين التي تختارها على الخادم مع حسابك المجهول. لا يُعرض للآخرين إلا ملخص تقييمات 3 أشخاص على الأقل؛ ولا يُعرض من قال ماذا.';

  @override
  String get uygulamayiSilersen => 'إذا حذفت التطبيق';

  @override
  String get uygulamayiSilmekSunucudakiKaydiSilmezSunucudaki =>
      'حذف التطبيق لا يحذف سجلك على الخادم. يمكنك حذف سجلك على الخادم بزر \"احذف بياناتي\" في آخر هذه الشاشة.';

  @override
  String get denemeNotlarin => 'ملاحظات اختبارك';

  @override
  String get eksikYerOnerilerinVeYerlerHakkindaki =>
      'تُرسل اقتراحاتك للأماكن الناقصة وبلاغاتك عن الأماكن إلى الخادم بحسابك المجهول كي يراجعها فريق MOLA، ومعها النقطة التي اخترتها وملاحظتك. وإذا لمست \"أنا هنا، صحّح موقعه\" تُرسل فقط النقطة التي أنت فيها في تلك اللحظة. يُعرض اسم المكان الذي تقترحه وموقعه التقريبي على المستكشفين القريبين للتصويت؛ ولا تُعرض ملاحظتك ولا هويتك. يبقى قياس الاستراحة على الهاتف؛ لا يُشارَك إلا إذا لمست \"إرسال\".';

  @override
  String get bildirimdekiFotograflar => 'صور البلاغ';

  @override
  String get bildirimeEklediginFotograflarTelefondaKucultulurKonum =>
      'تُصغَّر الصور التي تضيفها إلى البلاغ على الهاتف؛ وتُحذف معلومات الموقع والجهاز. تُحفظ في مستودع مغلق ولا يراها إلا فريق MOLA. إذا أذنت ووافق الفريق قد تُعرض في صفحة المكان؛ ولا تُنشر الصور التي تظهر فيها وجوه أو لوحات سيارات.';

  @override
  String adsizHesapNumaran0(Object p0) {
    return 'رقم حسابك المجهول: $p0';
  }

  @override
  String get verilerimiSil => 'احذف بياناتي';

  @override
  String m0Yuruyorsun(Object p0) {
    return 'تمشي منذ $p0';
  }

  @override
  String get birazOturupDinlenmeyeNeDersin =>
      'ما رأيك في الجلوس للاستراحة قليلًا؟';

  @override
  String yaninda0DaVar(Object p0) {
    return ' وبجانبه $p0 أيضًا.';
  }

  @override
  String m01DkOtede2Var3(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
  ) {
    return '$p0 على بعد $p1 دقيقة يوجد $p2$p3.$p4';
  }

  @override
  String m0BuradaGercekDunyayaDonVe(Object p0) {
    return '$p0 هنا. عد إلى العالم الحقيقي وابدأ الاستكشاف.';
  }

  @override
  String get tarihiYerler => 'الأماكن التاريخية';

  @override
  String get muzeler2 => 'المتاحف';

  @override
  String get yemeIcmeYerleri => 'أماكن الطعام والشراب';

  @override
  String get parklar => 'الحدائق';

  @override
  String get seyirNoktalari2 => 'نقاط المشاهدة';

  @override
  String get sahneler2 => 'المسارح';

  @override
  String get carsilar => 'الأسواق';

  @override
  String get zanaatAtolyeleri2 => 'ورش الحرف';

  @override
  String buHafta0MolaninHicbiriDaha(Object p0) {
    return 'هذا الأسبوع لم تكن أي من استراحاتك الـ$p0 أفضل';
  }

  @override
  String m0EnCok1(Object p0, Object p1) {
    return '$p0؛ وأكثرها $p1.';
  }

  @override
  String get bugunkuMolanIyiGeldi => 'كانت استراحتك اليوم مفيدة.';

  @override
  String bugun0MolanIyiGeldi(Object p0) {
    return 'كانت $p0 من استراحاتك اليوم مفيدة.';
  }

  @override
  String m0PuanKazandin(Object p0) {
    return 'كسبت $p0 نقطة';
  }

  @override
  String m0Ve1(Object p0, Object p1) {
    return '$p0 و$p1';
  }

  @override
  String get buHaftaninHedefiTamam => 'اكتمل هدف هذا الأسبوع.';

  @override
  String buHafta01Gun2(Object p0, Object p1) {
    return 'هذا الأسبوع $p0/$p1 أيام.';
  }

  @override
  String bugun012(Object p0, Object p1, Object p2) {
    return 'اليوم $p0.$p1 $p2';
  }

  @override
  String get digerYerler => 'أماكن أخرى';

  @override
  String m0YerinHepsiTamam(Object p0) {
    return 'اكتملت الأماكن الـ$p0 كلها';
  }

  @override
  String m0Yerin1Tanesi(Object p0, Object p1) {
    return '$p1 من $p0 أماكن';
  }

  @override
  String get oncekiRotam => 'مساري السابق';

  @override
  String get rota2 => 'مسار';

  @override
  String onerilenYuruyus0(Object p0) {
    return 'المشي المقترح: $p0';
  }

  @override
  String get molaYuruyusu => 'مشي الاستراحة';

  @override
  String get hemenKalktin => 'قمت فورًا';

  @override
  String kesif0(Object p0) {
    return 'الاستكشاف: $p0';
  }

  @override
  String damgaSeti0(Object p0) {
    return 'مجموعة أختام: $p0';
  }

  @override
  String get buSurumSunucuyaBagliDegil =>
      'هذه النسخة غير متصلة بخادم؛ تبقى بياناتك على هذا الهاتف فقط وتُحذف عند حذف التطبيق.';

  @override
  String get degerlendirmemiSil => 'احذف تقييمي';

  @override
  String get onceYerinAdiniYaz => 'اكتب اسم المكان أولًا.';

  @override
  String get telefonundan112yiAra => 'اتصل بالرقم 112 من هاتفك.';

  @override
  String get tekYeriTamam => 'اكتمل مكانه الوحيد';

  @override
  String hikayedeVikipediMaddesi0(Object p0) {
    return 'استُعين في القصة بمقالة ويكيبيديا \"$p0\" (CC BY-SA 4.0).';
  }

  @override
  String get hikayeninKaynaklari => 'مصادر القصة:';

  @override
  String get kiloAraligi => 'اكتب رقمًا بين 25 و300 كغ.';

  @override
  String get oncekiCumle => 'الجملة السابقة';

  @override
  String get sonrakiCumle => 'الجملة التالية';

  @override
  String m0HaritadanCikti(Object p0) {
    return 'أُزيل $p0 من الخريطة.';
  }

  @override
  String get cevrimdisiHaritaSilinsinMi =>
      'هل تُحذف خريطة هذه المدينة المحفوظة؟ لا يمكن تنزيلها مجددًا دون إنترنت.';

  @override
  String get paylasimlarYuklenemedi =>
      'تعذّر تحميل المشاركات. تحقّق من اتصالك بالإنترنت.';

  @override
  String get baziPaylasimlarYuklenemedi => 'تعذّر تحميل بعض المشاركات.';

  @override
  String get yeniHesapSiniri =>
      'حسابك جديد، لذا هذا يكفي لليوم. يمكنك مشاركة المزيد غدًا.';

  @override
  String get bugunlukSinirDoldu => 'بلغت حدّ اليوم. يمكنك المحاولة غدًا.';

  @override
  String get odulIcinHesapUygunDegil =>
      'يجب أن يكون عمر حسابك 7 أيام على الأقل لتحصل على مكافأة. يمكنك الحصول على 3 مكافآت أسبوعيًا كحد أقصى.';

  @override
  String get sikayetler => 'الشكاوى';

  @override
  String get sikayetYok => 'لا توجد شكاوى للمراجعة.';

  @override
  String get sikayetKalsin => 'إبقاء';

  @override
  String get sikayetKaldir => 'إزالة';

  @override
  String get sikayetKaldirilsinMi => 'هل تريد إزالة هذا المحتوى؟ لن يراه أحد.';

  @override
  String get sikayetGizlendi => 'أُخفي بسبب الشكاوى';

  @override
  String get yayinKorumasi => 'حماية الإطلاق';

  @override
  String get yayinKorumasiAcik =>
      'مفعّلة: تُحتسب أصوات الحسابات الجديدة بعد 3 أيام، ويمكنها مشاركة قدر أقل في يومها الأول.';

  @override
  String get yayinKorumasiKapali =>
      'متوقفة: لا تُقيَّد الأصوات والنقاط أثناء التجربة. فعّلها عند إطلاق التطبيق.';

  @override
  String get yoneticiKoduKisa =>
      'رمز المدير قصير. رمز من 16 حرفًا على الأقل يمنع محاولات الآخرين من جعلك تنتظر.';

  @override
  String get saatiBilinmiyor => 'ساعات العمل غير معروفة';

  @override
  String get ucretiBilinmiyor => 'الرسوم غير معروفة';

  @override
  String fotograf0(Object p0) {
    return 'الصورة: $p0';
  }

  @override
  String get gezginlerden => 'من الرحالة';

  @override
  String get notBirak => 'اترك ملاحظة';

  @override
  String get tumunuGor => 'عرض الكل';

  @override
  String get yerNotuYok => 'لا توجد ملاحظات عن هذا المكان بعد.';

  @override
  String get notlarYuklenemedi => 'تعذر تحميل الملاحظات.';

  @override
  String get yerSesiGezginden => 'يرويها أحد الرحالة';

  @override
  String get fotografKisa => 'صورة';

  @override
  String bilgiYanlisAciklama(Object p0) {
    return 'ما الخطأ في صفحة $p0؟ إن كنت تعرف الصواب فاكتبه أيضًا. لا يرى هذا إلا فريق MOLA.';
  }

  @override
  String kulturelDegilAciklama(Object p0) {
    return 'لماذا ترى أن $p0 ليس مكانًا ثقافيًا؟ الكتابة اختيارية. لا يرى هذا إلا فريق MOLA.';
  }

  @override
  String fotografPaylasAciklama(Object p0) {
    return 'شارك صورتك لـ $p0 مع الرحالة الآخرين. بعد موافقة فريق MOLA تظهر في صفحة المكان وفي التدفق وتكسب 100 نقطة. الصورة الأكثر شكرًا في الشهر تصبح غلاف هذا المكان طوال الشهر التالي؛ وإن كانت صورتك تكسب 100 نقطة أخرى.';
  }

  @override
  String get yanlisOlanBilgi => 'المعلومة الخاطئة';

  @override
  String get onceYanlisiYaz => 'اكتب أولًا ما هو الخطأ.';

  @override
  String get fotografIncelenecek => 'شكرًا. ستُنشر صورتك بعد مراجعتها.';

  @override
  String get kasifAdin => 'اسمك كمستكشف (اختياري)';

  @override
  String get kasifAdinAciklama =>
      'بعد الموافقة يظهر \"المستكشف: اسمك\" تحت مساهمتك ويراه الجميع. يمكن أن يكون اسمًا مستعارًا؛ وإن تركته فارغًا تُنشر المساهمة بلا اسم.';

  @override
  String get kasifAdiKurali =>
      'يجب أن يكون الاسم من 2 إلى 40 حرفًا، بلا روابط أو @ أو /.';

  @override
  String kasif0(Object p0) {
    return 'المستكشف: $p0';
  }

  @override
  String get katkiGittiAdYazilamadi =>
      'وصلنا ما أرسلته لكن تعذّر حفظ اسمك؛ إن وُوفق عليه يُنشر بلا اسم.';

  @override
  String ayinKapagiKasif(Object p0) {
    return 'غلاف الشهر · المستكشف: $p0';
  }

  @override
  String get buAyinSarkisi => 'أغنية هذا الشهر';

  @override
  String get buAyinOylamasi => 'تصويت هذا الشهر';

  @override
  String sarkiKazanirsa(Object p0) {
    return 'الأغنية الأكثر تصويتًا هذا الشهر تصبح أغنية المدينة طوال $p0، ويكسب مرسلها 100 نقطة. يبدأ التصويت من جديد كل شهر.';
  }

  @override
  String sarkiGonderAciklama(Object p0) {
    return 'يراجعها فريق MOLA؛ إن لم تكن هناك مشكلة تكسب 100 نقطة وتُفتح أغنيتك للتصويت. وإن نالت أكثر الأصوات هذا الشهر تصبح أغنية المدينة طوال $p0 مع اسمك، وتكسب 100 نقطة أخرى.';
  }

  @override
  String get yerelAnlatimAciklama =>
      'أماكن لا تذكرها الكتب لكن يعرفها أهل المكان. إن وُوفق على المكان الذي وصفته يُضاف إلى MOLA ويُكتب اسمك كمستكشفه إن أردت، وتكسب 100 نقطة. ولكل مكان أكّدته ووُوفق عليه 20 نقطة.';

  @override
  String get yerelAnlatimSonucu =>
      'حين يقول 3 رحالة \"أعرف هذا المكان\" يراجعه فريق MOLA. إن لم تكن هناك مشكلة يُضاف المكان إلى MOLA ويظهر في صفحة المدينة وفي التدفق، وتكسب 100 نقطة.';

  @override
  String get katkiFotograf =>
      'صورة: بعد الموافقة تظهر في صفحة المكان وفي التدفق، 100 نقطة. الصورة الأكثر شكرًا في الشهر تصبح غلاف ذلك المكان طوال الشهر التالي، 100 نقطة أخرى.';

  @override
  String get katkiSes =>
      'صوت: تروي مكانًا بصوتك؛ بعد الموافقة يُضاف إلى MOLA ويسمعه الجميع في صفحة المكان وفي التدفق. 100 نقطة.';

  @override
  String get katkiYerelAnlatim =>
      'رواية محلية: تصف مكانًا لا تذكره الكتب؛ بعد أن يؤكده 3 أشخاص ويُوافَق عليه يُضاف إلى MOLA. لك 100 نقطة ولكل من أكّده 20 نقطة.';

  @override
  String get katkiSarki =>
      'أغنية: ترسل أغنيتك أو عملًا شعبيًا تؤديه؛ بعد الموافقة تُفتح للتصويت، 100 نقطة. الأغنية الأكثر تصويتًا في الشهر تصبح أغنية المدينة طوال الشهر التالي، 100 نقطة أخرى.';

  @override
  String get katkiRota =>
      'مسار: تشارك الأماكن التي زرتها كمسار؛ حين يمشي أحدهم نصفه تكسب 10 نقاط.';

  @override
  String get konumundan => 'من موقعك';

  @override
  String get yolda => 'على الطريق:';

  @override
  String varis0(Object p0) {
    return 'الوصول $p0';
  }

  @override
  String get duzYol => 'طريق مستوٍ';

  @override
  String get hafifYokus => 'صعود خفيف';

  @override
  String get dikYokus => 'صعود شديد';

  @override
  String yuzde0(Object p0) {
    return '$p0٪';
  }

  @override
  String get aydinlik => 'مُضاء';

  @override
  String get enKisa => 'الأقصر';

  @override
  String get enDuz => 'الأقل انحدارًا';

  @override
  String get enAydinlik => 'الأكثر إضاءة';

  @override
  String get ardindan => 'ثم';

  @override
  String get solaDon => 'انعطف يسارًا';

  @override
  String get sagaDon => 'انعطف يمينًا';

  @override
  String get hafifSolaDon => 'انعطف قليلًا إلى اليسار';

  @override
  String get hafifSagaDon => 'انعطف قليلًا إلى اليمين';

  @override
  String get keskinSolaDon => 'انعطف بشدة إلى اليسار';

  @override
  String get keskinSagaDon => 'انعطف بشدة إلى اليمين';

  @override
  String get geriDon => 'استدر';

  @override
  String get duzDevamEt => 'واصل مستقيمًا';

  @override
  String get tarifSesiniKapat => 'كتم صوت الإرشادات';

  @override
  String get tarifSesiniAc => 'تشغيل صوت الإرشادات';

  @override
  String get yolAyrintilariniAc => 'عرض تفاصيل الطريق';

  @override
  String get yolAyrintilariniKapat => 'إخفاء تفاصيل الطريق';

  @override
  String get rotaninTamaminiGoster => 'عرض المسار كاملًا';

  @override
  String m0BaskaUygulamadaAcilir(Object p0) {
    return '$p0، يُفتح في تطبيق خرائط آخر';
  }

  @override
  String yer0Yola1Uzakta(Object p0, Object p1) {
    return '$p0، على بُعد $p1 من الطريق';
  }

  @override
  String get hemenYaninda => 'بجانبك تمامًا:';

  @override
  String get vapuraBin => 'اركب العبّارة';

  @override
  String m0VapurunaBin(Object p0) {
    return 'اركب عبّارة $p0';
  }

  @override
  String get rotayaEkle => 'أضف محطة';

  @override
  String durak0(Object p0) {
    return 'محطة: $p0';
  }

  @override
  String m0DuragaUgrayarak(Object p0) {
    return 'مع $p0 محطات';
  }

  @override
  String duraginYol0(Object p0) {
    return 'محطتك: $p0';
  }

  @override
  String get duragin => 'محطتك';

  @override
  String get duragaUgrayanYolYok => 'لم نجد طريقًا يمر بهذه المحطة';

  @override
  String get haritaninHiziniGoster => 'إظهار سرعة الخريطة';

  @override
  String get haritaninHiziniGosterAciklama =>
      'يعرض عدد الإطارات في الثانية فوق الخريطة';

  @override
  String get haritayiKaydirHizOlculsun => 'حرّك الخريطة لقياس السرعة';

  @override
  String m0KareSaniyeEnAz1M2Ms(Object p0, Object p1, Object p2, Object p3) {
    return '$p0 إطار/ث · الأدنى $p1 · $p2 م.ث · الوضع $p3';
  }

  @override
  String get henuzPuanYokIlkPuaniSenVer =>
      'لا يوجد تقييم بعد. كن أول من يقيّم.';

  @override
  String get puan3KisiDegerlendirinceGorunur =>
      'يظهر التقييم عندما يقيّم 3 أشخاص.';

  @override
  String get burayaGidinceDegerlendirebilirsin =>
      'يمكنك التقييم بعد زيارة هذا المكان، ولديك 7 أيام بعد الزيارة.';

  @override
  String get enAzVapur => 'أقل عبّارة';

  @override
  String get yokusluYol => 'فيه صعود';

  @override
  String get yolCizilemedi =>
      'تعذّر رسم الطريق. الخط المتقطع يبيّن الاتجاه فقط؛ أعد المحاولة بعد قليل.';

  @override
  String get hataKayitlari => 'سجل الأخطاء';

  @override
  String get hataYok => 'لا توجد أخطاء مسجلة.';

  @override
  String get hatalariKopyala => 'نسخ الكل';

  @override
  String m0Bank(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 مقعدًا',
      few: '$p0 مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
    );
    return '$_temp0';
  }

  @override
  String m0Merdiven(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 درجًا',
      few: '$p0 أدراج',
      two: 'درجان',
      one: 'درج واحد',
    );
    return '$_temp0';
  }

  @override
  String ilki0Sonra(Object p0) {
    return 'الأول بعد $p0';
  }

  @override
  String uzaklik0Sonra(Object p0) {
    return 'بعد $p0';
  }

  @override
  String m0MCikis(Object p0) {
    return 'صعود $p0 م';
  }

  @override
  String enDik0Yuzde1Derece2(Object p0, Object p1, Object p2) {
    return 'الأشد $p0، $p1٪ ($p2°)';
  }

  @override
  String km0De(Object p0) {
    return 'عند الكيلومتر $p0';
  }

  @override
  String metre0De(Object p0) {
    return 'عند $p0 م';
  }

  @override
  String vapur0SeferSaatlerineBak(Object p0) {
    return 'عبّارة: $p0 (راجع مواعيد الرحلات)';
  }

  @override
  String get vapurVarSeferSaatlerineBak => 'تتضمن عبّارة (راجع مواعيد الرحلات)';

  @override
  String get vapurBeklemesiSureyeEklenmedi => 'وقت انتظار العبّارة غير محسوب';

  @override
  String get ayrintilarIcinDokun => 'اضغط للتفاصيل';

  @override
  String m0IskelesindeIn(String p0) {
    return 'انزل في رصيف $p0 وتابع الطريق';
  }

  @override
  String get buradayimYeriniDuzelt => 'أنا هنا، صحّح موقعه';

  @override
  String get buradayimGonder => 'أنا هنا، أرسل';

  @override
  String p0HaritadaSenden1UzaktaGorunuyor(Object p0, Object p1) {
    return 'يظهر $p0 على الخريطة على بُعد $p1 منك. إن كنت عنده الآن يمكنك اقتراح هذه النقطة كموقعه الصحيح.\n\nتُرسل هذه النقطة فقط، ولا تتغير الخريطة قبل موافقة فريق MOLA.';
  }

  @override
  String get yerDuzeltmeleri => 'تصحيحات المواقع';

  @override
  String get onayBekleyenDuzeltmeYok =>
      'لا توجد تصحيحات مواقع بانتظار الموافقة.';

  @override
  String p0Kayacak(Object p0) {
    return 'سينتقل $p0';
  }

  @override
  String p0KisiOnerdi(Object p0) {
    return 'اقترحه $p0 أشخاص';
  }

  @override
  String get haritadaBak => 'انظر على الخريطة';
}
