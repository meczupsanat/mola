import 'package:latlong2/latlong.dart';

import '../../model/kultur_puani.dart';
import '../../model/mekan.dart';

// Elle tutulan veri: yerler bu dosyada elle eklenir ve düzeltilir.
// Hikâyeler kaynakların söylediğiyle sınırlı; koordinatlar kaynak alanındaki
// sayfalardan.

/// Gaziantep Kültür Yolu'na eklenen yerler (örnek beş yerin üstüne).
final List<Mekan> gaziantepEkleri = [
  Mekan(
    id: 'bakircilar-carsisi',
    ad: 'Bakırcılar Çarşısı',
    tur: MekanTuru.carsiPazar,
    konum: LatLng(37.061522429892165, 37.38696723883309),
    ozet:
        'Adını bakır ustalarından alan, 19. yüzyıldan kalma üstü örtülü '
        'çarşı sokağı.',
    hikaye:
        'Bakırcılar Çarşısı, Osmanlı döneminde açılan arasta tipi bir çarşı '
        'sokağıdır ve 19. yüzyıla tarihlenir. Adı, burada çalışan bakır '
        'ustalarından gelir. Çarşı, kalenin güneyinde, hanların ve '
        'bedestenlerin arasında uzanır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'alauddevle-camii',
    ad: 'Alaüddevle Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0633736, 37.384903),
    ozet:
        'Dulkadiroğlu beyi Alaüddevle Bozkurt Bey\'in yaptırdığı, 1901\'de '
        'yeniden kurulan cami.',
    hikaye: 'Evliya Çelebi\'ye göre camiyi 1479-1515 arasında hüküm süren Dulkadiroğulları\'nın son beyi Alaüddevle Bozkurt Bey yaptırdı; halk arasında adı Ali Dovla Camii\'ne döner. Zamanla harap oldu, yalnız minaresi ayakta kaldı. Sonra mahallelerin her biri sırayla birer gün imece yaparak beş yıl boyunca çalıştı ve cami 1901\'de mimar Armenek ile usta Kirkor\'un elinden yeniden ibadete açıldı. Mihraptaki kitabenin metnini Hacı Abdullah Edib Efendi yazdı; minber ve vaiz kürsüsü de o yıllarda yenilendi. Yaklaşık 15,3 metrelik tek kubbesi tromplar üzerine oturur. Minaresi camiden küçük bir boşlukla ayrılır, gövdesini zincir motifli bir kuşak sarar. Avlunun siyah beyaz taş döşemesi iç içe dikdörtgenler çizer; mihrabın istiridye kabuğu biçimli nişi, üçgen alınlığı ve yuvarlak pencereleriyle kilise mimarisinden izler taşır.',
    kaynak: 'Ara Altun, "Alâüddevle Camii", TDV İslâm Ansiklopedisi (islamansiklopedisi.org.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: '6 Şubat 2023 depreminden etkilendi, restorasyonda.',
  ),
  Mekan(
    id: 'omeriye-camii',
    ad: 'Ömeriye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0637283, 37.3800926),
    ozet:
        'Kitabesine göre Selçuklu dönemine uzanan, şehrin en eski '
        'camilerinden biri.',
    hikaye: 'Şehrin bilinen en eski dinî yapılarından biridir. Kültür Envanteri onu Büyük Selçuklu dönemine bağlar; üzerindeki üç onarım kitabesi 1210, 1785 ve 1850 tarihlidir. 1210 kitabesinde Ömeriye adı geçmediği için taşın başka bir yapıdan getirilmiş olabileceği düşünülür. Halk arasında Ömereyn, yani "iki Ömer", Cami-i Atik ve Cami-i Köhne diye de anılır. Rivayete göre Hz. Ömer zamanında yapıldı ya da torunu Ömer bin Abdülaziz onardı; bunu belgeleyen bir kayıt yok. Cephesi Antep taş işçiliğinin erken örneklerinden: beyaz kalker ve siyah bazalt sıralar art arda dizilir. Kuzeydeki tek şerefeli minarenin gövdesinde 1920 Antep Savunması\'ndan kalma kurşun ve şarapnel izleri hâlâ görülür. Bir halk inanışına göre cami her yıl biraz daha toprağa gömülür ve tamamen gömüldüğünde kıyamet kopacaktır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Serpil Sungur, "Ömeriye Camii", Türkiye Turizm Ansiklopedisi, 2019 (Küre Ansiklopedi üzerinden); Gaziantep İl Kültür ve Turizm Müdürlüğü',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyondaki yapılar arasında.',
  ),
  Mekan(
    id: 'kendirli-kilisesi',
    ad: 'Kendirli Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0627899, 37.3756828),
    ozet:
        'Vatikan\'dan gelen plana göre 1898-1902 arasında yapılan Katolik '
        'kilisesi.',
    hikaye:
        'Kilisenin yapımı 1898\'de başladı, 1902\'de açıldı. Plan Vatikan\'dan '
        'geldi, Sarkis Usta Karayan projeyi yeniden düzenledi. Adını, '
        'Katolik rahiplerin bellerine bağladığı kendir ipten aldığı '
        'anlatılır. Yapı 1932\'de Halkevi, sonra okul oldu; 2019\'daki '
        'restorasyondan beri bir arkeoloji ve kültürel miras enstitüsü '
        'kullanıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Haritalarda geçici olarak kapalı görünüyor; nedeni açıklanmamış.',
  ),
  Mekan(
    id: 'mevlevihane-vakif-muzesi',
    ad: 'Mevlevihane Vakıf Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.0612, 37.388011),
    ozet:
        'Dört yüzyıllık Mevlevi dergâhında, vakıf eserleri ve halıların '
        'sergilendiği müze.',
    hikaye: 'Müze, Güneydoğu Anadolu\'nun en büyük Mevlevihanesinde. Antep sancakbeyi Yusuf oğlu Mustafa Ağa, kervan yollarının kavşağındaki bu menzil tekkesini 1638\'de yaptırdı. Semahane kapısındaki Farsça kitabenin tarih mısrası Mesnevi\'nin ilk beytiyle aynıdır; Evliya Çelebi bunu Mevlana\'nın bir kerameti saydı. 1675\'te cuma namazı kılınmaya başlanınca tekke cami de oldu; bu yüzden bugün Tekke Camii ya da Mustafa Ağa Camii diye bilinir. Kare semahanenin 6,5 metrelik kubbesi on iki kenarlı bir kasnağa oturur, otuz pencereyle aydınlanır; çevresinde ahşap bir mahfil, mihrabın karşısında mutrip bölümü vardır. 1901 ve 1903 yangınlarında tekkenin hanları ve dükkânları yandı; postnişin Mehmed Münib Efendi 130 bin kuruş harcayıp Buğday Hanı\'nı, Tahmis Kahvehanesi\'ni ve otuz üç dükkânı kendi parasıyla yeniden yaptırdı. Son şeyh Mustafa Dede, şeyh olmadan önce 1910-1918\'de Antep belediye başkanıydı. Tekkeler kapanınca yapı Vakıflar\'a geçti; bugün müzede Mevlevi eşyaları, el yazması Kuranlar, hat örnekleri, kilim ve halılar sergileniyor.',
    kaynak: 'Ş. Barihüda Tanrıkorur, "Gaziantep Mevlevîhânesi", TDV İslâm Ansiklopedisi, 1996 (islamansiklopedisi.org.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Restorasyonda; gitmeden önce ziyarete açık olup olmadığına bak.',
    kapali: true,
    kapaliNedeni: 'Google Haritalar\'da geçici olarak kapalı görünüyor; nedeni açıklanmamış (23 Aralık 2026).',
  ),
  Mekan(
    id: 'ulu-camii',
    ad: 'Gaziantep Ulu Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0618782, 37.388485),
    ozet: 'Memlük dönemine, 14. yüzyıla uzanan, birçok adla anılan cami.',
    hikaye: 'Ulu Cami\'yi Kadı Kemalettin Bey yaptırdı; bu yüzden Kadı Camii ve Kadı Kemalettin Camii diye de anılır, mahallesinden ötürü de Boyacı Camii denir. Yapımı 13. yüzyılın başında başladı, 14. yüzyılda Memlük döneminde tamamlandı; minberindeki kitabe 1358 tarihlidir. Cami son hâlini 1575\'te aldı. Bugünkü minaresi 20. yüzyılda yeniden yapıldı. Antep camilerinin çoğunda olduğu gibi burada da yerel ustaların yaptığı boyu iki metreyi aşan oymalı bir duvar saati var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (Boyacı Mosque, wikipedia.org); H. Kâmil Biçici, "Gaziantep Cami Duvar Saatleri Bezemelerinden Çeşitli Örnekler", Vakıflar Dergisi 34, 2010',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Restorasyonda.',
  ),
  Mekan(
    id: 'sirvani-camii',
    ad: 'Şirvani Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0659218, 37.3817863),
    ozet: 'Kalenin dibindeki, iki şerefeli minaresiyle bilinen eski cami.',
    hikaye: 'Adını, Hz. Hüseyin soyundan geldiğine inanılan Şirvani Mehmet Efendi\'den alır; cami olmadan önce bir Mevlevi tekkesi olduğu anlatılır. Kalenin batısında, Seferpaşa Mahallesi\'ndeki yapı şehrin en eski camilerinden; geçmişi Memlük, Dulkadiroğlu ve Osmanlı dönemlerine uzanır ve 1677\'den önce yapıldığı biliniyor. Minaresinin iki şerefesi olduğu için halk ona İki Şerefeli Camii der. Asıl şaşırtıcı olan minberidir: duvarın içine yapılmış, raylar üzerinde kayan bir minber. Cuma günleri tek kişinin gücüyle dışarı çekilir, hutbe okunduktan sonra yeniden duvara itilir; böylece cemaat ön saflarda daha geniş yer bulur. 6 Şubat 2023 depreminde minaresi ve doğu duvarı yıkıldı, ikinci depremde de ağır hasar gördü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (Şirvani Mosque, wikipedia.org); Gazete Vatan (gazetevatan.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Depremde ağır hasar gördü; içeri girilemeyebilir.',
  ),
  Mekan(
    id: 'panorama-muzesi',
    ad: 'Gaziantep Savunması ve Kahramanlık Panorama Müzesi (Kale)',
    tur: MekanTuru.muze,
    konum: LatLng(37.066383, 37.383267),
    ozet:
        'Kalenin girişinden başlayıp galeride süren, Antep savunmasını '
        'resim, heykel ve maketlerle anlatan müze.',
    hikaye: 'Müze, Gaziantep Kalesi\'nin zindanlarının bulunduğu galerinin Büyükşehir Belediyesi tarafından onarılıp dönüştürülmesiyle kuruldu. Kurtuluş Savaşı sırasında Antep halkının Fransız ve İngiliz işgaline karşı şehri savunmasını anlatır. Gezi kalenin girişinde başlar ve galeriye uzanır; panolar, kahramanların heykelleri ve kabartmalarla savaş alanları, saldırılar, savunmanın kahramanları ve halkın yaşadığı zorluklar canlandırılır. Sergi, şehre "Gazi" unvanının verilmesine giden direnişi anlatır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com)',
    ucret:
        'Ücretli (Büyükşehir Belediyesi müzesi); güncel tutar henüz '
        'doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni: 'İçinde bulunduğu Gaziantep Kalesi Google Haritalar\'da geçici olarak kapalı görünüyor (23 Aralık 2026).',
  ),
  Mekan(
    id: 'panorama-25-aralik-muzesi',
    ad: 'Panorama 25 Aralık Gaziantep Savunması ve Kahramanlık Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.065715, 37.379625),
    ozet:
        'Derekenarı Caddesi\'nde, Antep savunmasını büyük yağlıboya '
        'tablolar ve gazilerin bağışladığı eşyalarla anlatan müze.',
    hikaye:
        'Seferpaşa\'da, eskiden redif deposu, sonra jandarma alanı olan '
        'yerde kuruldu. Rus ressam Alexander Samsonov\'un savaşın ayrı '
        'anlarını gösteren 14 yağlıboya tablosu dört salona yayılır. '
        'Gazilerin ve şehit yakınlarının bağışladığı silahlar, giysiler, '
        'çatışmada hasar gören evlerin kapı ve pencereleri ile 1920 '
        'tarihli bir harita da sergidedir.',
    kaynak: 'Daily Sabah; İstiklal Gazetesi',
    adres: 'Karagöz Mah., Derekenarı Cd. No:39, Şahinbey',
    ucret:
        'Ücretli (Büyükşehir Belediyesi müzesi); güncel tutar henüz '
        'doğrulanmadı.',
    not:
        'Girişi yapının dış cephesinde değil, iç avluda: merdivenlerden '
        'çık, sağdaki yapıya doğru yaklaşık 50 metre yürü.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tahmis-kahvesi',
    ad: 'Tahmis Kahvesi',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.061435728, 37.387646401),
    ozet: '17. yüzyıldan kalma, bugün de kahve içilen tarihî kahvehane.',
    hikaye:
        'Tahmis Kahvesi, Osmanlı döneminde 17. yüzyılda açılmış bir '
        'kahvehanedir. Kültür Envanteri onu yaşayan kültürel miras olarak '
        'kaydeder: yüzyıllardır aynı yerde kahve pişirilip içilir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'millet-hani',
    ad: 'Millet Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0648133, 37.3844388),
    ozet:
        'Kökeni 16. yüzyıla uzanan, bugün zanaat atölyeleri ve Baklava '
        'Müzesi\'nin bulunduğu han.',
    hikaye:
        'Han, sadrazam Lala Mustafa Paşa\'nın 1571-1572\'de yaptırdığı bir '
        'karanlık bedesten olarak başladı, sonra bugünkü hâline '
        'genişletildi. Yıkımlar ve savaş yıllarında hasar gördü; 1996\'da '
        'satın alan Mustafa Geylani onu 2001\'de onardı. Bugün atölyelerinde '
        'Antep\'in geleneksel zanaatlerini sürdüren ustalar çalışır ve kurs '
        'verir. Göz doktoru Doç. Dr. Oğuzhan Saygılı\'nın kurduğu Baklava '
        'Müzesi de 2018\'den beri bu handadır; baklavanın her aşaması '
        'ziyaretçinin gözü önünde yapılır.',
    kaynak: 'Kültür Envanteri; Daily Sabah ve TRT Haber (2018)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gumruk-hani',
    ad: 'Gümrük Hanı (Yaşayan Müze)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.06379526531997, 37.384461186045826),
    ozet:
        '1873-78\'de yolcular için yapılan, bugün zanaat ustalarının '
        'çalıştığı Yaşayan Müze.',
    hikaye:
        'Hanı Hacı Ömer Efendi 1873-1878 arasında yolcu hanı olarak '
        'yaptırdı: alt katta depolar ve ahırlar, üst katta konuk odaları '
        'vardı. Şahinbey Belediyesi\'nin onarımından sonra 2012\'de Yaşayan '
        'Müze olarak açıldı. Bugün gümüş işçiliği, tesbih, halı dokuma, '
        'mozaik, cam üfleme ve sedef kakma ustaları burada üretip satar.',
    kaynak: 'Kültür Envanteri; Okul Dışı Öğrenme (EBA)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kemikli-bedesten',
    ad: 'Kemikli Bedesten',
    tur: MekanTuru.carsiPazar,
    konum: LatLng(37.060845864, 37.387083399),
    ozet:
        '1865\'te yapılan, adını temel kazısında çıkan kemiklerden alan 72 '
        'dükkânlı bedesten.',
    hikaye:
        'Resmî adı Mecidiye Bedesteni olan yapıyı Müftü Hacı Osman Efendi '
        '1865\'te yaptırdı. Kesme taştan dikdörtgen yapı iki bölümde 72 '
        'dükkân barındırır. Halkın verdiği Kemikli adı, temel kazılırken '
        'çıkan kemiklerden gelir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hamam-muzesi',
    ad: 'Hamam Müzesi (Lala Mustafa Paşa Hamamı)',
    tur: MekanTuru.muze,
    konum: LatLng(37.0649583, 37.3825554),
    ozet:
        'Lala Mustafa Paşa külliyesinin 16. yüzyıldan kalma hamamı, bugün '
        'hamam kültürünü anlatan müze.',
    hikaye: 'Hamam, Lala Mustafa Paşa\'nın kurduğu külliyenin hamam bölümüdür; vakfiyesine göre 1577\'de yapıldı ve şehirde uzun yıllar "Paşa Hamamı" diye anıldı. Dokuz basamakla inilen sivri kemerli girişten kubbeli soğukluğa, ılıklığa ve ortasında sekizgen göbek taşı olan sıcaklığa geçilir. Büyükşehir Belediyesi\'nin onarımından sonra 2015\'te Hamam Müzesi olarak açıldı. Soğukluk, ılıklık ve sıcaklık bölümleri aslına uygun canlandırılmış; balmumu figürler ve maketlerle Antep\'in hamam eşyaları ve hamam gelenekleri anlatılır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü (gaziantep.ktb.gov.tr); Kültür Envanteri; Okul Dışı Öğrenme (EBA)',
    ucret:
        'Ücretli (Büyükşehir Belediyesi müzesi); güncel tutar henüz '
        'doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'oyun-oyuncak-muzesi',
    ad: 'Gaziantep Oyun ve Oyuncak Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.061317, 37.377131),
    ozet:
        'Bey Mahallesi\'nde, 1700\'lerden 1990\'lara oyuncakları sergileyen '
        'müze.',
    hikaye: 'Müze 6 Nisan 2013\'te, şehrin en eski semtlerinden Bey Mahallesi\'nde belediyenin onardığı üç katlı tarihî bir yapıda açıldı. Gaziantep Kent Konseyi\'nin kurduğu müze, Türkiye\'de açılan dördüncü oyuncak müzesi; küratörü yazar Sunay Akın\'dır. 1700\'lerden 1990\'lara uzanan yaklaşık 600 el yapımı oyuncak, çizgi film kahramanlarından oyuncaklar ve bebek evleri sekiz galeride sergilenir. Yapının altındaki iki katlı mağara da müzenin parçasıdır.',
    kaynak:
        'Gaziantep İl Kültür ve Turizm Müdürlüğü (gaziantep.ktb.gov.tr); '
        'OpenStreetMap (Mapcarta); turkeyora.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'ataturk-ani-muzesi',
    ad: 'Atatürk Anı Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.061493, 37.377186),
    ozet:
        'Bey Mahallesi\'nde, Atatürk\'ün 1933\'te kaldığı anılan tarihî konak.',
    hikaye: 'Bey Mahallesi\'ndeki bu taş konak, Atatürk\'ün 1933\'te Gaziantep\'e geldiğinde kaldığı ev olarak anılır. Müze, ortak bir avluyu paylaşan iki yapıdan oluşur. Birincisinde Atatürk\'ün ziyaretinde kaldığı odanın aslına uygun bir kopyası var; içinde onun kullandığı karyola, su içtiği bir fincan ve okuduğu kitaplar gibi özgün eşyaları duruyor. İkinci yapıda Atatürk Araştırma Kütüphanesi ve Antep Savunması üzerine bir sözlü tarih odası bulunur; savunmanın kahramanlarını anlatan bir film, dönemin halkının kullandığı eşyalar ve şehrin tarihi üzerine yüzlerce yayın sergilenir.',
    kaynak:
        'Gaziantep İl Kültür ve Turizm Müdürlüğü (gaziantep.ktb.gov.tr); '
        'Kültür Envanteri',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'arkeoloji-muzesi',
    ad: 'Gaziantep Arkeoloji Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.06889, 37.37833),
    ozet:
        'Paleolitik çağdan Osmanlı\'ya uzanan koleksiyonuyla şehrin ilk '
        'müzesi.',
    hikaye: 'Müzenin kuruluş çalışmaları 1944\'te Sabahat Göğüş\'ün öncülüğünde başladı; ilk buluntular Nuri Mehmet Paşa Camii\'nde toplandı. Bugünkü binası 1969\'da açıldı. Koleksiyon Paleolitik çağdan Osmanlı dönemine uzanır; eserler Dülük, Zincirli Höyük, Karkamış, Tilmen Höyük ve Yesemek gibi bölgenin önemli kazılarından gelir. Zemin katta tarih öncesinden Demir Çağı\'na, üst katlarda Hitit\'ten Bizans\'a uzanan eserler var. Müzenin simgesi, "dünyanın en eski gülücüğü" diye anılan küçük bir Neolitik pişmiş toprak yüz. Yesemek\'teki taş atölyesinden gelen yarım kalmış bazalt heykeller Geç Hitit ustalarının nasıl çalıştığını gösterir; bir mamut iskeleti de sergilenir. Müze yenilendikten sonra 18 Mayıs 2017\'de yeniden açıldı.',
    kaynak:
        'Anadolu Ajansı ("Dünyanın en eski gülücüğü Gaziantep Arkeoloji '
        'Müzesi\'nde sergilenecek"); Küre Ansiklopedi; turkeyora.com',
    ucret:
        'T.C. vatandaşına 200 TL; 18 yaş altı ve 65 yaş üstü ücretsiz. '
        'Pazartesi kapalı. (Bakanlık müze sayfası, Aralık 2026)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kayna-sabun-pekmez-muzesi',
    ad: 'Kayna Sabun ve Pekmez Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.0661242, 37.3858263),
    ozet:
        'Pekmezci ailesinin eski sabun ve pekmez imalathanesinde kurulan '
        'müze.',
    hikaye:
        'Müze, Pekmezci ailesinin eski sabun ve pekmez imalathanesindedir. '
        'KUDEB 2021\'de onarıma başladı, restorasyon 2023\'ün sonunda '
        'tamamlandı. Antep\'te sabunun ve pekmezin nasıl yapıldığı burada '
        'anlatılır.',
    kaynak: 'Okul Dışı Öğrenme (EBA); turkeyora.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'udma-peynir-muzesi',
    ad: 'Udma Peynir Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.0613922, 37.3886033),
    ozet:
        'Şehrin en eski çifte hamamlarından birinde kurulan peynir müzesi '
        've lokantası.',
    hikaye:
        'Müze ve lokanta, Gaziantep\'in en eski çifte hamamlarından birinde '
        'kuruldu. Vakıflar\'ın onardığı yapı 15 Eylül 2022\'de GastroAntep '
        'sırasında açıldı; Antep\'in peynir kültürü burada anlatılır.',
    kaynak: 'Okul Dışı Öğrenme (EBA); turkeyora.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'milli-mucadele-muzesi',
    ad: 'Şahinbey Milli Mücadele Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.0579206, 37.3909795),
    ozet:
        'Antep\'in Kurtuluş Savaşı\'ndaki direnişini on iki odalı tarihî bir '
        'yapıda anlatan müze.',
    hikaye: 'Müze, Ulucanlar\'da Şehitler Caddesi\'ndeki on iki odalı tarihî bir yapıda ve altındaki mağaralarda kurulu. Antep halkının Kurtuluş Savaşı\'ndaki direnişini belgelerle, tarih sırasıyla anlatır. İngiliz ve Fransız silahlarının yanında halkın savaşta kullandığı tabancalar, av tüfekleri, kılıçlar, hançerler, satırlar, baltalar ve kürekler sergilenir. Mağaralarda ışık ve sesle canlandırılan sahneler var; bunlardan birinde çok boyutlu ışık gösterisiyle bir sabun imalathanesi canlandırılır. Son mağara geçici sergi alanıdır ve İhsan Bey Kasteli sokağına açılan çıkışa götürür. Yandaki binalarda müze atölyesi, kütüphane ve toplantı salonları var.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü (gaziantep.ktb.gov.tr); Okul Dışı Öğrenme (EBA)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'bayazhan-kent-muzesi',
    ad: 'Bayazhan (Kent Müzesi ve lokanta)',
    tur: MekanTuru.muze,
    konum: LatLng(37.061746, 37.370799),
    ozet:
        'Tütün tüccarı Bayaz Ahmet Efendi\'nin 1909\'da yaptırdığı, 2009\'dan '
        'beri kent müzesi olan yapı.',
    hikaye:
        'Tütün tüccarı Bayaz Ahmet Efendi bu yapıyı 1909\'da yaptırdı; bir '
        'dönem tütün deposu olarak kullanıldı. 2009\'dan beri Gaziantep Kent '
        'Müzesi\'dir. Müze şehrin tarihini, gezilecek yerlerini, doğasını, '
        'ekonomisini, el sanatlarını ve mutfağını anlatır. Yapıda Antep '
        'yemekleri sunan bir lokanta, bir kafe ve el sanatları dükkânları '
        'da var.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü; turkeyora.com',
    ucret:
        'Ücretli (Büyükşehir Belediyesi müzesi); güncel tutar henüz '
        'doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Kent müzesi bölümü haritalarda geçici kapalı görünüyor; handaki lokanta açık.',
  ),
  Mekan(
    id: 'seyh-fethullah-camii',
    ad: 'Şeyh Fethullah Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0593758, 37.3911896),
    ozet:
        '1564\'te tamamlanan, yelpaze gibi açılan tonozlarıyla eşsiz bir '
        'külliye camisi.',
    hikaye: 'Cami, Şeyh Abdüllatif\'in oğlu ve Hz. Ebubekir soyundan geldiği anlatılan Şeyh Fethullah\'ın adını taşır. Külliyenin kitabesi ve mimarı bilinmiyor; şeyhin 1559 ve 1564 tarihli iki vakfiyesine göre 1550\'lerde yapıldı. Kültür Envanteri onu Mimar Sinan\'ın yapıları arasında sayar. Vakfiyelere göre cami; zaviye, hamam, medrese, kastel, mezarlık ve bir evle birlikte bir külliyeydi. Kadı sicillerinde, yukarıdaki Şah Veli Camii\'nden ayırmak için "Aşağı Şeyh Camii" diye geçer. Harimin örtüsü ortadaki sekizgen taş ayaktan yelpaze gibi açılan tonozlarla kurulur; ansiklopedi bu örtüyü benzerlerinden daha gelişmiş bulur. Mihrabı ve minberi Memlük işini andıran renkli taş kakmalarla süslü. Şeyh Fethullah caminin güneyindeki mezarlıkta, açık bir kabirde yatar; halk bu mezarlığa Şıh Ocağı der. Kurtuluş Savaşı\'nda Fransız kuşatmasında ölenlerden bazıları da zaviyenin doğusundaki mezarlığa gömüldü.',
    kaynak: 'Sevgi Parlak, "Şeyh Fethullah Külliyesi", TDV İslâm Ansiklopedisi, 2010 (islamansiklopedisi.org.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: '6 Şubat 2023 depreminde hasar gördü.',
  ),
  Mekan(
    id: 'tahtani-camii',
    ad: 'Tahtani Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0650558, 37.3847351),
    ozet:
        'İlk hâlinde ahşap olduğu için Tahtalı diye anılan, 1557 belgesinde '
        'geçen cami.',
    hikaye:
        'Caminin yapılış tarihi bilinmiyor; 1557 tarihli bir belgede geçer '
        've 1563\'te Maraş valisi Osman Paşa tarafından onarıldı. İlk '
        'hâlinde ahşap olduğu, Tahtani ya da Tahtalı adının buradan geldiği '
        'anlatılır. 1804\'te büyük onarım gördü, 2011\'de Vakıflar restore '
        'etti.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'haci-veli-camii',
    ad: 'Hacı Veli Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.060657805, 37.386035734),
    ozet:
        'Adı 1645 kaydında geçen, cemaate dar geldikçe iki kez büyütülen '
        'cami.',
    hikaye:
        'Kitabesine göre camiyi Hacı Veli yaptırdı; adı 1645 tarihli bir '
        'mahkeme kaydında geçer. 1746\'da genişletildi; 1913\'te cemaate dar '
        'geldiği için yeniden büyütüldüğünü pembe mermer mihraptaki yazı '
        'anlatır. Belediye ve Tuzhanı sokaklarının köşesindedir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karanazar-nezaretyan-konagi',
    ad: 'Karanazar Nezaretyan Konağı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0625305, 37.3776245),
    ozet:
        'Bey Mahallesi\'nde 1856\'da yapılan, bir dönem İran ticaret '
        'konsolosluğu olan konak.',
    hikaye: 'Bey Mahallesi\'ndeki iki katlı konağı 1856\'da Ermeni sarraf Karanazar Nezaretyan yaptırdı; avlunun öbür yanındaki müştemilat 1894\'te eklendi. Ev, zamanında İran Ticaret Konsolosluğu olarak kullanıldı; "Cennet" adı verilen kubbeli odası bir dönem kilise işlevi gördü. 1896\'dan 1915\'e kadar burada Guertasirats adlı bir Ermeni kız okulu çalıştı. Kurtuluş Savaşı\'ndan sonra konağı varlıklı bir Antep ailesi satın aldı, 1965\'te de Kimya ailesine geçti; bu yüzden Abdülkadir Kimya Evi diye de bilinir. Taş duvarlı evin içi baştan sona ahşap kaplıdır. Duvar ve tavanlarda doğal boyalarla yapılmış resimler var: İstanbul, Kız Kulesi, aslanı öldüren Samson, kuzularıyla bir çoban, çiçek arabalı bir kız, Paris\'teki Trocadero Sarayı ve eski bir Antep köyü manzarası. Çiçek arabalı kızın resmi 1913 tarihli. 1935-1940 arasında ressam Cevdet Bey resimlerin bakımını yaptı ve tanınmış Türk büyüklerinin portrelerinin bulunduğu madalyonlar ekledi. Eyvan duvarı boyunca uzun bir Ermenice yazı kuşağı uzanır. Bugün avlusu kafe olarak kullanılıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com; Esra Yıldız Bakan, Gaziantep Kent Merkezinde Bulunan Gayrimüslim Yapıları ve Katalog Çalışması, yüksek lisans tezi, 2022)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kozluca-kasteli',
    ad: 'Kozluca Kasteli',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.060653198, 37.389153034),
    ozet: '16. yüzyıldan kalma, Antep\'e özgü yeraltı su yapısı.',
    hikaye:
        'Kastel, Antep\'e özgü bir su yapısıdır: suyu yeraltından, '
        'buharlaşmadan halka ulaştırmak için yapılır. Kozluca Kasteli 16. '
        'yüzyıldan kalmadır; Kültür Envanteri onu UNESCO Dünya Mirası '
        'Geçici Listesi temasıyla kaydeder.',
    kaynak: 'Kültür Envanteri',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'pisirici-mescidi',
    ad: 'Pişirici Mescidi ve Kasteli',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059444165, 37.389187834),
    ozet: 'Kayaya oyulmuş yeraltı mescidi ve yanındaki kastel.',
    hikaye:
        'Müftüoğlu ve Bişirici sokaklarının köşesindeki mescit, kayaya '
        'oyulmuş bir yeraltı mescididir: kare ayaklar ve beşik tonozla '
        'örtülüdür, mihrabında Kelime-i Tevhid yazılıdır. Yanındaki kastel '
        'muhtemelen 16. yüzyılın sonu ile 17. yüzyılın başından, mescit ise '
        '19. yüzyıldandır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyonda; 6 Şubat 2023 depreminden etkilendi.',
  ),
  Mekan(
    id: 'imam-cagdas',
    ad: 'İmam Çağdaş',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.063467, 37.385224),
    ozet: '1887\'den beri çarşıda baklava ve kebap yapan lokanta.',
    hikaye:
        'İmam Çağdaş 1887\'den beri açık; eski çarşının içindedir. En çok '
        'övülen yemeği şerbetli baklavası; alinazik, lahmacun ve sebzeli '
        'kebap da öne çıkar.',
    kaynak: 'Fodor\'s',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'firik-by-acioglu',
    ad: 'Firik by Acıoğlu',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.060187, 37.376313),
    ozet:
        'Bey Mahallesi\'nde 130 yılı aşkın bir taş konakta, Gaziantep\'in '
        'ilk Michelin yıldızlı restoranı.',
    hikaye:
        'Acıoğlu ailesi 1961\'den beri Gaziantep\'te lokantacılık yapıyor. '
        'Firik, Bey Mahallesi\'ndeki 130 yılı aşkın bir taş konakta, şef '
        'Kadir Boyacı\'nın mutfağıyla Antep yemeklerini yeniden yorumlar; '
        'Bey Kebabı ve incirli humus bilinen tabaklarıdır. Michelin Türkiye '
        '2027 rehberinde, Aralık 2026\'da Gaziantep\'in ilk Michelin '
        'yıldızını aldı.',
    kaynak:
        'Oggusto (Kadir Boyacı röportajı); ViaMichelin; Haberkenti, '
        '3 Aralık 2026; konum Müslüm\'ün paylaştığı harita kaydı',
    erisilebilirlik: 'Girişi tekerlekli sandalyeye uygun.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'elmacipazari-gulluoglu',
    ad: 'Elmacıpazarı Güllüoğlu',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.061264431, 37.386743964),
    ozet:
        '1871\'de Güllü Çelebi\'nin açtığı, bugün altıncı kuşağın işlettiği '
        'baklavacı.',
    hikaye:
        'Güllü Çelebi 1871\'de Gaziantep\'te baklava yapmaya başladı; Şam\'dan '
        'dönüşte Uzun Çarşı\'da dükkân açtığı anlatılır. Dükkânı bugün '
        'altıncı kuşak işletiyor. Kültür Envanteri onu yaşayan kültürel '
        'miras olarak kaydeder.',
    kaynak: 'Kültür Envanteri; Table Journey',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hasan-suzer-etnografya-muzesi',
    ad: 'Hasan Süzer Etnografya Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.06144, 37.37754),
    ozet:
        'Bey Mahallesi\'nde, geçen yüzyılın başında yapılmış bir Antep '
        'evinde kurulmuş etnografya müzesi.',
    hikaye:
        'Ev, Bey Mahallesi\'nde Hanifioğlu Sokağı\'ndadır; sahibi onu Kültür '
        've Turizm Bakanlığı\'na bağışladı. Kayaya oyulmuş bir mahzenin '
        'üstünde üç katı, hayat denen avlusu ve selamlığı var. İçinde '
        'gündelik ev yaşamı, tandır odası, çıkrık başındaki figürler ve '
        'geleneksel hamam eşyaları sergilenir.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü; turkeyora.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Haritalarda kalıcı olarak kapalı görünüyor; nedeni açıklanmamış.',
  ),
  Mekan(
    id: 'medusa-cam-eserler-muzesi',
    ad: 'Medusa Cam Eserler Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.066909, 37.381824),
    ozet:
        'Türkiye\'nin ilk cam müzesi olarak açılan, antik cam eserleri '
        'sergileyen özel müze.',
    hikaye: 'Gaziantepli Füsun ve Kamil İşsever çifti on beş yıl boyunca antik cam topladı, sonra kalenin yakınındaki eski bir Antep evini satın alıp onarttı ve koleksiyonu burada açtı. Müzede çoğu Roma ve Bizans dönemine ait yaklaşık 4 bin cam eser, 500\'ü aşkın başka eser, porselenler, el işi eski yorgan ve örtüler ile çok sayıda antik sikke var. Çift, müzeyi Türkiye\'nin ilk cam müzesi ve Gaziantep\'in ilk özel müzesi olarak tanıtıyor; adını Yunan mitolojisindeki Medusa\'dan aldılar.',
    kaynak:
        'Anadolu Ajansı, Hürriyet Daily News üzerinden ("Antique glass '
        'pieces on display in Gaziantep\'s private museum", 6 Aralık 2013)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        '2008\'de açılan müze, maddi nedenlerle 2019\'da kapandı (Vikipedi).',
  ),
  Mekan(
    id: 'huseyin-pasa-hamami',
    ad: 'Hüseyin Paşa Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.061012, 37.384399),
    ozet: '1727\'den kalma hamam; bugün büyük kısmı dükkânlara dönüşmüş.',
    hikaye: 'Hamamı 1727\'de Osmanlı döneminin önde gelen isimlerinden Hüseyin Paşa hayır işi olarak yaptırdı. Taş ve tuğladan yapılmıştır. Soğukluk bölümünün kubbesi kare, ılıklığınki dikdörtgen, sıcaklığınki yıldız biçimlidir; sıcaklıkta altı eyvan vardır. Hamam artık çalışmıyor; zamanla büyük kısmı dükkânlara ve depoya dönüştü, bakımsız kalmıştır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); İ. Ay, Ş. Ergin, M. Dal, "Gaziantep Taş Hamamlarındaki Alterasyonların Analizi", Yakın Mimarlık Dergisi (2025)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'guven-han',
    ad: 'Güven Han (Basmacı Hanı)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059498, 37.384758),
    ozet: '20. yüzyıldan kalma bir han.',
    hikaye: 'Basmacı Hanı diye de bilinen Güven Han\'ın 19. yüzyılda yapıldığı düşünülüyor. İlk hâlinde yolcuların konakladığı bir handı: alt katta dükkânlar, depolar ve ahırlar, üst katta konaklama odaları vardı. Sonradan yapılan eklerle biçimi değişti; bugün dükkân ve depo olarak kullanılıyor.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Hanlar" (gaziantep.ktb.gov.tr)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'amerikan-hastanesi',
    ad: 'Amerikan Hastanesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0599653, 37.3738973),
    ozet:
        '1879\'da kurulan, bugün de hastane olarak çalışan şehrin ilk modern '
        'hastanelerinden biri.',
    hikaye: '1848\'de Antep\'e yerleşen Dr. Azariah Smith\'in Yale\'deki sınıf arkadaşları, onun anısına bir hastane kurmak için bağış topladı. Amerikan Board misyonerlerinin yaptırdığı Azariah Smith Anma Hastanesi\'nin yapımı 1879\'da başladı, 1880\'de bitti. Hastane 1884\'te 10 yatakla hasta kabul etmeye başladı; sonra eklenen kadın ve çocuk koğuşlarıyla yatak sayısı 42\'ye çıktı. Merkezî Türkiye Koleji\'nin tıp bölümünün uygulama hastanesiydi. Din, ırk ya da cinsiyet ayrımı yapmadan Türk, Ermeni, Kürt, Arap, Rum ve Yahudi hastalara bakıldı. Bugün acil servisin ve yönetimin bulunduğu bina 1905\'te yapıldı. Hastane tarihî dokusu korunarak bugün de Gaziantep Amerikan Hastanesi adıyla hizmet veriyor.',
    kaynak: 'Faruk Taşkın ve Metin Aksoy, "Antep Amerikan Hastanesi ve Bölge Halkı Üzerindeki Etkisi (1880-1920)", Turkish Studies, 2015; doktorsitesi.com',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Çalışan bir hastane; tarihî binaya dışarıdan bakılır.',
  ),
  Mekan(
    id: 'ali-ihsan-gogus-muzesi',
    ad: 'Ali İhsan Göğüş Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.061005, 37.376589),
    ozet:
        'Türkiye\'nin ilk Turizm Bakanı Ali İhsan Göğüş\'ün kitapları ve '
        'eşyalarıyla müze ve araştırma merkezi.',
    hikaye:
        'Gaziantepli Ali İhsan Göğüş, Türkiye\'nin ilk Turizm Bakanı\'dır. '
        'Müzede onun kütüphanesi ve kişisel eşyaları sergilenir; ikinci '
        'katta Gaziantep Araştırmaları Merkezi bulunur. Üçüncü kattaki '
        'kafeden geleneksel Antep evlerine bakılır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'bey-mahallesi',
    ad: 'Bey Mahallesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0614, 37.377),
    ozet:
        'Taş konakları, dar sokakları ve müzeleriyle Antep\'in tarihî '
        'mahallelerinden biri.',
    hikaye:
        'Kalenin batısındaki Bey Mahallesi, onarılmış taş evleri ve '
        'sokaklarıyla şehrin tarihî dokusunun korunduğu yerlerden biridir. '
        'Atatürk Anı Müzesi, Hasan Süzer Etnografya Müzesi, Ali İhsan Göğüş '
        'Müzesi ve Karanazar Nezaretyan Konağı bu mahallede ya da hemen '
        'yanındadır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tutlu-hamami',
    ad: 'Tutlu Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.062794, 37.385169),
    ozet:
        'Eski Saray Caddesi\'nde, sıcaklık bölümünden küçük bir kısmı ayakta '
        'kalan Osmanlı hamamı.',
    hikaye:
        'Yapım tarihi bilinmiyor; halk arasında Yavuz Sultan Selim '
        'dönemine, Mercidabık Savaşı\'na giden askerler yıkansın diye '
        'yapıldığı anlatılır. Evliya Çelebi Seyahatnamesi\'nde Hengâme '
        'Hamamı adıyla geçer. Bugün yalnız sıcaklığının bir bölümü duruyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sehitler-abidesi',
    ad: 'Şehitler Abidesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.063209, 37.376437),
    ozet: 'Antep savunmasında hayatını kaybedenler için dikilmiş anıt.',
    hikaye: 'Anıt, Kurtuluş Savaşı\'nda Antep\'i Fransız işgaline karşı savunurken hayatını kaybedenler için 25 Aralık 1935\'te dikildi; bu tarih, işgalin 1921\'de sona erdiği günün yıl dönümüdür. Şehrin Fransız işgali 5 Kasım 1919\'da başlamış, Antep Savunması 1 Nisan 1920\'den 7 Şubat 1921\'e kadar sürmüştü. Batı cephesindeki yazıda, şehir halkı adına, anıtın "şehitlerin semaya kaldırdığı şehadet parmağı" olduğu söylenir; güney cephede savunmanın ve anıtın tarihleri ile şehitlerin adlarının yazılı olduğu levhalar var. Anıt, Çınarlı Camii\'nin ve Antep Savunması Şehitliği\'nin yukarısındadır; birkaç metre güneyinde şehre verilen İstiklal Madalyası\'nı temsil eden bir anıt daha bulunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'merkez-bankasi-binasi',
    ad: 'Eski Merkez Bankası Binası',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.061918, 37.379333),
    ozet:
        'Antep\'in 20. yüzyıl başı kesme taş mimarisinin örneklerinden '
        'tescilli bir banka binası.',
    hikaye:
        'Yirminci yüzyılda yapılan bina, şehrin geleneksel taş işçiliğini '
        'yeni bir işlevle, bankacılıkla buluşturur. Cephesindeki taş '
        'süslemeler o dönemin kamu yapılarının Antep\'e nasıl uyarlandığını '
        'gösterir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Dışarıdan bakılır.',
  ),
  Mekan(
    id: 'vartanyan-okulu',
    ad: 'Vartanyan Okulu kalıntısı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059959, 37.375833),
    ozet: '1880\'de açılan Ermeni okulundan duvar kalıntıları kalmış.',
    hikaye:
        'Vartanyan Okulu 1880\'de açıldı, 1899\'da anaokulu eklendi. Bugün '
        'yalnız duvar kalıntıları duruyor; okulun kitabesi Gaziantep '
        'Arkeoloji Müzesi\'nde korunuyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Yalnız duvar kalıntıları var.',
  ),
  Mekan(
    id: 'elektrik-fabrikasi',
    ad: 'Eski Elektrik Fabrikası',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.063638, 37.37553),
    ozet: 'Şehre ilk elektriği veren 1932 yapımı fabrika binası.',
    hikaye: 'Fabrika, Kendirli Katolik Kilisesi\'nin bahçesinin bir bölümü üzerine kuruldu ve 1932\'de çalışmaya başlayarak şehre elektrik vermeye başladı. Cumhuriyet\'in ilk yıllarının sanayi yapılarından biri olan bina, Tufan Hamam Sokağı ile Kemal Köker Caddesi\'nin köşesindedir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Özge Nihan Güleken ve Zeynep Gül Ünal, "Gaziantep Kendirli Kilisesi ve Latin Okulu Koruma ve Restorasyon Önerisi", 2018',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tekke-cesmesi',
    ad: 'Tekke Çeşmesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.060968, 37.387907),
    ozet:
        'Şeyh İsmail\'in 1906\'da yaptırdığı, kitabesi tarih düşürmeli çeşme.',
    hikaye: 'Çeşme, Mevlevihane Tekke Camii\'nin son cemaat yerinin kuzeydoğusuna bitişiktir. Kitabesine göre Mevlevihane\'nin şeyhi İsmail Hakkı Dede tarafından 10 Muharrem 1324\'te, yani 6 Mart 1906\'da yaptırıldı; TDV İslâm Ansiklopedisi\'ne göre kitabeyi şeyh kendisi yazdı. Pembemsi taştan, dört satır talik yazılı kitabede çeşmenin suyu zemzeme benzetilir. Cephesi beyaz kesme taştan, saçağı ve teknesi siyah taştan, süslemeleri renkli taşlardandır. 2013\'te Vakıflar\'ın restorasyonunda çeşme tamamen söküldü; kitabe dışındaki bütün taşlar yenilendi ve 2014\'te özgün düzeninde yeniden kuruldu.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com; Alper Altın, Gaziantep Türk İslam Mimarisi, 2025); Ş. Barihüda Tanrıkorur, "Gaziantep Mevlevîhânesi", TDV İslâm Ansiklopedisi',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'bekir-bey-mektebi',
    ad: 'Bekir Bey Mektebi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.06359, 37.391404),
    ozet:
        'Bekir Bey Camii\'nin yanında, 19. yüzyıl sonundan kalma bir sıbyan '
        'mektebi.',
    hikaye:
        'Mahalle çocuklarının ilk okuma yazmayı öğrendiği sıbyan '
        'mekteplerinden biridir. Caminin hemen yanında durması, Osmanlı '
        'mahallesinde ibadet ve eğitimin nasıl iç içe olduğunu gösterir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'ahmet-celebi-medresesi',
    ad: 'Ahmet Çelebi Medresesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.056147, 37.39278),
    ozet:
        '1713 yapımı medrese; 1950\'lerden beri öğrenci yurdu olarak '
        'kullanılıyor.',
    hikaye: 'Ramazaniye Medresesi diye de bilinen yapı, Ahmet Çelebi Camii\'nin güney ve doğu cephelerine yaslanır. Kapısının üstündeki on beyitlik talik kitabeye göre 1713\'te, Şeyh Ramazan Efendi\'nin oğlu Ahmet Çelebi tarafından yaptırıldı; camiyi 1673\'te yaptıran da babası Şeyh Ramazan\'dı. Kitabe kurucuyu ve yapının güzelliğini över, okulun ilmi yaymak için kurulduğunu söyler; son beyitteki Ramazaniyye adı medresenin öbür adını verir. Vakfiyesine göre külliyede bir sıbyan mektebi, bir mutfak ve dükkânlar da vardı; dükkânlar bugün yok. L planlı medresenin öğrenci odaları avlunun güney ve doğu yanlarını çevirir. İlk hâlinde tek katlıydı; 20. yüzyılda üstüne betonarme bir kat eklendi, 1950\'lerde yurt olarak kullanılmaya başladı ve odaları değiştirildi. 1980\'lerde özgün girişi kaldırıldı, sonra daha içeride ve farklı biçimde yeniden yapıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com; Alper Altın, Gaziantep Türk İslam Mimarisi, 2025); H. Kâmil Biçici, Vakıflar Dergisi 34, 2010',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 0,
    ),
    not: 'Öğrenci yurdu; içeri girmek için izin gerekebilir.',
  ),
  Mekan(
    id: 'balikli-mescidi-kutuphanesi',
    ad: 'Balıklı Mescidi Kütüphanesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.061006, 37.38056),
    ozet: '18. yüzyıl mescidinin yanındaki tarihî kütüphane.',
    hikaye:
        'On sekizinci yüzyıldan kalan yapı, Antep\'in vakıf kütüphanesi '
        'geleneğinin izini taşır. 2023 depremlerinden etkilendi ve onarım '
        'görüyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni: '2023 depremlerinden etkilendi ve onarım görüyor.',
  ),
  Mekan(
    id: 'oksuzler-mescidi',
    ad: 'Öksüzler Mescidi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.055822, 37.391053),
    ozet: 'Hacı Hamza Mescidi adıyla da bilinen 16. yüzyıl mescidi.',
    hikaye:
        'On altıncı yüzyıldan kalan küçük mahalle mescidi, Antep\'in en eski '
        'ibadet yerlerinden biridir. Bugün de ibadete açıktır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hisvahan',
    ad: 'Hışvahan',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.065129, 37.383094),
    ozet:
        'Kalenin karşısında, yaklaşık 500 yıllık bir han; bugün lokanta ve '
        'küçük otel.',
    hikaye: 'Lala Mustafa Paşa Hanı diye de bilinen Hışvahan, adını taşıdığı Lala Mustafa Paşa Külliyesi\'nin ana yapısıdır. 16. yüzyılın sonunda yapıldı, 19. yüzyılda büyük ölçüde yenilendi. Araştırmacılar onu şehrin en eski yoğun ticaret yapısı ve kalenin dibinden başlayan tarihî çarşı ekseninin başlangıç noktası sayar; Prof. Halil İbrahim Yakar\'a göre şehirde yapım tarihi bilinen en eski han budur. Hanlar güvenlik için kalenin yakınına yapılırdı. Bir dönem koza toplama yeri olarak kullanıldı. 2015\'te belediye tarafından onarıldı; taş odaları ve avlusuyla bugün lokanta ve butik otel olarak yaşıyor.',
    kaynak: '"Gaziantep Lala Mustafa Paşa Hanı ve Koruma Sorunları", yüksek lisans tezi, Kadir Has Üniversitesi, 2009; NTV, "Gaziantep\'in tarihi han ve bedestenleri" (Prof. Halil İbrahim Yakar ile); bizevdeyokuz.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kebapci-halil-usta',
    ad: 'Kebapçı Halil Usta',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.077388, 37.385435),
    ozet:
        '1972\'den beri küşlemesiyle bilinen, Zeugma Müzesi\'nin arkasındaki '
        'kebapçı.',
    hikaye:
        'Antep\'in kuzuya özgü küşleme ustalarından biri. 1972\'den beri aynı '
        'işi yapan dükkân, simit kebabı ve geldiğinizde masaya konan '
        'sumaklı salatasıyla tanınır.',
    kaynak: 'bizevdeyokuz.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Pazar kapalı; akşamüstü erken kapanır.',
  ),
  Mekan(
    id: 'gaziantep-sinagogu',
    ad: 'Gaziantep Sinagogu (Havra)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.064166, 37.381645),
    ozet:
        'Antep Yahudi cemaatinin yüzyıllar boyu ibadet ettiği, 2012\'de '
        'onarılan sinagog.',
    hikaye:
        'Kalenin ve Alaüddevle Camii\'nin birkaç dakika yakınındaki '
        'sinagogun yapım tarihi bilinmiyor. Şehrin son Yahudi aileleri '
        '1970\'lerde ayrılınca kapandı ve uzun yıllar boş kaldı. 2012\'de '
        'Türkiye Yahudi toplumu ile devletin ortak çalışmasıyla onarıldı, '
        '2014\'te ziyarete açıldı; 2019 Aralık\'ında kırk yıl sonra ilk kez '
        'Hanuka burada kutlandı.',
    kaynak: 'Şalom; duvarenglish.com; tatli4you.turkish.club',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Ziyaret saatleri düzensiz; gitmeden önce sormak iyi olur.',
  ),
  Mekan(
    id: 'yesemek-gaziantep-mutfagi',
    ad: 'Yesemek Gaziantep Mutfağı',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.0633, 37.385399),
    ozet:
        'Hamdi Kutlar Caddesi\'nde her gün 15-20 çeşit Antep yemeği pişiren '
        'esnaf lokantası.',
    hikaye:
        'Yeni kuşak bir Antep esnaf lokantası. Beyran, soğan kebabı ve '
        'sebzeli Antep yemekleri her gün değişir; dört kişilik karışık '
        'tepsiyle birçok yemeği bir arada tatmak mümkün.',
    kaynak: 'bizevdeyokuz.com; TasteAtlas',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'havara-gogus-mutfagi',
    ad: 'Havara (Göğüş Mutfağı)',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.065610, 37.379790),
    ozet:
        'Panorama 25 Aralık Müzesi ile aynı binada, Göğüş ailesinin '
        'mevsimlik Antep mutfağı.',
    hikaye:
        'Göğüş ailesinin yemekleri yüzyıllardır Antep düğünlerinde, ev '
        'sahiplerinin avlularında pişirildi. Havara bu geleneği ilk kez bir '
        'lokantaya taşıma denemesi: menü mevsime göre değişir, mevsimi '
        'biten yemek menüden kalkar. Kadınların işlettiği lokantanın '
        'çatısında kendi otlarını yetiştirdiği bir bahçe var.',
    kaynak: 'gogusmutfagi.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not:
        'Girişi iç avluda: merdivenlerden çık, sağdaki yapıya doğru '
        'yaklaşık 50 metre yürü; Panorama Müzesi\'nin girişine dönükken 20 '
        'metre solda. Rezervasyon yalnız telefonla.',
  ),
  Mekan(
    id: 'culcuoglu-et-lokantasi',
    ad: 'Çulcuoğlu Et Lokantası',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.058789, 37.387578),
    ozet: 'Suyabatmaz\'da kıyma ve patlıcan kebabıyla bilinen et lokantası.',
    hikaye:
        'Tahmis Kahvesi\'ne yakın Kalender Sokak\'taki lokanta, kıyma kebabı, '
        'patlıcan kebabı ve simit kebabıyla tanınır; yemeğin yanında '
        'mezeler ve çorba ikram edilir.',
    kaynak: 'bizevdeyokuz.com',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Pazar kapalı.',
    elleOnayli: true,
  ),
  Mekan(
    id: 'kadir-usta',
    ad: 'Kadir Usta Kebap ve Lahmacun',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.061168, 37.375704),
    ozet: 'Eyüpoğlu\'nda lahmacun ve kebap yapan esnaf lokantası.',
    hikaye:
        'Eyüpoğlu\'nda, Eblehan Caddesi\'nde lahmacun ve kebap yapan bir '
        'esnaf lokantası.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'citir-lahmacun',
    ad: 'Çıtır Lahmacun Salonu',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.063901, 37.377825),
    ozet: 'Bey Mahallesi\'nde Antep usulü lahmacun yapan küçük salon.',
    hikaye:
        'Bey Mahallesi\'nde Antep usulü ince lahmacun yapan küçük bir salon.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'yener-usta',
    ad: 'Yener Usta\'nın Yeri',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.067059, 37.381477),
    ozet:
        'Kale eteğinde, Derekenarı\'nda kelle paça ve kuzu kulbastısıyla '
        'bilinen lokanta.',
    hikaye:
        'Eski şehrin içinde, Derekenarı Caddesi\'nde kelle paça çorbası ve '
        'kuzu kulbastısı yapan bir lokanta.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'lokus-ciger',
    ad: 'Löküs Ciğer',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.066841, 37.380699),
    ozet: 'Derekenarı\'nda Antep usulü ciğer kebabı yapan ciğerci.',
    hikaye:
        'Kalenin dibindeki Derekenarı\'nda Antep usulü ciğer kebabı yapan '
        'bir ciğerci.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Pazartesi kapalı.',
    elleOnayli: true,
  ),
  Mekan(
    id: 'cigerci-mustafa-kalealti',
    ad: 'Ciğerci Mustafa Kalealtı',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.067381, 37.382012),
    ozet: 'Kalenin altında, Eminoğlu Konağı\'nda ciğer ve kebap yapan lokanta.',
    hikaye:
        'Seferpaşa\'da, kalenin altındaki Eminoğlu Konağı\'nda ciğer kebabı '
        'yapan lokanta; katmer ve lahmacun da yapar.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'mutfak-sanatlari-merkezi',
    ad: 'Mutfak Sanatları Merkezi (MSM)',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.064121, 37.35125),
    ozet:
        'Büyükşehir Belediyesi\'nin unutulmaya yüz tutmuş Antep yemeklerini '
        'yaşattığı mutfak merkezi.',
    hikaye:
        'Gaziantep Büyükşehir Belediyesi\'ne bağlı merkez 2017\'den beri '
        'Antep mutfağını, kaybolmaya yüz tutmuş eski tarifleriyle birlikte '
        'sofraya getiriyor. Menü her hafta değişir; aynı çatı altında yerel '
        'yemek kültürü üzerine atölyeler ve mutfak eğitimi de verilir. '
        'Kültür Yolu\'nun yaklaşık 3 km batısında, Zübeyde Hanım Bulvarı '
        'üzerinde.',
    kaynak: 'Yeni Akit; Culinary Heritage',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Salı kapalı; öğlen 12\'den akşam 9\'a açık.',
  ),
  Mekan(
    id: 'seker-hani',
    ad: 'Şeker Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.06154897434371, 37.38643620108317),
    ozet:
        '1850 yolcu hanı; 2024\'te Büyükşehir onardı, altında dükkânlar; '
        'hikâyesi az.',
    hikaye: 'Şeker Durdu Hanı diye de bilinen han, yanındaki Güleç Evi\'yle birlikte yapıldı; o evin kapısındaki 1265 tarihli kitabeye göre 1850\'de inşa edildi. Yolcuların konakladığı bir handı: alt katta depolar ve ahır, üstte odalar vardı. Doğu cephesindeki sivri kemerli taç kapıdan açık, L biçimli bir geçitle yamuk avluya varılır. Giriş siyah beyaz kesme taşla, avlunun alt kat duvarları siyah ve beyaz taş sıralarıyla süslü; sütun başlıkları bölgedeki hanlar arasında farklıdır. Avludaki bir kapı Güleç Evi\'ne açılır. Zamanla alt kat depo ve dükkân oldu, üst kat boş kaldı. Büyükşehir Belediyesi kapsamlı bir restorasyon yaptı ve han 2024\'te yeniden açıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'huseyin-pasa-camii',
    ad: 'Hüseyin Paşa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0606575, 37.3849258),
    ozet: 'Zincirli Bedesten\'i de yaptıran Darendeli Hüseyin Paşa\'nın adını taşıyan 18. yüzyıl camisi.',
    hikaye: 'Darendeli Hüseyin Paşa Camii ve Çıkrıkçı Camii diye de bilinen cami 18. yüzyılın başına tarihlenir. Adını taşıdığı Darendeli Hüseyin Paşa, aynı yıllarda, 1718\'de, şehrin bugün Zincirli Bedesten diye bilinen kapalı çarşısını da yaptırmıştı; bedestenin asıl adı bu yüzden Hüseyin Paşa Bedesteni\'dir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (List of places of worship in Gaziantep); Gaziantep İl Kültür ve Turizm Müdürlüğü (Bedestenler)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'seyh-fethullah-hamami',
    ad: 'Şeyh Fethullah Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0593224, 37.3914452),
    ozet: '16. yüzyıl, külliyenin hamamı; bugünkü kullanımı yazmıyor.',
    hikaye: 'Hamam, 1550\'lerde Şeyh Fethullah\'ın kurduğu külliyenin parçasıdır; şeyhin 1559 ve 1564 tarihli vakfiyeleri onu cami, zaviye, medrese ve kastelle birlikte sayar. Evliya Çelebi de camiyle medresenin yanında bu hamamı anar. Soğukluk, ılıklık ve üç eyvanlı, köşe halvetli bir sıcaklıktan oluşur. Vakıflar 1957, 1960 ve 1972\'de onardı; 2010\'daki ansiklopedi maddesi hamamın bakımsız kaldığını yazıyor.',
    kaynak: 'Sevgi Parlak, "Şeyh Fethullah Külliyesi", TDV İslâm Ansiklopedisi, 2010 (islamansiklopedisi.org.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'tabak-hamami',
    ad: 'Tabak Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0668983, 37.3853264),
    ozet: '1543–1557 arasında yapılan, adını tabaklardan alan ve bugün de çalışan hamam.',
    hikaye: 'Hamam 1543–1557 yılları arasında yapıldı ve adını onu kullanan deri tabaklarından aldı. Bugün de hamam olarak çalışır. Soğukluk ve sıcaklık bölümlerinin kubbeleri dört kollu, ılıklığınki dikdörtgendir; sıcaklıkta dört eyvan vardır. Suyla temas eden yüzeylerinde yosun izleri görülür.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); İ. Ay, Ş. Ergin, M. Dal, "Gaziantep Taş Hamamlarındaki Alterasyonların Analizi", Yakın Mimarlık Dergisi (2025)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'lala-mustafa-pasa-imareti',
    ad: 'Lala Mustafa Paşa İmareti',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.065109, 37.382758),
    ozet: 'Külliyenin tek kubbeli yapısı; işlevi kesin değil.',
    hikaye:
        '1577\'de kurulan Lala Mustafa Paşa Külliyesi\'nin tek kubbeli '
        'yapısı. Hangi iş için kullanıldığı kesin bilinmiyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'ahmet-celebi-camii',
    ad: 'Ahmet Çelebi Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0563583, 37.3927612),
    ozet: '1673\'te Şeyh Ramazan\'ın yaptırdığı, duvar saati müzeye taşınan mahalle camisi.',
    hikaye: 'Ulucanlar Mahallesi\'ndeki cami, 1673\'te Şeyh Ramazan tarafından yaptırıldı. Antep camilerine özgü, yerel ustaların yaptığı oymalı ve boyu iki metreyi aşan duvar saatlerinden birine sahipti; 2,22 metrelik bu saat, caminin 2010\'daki onarımı sırasında Mevlevihane Vakıf Müzesi\'ne taşındı ve orada hâlâ çalışıyor.',
    kaynak: 'H. Kâmil Biçici, "Gaziantep Cami Duvar Saatleri Bezemelerinden Çeşitli Örnekler", Vakıflar Dergisi 34, 2010; Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'anadolu-hani',
    ad: 'Anadolu Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.063260473, 37.384405211),
    ozet: '19. yüzyıl sonu, çift avlulu han; cephesi 1985\'te yeniden yapıldı.',
    hikaye: 'Kitabesi olmadığı ve eski kaynaklarda adı geçmediği için hanı kimin, ne zaman yaptırdığı bilinmiyor; 19. yüzyılın sonu ile 20. yüzyılın başı arasında yapıldığı düşünülür. Alaüddevle Sokağı\'nda, iki avlulu, iki katlı ve düzensiz planlı bir handır. Tamamen beyaz kesme taştan, sade bir yapıdır; süs yalnızca pencere kemerlerinde ve merdivende görülür. Birinci avlunun ortasında bir havuz vardır. Vakıflar 1985\'te hanı onarırken sokağa bakan eski ön cephe yıkıldı ve yerine yandaki binalara uyan iki katlı yeni bir cephe yapıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Alper Altın, Gaziantep Türk İslam Mimarisi (Palet Yayınları, 2025)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'aziz-bedros-kilisesi',
    ad: 'Aziz Bedros Kilisesi (Ömer Ersoy Kültür Merkezi)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0587845, 37.3763962),
    ozet: '18. yüzyıl Ermeni kilisesi, bugün kültür merkezi; ayrıntı az.',
    hikaye:
        '18. yüzyıldan kalma bir Ermeni kilisesi. Bugün Ömer Ersoy Kültür '
        'Merkezi olarak kullanılıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'devr-i-alem-para-muzesi',
    ad: 'Devr-i Alem Para Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.064562, 37.382085),
    ozet:
        'Bir koleksiyonerin evinde, tonlarca kâğıt ve madenî paranın '
        'sergilendiği müze.',
    hikaye:
        'Gaziantepli koleksiyoner Esat Kaplan para toplamaya Hollanda\'da '
        'başladı, Türkiye\'ye dönünce sürdürdü. Otuz yılı aşkın sürede pek '
        'çok ülke ve dönemden tonlarca kâğıt ve madenî para biriktirdi; '
        'paraların çoğunu ona havayolu pilotları getirdi. 2018\'de '
        'koleksiyon yaklaşık 3 tondu, sonraki haberlerde 200 ülkeden 4 tona '
        'ulaştığı yazıyor. Müze, 18 odalı, iki ocaklı ve iki çeşmeli kendi '
        'evindedir.',
    kaynak: 'CNN Türk (2 Mayıs 2018); Haber7',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'kaleoglu-magarasi',
    ad: 'Kaleoğlu Mağarası',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.064062, 37.384937),
    ozet:
        'Kalenin dibinde, yaklaşık 500 yıllık bir taş ocağı; bugün içinde '
        'menengiç kahvesi içilen serin bir kafe.',
    hikaye:
        'Yaklaşık 500 yıl önce taş ocağı olarak açıldığı anlatılır. Sonraki '
        'yüzyıllarda savaşamayacak durumdaki yaşlıların sığınağı, ahır, '
        'fıstık deposu ve savaş zamanında cephanelik oldu. 42 odası ve 12 '
        'sütunu var. Yazın dışarıda 40 dereceyi bulan sıcakta içi 13 ile 15 '
        'derece arasında kalır; Antepliler serinlemeye buraya gelir. Bugün '
        'kafe olarak işletiliyor ve közde menengiç kahvesiyle biliniyor.',
    kaynak: 'Hürriyet Daily News (15 Haziran 2024); Karar',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aga-camii-gaziantep',
    ad: 'Ağa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0589867, 37.3887596),
    ozet:
        '16. yüzyıldan kalma bir Osmanlı camisi; Yaycıoğlu ve Şehreküstü '
        'Camii adlarıyla da bilinir.',
    hikaye: 'Caminin yapımı 1554-1559 yılları arasında, Antep\'in Tunus kökenli kaymakamı Ferruh Ağa ya da Ferruh Bey tarafından yaptırıldı; Ağa Camii adı ondan gelir. Yaycıoğlu Camii ve Şehreküstü Camii adlarıyla da anılır; ikinci adını bulunduğu Şehreküstü semtinden alır. Şehitler Caddesi üzerindedir.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'alaybey-camii-gaziantep',
    ad: 'Alaybey Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0608978, 37.3830261),
    ozet:
        '16. yüzyıldan kalma bir Osmanlı camisi; Gami Bey Camii adıyla da '
        'bilinir.',
    hikaye: 'Camiyi bir alaybeyi, yani bölgedeki tımarlı sipahilerin komutanı yaptırdı; Gami Bey Camii adıyla da anılır. Yapım tarihi bilinmiyor, ancak 1596 tarihli bir kadı sicili kaydı onun 1595\'ten önce var olduğunu gösterir. Kitabesine göre 1809\'da onarıldı. Son cemaat yeri üç ayak üzerinde dört kemerli, çapraz tonozludur; küçük bir dış avlusu var. Kuzeydoğudaki minaresi çokgen gövdeli ve tek şerefelidir. Kesme taş işçiliği özenlidir.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com); Vikipedi',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'haci-nasir-camii',
    ad: 'Hacı Nasır Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0611839, 37.3865166),
    ozet: 'Osmanlı döneminden bir cami; 6 Şubat 2023 depreminde hasar gördü.',
    hikaye: 'Yapı, 16. yüzyılda yaşamış Hacı Nasır\'ın bugün Elmacı Pazarı denen yerde yaptırdığı bir mescit olarak başladı. Yaklaşık 130-140 yıl sonra Kamalakzade Hacı Mahmut\'un oğlu Hasan Ağa bir minber ekleyerek onu camiye dönüştürdü; bu yüzden Kamalakzade ve Hacı Hasan Ağa Camii adlarıyla da anılır. En önemli onarımı, kapısının üstündeki kitabeye göre 1812\'de yapıldı. Burmalı minaresi ve taç kapısıyla dikkat çeker. 6 Şubat 2023 depreminde hasar gören yapılar arasındadır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com); Vikipedi',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'handan-bey-camii',
    ad: 'Handan Bey Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0648575, 37.3822632),
    ozet:
        '17. yüzyıldan kalma bir Osmanlı camisi; Handaniye ve Handaliye '
        'adlarıyla da bilinir.',
    hikaye: 'Camiyi, Antep\'teki Erzincan kökenli beylerin en yoksulu diye anılan Handan Ağa yaptırdı; 1647 tarihli kayıtlarda Handan Bey adıyla geçer. Handan Beyzade, Handaniye, Handaliye ve Andaliye adlarıyla da anılır. Caminin gelir getirmesi için bir saraçhanesi vardı. 1791\'de yeniden yapıldı, sonraki onarımları da saraçhanenin geliriyle karşılandı. Antep Savunması sırasında hasar görüp kullanılamaz hâle geldi, sonra yeniden onarıldı. Hamam Müzesi\'nin hemen yanındadır.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com); Vikipedi',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karatarla-camii',
    ad: 'Karatarla Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0618629, 37.3859367),
    ozet:
        '1586\'da küçük bir mescit olarak yapılan, 1621\'de camiye '
        'dönüştürülen yapı; minaresi 2023 depreminde yıkıldı.',
    hikaye: 'Yapı 1586\'da küçük bir mescit olarak kuruldu. 1621\'de hayırsever Yürükzâde Gergerî Halil Çavuş onu genişletip tam bir camiye dönüştürdü; bu yüzden Gergeri Halil Çavuş Camii ve Zincirli Camii adlarıyla da anılır. Eski Saray Caddesi\'nde, Kunduracılar Çarşısı\'nın içindedir. Bugünkü biçimini 1775\'te aldı. İl Kültür ve Turizm Müdürlüğü minaresini Gaziantep\'in en zarif minaresi olarak anar. 2014\'teki onarımda minaresi sökülüp yeniden yapıldı; 6 Şubat 2023 depremlerinde minare yıkıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kozluca-camii',
    ad: 'Kozluca Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0607224, 37.3890114),
    ozet:
        '16. yüzyıldan kalma bir Osmanlı mescidi; 6 Şubat 2023 depreminde '
        'hasar gördü.',
    hikaye:
        'Kültür Envanteri bu yapıyı Kozluca Mescidi adıyla da kaydeder ve '
        '16. yüzyıl Osmanlı dönemine tarihler. 6 Şubat 2023 depreminde '
        'hasar gören yapılar arasındadır. Yakınındaki Kozluca Kasteli aynı '
        'adı taşır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kurkcu-hani-gaziantep',
    ad: 'Kürkçü Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0618134, 37.3876228),
    ozet:
        'Kitabesine göre 1890\'da Kürkçüyan ailesinin yaptırdığı iki katlı '
        'yolcu hanı.',
    hikaye:
        'Kapıdaki kitabe hanın 1890\'da (1307) Kürkçüyan ailesi tarafından '
        'yaptırıldığını söyler; yanındaki sabunhane 1887 tarihlidir. Tek '
        'avlulu, iki katlı bir yolcu hanıdır: alt katta depolar, ahırlar ve '
        'hizmet odaları, üst katta dört yanı revaklı yolcu odaları vardı. '
        'Duvarları açık renk kesme taştır; ana kapıda ve avlu geçişlerinde '
        'siyah ve krem taş sırayla dizilir. Bugün sokağa bakan dükkânları '
        'çalışır, odaların bir kısmı dükkân ya da depodur.',
    kaynak: 'Mehmet Özkarcı, "Gaziantep\'de Dört Han" (Fatih Sultan Mehmet Vakıf Üniversitesi açık arşivi)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yeni-han-gaziantep',
    ad: 'Yeni Han',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.064003, 37.3849449),
    ozet:
        '1757–1785 yılları arasında yapıldığı düşünülen iki katlı han; '
        'giriş katında Kaleoğlu Mağarası var.',
    hikaye:
        'İlk tapu kayıtlarındaki adlara dayanılarak hanın 1757–1785 yılları '
        'arasında yapıldığı düşünülür. Osmanlı han mimarisinin tek avlulu, '
        'iki katlı hanlarındandır: alt katta depolar ve ahırlar, üst katta '
        'yolcu odaları vardı. Siyah ve sarımsı küfeki kesme taşla örüldü. '
        'Giriş katındaki Kaleoğlu Mağarası önce taş ocağı, sonra ahır '
        'olarak kullanıldı; onarılan mağara bugün Kültür Yolu\'nda '
        'serinlenecek bir mola yeridir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sire-hani',
    ad: 'Şire Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.058416139, 37.38610448),
    ozet:
        '25 yılda yapılıp 1885\'te tamamlanan, üç anıtsal kapılı büyük '
        'kervansaray.',
    hikaye:
        'Mustafa Ağa (Say) tarafından yaptırılan han 25 yılda yapıldı ve '
        '1885\'te tamamlandı. Belde Hanı, Memleket Hanı ve Şıra Hanı '
        'adlarıyla da bilinir. Yaklaşık 7.500 metrekarelik dikdörtgen bir '
        'kervansaraydır ve üç anıtsal kapısıyla tanınır. Bir yangından '
        'sonra kullanılamaz hâle geldi; Gaziantep Büyükşehir Belediyesi onu '
        'aslına uygun olarak onardı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tutun-hani-gaziantep',
    ad: 'Tütün Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0619621, 37.3870964),
    ozet: 'Kalenin çevresindeki tarihî hanlardan; onarımlardan sonra hâlâ ayakta.',
    hikaye: 'Adını, eskiden burada konaklayıp alışveriş yapan tütün tüccarlarından alır. İlk sahibi Nur Ali Ağa oğlu Hüseyin Ağa\'dır; 18. yüzyılın ortasında yapıldığı tahmin ediliyor. Kare bir avlunun çevresine dizilmiş odalardan oluşan iki katlı, tek avlulu bir Osmanlı hanıdır. İçeride gösterişli süsleme yok ama siyah ve beyaz taşla yapılmış temiz bir işçilik göze çarpar. Gaziantep hanlarının çoğu gibi güvenlik için kalenin çevresinde yapıldı. 2006\'da onarıldı; bugün dükkânlar ve yöresel ev yemekleri sunan bir lokanta ile yaşıyor.',
    kaynak: 'Vikipedi (Tütün Hanı); Anadolu Ajansı, "Gaziantep\'in tarihi hanları" (Şubat 2021)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kumandan-cesmesi',
    ad: 'Kumandan Çeşmesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0671616, 37.3820915),
    ozet: 'Kalenin dibinde, Tabakhane\'de, 150 yıllık dut ağacının gölgesindeki tarihî çeşme.',
    hikaye: 'Çeşme Tabakhane\'de, Gaziantep Kalesi\'nin yakınında, 150 yıllık bir dut ağacının bulunduğu Kır Kahvesi\'nin bahçesindedir. Suyu eskiden tarihî Naib Hamamı\'nın altındaki bir kaynaktan gelirdi. 2006–2007\'de Büyükşehir Belediyesi\'nin Avrupa Birliği desteğiyle yaptığı onarımda kaynağın yolu tıkandı; çeşme şebeke suyuna bağlandı ve 2009\'da su faturası yüzünden bir süre aktı durdu. Kaynaklarda yapım tarihi yok.',
    kaynak: 'Hürriyet Daily News, "Fountain runs dry due to expensive water bill" (4 Mart 2009)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sehrekustu-konaklari',
    ad: 'Şehreküstü Konakları',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059012, 37.391038),
    ozet: 'Arnavut kaldırımlı sokakta geleneksel evler; tarihçe yok.',
    hikaye:
        'Arnavut kaldırımlı bir sokakta sıralanan geleneksel Antep evleri. '
        'Kaynaklarda ayrıntılı bir tarihçe yok.',
    kaynak: 'Google Haritalar kaydı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'metanet-lokantasi',
    ad: 'Metanet Lokantası',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.060901, 37.388433),
    ozet: 'Rehberlerin beyran için önerdiği Gaziantep lokantası.',
    hikaye:
        'Beyran, kuzu eti ve pirinçle yapılan, bol pul biberle kıpkırmızı '
        'olan bir çorbadır; Gaziantep\'te kahvaltıda ve öğle yemeğinde '
        'içilir. Metanet, rehberlerin beyranı denemek için önerdiği '
        'yerlerin başında gelir.',
    kaynak: 'Lonely Planet; Culture Trip',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'katmerci-zekeriya-usta',
    ad: 'Katmerci Zekeriya Usta',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.062232, 37.382734),
    ozet: 'Fıstıklı ve kaymaklı katmeriyle bilinen dükkân.',
    hikaye:
        'Katmer, büyük ve katlanmış bir yufka gibidir; burada içi dövülmüş '
        'Antep fıstığı ve kaymakla doldurulur. Fodor\'s dükkânı şehrin '
        'bilinen duraklarından biri sayar. Kuruluş yılı kaynaklarda yok.',
    kaynak: 'Fodor\'s',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'boztoprak-baklava',
    ad: 'Boztoprak Baklava',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.06206, 37.375094),
    ozet:
        'Ali Boztoprak\'ın 1920\'de kurduğu, Atatürk\'ün mendilini hediye '
        'ettiği baklavacı.',
    hikaye:
        'Ali Boztoprak dükkânı 1920\'de Gaziantep\'te açtı; baklavacılık '
        'ailede dört kuşaktır sürüyor. Atatürk 1933\'te Gaziantep\'e '
        'geldiğinde mendilini Ali Boztoprak\'a hediye etti; haberlere göre '
        'o yıllarda şehirde yalnız üç baklavacı vardı. Mendil yıllarca '
        'ailede saklandı. Dükkân Atatürk Bulvarı\'nda, Atatürk\'ün '
        'kaldığı evin, bugünkü Atatürk Anı Müzesi\'nin yakınında.',
    kaynak: 'Gaziantep Kent Konseyi; Sabah (17 Ocak 2021); En Son Haber',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zeki-inal-baklava',
    ad: 'Baklavacı Zeki İnal',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.062296, 37.373011),
    ozet: 'Atatürk Bulvarı\'nda, baklavayı dördüncü kuşağın sürdürdüğü dükkân.',
    hikaye:
        'Dükkânı bugün Zeki İnal\'ın oğlu Bülent İnal işletiyor; ailede '
        'baklava yapan dördüncü kuşak o. Makine mühendisliği okuduktan sonra '
        'yedi yaşından beri yardım ettiği aile işine döndü. Kaymaklı '
        'baklavanın yanında fıstığı bol, şekeri az özel baklavası ve '
        'şöbiyetiyle bilinir.',
    kaynak: 'The Mad Traveler; konum OpenStreetMap',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'kasap-selcuk-usta',
    ad: 'Kasap Selçuk Usta',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.067824, 37.380652),
    ozet:
        'Kalenin karşısındaki ara sokakta, 1985\'ten beri külbastı ve kıyma '
        'pişiren kasap.',
    hikaye:
        'Selçuk Usta 1985\'ten beri kalenin karşısındaki ara sokakta, '
        'Antep\'in kasap usulünde çalışıyor: et seçilir, ocakta pişer. '
        'Menüde yalnız iki şey var, külbastı ve kıyma; yanında tablacı '
        'salatası, ayran ve tırnak pide gelir. Açık mutfakta çalışılır; '
        'etin seçilip pişmesine kadar her aşama, bir zanaat atölyesindeki '
        'gibi izlenebilir.',
    kaynak:
        'Müslüm KESİCİ (yerel bilgi, 27 Aralık 2026); DonanımHaber Forum '
        'tadım notu (Ekim 2024); konum OpenStreetMap',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'kosk-kebap',
    ad: 'Köşk Kebap',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.067889, 37.379935),
    ozet: 'Kalenin kuzey yanında, 1996\'dan beri açık kebapçı.',
    hikaye:
        'Kalenin kuzey yanında, Kasap Selçuk Usta\'nın birkaç adım '
        'ötesinde. 1996\'dan beri Antep kebap geleneğini sürdürüyor. Açık '
        'mutfakta çalışılır; kebabın hazırlanışından ocağa kadar her aşama, '
        'bir zanaat atölyesindeki gibi izlenebilir.',
    kaynak: 'Müslüm KESİCİ (yerel bilgi, 27 Aralık 2026); konum OpenStreetMap',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 0,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'emir-ali-hani',
    ad: 'Emir Ali Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.062477341, 37.385862147),
    ozet:
        'Yapanı ve tarihi bilinmiyor, 1741 onarım, 1822 yeniden yapım; '
        'büyük kısmı kullanılamaz.',
    hikaye: 'Hanın ne zaman ve kimin tarafından yapıldığı bilinmiyor; eldeki belgeler onun Osmanlı öncesinden, Memlük ya da Eyyubi döneminden kalmış olabileceğini düşündürür. 1719 tarihli Hüseyin Paşa vakfiyesi, Seyyid Ali\'nin yaptırdığı bir "Han-ı Sebil"den söz eder. Han 1741\'de Emir Ali tarafından onarıldı; 1791 yangınından sonra 1822\'de Hacı Arif Efendi tarafından yeniden yaptırıldı. Sirkeci, Sebil, Seyyid Ali ve Çekirdekçi Hanı adlarıyla da anılır. Eğimli arazide düzensiz planlı, tek avlulu, iki katlı bir yolcu hanıdır; eski kayıtlarda üç büyük mağara, bir havuz, on iki dükkân ve bir ev sayılır. Bugün oldukça harap durumdadır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Alper Altın, Gaziantep Türk İslam Mimarisi (Palet Yayınları, 2025)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
    not: 'Büyük kısmı kullanılamaz durumda.',
    elleOnayli: true,
  ),
  Mekan(
    id: 'tuz-hani',
    ad: 'Tuz Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0603523, 37.3864975),
    ozet: '17. yüzyıl hanı; sayfada başka bilgi yok.',
    hikaye: 'Hanın kitabesi ya da vakfiyesi günümüze ulaşmadı. 17. yüzyıl kadı sicillerinde adı geçtiği ve Evliya Çelebi 1648\'de şehri gezdiğinde onu andığı için 16. yüzyılın sonunda yapıldığı düşünülüyor. Tek avlulu, iki katlı bir handır: alt katta depolar, ahırlar ve dükkânlar, üst katta yolcu odaları vardı. Hanın kuzeybatı köşesinde şehrin ünlü kahvehanelerinden Yüksek Kahve bulunur.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Hanlar" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'yuzukcu-hani',
    ad: 'Yüzükçü Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0636902, 37.3851051),
    ozet:
        'Kapısındaki kitabeye göre 1800–1801\'de yapılan iki katlı yolcu hanı.',
    hikaye: 'Ana kapının üstündeki tek satırlık kitabe "Sene 1215" der; bu, 1800–1801 yılına denk gelir. Hanı kimin yaptırdığı bilinmiyor. Yol ve arsa yüzünden düzensiz planlı, tek avlulu, iki katlı bir Osmanlı yolcu hanıdır: alt katta depolar, eyvanlar, bir kuyu ve kayaya oyulmuş iki bölmeli bir ahır, üst katta ahşap ayaklı yedi gözlü bir revakın arkasında dokuz yolcu odası vardır. Duvarları sarımsı kesme taştır; tek süsü, siyah ve sarı taşların sırayla dizildiği ana kapıdır. Bugün bakımsız durumdadır, alt kattaki birkaç oda dükkân ve depo olarak kullanılır.',
    kaynak: 'Mehmet Özkarcı, "Gaziantep\'de Dört Han" (Fatih Sultan Mehmet Vakıf Üniversitesi açık arşivi)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'naib-hamami',
    ad: 'Naib Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0676498, 37.3834),
    ozet: '16. yüzyıldan kalma, bugün de hamam olarak çalışan bir taş hamam.',
    hikaye: '16. yüzyılın başında yapılan Naib Hamamı, Gaziantep\'in hâlâ hamam olarak kullanılan taş hamamlarındandır. Soğukluk bölümünün kubbesi dört kollu, ılıklığınki dikdörtgen, sıcaklığınki yıldız biçimlidir; sıcaklıkta altı eyvan vardır. Yakındaki Kumandan Çeşmesi\'nin suyu eskiden bu hamamın altındaki bir kaynaktan gelirdi. Suyla temas eden yüzeylerinde yosun izleri görülür.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); İ. Ay, Ş. Ergin, M. Dal, "Gaziantep Taş Hamamlarındaki Alterasyonların Analizi", Yakın Mimarlık Dergisi (2025)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'mecidiye-han',
    ad: 'Mecidiye Han',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0606041, 37.3873215),
    ozet:
        '1756 kayıtlarında Nakip Hanı; iki cephesi dükkânlı; restorasyon '
        'bekliyor.',
    hikaye:
        '1756 kayıtlarında Nakip Hanı adıyla geçiyor. İki cephesi '
        'dükkânlarla çevrili.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
    not: 'Restorasyon bekliyor.',
    elleOnayli: true,
  ),
  Mekan(
    id: 'budeyri-hani',
    ad: 'Büdeyri Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0655174, 37.3846359),
    ozet: '1900\'lerin başı, 2004 restorasyonu; bugünkü kullanımı yazmıyor.',
    hikaye: 'İnceoğlu Hanı ve Elbeyli Hanı adlarıyla da bilinen hanın yapım tarihi kesin değil; 1900\'lerin başında yapıldığı düşünülür. İki katlı, tek avlulu bir handır, ama avlusu klasik Osmanlı hanlarından farklı olarak dört yandan değil yalnızca güneyden ve kuzeyden çevrilidir. Güney kanatta avluya açılan on beş oda, kuzey kanadın altında caddeye açılan dükkânlar, üstünde bir revakın arkasında yolcu odaları vardır. Ahırı, üç sıra hâlinde dizilmiş 32 çapraz tonozlu bölmeden oluşur. Duvarlarında Gaziantep Savunması\'ndan kalma kurşun izleri görülür.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 0,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'nuri-mehmet-pasa-camii',
    ad: 'Nuri Mehmet Paşa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0629349, 37.3813477),
    adres: 'Şahinbey',
    ozet: 'Câmi\'u\'n-Nûr diye de bilinen 18. yüzyıl Osmanlı camisi.',
    hikaye: 'Cami, kadı sicillerine ve bir fermana göre 1786\'dan birkaç yıl önce Nuri Mehmet Paşa tarafından yaptırıldı; Câmi\'u\'n-Nûr adıyla da anılır. Harim, mihraba paralel dört kare ayakla ikiye ayrılır; mihrap önü kubbeli, yan bölümler çapraz tonozludur. Son cemaat yeri beş kubbelidir, klasik Osmanlı minaresi iki şerefelidir. Mihrabı sarı, siyah ve bordo mermerden zikzak desenlidir; girişin üstündeki ahşap hünkâr mahfili kalem işi geometrik ve bitkisel desenlerle süslüdür. Antep Savunması\'nda hasar gördü, sonra askerî depo olarak kullanıldı. 1944\'te kurulan Arkeoloji Müzesi\'nin ilk buluntuları burada toplandı; 1958\'den sonra müze oldu ve 1968\'deki restorasyondan sonra yeniden ibadete açıldı. Kültür Envanteri yapının bugün yine onarımda olduğunu kaydediyor.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Tarihi Gaziantep Camileri" (gaziantep.ktb.gov.tr); Kültür Envanteri (kulturenvanteri.com); Vikipedi; Küre Ansiklopedi (Gaziantep Arkeoloji Müzesi)',
    not: 'Onarımda olabilir; ibadete ve ziyarete açık olup olmadığı doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'ali-nacar-camii',
    ad: 'Ali Nacar Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0673939, 37.3812243),
    adres: 'Şehitkamil',
    ozet: 'Kale\'nin kuzeyinde, Memlük dönemine uzanan 14. yüzyıl camisi.',
    hikaye: 'Cami, adını banisi Ali Neccar\'dan alır; Aliyüneccar ya da Annacar Camii diye de bilinir. Alleben deresinin yakınındaki yapı 14. yüzyıla tarihlenir ve Eyyubi ve Memlük dönemleriyle anılır. Avlusunda bir şadırvan ve bir güneş saati var. İçeride, Antep camilerine özgü, yerel ustaların yaptığı 2,27 metrelik oymalı bir duvar saati hâlâ çalışıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (wikipedia.org); H. Kâmil Biçici, "Gaziantep Cami Duvar Saatleri Bezemelerinden Çeşitli Örnekler", Vakıflar Dergisi 34, 2010',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'doliche-mithras-tapinagi',
    ad: 'Doliche Mithras Tapınağı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.15475, 37.3644),
    adres: 'Dülük, Şehitkamil',
    ozet: 'Antik Doliche\'de, 2015\'te başlayan kazılarda ortaya çıkan Roma tapınağı.',
    hikaye: 'Antik Doliche kentindeki yeraltı Mithras tapınağı, Roma döneminde, 1. yüzyılda kullanılıyordu ve 2015\'te başlayan kazılarla belgelendi. Mithras, Roma askerleri arasında yayılmış gizemli bir kültün tanrısıydı; törenleri genellikle mağarayı andıran yeraltı mekânlarında yapılırdı. Doliche, Gaziantep\'in kuzeyindeki Dülük\'te, Hitit\'ten Bizans\'a pek çok kültürün izini taşıyan bir antik kent. Hititlerden Büyük İskender\'e pek çok gücün eline geçti, Marcus Aurelius\'tan Caracalla\'ya kadar kendi sikkesini bastı; yakınında kurulan Antiochia ad Taurum, yani bugünkü Gaziantep büyüdükçe önemini yitirdi. Çevresinde kaya mezarları ve dev taş blokların çıkarıldığı taş ocakları var; kentin büyük bölümü hâlâ toprak altında.',
    kaynak: 'Vikipedi (Doliche (Commagene), wikipedia.org); Kültür Envanteri (kulturenvanteri.com)',
    not: 'Kazı alanı; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'duluk-baba-tepesi',
    ad: 'Dülük Baba Tepesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.1277428, 37.3449669),
    adres: 'Şehitkamil',
    ozet: 'Doliche\'nin ve Jüpiter\'in kutsal alanı olan tepe.',
    hikaye: 'Tepe, antik Doliche kentinin kutsal alanıdır ve Kültür Envanteri\'nde Doliche ve Iupiter\'in kutsal alanı olarak kayıtlıdır. Hitit döneminde köyün hemen kuzeyinde fırtına tanrısı Teşup\'un tapınağı vardı. Seleukoslar bu yerel tanrıyı Zeus Dolichenus olarak benimsedi; Roma döneminde adı Iupiter Dolichenus oldu. Bu tanrının kültü 2. yüzyılın ortasından 3. yüzyılın ortasına kadar başta Roma ordusu olmak üzere imparatorluğun dört bir yanına yayıldı ve anıtlarda "Kommagenelilerin tanrısı" diye anıldı. Münster Üniversitesi ekibi Engelbert Winter ve Michael Blömer önderliğinde 2001\'den beri ana kutsal alanı kazıyor. 2010\'da, daha önce yalnız yazılı kaynaklardan bilinen ortaçağ manastırı Mar Solomon\'un kalıntıları bulundu; 2014\'te buradan, daha önce bilinmeyen bir Demir Çağı tanrısını gösteren bir stel çıktı. Bugün çam ormanıyla kaplı bir mesire tepesi.',
    kaynak: 'Vikipedi (Doliche (Commagene), wikipedia.org); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sam-koyu-kasteli',
    ad: 'Sam Köyü Kasteli',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.151742, 37.304186),
    adres: 'Sam, Şahinbey',
    ozet: 'Sam köyünde, Antep\'in kendine özgü yer altı su yapılarından bir kastel.',
    hikaye: 'Kasteller, Gaziantep\'te yer altından gelen suyun toplandığı, abdest ve çamaşır için kullanılan, merdivenle inilen su yapılarıdır. Bu kastel şehrin kuzeybatısındaki Sam köyünde.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karahuyuk-hoyugu',
    ad: 'Karahüyük Höyüğü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.1645046, 37.3995743),
    adres: 'Şehitkamil',
    ozet: 'Şehrin kuzeyinde, eski bir yerleşimin üst üste birikmesiyle oluşmuş höyük.',
    hikaye: 'Höyükler, binlerce yıl aynı yerde yaşanmasıyla katman katman yükselen yapay tepelerdir. Kültür Envanteri bu höyüğü yerleşim olarak kaydediyor; üzerinde Osmanlı dönemine ait hazire ve mezar taşları da var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gaziantep-zooloji-muzesi',
    ad: 'Gaziantep Zooloji ve Doğa Tarihi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.033, 37.3),
    adres: 'Burç Ormanı, Hayvanat Bahçesi içi, Şahinbey',
    ozet: 'Hayvanat bahçesinin içinde, 550 türden 700 kadar eserli doğa tarihi müzesi.',
    hikaye: 'Burç Ormanı\'ndaki hayvanat bahçesinin içinde, yaklaşık 750 metrekarelik bir müze. Memeliler, sürüngenler, kuşlar ve deniz canlılarından yaklaşık 550 türü temsil eden 700 kadar eser var. Dimetrodon, Tyrannosaurus rex, kılıç dişli kaplan ve mamut iskeletleri de sergileniyor.',
    kaynak: 'Vikipedi (wikipedia.org); Kültür ve Turizm Bakanlığı (gaziantep.ktb.gov.tr)',
    not: 'Açılış saatleri ve ücret doğrulanmadı; giriş hayvanat bahçesinden.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gaziantep-gari',
    ad: 'Gaziantep Garı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0732536, 37.3807716),
    adres: 'Şehitkamil',
    ozet:
        'Cumhuriyet\'in ilk yıllarının mimarisinden, şehrin tarihî tren garı.',
    hikaye: '1950\'lere kadar Gaziantep\'e en yakın tren istasyonu 55 kilometre ötedeki Narlı\'daydı; yolcular kalan yolu otobüs ya da otomobille, beş saate yakın sürede alırdı. 1938\'deki ulusal demiryolu planı Adana ile Urfa\'yı içine alıp Gaziantep\'i dışarıda bırakmıştı. Gar binasının yapımı 1951\'de başladı ve hat 27 Ekim 1953\'te Başbakan Adnan Menderes\'in katıldığı törenle açıldı. İlk günlerde şehre yalnız bir tren geliyordu ve trenin gelişi Antepliler için başlı başına bir olaydı. Binanın mimarı bilinmiyor; işe yüklenici Muammer Bozok başladı, inşaat mühendisi Şahap Sicimoğlu tamamladı ve yapı 1959\'da bitti. İkinci Ulusal Mimarlık Akımı\'nın sütunlu, anıtsal cephesine sahip; dışında keymıh taşı, içinde Gaziantep\'in beyaz havara taşı kullanıldı. Bekleme salonu iki katı birden kaplayan 8 metrelik bir yükseklikte ve tavanı, 1950\'ler için yeni bir teknik olan camla örtülü. Hat sonra Karkamış\'a uzatılıp eski Bağdat Demiryolu\'na bağlandı; bir dönem buradan Halep\'e ve Bağdat\'a trenler kalkardı. 2012\'de tramvay garın önüne geldi. Kültür Envanteri garı Cumhuriyet\'in 100 Yapısı arasında sayıyor.',
    kaynak: 'Vikipedi (Gaziantep railway station, wikipedia.org); Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'osm-n1654249476',
    ad: 'Onat Kutlar Şehir Tiyatrosu',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(37.0659686, 37.372998),
    ozet: 'Şehir tiyatrosu sahnesi.',
    hikaye: 'Gaziantep\'te şehir tiyatrosu sahnesi. Gaziantep\'te büyüyen yazar, şair ve sinemacı Onat Kutlar\'ın adını taşır. Kutlar, çocuk gözünden anlattığı öykülerden oluşan ilk kitabı İshak ile 1960\'ta Türk Dil Kurumu Öykü Ödülü\'nü aldı; Türk Sinematek Derneği\'ni kurdu, İstanbul Film Festivali\'nin kurucuları arasında yer aldı ve Hakkâri\'de Bir Mevsim\'in senaryosunu yazdı. 30 Aralık 1994\'te Taksim\'deki bir kafeteryaya düzenlenen bombalı saldırıda yaralandı ve 11 Ocak 1995\'te hayatını kaybetti. Oyun programı için belediyenin duyurularına bakılabilir.',
    kaynak: 'Vikipedi (Onat Kutlar, wikipedia.org); OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'osm-r15579379',
    ad: 'Şehitkamil Sanat Merkezi',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(37.0662836, 37.3722085),
    ozet: 'Sanat merkezi.',
    hikaye: 'Şehitkamil\'de bir sanat merkezi. Etkinlik programı için belediyenin duyurularına bakılabilir; hikâyesi henüz yazılmadı.',
    kaynak: 'OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'osm-n13361203601',
    ad: 'Şahinbey Kongre ve Sanat Merkezi',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(37.0148179, 37.3589897),
    ozet: 'Kongre ve sanat merkezi.',
    hikaye: 'Şahinbey\'de bir kongre ve sanat merkezi. Etkinlik programı için sahinbeyksm.com sitesine bakılabilir; hikâyesi henüz yazılmadı.',
    kaynak: 'OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'amerikan-kiz-koleji',
    ad: 'Amerikan Kız Koleji',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059444, 37.371944),
    adres: 'Akyol Mah., Hayik Baba Sk., Şahinbey',
    ozet: '1886\'da tamamlanan, Antep\'in ve bölgenin kızlarına kolej eğitimi veren okul binası.',
    hikaye: 'Antep\'te kızların okuması, Amerikan misyonerlerinden önce iki Ermeni kadınla başlar. 1800 doğumlu Vartani Hanım, kentin okuma yazma bilen ilk kızıydı; evini okul yaptı, neredeyse 60 yıl yetim kızlara baktı ve "Vartani Bacı" diye anıldı. Aynı adı taşıyan ikinci Vartani ise yakındaki Nersesyan Okulu\'na gizlice girip dersleri dinlerdi; öğretmenlerden biri bunu duyunca ona okumayı öğretti ve o da ileride Hayganuşyan Kız Okulu\'nun kurulmasına öncülük etti. 1860\'ta Miss Myra Allen Proctor\'ın kurduğu Antep Kız Okulu, Kayacık Kilisesi yakınındaki evlerde başladı. Bugünkü bina 1886\'da tamamlandı ve Antep\'in yanı sıra Adana, Urfa, Diyarbakır ve Halep\'ten gelen kızlara kolej düzeyinde eğitim verdi. 1914\'te 240 öğrencisi vardı; savaş yüzünden kapandığında 57 yılda 527 kız mezun etmişti. Bina bugün bir hastanenin parçası olarak kullanılıyor.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Bugün hastane olarak kullanılıyor; yalnız dışarıdan görülebilir.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'fevkani-kilisesi',
    ad: 'Fevkani Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.011667, 37.787222),
    adres: 'Fevkani Mah., Bahçe Sk., Nizip',
    ozet: 'Nizip\'te, 6. ya da 7. yüzyıla tarihlenen, Yunan haçı planlı kubbeli kilise.',
    hikaye: 'Nizip\'in merkezindeki bu kilisenin kim tarafından yapıldığı bilinmiyor. İçinde izleri kalan fresklere ve arkeoloji raporlarına göre 6. yüzyıla, vakıf kayıtlarına göre 7. yüzyıla tarihleniyor. 1800\'lerde camiye çevrildi; 1888\'de Şıhlar Camii, 1904\'te Molla Ahmet Camii yapılınca ibadet için kullanılmaz oldu. 1970\'lerde belediye ambarı, sonra tekel deposu oldu. 1985\'te Vakıflar\'a devredildi ve 2010\'da restore edildi. 19x14 metrelik yalın yapının ortasında, dört pencereli bir kasnak üstünde yükselen kubbe var; plan, kolları eşit bir Yunan haçı biçiminde. Bugün kullanılmıyor.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Kullanılmıyor; ziyarete açık olup olmadığı doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sayinlar-sabunhanesi',
    ad: 'Sayınlar Sabunhanesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.010278, 37.788889),
    adres: 'Pazarcami Mah., Pazar Sk., Nizip',
    ozet: 'Sabunhaneleriyle bilinen Nizip\'in çarşısında, bugün metruk bir sabun imalathanesi.',
    hikaye: 'Nizip, sabunhaneleriyle zengin bir kasaba; bu yapı da çarşının ortasında, Pazar Sokak\'ta duruyor. Tapu kayıtlarında "kagir sabunhane" olarak geçen yapı 800 metrekareye yayılıyor ve bölgenin keymıh denen kireç taşıyla yapılmış. Sıcak dökülen sabunun kuruması için cepheler bol kemerli açıklıklarla havalandırılmıştı. İçeride sabun kaynatma kazanlarının, kurutma ve taraklamada kullanılan ahşap rayların izleri hâlâ okunabiliyor. Güney kısmı neredeyse tamamen yıkılmış; kuzeyi ayakta, ama üstüne sonradan bir kat eklenmiş.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Metruk; yalnız dışarıdan görülebilir.',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karasu-koprusu',
    ad: 'Karasu Köprüsü (Septimius Severus Köprüsü)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.433, 37.895139),
    adres: 'Gümüşpınar Mah., Araban',
    ozet:
        'Araban\'da Karasu Çayı üzerinde, 2. yüzyıla tarihlenen Roma köprüsü.',
    hikaye: 'Araban\'ın 18 kilometre batısında, Fırat\'ın küçük kollarından Karasu (Süpürgüç) Çayı\'nı geçen köprünün birçok adı var: Süpürgüç, Akbudak, Kırık Köprü ve Septimius Severus Köprüsü. Yakınında bulunan pişmiş toprak parçalar, onu Roma\'nın IV. Scythica Lejyonu\'nun yaptığını düşündürüyor. İmparator Septimius Severus döneminde (193-211) yapılmış ya da yeniden inşa edilmiş olabilir; Roma, sınır bölgelerinde istikrarlı zamanlarda yollarını ve köprülerini taşla yeniliyordu. İri kesme taş bloklarla örülmüş köprü bugün harap; Roma\'nın bu bölgedeki yol ağının ve ticaret güzergâhlarının izlerinden biri.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Harap; tarlalar arasında, yolu doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'elif-anit-mezari',
    ad: 'Elif Anıt Mezarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.375833, 37.876389),
    adres: 'Elif Mah., Araban',
    ozet: 'Antik Sugga\'da, Roma yollarının kesiştiği yerde yükselen 2.-3. yüzyıl anıt mezarı.',
    hikaye: 'Elif köyü antik çağda Sugga diye anılıyordu. Roma yollarını gösteren antik harita Tabula Peutingeriana\'ya göre burası Dülük\'ten Samsat\'a ve Zeugma\'dan Samsat\'a giden yolların kesiştiği yerdi. Anıt mezar 2. yüzyılın sonu ile 3. yüzyılın başına tarihleniyor: iki basamaklı bir podyumun üstündeki kaidede mezar odası, üstünde kemerli açıklıkları Korinth başlıklarıyla süslenmiş bir kat ve basık piramit bir çatı var. Saçağı yumurta-ok dizileri ve lotus-palmet süslemeleriyle dolanıyor. 2023 depremlerinde hasar görmedi.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Köy içinde, açık alanda.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hisar-anit-mezari',
    ad: 'Hisar Anıt Mezarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.384167, 37.914722),
    adres: 'Hisar Mah., Araban',
    ozet: 'Araban\'da, Korinth başlıklı köşe payeleriyle yükselen Roma dönemi anıt mezarı.',
    hikaye: 'Kesme taştan bir platform üzerinde yükselen bu anıt mezar, Araban çevresinde görülen Roma dönemi mezar anıtlarından biri. Alttaki basık kaidede güney cephesindeki kapıdan girilen bir mezar odası var. Üstünde dört köşede çift pilasterli ağır payeler, Korinth başlıklar, sade bir arşitrav ve dışa taşan bir saçak; en üstte iç bükey yüzlü piramit bir çatı. 2. yüzyıl sonu ile 3. yüzyıl başına tarihleniyor; benzeri, Assos\'ta Publius Varius Aquila\'nın mezarı. 2023 depremlerinde hasar görmedi.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Köy içinde, açık alanda.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hasanoglu-anit-mezari',
    ad: 'Hasanoğlu Anıt Mezarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.384167, 37.853889),
    adres: 'Hasanoğlu Mah., Araban',
    ozet:
        'Araban\'a özgü baldaken biçimli Roma dönemi anıt mezarlarından biri.',
    hikaye: 'Araban çevresinde birbirine benzeyen birkaç Roma dönemi anıt mezar var; hepsi "baldaken" denen aynı biçimde: altta mezar odasını taşıyan bir kaide, üstünde kemerli ya da sütunlu bir bölüm, en üstte piramit bir çatı. Hasanoğlu\'ndaki 2. yüzyıl sonu ile 3. yüzyıl başına tarihleniyor. Kuzey ve doğu duvarları ile çatısı günümüze ulaşmamış; kalan kemerlerin köşe payeleri Korinth başlıklı, saçağı yumurta dizileri, diş kesimleri ve akantus yapraklı konsollarla süslü. 2023 depremlerinde hasar görmedi.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Kısmen yıkık; köy içinde, açık alanda.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'akdegirmen-koprusu',
    ad: 'Akdeğirmen Köprüsü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.288056, 37.55),
    adres: 'Ballık Mah., Yavuzeli',
    ozet: 'Yavuzeli yakınında Merzimen Çayı\'nı geçen, hâlâ kullanılan altı gözlü taş köprü.',
    hikaye: 'Yavuzeli\'nin 3 kilometre güneybatısında Merzimen Çayı\'nı geçen köprü yaklaşık 50 metre uzunluğunda ve 4 metre genişliğinde. Altı kemerinden ikisi yarım daire, dördü sivri; hiçbiri yükseklik ve açıklıkta diğerine benzemiyor, bu da köprünün geçmişte defalarca onarıldığını gösteriyor. 2020\'de doğalgaz hattı çekilirken zarar gördü, Karayolları\'nın onarımından sonra 2022\'de yeniden açıldı. Yapım tarihi bilinmiyor. Bugün yayalar ve araçlar hâlâ üzerinden geçiyor.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'saraymagara-gozetleme-kulesi',
    ad: 'Saraymağara Gözetleme Kulesi ve Sarnıcı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.267222, 37.588889),
    adres: 'Saraymağara Mah., Yavuzeli',
    ozet: 'Dülük\'ten Samsat\'a giden Roma yolunu bekleyen gözetleme kulelerinden ayakta kalan biri.',
    hikaye: 'Roma\'nın Dülük\'ten (Doliche) Samsat\'a (Samosata) uzanan yolu boyunca 1,5-2 kilometrede bir gözetleme kulesi vardı. Saraymağara\'nın kuzeybatısında, bugünkü karayolunun kenarındaki kare planlı kule bunların günümüze ulaşan örneklerinden biri; altı yedi sıra kesme taşı ayakta. Yol ağı muhtemelen bölgede Roma hâkimiyetinin ilk dönemlerinde, 70-170 yılları arasında yapıldı. Yolun karşısında, kulenin 60 metre batısında, ana kayaya oyulmuş ve merdivenle inilen uzun bir sarnıç var; çevresindeki kaya, yağmur suyunu sarnıca toplayacak biçimde oyulmuş.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Metruk; karayolu kenarında.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kesik-kopru',
    ad: 'Kesik Köprü (Sultan Murat Köprüsü)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.315833, 37.682778),
    adres: 'Yarımca Mah., Yavuzeli',
    ozet: 'Yavuzeli\'nde, Dülük-Samsat Roma yolu üzerindeki tek kemerli köprü; taşında araba tekerlek izleri var.',
    hikaye: 'Yarımca\'nın 1,7 kilometre güneydoğusunda, tarlaların ortasında Merzimen (antik adıyla Marsyas) Çayı\'nı geçen tek kemerli bir Roma köprüsü. Koruma kurulu kayıtlarında Sultan Murat Köprüsü diye de geçiyor; kitabesi yok. 1.-2. yüzyıla tarihlenen Dülük-Samsat Roma yolunun üzerinde duruyor; Yarımca\'nın, Roma yollarını gösteren Tabula Peutingeriana haritasında "Aquae" diye geçen yer olabileceği düşünülüyor. Yan duvarları büyük ölçüde yok olmuş, ama yaklaşık 6 metrelik ana kemer ayakta ve sırtındaki taşlarda atlı araba tekerleklerinin açtığı izler hâlâ görülüyor.',
    kaynak: 'Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" raporu (2025, anadolukultur.org)',
    not: 'Tarlalar arasında, yerleşimden uzakta; yolu doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'rumkale',
    ad: 'Rumkale',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.27194, 37.83806),
    adres: 'Fırat kıyısı, Gaziantep',
    ozet: 'Fırat\'ın kıyısında, bir yüzyıl boyunca Ermeni Katolikosluğuna merkez olan kale.',
    hikaye: 'Rumkale, Fırat\'ın kıyısında, Birecik Barajı\'nın gölüyle yarımadaya dönmüş bir kayalığın üstünde duruyor. Temelleri Bizans dönemine uzanıyor; büyük olasılıkla Bizans sınırını ve bir Roma yolunu bekliyordu, 5. ve 6. yüzyıllarda da bir Süryani Ortodoks piskoposluğuna ev sahipliği yaptı. 1148 ile 1150 arasında Ermeni Katolikosu III. Krikor Pahlavuni kaleyi satın aldı; kardeşi IV. Nerses 1166\'da burada katolikos seçildi. 1203\'ten 1293\'e kadar kale Ermeni Kilisesi katolikosunun makamıydı. 1280\'deki bir kuşatma başarısız oldu; 1292\'de Memlükler uzun bir kuşatmadan sonra kaleyi aldı ve adını Kalat\'ül-Müslimin yaptı. Kaleye Halfeti\'den ya da Zeugma yakınından tekneyle gidiliyor.',
    kaynak: 'Vikipedi (Rumkale, wikipedia.org)',
    not:
        'Tekneyle gidiliyor. Bakanlığın müze sitesi ören yerinin 18 Nisan '
        '2018\'den beri ziyarete kapalı olduğunu yazıyor; karaya çıkılıp '
        'çıkılamadığını gitmeden önce doğrula.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zeugma-antik-kenti',
    ad: 'Zeugma Antik Kenti',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.05861, 37.86583),
    adres: 'Belkıs, Nizip',
    ozet: 'Fırat\'taki tekne köprüsünden adını alan, mozaikleriyle ünlü Seleukos ve Roma kenti.',
    hikaye: 'Kenti, Büyük İskender\'in komutanlarından I. Seleukos, MÖ 300\'den kısa süre sonra Fırat üzerine kurdurduğu ilk köprünün yanında Seleucia adıyla kurdu. Zeugma adı, Yunancada teknelerden yapılmış köprü anlamına gelen sözcükten geliyor; Fırat\'ı burada böyle bir köprü geçiyordu. MÖ 64\'te Roma\'nın eline geçince askerî ve ticari bir merkeze dönüştü, nüfusu 70 bine kadar çıktı. MS 253\'te Sasaniler kenti yıktı, sonra yeniden kuruldu. 2000\'de Birecik Barajı\'nın suları kentin bir bölümünü bastı; kurtarma kazılarında çıkarılan mozaikler bugün şehirdeki Zeugma Mozaik Müzesi\'nde. Kentin bir kısmı hâlâ su altında.',
    kaynak: 'Vikipedi (Zeugma, Commagene, wikipedia.org)',
    not: 'Ören yeri; kazılan evlerin bir bölümü koruma çatısı altında gezilebiliyor.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zeugma-kaya-mezarlari',
    ad: 'Zeugma Kaya Mezarları (Nekropol)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0512259, 37.8685927),
    adres: 'Belkıs, Nizip',
    ozet: 'Zeugma\'nın çevresindeki kireç taşına oyulmuş binlerce mezardan oluşan nekropol.',
    hikaye: 'Zeugma\'nın ölüleri kentin dışında, yumuşak kireç taşına oyulmuş mezarlara gömülürdü; kentin çevresine dağılmış binlerce mezar var. Kimi tek kişilik ya da bir aileye ait küçük odalar, kimi sunakları ve 64\'e kadar mezar yeri olan büyük odalar. Mezar yazıtlarında ölülerin adları, yaşları ve meslekleri Latince, Grekçe ve Sami dillerinde yazılı; bu da kentin karma nüfusunu gösteriyor. İnsan figürü az; genellikle bir sepet kadın, bir kartal erkek mezarını işaret ediyor, anlamları hâlâ bilinmiyor. Ankara Üniversitesi\'nden Hüseyin Yaman\'ın incelediği mezarlarda henüz pek kazı yapılmadı.',
    kaynak: 'Archaeology Magazine ("Zeugma: Inside the Tombs", archaeology.org); konum OpenStreetMap',
    not: 'Açık arazide; konum mezarlardan birini gösteriyor, ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zincirli-hoyuk',
    ad: 'Zincirli Höyük (Sam\'al)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.103611111, 36.678611111),
    adres: 'İslahiye',
    ozet: 'Geç Hitit krallığı Sam\'al\'ın başkenti; 3 bin yıl önce 40 hektarlık bir kent.',
    hikaye: 'Zincirli Höyük, Amanos Dağları\'ndan geçit veren Beyhan Geçidi\'nin ovasında, İslahiye\'nin 10 km kuzeyinde. Burası Geç Hitit döneminin önde gelen başkentlerinden Sam\'al. Kazılarda bulunan, Asur Kralı Esarhaddon\'a ait MÖ 670 tarihli bir kitabe kentin adını doğruladı. Hitit İmparatorluğu\'nun çöküşünden sonra kurulan bu krallıkların başkentleri gibi, Sam\'al da çift surla çevriliydi ve yönetim yapıları tahkimli bir kalenin içindeydi. 3 bin yıl önce 40 hektarlık bir alana yayılıyordu.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Ören yeri; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karkamis-antik-kenti',
    ad: 'Karkamış Antik Kenti',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.829722222, 38.015),
    adres: 'Karkamış',
    ozet: 'Fırat kıyısında, Bakır Çağı\'ndan Roma\'ya uzanan ve Geç Hitit döneminde parlayan antik kent.',
    hikaye: 'Karkamış\'ın geçmişi Erken Bakır Çağı\'na kadar uzanıyor. Hitit ve Asur dönemlerinde önemli bir kentti ve sırasıyla Mitanni, Mısır, Hitit, Asur, Babil, Pers, Makedon, Seleukos ve Roma egemenliğine girdi. En parlak dönemini Geç Hitit çağında yaşadı, Orta Çağ\'dan sonra terk edildi. 1699\'da keşfedildi ve 1910\'larda Britanya Müzesi tarafından kazıldı. Kentin bir bölümü bugün Suriye topraklarında kalıyor.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Sınırda bir ören yeri; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tilmen-hoyuk',
    ad: 'Tilmen Höyük',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.03006, 36.704226),
    adres: 'İslahiye',
    ozet: 'İslahiye ovasının en büyük höyüklerinden; kazılıp düzenlenmiş bir ören yeri.',
    hikaye: 'Tilmen Höyük İslahiye\'nin 10 km doğusunda, Karasu Irmağı\'nın kollarıyla çevrili bir arazide. 225 metre çapında ve 21 metre yüksekliğinde; ellinin üzerinde höyüğün bulunduğu ovanın en büyüklerinden biri. Büyük bölümü kazılarla ortaya çıkarıldı ve Prof. Dr. Refik Duru yönetiminde onarılıp ziyarete hazırlandı.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Ören yeri; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gedikli-karahoyuk',
    ad: 'Gedikli Karahöyük',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.2199, 36.832),
    adres: 'Gedikli, Nurdağı',
    ozet: 'Sakçagözü Ovası\'nın büyük höyüklerinden; ilk yerleşimi bugün ova düzeyinin 6 metre altında.',
    hikaye: 'Nurdağı\'nın 7-8 km batısında, Gedikli köyü yakınındaki höyük 24 metre yüksekliğinde ve 240\'a 190 metre boyutunda. Yerel adı Karahöyük; aynı adlı başka höyüklerle karışmasın diye yayınlarda Gedikli Karahöyük diye anılıyor. Buradaki ilk yerleşim bugün ova düzeyinin 6 metre altında kalıyor; yani ova son 4-5 bin yılda bu kadar yükselmiş.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Ören yeri; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'coba-hoyuk',
    ad: 'Coba Höyük (Sakçagözü)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.18666667, 36.89138889),
    adres: 'Sakçagözü, Nurdağı',
    ozet: 'Arkeoloji literatüründe Sakçagözü adıyla da geçen, ovanın orta boy höyüklerinden.',
    hikaye: 'Gaziantep\'in yaklaşık 45 kilometre batı-kuzeybatısında, eski adı Keferdiz olan Sakçagözü\'ne 3 kilometre uzaklıkta, 140\'a 90 metre ve 9 metre yüksekliğinde bir höyük; bazı yayınlarda Sakçagözü diye geçer. Amanos ve Sof dağlarından inen derelerin suladığı verimli Sakçagözü Ovası\'ndadır. İlk kez 1883\'te Karl Humann ve Felix von Luschan, yüzeydeki kabartmalı taşlar yüzünden fark etti. 1907, 1911 ve 1912\'de John Garstang, 1949\'da Seton Lloyd kazdı. Kazılarda Halaf öncesinden Orta Çağ\'a uzanan on iki tabaka bulundu; Obeyd tabakasındaki kaplar "Coba kasesi" adıyla anılır. En önemli buluntu, MÖ 1. binyılın başına tarihlenen, kabartmalı taşlarla süslü büyük bir sarayı olan bir Geç Hitit kraliyet merkezi.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Ören yeri; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zeugma-akropolis',
    ad: 'Zeugma Akropolisi (Belkıs Tepe)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0528461, 37.8662091),
    adres: 'Belkıs, Nizip',
    ozet: 'Zeugma\'nın kent kenarındaki tepesi; Talih tanrıçası Tyche\'nin kutsal alanı buradaydı.',
    hikaye: 'Zeugma\'nın akropolisi, kentin kenarındaki tepede, bugün Belkıs Tepe denen yerdeydi. Kentin zenginliğine katkıda bulunan Tyche kutsal alanı da buradaydı. Talih çarkıyla gösterilen tanrıça Zeugma\'da çok sevilmiş olmalı. Bölgede bulunan iki büyük kabartma, Kommagene krallığının da bu yere ilgi gösterdiğini düşündürüyor.',
    kaynak: 'Livius.org ("Zeugma (Belkis)"); konum OpenStreetMap ve Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Zeugma ören yerinin bir parçası; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yusa-pir-sefa-turbesi',
    ad: 'Hz. Yuşa ve Pir Sefa Türbesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.06231, 37.38706),
    adres: 'Boyacı Sokak, Boyacı Mahallesi, Şahinbey',
    ozet: 'Boyacı Mahallesi\'nde, Hz. Yuşa\'ya ve Pir Sefa\'ya atfedilen türbe; şehrin ziyaret yerlerinden.',
    hikaye: 'Gaziantep İl Kültür ve Turizm Müdürlüğü\'nün "Gaziantep Evliyaları ve Türbeleri" listesinde Boyacı Mahallesi\'ndeki Yuşa ve Pir Sefa türbeleri anılıyor. Kapısındaki tabelada "Yuşa Aleyhisselam ve Pir Sefa Türbesi" yazıyor. Türbe, Boyacı Sokak\'ta Pir Sefa Pasajı\'nın karşısında duran kesme taş bir yapı. Hz. Yuşa\'ya atfedilen tek kabir burası değil: İstanbul\'da Beykoz\'daki Yuşa Tepesi\'nden Filistin\'e kadar pek çok yerde onun adını taşıyan kabirler var.',
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü, "Gaziantep Evliyaları ve Türbeleri"; konum ve saat Müslüm\'ün aktarımı',
    not: 'Pir Sefa Pasajı\'nın karşısında; konum yaklaşık.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kiriskal-hoyugu',
    ad: 'Kırışkal Höyüğü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.244, 36.8501),
    adres: 'Kırışkal, Nurdağı',
    ozet: 'Sakçagözü Ovası\'nda, köyün içinde duran orta büyüklükte bir höyük.',
    hikaye: 'İslahiye\'nin 37 kilometre kuzeydoğusunda, Kırışkal köyünün içinde, Zincirli Höyük\'ün 25 kilometre kuzeydoğusundadır. Yaklaşık 250\'ye 200 metre ve 7 metre yüksekliğiyle bölgenin orta boy höyüklerinden. Prof. Dr. Bahadır Alkım, 1966\'da yakındaki Gedikli Karahöyük\'ü kazarken köylülerin kaçak kazılardan haber vermesiyle buldu; 1967 ve 1970\'te kazıldı. En ilginç buluntusu, iri taş bloklarla örtülmüş yer altı galerisi: tepenin yamacından 29 metre aşağı iner, kayaya oyulmuş basamaklarla küçük bir hücreye ulaşır. Hücrede taban suyu kaynar ve ikinci basamağa kadar suyla doludur. İçinde hiçbir buluntu çıkmadığı için bunun bir mezar değil, su yapısı olduğu düşünülüyor.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yesemek-tas-ocagi',
    ad: 'Yesemek Taş Ocağı ve Heykel Atölyesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.904100, 36.747200),
    adres: 'Yesemek Mahallesi, İslahiye',
    ozet: 'UNESCO Dünya Mirası Geçici Listesi\'ndeki, Hitit döneminden kalma açık hava taş ocağı ve heykel atölyesi.',
    hikaye: 'İslahiye\'nin yaklaşık 22 km güneydoğusunda yer alan Yesemek, MÖ 14. yüzyıldan MÖ 8. yüzyıla kadar işletilmiş Yakın Doğu\'nun bilinen en büyük antik taş ocağı ve heykel atölyesidir. Yamaç boyunca yüzlerce bazalt sfenks, kapı aslanı, oturan aslan ve Dağ Tanrısı kabartma taslağı kesimden tamamlamaya tüm aşamalarıyla yerinde görülebilir. 2012\'de UNESCO Dünya Mirası Geçici Listesi\'ne alınmıştır.',
    kaynak: 'Vikipedi (wikipedia.org); muze.gov.tr; Vikiveri (Q26959195)',
    ucret: 'Ücretsiz (muze.gov.tr, Aralık 2026).',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'islam-bilim-tarihi-muzesi-gaziantep',
    ad: 'Gaziantep İslam Bilim Tarihi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.056962, 37.363294),
    adres: 'Kolejtepe Mah., Yeşil Cami Cd. No:5, Şahinbey',
    ozet: '54 İslam âlimine ait 103 bilimsel aletin replikasının etkileşimli olarak sergilendiği müze.',
    hikaye: 'Şahinbey Belediyesi tarafından kurulan müze, eski bir okul binasında hizmet verir. Astronomi, tıp, kimya, fizik, coğrafya ve denizcilik alanlarında İslam kültür coğrafyasında geliştirilen 103 aletin replikası ve uygulamalı düzeneklerle bilim tarihini ziyaretçilere aktarır.',
    kaynak: 'OpenStreetMap; Şahinbey Belediyesi; Google Haritalar',
    ucret: 'Ücretsiz (Google Haritalar / Gezimanya, Aralık 2026).',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'araban-kalesi',
    ad: 'Araban Kalesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.425827, 37.694744),
    adres: 'Şerif Peri Mahallesi, Araban',
    ozet: 'Araban ilçe merkezindeki höyük üzerinde yükselen, ovaya hâkim tarihî kale kalıntısı.',
    hikaye: 'Gaziantep\'in kuzeydoğusundaki Araban ilçesinde, yerleşim merkezine ve Araban Ovası\'na bakan yüksek bir tepe üzerinde konumlanan tarihî kale örenidir. Çevresindeki antik yolları ve bereketli ovayı yüzyıllar boyunca gözetlemiştir.',
    kaynak: 'OpenStreetMap; Türkiye Kültür Portalı',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mekki-kutnu',
    ad: 'Mekki Kutnu Atölyesi (Abdülkadir Mekki)',
    tur: MekanTuru.zanaatAtolyesi,
    konum: LatLng(37.064015, 37.384960),
    adres: 'Türktepe Mah., Uzunçarşı Cd., Yeni Han Z/20, Şahinbey',
    ozet: 'Yaşayan İnsan Hazinesi Abdülkadir Mekki\'nin Yeni Han\'daki geleneksel kutnu dokuma atölyesi.',
    hikaye: 'Kültür ve Turizm Bakanlığı Yaşayan İnsan Hazinesi unvanına sahip dördüncü kuşak kutnu ustası Abdülkadir Mekki, çocukluğundan bu yana yarım asrı aşkın süredir tarihî Yeni Han içinde geleneksel Gaziantep kutnu kumaşını yaşatmakta ve ziyaretçilere tanıtma çalışmalarını sürdürmektedir.',
    kaynak: 'Kültür ve Turizm Bakanlığı; Gaziantep İl Kültür ve Turizm Müdürlüğü; Google Haritalar',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yemenici-hayri-usta',
    ad: 'Yemenici Hayri Usta (Mehmet Orhan Çakıroğlu)',
    tur: MekanTuru.zanaatAtolyesi,
    konum: LatLng(37.062378, 37.387202),
    adres: 'Türktepe Mah., Hamdi Kutlar Cd. No:1, Şahinbey',
    ozet: 'Yaşayan İnsan Hazinesi Mehmet Orhan Çakıroğlu\'nun 110 yılı aşkın aile geleneğini sürdürdüğü yemeni atölyesi.',
    hikaye: '2021 yılında KTB Yaşayan İnsan Hazinesi (02.0051) seçilen 4. kuşak yemeni ustası Mehmet Orhan Çakıroğlu, babasının adıyla tescillediği atölyesinde Gaziantep\'in köklü yemeni geleneğini sürdürmektedir. Atölyenin ürettiği yemeniler Truva, Harry Potter ve 300 Spartalı gibi uluslararası yapımlarda kullanılmıştır.',
    kaynak:
        'yakegm.ktb.gov.tr (Yaşayan İnsan Hazinesi 02.0051); Google Haritalar',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'orkide-pastanesi',
    ad: 'Orkide Pastanesi (Gazi Muhtar Paşa)',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.067794, 37.368705),
    adres: 'Değirmiçem Mah., Gazi Muhtar Paşa Blv. No:17, Şehitkamil',
    ozet: 'Kökleri 1885\'e uzanan ailenin 1965\'ten beri Orkide adıyla işlettiği köklü Gaziantep pastanesi.',
    hikaye: 'Yerel haber kaynaklarına göre pastacılık geçmişi 1885\'e uzanan Özgüler ailesinin dördüncü kuşak temsilcileri, kendi resmî sitesinde 1965\'ten beri aynı lezzetle anılan Orkide Pastanesi\'ni sürdürmektedir. Zincirleşen markalar kuralı gereği yalnız merkezî Gazi Muhtar Paşa noktası yer alır; katmer ve dondurma çeşitleriyle tanınır.',
    kaynak: 'orkidepastanesi.com.tr; OpenStreetMap; Google Haritalar',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'omac-gaziantep',
    ad: 'Omaç Gaziantep Mutfağı',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.06435, 37.382966),
    ozet: 'Bir ailenin dört kadınından kalan Antep tariflerini taş avlulu konakta pişiren lokanta.',
    hikaye: 'Bir ailenin dört kadınından kalan Antep tariflerini taş avlulu konakta pişiren lokanta. Tarifler ailenin büyük babaannesi Ayşe, babaannesi Emire, anneannesi Fitnat ve annesi Zeynep Hanım\'dan geliyor. Peynir, sade yağ, nar ekşisi ve salça ailenin kendi çiftliğinde yapılıyor. Kahvaltı ve öğle yemeği veriyor; akşam kapalı.',
    kaynak: 'Türkiye Kültür Yolu Festivali lezzet noktaları (kulturyolufestivali.com); omacgaziantep.com; OpenStreetMap katkıcıları (openstreetmap.org)',
    adres: 'Bozağa Sokak No: 14/1, Karagöz, Şahinbey',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
  Mekan(
    id: 'katmerci-abdo-usta',
    ad: 'Katmerci Abdo Usta',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.064591, 37.379705),
    ozet: '1926\'dan beri dört kuşaktır katmer açan Antepli ailenin dükkânı.',
    hikaye: '1926\'dan beri dört kuşaktır katmer açan Antepli ailenin dükkânı. Katmer Antep\'te sabah yenir; gelinle damadın ilk sabahı da katmerle başlar. Hamur mermerin üstünde savrularak neredeyse saydam olana kadar açılır, içine kaymak, Antep fıstığı ve şeker konur, katlanıp taş fırına verilir. Yanında bir bardak süt içmek âdet.',
    kaynak: 'Türkiye Kültür Yolu Festivali lezzet noktaları (kulturyolufestivali.com); katmerciabdousta.com; OpenStreetMap katkıcıları (openstreetmap.org)',
    adres: 'Dayı Ahmet Ağa Sokak No: 42/A, Karagöz, Şahinbey',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sakip-usta',
    ad: 'Sakıp Usta',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(37.062924, 37.36702),
    ozet: 'Sakıp Çadır\'ın 1972\'de açtığı, beyranı ve paçasıyla bilinen lokanta.',
    hikaye: 'Sakıp Çadır\'ın 1972\'de açtığı, beyranı ve paçasıyla bilinen lokanta. Beyran, uzun uzun pişen kuzu eti ve pirincin üstüne kaynar et suyu ve sarımsak dökülerek yapılan acılı çorbadır; Antep\'te sabahın erken saatinde içilir. Sakıp Usta 2019\'da öldü. Oğulları İbrahim ve Ahmet Çadır lokantayı onun tarifleriyle sürdürüyor.',
    kaynak: 'Türkiye Kültür Yolu Festivali lezzet noktaları (kulturyolufestivali.com); Yeni Birlik Gazetesi (30 Nisan 2026); OpenStreetMap katkıcıları (openstreetmap.org)',
    adres: 'Kemal Köker Caddesi No: 55, Alleben, Şahinbey',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
    elleOnayli: true,
  ),
];
