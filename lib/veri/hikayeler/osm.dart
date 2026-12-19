import '../../model/uzun_hikaye.dart';

/// OpenStreetMap yerlerinin uzun hikâyeleri. Her hikâye yalnız altındaki kaynaklara
/// dayanır; efsane ve rivayetler metinde açıkça ayrılır.
const Map<String, UzunHikaye> osmHikayeleri = {
  'osm-w23236783': UzunHikaye(
    metin:
        'Beyoğlu\'nun tepesinde, sivri külahıyla İstanbul\'un siluetinin vazgeçilmez parçası olan taş bir kule yükseliyor. Galata Kulesi yaklaşık yedi yüz yıldır şehri seyrediyor.\n\n'
        'Hikâye Cenevizlilerle başlar. Bizans\'la müttefik olan Cenevizliler 1267\'de Haliç\'in kuzeyindeki Galata\'da Pera adında bir koloni kurdu. Bizans\'ın verdiği izinlerle sınırlarını yavaş yavaş genişlettiler. 1335-1349 arasında ise izinlerin dışına çıkıp kuzeydoğudaki tepeye doğru surlar ördüler ve bu kuleyi diktiler. Tepesindeki haç yüzünden kuleye o zaman "Kutsal Haç Kulesi" deniyordu. Bu izinsiz genişleme iki devlet arasında savaşa yol açtı; ertesi yıl imzalanan antlaşmayla tepe Cenevizlilere bırakıldı.\n\n'
        '29 Mayıs 1453\'te İstanbul Osmanlılara geçince Galata\'daki Cenevizliler direnmeden koloniyi teslim etti. Surlarda bazı yıkımlar yapıldıysa da Fatih Sultan Mehmed\'in fermanıyla kuledeki yıkım durduruldu ve hasarlı kısımlar yeniden yapıldı.\n\n'
        'Kulenin sonraki hayatı şaşırtıcı derecede çeşitli. 16. yüzyılda, Kasımpaşa tersanelerinde çalışan Hristiyan savaş esirlerinin barınağı ve zindanı oldu. Evliya Çelebi, kendi zamanında kulenin tersanenin levazım ambarı olarak kullanıldığını yazar. Ünlü gökbilimci Takiyüddin de gözlemevini kurmadan önce burada bazı çalışmalar yaptı. 18. yüzyıldan itibaren kule bir yangın gözetleme kulesi oldu; bekçiler buradan şehirde çıkan yangınları izleyip haber veriyordu.\n\n'
        'Kule yangınlardan da nasibini aldı. 1794 yangınından sonra boyu kısaltıldı ve üst katı kahvehaneye dönüştürüldü. 1831 yangınından sonra biçimi yeniden değişti. 1875\'te bir fırtına çatısını devirdi. Bugünkü sivri külah, 1965-1967 restorasyonunda, 19. yüzyıldaki biçimine benzetilerek yeniden yapıldı.\n\n'
        'Kule çatısının ucuna kadar 62,59 metre yüksekliğinde ve 11 katlı. 2013\'te UNESCO Dünya Mirası Geçici Listesi\'ne alındı, 2020\'den beri müze ve sergi mekânı olarak hizmet veriyor. Üst kattaki balkona çıkın ve dört bir yana bakın: Haliç, Tarihi Yarımada, Boğaz ve Marmara aynı anda gözünüzün önünde. Yangın bekçileri de şehri tam buradan izliyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Galata Kulesi',
        'https://tr.wikipedia.org/wiki/Galata_Kulesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Galata Tower',
        'https://en.wikipedia.org/wiki/Galata_Tower',
      ),
    ],
  ),
  'osm-w165718178': UzunHikaye(
    metin:
        'Galata Kulesi\'nden Tünel\'e inen Galip Dede Caddesi\'nde, ahşap kapısının ardında sakin bir avlu açılıyor. Burası İstanbul\'un ilk mevlevihanesi: Galata Mevlevihanesi, bir başka adıyla Kulekapı Mevlevihanesi.\n\n'
        'Burada önce ağaçlarla kaplı bir arazi ve Bizans döneminden kalma Aziz Theodore Manastırı vardı. II. Bayezid döneminde bostancıbaşı ve beylerbeyi olan İskender Paşa\'ya verilen bu arazide bir av çiftliği kuruldu. Afyonkarahisar Mevlevihanesi\'nin şeyhi Semâî Mehmed Dede burada bir dergâh kurmak isteyince, İskender Paşa 1491\'de mevlevihanenin yapımını başlattı. Evliya Çelebi\'ye göre paşa burada yüz derviş odası ve çevreye hâkim manzaralı bir avlu yaptırmıştı.\n\n'
        'Mevlevihanenin hayatı inişli çıkışlı geçti. Bir dönem ihmal edildi ve Halvetî tarikatının eline geçerek zaviye ve derslik olarak kullanıldı. 1608\'de Konya\'dan gelen Abdî Dede ile yeniden mevlevihane oldu. Yüzyıllar içinde yapılan onarım ve eklerle bir külliyeye dönüştü.\n\n'
        'Mevlevihanenin avlusunda Şeyh Galib\'in türbesi var. Avluda ayrıca Halet Efendi\'nin kütüphanesi, sebili ve türbesi, bir çeşme, bir sarnıç, Adile Sultan\'ın şadırvanı ve "hâmûşân" denen mezarlık bulunuyor. Hâmûşân, "susanlar" demek; Mevleviler mezarlığa böyle derdi.\n\n'
        '25 Ekim 1925\'te çıkarılan kanunla tekke ve zaviyeler kapatıldı ve mevlevihanenin faaliyeti sona erdi. Ana yapı bir süre ilkokul ve lojman olarak kullanıldı. 27 Aralık 1975\'te Divan Edebiyatı Müzesi adıyla ziyarete açıldı. 2007\'de başlayan son restorasyondan sonra 21 Kasım 2011\'de Galata Mevlevihanesi Müzesi adını aldı.\n\n'
        'Bugün müzede Mevlevi müzik aletleri ve eşyaları sergileniyor. Semahanede her pazar bir sema gösterisi yapılıyor; Aralık ayında Mevlana\'nın vefat yıldönümü için Şeb-i Arûs törenleri düzenleniyor. Semahanenin ahşap zeminine bakın: beş yüz yıla yakın süredir dervişler burada dönüyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Galata Mevlevihanesi',
        'https://tr.wikipedia.org/wiki/Galata_Mevlevihanesi',
      ),
    ],
  ),
  'osm-w1153966162': UzunHikaye(
    metin:
        'Sultanahmet\'te, Arasta Çarşısı\'nın dükkânlarının arasında, ayağınızın altında bin beş yüz yıllık bir resim uzanıyor. Büyük Saray Mozaikleri Müzesi, Bizans imparatorlarının sarayından kalan en büyük hazinelerden birini koruyor.\n\n'
        'Burası bir zamanlar Konstantinopolis\'in Büyük Sarayı\'nın bir parçasıydı. Sarayın içinde ortası açık, etrafı sütunlu büyük bir avlu, yani bir peristil vardı. Avlu yaklaşık 66\'ya 55 metre ölçüsündeydi ve çevresindeki salonlar 9 metre yüksekliğinde Korint başlıklı sütunlarla çevriliydi. Avlunun zemini baştan sona mozaikle kaplandı.\n\n'
        'Mozaiği 1930\'larda İskoçya\'daki St Andrews Üniversitesi\'nden arkeologlar buldu. Mozaiğin ne zaman yapıldığı uzun süre tartışıldı. Mozaiğin altındaki yalıtım tabakasından çıkan seramik parçaları, bu arada Necef Çölü\'ndeki üzüm bağlarından şarap taşıyan "Gazze amforaları"nın kırıkları, tartışmayı çözdü: mozaik büyük olasılıkla 6. yüzyılın ilk yarısında, I. Justinianus zamanında yapıldı. Bazı yeni araştırmalar ise biraz daha geç, Herakleios dönemini öneriyor.\n\n'
        'Yapımı inanılmaz bir sabır işi. Mozaik, 5 milimetrelik renkli küplerle yapıldı: kireçtaşı, mermer, renkli cam, pişmiş toprak ve yer yer kıymetli taşlar. Bir metrekare için yaklaşık 40.000 küp gerekiyordu. Bütün mozaikte 75-80 milyon küp kullanıldığı hesaplanıyor.\n\n'
        'Mozaikte hiç yazı yok; o dönemin insanları sahneleri açıklamasız anlıyordu. 1.872 metrekarelik alanda 90 farklı temada 150 insan ve hayvan figürü var. Atlı avcılar kaplan ve aslan avlıyor; kartal yılanla, fil aslanla dövüşüyor. Çobanlar koyun güdüyor, köylüler keçi sağıyor, çocuklar deveye biniyor ve çember çeviriyor. Aralarında masallardan çıkmış düşsel yaratıklar, griffonlar da dolaşıyor.\n\n'
        'Müze 1953\'te açıldı; 1983-1997 arasında Avusturya Bilimler Akademisi ile birlikte kapsamlı bir koruma çalışması yapıldı. Müze Temmuz 2023\'te yeniden restorasyon için kapatıldı. Açık olduğunda mozaiklerin önünde yavaşça yürüyün ve çember çeviren çocukları arayın: bin beş yüz yıl önceki bir oyun, taşlarda donmuş hâlde duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Saray Mozaikleri Müzesi',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_Saray_Mozaikleri_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Great Palace Mosaic Museum',
        'https://en.wikipedia.org/wiki/Great_Palace_Mosaic_Museum',
      ),
    ],
  ),
  'osm-w24826707': UzunHikaye(
    metin:
        'Boğaz\'ın Avrupa kıyısında, Kabataş\'tan Beşiktaş\'a 600 metre boyunca uzanan beyaz bir cephe var. Dolmabahçe Sarayı, Osmanlı\'nın son büyük sarayı ve Cumhuriyet\'in de en acı gününün tanığı.\n\n'
        'Sarayın adı yerinin hikâyesini anlatır. Burası dört yüz yıl önce Osmanlı kaptan-ı deryasının gemilerinin demirlediği büyük bir koydu. Koy zamanla bataklığa dönüştü ve 17. yüzyılda doldurulmaya başlandı. Doldurulan bu yere padişahların dinlenmesi için bir has bahçe kuruldu; "Dolmabahçe" adı buradan gelir.\n\n'
        'Sultan Abdülmecid, yüzyıllardır kullanılan Topkapı Sarayı\'nı Avrupa saraylarının yanında eski ve konforsuz buluyordu. Batı müziğini ve Batı yaşamını seven, Fransızca bilen padişah, Avrupai bir saray yaptırmaya karar verdi. Rivayete göre "Kötülük ve çirkinlikler burada yasaktır, burada sadece güzel olan şeyler bulunsun" dedi. Sarayı Ermeni mimar ailesi Balyanlardan Garabet Balyan ve oğlu Nigoğos Balyan tasarladı. Yapım 1843\'te başladı; açılışı 1856\'da, Paris Antlaşması\'ndan sonra yapıldı. İnşaatın maliyeti o dönemde yıllık vergi gelirinin yaklaşık dörtte biri kadardı ve kâğıt para basılarak ve dış borçla karşılandı.\n\n'
        'Sarayda 285 oda ve 43 salon var; temelleri kestane ağacı kütüklerinin üstüne oturuyor. Ortadaki büyük tören salonu, 56 sütunuyla ve 750 ışıkla aydınlanan, İngiliz yapımı 4,5 tonluk kristal avizesiyle ünlü. Sultan II. Abdülhamid sarayı pek sevmedi, Yıldız Sarayı\'nda yaşamayı seçti; Dolmabahçe onun döneminde yalnızca bayram törenlerinde kullanıldı.\n\n'
        'Saltanat kaldırıldıktan sonra son halife Abdülmecid Efendi burada yaşadı ve 1924\'te hilafetle birlikte sarayı terk etti. Atatürk sarayı yaz aylarında cumhurbaşkanlığı konutu olarak kullandı; İran Şahı, Irak ve Ürdün kralları ve İngiltere Kralı VIII. Edward\'ı burada ağırladı. 1932\'de Birinci Türk Tarih Kongresi de burada toplandı. Atatürk tedavisinin son günlerini bu sarayda geçirdi ve 10 Kasım 1938\'de burada hayata gözlerini yumdu.\n\n'
        'Sarayı gezerken o büyük avizenin altında bir an durun. Bu sarayın bütün ihtişamı içinde, bir ulusun en çok hatırladığı gün 10 Kasım 1938.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Dolmabahçe Sarayı',
        'https://tr.wikipedia.org/wiki/Dolmabah%C3%A7e_Saray%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Dolmabahçe Palace',
        'https://en.wikipedia.org/wiki/Dolmabah%C3%A7e_Palace',
      ),
    ],
  ),
  'osm-w1209843521': UzunHikaye(
    metin:
        'Beylerbeyi Sarayı\'nın teraslı bahçelerinin dördüncüsünde, mermer kaplı küçük, tek katlı bir köşk var. Mermer Köşk, bir başka adıyla Serdâb Köşkü, sıcak yaz günlerinde serinlemek için yapıldı. "Serdâb" zaten serin yer, serin su anlamına gelir.\n\n'
        'Köşkün hikâyesinin en ilginç yanı, hayatta kalmış olması. Sultan II. Mahmud\'un emriyle 1829\'da başlanıp 1832\'de tamamlanan ilk Beylerbeyi Sarayı ahşaptı; köşk onunla birlikte yapıldı. 1861-1863 arasında bu ahşap saray yıkıldı ve yerine bugünkü kâgir saray yapıldı. Eski sarayın bütün yapıları arasında yıkılmadan kalan tek yapı bu köşktü.\n\n'
        'İçeri girince sizi bir mermer havuz karşılıyor. Salonun ortasında, merkezinde fıskiyesi olan bir havuz, iki duvarında da birer selsebil var. Selsebil, suyun mermer basamaklardan şırıl şırıl akarak süzüldüğü bir çeşmedir; hem göze hem kulağa serinlik verir. Salonun iki yanında simetrik birer oda bulunuyor. Tavanlardaki ince çıtalarla oluşturulmuş çerçevelerin içinde kalem işi süslemeler ve resimler var.\n\n'
        'Gezgin yazar Julia Pardoe köşkü "açık hava hamamı" diye anlatmış ve onun "bir oyuncak gibi durduğunu" söylemiş. Sultan Abdülaziz zamanında terasın çevresine korkuluklar eklendi.\n\n'
        'Cumhuriyet\'ten sonra köşk sarayla birlikte Millî Saraylar\'a bağlandı. Uzun süre kapalı kaldı; ancak 5 Temmuz 1985\'te sarayla birlikte ziyarete açıldı. 2008-2011 arasında restore edildi.\n\n'
        'Köşkün içinde havuzun başında durun ve selsebillerden akan suyu dinleyin. Klimanın olmadığı bir çağda, Boğaz\'ın sıcak yaz öğleden sonralarında serinliğin sırrı buydu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mermer Köşk',
        'https://tr.wikipedia.org/wiki/Mermer_K%C3%B6%C5%9Fk',
      ),
      HikayeKaynagi(
        'Wikipedia: Marble Pavilion',
        'https://en.wikipedia.org/wiki/Marble_Pavilion',
      ),
    ],
  ),
  'osm-w1209845848': UzunHikaye(
    metin:
        'Beylerbeyi Sarayı\'nın bahçelerinde, Mağrip üslubunda süslenmiş taş bir yapı var. Adı köşk ama asıl işi başka: Ahır Köşkü, padişahın ahırıydı. Kayıtlarda Has Ahır ya da Istabl-ı Âmire diye de geçer.\n\n'
        'Yapının ne zaman yapıldığı kesin bilinmiyor. Sarayın deniz köşklerine benzediği için, Sarkis Balyan\'ın tasarladığı ve 1864\'te tamamlanan yeni Beylerbeyi Sarayı ile birlikte yapıldığı düşünülüyor. Burası padişahın ahırıydı ve ahırdan sorumlu imrahor da burada kalıyordu.\n\n'
        'Yapı iki bölümden oluşuyor. Bir köşk gibi düzenlenmiş giriş bölümünün tavanında, çıtalarla oluşturulmuş geometrik çerçeveler içinde kalem işi süslemeler ve resimler var. Arkasındaki uzun ahırda hayvanlar için yirmi bölme ayrılmış. Ahırın yaklaşık 138 metrekaresi at, 140 metrekaresi inek ahırıydı. Karşısında bir kuşluk ve bir tavukluk da vardı. Yani saray, kendi hayvanlarını kendi bahçesinde besleyen küçük bir çiftlik gibiydi.\n\n'
        'Saray kullanılmadığı zamanlarda ahır, Beylerbeyi Hastanesi\'nin deposu oldu. 1904\'te çatısı, bölmeleri, kapı ve pencereleri onarıldı. Cumhuriyet\'ten sonra sarayla birlikte Millî Saraylar\'a bağlandı. 1950\'lerde arkadaki ahır mutfağı ve samanlık, saray muhafızları için yatakhaneye çevrildi. Ahır Köşkü 5 Temmuz 1985\'te sarayla birlikte ziyarete açıldı; en kapsamlı restorasyonu 2010-2018 arasında yapıldı.\n\n'
        'Giriş bölümünde durup başınızı kaldırın. Bir ahırın kapısına bu kadar özenli bir tavan yapılması, saray atlarının ne kadar değerli olduğunu anlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahır Köşkü',
        'https://tr.wikipedia.org/wiki/Ah%C4%B1r_K%C3%B6%C5%9Fk%C3%BC',
      ),
    ],
  ),
  'osm-w329095050': UzunHikaye(
    metin:
        'Fatih\'te, Vatan Caddesi\'nin kenarında, tuğla ve taştan duvarlarıyla eski olduğu hemen anlaşılan bir cami duruyor. Fenari İsa Camii, aslında yan yana duran iki Bizans kilisesi. Bizans döneminde bu yere Lips Manastırı deniyordu.\n\n'
        'Hikâye 908\'de başlar. Bizanslı amiral Konstantinos Lips, İmparator VI. Leon\'un huzurunda Meryem Ana\'ya adanmış bir kadınlar manastırı kurdu. Manastır, Bayrampaşa Deresi\'nin aktığı vadide, o zamanlar Merdosangaris denen bir yerdeydi. Kurallarını anlatan belgeye göre manastırda 50 rahibe yaşıyordu ve 15 yataklı bir hastanesi vardı. Bu hâliyle şehrin en büyük kurumlarından biriydi. Kilise, 6. yüzyıldan kalma başka bir kilisenin kalıntıları üzerine yapıldı ve yapımında eski bir Roma mezarlığının mezar taşları kullanıldı. Bu ilk kilise "Kuzey Kilise" diye bilinir; Konstantinopolis\'te dört destekli haç planını kullanan ilk kiliselerden biridir.\n\n'
        'Dördüncü Haçlı Seferi\'nden sonra Bizans yeniden toparlanırken, 1286-1304 arasında İmparatoriçe Theodora Palaiologina, ilk kilisenin güneyine Vaftizci Yahya\'ya adanmış ikinci bir kilise yaptırdı. Bu "Güney Kilise", Palaiologos hanedanının mezar yeri oldu. Theodora, oğlu Konstantinos, İmparator II. Andronikos ve eşi İmparatoriçe İrini burada gömüldü. 15. yüzyılda İmparator VIII. İoannis\'in eşi Moskovalı Anna da, halk arasında veba paniği yaratmasın diye öldüğü gece burada toprağa verildi.\n\n'
        'Fetihten sonra, 1497-1498\'de, II. Bayezid döneminde, Molla Fenari\'nin yeğeni, Rumeli kazaskeri Fenarizade Alaaddin Ali Efendi yapının güney kilisesini mescide çevirdi. Güneydoğu köşesine bir minare eklendi, yarım kubbelerden biri mihrap oldu. Caminin adındaki "İsa" ise burada görev yapmış İsa Efendi\'den geliyor.\n\n'
        '1929\'daki kazılarda burada 22 lahit bulundu. Yapı 1950\'ler ve 60\'larda Amerika Bizans Enstitüsü tarafından kapsamlı bir şekilde restore edildi ve o günden beri yeniden cami olarak kullanılıyor. Dış duvarlara yakından bakın: taş ve tuğla sıraları, bin yüz yıl önce bir amiralin kurduğu manastırın izlerini taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fenari İsa Camii',
        'https://tr.wikipedia.org/wiki/Fenari_%C4%B0sa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Fenari Isa Mosque',
        'https://en.wikipedia.org/wiki/Fenari_Isa_Mosque',
      ),
    ],
  ),
};
