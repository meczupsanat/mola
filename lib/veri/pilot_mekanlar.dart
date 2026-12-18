import 'package:latlong2/latlong.dart';

import '../model/kultur_puani.dart';
import '../model/mekan.dart';
import 'ornek_mekanlar.dart';

// Bu dosyayı tool/veri/veri.py üretir; elle değiştirmeyin.
//
// İki pilot bölgenin yerleri: Kültür Kriteri'nden 8 ve üzeri alanlar ile
// 6-7 alıp Müslüm'ün onayladıkları (16 Aralık 2026, elleOnayli).
// Koordinatlar ve bilgiler her yerin kaynak alanındaki sayfalardan (15 Aralık 2026).
// Hikâyeler kaynakların söylediğiyle sınırlı tutuldu; sesli metinler
// yazılırken genişletilecek.

/// Gaziantep Kültür Yolu'na eklenen yerler (örnek beş yerin üstüne).
final List<Mekan> gaziantepEkleri = [
  Mekan(
    id: 'bakircilar-carsisi',
    ad: 'Bakırcılar Çarşısı',
    tur: MekanTuru.tarihiAlan,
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
    hikaye:
        'Caminin ilk yapısını Dulkadiroğulları\'nın son beyi Alaüddevle '
        'Bozkurt Bey, 1515\'ten önce yaptırdı. Zamanla yalnız minaresi '
        'ayakta kaldı ve cami 1901\'de mimar Armenek ile usta Kirkor\'un '
        'elinden yeniden yapıldı. Siyah beyaz taş cephesi, üçgen alınlıklı '
        'mihrabı ve yuvarlak pencereleriyle kilise mimarisinden izler '
        'taşır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Ömeriye Camii, kitabesine göre Büyük Selçuklu dönemine, 12. '
        'yüzyıla tarihlenir. Halk arasında Ömereyn, Cami-i Atik ve Cami-i '
        'Köhne gibi adlarla da anılır; "eski cami" anlamındaki bu adlar '
        'yaşını anlatır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Müze, Tekke Camii külliyesindeki 17. yüzyıldan kalma Mevlevi '
        'dergâhındadır. Bir bölümünde Mevlevi kültürüne ait eşyalar, el '
        'yazması Kuranlar ve hat örnekleri, diğer bölümünde kilim ve '
        'halılar sergilenir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    not: 'Restorasyonda; gitmeden önce ziyarete açık olup olmadığına bak.',
  ),
  Mekan(
    id: 'ulu-camii',
    ad: 'Gaziantep Ulu Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0618782, 37.388485),
    ozet: 'Memlük dönemine, 14. yüzyıla uzanan, birçok adla anılan cami.',
    hikaye:
        'Ulu Cami, Memlük dönemine, 14. yüzyıla tarihlenir. Boyacı Camii, '
        'Kadı Camii ve Kadı Kemalettin Camii adlarıyla da bilinir; bu adlar '
        'yapının farklı dönemlerde farklı kişilerle anıldığını gösterir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Şirvani Camii\'nin geçmişi Memlük, Dulkadiroğlu ve Osmanlı '
        'dönemlerine uzanır; İki Şerefeli Camii diye de anılır. 6 Şubat '
        '2023 depreminde minaresi ve doğu duvarı yıkıldı, ikinci depremde '
        'de ağır hasar gördü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Müze, Kurtuluş Savaşı sırasında Antep halkının şehri savunmasını '
        'anlatır. Resimler, heykeller ve maketlerle kurulan sergi, şehre '
        '"Gazi" unvanının verilmesine giden direnişi canlandırır. Müzeyi '
        'Gaziantep Büyükşehir Belediyesi yaptırdı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
  ),
  Mekan(
    id: 'panorama-25-aralik-muzesi',
    ad: 'Panorama 25 Aralık Gaziantep Savunması ve Kahramanlık Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.065962, 37.379319),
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
        'Lala Mustafa Paşa\'nın 1571-72\'de yaptırdığı, bugün zanaat '
        'atölyeleri ve Baklava Müzesi\'nin bulunduğu han.',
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
    tur: MekanTuru.tarihiAlan,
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
    hikaye:
        'Hamam, Lala Mustafa Paşa\'nın 1577\'de kurduğu külliyenin '
        'parçasıdır. Dokuz basamakla inilen sivri kemerli girişten kubbeli '
        'soğukluğa, ılıklığa ve ortasında sekizgen göbek taşı olan '
        'sıcaklığa geçilir. Büyükşehir Belediyesi\'nin onarımından sonra '
        '2015\'te Hamam Müzesi olarak açıldı.',
    kaynak: 'Kültür Envanteri; Okul Dışı Öğrenme (EBA)',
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
    hikaye:
        'Müze 6 Nisan 2013\'te Bey Mahallesi\'ndeki tarihî bir yapıda açıldı; '
        'küratörü yazar Sunay Akın\'dır. 1700\'lerden 1990\'lara uzanan '
        'oyuncaklar sekiz galeride sergilenir; yapının altındaki mağara da '
        'müzenin parçasıdır.',
    kaynak: 'OpenStreetMap (Mapcarta); turkeyora.com; Wanderlog',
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
    hikaye:
        'Bey Mahallesi\'ndeki bu taş konak, Atatürk\'ün 1933\'te Gaziantep\'e '
        'geldiğinde kaldığı ev olarak anılır. Bugün Atatürk Anı Müzesi\'dir; '
        'evin eşyaları ve Atatürk\'ün kullandığı karyola sergilenir.',
    kaynak: 'Kültür Envanteri; OpenStreetMap (Mapcarta); Wanderlog',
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
    hikaye:
        'Müzenin kuruluş çalışmaları 1944\'te Sabahat Göğüş\'ün öncülüğünde '
        'başladı, binası 1969\'da açıldı. Koleksiyon Paleolitik çağdan '
        'Osmanlı dönemine uzanır; bir mamut iskeleti de sergilenir. Müze '
        'yenilendikten sonra 18 Mayıs 2017\'de yeniden açıldı.',
    kaynak: 'turkeyora.com; Wanderlog',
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
    hikaye:
        'Müze, Antep halkının Kurtuluş Savaşı\'ndaki direnişini birçok '
        'yönüyle anlatır. On iki odalı tarihî bir yapıda ve altındaki '
        'mağarada kuruludur.',
    kaynak: 'Okul Dışı Öğrenme (EBA)',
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
        '1909\'da han olarak yapılan, 2009\'dan beri şehrin hikâyesini '
        'anlatan kent müzesi.',
    hikaye:
        'Bayaz Ahmet Efendi bu yapıyı 1909\'da han olarak yaptırdı; Halep '
        'mimarisinden esinlendiği anlatılır. Bir dönem tütün deposu olarak '
        'kullanıldı. 2009\'dan beri Gaziantep Kent Müzesi\'dir ve '
        'Cumhuriyet\'ten bu yana şehrin kültürel ve toplumsal yaşamını '
        'anlatır. Hanın içinde Antep mutfağı sunan bir lokanta ve otel de '
        'var.',
    kaynak: 'turkeyora.com; Wanderlog',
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
    hikaye:
        'Cami, Hz. Ebubekir soyundan gelen Şeyh Fethullah\'ın adını taşır ve '
        '1564\'te tamamlandı; Kültür Envanteri onu Mimar Sinan\'ın yapıları '
        'arasında sayar. Harimin örtüsü, ortadaki sekizgen taş ayaktan '
        'yelpaze gibi açılan tonozlarla kurulmuştur; taş işçiliğinde Memlük '
        'etkisi görülür. Zaviye, medrese ve hamamla birlikte bir '
        'külliyeydi.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Konağı Ermeni sarraf Karanazar Nezaretyan 1856\'da Bey '
        'Mahallesi\'nde yaptırdı. Bir dönem İran ticaret konsolosluğu oldu, '
        'kubbeli odası kilise olarak kullanıldı. 1965\'te Kimya ailesi satın '
        'aldı; bugün avlusu kafe olarak çalışır.',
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
    kaynak: 'Kültür Envanteri; Wanderlog',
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
    ozet: '1887\'den beri kebap ve baklava yapan, Uzun Çarşı\'daki lokanta.',
    hikaye:
        'İmam Çağdaş 1887\'de Hacı Hüseyin Efendi\'nin dükkânıyla açıldı, '
        '1898\'de Uzun Çarşı\'ya taşındı; kurucusunun kökeninin Halep\'e '
        'uzandığı anlatılır. Alinazik, patlıcan kebabı ve baklavasıyla '
        'bilinir.',
    kaynak: 'Table Journey; Wanderlog',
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
    hikaye:
        'Özel bir koleksiyondan doğan müze, antik çağlardan kalma cam '
        'eserleri sergilemek için açıldı ve Türkiye\'nin ilk cam müzesi '
        'olarak tanıtıldı.',
    kaynak: 'Hürriyet Daily News; Wanderlog',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Haritalarda kalıcı olarak kapalı görünüyor; nedeni açıklanmamış.',
  ),
  Mekan(
    id: 'huseyin-pasa-hamami',
    ad: 'Hüseyin Paşa Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.061012, 37.384399),
    ozet: '1727\'den kalma hamam; bugün büyük kısmı dükkânlara dönüşmüş.',
    hikaye:
        '1727\'de yapılan bir çarşı hamamı. Zamanla büyük kısmı dükkânlara '
        'dönüştü; yapının izleri çarşının içinde okunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Basmacı Hanı adıyla da bilinen 20. yüzyıl hanı. Kaynaklarda başka '
        'bilgi yok.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        '1848\'de Antep\'e yerleşen Dr. Azariah Smith\'in Yale\'deki sınıf '
        'arkadaşlarının bağışlarıyla 1879\'da kuruldu; ilk adı Dr. Azariah '
        'Smith Anma Hastanesi\'ydi. Bugün acil servisin ve yönetimin '
        'bulunduğu bina 1905\'te yapıldı. Hastane tarihî dokusu korunarak '
        'bugün de hizmet veriyor.',
    kaynak: 'doktorsitesi.com; DergiPark',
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
        'Türkiye\'nin ilk Turizm Bakanı Ali İhsan Göğüş\'ün adını taşıyan, '
        'Bey Mahallesi\'nde onarılmış bir evde müze.',
    hikaye:
        'Müze, Türkiye\'nin ilk Turizm Bakanı Ali İhsan Göğüş\'ün eşyalarını, '
        'belgelerini ve fotoğraflarını sergiler; Gaziantep Araştırmaları '
        'Merkezi de buradadır. Bey Mahallesi\'nin onarılmış evlerinden '
        'birindedir ve üst kattaki kafeden şehir görünür.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    kaynak: 'Gaziantep İl Kültür ve Turizm Müdürlüğü; Wanderlog',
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
    hikaye:
        'Anıt, 1920-1921 Antep savunmasında şehit düşenlerin anısına '
        'yapılmıştır. Bulunduğu yerde bir zamanlar Nikoğosyan Ermeni Okulu '
        'vardı; meydan bugün şehrin anma törenlerinin yapıldığı yerlerden '
        'biridir.',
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
    hikaye:
        '1932\'de Kendirli Kilisesi\'nin bahçesinin bir kısmına kurulan '
        'fabrika, Antep\'e elektriği getiren yapıdır. Erken Cumhuriyet '
        'döneminin sanayi mirasından biri olarak bugün de ayaktadır.',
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
    id: 'tekke-cesmesi',
    ad: 'Tekke Çeşmesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.060968, 37.387907),
    ozet:
        'Şeyh İsmail\'in 1906\'da yaptırdığı, kitabesi tarih düşürmeli çeşme.',
    hikaye:
        '1906\'da Şeyh İsmail tarafından yaptırılan çeşmenin kitabesindeki '
        'Zemzem sözcüğü ebcedle yapım yılını verir. 2014\'te yeniden '
        'yapılarak bugünkü hâlini aldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Ahmet Çelebi Camii\'nin yanındaki medrese 1713\'te yapıldı. Üç yüz '
        'yıl sonra hâlâ öğrencilere ev sahipliği yapıyor; 1950\'lerden beri '
        'yurt olarak kullanıldığı için içi değişmiş olsa da avlu düzeni '
        'okunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye:
        'Han, Lala Mustafa Paşa\'nın yaptırdığı anlatılan yapılardandır ve '
        'bir dönem koza toplama yeri olarak kullanıldı. 2015\'te belediye '
        'tarafından onarıldı; taş odaları ve avlusuyla bugün lokanta ve '
        'butik otel olarak yaşıyor.',
    kaynak: 'bizevdeyokuz.com; Wanderlog',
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
        'sumaklı salatasıyla tanınır. Öğleden sonra erken kapanır.',
    kaynak: 'bizevdeyokuz.com; Wanderlog',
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
    kaynak: 'bizevdeyokuz.com; TasteAtlas; Wanderlog',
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
    konum: LatLng(37.066030, 37.379260),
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
    not: 'Rezervasyon yalnız telefonla.',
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
    kaynak: 'bizevdeyokuz.com; Wanderlog',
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
    ozet:
        'Eyüpoğlu\'nda sabahın erken saatinden lahmacun ve kebap pişiren '
        'esnaf lokantası.',
    hikaye:
        'Eblehan Caddesi\'ndeki lokanta sabah altıda açılır; lahmacunu, '
        'küşlemesi ve alinaziğiyle mahallenin sevdiği yerlerden biridir.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    ozet: 'Bey Mahallesi\'nde yalnız lahmacun yapan küçük salon.',
    hikaye:
        'Menüde tek şey var: Antep usulü ince lahmacun. Yanında yoğurt ve '
        'közlenmiş patlıcanla yenir.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
        'Eski şehrin içindeki Derekenarı Caddesi\'nde gece gündüz açık olan '
        'lokanta, kelle paça çorbası ve bol porsiyon kuzu kulbastısıyla '
        'tanınır.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
        'Kalenin dibindeki ciğerciler sırasının durağı. Antep\'in sabahtan '
        'yenen ciğer kebabı geleneğini sürdürür.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
        'Seferpaşa\'daki tarihî Eminoğlu Konağı\'nda hizmet veren lokanta, '
        'ciğer kebabıyla bilinir; katmer ve lahmacun da yapar.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    kaynak: 'Wanderlog (wanderlog.com); Yeni Akit; Culinary Heritage',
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
    hikaye:
        '1850\'de yolcu hanı olarak yapıldı. 2024\'te Büyükşehir Belediyesi '
        'onardı; altındaki dükkânlar bugün de çalışıyor.',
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
    ozet: '18. yüzyıl camisi; kaynakta başka bilgi yok.',
    hikaye:
        '18. yüzyıldan kalma bir mahalle camisi. Kaynaklar yapanı ve '
        'hikâyesi hakkında bilgi vermiyor.',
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
    id: 'seyh-fethullah-hamami',
    ad: 'Şeyh Fethullah Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0593224, 37.3914452),
    ozet: '16. yüzyıl, külliyenin hamamı; bugünkü kullanımı yazmıyor.',
    hikaye:
        '16. yüzyılda Şeyh Fethullah Külliyesi\'nin parçası olarak yapılan '
        'hamam. Bugün nasıl kullanıldığı kaynakta yazmıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    ozet: '16. yüzyıl hamamı; kullanım durumu yazmıyor.',
    hikaye:
        '16. yüzyıldan kalma bir hamam. Bugünkü kullanım durumu kaynakta '
        'yazmıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    ozet: '17. yüzyıl camisi; kaynakta başka bilgi yok.',
    hikaye: '17. yüzyıldan kalma bir cami. Kaynaklar başka bilgi vermiyor.',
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
    id: 'anadolu-hani',
    ad: 'Anadolu Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.063260473, 37.384405211),
    ozet: '19. yüzyıl sonu, çift avlulu han; cephesi 1985\'te yeniden yapıldı.',
    hikaye:
        '19. yüzyılın sonunda yapılan, iki avlulu bir han. Cephesi 1985\'te '
        'yeniden yapıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    ozet: 'Roma döneminden paralar da olan özel koleksiyon; yeni bir müze.',
    hikaye:
        'Roma döneminden paraların da bulunduğu özel bir koleksiyon. Yakın '
        'zamanda açılmış bir müze.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    id: 'sehrekustu-konaklari',
    ad: 'Şehreküstü Konakları',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.059012, 37.391038),
    ozet: 'Arnavut kaldırımlı sokakta geleneksel evler; tarihçe yok.',
    hikaye:
        'Arnavut kaldırımlı bir sokakta sıralanan geleneksel Antep evleri. '
        'Kaynaklarda ayrıntılı bir tarihçe yok.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    ozet: '1975\'ten beri; beyranı ülkeye tanıtan yerlerden.',
    hikaye:
        '1975\'ten beri açık bir lokanta. Beyranı ülke çapında tanıtan '
        'yerlerden biri olarak anılıyor.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    ozet: 'Katmeriyle ünlü; kuruluş yılı kaynaklarda belirsiz.',
    hikaye: 'Katmeriyle tanınan bir dükkân. Kuruluş yılı kaynaklarda belirsiz.',
    kaynak: 'Wanderlog (wanderlog.com)',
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
    id: 'emir-ali-hani',
    ad: 'Emir Ali Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.062477341, 37.385862147),
    ozet:
        'Yapanı ve tarihi bilinmiyor, 1741 onarım, 1822 yeniden yapım; '
        'büyük kısmı kullanılamaz.',
    hikaye:
        'Yapanı ve yapım tarihi bilinmiyor. 1741\'de onarıldığı, 1822\'de '
        'yeniden yapıldığı kayıtlı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye: '17. yüzyıldan kalma bir han. Kaynakta başka bilgi yok.',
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
    id: 'yuzukcu-hani',
    ad: 'Yüzükçü Hanı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0636902, 37.3851051),
    ozet: '18. yüzyıl hanı; kitabeli taç kapısı var, başka bilgi yok.',
    hikaye: '18. yüzyıldan kalma bir han. Kitabeli bir taç kapısı var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    ozet: '16. yüzyılın başı; kullanım durumu yazmıyor.',
    hikaye:
        '16. yüzyılın başında yapılan bir hamam. Bugünkü kullanım durumu '
        'kaynakta yazmıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    hikaye: '1900\'lerin başında yapılan bir han. 2004\'te restore edildi.',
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
];

/// Tarihi Yarımada'nın yerleri.
final List<Mekan> tarihiYarimadaMekanlari = [
  Mekan(
    id: 'ayasofya',
    ad: 'Ayasofya',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.00858, 28.980171),
    ozet:
        'Justinianos\'un 532\'de yaptırdığı, yaklaşık bin beş yüz yıllık '
        'kubbe.',
    hikaye:
        'Ayasofya\'yı 532\'de İmparator Justinianos yaptırdı, mimarı '
        'Miletoslu İsidoros\'tu. Osmanlı döneminde camiye çevrildi ve Mimar '
        'Sinan yapıyı onardı. 19. yüzyılda Sultan Abdülmecid\'in yaptırdığı '
        'Fossati onarımı sırasında usta N. Lanzoni mermer üzerine altın '
        'yaldızlı bir tuğra yaptı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sultanahmet-camii',
    ad: 'Sultanahmet Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.005304859, 28.976924513),
    ozet:
        'Altı minaresi ve yirmi bir binden fazla çinisiyle I. Ahmed\'in '
        'camii.',
    hikaye:
        'Camii I. Ahmed yaptırdı, mimarı Sedefkâr Mehmed Ağa\'ydı. Yapım '
        '1609\'da başladı, 1616\'da ibadete açıldı, 1617\'de tamamlandı. Altı '
        'minare, o dönemde hiç denenmemiş bir düzendi; içinde yirmi bir '
        'binden fazla çini bulunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyon sürüyor.',
  ),
  Mekan(
    id: 'yerebatan-sarnici',
    ad: 'Yerebatan Sarnıcı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.00839, 28.977898),
    ozet: '6. yüzyıldan kalma, Medusa başlarıyla bilinen yeraltı sarnıcı.',
    hikaye:
        'Yerebatan Sarnıcı, Bizans döneminde 6. yüzyılda yapılan bir su '
        'yapısıdır. Sütunlardan ikisinin altındaki Medusa başları en çok '
        'merak edilen köşesidir. İstanbul Büyükşehir Belediyesi '
        'restorasyonu 21 Temmuz 2022\'de tamamladı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'topkapi-sarayi',
    ad: 'Topkapı Sarayı',
    tur: MekanTuru.muze,
    konum: LatLng(41.011898, 28.9838867),
    ozet:
        'Fatih Sultan Mehmed\'in 1460-1478 arasında yaptırdığı, 1924\'ten '
        'beri müze olan saray.',
    hikaye:
        'Sarayı Fatih Sultan Mehmed 1460-1478 arasında yaptırdı ve Saray-ı '
        'Cedid, yani Yeni Saray adını verdi. Osmanlı padişahları 19. '
        'yüzyılın ortasına kadar burada yaşadı. Bugünkü adı, I. Mahmud '
        'döneminde yapılıp yanan ahşap Topkapusu Sahil Sarayı\'ndan geçti. 3 '
        'Nisan 1924\'te Atatürk\'ün emriyle müze oldu.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'suleymaniye-camii',
    ad: 'Süleymaniye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.016097699, 28.963975194),
    ozet:
        'Kanuni\'nin Mimar Sinan\'a yaptırdığı, 16. yüzyılın en büyük '
        'külliyesi.',
    hikaye:
        'Süleymaniye\'yi Kanuni Sultan Süleyman yaptırdı, Mimar Sinan '
        '1550-1557 arasında denize bakan tepeye kurdu. Evliya Çelebi\'ye '
        'göre Sinan, İran Şahı Tahmasb\'ın gönderdiği mücevherleri bir '
        'minarenin süslemesine yerleştirdi; o minare bu yüzden Cevahir '
        'Minaresi diye anılır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'rustem-pasa-camii',
    ad: 'Rüstem Paşa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.017644, 28.96875),
    ozet:
        'Dükkânların üstüne kurulmuş, İznik çinileriyle bilinen Sinan '
        'camii.',
    hikaye:
        'Camii Sadrazam Rüstem Paşa, Mimar Sinan\'a yaptırdı; büyük kısmı '
        '1563\'te bitti. Tahtakale\'nin kalabalık ticaret dokusunda, tonozlu '
        'depo ve dükkânların üstündeki yüksek bir sekiye oturur. En ünlü '
        'yanı duvarlarını kaplayan İznik çinileridir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kariye-camii',
    ad: 'Kariye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0312042, 28.9390717),
    ozet:
        '14. yüzyıl mozaik ve freskleriyle bilinen, bin beş yüz yıllık '
        'yapı.',
    hikaye:
        'Yapının ilki 5. ya da 6. yüzyılda kuruldu. 11. yüzyılda neredeyse '
        'yıkılınca Komnenos ailesi yeniden yaptırdı. Yan şapeli 1316-1321 '
        'arasında eklendi; ünlü mozaik ve freskleri 14. yüzyıldandır. '
        '2020\'de camiye çevrildi, 6 Mayıs 2024\'ten beri ibadete ve ziyarete '
        'açık.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'fethiye-camii',
    ad: 'Fethiye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.029147605, 28.946457919),
    ozet: 'Balat\'ta, III. Murad döneminde kiliseden camiye çevrilen yapı.',
    hikaye:
        'Fethiye Camii, Balat\'ta bir Bizans kilisesi olarak yükseldi ve '
        'III. Murad döneminde camiye çevrildi. Evliya Çelebi, Rum '
        'kayserlerinden birinin bu caminin yakınına bir kilise yaptırdığını '
        'yazar.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yeni-cami',
    ad: 'Yeni Cami',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0168787, 28.9722347),
    ozet: 'Eminönü\'nde, yapımı 1597\'de başlayan Valide Sultan Camii.',
    hikaye:
        'Yeni Cami\'nin yapımı 1597\'de mimar Davud Ağa ile başladı; Valide '
        'Sultan Camii diye de anılır. Külliyede bir güneş saati, bir kuş '
        'evi ve Hünkâr Kasrı da bulunur. Restorasyondan sonra 6 Ocak '
        '2023\'te yeniden ibadete açıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'misir-carsisi',
    ad: 'Mısır Çarşısı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0163879, 28.9705563),
    ozet:
        'Yeni Cami külliyesinin 17. yüzyıl çarşısı, bilinen adıyla Valide '
        'Çarşısı.',
    hikaye:
        'Mısır Çarşısı, 17. yüzyılda Yeni Cami külliyesinin bir parçası '
        'olarak kuruldu ve Valide Çarşısı diye de bilinir. Beş anıtsal '
        'kapısı vardır; kapılardan birinin yanında ahşap bir ezan köşkü '
        'durur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kurukahveci-mehmet-efendi',
    ad: 'Kurukahveci Mehmet Efendi',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(41.0165291, 28.9702396),
    ozet: 'Tahmis Sokağı\'nda 1870\'lerden beri kahve kavrulan dükkân.',
    hikaye:
        'Kahve dükkânının geçmişi 1870\'lere uzanır. Bugünkü art deko binayı '
        'ikinci kuşaktan Hulusi Bey, eski dükkânın yerine mimar Zühtü '
        'Başar\'a yaptırdı. 1932\'de grafiker İhap Hulusi\'nin çizdiği amblem '
        'bugün de kullanılıyor.',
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
    id: 'beyazit-camii',
    ad: 'Beyazıt Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.010161298284316, 28.96543027646544),
    ozet:
        'II. Bayezid\'in 1497-1506 arasında yaptırdığı, minareleri yapıdan '
        'ayrı duran cami.',
    hikaye:
        'Camii II. Bayezid yaptırdı; yapımı 1497-1498\'de başladı, '
        '1505-1506\'da bitti. İki minaresi caminin gövdesine bitişik değil, '
        'yanında durur; aralarındaki misafirhaneler sonradan camiye '
        'katıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kapalicarsi',
    ad: 'Kapalıçarşı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.010696, 28.968396),
    ozet:
        'Fatih döneminde Ayasofya\'ya gelir getirsin diye kurulan, 4.000 '
        'dükkânlı çarşı.',
    hikaye:
        'Kapalıçarşı, Fatih Sultan Mehmed döneminde Ayasofya ve vakıflarına '
        'gelir sağlamak için kuruldu. Bugün yaklaşık 4.000 dükkânı vardır. '
        'Nuruosmaniye Kapısı\'nın üstünde II. Abdülhamid\'in 1896 onarımını '
        'anlatan tuğrası durur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sehzade-camii',
    ad: 'Şehzade Mehmet Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0138206, 28.9572086),
    ozet:
        'Kanuni\'nin, genç yaşta ölen oğlu Şehzade Mehmed için Sinan\'a '
        'yaptırdığı cami.',
    hikaye:
        'Kanuni Sultan Süleyman, Manisa\'da ölen oğlu Şehzade Mehmed\'in '
        'anısına bu camii yaptırdı. Mimar Sinan yapımına 14 Haziran 1543\'te '
        'başladı ve 1548\'de bitirdi. Evliya Çelebi\'ye göre içinde her gece '
        'sekiz bine yakın kandil yanardı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kucuk-ayasofya',
    ad: 'Küçük Ayasofya Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.002753, 28.972225),
    ozet:
        'Azizler Sergios ve Bakkhos\'a adanan 6. yüzyıl kilisesi, bugün '
        'cami.',
    hikaye:
        'Yapı 6. yüzyılda azizler Sergios ve Bakkhos adına kilise olarak '
        'kuruldu, Osmanlı döneminde camiye çevrildi. Evliya Çelebi, çok '
        'sütunlu kurşun kubbesini Ayasofya\'ya benzettiği için halkın ona '
        'Küçük Ayasofya dediğini yazar.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sultanahmet-meydani',
    ad: 'Sultanahmet Meydanı (Hipodrom)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.005770238, 28.97527364),
    ozet:
        'Konstantinopolis Hipodromu\'nun yeri; Dikilitaş, Örme Sütun ve '
        'Yılanlı Sütun burada.',
    hikaye:
        'Meydan, Roma ve Bizans döneminde araba yarışlarının yapıldığı '
        'Konstantinopolis Hipodromu\'nun yeridir. Üzerinde Dikilitaş, Örme '
        'Sütun ve Yılanlı Sütun durur. 1204\'te Latinler şehri işgal '
        'ettiğinde hipodromdaki dört atlı Quadriga heykeli Venedik\'teki San '
        'Marco Bazilikası\'na götürüldü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'arkeoloji-muzeleri',
    ad: 'İstanbul Arkeoloji Müzeleri',
    tur: MekanTuru.muze,
    konum: LatLng(41.011684, 28.981331),
    ozet:
        'Müze-i Hümayun adıyla kurulan, Ağlayan Kadınlar Lahdi\'nin '
        'bulunduğu müze.',
    hikaye:
        'Müze, Osmanlı döneminde Müze-i Hümayun adıyla kuruldu; binası '
        'mimar Alexandre Vallaury\'nin eserlerindendir. Koleksiyonunda Büyük '
        'İskender heykeli ve Ağlayan Kadınlar Lahdi gibi eserler bulunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'turk-islam-eserleri-muzesi',
    ad: 'Türk ve İslam Eserleri Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(41.0063, 28.9745611),
    ozet:
        'Pargalı İbrahim Paşa\'nın 1524 tarihli sarayında, 40.000\'den fazla '
        'eserin bulunduğu müze.',
    hikaye:
        'Müze, Kanuni\'nin sadrazamı Pargalı İbrahim Paşa\'nın 1524 tarihli '
        'sarayındadır. 1914\'te Evkaf-ı İslamiye Müzesi adıyla açıldı. Hat, '
        'çini ve halılarla birlikte 40.000\'den fazla eseri vardır; göçebe '
        'çadırlarını canlandıran bölümleriyle de bilinir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    ucret:
        'T.C. vatandaşına 200 TL, yabancıya 17 €; 18 yaş altı ve 65 yaş '
        'üstü vatandaşa ücretsiz. (Bakanlık müze sayfası, Aralık 2026)',
    erisilebilirlik: 'Asansör var; müze engelli dostu olarak listeleniyor.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'bozdogan-kemeri',
    ad: 'Bozdoğan Su Kemeri',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0159683, 28.9555073),
    ozet: 'Şehrin ortasından geçen 4. yüzyıldan kalma Roma su kemeri.',
    hikaye:
        'Bozdoğan Kemeri, Roma döneminde 4. yüzyılda yapılan bir su '
        'kemeridir; Valens Kemeri ve Kırkçeşme Kemeri diye de bilinir. '
        'Atatürk Bulvarı bugün kemerin altından geçer.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyon sürüyor.',
  ),
  Mekan(
    id: 'zeyrek-camii',
    ad: 'Molla Zeyrek Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.019747, 28.957188),
    ozet: '12. yüzyıl Pantokrator Manastırı\'nın kilisesi, bugün cami.',
    hikaye:
        'Yapı 12. yüzyılda Bizans\'ın Pantokrator Manastırı\'nın kilisesiydi, '
        'Osmanlı döneminde camiye çevrildi. UNESCO Dünya Mirası alanının '
        'içindedir ve altında bir sarnıç bulunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'fatih-camii',
    ad: 'Fatih Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0195694, 28.9499035),
    ozet:
        'Fatih Sultan Mehmed\'in camii; III. Mustafa döneminde yeniden '
        'yapıldı.',
    hikaye:
        'Camii Fatih Sultan Mehmed yaptırdı, mimarı Sinan-ı Atik\'ti; yapı '
        'III. Mustafa döneminde yeniden kuruldu. Evliya Çelebi, kıble '
        'kapısının yanındaki beyaz mermere altın ve lacivertle yazılmış '
        'İstanbul\'un fethine dair hadisi anlatır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sokullu-camii',
    ad: 'Kadırga Sokullu Mehmed Paşa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0047836, 28.9722691),
    ozet:
        'Sadrazam Sokullu Mehmed Paşa\'nın Mimar Sinan\'a yaptırdığı 16. '
        'yüzyıl camii.',
    hikaye:
        'Camii 16. yüzyılda Sokullu Mehmed Paşa yaptırdı, mimarı Sinan\'dır. '
        'Medrese, tekke, çeşme ve sarnıçla birlikte bir külliye oluşturur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'binbirdirek-sarnici',
    ad: 'Binbirdirek Sarnıcı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.007404, 28.973646),
    ozet: 'Philoxenos Sarnıcı diye de bilinen 5. yüzyıl Bizans sarnıcı.',
    hikaye:
        'Binbirdirek, Bizans döneminde 5. yüzyılda yapılan bir sarnıçtır ve '
        'Philoxenos Sarnıcı adıyla da anılır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sirkeci-gari',
    ad: 'Sirkeci Garı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.015026, 28.976431),
    ozet: '3 Kasım 1890\'da açılan, saat kuleli tarihî tren garı.',
    hikaye:
        'Garın yapımı 11 Şubat 1888\'de başladı; mimarı August Jachmund\'du. '
        '3 Kasım 1890\'da II. Abdülhamid adına Ahmet Muhtar Paşa açtı. Yan '
        'cephesinde açılış tarihi hem Rumi hem Miladi takvimle yazılıdır; '
        'içinde İstanbul Demiryolu Müzesi bulunur.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'cemberlitas',
    ad: 'Çemberlitaş Sütunu',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.00857, 28.971248),
    ozet: 'Konstantin döneminden kalan, demir çemberlerle sarılı sütun.',
    hikaye:
        'Çemberlitaş, Roma imparatoru Konstantin döneminde 4. yüzyılda '
        'dikildi. Evliya Çelebi, ustaların sütunu kırk yerinden adam '
        'baldırı kalınlığında demir çemberlerle sardığını yazar; adı da '
        'buradan gelir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'vefa-bozacisi',
    ad: 'Vefa Bozacısı',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(41.015247, 28.958351),
    ozet: '1876\'dan beri dördüncü kuşağın işlettiği boza dükkânı.',
    hikaye:
        'Prizrenli Hacı Sadık Bey 1870\'te İstanbul\'a geldi ve 1876\'da '
        'Vefa\'da bu dükkânı açtı. İstanbul\'da gördüğü koyu, ekşi, sulu '
        'bozayı değiştirip daha kıvamlı, açık renkli ve tatlı bir boza '
        'yaptı. Dükkânı bugün dördüncü kuşak işletiyor.',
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
    id: 'kurkcu-han',
    ad: 'Kürkçü Han',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.013295, 28.970067),
    ozet: '15. yüzyıl hanı; sayfada başka bilgi yok.',
    hikaye:
        '15. yüzyıldan kalma, İstanbul\'un en eski hanlarından biri. '
        'Kaynakta başka bilgi yok.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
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
    id: 'serefiye-sarnici',
    ad: 'Şerefiye Sarnıcı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.007392458, 28.972399525),
    ozet:
        'Binbirdirek\'te sarnıç; tarih ve yapan yazmıyor; ışık gösterisi '
        'var.',
    hikaye:
        'Binbirdirek\'te bir Bizans sarnıcı. Bugün içinde ışık gösterisi '
        'yapılıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    ucret:
        'T.C. vatandaşına 1 TL; kimlik gösterilir, her gün 10.00-18.00 '
        'arası geçerli. (Eylül 2026 haberi)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    elleOnayli: true,
  ),
];

/// Mersin şehir merkezinin yerleri (18 Aralık 2026).
final List<Mekan> mersinMekanlari = [
  Mekan(
    id: 'mersin-arkeoloji-muzesi',
    ad: 'Mersin Arkeoloji Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.781478, 34.601335),
    ozet:
        'Yumuktepe\'den Soli\'ye, Mersin\'in binlerce yıllık buluntuları tek '
        'çatı altında.',
    hikaye:
        'Müze 1978\'de kuruldu ve ilk olarak Halkevi binasında açıldı. '
        'Bugünkü binası 18 Mayıs 2017\'de açıldı. Bir zaman tünelinde '
        'Paleolitik dönemden başlayan eserler sergileniyor; Yumuktepe, Soli '
        've Elaiussa Sebaste buluntuları bunların arasında.',
    kaynak: 'Vikipedi (wikipedia.org), Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-deniz-muzesi',
    ad: 'Mersin Deniz Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.781041, 34.600065),
    ozet:
        'Türkiye\'nin dördüncü deniz müzesi, Arkeoloji Müzesi\'nin hemen '
        'yanında.',
    hikaye:
        'Yapımı 16 Eylül 2009\'da başladı, müze 14 Temmuz 2011\'de açıldı. '
        'Türkiye\'nin dördüncü deniz müzesidir. İçinde amirallerin '
        'portreleri ve Hamidiye, Yavuz ve Nusret gemilerine ayrılmış '
        'bölümler var.',
    kaynak: 'Vikipedi (wikipedia.org), Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yumuktepe-hoyugu',
    ad: 'Yumuktepe Höyüğü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.80077, 34.604941),
    ozet:
        'Şehrin içinde, Neolitik çağdan Bizans\'a kadar yerleşim görmüş '
        'höyük.',
    hikaye:
        'Yumuktepe, Neolitik dönemden Bizans ve Orta Çağ\'a kadar katman '
        'katman yerleşim görmüş bir höyüktür. İlk kazıları 1936-1938 '
        'yıllarında John Garstang yaptı; daha sonra Veli Sevin ve Isabella '
        'Caneva kazıları sürdürdü. Tepeden şehre bakan bir manzarası var.',
    kaynak: 'Vikipedi (wikipedia.org), Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-ataturk-evi',
    ad: 'Atatürk Evi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.794948, 34.626615),
    ozet: 'Atatürk\'ün 1925\'te Latife Hanım\'la on bir gün kaldığı konak.',
    hikaye:
        'Konağı 1897\'de Alman konsolosu H. Christman yaptırdı. Atatürk, 20 '
        'Ocak 1925\'te Latife Hanım\'la birlikte buraya geldi ve on bir gün '
        'kaldı. Ev 12 Ekim 1992\'de müze olarak açıldı.',
    kaynak: 'Vikipedi (wikipedia.org), Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-kent-tarihi-muzesi',
    ad: 'Mersin Kent Tarihi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.8, 34.62833),
    ozet: 'Yaklaşık 150 yıllık cumbalı bir evde Mersin\'in şehir hafızası.',
    hikaye:
        'Mustafa Erim\'in onarıp açtığı özel bir müzedir; 4 Eylül 2010\'da '
        'açıldı. Atatürk\'ün Mersin ziyaretlerinin fotoğrafları, Yumuktepe '
        'belgeleri, 70 okulun tarihî belgeleri ve Kurtuluş Savaşı\'nda '
        'Fransız işgaline karşı direnişe dair belgeler sergileniyor.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-ulu-camii',
    ad: 'Mersin Ulu Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.796838, 34.629618),
    ozet: 'Atatürk Parkı\'nın kuzeyinde, iki minareli büyük cami.',
    hikaye:
        'İlk cami 1898\'de Abdülkadir Seydavi\'nin de aralarında bulunduğu '
        'Mersin ileri gelenlerince Yeni Cami adıyla yapıldı. 1970\'lerde '
        'yeniden yapılıp Ulu Cami adını aldı; yeni yapı 1979\'da tamamlandı. '
        'Üç bin kişilik bir harimi var.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sen-antuan-kilisesi',
    ad: 'Sen Antuan Katolik Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.80114, 34.634251),
    ozet:
        'Uray Caddesi\'nde, Abdülmecid\'in fermanıyla yapılan 19. yüzyıl '
        'kilisesi.',
    hikaye:
        'Kilisenin yapımına 1853\'te karar verildi; Sultan Abdülmecid\'in '
        'fermanı 18 Eylül 1855 tarihlidir. Kiliseyi Kapuçin rahipleri '
        'işletiyor. Bugün Anadolu Apostolik Vikaryası\'nın eş katedrali.',
    kaynak: 'Vikipedi (wikipedia.org), Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-ortodoks-kilisesi',
    ad: 'Mersin Ortodoks Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.793159, 34.624674),
    ozet: 'Halk arasında Arap Kilisesi diye bilinen, ikonalarla dolu kilise.',
    hikaye:
        'Aziz Gabriel ve Aziz Mikail adına bir Rum Ortodoks kilisesidir; '
        'halk arasında Arap Kilisesi diye bilinir. Bugünkü yapı 1949 '
        'tarihlidir. İçi Meryem, İsa, havariler ve azizleri gösteren '
        'ikonalarla dolu; ziyaret için batı yüzündeki zil çalınır.',
    kaynak: 'Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-opera',
    ad: 'Mersin Devlet Opera ve Balesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.793747, 34.62493),
    ozet: '1946\'da Halkevi olarak açılan binada opera ve bale sahnesi.',
    hikaye:
        'Bina 1946\'da Halkevi olarak açıldı, sonra kültür merkezi oldu. '
        'Bugün 638 kişilik salonunda Mersin Devlet Opera ve Balesi '
        'sahneleniyor; Mersin Uluslararası Müzik Festivali\'nin de '
        'mekânlarından.',
    kaynak: 'Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
];

/// İstanbul'un Silivri'den Moda'ya uzanan hattı: Tarihi Yarımada dışında
/// yalnız öne çıkan tarihî ve kültürel yerler (18 Aralık 2026).
final List<Mekan> istanbulHattiMekanlari = [
  Mekan(
    id: 'silivri-piri-mehmed-pasa-camii',
    ad: 'Piri Mehmed Paşa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.07345, 28.24565),
    ozet:
        'Silivri\'nin ortasında, sadrazam Piri Mehmed Paşa\'nın 1530-31\'de '
        'yaptırdığı cami.',
    hikaye:
        'Kapısının üstündeki kitabeye göre cami 1530-31\'de yapıldı; '
        'yaptıran, 1518-1523 arasında sadrazamlık yapan Piri Mehmed '
        'Paşa\'dır. Külliyenin imaret, han, mektep ve medresesinden bugün '
        'yalnız cami kaldı. Kıble yanındaki duvarlı haziresinde Piri Mehmed '
        'Paşa\'nın mermer lahdi bulunur; cami 2016\'da onarılıp yeniden '
        'ibadete açıldı.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'silivri-kalepark',
    ad: 'Silivri Kalesi ve Kalepark',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.06944, 28.24833),
    ozet:
        'Denize bakan tepedeki kalenin içinde, taş eserlerle dolu bir açık '
        'hava müzesi.',
    hikaye:
        'Kale 3. yüzyıla tarihlenir; ayakta kalan kalıntıların çoğu 9. ve '
        '12. yüzyıldan. İçindeki Kalepark 30 Ağustos 2020\'de açıldı. Burada '
        'Silivri ve çevresinde bulunan Roma, Bizans ve Osmanlı '
        'dönemlerinden yaklaşık 150 taş eser sergileniyor.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'buyukcekmece-koprusu',
    ad: 'Kanuni Sultan Süleyman Köprüsü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.021971718, 28.571452779),
    ozet:
        'Mimar Sinan\'ın Büyükçekmece Gölü\'nün ağzına kurduğu 636 metrelik '
        'taş köprü.',
    hikaye:
        'Köprünün yapımı 1566\'da başladı, 1567\'de açıldı; mimarı Mimar '
        'Sinan\'dır. Evliya Çelebi, yapıma Kanuni Sultan Süleyman zamanında '
        'başlandığını, bitirmenin II. Selim\'e kaldığını yazar. Üç adacıkla '
        'dört bölüme ayrılan köprü 28 gözlü ve 636 metre uzunluğundadır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyon sürüyor.',
  ),
  Mekan(
    id: 'buyukcekmece-sokullu-camii',
    ad: 'Sokullu Mehmed Paşa Camii (Büyükçekmece)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0221252, 28.5761757),
    ozet:
        'Köprünün doğu ucunda, tek taştan oyulmuş minaresiyle Sinan\'ın '
        'küçük camii.',
    hikaye:
        'Sadrazam Sokullu Mehmed Paşa\'nın Mimar Sinan\'a yaptırdığı cami '
        '1567\'de tamamlandı. Bugün harabe hâlindedir; minaresi, bir kapısı '
        've alçak bir duvarı kalmıştır. Minaresinin tek taştan oyulmuş '
        'olması Türkiye\'de eşi olmayan bir özelliktir.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kucukcekmece-koprusu',
    ad: 'Küçükçekmece Köprüsü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.98889, 28.77222),
    ozet:
        'Mimar Sinan\'ın 1560\'ta tamamladığı, Bizans köprülerinin yerindeki '
        'taş köprü.',
    hikaye:
        'Bu noktada Justinianos\'un 558\'de, I. Basileios\'un 9. yüzyılda '
        'yaptırdığı köprüler vardı. Bugünkü köprüyü Kanuni döneminde Mimar '
        'Sinan yaptı ve 1560\'ta tamamladı. 2008\'de biten onarımda köprünün '
        'sanıldığı gibi 12 değil 13 gözlü olduğu anlaşıldı.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'florya-ataturk-deniz-kosku',
    ad: 'Florya Atatürk Deniz Köşkü',
    tur: MekanTuru.muze,
    konum: LatLng(40.972592, 28.782644),
    ozet: 'Atatürk\'ün denizin üstüne kurulmuş yazlık köşkü.',
    hikaye:
        'Atatürk\'ün yazlık dinlenme yeri olarak kullandığı köşk bugün '
        'müzedir. Bakırköy kıyısında, Marmaray\'ın Florya durağına yakındır.',
    kaynak: 'Wanderlog (wanderlog.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Haritalarda geçici olarak kapalı görünüyor; nedeni açıklanmamış.',
  ),
  Mekan(
    id: 'yedikule-hisari',
    ad: 'Yedikule Hisarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9935646, 28.9237576),
    ozet:
        'Altınkapı\'nın kulelerini içine alan, önce hazine sonra zindan olan '
        'hisar.',
    hikaye:
        'Fatih Sultan Mehmed hisarı 1458\'de yaptırdı; Theodosius\'ların '
        'Altınkapı kulelerine üç kule ekleyip bölümü kapattı. Önce devlet '
        'hazinesi oldu; hazine 16. yüzyılda Topkapı Sarayı\'na taşınınca '
        'ünlü tutsakların zindanına dönüştü. II. Osman 1622\'de burada '
        'hapsedilip öldürüldü; hisar 1895\'te müze oldu.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyon sürüyor.',
  ),
  Mekan(
    id: 'haydarpasa-gari',
    ad: 'Haydarpaşa Garı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.996138, 29.018611),
    ozet: 'Anadolu demiryolunun İstanbul\'daki başı, denizin kıyısında.',
    hikaye:
        'İstanbul\'un iki ana tren garından biridir ve Anadolu\'ya giden '
        'hatların başlangıcıdır. 2018\'de Marmaray çalışmaları sırasında '
        'peronlarda başlayan kurtarma kazılarında MÖ 5. yüzyıldan '
        'Cumhuriyet dönemine kadar buluntular çıktı; bunların arasında '
        'Khalkedon sikkeleri ve erken Bizans dönemi bir kilise var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Restorasyon sürüyor.',
  ),
  Mekan(
    id: 'sureyya-operasi',
    ad: 'Süreyya Operası',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.98805, 29.02864),
    ozet:
        'Anadolu yakasının ilk opera binası; seksen yıla yakın sinema '
        'olarak çalıştı.',
    hikaye:
        'Süreyya Paşa 1924\'te yaptırmaya başladı, mimarı Kegham '
        'Kavafyan\'dır; bina 6 Mart 1927\'de Süreyya Opereti adıyla açıldı. '
        'Sahnesi eksik kaldığı için operet hiç sahnelenmedi ve 1930\'da '
        'sinemaya dönüştü. Kadıköy Belediyesi\'nin onarımından sonra 14 '
        'Aralık 2007\'de opera binası olarak yeniden açıldı.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'moda-iskelesi',
    ad: 'Tarihî Moda İskelesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.979, 29.025113),
    ozet:
        'Vedat Tek\'in 1916-17\'de çizdiği, bugün kütüphane ve kafe olan '
        'iskele.',
    hikaye:
        'İskele binası 1916-1917\'de neoklasik üslupta yapıldı, mimarı Vedat '
        'Tek\'tir. Zamanla iskele, lokanta ve gazino olarak kullanıldı. '
        'İstanbul Büyükşehir Belediyesi onardı ve 19 Ağustos 2022\'de kitap '
        'kafe ve kütüphane olarak açtı.',
    kaynak:
        'İBB Atatürk Kitaplığı (ataturkkitapligi.ibb.gov.tr); konum Wanderlog',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
];

/// Haritada görünen bütün pilot yerleri.
final List<Mekan> pilotMekanlar = [
  ...ornekMekanlar,
  ...gaziantepEkleri,
  ...tarihiYarimadaMekanlari,
  ...mersinMekanlari,
  ...istanbulHattiMekanlari,
];

/// Kriterden 6-7 alıp henüz karar verilmemiş yerler; haritaya girmez.
class ElleBakilacak {
  const ElleBakilacak({
    required this.id,
    required this.ad,
    required this.konum,
    required this.neden,
  });

  final String id;
  final String ad;
  final LatLng konum;
  final String neden;
}

const List<ElleBakilacak> elleBakilacaklar = [];
