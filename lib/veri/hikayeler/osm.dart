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
  'osm-w1463718217': UzunHikaye(
    metin:
        'Şişli\'deki Abide-i Hürriyet\'in arkasında, 1908 devriminin kahramanlarından birinin mezarı var: Ohrili Eyüp Sabri, soyadı kanunundan sonraki adıyla Eyüp Sabri Akgöl. "Akgöl" soyadının kelime anlamı "beyaz göl".\n\n'
        'Eyüp Sabri 1876\'da Ohri\'de, bugünkü Kuzey Makedonya\'da doğdu. Arnavut asıllıydı; ana dili Arnavutça\'nın yanında Türkçe de konuşuyordu. 1894\'te Harp Okulu\'nu bitirdi ve Balkanlar\'daki çete savaşlarına katıldı. Enver Bey onu İttihat ve Terakki hareketine kazandırdı.\n\n'
        'Temmuz 1908\'de Resneli Niyazi Bey, Sultan II. Abdülhamid\'in yönetimine karşı çıkıp adamlarıyla dağa çıktı ve 1876 anayasasının yeniden yürürlüğe konmasını istedi. Onun örneğiyle Eyüp Sabri de Ohri\'de, Enver Bey de Tikveş\'te dağa çıktı. 23 Temmuz 1908\'de Eyüp Sabri, Niyazi Bey\'in birlikleriyle birlikte Manastır\'daki karargâhı basıp Müşir Tatar Osman Paşa\'yı kaçırdı ve Ohri\'ye götürdü. Ertesi gün padişah anayasayı yeniden yürürlüğe koydu ve II. Meşrutiyet ilan edildi. Eyüp Sabri, Niyazi ve Enver ile birlikte halk arasında "Hürriyet Kahramanı" olarak anıldı.\n\n'
        '1909\'da 31 Mart Olayı\'nı bastırmak için İstanbul\'a gelen Hareket Ordusu\'nda yer aldı. 1910\'da ordudan istifa etti. 1914\'te görevle gönderildiği Rumeli\'de Fransızlar tarafından tutuklanıp Malta\'ya götürüldü. Dönünce Eskişehir\'e yerleşti ve Birinci TBMM\'ye Eskişehir milletvekili olarak girdi. Çocuk Esirgeme Kurumu\'nun kurucuları arasında yer aldı. 1926\'da İzmir Suikastı davasında yargılandı ama suçsuz bulundu. 1935-1950 arasında Çorum ve Erzurum milletvekili olarak yeniden Meclis\'te bulundu.\n\n'
        'Anılarını "Bir Esirin Hatıraları" adıyla yayımladı. "Gaziantep\'te İngiliz Tecavüzünün Başlangıcı" başlıklı bir kitabı da var. 16 Ağustos 1950\'de İstanbul\'da öldü ve Abide-i Hürriyet\'in arkasında, Atıf Kamçıl\'ın mezarının yanına gömüldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Eyüp Sabri Akgöl',
        'https://tr.wikipedia.org/wiki/Ey%C3%BCp_Sabri_Akg%C3%B6l',
      ),
      HikayeKaynagi(
        'Wikipedia: Eyüp Sabri Akgöl',
        'https://en.wikipedia.org/wiki/Ey%C3%BCp_Sabri_Akg%C3%B6l',
      ),
    ],
  ),
  'osm-w309046224': UzunHikaye(
    metin:
        'Balat\'ta, Ayvansaray\'daki Kamış Sokağı\'nda, İstanbul\'un ayazması olan nadir Ermeni kiliselerinden biri duruyor: Surp Hıreşdagabed, yani Kutsal Başmelek Kilisesi.\n\n'
        'Kilisenin ayazması olmasının sebebi geçmişinde saklı. Bu yerde 9. yüzyıldan kalma, Ayia Strati adında bir Rum kilisesi vardı. Ayazma geleneği Ortodoks Rumlara ait olduğu için ayazmalar yalnızca Rum geçmişi olan Ermeni kiliselerinde görülür. Rum kilisesi 17. yüzyılın başında terk edilince Ermeni cemaati onu kullanmak için başvurdu ve 1627\'de Sultan IV. Murad\'ın fermanıyla kilise Ermenilere verildi.\n\n'
        'Kilise defalarca yandı ve yeniden yapıldı. 1628\'de onarılıp ibadete açıldı. 1692\'deki yangında büyük hasar gördü. 1729\'daki büyük Balat yangınında tamamen yandı ve 1730\'da ahşap olarak yeniden yapıldı. Zamanla eskiyince 1831\'de II. Mahmud\'un fermanıyla beşinci kez, bu sefer taştan inşa edilmeye başlandı ve 1835\'te açıldı. 2005 ve 2012\'de kapsamlı restorasyonlar gördü.\n\n'
        'Kilisenin en ilginç yeri bodrumdaki Surp Ardem Ayazması. 1830\'lardaki inşaatın temel kazısında, 362\'de ölen Antakyalı Aziz Artemios\'un kemikleri bulundu ve kilisenin bodrumuna gömüldü. 2006\'daki ayazma restorasyonunda Aziz Artemios ve Azize Peprone\'nin kemiklerine yeniden ulaşıldı; bugün cam bir mahfazada sergileniyor. Ayazmada bir de antik bir mezar taşı var: Helenistik-Roma döneminden, genç bir kadınla iki küçük çocuğu gösteren bir stel. Bir çalışmaya göre figürler Meryem Ana\'ya benzediği için bu taş bir ikona gibi kullanılmış olabilir.\n\n'
        'Ayazmaya inen koridorun kapısına da bakın. Demir kabartmalı dört panelden oluşan bu kapının üç panelinde İsa\'nın tapınaktaki satıcıları kovması, dördüncüsünde ise Aziz Yorgi\'nin ejderhayı öldürüp prensesi kurtarması anlatılıyor; altında Almanca bir yazı var.\n\n'
        'Ana sunakta Meryem Ana ve İsa tablosu duruyor. Apsisin kemerinde Ermenice "Adiller sonsuza dek yaşayacak" yazıyor. Kilisenin karşısında, bugün terk edilmiş eski Balat Khorenyan Ermeni Okulu var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Hıreşdagabed Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_H%C4%B1re%C5%9Fdagabed_Kilisesi',
      ),
    ],
  ),
  'osm-w498861861': UzunHikaye(
    metin:
        'Beşiktaş ile Ortaköy arasında, Boğaz\'ın kıyısında mermer cepheli bir saray uzanıyor. Çırağan Sarayı\'nın adı, Farsça "ışıklar" anlamına gelen "çerağan" kelimesinden geliyor.\n\n'
        'Bu adın kaynağı Lale Devri\'nin eğlenceleri. 17. yüzyılda burası "Kazancıoğlu Bahçeleri" diye bilinirdi. Sultan III. Ahmed bu araziyi sadrazamı Nevşehirli Damat İbrahim Paşa\'ya hediye etti. İbrahim Paşa burada eşi Fatma Sultan için bir yalı yaptırdı ve "Çırağan Şenlikleri" denen meşaleli şenlikler düzenletti. Alan bu ışıklar yüzünden "Çırağan" diye anılmaya başladı.\n\n'
        '1834\'te II. Mahmud yalıyı yıktırıp yeni bir saray yaptırdı. Abdülmecid 1857\'de onu da yıktırıp Batı tarzında bir saray planladı, ama para sıkıntısı ve ölümü yüzünden iş yarım kaldı. Bugünkü sarayı Sultan Abdülaziz tamamlattı; inşaat 1863\'te başladı; kaynaklar bitiş için 1867 ile 1872 arasında farklı tarihler veriyor. Kaynaklar yapımı Balyan ailesine bağlıyor: İngilizce kaynaklara göre Nigoğos Balyan tasarladı, oğulları Sarkis ve Hagop Balyan yaptı; Türkçe kaynaklar müteahhit olarak Sarkis Balyan ile ortağı Kirkor Narsisyan\'ı anıyor. Saray, Osmanlı padişahlarının atalarının sarayları yerine kendi saraylarını yaptırdığı geleneğin son örneği.\n\n'
        'Sarayın kapıları ünlüydü. Kapılardan biri bin altın değerindeydi. II. Abdülhamid bu kapılardan birini, çok beğenen dostu Alman İmparatoru II. Wilhelm\'e hediye etti. Dünyanın her yerinden mermer, porfir ve sedef getirildi; yalnızca kıyı duvarı için 400.000 Osmanlı lirası harcandı.\n\n'
        'Sarayın talihi ise kötü oldu. Halk arasında, Beşiktaş Mevlevihanesi\'nin yıkılıp arsasının saraya katılmasının uğursuzluk getireceği söylenirdi. 1876\'da tahta çıkan V. Murad yalnızca 93 gün tahtta kaldı; akıl sağlığı gerekçesiyle tahttan indirildi ve 1904\'teki ölümüne kadar Çırağan\'da göz hapsinde yaşadı.\n\n'
        '1909\'da saray Osmanlı Meclis-i Mebusanı\'na verildi. İki ay sonra, 19 Ocak 1910\'da çatıdaki bir kalorifer bacasından çıkan yangınla beş saatte yandı; yalnızca dış duvarları kaldı. Değerli antikalar, II. Abdülhamid\'in özel koleksiyonu ve V. Murad\'ın kütüphanesi kül oldu.\n\n'
        'Harabe uzun yıllar boş kaldı. Bahçesi "Şeref Stadı" adıyla Beşiktaş\'ın futbol sahası oldu. 1987\'de bir Japon şirketi sarayı aldı ve onardı. Bahçesindeki modern otel 1990\'da, onarılan saray 1992\'de açıldı. Bugün lüks bir otelin parçası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çırağan Sarayı',
        'https://tr.wikipedia.org/wiki/%C3%87%C4%B1ra%C4%9Fan_Saray%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Çırağan Palace',
        'https://en.wikipedia.org/wiki/%C3%87%C4%B1ra%C4%9Fan_Palace',
      ),
    ],
  ),
  'osm-w111002508': UzunHikaye(
    metin:
        'Çemberlitaş\'ta, Yeniçeriler Caddesi\'nde, Kapalıçarşı\'nın girişine ve Çemberlitaş sütununa birkaç adım mesafede, fetihten sonraki İstanbul\'un en eski camilerinden biri duruyor: Gazi Atik Ali Paşa Camii.\n\n'
        'Caminin yeri bile tarihli. Burası Bizans döneminde, I. Konstantin\'in diktirdiği sütunun bulunduğu Konstantin Forumu\'nun sınırları içindeydi.\n\n'
        'Camiyi yaptıran Atik Ali Paşa aslen Bosnalıydı. "Hadım", "Eski" ve "Şehit" lakaplarıyla anıldı. İki kez sadrazam oldu ve 1511\'de Şah Kulu İsyanı\'nı bastırırken öldü. Cami 1496\'da başladı, 1497\'de, II. Bayezid döneminde bitti. Caminin özgün bir kitabesi yok; kapının üzerindeki 1896 tarihli kitabenin köşesine sonradan eklenen 1496 sayısı inşa yılı kabul ediliyor.\n\n'
        'Caminin bir sürü adı var: Sedefçiler, Eski Ali Paşa, Çemberlitaş, Dikilitaş, Vezirhanı ve Sandıkçılar Camii.\n\n'
        'Külliye bir zamanlar cami, medrese, imaret, hankah ve kervansaraydan oluşuyordu. Bugün yalnızca camiyle medrese kaldı; medresenin bir kısmı da Divanyolu Caddesi açılırken kesildi. Kervansarayın, elçilerin konakladığı "Elçi Hanı" olduğu düşünülüyor. 1865 Hocapaşa yangınında harap olan han, 1880\'e doğru tamamen ortadan kalktı.\n\n'
        'Cami depremlerle sınandı. 1648 depreminde kubbesi tamamen, minaresi şerefesine kadar yıkıldı. Sonraki depremlerden ve yangınlardan sonra da onarıldı.\n\n'
        'Girişe bakın: beş kubbeli son cemaat yerinin altı sütunundan dördü mermer, ikisi porfir. Kapının önündeki kubbe ötekilerden yüksek ve içi baştan başa kabartma süslemeyle kaplı. Caminin doğu ve batı yanlarındaki hazirelerde, ana yol üzerinde olduğu için birçok tanınmış kişi gömülü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gazi Atik Ali Paşa Camii',
        'https://tr.wikipedia.org/wiki/Gazi_Atik_Ali_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Gazi Atik Ali Pasha Mosque',
        'https://en.wikipedia.org/wiki/Gazi_Atik_Ali_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w228042035': UzunHikaye(
    metin:
        'Topkapı\'da, kara surlarının dibinde, 354 bin metrekarelik bir park uzanıyor. Topkapı Parkı\'nın yeri İstanbul tarihinin en bilinen anlarından biriyle anılıyor: anlatılana göre Fatih Sultan Mehmed 1453\'te şehre, surlarda açılan gedikten burada girdi.\n\n'
        'Bu tarihi alan uzun süre yeşil alan olarak kaldı. 1980\'lerde bölge Trakya ve Avrupa otogarıyla, seyyar satıcıların doldurduğu bir tür bit pazarıyla anılıyordu. Anıtlar Kurulu inşaat izni vermediği için arazi uzun yıllar terk edilmiş ve bakımsız kaldı. Evsizlerin uğrak yeri oldu, ısınmak için yakılan ateşler yangın tehlikesi yarattı; tarihi yapılar ve yandaki mezarlık zarar gördü, bölge halkı buradan geçmeye çekinir oldu.\n\n'
        'İstanbul Büyükşehir Belediyesi araziyi kamulaştırdı. Park 1999\'da yapılmaya başlandı ve birkaç aşamadan sonra 2009\'da açıldı. Eski otogarların yerinde 180 bin metrekarelik ağaçlandırma yapıldı; yeşil alanların arasına havuz ve şelale kuruldu. Parktaki birçok tarihi yapı onarıldı.\n\n'
        'Parkın içinde iki önemli durak var. Birincisi İbrahim Ağa Camii; çevresine Osmanlı mimarisini taklit eden 14 küçük el sanatları dükkânı yapıldı. İkincisi, eski Trakya Otogarı\'nın yerinde, İstanbul\'un fethini üç boyutlu canlandıran Fetih Panoramik Müzesi.\n\n'
        'Park, kara surları, Merkez Efendi Mezarlığı ve Topkapı Mezarlığı arasında kalıyor. Yürüyüş ve koşu yolları, piknik alanları ve bir açık hava tiyatrosu var. Surların yanında yürürken, şehrin fethedildiği yerde, otogarın gürültüsünün yerini ağaçların aldığını düşünün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Topkapı Parkı',
        'https://tr.wikipedia.org/wiki/Topkap%C4%B1_Park%C4%B1',
      ),
    ],
  ),
  'osm-w316903985': UzunHikaye(
    metin:
        'Aksaray\'da, Ordu Caddesi ile Atatürk Bulvarı\'nın kesiştiği kalabalık kavşakta, sokak seviyesinin altında kalmış süslü bir cami duruyor. Pertevniyal Valide Sultan Camii, halk arasında Aksaray Valide Camii, Osmanlı\'nın İstanbul\'da yaptığı son büyük camilerden biri.\n\n'
        'Camiyi Sultan II. Mahmud\'un eşi, Sultan Abdülaziz\'in annesi Pertevniyal Sultan yaptırdı. Temeli Kasım 1869\'da devlet ileri gelenlerinin ve din âlimlerinin katıldığı büyük bir törenle atıldı. Pertevniyal Sultan töreni meydanı gören bir evin penceresinden izledi. Cami 1871\'de bitti. Pertevniyal Sultan 1883\'te öldü ve burada, kendisi için yaptırdığı türbeye gömüldü.\n\n'
        'O dönemde Aksaray, bugünkü gibi bir kavşak değil, bahçeleri ve meyve bahçeleriyle güzelliği dillere düşen bir yerdi; aynı zamanda önemli bir ticaret merkeziydi. Valide Sultan\'ın camisinin burada olmasına bu yüzden önem verildi.\n\n'
        'Caminin mimarisi klasik camilerden çok farklı. Tasarımı büyük olasılıkla Balyan ailesinden Sarkis Bey\'e ait; Türkçe kaynaklar mimar olarak Montani\'yi de anıyor. Yapıda Türk rokokosu, klasik Osmanlı, Fas, Gotik, Rönesans ve Ampir üslupları bir arada. Bazıları bu karışımı fazla gösterişli buldu; ama bu, geç Osmanlı\'da yaygın olan seçmeci anlayışın bir örneği. Türkçe kaynaklar özellikle neogotik süslemelerini vurguluyor.\n\n'
        'İçeriye girince başınızı kaldırın. İç mekânı, altın yaldızla parlatılmış mavinin hâkim olduğu kalem işleri baştan sona süslüyor. Aksaray Meydanı\'na bakan avlu kapısı ise İstanbul camilerinde pek görülmeyen, göz kamaştırıcı bir taş oyma eseri.\n\n'
        'Cami, sonraki yol çalışmalarıyla çevresindeki sokakların altında kaldı. 1956-1959\'daki Aksaray Meydanı düzenlemesinde sebil gibi bazı parçaları kaldırıldı ya da yeri değiştirildi. Kütüphanesi Süleymaniye Kütüphanesi\'ne taşındı. Yanındaki Pertevniyal Lisesi de 1872\'de yine Pertevniyal Sultan\'ın emriyle yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Pertevniyal Valide Sultan Camii',
        'https://tr.wikipedia.org/wiki/Pertevniyal_Valide_Sultan_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Pertevniyal Valide Sultan Mosque',
        'https://en.wikipedia.org/wiki/Pertevniyal_Valide_Sultan_Mosque',
      ),
    ],
  ),
  'osm-w112659195': UzunHikaye(
    metin:
        'Eminönü ile Kapalıçarşı arasında, Tahtakale\'de, Rüstem Paşa Camii\'nin yanında kubbeli bir yapının içine girebilirsiniz. Bugün dükkânlarla dolu olan bu yapı, İstanbul\'un ayakta kalan en eski hamamlarından biri: Tahtakale Hamamı.\n\n'
        'Hamamın yaşını gösteren belge Fatih Camii\'nin 1470-1471 tarihli vakfiyesi. Hamam orada geçtiğine göre 1453 ile 1471 arasında yapıldı. Tarihçi Doğan Kuban, hamamın Fatih\'in fetihten hemen sonra yakında yaptırdığı Eski Saray\'la aynı zamanda yapıldığını düşünüyor. Bu doğruysa Tahtakale Hamamı şehrin ayakta kalan en eski hamamı. Fatih döneminden kalan belgeli diğer hamamlar, 1466\'daki Mahmut Paşa Hamamı ile 1475 civarındaki Gedik Ahmet Paşa Hamamı.\n\n'
        'Hamam büyük olasılıkla 1900\'lerin başına kadar yıkanma yeri olarak kullanıldı. 1894 depreminde ve 1911\'deki büyük yangında zarar görmüş olabilir. Sonra yapının kaderi değişti: soğuk hava deposu ve peynir deposu oldu. Bu kullanım yapıya büyük zarar verdi. İç kısmın büyük bölümü yıkıldı, yerine beton katlar yapıldı; eski erkekler hamamının bir kısmıyla kadınlar hamamının soğukluğu dışında pek bir şey kalmadı.\n\n'
        '1980\'lerde sahibi yapıyı onarmaya karar verdi. 1988\'de ya da 1989\'da başlayan restorasyon 1992\'ye kadar sürdü. Beton yapılar kaldırıldı ve hamamın özgün planı yeniden ortaya çıkarıldı. Yapının ayakta kalabilmesi için bir alışveriş merkezine dönüştürülmesine karar verildi. Kesin bilgi olmadan yeniden yapılamayacak kısımlar tahminle tamamlanmadı; ayakta kalan parçalar korundu.\n\n'
        'En büyük kubbenin altına bakın. Burası eski erkekler hamamının soyunma yeriydi. Bugün yapının ana girişi; özgün düzene saygı olarak ortasına bir çeşme konuldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tahtakale Hamamı',
        'https://tr.wikipedia.org/wiki/Tahtakale_Hamam%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Tahtakale Hamam',
        'https://en.wikipedia.org/wiki/Tahtakale_Hamam',
      ),
    ],
  ),
  'osm-w498879789': UzunHikaye(
    metin:
        'Yıldız Parkı\'nda, dik bir tepenin üstünde, sarı ve yeşil cepheli zarif bir köşk duruyor. Malta Köşkü adını, yapımında bolca kullanılan Malta kireçtaşından alıyor.\n\n'
        'Köşkü Sultan Abdülaziz av köşkü olarak yaptırdı. Mimarı Sarkis Balyan ve kardeşleri. Neobarok üsluptaki iki katlı yapı 1870\'te tamamlandı. Yıldız Parkı\'ndaki bu türden iki köşkten biri; öteki Çadır Köşkü.\n\n'
        'Köşk zarif görünse de iki karanlık olaya sahne oldu. Sultan V. Murad\'ı yeniden tahta çıkarma girişimi başarısız olunca, Murad güvenlik gerekçesiyle bu köşkte alıkonuldu. Mithat Paşa da köşkün arkasındaki düzlükte kurulan bir çadırda yargılandı.\n\n'
        'Köşk 19. yüzyılın Batılılaşmış mimarisinin bir örneği. Duvarlarda doğa, çiçek, meyve ve av hayvanı motifleri var; S ve C biçimli kemerler rokokodan geliyor. Cephelerin ana öğesi üçlü, uzun ve dar, yuvarlak kemerli pencereler. Boğaz\'a bakan tarafta, üst katta balkonlar var.\n\n'
        'İçeri girince alt salonun ortasındaki büyük mermer havuza bakın: oyma kuğu ve balık figürleriyle süslü. Salonla giriş holü arasında yine kuğu figürlü, beş katlı mermer çeşmeler var. Kubbe biçimli tavandan büyük bir avize sarkıyor. Türkçe kaynaklar tavan süslemelerini, mermer balık desenlerini ve altın varaklı aynasını görülmeye değer buluyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Malta Köşkü',
        'https://tr.wikipedia.org/wiki/Malta_K%C3%B6%C5%9Fk%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Malta Kiosk',
        'https://en.wikipedia.org/wiki/Malta_Kiosk',
      ),
    ],
  ),
  'osm-w237684224': UzunHikaye(
    metin:
        'Üsküdar\'da, dev Selimiye Kışlası\'nın yakınında, çınar ağaçlarıyla dolu geniş bir avlunun ortasında barok bir cami duruyor: Büyük Selimiye Camii. Bu cami, bir padişahın yenilik hayalinin taştan bir parçası.\n\n'
        'Sultan III. Selim, "Nizam-ı Cedid", yani "Yeni Düzen" adıyla Batı tarzı yeni bir ordu kurmaya çalışıyordu. Bu ordunun askerleri için Selimiye Kışlası yapıldı. Yanına da bu cami ve çevresinde yeni bir mahalle kuruldu. Kaynaklara göre temel Nisan 1802\'de bir törenle atıldı ve cami 5 Nisan 1805\'te ibadete açıldı; bazı kaynaklar inşaatın 1801\'de başladığını yazıyor.\n\n'
        'Bu mahalle, İstanbul\'da ilk kez şehir planlamasına göre, düzenli sokaklarla tasarlandı. Külliyede bir sıbyan mektebi, bir muvakkithane, bir çeşme ve bir hamamın yanında atölyeler, dükkânlar ve bir matbaa da vardı. Camiye gelir sağlamak için "Selimi" adıyla anılan ipekli ve kadife kumaş tezgâhları kuruldu. Tezgâhların olduğu alan 1894 depreminde yıkıldı ve bugün çocuk parkı. Eski sıbyan mektebi bugün çocuk kütüphanesi.\n\n'
        'Caminin bir de gerilim dolu bir hikâyesi var. Kışlanın yanındaki camide yapılacak ilk cuma selamlığında yeniçerilerin yerini yeni askerlerin alacağı söylentisi çıktı. Yeniçeriler bunu ocaklarının kaldırılmasının ilk adımı olarak gördü; bazıları Üsküdar\'a geçip sağa sola ateş açtı ve yeni askerleri ortadan kaldırmakla tehdit etti. III. Selim geri adım attı, selamlığı erteledi ve yeniçerilere geleneksel yerlerinin korunacağı sözünü verdi.\n\n'
        'Caminin mimarı kesin bilinmiyor. İngilizce kaynaklara göre asıl mimarın Hristiyan bir dülger ustası olan Foti Kalfa olduğu düşünülüyor. Cami, kendisinden önce yapılan Beylerbeyi Camii\'nden etkilenmiş; onun gibi cephesinde geniş bir hünkâr kasrı var.\n\n'
        'Minarelerin de bir hikâyesi var. Türkçe kaynaklara göre ilk yıllarda minareler çok kalın görüldüğü için taşları yontulup inceltilmeye çalışıldı. 1823\'teki şiddetli bir lodos fırtınasında minarelerden biri tamamen, öteki kısmen çöktü ve yeniden yapıldı.\n\n'
        'Mihraba ve minbere bakın: ikisi de somaki denen, çok sert, damarlı gri bir porfir mermerden yapılmış. Dış cephede kuş evlerini de arayın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Selimiye Camii',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_Selimiye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Selimiye Mosque, Üsküdar',
        'https://en.wikipedia.org/wiki/Selimiye_Mosque%2C_%C3%9Csk%C3%BCdar',
      ),
    ],
  ),
  'osm-n4889959434': UzunHikaye(
    metin:
        'Beyoğlu\'nun kalabalık sokaklarından birinde, 150 yıllık beş katlı bir binada duvarlara adanmış bir müze var: Doğançay Müzesi. İngilizce kaynaklar onu Türkiye\'nin ilk modern sanat müzesi olarak anıyor.\n\n'
        'Müze, ressam Burhan Doğançay\'ın eserlerine adanmış. Doğançay\'ın sanatının merkezinde şehir duvarları vardı: hava koşullarıyla yıpranmış, kirlenmiş duvarlar. Ona göre duvarlar konuşuyor, gelip geçene bir şeyler söylüyordu.\n\n'
        'Bina bir zamanlar bir Rum ailesinin şık eviydi. Doğançay onu 1999\'da harap bir halde satın aldı ve baştan beri müzesi olacağını düşündü. Dört yıllık bir onarımdan sonra müze 2004\'te açıldı. 2010\'dan beri Burhan-Angela Doğançay Sanat ve Kültür Vakfı tarafından yönetiliyor. Doğançay 2013\'te öldü.\n\n'
        'Müzede 100\'den fazla eser sergileniyor. İlk katta 1970\'lerin başında ortaya çıkan "Koniler" ve "Kurdeleler" serileri var. Bu seriler, Doğançay\'ın yıpranmış duvarları gerçekçi biçimde resmetmekten, ışık ve gölgeyle oynayan daha soyut bir anlatıma geçişini gösteriyor. Aynı katta, adını New York\'lu bir grafiti sanatçısından alan "GREGO" serisi de yer alıyor. İkinci kattan itibaren duvardan esinlenen diğer seriler geliyor. Bir katta ise sanatçının babası, tanınmış izlenimci ressam Adil Doğançay\'ın eserleri ve Burhan Doğançay\'ın ilk figüratif çalışmaları sergileniyor.\n\n'
        'Asansöre de dikkat edin: asansörün içi bile küçük bir sergi alanı; burada Doğançay\'ın "Demirciler Projesi" fotoğrafları duruyor. Giriş katındaki çay salonunda ziyaretçilere öğleden sonraları çay ikram edildiği yazıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Doğançay Müzesi',
        'https://tr.wikipedia.org/wiki/Do%C4%9Fan%C3%A7ay_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Doğançay Museum',
        'https://en.wikipedia.org/wiki/Do%C4%9Fan%C3%A7ay_Museum',
      ),
    ],
  ),
  'osm-w286321642': UzunHikaye(
    metin:
        'Kadıköy\'de, Hasanpaşa\'da, Kurbağalıdere\'nin yakınında bir kültür merkezi var. Bugün Müze Gazhane adıyla bilinen bu yer, yaklaşık bir asır boyunca Anadolu yakasına gaz üreten bir fabrikaydı.\n\n'
        '19. yüzyılın sonunda İstanbul\'da dört gazhane vardı: Dolmabahçe, Yedikule, Kuzguncuk ve bu. Anadolu yakasının sokak lambaları 1860\'lardan beri Kuzguncuk Gazhanesi\'nin gazıyla yanıyordu, ama gaz yetmemeye başladı. 28 Temmuz 1891\'de imzalanan bir sözleşmeyle, Kadıköy\'den Beykoz\'a kadar bütün Anadolu kıyısını kömür gazıyla aydınlatma ve ısıtma hakkı 50 yıllığına Parisli demir fabrikatörü Charles Georges\'a verildi. Mimar ve müteahhit Guglielmo Semprini inşaata 1 Ağustos 1891\'de başladı ve gazhane 1892\'de çalışmaya başladı.\n\n'
        'Çalışma düzeni şöyleydi: kömür dere yoluyla getiriliyor, raylı bir sistemle gazhaneye alınıyor ve havagazına dönüştürülüyordu. Gazhane Birinci Dünya Savaşı sırasında ve sonrasında kısa sürelerle durdu. Üretim durmasın diye zaman zaman taş kömürü yerine zeytin çekirdeğinden gaz üretildi.\n\n'
        'Gazhane Cumhuriyet döneminde de çalıştı. 1945\'ten itibaren İETT\'nin elindeydi. Talep azalınca 13 Haziran 1993\'te kapandı. Sonra arazi otobüs garajı, hurdalık, çöplük ve kömür deposu olarak kullanıldı. 1994\'te kalan parçaların da sökülmesine karar verildi.\n\n'
        'İşte burada mahalleli devreye girdi. Semt sakinleri yıkıma direndi, sivil toplum kuruluşları destek verdi; yıkım önlendi ve alan sit alanı ilan edildi. 1996\'da örgütlenen Gazhane Çevre Gönüllüleri, gazhanenin kültür merkezi olması için 2009\'a kadar dokuz festival düzenledi.\n\n'
        'İTÜ\'nün hazırladığı restorasyon projesi mimar Afife Batur\'un danışmanlığında yürütüldü. 2014\'te başlayan çalışmalar 2021\'de bitti ve Müze Gazhane 9 Temmuz 2021\'de açıldı. İçinde bir iklim müzesi, bir karikatür müzesi, bir bilim merkezi, Afife Batur\'un adını taşıyan bir kütüphane ve şehir tiyatrolarına bağlı iki sahne var. 301 kişilik büyük sahneye 2022\'de Sevda Şener\'in adı verildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hasanpaşa Gazhanesi',
        'https://tr.wikipedia.org/wiki/Hasanpa%C5%9Fa_Gazhanesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Hasanpaşa Gasworks',
        'https://en.wikipedia.org/wiki/Hasanpa%C5%9Fa_Gasworks',
      ),
    ],
  ),
  'osm-w498861874': UzunHikaye(
    metin:
        'Kabataş\'ta, Boğaz\'ın kıyısında, Dolmabahçe Sarayı\'nın hemen yanında iki uzun minareli bir cami duruyor. Herkes ona Dolmabahçe Camii der; ama asıl adı Bezmialem Valide Sultan Camii.\n\n'
        'Camiyi Sultan Abdülmecid\'in annesi Bezmialem Valide Sultan 1853\'te yaptırmaya başladı. Valide Sultan inşaat bitmeden öldü; oğlu Abdülmecid camiyi tamamlattı. Cami 23 Mart 1855\'te bir cuma töreniyle ibadete açıldı. Tasarımı, Balyan ailesinden mimar Garabet Balyan\'a ait.\n\n'
        'Yerin seçilmesinin bir sebebi vardı: saraya yakın olduğu için padişah cuma namazını burada kılabiliyordu. Bu yüzden cami çoğu zaman Dolmabahçe Sarayı\'nın bir parçası gibi düşünülür.\n\n'
        'Caminin en belirgin özelliği, net bir geometri. Kubbeli, yüksek, kare bir cami bölümüyle daha alçak, dikdörtgen bir hünkâr bölümü sanki ayrı ayrı tasarlanıp sonra birleştirilmiş. Türkçe kaynaklar onu 19. yüzyılın ortasında ampir üslubunun son ama en bütünlüklü örneklerinden biri sayıyor; İngilizce kaynaklar barok, rokoko ve ampir üsluplarının bir karışımı olarak anlatıyor.\n\n'
        'Cephelerdeki dev taş kemerlere bakın. İçlerine açılmış büyük pencereler içeriyi ışıkla dolduruyor. İçeride duvarlarda hat yazıları ve altın rengi simetrik desenler, tavanda çiçek motifleri var.\n\n'
        'Caminin talihi de ilginç. 1956-1960 arasında Deniz Müzesi olarak kullanıldı ve ancak 1967\'de yeniden ibadete açıldı. Yol genişletme çalışmaları, başlangıçta tasarımın parçası olan avluyu ve sebili ortadan kaldırdı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Dolmabahçe Camii',
        'https://tr.wikipedia.org/wiki/Dolmabah%C3%A7e_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Dolmabahçe Mosque',
        'https://en.wikipedia.org/wiki/Dolmabah%C3%A7e_Mosque',
      ),
    ],
  ),
  'osm-w498861882': UzunHikaye(
    metin:
        'Tophane\'de, çok ince minareleriyle göze çarpan bir cami var. Halk ona Tophane Camii der; asıl adı Nusretiye, yani "zafer" camisi.\n\n'
        'Yerinde önce başka bir cami vardı. Sultan III. Selim\'in 18. yüzyılın sonunda yaptırdığı ahşap Arabacılar Kışlası Camii, 24 Şubat 1823\'teki Firuzağa yangınında yanıp kül oldu. II. Mahmud aynı yıl yerine yeni bir cami yaptırmaya başladı. Yeni bir ordu kurmaya çalışan padişah, camiyi askeri binalarla birlikte yaptırdı. Bu yüzden cami eski külliyeler gibi vakıf yapılarıyla değil, top dökümhanesi Tophane-i Amire ve Tophane Kışlası ile bir bütün oluşturuyor.\n\n'
        '"Nusretiye" adının kaynağı için iki anlatı var. Biri, adın yangınzedelere yapılan yardımlarla ilgili olduğunu söyler. Öteki daha dramatik: 8 Nisan 1826\'da II. Mahmud saltanat kayığıyla Tophane İskelesi\'ne çıktı, yere serilmiş değerli kumaşların üzerinde at sırtında ilerleyip camiyi açtı. Açılış töreninde topçu birliklerini selamladı ama yeniçerileri selamlamadı. Birkaç ay sonra Yeniçeri Ocağı\'nı kaldırdı. Camiye, padişahın yeniçerilere karşı kazandığı bu "zafer"in anısına Nusretiye denildiği anlatılır. İngilizce kaynaklar adı doğrudan bu zaferle açıklıyor.\n\n'
        'Açılış gününün bir de küçük bir hikâyesi var. Padişah denizden gelirken, kubbenin mahyaları örttüğünü fark etti. Bunun üzerine 14 Mayıs 1826\'da minareler alt şerefelere kadar yıktırıldı ve üst şerefeler daha yükseğe alınarak yeniden yapıldı.\n\n'
        'Mimarı, sonradan Osmanlı\'ya saraylar ve köşkler yapacak Balyan ailesinin ilk kuşağından Krikor Balyan. Bu, onun ilk büyük padişah eseri. Bazı uzmanlar camiyi son Osmanlı barok camilerinden biri sayıyor, bazıları ise neoklasisizme doğru bir geçiş olarak görüyor.\n\n'
        'Dışarıda iki rokoko sebile bakın: yüzeyleri dalga dalga kıvrılıyor. Sebil ve muvakkithane, 1956\'daki yol çalışmasında caddenin karşısından sökülüp caminin yanına taşındı. Yakındaki Tophane Saat Kulesi\'ni de II. Mahmud yaptırdı; İstanbul\'un en eski saat kulesi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nusretiye Camii',
        'https://tr.wikipedia.org/wiki/Nusretiye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Nusretiye Mosque',
        'https://en.wikipedia.org/wiki/Nusretiye_Mosque',
      ),
    ],
  ),
  'osm-w330781663': UzunHikaye(
    metin:
        'Samatya\'da, Bestekâr Hakkı Sokağı\'nda, yüksek bir duvarın ardında bir Rum Ortodoks kilisesi duruyor: Aya Mina. Altında ise çok daha eski bir yapı yatıyor.\n\n'
        'Kilise surların içinde, Marmara\'ya yakın yüksek bir yerde. Bugünkü yapı 1833\'te mimar Konstantis Yolasığmazis tarafından yapıldı. Para, Sultan II. Mahmud\'un izniyle mahallenin cemaatinden toplanan bağışlarla bulundu. Kilise, yakındaki ayazma gibi Aziz Mina\'ya adandı.\n\n'
        'Kilisenin altında 4. ya da 5. yüzyıldan kalma yuvarlak bir yapı var: bir martirion, yani şehitler için yapılmış bir anıt yapı. Kilise Babaları\'na göre İmparator I. Konstantin\'in annesi Helena, burada 251\'de Bergama\'da şehit edilen Aziz Karpos ve Papylos\'a adanmış bir martirion ve manastır yapılmasına izin verdi. Anlatılana göre yapı, Kudüs\'teki İsa\'nın mezarı üzerindeki yapıyla aynı planda ve mermerle süslüydü. Helena\'nın bu işle ilgisi kesin değil, ama bölgede birden fazla martirion olduğu belgelerle biliniyor. Bizans döneminde burada bir kadınlar manastırı da vardı.\n\n'
        'Fetihten sonra yapılar Rumların elinde kaldı. 1604\'te burada Aziz Polikarpos\'a adanmış kubbeli bir kilise ve Aziz Mina\'ya adanmış bir ayazma olduğu yazılı. O kilise 1782\'deki büyük Samatya yangınında yandı. 1878-1879\'da kilisenin altında dört antik mezar bulundu. Kilise 6-7 Eylül 1955 olaylarında zarar gördü ve sonra onarıldı; bugün hâlâ ayin yapılıyor.\n\n'
        'Martirion bugün İmrahor İlyasbey Caddesi\'nde, kilisenin altında kalıyor ve harap halde; içinde bir demir atölyesi ve bir oto yıkama var. Tam karşısında, yine Aziz Mina\'ya adanmış bir kaynak bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Aya Mina Kilisesi',
        'https://tr.wikipedia.org/wiki/Aya_Mina_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Menas of Samatya',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Menas_of_Samatya',
      ),
    ],
  ),
  'osm-n3360707037': UzunHikaye(
    metin:
        'İstiklal Caddesi\'nde, 215 numarada, sanatlı bir demir parmaklığın arkasından dik bir merdiven aşağı iniyor. Merdivenin dibinde İstanbul\'un en eski Katolik cemaatlerinden birinin kilisesi var: Santa Maria Draperis.\n\n'
        'Kilisenin hikâyesi beş kez yanıp yeniden doğan bir kilisenin ve hep kurtarılan bir Meryem Ana heykelinin hikâyesi.\n\n'
        '1453\'te, fetihten birkaç ay önce, Fransisken rahipler Sirkeci\'de, o zamanlar Venedikli tüccarların merkezi olan Haliç kıyısında bir kilise bitirdiler. Fetihten sonra orayı bırakmak zorunda kaldılar ve birkaç kez yer değiştirdiler. 1584\'te Galata\'nın Mumhane semtine taşındılar. Burada Levanten bir kadın, Clara Maria Draperis, onlara bir ev ve küçük bir şapel bağışladı. Kilise adını ondan alıyor. Şapelin sunağında tahtadan bir Meryem Ana tasviri vardı.\n\n'
        'Şapel 1660\'ta tamamen yandı; Meryem Ana tasvirini Draperis ailesinden biri kurtardı. Osmanlı kanunlarına göre tamamen yanan bir yapının arsasına devlet el koyabiliyordu. Rahipler izin istedi, ama kilise yeniden yapılsa da 1663\'te yıkıldı. Fransiskenler bu kez Pera\'nın yukarısına taşındı ve 1678\'de yeni bir kilise yaptı. O da 1697\'de yandı, 1727 depreminde tamamen yıkıldı. 1767\'de bir kez daha yandı ve 1769\'da beşinci kez yeniden yapıldı. Her felaketten kurtulan Meryem Ana heykeli bugün hâlâ burada.\n\n'
        '19. yüzyılda kilise bölgenin en saygın kilisesi oldu. 1803\'teki bir sayıma göre cemaatinde 470 Levanten, birkaç Arap ve birkaç Ermeni Katolik vardı.\n\n'
        'Merdivenden inince girişte, duvardaki bir oyukta Meryem Ana heykeli sizi karşılar. İçeride sunak 1772\'de İtalya\'nın Carrara kentinden getirilen pembe mermerle süslendi. Duvarlardaki 18. ve 19. yüzyıl mezar taşları; zengin Levanten aileleri, kilisenin hayırseverlerini, piskoposları ve Avrupa devletlerinin konsoloslarını hatırlatıyor. Kilisede bugün de Fransisken rahipler her gün İtalyanca, pazar günleri İspanyolca ayin yapıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Santa Maria Draperis Kilisesi (İstanbul)',
        'https://tr.wikipedia.org/wiki/Santa_Maria_Draperis_Kilisesi_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Mary Draperis, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Mary_Draperis%2C_Istanbul',
      ),
    ],
  ),
  'osm-n3279398393': UzunHikaye(
    metin:
        'Çukurcuma\'nın antikacılarla dolu dar sokaklarında, Çukurcuma ile Dalgıç sokaklarının köşesinde, 19. yüzyıldan kalma ahşap bir ev duruyor. Bu ev, bir romanın içinden çıkmış bir müze: Orhan Pamuk\'un Masumiyet Müzesi.\n\n'
        'Romanda hikâye şöyle: 1970\'lerin İstanbul\'unda zengin bir aileden gelen Kemal, daha yoksul kuzeni Füsun\'a âşık olur. Yıllarca Füsun\'un ailesinin evine gider ve her ziyarette Füsun\'a dokunmuş küçük eşyaları toplar: bir küpe teki, sarı ayakkabılar, sigara izmaritleri. Romanda bu ev, Füsun\'un ailesiyle yaşadığı ev.\n\n'
        'Pamuk müzeyle romanı birlikte tasarladı. 1990\'ların ortasında eşya toplamaya başladı. Kendi sözleriyle amacı, "kurmaca bir hikâyenin gerçek eşyalarını bir müzede toplayıp sergilemek ve bu eşyalara dayanan bir roman yazmak"tı. Eşyaların bir kısmı aile ve dostlarından, bir kısmı İstanbul\'dan ve dünyanın başka yerlerinden geldi. Pamuk hangi eşyaların kendi hayatıyla bağlantılı olduğunu söylemiyor: "Burası Orhan Pamuk\'un müzesi değil" diyor.\n\n'
        'Roman 2008\'de yayımlandı, müze Nisan 2012\'de açıldı. Bir romanın kurmaca evreninden yola çıkılarak kurulan ilk müze olarak anılıyor. 2014\'te Avrupa Yılın Müzesi Ödülü\'nü kazandı.\n\n'
        'İçeride romanın 83 bölümünün her biri için bir vitrin var. En çok konuşulan vitrinde, her birini Füsun\'un içtiği 4213 sigara izmariti duruyor. Tuzluklar, eski İstanbul sokaklarının haritaları ve resimleri de var. Toplam bin parçadan fazla eşya, dört kata yayılmış.\n\n'
        'Bir sürpriz: Pamuk romanın içine bu müzeye bir giriş bileti koydu. Türkçe kaynaklara göre bilet ve müzenin haritası kitabın 574. sayfasında. Pamuk\'a göre roman müzeyi gezmeden de, müze romanı okumadan da anlaşılabilir.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Masumiyet Müzesi (müze)',
        'https://tr.wikipedia.org/wiki/Masumiyet_M%C3%BCzesi_%28m%C3%BCze%29',
      ),
      HikayeKaynagi(
        'Wikipedia: The Museum of Innocence (museum)',
        'https://en.wikipedia.org/wiki/The_Museum_of_Innocence_%28museum%29',
      ),
    ],
  ),
  'osm-w698165879': UzunHikaye(
    metin:
        'Şişli\'de, Halaskârgazi Caddesi\'nde, üç katlı bir ev var. Mustafa Kemal, Samsun\'a gitmeden önceki aylarda bu evde oturdu.\n\n'
        'Birinci Dünya Savaşı bitince Mustafa Kemal Suriye cephesinden ayrıldı ve 13 Kasım 1918\'de, işgal altındaki İstanbul\'a geldi. Bir süre Pera Palas\'ta kaldı, sonra dostu Salih Fansa\'nın Beyoğlu\'ndaki evinde misafir oldu. Bu arada Şişli\'de, Osep Kasabyan\'ın 1908\'de yaptırdığı bu üç katlı evi kiraladı.\n\n'
        'Akaretler\'de oturan annesi Zübeyde Hanım\'ı ve kız kardeşi Makbule\'yi yanına aldı. Onlar üst katta, kendisi orta katta, yaveri alt katta kaldı. İngilizce kaynaklar evlatlığı Abdurrahim\'in de burada yaşadığını yazıyor. İşgal günlerinde Mustafa Kemal arkadaşlarıyla bu evde sık sık toplandı. 16 Mayıs 1919\'a, yani Bandırma Vapuru\'yla Samsun\'a doğru yola çıktığı güne kadar bu evde oturdu.\n\n'
        'Mustafa Kemal Ankara\'ya yerleşince ailesini yanına aldı. Ev 1924\'te Hasan Tahsin Uzer tarafından satın alındı ve Atatürk\'ün burada oturduğunu gösteren bir tabela kondu. İstanbul Belediyesi binayı sonra Uzer\'den satın aldı ve Atatürk\'le ilgili eşya ve belgeleri burada toplamaya başladı. Ev 15 Haziran 1942\'de Atatürk İnkılabı Müzesi olarak açıldı. 1981\'de, Atatürk\'ün 100. doğum yılı yaklaşırken, kapı tokmaklarından camlara kadar 1910\'ların üslubuna uygun biçimde onarıldı.\n\n'
        'Müzede onun hayatı doğumundan ölümüne kadar fotoğraflar, belgeler ve eşyalarla anlatılıyor. Sivas Kongresi\'nde giydiği jaketatayı, 1918\'de Karlsbad\'da aldığı ceketi, kalpağını ve potinlerini görebilirsiniz. Ressam İbrahim Çallı\'nın, Nikolaos Trikupis\'in kılıcını teslim edişini gösteren tablosu müzenin önemli eserlerinden biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Atatürk Müzesi (İstanbul)',
        'https://tr.wikipedia.org/wiki/Atat%C3%BCrk_M%C3%BCzesi_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Atatürk Museum, Şişli',
        'https://en.wikipedia.org/wiki/Atat%C3%BCrk_Museum%2C_%C5%9Ei%C5%9Fli',
      ),
    ],
  ),
  'osm-w508953834': UzunHikaye(
    metin:
        'Topkapı\'da, Vatan Caddesi\'nin kenarında, Topkapı Mezarlığı\'nın içinde bir anıt mezar duruyor. Burada 1950-1960 arasında Türkiye\'nin başbakanı olan Adnan Menderes ile iki bakanı, Fatin Rüştü Zorlu ve Hasan Polatkan yatıyor.\n\n'
        'Hikâyesi Türkiye\'nin yakın tarihinin en ağır olaylarından birine dayanıyor. Menderes, 27 Mayıs 1960 darbesiyle görevden alındı ve Demokrat Parti\'nin birçok üyesiyle birlikte Yassıada\'da yargılandı. Verilen idam kararları sonrasında Dışişleri Bakanı Zorlu ve Maliye Bakanı Polatkan 16 Eylül 1961\'de, Menderes ise 17 Eylül 1961\'de İmralı Adası\'nda idam edildi. Üçü de İmralı\'da gömüldü.\n\n'
        'Yaklaşık otuz yıl sonra, 1990\'da çıkarılan bir yasayla Menderes ve arkadaşlarının itibarları iade edildi. 16 Eylül 1990\'da İmralı\'daki mezarlarının başında bir tören yapıldı ve mezarlar açıldı. Türk bayrağına sarılı tabutlar Truva Feribotu\'yla İstanbul\'a getirildi.\n\n'
        '17 Eylül 1990\'da, Menderes\'in ölümünün 29. yıl dönümünde, tabutlar Sarayburnu İskelesi\'nde karşılandı. Kortej Kennedy Caddesi\'nden Aksaray\'daki Murat Paşa Camii\'ne geldi; burada cenaze namazı kılındı. Ardından kalabalık bir halk topluluğu ve resmî kortej eşliğinde Vatan Caddesi\'nden geçilerek yeni yapılan anıt mezara gelindi. Cumhurbaşkanı Turgut Özal\'ın katıldığı devlet töreninde aileler mezara çelenk bıraktı.\n\n'
        '2011\'de Menderes\'in oğlu Aydın Menderes de anıt mezara gömüldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Adnan Menderes Anıt Mezarı',
        'https://tr.wikipedia.org/wiki/Adnan_Menderes_An%C4%B1t_Mezar%C4%B1',
      ),
    ],
  ),
  'osm-w499172507': UzunHikaye(
    metin:
        'Anadolu yakasında, Beylerbeyi\'nde, Boğaz\'ın kıyısında İstanbul\'un en güzel yalı camilerinden biri duruyor: Beylerbeyi Camii, diğer adıyla Hamid-i Evvel Camii.\n\n'
        'Bu caminin mimarlık tarihinde özel bir yeri var. İstanbul\'da deniz kıyısında daha önce de camiler yapılmıştı, ama ana cephesini açıkça denize dönük olarak tasarlanan ilk cami bu. Padişah Boğaz\'daki saraylarından birinde kalırken burada namaz kılacaktı. Ana giriş deniz tarafında; girişin önünde, padişahın atına binmesini kolaylaştıran bir biniş taşı hâlâ duruyor. Son cemaat yerine denizden on bir basamaklı bir merdivenle çıkılıyor.\n\n'
        'Camiyi Sultan I. Abdülhamid, annesi Rabia Şermi Kadın\'ın anısına, yakın zamanda yıkılan İstavroz Sarayı\'nın yerine yaptırdı. Cami 15 Ağustos 1778\'de ibadete açıldı. Mimarının dönemin baş mimarı Mehmed Tahir Ağa olabileceği düşünülüyor; bazı kaynaklar Edirneli Agop Ağa\'nın adını veriyor, bazıları ise mimarın belirsiz olduğunu söylüyor.\n\n'
        'Deniz kenarında olmanın bedeli de vardı. Caminin zemini sürekli su akıntılarının etkisinde kaldığı için, yapılışından kısa süre sonra II. Mahmud döneminde değiştirildi. İlk caminin tek minaresi ve ahşap bir kubbesi vardı. II. Mahmud döneminde minare yıkıldı, yerine iki simetrik minare yapıldı; muvakkithane, deniz kıyısında dört cepheli bir çeşme ve bir hünkâr dairesi eklendi. Tarihçi Doğan Kuban\'a göre caminin bugünkü görünüşü büyük ölçüde bu değişikliklere borçlu. Değişikliklerin tarihi için kaynaklar 1810-1811 ve 1820-1821 diye iki farklı aralık veriyor.\n\n'
        'İçeri girince 55 pencerenin içeriyi nasıl aydınlattığına bakın. Kalem işi süslü duvarlarda hem Osmanlı hem de Avrupa çinileri var. Kubbe kasnağında Allah\'ın güzel isimleri, hattat Yesarizade\'nin celi sülüs yazısıyla bir kuşak halinde dolanıyor.\n\n'
        'Caminin felaketleri de oldu: 1894 depreminde büyük hasar gördü. 13 Mart 1983\'te bitişikteki Debreli İsmail Paşa Yalısı\'nda çıkan yangında kubbenin ahşap bölümü çöktü; hızla onarılıp 29 Mayıs 1983\'te yeniden açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Beylerbeyi Camii',
        'https://tr.wikipedia.org/wiki/Beylerbeyi_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Beylerbeyi Mosque',
        'https://en.wikipedia.org/wiki/Beylerbeyi_Mosque',
      ),
    ],
  ),
  'osm-w165574748': UzunHikaye(
    metin:
        'Tophane\'de, Galataport\'un karşısında, Mimar Sinan\'ın doksanlı yaşlarında yaptığı bir cami duruyor: Kılıç Ali Paşa Camii. Bugün çevresi binalarla dolu, ama bir zamanlar hemen Boğaz\'ın kıyısındaydı.\n\n'
        'Caminin yerinin hikâyesi bir rivayete dayanıyor. Anlatılana göre Kaptan-ı Derya, yani Osmanlı donanmasının komutanı Kılıç Ali Paşa, cami yaptırmak için Sultan III. Murad\'dan yer istedi. Padişah da, kaptan-ı derya olduğu için ona camisini denize yapmasını söyledi. Bunun üzerine Kılıç Ali Paşa Mimar Sinan\'la anlaştı ve Tophane rıhtımının kenarına taş, toprak ve moloz yığdırarak denizi doldurup camiyi yaptırdı. Bu yüzden onun deniz üzerine kurulan ilk cami olduğu söylenir.\n\n'
        'Caminin iki kitabesi de onu hicri 988, yani miladi 1580 yılına tarihliyor. Dış kapıdaki kitabede şair Ulvi\'nin dört dizelik şiiri var. Son dize, "Ehl-i imana ibadetgâh olsun bu makam", yani "Bu yer iman sahiplerine ibadet yeri olsun", harflerinin sayı değerleriyle toplandığında 988 ediyor. Külliye 1587\'ye kadar tamamlandı; cami, medrese, hamam, türbe ve bir çeşmeden oluşuyor.\n\n'
        'Cami Ayasofya\'nın küçük bir yorumu gibi: kubbenin iki yanında yarım kubbeler, öbür iki yanında kemerler ve destek duvarları var. Ayasofya\'nın neden model alındığı bilinmiyor. Mihrap tarafındaki çiniler İznik çiniciliğinin en parlak döneminin ürünü. Tek minaresine rağmen, merkezi kubbedeki 24 pencere dahil 247 pencere içeriyi aydınlatıyor.\n\n'
        'Bir ayrıntı: merkezi kubbeden sarkan 16. yüzyıldan kalma bir gemi feneri vardı. Fener 1948\'de Deniz Müzesi\'ne kaldırıldı.\n\n'
        'Mezarlıkta Kılıç Ali Paşa\'nın Sinan\'ın yaptığı sekizgen türbesi duruyor; ahşap kapıları sedef kakmalı. Mezarlıkta denizcilerin mezarları da var. Bunların arasında Kaptan-ı Derya Ateş Mehmed Paşa\'nın, üzerinde yelkenli ve kırık direkli bir gemi bulunan mezarını arayın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kılıç Ali Paşa Camii',
        'https://tr.wikipedia.org/wiki/K%C4%B1l%C4%B1%C3%A7_Ali_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Kılıç Ali Pasha Complex',
        'https://en.wikipedia.org/wiki/K%C4%B1l%C4%B1%C3%A7_Ali_Pasha_Complex',
      ),
    ],
  ),
  'osm-w109874498': UzunHikaye(
    metin:
        'Sultanahmet Meydanı\'nda, Sultan I. Ahmed Türbesi\'nin karşısında, ne Avrupa çeşmelerine ne de Osmanlı meydan çeşmelerine benzeyen sekizgen bir çeşme duruyor. Alman Çeşmesi, bir imparatorun bir padişaha hediyesi.\n\n'
        'Alman İmparatoru II. Wilhelm Osmanlı topraklarına üç kez geldi. 1889\'daki ilk ziyaretinde Osmanlı ordusuna Alman tüfeklerinin satışını sağladı. 1898\'deki ikinci ziyaretinde ise Bağdat Demiryolu\'nun Alman şirketlerine verilmesi sözünü aldı. Çeşme bu ikinci ziyaretin anısına yapıldı. Bir ziyaret hatırası, İstanbul halkına bir hediye olarak sunuldu; ama aslında büyük bir siyasi anlam taşıyordu. Wilhelm\'in çeşmenin şehrin merkezi sayılan Sultanahmet Meydanı\'na yapılması konusundaki ısrarı da bunu gösteriyordu. Çeşme, Birinci Dünya Savaşı\'ndaki ittifaka giden Osmanlı-Alman yakınlaşmasının bir simgesi oldu.\n\n'
        'Çeşmenin tasarımı imparatorun kendi çizdiği bir desenden yola çıkıyor. Planlarını imparatorun danışmanı mimar Spitta çizdi, yapımını mimar Schoele üstlendi. Mermerler ve değerli taşlar Almanya\'da işlendi, parçalar gemiyle İstanbul\'a getirildi ve burada birleştirildi.\n\n'
        'Yapımına 1899\'da başlandı. Çeşmenin 1 Eylül 1900\'de, II. Abdülhamid\'in tahta çıkışının 25. yıl dönümü törenlerine yetişmesi planlanmıştı, ama yetişmedi. Sonunda Wilhelm\'in doğum günü olan 27 Ocak 1901\'de bir törenle açıldı.\n\n'
        'Kubbenin altına girip başınızı kaldırın: iç kısım altın mozaiklerle süslü; Bizans\'ı hatırlatan bu üsluba Neo-Bizans deniyor. Sekiz sütunu birbirine bağlayan kemerlerin üstündeki madalyonlara bakın: dördünde yeşil zemin üzerinde II. Abdülhamid\'in tuğrası, dördünde ise Prusya mavisi üzerinde Wilhelm\'in simgesi, "W" harfi ve altında "II" sayısı var. Tunç kitabede Almanca olarak, çeşmenin Wilhelm\'in 1898 sonbaharındaki ziyaretinin şükran hatırası olarak yaptırıldığı yazıyor. Bir de, Ahmet Muhtar Paşa\'nın şiirinin yazılı olduğu Osmanlıca bir kitabe var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Alman Çeşmesi',
        'https://tr.wikipedia.org/wiki/Alman_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-n5112732265': UzunHikaye(
    metin:
        'Beyazıt\'ta, Divanyolu Caddesi üzerinde, bir zamanlar İstanbul\'un en büyük hamamlarından biri olan bir yapı bugün hamam kültürünü anlatan bir müze: II. Bayezid Hamamı, yani Türk Hamam Kültürü Müzesi.\n\n'
        'Hamam, yakındaki Beyazıt Camii\'nin külliyesinin bir parçasıydı. Külliye 1500-1505 arasında yapıldı; hamamın da 1507\'den önce bittiği biliniyor. Tarihi kaynaklarda "Hamam-ı Kebir", yani Büyük Hamam olarak da anılıyor. Klasik Osmanlı çifte hamamı düzeninde; erkekler ve kadınlar bölümlerinin büyük kubbeli soyunma yerleri caddeye bakıyor. Gelirinin, Yavuz Sultan Selim\'in annesi Gülbahar Hatun\'un vakfına bağlandığı yazılı.\n\n'
        'Hamamın temelinde Bizans\'tan bir sürpriz var: yakında duran Theodosius Forumu\'ndaki antik zafer sütununun parçaları, hamamın temeline yerleştirilmiş.\n\n'
        'Hamamın en ünlü hikâyesi bir isyana dayanıyor. 1730\'da Sultan III. Ahmed\'i tahttan indiren isyanın lideri Arnavut Patrona Halil\'in burada tellak olarak çalıştığı ve isyanın bu hamamda hazırlandığı anlatılır. İsyan sonrası I. Mahmud tahta çıktı; Patrona Halil binlerce taraftarıyla birlikte öldürüldü. Bundan sonra hükümet hamamlara şüpheyle bakmaya başladı. 1734-1735\'te bütün hamam çalışanlarının kayda geçirilmesine karar verildi ve Arnavut tellaklara karşı kısıtlamalar getirildi. Yeni çalışanların İstanbul ya da Anadolu\'dan olması istendi. Uzun vadede bunun sonucu, İstanbul hamamlarında Anadolu\'dan, özellikle Sivas ve Tokat\'tan gelen çalışanların çoğalması oldu; bu bugün de böyle.\n\n'
        'Hamam 1714\'teki bir yangından sonra onarıldı. 20. yüzyılın ortasında deri deposu ve demirci atölyesi olarak kullanıldı ve harap oldu. 2000\'de İstanbul Üniversitesi\'ne devredildi; 2003-2010 arasında onarıldı ve Mayıs 2015\'te müze olarak açıldı. Onarım sırasında ortaya çıkan birkaç Bizans kilisesinin kalıntılarını da görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: II. Bayezid Hamamı',
        'https://tr.wikipedia.org/wiki/II._Bayezid_Hamam%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Bayezid II Hamam',
        'https://en.wikipedia.org/wiki/Bayezid_II_Hamam',
      ),
    ],
  ),
  'osm-w175517661': UzunHikaye(
    metin:
        'Kapalıçarşı\'nın yakınında, Mahmutpaşa semtinde, fetihten sonra İstanbul\'da baştan cami olarak yapılan ilk binalardan biri duruyor: Mahmut Paşa Camii.\n\n'
        'O güne kadar şehirdeki camilerin çoğu, camiye çevrilmiş Bizans kiliseleriydi. Bu camiyi ise Fatih Sultan Mehmed\'in sadrazamı Mahmud Paşa yaptırdı ve 1464\'te tamamlandı. Mahmud Paşa Rum asıllıydı ve sonradan Müslüman olmuştu.\n\n'
        'Caminin vakfı çevredeki semtte çok sayıda yapıyı kapsıyordu. Bu da Fatih\'in, şehrin ticaret merkezinin yakınındaki, Kapalıçarşı\'nın doğusundaki ve kuzeyindeki bu semti geliştirme işini Mahmud Paşa\'ya verdiğini düşündürüyor. Cami bu gelişmenin merkezindeydi. Semt bugün de onun adını taşıyor.\n\n'
        'Caminin planı erken Osmanlı\'nın "Bursa tarzı". Ana mekân, her biri 12,5 metre çapında iki eş kubbeyle örtülü dikdörtgen bir alan. Bu tarz kısa süre sonra yerini tek büyük kubbeli camilere bıraktı. Girişi de bir Bizans kilisesine benziyor: beşer küçük kubbeyle örtülü bir dış ve bir iç revak var. Sahnın iki yanındaki koridorlarda medrese odaları sıralanıyor. Mihrap ve minber 18. yüzyılda, hünkâr mahfili ise 19. yüzyılda eklendi; bu yüzden caminin geri kalanından farklı bir üslupları var.\n\n'
        'Avludaki sekizgen türbeyi kaçırmayın. Mahmud Paşa\'nın türbesi 1473-1474 tarihli. Dış cephesi turkuaz ve çivit mavisi çinilerden geometrik desenlerle kaplı; bu süsleme İstanbul\'daki Osmanlı mimarisinde başka hiçbir yerde görülmüyor.\n\n'
        'Cami baştan sona onarılıp 2021\'de yeniden açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mahmud Paşa Camii',
        'https://tr.wikipedia.org/wiki/Mahmud_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Mahmut Pasha Mosque, Eminönü',
        'https://en.wikipedia.org/wiki/Mahmut_Pasha_Mosque%2C_Emin%C3%B6n%C3%BC',
      ),
    ],
  ),
  'osm-w1112132469': UzunHikaye(
    metin:
        'Büyükdere\'de, Boğaz\'ın kıyısında, çapraz ahşap çıtalarla süslü bir yalı duruyor. Bu çıtalar yüzünden halk ona uzun süre "Vidalı Yalı" dedi. Bugün burası Türkiye\'nin ilk özel müzesi: Sadberk Hanım Müzesi.\n\n'
        'Müzenin hikâyesi bir kadının hayaliyle başlıyor. Vehbi Koç\'un eşi Sadberk Koç gençliğinden itibaren eser biriktirdi ve topladığı eserlerin bir gün bir müzede sergilenmesi için yaşarken çok emek harcadı. Hayali, ölümünden yedi yıl sonra ailesi tarafından gerçekleştirildi.\n\n'
        'O zamanlar Türkiye\'de özel kişilerin müze kurmasına imkân veren bir düzenleme yoktu. Müze kurulmadan önce Koç ailesi ile Kültür ve Turizm Bakanlığı birlikte çalıştı ve bir özel müze yönetmeliği hazırlandı.\n\n'
        'Yalı aslen Sivaslı varlıklı bir Ermeni Katolik ailesi olan Azaryanlara aitti; bu yüzden Azeryan Yalısı diye anılıyor. Koç ailesi onu 1950\'de yazlık olarak aldı. 1978\'de müzeye dönüştürülmesine karar verildi ve mimar Sedat Hakkı Eldem\'in projesiyle onarıldı. Müze 14 Ekim 1980\'de, Sadberk Koç\'un 3500 eserlik geleneksel el işleri koleksiyonuyla açıldı.\n\n'
        '1983\'te Hüseyin Kocabaş\'ın sikke ve arkeolojik eser koleksiyonu satın alındı. Yandaki yarı harap yalı onarılıp "Sevgi Gönül Binası" adıyla müzeye katıldı. Bu restorasyon 1988\'de Europa Nostra ödülü kazandı.\n\n'
        'Bugün koleksiyon 20 bine yakın esere ulaştı. MÖ 6. binyıldan Bizans\'ın sonuna kadar Anadolu uygarlıklarının arkeolojik eserleri, İslam eserleri, Osmanlı kıyafetleri ve 15.-17. yüzyıl İznik çinileri burada.\n\n'
        'İçeri girince duvarlara bakın: damarlı mermer gibi görünmeleri için boyanmışlar. Eski ana girişin tavanında antik Roma mimarisinden esinlenen alçı süslemeler var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sadberk Hanım Müzesi',
        'https://tr.wikipedia.org/wiki/Sadberk_Han%C4%B1m_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Sadberk Hanım Museum',
        'https://en.wikipedia.org/wiki/Sadberk_Han%C4%B1m_Museum',
      ),
    ],
  ),
  'osm-w329093497': UzunHikaye(
    metin:
        'Küçükpazar\'da, Yoğurtçu Nuri Sokağı\'nda, İstanbul\'da üç mihrabı olan tek cami duruyor: Üç Mihraplı Camii. Eskiden çevresindeki kazancılar çarşısı yüzünden Kazancılar Mescidi diye de anılırdı.\n\n'
        'Camiyi, Fatih Sultan Mehmed döneminin âlimlerinden Kırımlı Hoca Hayreddin Efendi yaptırdı. Bazı kaynaklara göre Hoca Hayreddin, Fatih\'in hocalarından biriydi. Hadika adlı esere göre cami 1469-1470\'te yapıldı.\n\n'
        'Üç mihrabın hikâyesi şöyle anlatılır: Önce Hoca Hayreddin küçük bir mescit yaptırdı. Sonra Fatih Sultan Mehmed, minber koydurmak için mescidi genişletti ve bir mihrap daha ekletti. Daha sonra Hoca Hayreddin\'in oğlu Ahmed Efendi\'nin eşi kendi evini mescide kattı ve bir mihrap da o yaptırdı. Böylece cami üç mihraplı oldu. İmamın her vakti ayrı bir mihrapta kıldırabildiği söylenir.\n\n'
        'Evliya Çelebi\'nin anlattığı bir efsane daha var. Cami yapılırken bir leylek gelip "lak lak" diye bağırmaya başlamış. Öfkelenen Hoca Hayreddin, "Bre kuş, git İstanbul\'un dışında bağır!" demiş. O günden sonra bütün leylekler surların içindeki İstanbul\'dan gitmiş ve bir daha orada yuva yapmamış. Evliya Çelebi, buranın duaların kabul olduğu bir yer olduğunu da yazıyor.\n\n'
        'Mihrabın arkasında Hoca Hayreddin\'in mezarı var. Mezar taşında onun Fatih\'in hocalarından olduğu ve 880 (1475-1476) yılında öldüğü yazıyor. Yanındaki küçük taş ise gelinine ait; üzerinde "üçüncü mihrabın sahibesi" diye anılıyor.\n\n'
        'Cami moloz taştan yapılmış. Minaresi 1956 depreminde yıkıldı ve yeniden yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Üç Mihraplı Camii',
        'https://tr.wikipedia.org/wiki/%C3%9C%C3%A7_Mihrapl%C4%B1_Camii',
      ),
    ],
  ),
  'osm-n1346157990': UzunHikaye(
    metin:
        'Harbiye\'de, Cumhuriyet Caddesi\'nde, 54 bin metrekarelik bir alanın üzerinde büyük bir bina duruyor. Askerî Müze, bir zamanlar Osmanlı\'nın subay yetiştirdiği okul olan Mekteb-i Harbiye\'nin binasında.\n\n'
        'Bina 1862\'de yapıldı. 1936\'ya kadar okul, sonra 1964\'e kadar kolordu karargâhı olarak kullanıldı. Okulun en ünlü öğrencisi Mustafa Kemal; 1899-1905 arasında burada okudu. Müzede ona ayrılmış bir oda var. Semtin adı da buradan geliyor: "Harbiye", Arapça savaş anlamına gelen "harb" kelimesinden.\n\n'
        'Müzenin kökü daha eskiye, geç Osmanlı\'ya gidiyor. İlk askerî koleksiyonlar, şehrin en eski Bizans kiliselerinden Aya İrini\'de sergilendi. Koleksiyon 1950\'de Harbiye\'ye taşındı. Binanın müze olmasına 1964\'te karar verildi; mimar Nezih Eldem\'in yönettiği restorasyon 1966\'da başladı. Müze bugünkü haliyle 1993\'te yeniden açıldı.\n\n'
        'Toplam 50 bin parçalık koleksiyondan 22 salonda yaklaşık 9 bin eser sergileniyor. En dikkat çekenlerden biri, Bizanslıların 1453 kuşatmasında Fatih\'in donanmasını durdurmak için Haliç\'in ağzına gerdiği zincir. Padişahların sefere giderken kullandığı görkemli otağlar, sancaklar, okçuluk koleksiyonu, at zırhları ve yeniçeri kalkanları da burada. Üst katta Birinci Dünya Savaşı, Çanakkale ve Kurtuluş Savaşı bölümleri var. Bahçede Osmanlı topları ve havanları, uçaklar ve helikopterler sergileniyor.\n\n'
        'Müzede Mehter Takımı\'nın konserleri de yapılıyor. Mehter, Osmanlı\'nın askerî bandosunun yeniden canlandırılmış hali ve çoğu zaman dünyanın en eski askerî bandosu olarak anılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Askerî Müze (İstanbul)',
        'https://tr.wikipedia.org/wiki/Asker%C3%AE_M%C3%BCze_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Istanbul Military Museum',
        'https://en.wikipedia.org/wiki/Istanbul_Military_Museum',
      ),
    ],
  ),
  'osm-w333931795': UzunHikaye(
    metin:
        'Üsküdar\'da, Boğaz\'a bakan bir yamaçta, geniş yarım daire biçiminde bir merdivenle çıkılan bir cami duruyor: Ayazma Camii. Adını, yerinde önceden bulunan Ayazma Sarayı ve bahçesinden alıyor.\n\n'
        'Camiyi Sultan III. Mustafa, annesi Mihrişah Sultan ve ağabeyi Şehzade Süleyman adına yaptırdı. Padişahın ilk büyük eseriydi; sonradan Laleli Camii\'ni de yaptıracaktı. İnşaat 1757-1758\'de başladı, 1760-1761\'de bitti. Mimarının, sonradan baş mimar olan Mehmed Tahir Ağa olduğu düşünülüyor.\n\n'
        'Ayazma Camii, Nuruosmaniye Camii\'nin küçük bir yorumu gibi. Nuruosmaniye o dönemde Osmanlı mimarlarının örnek aldığı yeni bir modeldi. Ayazma daha küçük ama oranlarına göre yüksek; bu yüksekliğe yönelme eğilimi sonraki camilerde, örneğin Nusretiye\'de sürdü.\n\n'
        'Cami en çok ön cephesiyle ayrılıyor: geniş, yarım daire biçiminde bir merdivenle çıkılan beş kemerli bir revak. Bu düzen, 1756\'da Aydın\'da yapılan küçük Cihanoğlu Camii\'ne benziyor.\n\n'
        'Dış duvarlarda küçük taş kuş evlerini arayın. Kuş evleri bir önceki yüzyılda da vardı, ama barok dönemde daha süslü hale geldi ve hem dinî hem sivil yapıların dışına konmaya başlandı. Güney cephesindeki kuş evi özellikle göze çarpıyor.\n\n'
        'İçeride mihrabın içi kırmızı somaki mermerden, minber oymalı renkli mermerden. Hünkâr mahfilinin duvarlarında İtalyan çinileri var. Caminin haziresinde 43 mezar bulunuyor; aralarında III. Mustafa\'nın dadısı Ayşe Hatun, padişahın hat hocası Bosnalı Hattat Osman Efendi ve saray görevlileri var. Caminin minaresi yıldırım düşmesiyle yıkıldı ve 19. yüzyılda yeniden yapıldı. Cami uzun bir restorasyondan sonra Ağustos 2022\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ayazma Camii',
        'https://tr.wikipedia.org/wiki/Ayazma_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Ayazma Mosque',
        'https://en.wikipedia.org/wiki/Ayazma_Mosque',
      ),
    ],
  ),
  'osm-n3254460381': UzunHikaye(
    metin:
        'Saraçhane\'de, Fatih Parkı\'nın içinde, mermer bir kaidenin üstünde tepesi kırık bir sütun yükseliyor. Tayyare Şehitleri Anıtı, Osmanlı havacılığının ilk kayıplarının anısına dikildi. Kırık sütun, yarım kalan bir uçuşu simgeliyor.\n\n'
        'Hikâye Balkan Savaşları\'ndan sonra başlıyor. Osmanlı hükümeti, imparatorluğun topraklarını aşan gösterişli bir uçuş düzenledi: dört tek kanatlı uçak İstanbul\'dan Kahire ve İskenderiye\'ye uçacaktı. Yaklaşık 2500 kilometrelik bu yolculuk için uçaklar 8 Şubat 1914\'te, bugünkü Yeşilköy\'deki havacılık okulundan, her birinde iki havacıyla havalandı.\n\n'
        'Yolculuk trajediyle bitti. İlk ekibin Blériot XI uçağı 27 Şubat\'ta, Şam\'dan Kudüs\'e uçarken Taberiye Gölü yakınında düştü. Pilot Bahriye Yüzbaşısı Fethi Bey ve rasıtı Topçu Üsteğmen Sadık Bey öldü. İkinci ekibin Deperdussin uçağı 11 Mart\'ta Yafa açıklarında, kalkıştan kısa süre sonra denize düştü. Topçu Teğmen Nuri Bey öldü; yanındaki İsmail Hakkı Bey kurtuldu. Üç havacı Şam\'da, Emevi Camii\'nde Selahaddin Eyyubi\'nin türbesinin yanına gömüldü.\n\n'
        'Anıtın temelini 2 Nisan 1914\'te Harbiye Nazırı Enver Paşa attı. Mimar Vedat Tek\'in tasarladığı anıt iki yılda tamamlandı ve 1916\'da açıldı. Yaklaşık 7,5 metre yüksekliğinde.\n\n'
        'Anıtın kaidesine yakından bakın. İki yanında birer büyük tunç madalyon var. Bunlar, havacılar Kahire\'ye ulaşsaydı boyunlarına takılacak madalyanın büyütülmüş kopyaları. Birinde havacıların adları ve rütbeleri, öbüründe bir uçak, Beyazıt Kulesi ve İstanbul manzarası işlenmiş. Sütunun üstünde tunçtan bir defne dalı duruyor. Taberiye Gölü kıyısında, uçağın düştüğü yerin yakınında da bir anıt var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tayyare Şehitleri Anıtı',
        'https://tr.wikipedia.org/wiki/Tayyare_%C5%9Eehitleri_An%C4%B1t%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Aviation Martyrs\' Monument',
        'https://en.wikipedia.org/wiki/Aviation_Martyrs%27_Monument',
      ),
    ],
  ),
  'osm-w746788646': UzunHikaye(
    metin:
        'Beşiktaş\'ın Aşiyan semtinde, Boğaz\'ı gören bahçeli, üç katlı ahşap bir ev var. Şair Tevfik Fikret bu evin planını kendisi çizdi ve ona Farsça "yuva" anlamına gelen "Aşiyan" adını verdi.\n\n'
        'Tevfik Fikret, Edebiyat-ı Cedide, yani "Yeni Edebiyat" akımının önde gelen şairlerindendi. Ev, öğretmenlik yaptığı Robert Kolej\'in yakınında yapıldı ve 1906\'da tamamlandı. Fikret 1906\'dan 1915\'teki ölümüne kadar burada yaşadı.\n\n'
        'Şairin ölümünden sonra, Vali ve Belediye Başkanı Lütfi Kırdar\'ın girişimiyle belediye evi eşi Nazime Hanım\'dan satın aldı. Ev 19 Ağustos 1945\'te Edebiyat-ı Cedide Müzesi adıyla açıldı. Fikret önce Eyüp\'teki aile mezarlığına gömülmüştü. 1961\'de, çok sevdiği Boğaz manzarası yüzünden, mezarı bu evin bahçesine taşındı. Müze o zamandan beri Aşiyan Müzesi adını taşıyor.\n\n'
        'Salonda şairin kendi eşyaları ve balmumu heykeli var. Burada üç tabloya bakın: Şehzade Abdülmecid Efendi\'nin, Fikret\'in "Sis" şiirinden etkilenerek yaptığı "Sis" tablosu ile Fikret\'in kendi yaptığı "Krizantemli Vazo" ve "Nazime Hanım Bebek Sırtlarında". Bir köşe, oğlu Haluk\'un fotoğraflarına ayrılmış.\n\n'
        'Üst kattaki çalışma odasında Fikret\'in kütüphanesi, kendi portresi ve yazı masası duruyor. Yatak odası, şairin hayata gözlerini yumduğu oda; burada Mihri Müşfik Hanım\'ın ölümünden sonra aldığı yüz maskesi sergileniyor. Evde, şair Abdülhak Hamit Tarhan\'ın eşyalarına ve Edebiyat-ı Cedide\'nin öteki sanatçılarına ayrılmış bölümler de var.\n\n'
        'Bahçeye çıkıp şairin mezarının başında durun ve Boğaz\'a bakın; Fikret\'in bu manzarayı neden bu kadar sevdiği belli oluyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Aşiyan Müzesi',
        'https://tr.wikipedia.org/wiki/A%C5%9Fiyan_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Aşiyan Museum',
        'https://en.wikipedia.org/wiki/A%C5%9Fiyan_Museum',
      ),
    ],
  ),
  'osm-w1044162287': UzunHikaye(
    metin:
        'Şişli ile Çağlayan arasında, üç büyük yolun ortasında kalan bir parkın tepesinde, gökyüzüne ateş eden bir topu andıran bir anıt yükseliyor. Abide-i Hürriyet, yani Hürriyet Anıtı, Şişli\'nin en yüksek noktası olan, deniz seviyesinden 130 metre yüksekteki Hürriyet-i Ebediye Tepesi\'nde duruyor.\n\n'
        'Anıt, 1909\'daki 31 Mart Olayı\'nda Osmanlı Meclisi\'ni korurken ölen askerler için yapıldı. II. Abdülhamid 1876\'da ilk anayasayı kabul edip Meclis\'i açmış, ama 1878\'de Rus savaşını gerekçe göstererek Meclis\'i kapatmıştı. 1908\'de Meclis yeniden açıldı. 13 Nisan 1909\'da (Rumi takvimle 31 Mart 1325) başlayan isyan meşrutiyeti yeniden kesintiye uğrattı. Mahmud Şevket Paşa komutasında Rumeli\'den gelen Hareket Ordusu isyanı bastırdı. II. Abdülhamid tahttan indirildi ve Selanik\'e sürgün edildi.\n\n'
        'Olayda ölen 74 asker 23 Temmuz 1911\'de devlet töreniyle anıta gömüldü. Anıtı, bir mimarlık yarışmasını kazanan mimar Muzaffer Bey tasarladı. Eşkenar üçgen biçimindeki mermer kaidenin her yüzünde gömülü askerlerin adları yazılı. Anıtın üstünde, o sırada padişah olan V. Mehmed Reşad\'ın tuğrası var.\n\n'
        'Anıtın çevresine sonradan dört Osmanlı devlet adamı gömüldü: Taif\'te sürgündeyken ölen sadrazam Mithat Paşa; Hareket Ordusu\'nun komutanı, sonra sadrazam olan ve 1913\'te suikastla öldürülen Mahmud Şevket Paşa; 1921\'de Berlin\'de öldürülen ve naaşı 1943\'te getirilen sadrazam Talat Paşa; ve Orta Asya\'da ölen, naaşı 1996\'da bugünkü Tacikistan\'dan getirilen Enver Paşa.\n\n'
        'Yukarıdan bakarsanız fark edersiniz: anıttan çıkan yollar, bir çemberin içinde beş köşeli bir yıldız gibi yayılıyor; bu düzen Türk bayrağındaki ay yıldızı simgeliyor. Anıt bugün de resmî törenlere ve kalabalık buluşmalara sahne oluyor. Hemen arkasında, 1908 devriminin önderlerinden Eyüp Sabri Akgöl\'ün mezarı var.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Monument of Liberty, Istanbul',
        'https://en.wikipedia.org/wiki/Monument_of_Liberty%2C_Istanbul',
      ),
      HikayeKaynagi(
        'Vikipedi: Eyüp Sabri Akgöl',
        'https://tr.wikipedia.org/wiki/Ey%C3%BCp_Sabri_Akg%C3%B6l',
      ),
    ],
  ),
  'osm-w165575977': UzunHikaye(
    metin:
        'Karaköy\'de, Kemeraltı Caddesi\'nde, konik çatılı kubbesiyle İstanbul\'daki öteki kiliselere hiç benzemeyen bir kilise duruyor: Surp Krikor Lusavoriç, yani Aydınlatıcı Aziz Krikor Kilisesi. İstanbul\'un geleneksel Ermeni kilise mimarisiyle yapılmış tek kilisesi bu.\n\n'
        'Kilisenin kökü Bizans\'ın son yıllarına gidiyor. O dönemde Galata bir Ceneviz kolonisiydi ve Ermeniler burada Bizans\'tan daha çok koruma görüyordu. Bir anlatıya göre Kırım\'daki Kefe şehrinden gelen Kozma adında Ermeni bir tüccar, Cenevizlilerden bir arsa aldı ve 1391\'de bu kiliseyi kurdu. Demirci usta Aved de kilisenin mihrabını ve yanındaki Surp Haç şapelini yaptı. Kilisenin varlığına dair ilk kesin kanıt, üzerindeki 1431 tarihli iki kitabe; bu yüzden kuruluş tarihi bazen 1431 olarak verilir. İstanbul\'un 35 Ermeni kilisesinin en eskisi sayılıyor.\n\n'
        'Fetihten sonra da kilise yaşamaya devam etti; 1455 tarihli bir Osmanlı sayımında kilise ve çevresindeki Ermeni mahallesi kayıtlı. Ama Galata\'nın yangınları kiliseyi defalarca vurdu. 1660 yangınından kurtuldu. 1731\'de neredeyse tamamen yandı; saray mimarı Kayserili Sarkis Kalfa onu üç ayda yeniden yaptı ve kilise 1733\'te açıldı. 1771\'de bir kez daha yandı ve 1799\'da temelinden yeniden inşa edildi.\n\n'
        'Asıl büyük kayıp 20. yüzyılda geldi. 1956-1958\'deki sahil yolu çalışmaları sırasında büyük ve görkemli eski kilise kamulaştırılıp yıkıldı. Geriye kalan arsanın üçte biri üzerine mimar Bedros Zobyan yeni bir kilise yaptı. Yeni kilise 1961-1965 arasında inşa edildi ve 15 Mayıs 1966\'da büyük bir ayinle açıldı. Zobyan, bugün Kars\'taki Ani harabelerinde duran, 1215\'te yapılmış Tigran Honents Kilisesi\'ni örnek aldı.\n\n'
        'Bugünkü kilise iki katlı: zemin katı kilise, bodrumu mezar şapeli. Eski kilisenin kitabesi hâlâ yerinde. 1886\'da kilisenin yanında Getronagan Ermeni Lisesi kuruldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Galata Surp Krikor Lusavoriç Kilisesi',
        'https://tr.wikipedia.org/wiki/Galata_Surp_Krikor_Lusavori%C3%A7_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Saint Gregory the Illuminator Church of Galata',
        'https://en.wikipedia.org/wiki/Saint_Gregory_the_Illuminator_Church_of_Galata',
      ),
    ],
  ),
  'osm-n2329194003': UzunHikaye(
    metin:
        'Taksim Meydanı\'nın ortasında, İstiklal Caddesi\'nin başında, 11 metre yüksekliğinde iki yüzlü bir anıt duruyor: Cumhuriyet Anıtı. Bayram günlerindeki resmî törenler hep onun önünde yapılır.\n\n'
        'Anıtı İtalyan heykeltıraş Pietro Canonica yaptı. Sunay Akın\'ın aktardığına göre Taksim, yeni Cumhuriyet\'in tören alanı olarak seçildi ve anıt için uluslararası bir yarışma düzenlendi; Canonica kazandı. 1925\'te İstanbul milletvekili Hakkı Şinasi Paşa başkanlığındaki bir komisyon anıtı sipariş etti. Para halktan bağış toplanarak bulundu; en yüksek bağışı Osmanlı bankacısı Berç Keresteciyan yaptı. 84 ton ağırlığındaki anıt iki buçuk yılda tamamlandı ve Roma\'dan gemiyle getirildi. 8 Ağustos 1928\'de açıldı.\n\n'
        'Anıtın yapımına iki genç Türk sanatçı da katıldı: Hadi Bey (Bara) ve Sabiha Hanım (Bengütaş). Sabiha Ziya, bugünkü Mimar Sinan Güzel Sanatlar Üniversitesi\'nde açılan bir yarışmayı kazanıp Canonica\'nın atölyesinde çalışmak üzere İtalya\'ya gönderildi. 21 yaşında bekâr bir kadın olduğu için bazı çevreler yurt dışına gitmesine karşı çıktı, ama Milli Eğitim Bakanı Mustafa Necati\'nin desteğiyle gitti. Sunay Akın\'a göre anıtın yan yüzlerindeki kadın portreleri kazanan makette yoktu; Sabiha Hanım Roma\'ya gittikten sonra eklendi.\n\n'
        'Anıtın iki yüzü iki ayrı dönemi anlatıyor. Kuzey yüzünde Mustafa Kemal, Kurtuluş Savaşı\'nın başkomutanı olarak askerlerinin önünde. İstiklal\'e bakan güney yüzünde ise sivil giysiler içinde, yanında İsmet İnönü ve Fevzi Çakmak\'la, yeni Cumhuriyet\'in devlet adamı olarak. Güney yüzünde, Kurtuluş Savaşı sırasında gelen Sovyet yardımını hatırlatan figürler de var. Türkçe kaynaklar bunları Sovyet generaller Mihail Frunze ve Kliment Voroşilov olarak anıyor; İngilizce kaynaklar ise Atatürk\'ün arkasında, İnönü\'nün gerisinde kasketli figürün Ankara\'daki Sovyet büyükelçisi Semyon Aralov olduğunu yazıyor.\n\n'
        'Anıtın bir de yarım kalmış hikâyesi var. Canonica, Taksim\'in adının şehrin sularının buradan dağıtılmasından (taksim edilmesinden) geldiğini öğrenince anıtı bir çeşme gibi tasarladı. Dar yüzlerin altındaki mermer yalaklara akan sular, anıtın çevresindeki bir havuzda toplanacaktı. Ama Sunay Akın\'ın aktardığına göre heykeltıraşa yapılacak altı taksitlik ödemenin sonuncusu para olmadığı için verilemedi ve anıt havuzsuz kaldı. Yalakları hâlâ görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Taksim Cumhuriyet Anıtı',
        'https://tr.wikipedia.org/wiki/Taksim_Cumhuriyet_An%C4%B1t%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Republic Monument',
        'https://en.wikipedia.org/wiki/Republic_Monument',
      ),
    ],
  ),
  'osm-n3236233297': UzunHikaye(
    metin:
        'Fatih\'te, Saraçhane yakınında, yaklaşık 17 metre yüksekliğinde kırmızımsı gri bir granit sütun yükseliyor. Halk ona Kıztaşı der; aslında Bizans İmparatoru Marcianus için dikilmiş bir onur sütunu. Bizans\'tan bu kadar sağlam kalan az sayıdaki imparatorluk anıtından biri.\n\n'
        'Sütunu, Marcianus\'un tahta çıkışından sonra, şehrin valisi Tatianus diktirdi; 450-452 civarında. İlginç olan şu: sütundan hiçbir Roma ya da Bizans kaynağında söz edilmiyor. Hikâyesi yerinden, üslubundan ve kaidesindeki yazıdan çıkarılıyor.\n\n'
        'Kaidenin kuzey yüzündeki Latince yazıya bakın. Harflerin içi eskiden bronzla doluydu; bronz sonradan söküldü. Yazı şöyle diyor: "Prens Marcianus\'un bu heykeline ve kaidesine bak; vali Tatianus\'un adadığı bir eser." Sütunun tepesindeki Korint başlığının üzerinde bir zamanlar Marcianus\'un bronz heykeli duruyordu. Bazı araştırmacılar, bugün İtalya\'nın Barletta kentinde duran ünlü dev bronz heykelin aslında bu heykel olabileceğini düşünüyor. Başlık kuzey-güney doğrultusunda; heykelin belki de yakındaki Havariyun Kilisesi\'ne bakması için böyle yerleştirildi.\n\n'
        'Peki neden "Kıztaşı"? Kaidenin bir yüzünde bir küreyi taşıyan iki figür var. İmparatorun heykeli kaybolduktan sonra Osmanlı döneminde sütunun en dikkat çeken yanı bu figürlerdi; adın onlardan geldiği düşünülüyor. Fetihten sonra kurulan ilk Türk mahallelerinden biri "Kıztaşı Mahallesi" adını aldı.\n\n'
        'Sütun uzun süre bir evin bahçesinde kaldı. 1908\'deki büyük Çırçır yangınından sonra çevresi temizlendi ve bugünkü görünüşüne kavuştu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kıztaşı',
        'https://tr.wikipedia.org/wiki/K%C4%B1zta%C5%9F%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Column of Marcian',
        'https://en.wikipedia.org/wiki/Column_of_Marcian',
      ),
    ],
  ),
  'osm-w90845402': UzunHikaye(
    metin:
        'Millet Caddesi\'nin güney kenarında, Topkapı\'ya yakın, bir otobüs garajının duvarının içinde kalmış küçük bir Bizans yapısı var: Manastır Mescidi, diğer adıyla Mustafa Çavuş Mescidi.\n\n'
        'Bu küçük yapının kökeni belirsiz. Ne kazılar ne de Orta Çağ kaynakları, onun ilk olarak hangi azize adanmış bir kilise olduğunu kesin olarak söyleyebiliyor. İki ihtimal var.\n\n'
        'Birincisine göre yapı, bugünkü Topkapı\'nın, yani Bizans\'ın Aziz Romanos Kapısı\'nın yakınındaki, Şehit Azizeler Menodora, Metrodora ve Nymphodora\'ya adanmış bir manastırın küçük şapeliydi. 14. yüzyılın ilk yarısında imparatorluk sofrasından sorumlu Phokas Maroulas kiliseyi onarıp Meryem Ana\'ya adadı ve küçük bir manastır kurdu.\n\n'
        'İkincisine göre yapı, Kyra Martha Manastırı\'nın bir ekiydi. Bu manastırı 1268\'de İmparator VIII. Mikhail Palaiologos\'un kız kardeşi Maria kurdu. Maria dul kalınca rahibe oldu, Martha adını aldı ve manastıra bu yeni adını verdi. Manastır Palaiologos hanedanının kişisel mülkü oldu.\n\n'
        'Fetihten kısa süre sonra Fatih Sultan Mehmed\'in çavuşlarından Mustafa yapıyı mescide çevirdi. Mescit bu yüzden onun adıyla anılıyor. Sonradan eklenen ahşap minaresi bugün yok.\n\n'
        '1956-1958\'de cadde açılırken mescidin çevresindeki yapılar yıkıldı ve mescit o zamandan beri ibadete kullanılmıyor. Bugün bir otobüs garajını koruyan duvarın içinde kalıyor; içini görmek için otobüs işletmesinden yazılı izin gerekiyor. Ama dışarıdan, caddeden geçerken bu küçük yapıyı görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Manastır Mescidi',
        'https://tr.wikipedia.org/wiki/Manast%C4%B1r_Mescidi',
      ),
      HikayeKaynagi(
        'Wikipedia: Manastır Mosque, Istanbul',
        'https://en.wikipedia.org/wiki/Manast%C4%B1r_Mosque%2C_Istanbul',
      ),
    ],
  ),
  'osm-w330645373': UzunHikaye(
    metin:
        'Haliç\'e bakan Ayakapı semtinde, yüksek bir bodrumun üstüne oturan, iri gövdeli eski bir yapı var. Gül Camii, Bizans döneminden kalma ve fetihten sonra camiye çevrilmiş bir kilise. Ama hangi kilise olduğu bugün bile tartışılıyor.\n\n'
        'Yapının ne zaman yapıldığı kesin bilinmiyor; 10. ya da 11. yüzyıla tarihleniyor. 16. yüzyılda burayı ziyaret eden Stephan Gerlach\'tan beri yapı, Azize Theodosia Kilisesi olarak tanındı. 20. yüzyılın başında ise bir araştırmacı onu başka bir manastırın, Hayırsever İsa Manastırı\'nın kilisesi saydı. Tartışma sürüyor.\n\n'
        'Theodosia\'nın hikâyesi Bizans\'ın en sert dönemlerinden birine uzanır. İkonaların yasaklandığı ikonoklazma döneminde, Büyük Saray\'ın ana kapısı Halki Kapısı\'nın üstündeki İsa ikonası indirilmek istendi. Theodosia adlı bir kadın buna karşı çıktı ve bu yüzden öldürüldü. Kutsal emanetlerinin bu kiliseye konduğuna inanılır.\n\n'
        'Caminin adı için birkaç rivayet var. Birine göre Türkler İstanbul\'u aldıklarında, Theodosia yortusu yüzünden kiliseyi güllerle süslenmiş buldular ve ona "Gül" adını verdiler. Bir başkasına göre içinde Gül Baba adlı bir zat gömülü. Bir diğer rivayete göre ise IV. Murad döneminde yapılan onarımda kubbesi ve çevresi güle benzediği için bu adı aldı.\n\n'
        'Yapı, tuğla tonozlu bir bodrumun üstüne Yunan haçı planında kuruldu. Doğu tarafında, ortadaki daha geniş olmak üzere üç apsis var. Orta apsis ile sağ yan nef arasındaki ayağın içinde, içinde bir mezar bulunan küçük bir hücre var. Fetihten sonra bir süre tersane deposu olarak kullanıldı, sonra camiye çevrildi.\n\n'
        'Caminin içinde o ayağı arayın. Kimin olduğu bilinmeyen bu mezar, adı tartışılan bu kilisenin bilmecesinin bir parçası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gül Camii',
        'https://tr.wikipedia.org/wiki/G%C3%BCl_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Gül Mosque',
        'https://en.wikipedia.org/wiki/G%C3%BCl_Mosque',
      ),
    ],
  ),
  'osm-n4504319791': UzunHikaye(
    metin:
        'Silivrikapı\'nın birkaç yüz metre dışında, yüksek duvarların ardında, beyaz mermer mezarlarla dolu bir avlu ve bir kilise var. Balıklı Meryem Ana Rum Manastırı\'nın asıl hazinesi ise kilisenin altında: içinde balıkların yüzdüğü kutsal bir kaynak.\n\n'
        'Burada çok eski zamanlardan beri şifalı olduğuna inanılan bir kaynak var. Bizans döneminde bu kaynağın başına "Hayat Veren Kaynak" anlamında Zoodohos Pigi adlı bir kilise yapıldı. Türkçe kaynaklara göre ilk yapıyı 559-560\'ta İmparator I. Justinianus yaptırdı.\n\n'
        'Kilisenin kuruluşunun bir de efsanesi var. Anlatılana göre sonradan imparator olacak I. Leon, henüz bir askerken şehre girmeden önce kendisinden su isteyen kör bir adamla karşılaştı. Bir kadın sesi ona, yakındaki bataklığın suyuyla kör adamın gözlerini ıslatmasını söyledi. Ses, o yere tapınılmak istediğini ve Leon\'un bir gün imparator olacağını da ekledi. Leon dediğini yaptı ve kör adamın gözleri açıldı. İmparator olunca da buraya görkemli bir kilise yaptırdı.\n\n'
        'Balıklı adı da bir efsaneden geliyor. Kaynağın suyu mermer bir havuza akıyor ve havuzda yüzyıllardır balıklar yüzüyor. Geç dönem bir efsaneye göre, 1453\'te şehrin düştüğü gün bir keşiş kaynağın yanında tavada balık kızartıyordu. Bir başka keşiş ona şehrin düştüğünü haber verdi. Keşiş, "Tavadaki balıklar dirilirse inanırım" dedi. Tam o anda balıklar tavadan sıçrayıp kaynağa atladı ve yüzmeye başladı.\n\n'
        'Bizans kilisesi 15. yüzyılın ilk yarısında yıkıldı; ama hastalar kaynağa gelmeye devam etti. 1727\'de kaynağın üstüne küçük bir şapel yapıldı. 1821\'de yeniçeriler şapeli yıktı ve kaynağı zehirledi. 1833\'te bir fermanla kilisenin yeniden yapılmasına izin verildi ve bugünkü kilise 1835\'te açıldı. 6 Eylül 1955 olaylarında kilise de saldırıya uğradı; avludaki patriklerin lahitleri açıldı, kilise ve manastır yakıldı. Hasar daha sonra onarıldı.\n\n'
        'Kilisenin altındaki kaynağa inin. Yıldızlı bir gökyüzünde İsa\'nın resmedildiği kubbenin altında, mermer havuzdaki balıklara bakın: efsaneye göre onlar, bir keşişin tavasından kaçan balıkların torunları.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Balıklı Meryem Ana Rum Manastırı',
        'https://tr.wikipedia.org/wiki/Bal%C4%B1kl%C4%B1_Meryem_Ana_Rum_Manast%C4%B1r%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of St. Mary of the Spring (Istanbul)',
        'https://en.wikipedia.org/wiki/Church_of_St._Mary_of_the_Spring_%28Istanbul%29',
      ),
    ],
  ),
  'osm-w261821356': UzunHikaye(
    metin:
        'Haliç\'in sonunda, surların dışında, bir avlunun etrafında bir cami ve bir türbe var. Eyüp Sultan, İstanbul\'un en kutsal sayılan yerlerinden biri.\n\n'
        'Cami, adını Hz. Muhammed\'in sahabesi ve sancaktarı Ebu Eyyûb el-Ensarî\'den, Türkçe adıyla Eyüp Sultan\'dan alıyor. Ebu Eyyûb, 670\'lerde Arapların Konstantinopolis\'i ilk kuşatması sırasında burada öldüğüne inanılan yaşlı bir sahabeydi.\n\n'
        'Mezarın bulunuşu bir efsaneyle anlatılır. Rivayete göre fetihten sonra Fatih Sultan Mehmed, hocası Akşemseddin\'e Eyüp Sultan\'ın mezarının nasıl bulunacağını sordu. Akşemseddin, "Şu karşı yakadaki tepenin eteğinde bir nur görüyorum. Orayı kazacağız, bir beyaz mermer çıkacak; Eyüp Sultan orada olmalıdır" dedi. Kazılan yerde "Bu, Halid bin Zeyd\'in kabridir" yazılı beyaz bir mermer bulundu. Mezarın baş ve ayak ucuna iki fidan dikildi. Fatih alanın çevrilmesini emretti ve fetihten sadece beş yıl sonra, 1458\'de, buraya bir külliye yaptırdı.\n\n'
        'Bu cami Osmanlı padişahları için özeldi. Yeni bir padişah tahta çıktığında, "Cülus Yolu" denen yoldan geçerek buraya gelir ve Osman Gazi\'nin kılıcını kuşanırdı. Bu kılıç kuşanma töreni, Osmanlı\'da taç giyme töreninin yerini tutuyordu.\n\n'
        'Bugün gördüğünüz cami Fatih\'in yaptırdığı cami değil. 18. yüzyılın başında III. Ahmed iki minareyi yeniden yaptırdı. Yüzyılın sonunda cami, muhtemelen bir deprem yüzünden harap hâldeydi; III. Selim 1798\'de minareler dışındaki bütün yapının yıkılıp yeniden yapılmasını emretti. Yeni cami 7 Temmuz 1800\'de tamamlandı. Doğudaki minare 1822\'de II. Mahmud tarafından yeniden yapıldı.\n\n'
        'Türbe, caminin girişinin karşısında, avlunun kuzey tarafında. İçinde Hz. Muhammed\'e ait olduğuna inanılan kutsal emanetler ve I. Ahmed, I. Mahmud ve III. Selim\'in yaptırdığı kitabeler var. Avludaki çeşmelerin yanındaki ağaçlara bakın: rivayete göre Fatih, mezarın başına dikilen fidanları buraya, çeşmelerin yanına taşıttı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Eyüp Sultan Camii',
        'https://tr.wikipedia.org/wiki/Ey%C3%BCp_Sultan_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Eyüp Sultan Mosque',
        'https://en.wikipedia.org/wiki/Ey%C3%BCp_Sultan_Mosque',
      ),
    ],
  ),
  'osm-r7318154': UzunHikaye(
    metin:
        'Boğaz\'ın en dar yerinde, Avrupa yakasında, yamaca tırmanan dev kuleleri ve surlarıyla bir hisar var. Rumeli Hisarı, İstanbul\'un fethinin ilk hamlesiydi. Eski adlarından biri her şeyi anlatır: Boğazkesen.\n\n'
        'Fatih Sultan Mehmed, babası II. Murad\'ın İstanbul kuşatmasında Bizans donanmasının Boğaz\'ı kapatmasıyla zorlandığını biliyordu. Karadeniz\'den şehre gelebilecek yardımı kesmek için Boğaz\'ın en dar yerini seçti. Burada iki yaka arası sadece 698 metre. Karşı kıyıda Anadolu Hisarı zaten duruyordu.\n\n'
        'Yapım 1452 Mart\'ının sonunda başladı. Kereste İzmit ve Karadeniz Ereğli\'den, taşlar Anadolu\'dan getirildi. Fatih, deniz kenarındaki üç büyük kulenin yapımını paşalarına verdi; paşalar kendi imkânlarıyla yaptırdılar. Kuleler bu yüzden onların adını taşır: Saruca Paşa, Zağanos Paşa ve Halil Paşa kuleleri. Burçların ve geri kalanın yapımını ise padişah üstlendi. Bizanslı tarihçi Dukas inşaatta bin ustanın çalıştığını yazar. Bu dev hisar sadece doksan gün gibi kısa bir sürede tamamlandı.\n\n'
        'Kulelerin ölçüleri insanı şaşırtır. Saruca Paşa Kulesi 28 metre yüksekliğinde ve duvarları 7 metre kalınlığında. Zağanos Paşa Kulesi\'nin çapı 26,70 metre. Hisar, 13 burç ve onları bağlayan surlarla yaklaşık 32 bin metrekarelik bir alana yayılıyor. Karşıdaki Anadolu Hisarı ile birlikte Boğaz\'daki deniz trafiğini tamamen kontrol etti ve bir yıl sonra İstanbul\'un fethine giden yolu açtı.\n\n'
        'Fetihten sonra hisar bir süre garnizon olarak kaldı; Saruca Paşa Kulesi bir dönem hapishane oldu. 1509 depreminde büyük hasar gördü ve hemen onarıldı. 18. yüzyıldan sonra askerî önemini tamamen yitirdi. 1950\'lerdeki restorasyonda, yıkılmış Boğazkesen Mescidi\'nin yerine bir açık hava tiyatrosu yapıldı; tiyatro sanatçısı Muhsin Ertuğrul\'un isteğiyle amfitiyatroya çevrildi. 1989\'da başlayan Rumeli Hisarı Konserleri, burayı yıllarca İstanbul\'un en sevilen yaz mekânlarından biri yaptı.\n\n'
        'Bugün hisar bir açık hava müzesi. Bahçede toplar, gülleler ve Haliç\'i kapattığı söylenen zincirin bir parçası sergileniyor. Surların üstüne çıkın ve karşı kıyıdaki Anadolu Hisarı\'na bakın: 1452\'de bu iki hisar arasından izinsiz bir gemi geçemezdi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rumeli Hisarı',
        'https://tr.wikipedia.org/wiki/Rumeli_Hisar%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Rumelihisarı',
        'https://en.wikipedia.org/wiki/Rumelihisar%C4%B1',
      ),
    ],
  ),
  'osm-w329233993': UzunHikaye(
    metin:
        'Ayvansaray\'da, yüksek duvarların ardındaki bir bahçenin içinde, küçük bir kilise ve kutsal bir kaynak var. Bugün mütevazı görünen bu yer, Bizans\'ın son yüzyıllarında Ayasofya\'dan bile önemli sayılan bir tapınağın yerinde duruyor: Vlaherna Meryem Ana Kilisesi.\n\n'
        '450\'de İmparatoriçe Aelia Pulheria, surların dışında, altıncı tepenin eteğindeki kutsal bir kaynağın, yani bir ayazmanın yanında bir kilise yaptırmaya başladı. Pulheria 453\'te öldü; kiliseyi eşi İmparator Markianos tamamladı. Ardından İmparator I. Leon yanına bir şapel ekletti ve buraya Filistin\'den getirilen, Meryem\'e ait olduğuna inanılan örtü ve elbiseyi koydurdu. Bu kutsal emanetler kiliseyi Bizans\'ın en önemli hac yerlerinden biri yaptı.\n\n'
        'Kilisenin bir de ünlü ikonası vardı. Bu ikonada Meryem cepheden, tam boy, ellerini iki yana açmış olarak görünürdü. Bizanslılar Meryem\'i şehrin koruyucusu sayıyordu ve bu kilise de onun en önemli evlerinden biriydi. Kilise zamanla Vlaherna Sarayı\'nın yakınında kaldı ve 11. yüzyılda imparatorluğun yönetim işlerinin de yürütüldüğü bir merkez oldu.\n\n'
        'Kilisenin talihi yangınlarla değişti. 1070\'te yandı ve IV. Romanos tarafından yeniden yapıldı. 1434\'te yeniden yandı ve bu kez hiç onarılmadı. 1545\'te buraya gelen bilgin Pierre Gilles, kilisenin arsasında Çingenelerin yaşadığını yazdı. Bugünkü küçük kilise ancak 1860\'ta yapıldı; içindeki kitabeye göre 13 Ocak 1860\'ta ibadete açıldı. 6-7 Eylül 1955 olaylarında zarar gördü ve sonra onarıldı.\n\n'
        'Kutsal emanetlerin hiçbiri bugün burada değil. Türkçe kaynaklara göre İsa\'nın kefeninden bir parça 13. yüzyılın başındaki Latin istilası sırasında Torino\'ya götürüldü. Aziz Luka\'nın yaptığına inanılan Meryem ikonası 1375\'te Sümela Manastırı\'na götürüldü. Meryem\'in kemeri ise Aynaroz\'daki manastırlardan birine hediye edildi.\n\n'
        'Kilisenin bahçesindeki ayazmaya gidin. Bin beş yüz yıl önce bir imparatoriçenin bu kaynağın başında başlattığı kilise yok artık, ama kaynak hâlâ akıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Panagia Vlaherna Meryem Ana Ayazması',
        'https://tr.wikipedia.org/wiki/Panagia_Vlaherna_Meryem_Ana_Ayazmas%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of St. Mary of Blachernae',
        'https://en.wikipedia.org/wiki/Church_of_St._Mary_of_Blachernae',
      ),
    ],
  ),
  'osm-r7534888': UzunHikaye(
    metin:
        'Üsküdar\'da, Çamlıca Tepesi\'nin üstünde, altı minaresiyle şehrin birçok yerinden görülen büyük bir cami yükseliyor. Büyük Çamlıca Camii, Cumhuriyet tarihinin en büyük camisi.\n\n'
        'Tepenin hikâyesi caminin hikâyesinden eski. Çamlıca Tepesi, şehrin en yüksek noktalarından biri ve tepede radyo ve televizyon antenleri vardı. 2010\'da tepeye yeni bir anten için uluslararası bir proje yarışması açılmak istendi; Mimarlar Odası tepenin tarihî ve doğal bir miras alanı olduğunu söyleyerek yapılaşmaya karşı çıktı ve yarışma onaylanmadı. 2012\'de tepeye bütün İstanbul\'dan görülebilecek bir cami yapılacağı duyuruldu ve proje tartışmalarla birlikte ilerledi.\n\n'
        'Cami inşaatı 2013\'te başladı. İlk namaz 7 Mart 2019\'da, Regaip Kandili\'ne denk gelen günde kılındı; resmî açılış 3 Mayıs 2019\'da yapıldı. Açılışa birçok ülkeden devlet adamı katıldı.\n\n'
        'Caminin ölçüleri büyük. 57.500 metrekarelik bir alana yayılan cami, aynı anda 63.000 kişi alabiliyor; kaynaklara göre bir deprem durumunda 100.000 kişiye kadar sığınak olabiliyor. Altı minaresi var. Külliyede bir müze, bir sanat galerisi, bir kütüphane, bin kişilik bir konferans salonu, sekiz sanat atölyesi ve büyük bir otopark bulunuyor. İngilizce kaynaklara göre caminin maliyeti yaklaşık 110 milyon dolar.\n\n'
        'Caminin avlusundan şehre doğru bakın. Tepenin yüksekliği sayesinde bir yanınızda Boğaz, öbür yanınızda Marmara ve uzakta Tarihi Yarımada\'nın siluetini görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çamlıca Camii',
        'https://tr.wikipedia.org/wiki/%C3%87aml%C4%B1ca_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Çamlıca Mosque',
        'https://en.wikipedia.org/wiki/%C3%87aml%C4%B1ca_Mosque',
      ),
    ],
  ),
  'osm-w498861869': UzunHikaye(
    metin:
        'Beşiktaş iskelesinin yanında, Barbaros Hayreddin Paşa\'nın anıtının ve türbesinin hemen yanında büyük bir müze var. İstanbul Deniz Müzesi, Türkiye\'nin denizcilik alanındaki en büyük müzesi ve ülkenin ilk askerî müzesi.\n\n'
        'Müze 1897\'de, Bahriye Nazırı Bozcaadalı Hasan Hüsnü Paşa\'nın emriyle, Kasımpaşa\'daki Osmanlı tersanesinde küçük bir binada kuruldu. İlk yıllarında düzenli bir sergisi yoktu, bir depo gibiydi. 1914\'te Bahriye Nazırı Cemal Paşa müzenin başına ressam ve deniz yüzbaşısı Ali Sami Boyar\'ı getirdi. Boyar, Türk gemilerinin modellerini yapan bir atölye ve mankenlerin yapıldığı bir atölye kurarak bugünkü müzeciliğin temelini attı.\n\n'
        'Müze savaşlardan da etkilendi. İkinci Dünya Savaşı başlayınca eserler korunmak için Anadolu\'ya taşındı. Savaştan sonra İstanbul\'a döndüler ve müze 27 Eylül 1948\'de Dolmabahçe Camii\'nin külliyesinde açıldı. 1961\'de bugünkü yerine, Barbaros\'un türbesinin yanına taşındı. Yeni sergi binası 2008\'de yapılmaya başlandı ve müze 4 Ekim 2013\'te yeniden açıldı.\n\n'
        'Koleksiyonda yaklaşık 20.000 eser var: saltanat kayıkları, bahriyeli kıyafetleri, el yazmaları, gemi modelleri, sancaklar, haritalar, tablolar, tuğralar, seyir aletleri, gemi baş figürleri ve silahlar. Ama müzenin yıldızı bir kadırga. Tarihî Kadırga, 16. yüzyılın sonu ile 17. yüzyıl arasında yapılmış bir Osmanlı savaş gemisi. Radyokarbon ve ağaç halkası incelemeleri yapım tarihini bu dönemde gösteriyor. Dünyada özgün hâliyle ayakta kalan tek kadırga bu; ayrıca bakımı kesintisiz sürmüş en eski ahşap gemi gövdesi olarak biliniyor.\n\n'
        'Saltanat kayıklarının salonuna girin ve o uzun, ince teknelere bakın. Bu kayıklar, Boğaz\'da padişahları taşıyan yüzen saraylar gibiydi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Deniz Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_Deniz_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Istanbul Naval Museum',
        'https://en.wikipedia.org/wiki/Istanbul_Naval_Museum',
      ),
    ],
  ),
  'osm-w865322627': UzunHikaye(
    metin:
        'Taksim Meydanı\'nın kenarında, İstiklal Caddesi\'nin başında, İstanbul\'un en yeni büyük camilerinden biri duruyor: Taksim Camii. Karşısında Atatürk Kültür Merkezi, hemen önünde 1731\'de I. Mahmud\'un yaptırdığı taş su dağıtım yapısı Taksim Maksemi var.\n\n'
        'Bu caminin yapılması yarım yüzyıldan uzun sürdü. Taksim\'de bir cami yapma fikri 1950\'lerden ve 1960\'lardan beri gündemdeydi. 1977\'de imar planında alan cami olarak belirlendi, ama Danıştay 1983\'te projeyi "kamu yararına olmadığı" gerekçesiyle durdurdu. Proje 1980\'lerde ve 1990\'larda yeniden gündeme geldi. Taksim, Cumhuriyet ve laiklikle özdeşleşmiş bir meydan olduğu için proje her zaman tartışıldı ve mahkemelere taşındı. 2013 Gezi Parkı protestolarında da gündemdeki konulardan biriydi.\n\n'
        'Yıllar içinde farklı tasarımlar hazırlandı. Bunlardan biri, mimar Ahmet Vefik Alp\'in "Taksim Cumhuriyet Camisi ve Dinler Müzesi" projesiydi; bu proje 2012\'de Uluslararası Mimarlar Birliği\'nden ödül aldı.\n\n'
        'Sonunda mimarlar Şefik Birkiye ve Selim Dalaman\'ın tasarımı Ocak 2017\'de koruma kurulundan onay aldı. İnşaat Şubat 2017\'de başladı ve dört yıl sürdü. Cami 28 Mayıs 2021\'de Cumhurbaşkanı Recep Tayyip Erdoğan\'ın katıldığı bir cuma namazıyla ibadete açıldı.\n\n'
        'Cami Art Deco üslubunda tasarlandı ve aynı anda 3000 kişi alabiliyor. İstiklal Caddesi\'nin öbür yanında Aya Triada Rum Ortodoks Kilisesi duruyor; bu köşede bir cami, bir kilise ve Cumhuriyet Anıtı birkaç adım mesafede.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Taksim Camii',
        'https://tr.wikipedia.org/wiki/Taksim_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Taksim Mosque',
        'https://en.wikipedia.org/wiki/Taksim_Mosque',
      ),
    ],
  ),
  'osm-r15977901': UzunHikaye(
    metin:
        'Üsküdar\'da, şehre hâkim Toptaşı sırtında, Mimar Sinan\'ın son büyük külliyelerinden biri duruyor: Atik Valide Camii, diğer adıyla Eski Valide Camii. Adı "eski anne camisi" demek.\n\n'
        'Camiyi, Sultan II. Selim\'in eşi ve III. Murad\'ın annesi Nurbanu Sultan yaptırdı. İngilizce kaynaklara göre Venedik doğumlu olan Nurbanu, "Kadınlar Saltanatı" denen dönemde haremden imparatorluk yönetiminde etkili olan ilk valide sultandı. Külliye, Mimar Sinan\'ın yaptığı, eksiksiz ve tek parça kalabilmiş son külliye kabul ediliyor.\n\n'
        'Caminin hikâyesi, Nurbanu\'nun yükselişiyle birlikte büyüyor. 1571\'de tek minareli küçük bir cami olarak planlandı. Sinan o yıllarda Edirne\'de Selimiye Camii\'ni yaptığı için ilk aşamayı başka bir saray mimarı yönetti; bu aşama 1574\'te bitti. Aynı yıl oğlu III. Murad tahta çıkınca Nurbanu valide sultan oldu. 1577-1578\'de camiye ikinci bir minare ve çift revak eklendi; bunun Nurbanu\'nun yükselen konumunun bir sonucu olduğu düşünülüyor. Nurbanu 1583\'te öldü. Üçüncü ve son aşama onun ölümünden sonra, 1584-1586 arasında yapıldı; cami iki yana doğru genişletildi. Bu son genişletmeyi Türkçe kaynaklar Sinan\'ın öğrencisi Davud Ağa\'ya bağlıyor.\n\n'
        'Külliye çok genişti: cami, medrese, darülhadis, darülkurra, sıbyan mektebi, tekke, darüşşifa, misafirhane ve çifte kervansaraydan oluşan bir imaret, bir de hamam. Medresenin on beş odası öğrencilere, ikisi yardımcı hocalara, biri de kapıcıya ayrılmıştı.\n\n'
        'İçeriye girince mihrap tarafındaki İznik çinilerine bakın. Mihrap sofasındaki çini yazı kuşağı ve son cemaat yerindeki pencere alınlıklarındaki celi sülüs yazılar, Şeyh Hamdullah ekolünün önemli hattatlarından Hasan Üsküdari\'nin elinden çıkma. II. Mahmud döneminde eklenen, eski İstanbul evlerini andıran hünkâr kasrının ayrı bir girişi var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Eski Valide Camii',
        'https://tr.wikipedia.org/wiki/Eski_Valide_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Atik Valide Mosque',
        'https://en.wikipedia.org/wiki/Atik_Valide_Mosque',
      ),
    ],
  ),
  'osm-w498861735': UzunHikaye(
    metin:
        'Ortaköy iskele meydanında, Boğaz\'ın tam kıyısında, arkasında Boğaziçi Köprüsü\'yle İstanbul\'un en çok fotoğraflanan manzaralarından birini oluşturan bir cami duruyor: Büyük Mecidiye Camii, herkesin bildiği adıyla Ortaköy Camii.\n\n'
        'Yerinde önce 1720\'de yapılmış küçük bir cami vardı; o cami 1731\'de Patrona Halil İsyanı sırasında harap oldu. Bugünkü camiyi Sultan Abdülmecid yaptırdı. Yapım tarihi kaynaklara göre değişiyor: 1853, 1854 ya da 1856. Mimarları, yakındaki Dolmabahçe Sarayı\'nı ve Dolmabahçe Camii\'ni de tasarlayan Balyan ailesi; bazı kaynaklar yalnızca Nigoğos Balyan\'ı, bazıları baba oğul Garabet ve Nigoğos Balyan\'ı anıyor.\n\n'
        'Cami, bütün selatin camileri gibi bir ibadet bölümü ve bir hünkâr bölümünden oluşuyor. Neobarok üslupta; Balyanlar o dönemin Avrupa akımlarını Osmanlı ayrıntılarıyla karıştırdı. Geniş ve yüksek pencereler, Boğaz\'ın değişen ışığını içeri taşıyacak biçimde tasarlandı. Duvarlar beyaz kesme taştan.\n\n'
        'İçeri girince başınızı kaldırın: tek kubbenin duvarları pembe mozaikle kaplı. Mihrap mozaik ve mermerden, minber ise somaki kaplı mermerden, ince bir işçilikle yapılmış.\n\n'
        'Bu zarif cami statik açıdan çok narin ve tarihi boyunca defalarca onarıldı. 1894 depreminde büyük zarar gördü; 1909\'daki onarımda eski yivli minarelerin yerine yivsiz minareler yapıldı. Tuğladan yapılan kubbesi zamanla çatladı; 1960\'larda bina eğilmeye başlamıştı ve kubbe çökmek üzereydi. Temeli güçlendirildi, kubbe betonla yeniden yapıldı ve cami 1969\'da yeniden açıldı. 1984\'te bir yangın geçirdi. Son büyük restorasyon 2011-2014 arasında yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Mecidiye Camii',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_Mecidiye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Ortaköy Mosque',
        'https://en.wikipedia.org/wiki/Ortak%C3%B6y_Mosque',
      ),
    ],
  ),
  'osm-w571713421': UzunHikaye(
    metin:
        'İstiklal Caddesi\'nde, Çiçek Pasajı ile Solakzade Sokağı arasında, bugün bir iş hanı olan bir bina var. Burası bir zamanlar Avrupa\'nın ve Orta Doğu\'nun en lüks otellerinden biriydi: Tokatlıyan Oteli.\n\n'
        'Hikâye bir lokantacıyla başlıyor. Tokatlı Ermeni Mıgırdiç Efendi, Tokat\'tan İstanbul\'a geldi ve "Tokatlı" anlamına gelen Tokatlıyan soyadını aldı. Kapalıçarşı\'da lokanta işletiyordu. Bu arsa Üç Horan Ermeni Kilisesi\'ne aitti; burada önce Şark Tiyatrosu vardı. Tiyatro binası 1892\'de yanınca Mıgırdiç Efendi kilise vakfına başvurdu ve aynı yerde Cafe-Restaurant Splendide adıyla bir lokanta açtı. Lokantanın açılış tarihi için kaynaklar farklı yıllar veriyor.\n\n'
        'Kirayı ödemekte zorlanınca Tokatlıyan, vakıfla anlaşıp lokantayı otele dönüştürdü. 160 odalı otel, mimar Alexandre Vallaury\'nin elinden çıktı. Önce Hotel Splendide adıyla açıldı, sonra "Hotel M. Tokatlıyan" adını aldı. Neoklasik bina önce dört katlı ve kubbeliydi; sonradan üstüne iki kat çıkıldı. Eşyaları Avrupa\'dan getirildi. Otelin kendine ait armasını taşıyan gümüş takımları efsaneleşti. Girişteki kafe, caddeden geçenleri izlemek için şehrin en sevilen yerlerinden biriydi. Otel, İstanbul\'un Pera Palas\'tan sonraki en büyük oteliydi.\n\n'
        'Konuk listesi etkileyiciydi. 1929\'da Rusya\'dan sürgün edilen Lev Troçki burada kaldı. Şarkıcı Josephine Baker, Arabistanlı Lawrence ve edebiyat kuramcısı Leo Spitzer otelin ünlü konuklarındandı. Mustafa Kemal de Tokatlıyan otellerine birkaç kez uğradı; İngilizce kaynaklara göre en sevdiği oteldi. İşgal yıllarında otelde İngiliz, Fransız ve İtalyan subaylar kaldı.\n\n'
        '1919\'da işletme Tokatlıyan\'ın damadına geçti. Mıgırdiç Efendi hayatının geri kalanını Fransa\'nın Nice kentinde geçirdi. Otel sonraki yıllarda borçlar yüzünden el değiştirdi, 1950\'lerin başında adı "Konak" oldu ve 1958\'de boşaltılıp iş hanına dönüştürüldü. Otelin Tarabya\'daki görkemli yazlık şubesi ise 1954\'te yanarak yıkıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tokatlıyan Oteli',
        'https://tr.wikipedia.org/wiki/Tokatl%C4%B1yan_Oteli',
      ),
      HikayeKaynagi(
        'Wikipedia: Tokatlıyan Hotels',
        'https://en.wikipedia.org/wiki/Tokatl%C4%B1yan_Hotels',
      ),
    ],
  ),
  'osm-n6525497699': UzunHikaye(
    metin:
        'Moda\'da, İstanbul\'un tanınmış özel tiyatrolarından biri var: Oyun Atölyesi.\n\n'
        'Tiyatroyu 1999\'da oyuncular Haluk Bilginer ve Zuhal Olcay kurdu. İkisi daha önce kurucuları arasında oldukları Tiyatro Stüdyosu\'ndan ayrılmışlardı. Topluluk ilk oyununu Kadıköy Halk Eğitim Merkezi\'nde sahneledi: Steven Berkoff\'un Türkiye\'de ilk kez oynanan "Dolu Düşün Boş Konuş" oyunu. Bu oyunla Zuhal Olcay hem Afife Tiyatro Ödülleri\'nde hem Avni Dilligil Tiyatro Ödülleri\'nde ödül aldı. Zuhal Olcay sonradan Haluk Bilginer\'den boşanınca topluluktan ayrıldı.\n\n'
        'Oyun Atölyesi\'nin repertuvarı Shakespeare ağırlıklı. "Othello", "Atinalı Timon", "Hırçın Kız", "Macbeth", "Antonius ile Kleopatra" ve "Kral Lear" sahnede oynanan Shakespeare oyunlarından bazıları. 2009\'da "7" adlı bir Shakespeare müzikali de sahnelendi. Moliere\'in "Cimri"si, Edward Albee\'nin "Kim Korkar Hain Kurttan?"ı, Arthur Miller\'ın "Köprüden Görünüş"ü ve Georg Büchner\'in "Woyzeck"i de oynanan oyunlar arasında. Topluluk "Testosteron" gibi komedileri ve çocuk oyunlarını da sahneledi.\n\n'
        'Oyunları ve oyuncuları yıllar içinde Afife ve Sadri Alışık gibi tiyatro ödüllerini birçok kez kazandı. Moda\'da yürürken o akşam sahnede ne oynandığına bir bakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Oyun Atölyesi',
        'https://tr.wikipedia.org/wiki/Oyun_At%C3%B6lyesi',
      ),
    ],
  ),
  'osm-n5506396363': UzunHikaye(
    metin:
        'Beyoğlu\'nda, Türkiye Yahudilerinin beş asırlık hikâyesini anlatan bir müze var: 500. Yıl Vakfı Türk Musevileri Müzesi.\n\n'
        'Müzenin adı bir yıl dönümünden geliyor. Sefarad Yahudileri İspanya\'dan Osmanlı topraklarına gelmişti. Bu gelişin 500. yılını kutlamak için 1989\'da 113 Türk vatandaşı, Yahudiler ve Müslümanlar birlikte, 500. Yıl Vakfı\'nı kurdu. Müze fikrini sonradan müzenin küratörü olan Naim Güleryüz ortaya attı; müze Kamhi ailesinin desteğiyle 25 Kasım 2001\'de açıldı.\n\n'
        'Müze önce Galata\'daki tarihi Zülfaris Sinagogu\'nda açıldı. Orada 1671\'de bir sinagog olduğuna dair kanıt var; temelleri Ceneviz döneminde de bir yapı olduğunu düşündürüyor. "Zülfaris" adının Farsça "gelinin perçemi" anlamına gelen "Zülf-ü Arus"tan geldiği düşünülüyor. Bugünkü bina büyük olasılıkla 1823\'te eski temellerin üzerine yeniden yapıldı. Zülfaris\'te son düğün 1983\'te yapıldı; cemaat azalınca sinagog 1985\'te vakfa devredildi. Müze Eylül 2015\'te Şişhane\'deki Neve Şalom Sinagogu\'nun yanına taşındı ve 14 Ocak 2016\'da yeni yerinde açıldı.\n\n'
        'Müze üç bölümden oluşuyor. İlki MÖ 4. yüzyıldan bugüne Anadolu\'daki Yahudi tarihini anlatıyor; Türk Yahudi basınına ait gazeteler ve matbaa objeleri de burada. Neve Şalom Sinagogu ile müzeyi birbirine bağlayan midraş holünden, sinagogda yapılan sünnet, düğün ve bar mitsva gibi törenleri canlı olarak izlemek mümkün. Dinî objeler bölümü, 1982\'de kapanan Apollon Sinagogu\'ndan getirilen midraşla canlandırıldı. Etnografya bölümünde ise doğumdan ölüme yaşam döngüsü; bayramlar, yemekler, müzik ve Ladino (Judeo-Espanyol) dili anlatılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: 500. Yıl Vakfı Türk Musevileri Müzesi',
        'https://tr.wikipedia.org/wiki/500._Y%C4%B1l_Vakf%C4%B1_T%C3%BCrk_Musevileri_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Jewish Museum of Turkey',
        'https://en.wikipedia.org/wiki/Jewish_Museum_of_Turkey',
      ),
    ],
  ),
  'osm-n5113620695': UzunHikaye(
    metin:
        'Gülhane Parkı\'nın içinde, eski Has Ahırlar binasında bir müze var: İstanbul İslam Bilim ve Teknoloji Tarihi Müzesi. Müze 25 Mayıs 2008\'de açıldı.\n\n'
        'Müzeyi, Frankfurt Üniversitesi öğretim üyesi bilim tarihçisi Prof. Dr. Fuat Sezgin hazırladı. Müzede, 9. ve 16. yüzyıllar arasında Müslüman bilginlerin geliştirdiği bilim ve teknoloji aletlerinin modelleri sergileniyor. Bu modeller Frankfurt\'taki Johann Wolfgang Goethe Üniversitesi\'ne bağlı Arap-İslam Bilimleri Tarihi Enstitüsü\'nde, dönemin kitaplarındaki tarif ve çizimlerden yola çıkılarak yapıldı.\n\n'
        'Burada şunu bilmekte fayda var: sergilenenlerin çok azı özgün eser; çoğu yeniden yapılmış modeller. İngilizce kaynaklara göre bazı modeller tamamen tasarlanmış; bazıları el yazmalarındaki benzer cihaz çizimlerine dayanıyor ve bu cihazların gerçekten yapılıp yapılmadığı bilinmiyor.\n\n'
        'Müze on iki bölümden oluşuyor: astronomi, saat ve denizcilik, savaş teknolojisi, tıp, madencilik, fizik, matematik ve geometri, mimari ve şehircilik, kimya ve optik, coğrafya ve diğerleri. Duvarlarda yabancı düşünürlerin İslam dünyasındaki bilim üzerine sözleri yazılı. Bunlardan biri Alman yazar Goethe\'ye ait: "Bu harikulade akılların meyvelerinden nasibimizi almak istiyorsak, kendimizi doğuya kavuşturalım, onun kendisinin bize gelemeyeceğine göre."\n\n'
        'Gülhane\'de yürürken bir mola verip, yüzyıllar önce gökyüzünü ölçmek ve zamanı saymak için düşünülmüş aletlere bakabilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İslam Bilim ve Teknoloji Tarihi Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0slam_Bilim_ve_Teknoloji_Tarihi_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Istanbul Museum of the History of Science and Technology in Islam',
        'https://en.wikipedia.org/wiki/Istanbul_Museum_of_the_History_of_Science_and_Technology_in_Islam',
      ),
    ],
  ),
  'osm-w917106133': UzunHikaye(
    metin:
        'Kadıköy\'de, Osmanağa\'da, dükkânların arasında küçük bir taş çeşme duruyor: Hasan Rıza Paşa Çeşmesi. Hasan Rıza Paşa onu 1845 ya da 1846\'da yaptırdı.\n\n'
        'Çeşme klasik Osmanlı mimarisine uygun, küfeki taşı ve tuğla hatıllı duvarlarla yapılmış. Ön cephesinin ortasındaki basık kemerli nişin içinde mermer bir ayna taşı ve bir musluk var. Üstteki mermer kitabeye bakın: yapılışını anlatan dört satırlık bir yazı kabartma olarak işlenmiş. Arkadaki yüksek yapı bir su terazisi; yüksekliği yaklaşık 7,8 metre.\n\n'
        'Bu çeşmenin son elli yılı bir şehir hikâyesi gibi. 1970\'lerden itibaren çevresindeki dükkânların yaptığı eklemelerle zarar gördü ve işlevini yitirdi. Bir süre seyyar bir kitapçı çeşmenin teknesini kitap sergilemek, su deposunu da kitap deposu olarak kullandı. Kitapçı gidince çeşme çöp biriktirilen bir yere döndü.\n\n'
        'Kadıköy Belediyesi 2011\'de bir restorasyon projesi hazırladı. Çalışmalar Mart 2014\'te bitti. Doldurulmuş teknesi açıldı, şehrin su şebekesine yeniden bağlandı ve pirinç bir musluk takıldı. Çimento sıvalar kaldırılıp yerine geleneksel Horasan harcı kullanıldı. Böylece yaklaşık 170 yıllık çeşme yeniden su vermeye başladı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hasan Rıza Paşa Çeşmesi (Osmanağa)',
        'https://tr.wikipedia.org/wiki/Hasan_R%C4%B1za_Pa%C5%9Fa_%C3%87e%C5%9Fmesi_%28Osmana%C4%9Fa%29',
      ),
    ],
  ),
  'osm-w312748715': UzunHikaye(
    metin:
        'Fatih\'te, Cerrahpaşa\'da, çam ve çınar ağaçlarıyla dolu bir avlunun ortasında bir cami duruyor: Hekimoğlu Ali Paşa Camii. Klasik Osmanlı mimarisinin son büyük eseri sayılıyor.\n\n'
        'Camiyi, 1730\'lardan 1750\'lere kadar üç kez sadrazamlık yapan Hekimoğlu Ali Paşa yaptırdı. Cami 1734-1735\'te tamamlandı. Mimarları Çuhadar Ömer Ağa ile Hacı Mustafa Ağa.\n\n'
        'Cami bir geçiş döneminde yapıldı. Planı 16. yüzyıl camilerini örnek alan klasik bir plan, ama zamanın yeni eğilimlerinden izler de taşıyor. Bir sonraki on yılda Osmanlı barok üslubu başlayacaktı. Merkezi kubbesi, altıgen biçiminde dizilmiş altı ayağa oturuyor; bu düzeni kullanan son klasik cami bu. Beşer sıra halinde dizilmiş pencerelerin sayısı yüzü aşıyor.\n\n'
        'Cami bir külliyenin parçası: tekke, türbe, şadırvan, kütüphane, sebil ve çeşme. Ana kapının üstündeki bölüm kütüphaneydi; kitapları sonradan Süleymaniye Kütüphanesi\'ne taşındı. Şadırvanın hemen arkasında Ali Paşa\'nın iki kubbeli türbesi var. Sağdaki kubbenin altında Hekimoğlu Ali Paşa, eşi Muhsine Hatun ve ailesi; soldakinin altında tekkenin şeyhleri yatıyor. İki caddenin köşesindeki dilimli, beş pencereli sebili de kaçırmayın.\n\n'
        'İçeride iki şeye bakın. Sol duvarda bir Kâbe resmi, sağ duvarda ise 16 parçadan oluşan, Kâbe\'yi gösteren bir çini pano var; İstanbul\'da Kâbe tasvirli çini pano bulunan cami sayısı çok az. Minarenin kaidesinde de Halifezade İsmail\'in yaptığı bir güneş saati duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hekimoğlu Ali Paşa Camii',
        'https://tr.wikipedia.org/wiki/Hekimo%C4%9Flu_Ali_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Hekimoğlu Ali Pasha Mosque',
        'https://en.wikipedia.org/wiki/Hekimo%C4%9Flu_Ali_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w498785039': UzunHikaye(
    metin:
        'Balat\'ta, Mahkemealtı Caddesi\'nde, düz kiremit çatılı, mütevazı bir cami duruyor. Ferruh Kethüda Camii, diğer adıyla Balat Camii, bir Mimar Sinan eseri. Dışarıdan bakınca fark edilmez, ama çatının altında dışarıdan görünmeyen bir kubbe saklı.\n\n'
        'Cami 1562-1563\'te, Kanuni Sultan Süleyman\'ın sadrazamı Semiz Ali Paşa\'nın kethüdası, yani kâhyası Ferruh Ağa tarafından Sinan\'a yaptırıldı. 16. yüzyılda birçok yönetici kendi saray ve konaklarının bahçesine Halvetiler için tekke yaptırıyordu; bu da onlardan biri. Vakfiyesine göre tekke, Ferruh Ağa\'nın sarayının karşısına yapıldı. Ferruh Ağa\'nın mezarı caminin önündeki hazirede.\n\n'
        'Cami, Halveti tarikatının Sünbüli koluna ait bir tekkenin zikir salonu olarak da kullanıldı ve bu yüzden Balat Tekkesi diye bilindi. Tekkenin ilk üç şeyhi buradaki görevlerinden sonra tarikatın merkezi olan Koca Mustafa Paşa Tekkesi\'ne geçti; bu tekke, o merkeze giden yolun son basamağıydı.\n\n'
        'Caddenin adının da bir hikâyesi var. Külliyede, caminin avlusundaki bir binada Balat Şeriye Mahkemesi çalışıyordu. Cadde "Mahkemealtı" adını buradan aldı. Külliyenin öbür yapıları yıkıldı; yalnızca cami ve çeşme kaldı.\n\n'
        'Kıble duvarında bir güneş saati var. Mihrap, 18. yüzyılın başında Tekfur Sarayı\'ndaki atölyelerde yapıldığı düşünülen çinilerle kaplı. Evliya Çelebi\'ye göre kuzey duvarında hac yolundaki menzilleri gösteren manzara resimleri vardı, ama bunlar bugün yok. Cami 1925\'ten sonra uzun süre kapalı kaldı; 1960\'ta onarılıp yeniden açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ferruh Kethüda Camii',
        'https://tr.wikipedia.org/wiki/Ferruh_Keth%C3%BCda_Camii',
      ),
    ],
  ),
  'osm-w1217159413': UzunHikaye(
    metin:
        'Topkapı\'da, surların dışında, E-5 yolunun kenarında, içi çinilerle bezeli küçük bir külliye var: Takkeci İbrahim Ağa Külliyesi. Bu caminin bir rüyadan doğduğu anlatılır.\n\n'
        'Takkeci İbrahim Ağa hakkında pek az şey biliniyor. Geçimini arakiye, yani başa giyilen takke yaparak sağlıyordu. Anlatılana göre bir gece rüyasında, kısmetinde olan üç üzüm tanesini yemek için Bağdat\'a gitmesi gerektiğini gördü. Yola çıktı ve Bağdat\'a kadar gitti. Orada tanıştığı biri ona kendi gördüğü bir rüyayı anlattı: Topkapı surlarının dışındaki bir evin bodrumunda üç küp altın varmış. İbrahim Ağa bunun kendi evi olduğunu anladı. Evine dönüp altınları buldu ve 1572\'de camiyi yaptırmaya başladı. Rivayete göre caminin yapımı 20 yıl sürdü.\n\n'
        'Külliyenin ilk yapısı 1578 tarihli sebil. Cami 1592\'de bitti. Sebilin arkasında Takkeci İbrahim Ağa ile oğlunun mezarları var. Avlunun köşesindeki Derviş Paşa Çeşmesi ise külliyeye 1819\'da eklenen son yapı.\n\n'
        'Caminin asıl hazinesi içerideki çiniler. Harimin dört duvarı süpürgelikten üst sıra pencerelerin altına kadar 16. yüzyıl İznik çinileriyle kaplı. Çinilerde yeşil, mavi ve lacivertin yanında, ilk kez Süleymaniye Camii\'nde kullanılan mercan kırmızısı da görülüyor. Bu çiniler Rüstem Paşa ve Sokullu Mehmed Paşa camilerinin çinilerine benziyor.\n\n'
        'Duvarlarda bir üzüm salkımı tasvirli pano arayın: bu panonun, caminin yapılmasına vesile olan rüyadaki üzümlere gönderme olduğu söylenir. Bir başka panonun eksik çinilerinin ise bugün Lizbon\'daki Gülbenkyan Koleksiyonu\'nda olduğu tespit edildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Takkeci İbrahim Ağa Külliyesi',
        'https://tr.wikipedia.org/wiki/Takkeci_%C4%B0brahim_A%C4%9Fa_K%C3%BClliyesi',
      ),
    ],
  ),
  'osm-n2892392880': UzunHikaye(
    metin:
        'Kadıköy\'de, Altıyol\'da, tunç bir boğa heykeli duruyor. Boğa, Kadıköy\'ün simgesi ve semtin en bilinen buluşma noktalarından biri oldu.\n\n'
        'Heykel 1864\'te Fransa\'da yapıldı. Türkçe kaynaklar heykeltıraş olarak Isidore Jules Bonheur\'ü, İngilizce kaynaklar Pierre Louis Rouillard\'ı anıyor; tunç döküm Paris\'teki Thiebaut dökümhanesinde yapıldı.\n\n'
        'Boğanın İstanbul\'a nasıl geldiği kesin bilinmiyor; iki anlatı var. Birincisine göre Sultan Abdülaziz, 1867\'deki Avrupa gezisinde Paris Dünya Sergisi\'ni ziyaret etti ve aralarında atlar, geyikler, aslanlar ve iki boğanın bulunduğu 24 parçalık bir heykel koleksiyonu sipariş etti. Heykeller önce Beylerbeyi Sarayı\'na, bir kısmı sonra Yıldız Sarayı\'ndaki Şale Köşkü\'nün bahçesine kondu. İkinci anlatıya göre boğa, Almanların Fransa\'dan aldığı bir savaş ganimetiydi ve Osmanlı-Alman dostluğunun bir işareti olarak Enver Paşa\'ya hediye edildi. Ama böyle bir hediyenin kaydı olmadığı için bu anlatı daha zayıf kabul ediliyor.\n\n'
        'Bundan sonra boğanın yolculuğu uzun. 1910\'larda Yıldız\'dan alınıp Enver Paşa ve eşinin Bilezikçi Çiftliği\'ne götürüldü. Enver Paşa ülkeyi terk edince çiftlik ve heykeller satıldı; boğanın bundan sonraki durakları tam bilinmiyor. 1940\'larda Kadıköy\'de eski iskelenin karşısına, 1949\'da Spor ve Sergi Sarayı\'nın önüne kondu, sonra yine Kadıköy\'e döndü. 1987\'de bugünkü yeri Altıyol\'a taşındı. 1980\'lerde kalıbı alındı; bir kopyası Eskişehir\'deki Anadolu Üniversitesi\'nde duruyor.\n\n'
        '2013\'te heykelin Milli Saraylar tarafından yerinden alınmak istenmesi tartışma yarattı. Boğa yerinde kaldı ve bugün de Altıyol\'un ortasında Kadıköylüleri bekliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kadıköy Boğa Heykeli',
        'https://tr.wikipedia.org/wiki/Kad%C4%B1k%C3%B6y_Bo%C4%9Fa_Heykeli',
      ),
      HikayeKaynagi(
        'Wikipedia: Kadıköy bull statue',
        'https://en.wikipedia.org/wiki/Kad%C4%B1k%C3%B6y_bull_statue',
      ),
    ],
  ),
  'osm-w303803642': UzunHikaye(
    metin:
        'Kapalıçarşı\'nın içinde, yirmi kubbenin altında bir salon var: Sandal Bedesteni, diğer adlarıyla Yeni Bedesten ya da Küçük Bedesten.\n\n'
        'Adını sandal denen eski ve lüks bir ipekli kumaştan alıyor. Bu kumaşlar Hindistan gibi uzak yerlerden getiriliyordu. Bedesten, daha önce yapılan Cevahir Bedesteni şehrin büyüyen ticaretine yetmeyince yapıldı. Ne zaman yapıldığı kesin bilinmiyor: bazı kaynaklar 1472-1478 arasında Fatih Sultan Mehmed dönemine, bazıları 1520 civarında Kanuni dönemine tarihliyor. Edirne ve Bursa bedestenlerine benzediği için genellikle Fatih dönemine bağlanıyor.\n\n'
        'Bedesten dikdörtgen planlı, 20 kubbeli ve yaklaşık 1280 metrekare. Kurulduğunda dört kapısı ve 46 dükkânı vardı. Ayakları kesme taştan, duvarları molozdan, kemerleri ve kubbeleri tuğladan yapıldı.\n\n'
        'Burası yüzyıllar boyunca değerli eşyaların el değiştirdiği bir yerdi. II. Mahmud döneminde kapanıp depo oldu; sonra yeniden açılıp mezat, yani açık artırma salonu olarak kullanıldı. İçi ahşap bölmelerle ayrılmıştı: mezat salonu, eşya salonu, mücevher salonu, halı salonu ve insanların değerli eşyalarını kira ödeyerek saklayabildiği, görevlilerin koruduğu kasalar. Bedestenin açılışı ve kapanışı bir bölükbaşının düzenlediği törenle yapılırdı; kapandıktan sonra bölükbaşı ve yardımcıları sabaha kadar nöbet tutardı.\n\n'
        '1914\'ten 1980\'lere kadar Sandal Bedesteni bir mezat salonuydu. Değerli kumaşların yanında kılıçlar, halılar ve eyerler de açık artırmayla satılırdı. Bedesten 2015\'te özel sektöre kiralandı; bugün içinde bir lokanta var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sandal Bedesteni',
        'https://tr.wikipedia.org/wiki/Sandal_Bedesteni',
      ),
    ],
  ),
  'osm-w112174319': UzunHikaye(
    metin:
        'Sarayburnu\'nda, Sirkeci sahilinde, Bizans deniz surlarının üzerinde bir köşk duruyor: Sepetçiler Kasrı. Topkapı Sarayı\'nın deniz kıyısındaki köşklerinden günümüze kalan tek yapı.\n\n'
        'Köşkü Sultan İbrahim 1643\'te yaptırdı. 17. yüzyılda sarayın bahçesini çeviren surların dışına Sepetçiler Kasrı, Yalı Köşkü ve İncili Köşk gibi yeni köşkler yapıldı. Hepsinin arasından yalnızca bu köşk ayakta kaldı. Kapı kemerinin üstündeki kitabeye göre köşk 1739\'da, I. Mahmud döneminde yenilendi.\n\n'
        'Bazı kaynaklara göre padişahlar donanmanın sefere çıkışını ve dönüşünü bu köşkten ya da Yalı Köşkü\'nden izlerdi. 17. yüzyılın sonlarında İstanbul\'a gelen Fransız gezgin ve ressam Guillaume-Joseph Grelot, burada kayıklar ve küçük kadırgalar için beş altı kayıkhane olduğunu yazdı.\n\n'
        'Adının nereden geldiği konusunda farklı açıklamalar var. Bir anlatıya göre ad, bu bölgede çalışan sepetçi esnafından geliyor. Bir başka açıklamaya göre ise Edirne Sarayı\'ndaki yüksek saray yapıları için kullanılan "sepetçi" adından.\n\n'
        'Köşk 1980\'deki restorasyondan sonra bir süre Uluslararası Basın Merkezi oldu. Sonra lokanta olarak ve 2011\'e kadar Avrupa Kültür Başkenti proje ofisi olarak kullanıldı. Bugün Yeşilay\'ın genel merkezi. Sahil yolundan geçerken bu köşkün, bir zamanlar sarayın denize açılan yüzü olduğunu hatırlayın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sepetçiler Kasrı',
        'https://tr.wikipedia.org/wiki/Sepet%C3%A7iler_Kasr%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Basketmakers\' Kiosk',
        'https://en.wikipedia.org/wiki/Basketmakers%27_Kiosk',
      ),
    ],
  ),
  'osm-w329234516': UzunHikaye(
    metin:
        'Fatih\'in Çarşamba semtinde, yeni binaların arasındaki küçük bir meydanda, İstanbul\'da ayakta kalan en küçük Bizans kilisesi duruyor. Hırami Ahmed Paşa Mescidi, eski adıyla Aya Yani, yani Kubbedeki Vaftizci Yahya Kilisesi.\n\n'
        'İstanbul\'da Vaftizci Yahya\'ya adanmış 36 kiliseden biriydi ve aynı adı taşıyan bir manastırın parçasıydı. Adındaki "trullo", yani "kubbe" kelimesinin, yakında bir zamanlar bulunan kubbeli bir saraydan geldiği düşünülüyor. Fetihten önceki tarihi hakkında hiçbir şey bilinmiyor; yapım üslubu onu 11. ya da 12. yüzyıla tarihliyor.\n\n'
        'Bu küçük kilisenin hikâyesi, birkaç yüz metre kuzeyindeki büyük Pammakaristos Kilisesi\'yle bağlantılı. Fetihten sonra Rum Ortodoks Patrikhanesi Havariyun Kilisesi\'nden Pammakaristos\'a taşınınca, Patrik Gennadios oradaki rahibeleri bu küçük manastıra yerleştirdi. Manastırın büyük olasılıkla bu vesileyle kurulduğu düşünülüyor.\n\n'
        '16. yüzyılın sonunda, III. Murad döneminde, eski yeniçeri ağası Hırami Ahmed Paşa önce Pammakaristos\'u camiye çevirdi, ardından bu kiliseyi de; manastırı kapattı ve rahibeleri çıkardı. Bu, 1587-1588 ile paşanın öldüğü 1598 arasında olmuş olmalı.\n\n'
        '20. yüzyılın başında yapı harap olmuştu. Dikkatle onarıldı ve 1961\'de yeniden ibadete açıldı. Tuğla ve taştan yapılmış, kapalı haç planlı bu kilisenin narteksiyle birlikte uzunluğu yalnızca 15 metre. Pencereli, yüksek kasnaklı kubbesine ve doğu yanındaki üç apsisine bakın. Bu küçük yapı hiç ayrıntılı olarak incelenmemiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hirami Ahmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Hirami_Ahmed_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Hirami Ahmet Pasha Mosque',
        'https://en.wikipedia.org/wiki/Hirami_Ahmet_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w330902180': UzunHikaye(
    metin:
        'Cağaloğlu\'nda, Babıali binasının, yani bugünkü İstanbul Valiliği\'nin önünde, Ankara Caddesi\'nde küçük bir mescit var: Nallı Mescit, diğer adlarıyla Vilayet Camii, Babıali Mescidi ya da İmam Ali Mescidi.\n\n'
        'Adını minaresindeki kabartmalardan alıyor: minarenin kaidesinde nal biçiminde izler var, halk da bu yüzden ona "Nallı" demiş.\n\n'
        'Mescidin kökü Fatih Sultan Mehmed dönemine gidiyor. Kayıtlara göre onu, âlim, şair ve mutasavvıf Akşemseddin\'in akrabası İmam Ali Efendi yaptırdı. İmam Ali Efendi\'nin mezarı yakındaki Cevdet Paşa Kütüphanesi binasının arkasında. Mescit, Hekimoğlu Ali Paşa\'nın kardeşi Feyzullah Efendi minber yaptırınca camiye dönüştü.\n\n'
        'Yapı 19. yüzyıldaki Babıali Yangını\'nda yandı. Kitabesine göre 1869\'da yeniden yapıldı, 1902\'de bir kez daha onarıldı. Mescit eskiden Babıali binasının avlusunun içinde kalıyordu; Marmaray inşaatı sırasında Ankara Caddesi\'nin trafiği azalınca daha görünür hale geldi.\n\n'
        'Mescit 8,5 metreye 8,5 metre kare planlı, yaklaşık bir metre kalınlığında duvarları olan küçük bir yapı. Üslubu seçmeci; Hint ve İran mimarisini hatırlatan ayrıntılar taşıyor. Bugün kırmızı ve beyaza boyalı, ama özgün rengi sarı ve bejdi.\n\n'
        'İçeride ahşap minbere bakın: beyaz zemin üzerine altın yaldızla vurgulanmış bitki motifleri var ve külahı Doğu etkisini yansıtan sivri bir soğan kubbe biçiminde.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nallı Mescid',
        'https://tr.wikipedia.org/wiki/Nall%C4%B1_Mescid',
      ),
      HikayeKaynagi(
        'Wikipedia: Nallı Masjid',
        'https://en.wikipedia.org/wiki/Nall%C4%B1_Masjid',
      ),
    ],
  ),
  'osm-w1320333141': UzunHikaye(
    metin:
        'Zeytinburnu\'nda, surların Mevlanakapı\'sından çıkınca caddenin karşısında, eski bir mezarlığın içinde sarıya boyalı ahşap çatılı bir cami duruyor: Merkez Efendi Camii. Burası, her yıl dağıtılan ünlü mesir macununun yaratıcısı sayılan bir hekim ve şeyhin yeri.\n\n'
        'Merkez Efendi 1463\'te Denizli\'de doğdu. İstanbul medreselerinde okudu, müderrislik yaptı ve Halveti tarikatının Sünbüli kolunun şeyhi Sünbül Efendi\'ye bağlandı; onun ölümünden sonra yerine şeyh oldu. Türbesindeki kitabelere göre Kanuni Sultan Süleyman\'la sefere giden bir gazi, aynı zamanda hekim, din ve tasavvuf âlimiydi.\n\n'
        'Mesir macununun hikâyesi bir şifa hikâyesi. Anlatılana göre Hafsa Valide Sultan hastalanınca Merkez Efendi 41 çeşit baharattan bir macun hazırladı. Valide Sultan bu macunla iyileşti ve macunun herkese dağıtılmasını istedi. Merkez Efendi 22 Mart günü, zaviyenin yanındaki Sultan Camii\'nin minarelerinden ve kubbelerinden macunu halka saçtı. Bu gelenek bugün de sürüyor: her yıl 22 Mart\'ta Manisa\'da Mesir Macunu Şenliği yapılıyor.\n\n'
        'Camiyi Yavuz Sultan Selim\'in kızı Şah Sultan, Merkez Efendi için yaptırdı. Avlu kapısının üstündeki yeşil kitabede 1514 tarihi ve 1580\'deki ikinci imarın tarihi var; II. Mahmud 1837\'de camiyi yeniletti.\n\n'
        'Avluda Merkez Efendi\'nin türbesini ziyaret edin. Türbenin hemen arkasında, 15-20 basamakla inilen çilehane var: bir kuyunun üzerine oturtulmuş, küçük bir kapısı ve penceresi olan bir baraka. Etrafını, içinde kırmızı balıkların yüzdüğü bir havuz çeviriyor. 200 metre ötedeki külliye hamamında, Merkez Efendi\'nin burada yıkandığı yazılı.\n\n'
        'Çevredeki mezarlıkta birçok tanınmış isim yatıyor: yazar Halide Edib Adıvar, Atatürk\'ün hafızı Yaşar Okur, Sabahattin Eyüboğlu ve Abdullah Cevdet bunlardan bazıları.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Merkez Efendi Camii',
        'https://tr.wikipedia.org/wiki/Merkez_Efendi_Camii',
      ),
    ],
  ),
  'osm-n4763681623': UzunHikaye(
    metin:
        'İstanbul Üniversitesi\'ne bağlı olarak, Türkiye\'nin en eski botanik bahçesi var: İstanbul Üniversitesi Alfred Heilbronn Botanik Bahçesi.\n\n'
        'Bahçenin hikâyesi bir sürgünle başlıyor. Alman botanikçi Alfred Heilbronn, Nazi Almanyası\'ndan kaçıp Türkiye\'ye geldi. İstanbul Üniversitesi\'nde bir botanik bahçesi kurmak istiyordu; çalışmalarını 1934\'te hızlandırdı. Ona destek veren botanikçi Leo Brauner, Alman bahçe uzmanı W. Stephan ve öteki uzmanlarla birlikte bahçe 1935\'te açıldı. Kurucular bahçenin Avrupa\'daki örnekler gibi olması için çok uğraştı ve Türkiye florasının zenginliğinden yararlanmak için Anadolu\'ya birçok bilimsel gezi düzenledi. Aynı yıl bahçenin ilk tohum kataloğunu yayımladılar.\n\n'
        'Bahçeye kurucusu Heilbronn\'un adı 2003\'te verildi. Yaklaşık 15 bin metrekarelik alanda ağaç, çalı, otsu, tropik ve subtropik olmak üzere 5000\'den fazla bitki olduğu bildiriliyor. Çok sayıda endemik bitki türü de burada. Bahçede bir herbaryum, bir tohum bankası, bir botanik kütüphanesi ve laboratuvarlar var; nesli tehlike altındaki bitkileri doğaya geri kazandırmak için çalışmalar yapılıyor. Bahçe 1955\'te sit alanı ilan edildi.\n\n'
        'Bahçenin geleceği bir dönem tartışma konusu oldu. 2013\'ten sonra alanın Diyanet İşleri Başkanlığı\'na devredilmek istenmesi tartışma yarattı. 2018\'de üniversite, bahçenin eğitim ve bilim amaçlı kullanılmaya devam edeceğini açıkladı. Sinema tarihçisi Oğuz Makal 2014\'te bahçe hakkında bir belgesel çekti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Üniversitesi Alfred Heilbronn Botanik Bahçesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_%C3%9Cniversitesi_Alfred_Heilbronn_Botanik_Bah%C3%A7esi',
      ),
    ],
  ),
  'osm-w26970150': UzunHikaye(
    metin:
        'Dolmabahçe ile Nişantaşı, Maçka ve Harbiye arasındaki vadide yeşil bir şerit uzanıyor: Maçka Demokrasi Parkı. Gün batımında ve karlı günlerde fotoğrafçıların sık uğradığı bir yer.\n\n'
        'Vadi bir zamanlar Dolmabahçe Sarayı\'nın bahçelerinin bir parçasıydı; 19. yüzyılın ortasında saraydan ayrılıp mesire yeri oldu. O dönemde sık ağaçlı, küçük kulübelerle süslü, yanından dere akan bir vadi olarak anlatılıyor. Burada at sürüldüğü, piknik yapıldığı ve derede kayık gezileri düzenlendiği biliniyor. Bugünkü Teşvikiye Camii\'nin bulunduğu yerdeki konaklara gelenler bu vadiden geçer, mola verir, dereden su içerdi.\n\n'
        '"Maçka" adı İngilizce kaynaklara göre, 1461\'de Fatih Sultan Mehmed\'in Karadeniz bölgesini almasından kısa süre sonra İstanbul\'a gönderilen Karadenizlilere gönderme yapıyor.\n\n'
        '1970\'lerde vadi evsizlerin barındığı, insanların geceleri geçmekten korktuğu bir yer olmuştu. Halkın şikâyetleri üzerine kulübeler yıkıldı. 1990\'ların başında halk arasında "aşk parkı" denen bu ormanlık alan 1993\'te düzenlendi ve adına "Demokrasi" kelimesi eklendi. Park ile Beyoğlu Evlendirme Dairesi arasına bir teleferik yapıldı.\n\n'
        'Bugün parkta dokuz yapay havuz, küçük bir yapay ada, çocuk oyun alanları ve spor aletleri var. Ihlamur, kestane, meşe, çınar ve dişbudak gibi ağaçların yanında yüzlerce çeşit bitki yetişiyor. Çevresinde Cemal Reşit Rey Konser Salonu, Lütfi Kırdar Kongre Merkezi, Cemil Topuzlu Açıkhava Tiyatrosu ve İTÜ\'nün Maçka Silahhanesi yerleşkesi gibi yapılar sıralanıyor.\n\n'
        '10 Aralık 2016\'da parkta bir intihar saldırısı yapıldı; dört polis ve bir sivil hayatını kaybetti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Maçka Demokrasi Parkı',
        'https://tr.wikipedia.org/wiki/Ma%C3%A7ka_Demokrasi_Park%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Maçka Park',
        'https://en.wikipedia.org/wiki/Ma%C3%A7ka_Park',
      ),
    ],
  ),
  'osm-w104061375': UzunHikaye(
    metin:
        'Gülhane Parkı\'nın karşısında, Alemdar Caddesi\'nde, tramvaydan da görünen küçük bir cami var. İlk bakışta bir Bizans kilisesi sanabilirsiniz: Zeynep Sultan Camii.\n\n'
        'Camiyi 1769\'da Sultan III. Ahmed\'in kızı Zeynep Sultan yaptırdı. Mimarı, Ayazma Camii\'ni de yapan Mehmed Tahir Ağa. Barok üslupta bir cami, ama mimarisine bulunduğu yere göre karar verildi; üslubu ve malzemesi yüzünden Bizans kiliselerini hatırlatıyor. Duvarları kesme taş ve tuğlanın sırayla dizildiği almaşık örgüyle yapılmış.\n\n'
        'Cami kare planlı ve tek kubbeli; kubbenin çapı 12,2 metre. Kubbe kasnağında 16 yuvarlak kemerli pencere var. Son cemaat yerinin altı porfir sütunu ve aralarındaki beş sivri kemer tamamen tuğladan. İçeride mihrap kırmızı mermerden, minber ahşaptan; duvarlar kalem işleriyle süslü. Tek minaresinin gövdesi yuvarlak ve tuğladan.\n\n'
        'Caminin haziresinde iki önemli kişi yatıyor. Biri, Osmanlı\'nın tanınmış askerlerinden Alemdar Mustafa Paşa. Öteki, III. Selim\'in sadrazamı ve Zeynep Sultan\'ın eşi Melek Mehmed Paşa.\n\n'
        'Caminin arkasında, bir zamanlar mektep olan ve bugün de ilkokul olarak kullanılan bir bina var. Caminin önündeki çeşmenin de ilginç bir yolculuğu var: aslında I. Abdülhamid\'in külliyesine aitti; 1920\'lerde Eminönü\'nde Dördüncü Vakıf Han yapılırken buraya taşındı, sonra yol çalışmaları sırasında Taya Hatun Sokağı\'ndaki bugünkü yerine götürüldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Zeynep Sultan Camii',
        'https://tr.wikipedia.org/wiki/Zeynep_Sultan_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Zeynep Sultan Mosque',
        'https://en.wikipedia.org/wiki/Zeynep_Sultan_Mosque',
      ),
    ],
  ),
  'osm-w1214227895': UzunHikaye(
    metin:
        'Beşiktaş\'ta, Çırağan Sarayı\'nın karşısındaki yamaçta, ağaçların arasında binlerce mezar taşıyla çevrili küçük bir türbe var: Yahya Efendi Türbesi.\n\n'
        'Yahya Efendi, Kanuni Sultan Süleyman döneminin ünlü mutasavvıfı, âlimi ve şairiydi. 4 Mayıs 1571\'de öldü ve dergâhının bulunduğu yere gömüldü. Ona büyük sevgi ve saygı duyan Sultan II. Selim\'in emriyle kabrinin üstüne bir türbe, dervişler için hücreler ve türbedar için küçük bir oda yapıldı. Türbe ve onu çevreleyen tekke, tevhidhane ve medreseden oluşan külliyenin ilk yapıları Mimar Sinan\'ın eseri.\n\n'
        'Türbenin içinde Yahya Efendi\'nin yanında annesi, eşi, iki oğlu ve başka kişiler yatıyor. Aralarında en dikkat çekeni, Kanuni\'nin kızı ve Yahya Efendi\'nin manevi kızı "Tasasız" Raziye Sultan.\n\n'
        'Yahya Efendi\'nin ölümünden kısa süre sonra, ona komşu olmak isteyen sevenleri türbenin ve tekkenin çevresine gömülmeye başladı. 16. yüzyılın ikinci yarısından itibaren tarikat ehli, devlet adamları, âlimler ve saray mensupları buraya gömüldü. 19. yüzyılın ikinci yarısında burası önce Osmanlı seçkinlerinin, sonra padişah ailesinin mezarlığına dönüştü. Mezarlıkta numaralandırılmış 2141 mezar taşı var. II. Abdülhamid\'in kızları ve eşleri ile Abdülmecid\'in ve V. Murad\'ın oğulları da burada yatıyor; 1903\'te yapılan "Şehzadeler Türbesi"nde de hanedan üyeleri gömülü.\n\n'
        'Türbe II. Mahmud, Pertevniyal Valide Sultan ve II. Abdülhamid tarafından onarıldı; bugünkü şeklini Pertevniyal Valide Sultan\'ın onarımında aldı. Kalem işleriyle süslü iç mekânı görmeye değer. Mezar taşları arasında yürürken, yazıların ve başlıkların çeşitliliğine bakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yahya Efendi Türbesi',
        'https://tr.wikipedia.org/wiki/Yahya_Efendi_T%C3%BCrbesi',
      ),
    ],
  ),
  'osm-w1508373585': UzunHikaye(
    metin:
        'Yeşilköy\'de, askerî havaalanının hemen yanında, açık havada sıralanmış uçaklar ve helikopterler göreceksiniz. Burası İstanbul Hava Kuvvetleri Müzesi.\n\n'
        'Hava müzesi fikri bir asırdan daha eski. Birinci Dünya Savaşı\'nın sonunda hangarlarda, en eskisi 1912\'den kalma, farklı ülkelere ait uçaklar ve Almanların savaş sırasında yaptığı her tipten birkaç uçak vardı. Hava Kuvvetleri Müfettişliği bunlarla bir müze kurmaya karar verdi; düşmandan ele geçirilen uçaklar da toplandı. Ama Kurtuluş Savaşı sırasında uçaklar zarar görmesin diye Kartal-Maltepe\'ye taşınırken birçoğu ağır hasar gördü. Bu kayıplar müze fikrini uzun süre erteledi.\n\n'
        'Fikir 1960\'ta Hava Kuvvetleri Komutanı İrfan Tansel\'in talimatıyla yeniden canlandı. 1963\'te kullanılan uçaklardan birer tanesinin korunması emredildi. Türkiye\'nin ilk hava müzesi 15 Mayıs 1971\'de İzmir\'de, Cumaovası Havaalanı\'nda açıldı. Ama yeri ziyaretçi çekmedi. Bu yüzden müze, ulaşımın kolay olduğu ve Türkiye\'nin ilk hava biriminin kurulduğu yer olan Yeşilköy\'e taşındı. Yeni bina 1977\'de yapılmaya başlandı ve müze 16 Ekim 1985\'te açıldı.\n\n'
        'Müze 65 bin metrekarelik bir alana yayılıyor. Hangarda ve açık alanda Türk Hava Kuvvetleri\'nin kullandığı uçaklar ve helikopterler var. Anılar Salonu\'nda havacılık tarihinin tanınmış isimlerinin eşyaları, Motor bölümünde pervaneli ve jet motorları, Kıyafetler Salonu\'nda Osmanlı havacılarından bugüne havacı kıyafetlerinin kopyaları sergileniyor.\n\n'
        'Uçakların arasında 1943 ABD yapımı bir Skytrain nakliye uçağını arayın; Türk Hava Kuvvetleri 1946-1998 arasında bu tipten 110 uçak kullandı. 1970 Almanya yapımı Dornier Do 28 "Skyservant" ise Türkiye\'de örneği nadir kalan uçaklardan biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Hava Kuvvetleri Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_Hava_Kuvvetleri_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w1070946690': UzunHikaye(
    metin:
        'Yeniköy\'de, Boğaz\'ın kıyısında, rıhtımında iki aslan heykeli duran bir yalı var. Bu aslanlar yüzünden halk ona "Aslanlı Yalı" der. Asıl adı Said Halim Paşa Yalısı. Dışarıdan sakin, neoklasik bir yapı; ama içi ağır arabesk süslemeleriyle küçük bir Arap sarayını andırıyor.\n\n'
        'Yalının bilinen ilk sahipleri Düzoğulları ailesi. Sonra Aristarhis ailesi eski yalıyı yıktırıp tahminen 1863\'te yenisini yaptırdı. 1876\'da yalı, Kavalalı Mehmed Ali Paşa\'nın dört oğlundan biri olan Prens Abdülhalim Paşa\'nın oldu. Yalı harap ve istenen büyüklükte olmadığı için Çanakkaleli mimar-kalfa Petraki Adamandidis\'e bugünkü biçimiyle yeniden yaptırıldı. Abdülhalim Paşa 1890\'da ölünce yalı dokuz çocuğuna kaldı. Oğlu Said Halim Paşa kardeşlerinin paylarını satın alıp 1894\'te yalının tamamına sahip oldu. Yalı adını ondan alıyor. Harem ve selamlık aynı çatı altında; kuzeyde harem, güneyde selamlık var.\n\n'
        'Sonraki yıllarda yalı çok farklı hayatlar yaşadı. Özellikle Arap konuklara kiralandı; bir dönem Kral Faysal da burada kaldı. 1968\'de Turizm Bankası\'na geçti ve bir süre yalnızca yabancılara hizmet veren bir kumarhane oldu. Sonra Başbakanlık yazlık konutu olarak kullanıldı ve resmî toplantılara ev sahipliği yaptı.\n\n'
        '1995\'te çıkan bir yangında büyük bölümü kül oldu. Prof. Dr. Doğan Kuban başkanlığında yapılan restorasyonda, yalının yangından önceki değil, 1890\'lardaki görünümü esas alındı. Çalışmalar 2002\'de bitti. Yalı Yeşilçam döneminde birçok filme de ev sahipliği yaptı. Bugün düğünler ve çeşitli etkinlikler için kiralanıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Said Halim Paşa Yalısı',
        'https://tr.wikipedia.org/wiki/Said_Halim_Pa%C5%9Fa_Yal%C4%B1s%C4%B1',
      ),
    ],
  ),
  'osm-r7568501': UzunHikaye(
    metin:
        'İstanbul Üniversitesi\'nde, Türkiye\'nin ilk edebiyat yüksekokulunun devamı olan fakülte var: İstanbul Üniversitesi Edebiyat Fakültesi.\n\n'
        'Fakültenin kökü Osmanlı\'nın üniversite kurma denemelerine gidiyor. Darülfünun\'un programında "Hikmet ve Edebiyat" adıyla bir bölüm vardı, ama bölüm faaliyete geçmeden 1873\'te kapandı. Bir yıl sonra açılan Darülfünun-ı Sultani\'nin üç bölümünden biri Edebiyat-ı Aliye Mektebi\'ydi; bugünkü fakültenin çekirdeği bu okul. 15 Ağustos 1900\'deki düzenlemeyle Darülfünun-ı Şahane adını alan üniversitede bir Edebiyat Fakültesi de açıldı.\n\n'
        'Fakültenin tarihinde ilginç bir an var. 1922\'de fakültenin öğrencileri ve öğretim üyesi şair Yahya Kemal Beyatlı, Mustafa Kemal\'e fahri profesörlük verilmesini önerdi. Öneri 13 Kasım 1922\'deki fakülte kurulunda kabul edildi.\n\n'
        '1933\'te çıkan bir kanunla İstanbul Darülfünunu\'nun adı İstanbul Üniversitesi oldu ve Edebiyat Fakültesi bugünkü haliyle 1 Ağustos 1933\'te çalışmaya başladı.\n\n'
        'Fakültenin dekanları arasında Türk düşünce ve bilim hayatının birçok tanınmış ismi var: İsmail Hakkı Baltacıoğlu, Mehmet Fuad Köprülü, Mazhar Şevket İpşiroğlu, Arif Müfid Mansel ve Nurhan Atasoy bunlardan bazıları. Fakültede bugün Türk dili ve edebiyatından tarihe, coğrafyadan Arap, Fars, Urdu, Çin ve Kore dillerine kadar birçok bölüm var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Üniversitesi Edebiyat Fakültesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_%C3%9Cniversitesi_Edebiyat_Fak%C3%BCltesi',
      ),
    ],
  ),
  'osm-w403116671': UzunHikaye(
    metin:
        'Kandilli\'de, Boğaz\'ın Anadolu yakasında, denize doğru uzanan bir burnun tepesinde bir saray duruyor: Adile Sultan Sarayı. Odalarından Marmara\'dan Karadeniz\'e kadar Boğaz\'ın neredeyse tamamı görülüyor.\n\n'
        'Saray, Sultan II. Mahmud\'un kızı, Abdülmecid ve Abdülaziz\'in kız kardeşi Adile Sultan için yapıldı. Adile Sultan, divanı olan tek Osmanlı kadın hanedan şairi olarak anılıyor. 1856\'da Abdülmecid bu yerdeki eski bir köşkü ona armağan etti. Sonra Abdülaziz, saray mimarı Sarkis Balyan\'a yeni bir saray yaptırdı. 55 odalı saray 17 bin metrekarelik bir arazinin üzerine kuruldu.\n\n'
        'Adile Sultan burada, eşi Sadrazam Mehmed Ali Paşa\'nın 1868\'deki ölümüne kadar yaşadı. Sonra çok cömert bir karar verdi: sarayını, ölümünden sonra bir kız okulu olarak kullanılması şartıyla devlete bağışladı. Adile Sultan 1899\'da öldü.\n\n'
        'Birinci Dünya Savaşı sırasında saray kısa bir süre Harbiye Nezareti\'nin elinde kaldı. 1916\'da Adile Sultan\'ın isteği gerçekleşti ve bina bir kız ortaokulu oldu; ilk öğrenciler 1920\'de mezun oldu. 1931\'de okul Kandilli Kız Lisesi adını aldı. 1968\'de okul yeni bir binaya taşınınca saray okulun yurdu oldu.\n\n'
        '1986\'da bir kısa devre yüzünden çıkan yangında saray temellerine kadar yandı. Okulun eski öğrencileri bir vakıf kurup yeniden yapımı için para topladı. Çalışmalar 1996\'da başladı ama bağışlar yetmeyince defalarca durdu. Sakıp Sabancı\'nın ve İstanbul Valisi Muammer Güler\'in bağışlarıyla devam edildi; Sabancıların bir başka bağışıyla tamamlandı. On yıl süren yeniden yapım bitti ve saray 28 Haziran 2007\'de bir kültür merkezi olarak yeniden açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Adile Sultan Sarayı',
        'https://tr.wikipedia.org/wiki/Adile_Sultan_Saray%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Adile Sultan Palace',
        'https://en.wikipedia.org/wiki/Adile_Sultan_Palace',
      ),
    ],
  ),
  'osm-w206855035': UzunHikaye(
    metin:
        'Taksim Meydanı\'nın hemen yanında, Meşelik Sokağı\'nda, iki çan kulesi ve büyük bir kubbesi olan bir kilise yükseliyor: Aya Triada, yani Kutsal Üçlü Rum Ortodoks Kilisesi. Bugün İstanbul\'un en büyük Rum Ortodoks kilisesi sayılıyor.\n\n'
        'Kilisenin yerinde önce bir Rum mezarlığı ve hastanesi vardı. Rum mimar P. Kampanaki\'nin tasarladığı kilisenin inşaatı 13 Ağustos 1876\'da başladı ve 14 Eylül 1880\'de tamamlandı.\n\n'
        'Bu kilisenin önemli bir ilki var: Aya Triada, 1453\'ten sonra İstanbul\'da yapılmasına izin verilen ilk kubbeli kilise. Kubbe gibi mimari öğelere ancak 1839\'da başlayan Tanzimat döneminde, azınlıklara yönelik kısıtlamalar gevşeyince izin verildi.\n\n'
        'Kilise neobarok üslupta, bazilika öğeleriyle yapıldı. İkiz çan kuleleri, büyük kubbesi ve neogotik cephesi onu sıra dışı kılıyor. İçerideki resimler ve süslemeler ressam Sakellarios Megaklis\'in, mermer işleri ise heykeltıraş Alexandros Krikelis\'in eseri. Avluda bir ayazma ve sosyal hizmet binaları da var. Kilisenin arazisinde Zapyon Rum Lisesi bugün de eğitim veriyor.\n\n'
        'Kilise zor günler de gördü. 6-7 Eylül 1955 olaylarında saldırıya uğradı, yağmalandı ve kundaklanmak istendi ama ayakta kaldı. Yıllar sonra yapılan bağışlarla onarıldı. Bugün yaklaşık 150 kişilik bir cemaat burada ibadet ediyor.\n\n'
        'İstiklal Caddesi\'nin öbür yanında Taksim Camii duruyor; ikisi bu meydanın iki ayrı yüzünü yan yana gösteriyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Hagia Triada Church, Istanbul',
        'https://en.wikipedia.org/wiki/Hagia_Triada_Church%2C_Istanbul',
      ),
    ],
  ),
  'osm-w1212990939': UzunHikaye(
    metin:
        'Yeşilköy\'de, İstanbul\'un en yeni kiliselerinden biri duruyor: Mor Efrem Süryani Kadim Ortodoks Kilisesi. 8 Ekim 2023\'te açılan bu kilise, Türkiye Cumhuriyeti\'nin kuruluşundan bu yana Türkiye\'de inşa edilen ilk kilise.\n\n'
        'Kilise, adını Süryani Aziz Efrem\'den alıyor.\n\n'
        'Kilisenin yapılması on yıl sürdü; bunun yedi yılı resmî işlemlerle geçti. 2009\'da dönemin Başbakanı Recep Tayyip Erdoğan, İstanbul Büyükşehir Belediyesi\'nden kilise için yer bulmasını istedi. Belediye, 1950\'den beri devlete ait olan ve 1996\'dan beri kullanılmayan Yeşilköy Latin Katolik Mezarlığı\'nın arazisini ayırdı. Kilise mezarların üzerine değil, mezarlığın önündeki boş alana yapıldı. Temeli 3 Ağustos 2019\'da atıldı. İnşaat Mart 2023\'te bitti, ama açılış 6 Şubat 2023 depremleri yüzünden ertelendi.\n\n'
        'İstanbul\'da yaşayan Süryanilerin çoğu Süryani Ortodoks Kilisesi\'ne bağlı. 20. yüzyıl boyunca Tur Abdin bölgesinden İstanbul\'a sürekli bir göç oldu. Mor Efrem, şehirde yaşayan yaklaşık 17 bin Süryani için yapılan ikinci kilise.\n\n'
        'Beş katlı kilise 750 kişi alabiliyor. Yaklaşık 4 milyon dolarlık inşaat masrafı Süryani cemaatinin bağışlarıyla karşılandı. Mimarisi Mardin\'deki Süryani kiliselerinden ve manastırlarından esinlenmiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mor Efrem Süryani Kilisesi',
        'https://tr.wikipedia.org/wiki/Mor_Efrem_S%C3%BCryani_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Mor Ephrem Syriac Orthodox Church',
        'https://en.wikipedia.org/wiki/Mor_Ephrem_Syriac_Orthodox_Church',
      ),
    ],
  ),
  'osm-r6390364': UzunHikaye(
    metin:
        'Fatih\'te, Haliç\'e inen bir yamaçta, sekizgen bir avlunun etrafına dizilmiş bir medrese var: Rüstem Paşa Medresesi. Dönemin sadrazamı Rüstem Paşa, Mimar Sinan\'a yaptırdı; 1550-1551\'de tamamlandı.\n\n'
        'Medresenin planı sıra dışı. Sinan, avluyu sekizgen yaptı ama dış duvarları neredeyse kare tuttu; dış ölçüleri 42\'ye 43 metre. Bu sekizgen avlu fikri, 1488\'de yapılan Amasya\'daki Kapı Ağa Medresesi\'nde de vardı. Avlunun ortasında piramit çatılı bir şadırvan duruyor. Avluyu 24 mermer sütunun taşıdığı 24 kubbeli bir revak çeviriyor. Sütunlardan 16\'sı yuvarlak, sekizgenin köşelerindeki 8\'i ise çokgen. Revakın arkasında kubbeli 22 öğrenci odası ve dershane sıralanıyor.\n\n'
        'Avluya girince başınızı kaldırıp kubbelerin ritmine bakın; sonra köşelerdeki çokgen sütunları yuvarlak olanlarla karşılaştırın.\n\n'
        'Bina 1869\'a kadar medrese olarak kullanıldı. 1918 yangınında evsiz kalanlar burada barındı. Cumhuriyet\'in ilk yıllarında yetimhane, 1966\'dan sonra üniversite öğrencilerinin yurdu oldu; 1987\'den beri bir yardımlaşma vakfı tarafından kullanılıyor. Hava koşulları, çevredeki yangınlar ve tıkanan kanalizasyon cephelere zarar verdi; 2006\'da başlayan restorasyon 2011\'de bitti. Ekim 2012\'de medresenin iki odasında Said Nursi\'nin hayatına ve eserlerine ayrılmış Bediüzzaman Müzesi açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rüstem Paşa Medresesi (İstanbul)',
        'https://tr.wikipedia.org/wiki/R%C3%BCstem_Pa%C5%9Fa_Medresesi_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Rüstem Pasha Medrese',
        'https://en.wikipedia.org/wiki/R%C3%BCstem_Pasha_Medrese',
      ),
    ],
  ),
  'osm-w499944875': UzunHikaye(
    metin:
        'Fatih\'te, adını verdiği Hırka-i Şerif Mahallesi\'nde, sekizgen, tek kubbeli bir cami duruyor: Hırka-i Şerif Camii. Bu cami, Hz. Muhammed\'in Veysel Karani\'ye hediye ettiği hırkayı korumak ve ziyaret ettirmek için yapıldı.\n\n'
        'Hırkanın hikâyesi yüzyıllar boyunca bir ailenin elinde sürüyor. Veysel Karani 7. yüzyılda Yemen\'de yaşamış, Türklerin çok saygı duyduğu bir İslam büyüğü. Onun ölümünden sonra hırka, Üveysi ailesinin elinde kaldı. 17. yüzyılın başında ailenin reisi Şükrullah Üveysi, Sultan I. Ahmed\'in fermanıyla hırkayı İstanbul\'a getirdi. Aile Fatih\'e yerleşti ve hırka evlerinde ziyaret edildi.\n\n'
        'Ziyaretçiler arttıkça hırkanın yeri de büyüdü. Önce Sadrazam Çorlulu Ali Paşa onun için taştan bir oda, yanına bir çeşme ve imaret yaptırdı. 1780\'de I. Abdülhamid yeni bir oda yaptırdı; bugün "Eski Hırka-i Şerif Odası" denen bu oda caminin avlusunda duruyor. II. Mahmud 1812\'de odayı yeniledi. O da yetmeyince Sultan Abdülmecid çevredeki binaları kamulaştırıp camiyi yaptırdı. İnşaat 1847\'de başladı, 1851\'de bitti.\n\n'
        'Caminin çevresine hırkayı korumak için bütün bir düzen kuruldu: hünkâr kasrı, Üveysi ailesinin en yaşlı erkeği ve ailesi için bir konak, reis reşit değilse ona vekâlet eden kişi için bir daire ve hırkayı koruyan bir jandarma bölüğü için bir kışla. O kışla bugün Fatih Milli Eğitim Müdürlüğü binası.\n\n'
        'İçeride mihraba, minbere ve kürsüye bakın: koyu kırmızı Hereke breş taşından, rokoko üslupta yapılmışlar. Bu taş Osmanlı süslemelerinde neredeyse hiç kullanılmamış. Minberin üstündeki levhalar Sultan Abdülmecid\'in kendi yazısı ve imzasını taşıyor. Pencerelerin üstündeki hatlar Kazasker Mustafa İzzet Efendi\'nin.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hırka-i Şerif Camii',
        'https://tr.wikipedia.org/wiki/H%C4%B1rka-i_%C5%9Eerif_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Hırka-i Şerif Mosque',
        'https://en.wikipedia.org/wiki/H%C4%B1rka-i_%C5%9Eerif_Mosque',
      ),
    ],
  ),
  'osm-w399303787': UzunHikaye(
    metin:
        'Moda Caddesi\'nde, 3 metre yüksekliğinde taş bir duvarla çevrili büyük bir bahçenin içinde, dört İon sütunlu anıtsal bir girişi olan bir köşk var: Arif Sarıca Köşkü, diğer adıyla "Sarıca Apartmanı".\n\n'
        'Köşkün sahibi Arif Sarıca, yani Arif Paşa, Eğriboz\'da askerî kökenli bir ailede doğdu. Sultan II. Abdülhamid\'i iyileştirince Yıldız Sarayı\'nda padişahın saray hekimlerinden biri oldu. Kardeşi Ragıp Paşa da padişahın yaveriydi.\n\n'
        'Moda, ancak 1870\'lerden sonra seçkin bir yerleşim yeri oldu. Önce banker Lorando ve Tubini aileleri, sonra Whittall ve Lafontaine aileleri burada köşkler yaptırdı. Arif Sarıca Köşkü 1903\'te, Rum mimar C. Pappa\'nın tasarımıyla yapıldı.\n\n'
        'Köşk, Sarıca ailesinin üyeleri için bir apartman olarak tasarlandı. Arif Paşa sokak tarafındaki zemin kat dairesinde, ana kapıdan girerek yaşadı; öteki aile üyeleri üst katlarda oturdu ve ikinci girişi kullandı. Bodrumdaki hizmetçi, mutfağı ve her katın merdiven başını birbirine bağlayan bir servis merdiveni kullanıyordu. Döneminin konak ve yalılarında olduğu gibi, her katta odalar ortadaki bir sofaya açılıyor; duvarlar ve tavanlar fresklerle süslü.\n\n'
        'Pencerelere bakın: "İstanbul tipi" denen, beyaz boyalı, indirilip çekilebilen ahşap jaluziler var. 1930\'larda caddeye tramvay hattı döşenirken bahçe duvarı geri çekildi ve ana kapı kaldırıldı.\n\n'
        'İşgal yıllarında İngiliz kuvvetleri köşkü boşalttı; köşk iki yıldan fazla bir süre ilkokul olarak kullanıldı ve birçok eşyası kayboldu. Kurtuluş Savaşı\'ndan sonra Sarıca ailesi köşkü geri aldı. Köşk bugün de Sarıca ailesinin torunlarının elinde.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Arif Sarıca Mansion',
        'https://en.wikipedia.org/wiki/Arif_Sar%C4%B1ca_Mansion',
      ),
    ],
  ),
  'osm-w329264309': UzunHikaye(
    metin:
        'Zeyrek\'te, büyük Zeyrek Camii\'nin, yani eski Pantokrator Kilisesi\'nin yaklaşık 120 metre güneybatısında, küçük, sekizgen bir yapı duruyor: Şeyh Süleyman Mescidi. Hiç minaresi olmayan bu mescidin ne olduğu bugün de tam bilinmiyor.\n\n'
        '1453\'ten önceki tarihi hakkında hiçbir şey bilinmiyor. Yapının neredeyse kesin olarak, İmparatoriçe Eirene Komnena\'nın 1118-1124 arasında yaptırdığı büyük Pantokrator Manastırı\'nın bir parçası olduğu düşünülüyor. Ama manastırda neye yaradığı tartışmalı: bazı bilginlere göre bir mezar yeriydi, bazılarına göre manastırın kütüphanesi. Türkçe kaynaklarda bir de daha eski bir görüş anılıyor: yapının, Hristiyanlıktan önce bir devlet yöneticisine ait 1700 yıllık bir pagan mezarı olduğu.\n\n'
        'Yapının altında bir sır daha var. Mescidin altında, tonozla örtülü sekiz nişli bir yer altı odası ve derin bir su kuyusu bulunuyor; kuyunun ne için yapıldığı bilinmiyor. Yapılan çalışmalarda çatısında amforalar da bulundu.\n\n'
        'Fetihten kısa süre sonra, Fatih Sultan Mehmed döneminde, Şeyh Süleyman Halife yapıyı önce tekkeye, sonra mescide çevirdi. Haziredeki isimsiz mezarın ona ait olduğu düşünülüyor. 1756\'daki büyük Cibali yangınından sonra mescit, Sultan III. Mustafa döneminde onarıldı ve yakındaki medreseye bağlandı. 1700\'lerden bu yana birçok yangın atlatan mescide hiçbir dönemde minare eklenmedi.\n\n'
        'Yapı kare planlı ve alçak, sekizgen bir kubbeyle örtülü; içerideki köşelerde dört niş var. Orta Bizans döneminin küçük ama ilginç bir örneği.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şeyh Süleyman Mescidi',
        'https://tr.wikipedia.org/wiki/%C5%9Eeyh_S%C3%BCleyman_Mescidi',
      ),
      HikayeKaynagi(
        'Wikipedia: Şeyh Süleyman Mosque',
        'https://en.wikipedia.org/wiki/%C5%9Eeyh_S%C3%BCleyman_Mosque',
      ),
    ],
  ),
  'osm-w176212512': UzunHikaye(
    metin:
        'Florya\'da, tren istasyonunun hemen yanında, yaklaşık 67 hektarlık bir orman uzanıyor: Florya Atatürk Kent Ormanı. Şehrin ortasında bu kadar büyük bir orman, bilinçli bir planın ürünü.\n\n'
        'Hikâye 1936\'da başlıyor. Fransız mimar ve şehir plancısı Henri Prost, Atatürk\'ün talimatıyla Yenikapı-Yedikule yürüyüş yolundan Yeşilköy Havalimanı\'na ve Florya\'ya uzanan, yeşil alanlara ağırlık veren bir şehir planı hazırladı. 1937\'de Atatürk\'ün imzaladığı özel bir kararnameyle orman kuruldu. Kararnameye göre bu orman, bölgeyi rüzgâr ve fırtına gibi doğa etkilerinden korumak ve halkın sağlık, güzellik ve dinlenme ihtiyaçlarını karşılamak için kurulacaktı. Ağaçlandırma tekniklerini ve planlarını hazırlama ve uygulama görevi Ord. Prof. Mazhar Diker, İsmail Dağlı ve İsmail Sütmen\'e verildi.\n\n'
        'O yıllarda "kent ormanı" kavramı henüz pek bilinmiyordu. Orman 1938\'den 1957\'ye kadar adım adım genişledi; 1960\'ta yaklaşık 23 hektara ulaştı. Ağaçlandırma sürdü ve bugünkü büyüklüğüne kavuştu. 1991-1992\'de ormanın içine bir hayvanat bahçesi yapılması planlandı; ama veteriner fakültesi ormanın buna uygun olmadığını bildirince proje iptal edildi.\n\n'
        'Ormanda yürürken ağaçlara bakın: servi, mazı, sahil çamı, fıstık çamı ve karaçam gibi her zaman yeşil ağaçların yanında meşe, çitlembik, çınar ve sakız ağacı gibi yaprağını döken ağaçlar var. Bazıları çok yaşlı, anıt niteliğinde ağaçlar.\n\n'
        '2021\'deki ekolojik düzenlemeyle ormanda 5350 metrelik doğal malzemeli bir yürüyüş yolu ve 2500 metrelik bir bisiklet yolu açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Florya Atatürk Kent Ormanı',
        'https://tr.wikipedia.org/wiki/Florya_Atat%C3%BCrk_Kent_Orman%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Florya Atatürk Forest',
        'https://en.wikipedia.org/wiki/Florya_Atat%C3%BCrk_Forest',
      ),
    ],
  ),
  'osm-w733805754': UzunHikaye(
    metin:
        'Üsküdar\'da, Ahmediye Mahallesi\'nde, apartmanların arasında kalmış küçük bir cami var: Tavaşi Hasan Ağa Camii, diğer adıyla İnadiye Camii.\n\n'
        'Camiyi, Sokullu Mehmed Paşa\'nın hazinedarı Tavaşi Hasan Ağa yaptırdı. Yapımı 1587\'de başladı ve 1588\'de ibadete açıldı. Önce bir mescit olarak yapıldı; sonra Yenbu Seferi\'nde ordu kadılığı yapan Maraşlı Ramazan Ahmed Efendi bir minber koydurup onu camiye çevirdi. Tavaşi Hasan Ağa, mihrabın önünde gömülü.\n\n'
        'Caminin bir de tekke geçmişi var. 1592\'de Yemen\'den gelen Şeyh Muhammed ibn-i Ukayl, camiyi bir süre Rufai tekkesi olarak kullandı. Şeyh de caminin haziresinde yatıyor. Sonra caminin karşısına bir asitane, yani tarikatın merkez tekkesi yapıldı; bu tekke Anadolu\'daki ve Rumeli\'deki Rufai tekkelerinin merkezi oldu ve ayinler orada yapılmaya başladı.\n\n'
        'Zamanla harap olan cami 1892\'de Hatice Hanım adında bir hayırsever tarafından onarıldı. Bu onarımdan sonra şair İbrahim Refet Efendi manzum bir kitabe yazdı. Cami 1982\'de ve 2010\'da yeniden onarıldı.\n\n'
        'Haziresinde 17. ve 18. yüzyıllardan birçok kişi yatıyor: kaptanlar, kapıcıbaşılar, toparabacıbaşılar ve bir Halveti şeyhi. Caminin mektebi bugün yok, ama önündeki sokaklardan birine adını vermiş. Yakınında Malatyalı İsmail Ağa Camii var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tavaşi Hasan Ağa Camii',
        'https://tr.wikipedia.org/wiki/Tava%C5%9Fi_Hasan_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-n5209904925': UzunHikaye(
    metin:
        'Kuzguncuk\'ta, Bağlarbaşı Korusu\'nun içinde, kapısı çinilerle süslü bir köşk var: Abdülmecid Efendi Köşkü. Burası bir zamanlar bir şehzadenin evi ve bir tür sanat akademisiydi.\n\n'
        'Köşkün 1880-1885 arasında eski Mısır Hıdivi İsmail Paşa tarafından av köşkü olarak yapıldığı düşünülüyor. Mimarı belli değil; bazı kaynaklar Alexandre Vallaury\'nin adını veriyor, ama bu kesin değil. İsmail Paşa\'nın ölümünden sonra köşk oğlu Mahmud Hamdi Paşa\'ya geçti. Sultan II. Abdülhamid onu satın alıp Şehzade Abdülmecid Efendi\'ye verdi.\n\n'
        'Abdülmecid Efendi ressam ve sanatseverdi. Köşkünü yazlık olarak kullandı ve dönemin sanatçılarının, edebiyatçılarının ve siyasetçilerinin toplandığı bir kültür merkezine dönüştürdü. Burada özellikle çarşamba günleri resim yaptığı biliniyor. 1918\'de Sultan Vahdettin tahta çıkınca Abdülmecid veliaht oldu ve Dolmabahçe Sarayı\'na taşındı.\n\n'
        'Köşkün en ilginç eseri, doğu giriş sofasındaki "Aşk Çeşmesi" adlı duvar resmi. Abdülmecid Efendi ile ressam Avni Lifij birlikte tasarladı, Avni Lifij fresk tekniğiyle uyguladı. Resim, duvarın ortasındaki iki musluklu mermer çeşmenin etrafını çeviriyor ve köşkün önünde, çeşme başında karşılaşıp sohbet eden, çarıklı, renkli giysili kadınları gösteriyor.\n\n'
        'Bahçe duvarındaki anıtsal giriş kapısına bakın: çini kitabede kûfi yazıyla "Allah\'tan başka galip yoktur" yazıyor. Köşkün kendi kapısının üstünde ise mavi zemin üzerinde başka bir kûfi yazı var. İçeride çiniler, çeşmeler, şömine, mermer havuzlu büyük salon ve üst kattaki vitraylı pencereler dikkat çekiyor.\n\n'
        'Köşkün ahşap harem binaları bugün yok. Üç katlı selamlık binası 1942\'de satıldı, sonra Kazım Taşkent tarafından onarıldı. Bugün Koç Topluluğu tarafından sosyal tesis olarak kullanılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Abdülmecid Efendi Köşkü',
        'https://tr.wikipedia.org/wiki/Abd%C3%BClmecid_Efendi_K%C3%B6%C5%9Fk%C3%BC',
      ),
    ],
  ),
  'osm-w330787764': UzunHikaye(
    metin:
        'Karagümrük\'te, Eski Ali Paşa Caddesi\'nde, eğimli bir arazinin üzerinde bir cami duruyor: Mesih Mehmed Paşa Camii. Hırka-i Şerif Camii\'ne çok yakın.\n\n'
        'Camiyi Sultan III. Murad\'ın vezirlerinden Hadım Mesih Mehmed Paşa yaptırdı. Mesih Paşa, İstanbul\'a dönmeden önce yaklaşık altı yıl Kahire\'de Mısır valisi olarak görev yapmıştı. Camiyi 1584\'te, üçüncü vezirken yaptırmaya başladı. 1 Aralık 1585\'ten 15 Nisan 1586\'ya kadar, yalnızca dört ay sadrazamlık yaptı. Cami 1585-1586\'da tamamlandı.\n\n'
        'Mimarı tartışmalı. Mesih Paşa\'nın türbesindeki yazıya göre mimar Mimar Sinan. Ama Sinan 1584\'te hacca gitmişti ve yokluğunda yerine saray mimarı Mehmed Subaşı bakıyordu. Sinan camiyi otobiyografisinin bir taslağındaki eser listesine koydu, ama sonraki bir versiyonda çıkardı. Bazı kaynaklar ise camiyi Davud Ağa\'ya bağlıyor.\n\n'
        'Caminin en sıra dışı yanı avlusunda. Avlunun ortasında, alışılmış şadırvanın yerinde Mesih Paşa\'nın mezarı var. Paşa 1587\'de camisinin yanına gömülmek için izin almıştı; 1589\'da öldü.\n\n'
        'Arazi doğuya doğru yükseldiği için caminin batı tarafı tonozlu bir alt yapının üstüne oturuyor; bu alt yapıda bir dizi dükkân var. Avluya yandaki kubbeli bir kapıdan girilir. Kurşunla kaplı ana kubbenin çapı 12,8 metre ve 24 pencereli bir kasnağa oturuyor. Mihrap ve minber işçilikleriyle değerli. Çevre duvarının köşesindeki üç musluklu çeşme de caminin tarihini taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mesih Mehmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Mesih_Mehmed_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Mesih Mehmed Pasha Mosque',
        'https://en.wikipedia.org/wiki/Mesih_Mehmed_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w309052097': UzunHikaye(
    metin:
        'Fatih\'te, Balipaşa Caddesi ile Hoca Efendi Sokağı\'nın köşesinde, kesme taştan, tek kubbeli bir cami duruyor: Bali Paşa Camii. Bir vezirin başlayıp bitiremediği, karısının tamamladığı bir cami.\n\n'
        'Camiyi II. Bayezid\'in veziri Malkoçoğlu Bali Paşa yaptırmaya başladı, ama bitiremedi. Eşi Hüma Sultan camiyi 1504\'te tamamlattı. Giriş kapısının sağındaki kitabede de caminin Hüma Hatun tarafından yaptırıldığı yazıyor. Son cemaat yerinin alınlığında ise 1494 tarihi var; tarihler bu yüzden kaynaklarda farklı geçiyor.\n\n'
        'Mimarı da tartışmalı. Tezkiretü\'l-Bünyan ve Tezkiretü\'l-Mimarin adlı eserlere göre caminin mimarı Mimar Sinan. Bazı kaynaklar ise Mimar Ali\'nin adını veriyor. Kesin olan şu: caminin biraz ötesindeki Hüsrev Paşa Türbesi bir Sinan eseri.\n\n'
        'Cami kare planlı ve tek kubbeli; altı sütuna dayanan beş kubbeli bir son cemaat yeri var. Asıl yapı üç dört büyük depremde kısmen yıkıldı. 1935\'te mimar Ekrem Hakkı Ayverdi tarafından, son olarak da 2007\'de onarıldı ve Şubat 2008\'de yeniden ibadete açıldı.\n\n'
        'Dış duvarların içindeki bahçeye girince sekiz büyük çam ağacı sizi karşılıyor. Solda, sekizgen kurşun bir çatının ve sekiz ahşap sütunun örttüğü mermer bir şadırvan, arkasında ise hazire var. İçeri girince ortadaki geniş çemberli büyük şamdana bakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bali Paşa Camii',
        'https://tr.wikipedia.org/wiki/Bali_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1323107762': UzunHikaye(
    metin:
        'Fatih\'in Salmatomruk semtinde, Kariye ile Fethiye Camii\'nin arasında, yolun yaklaşık yarısında, taş ve tuğlanın sırayla dizildiği bir yapı duruyor: Kefeli Camii. Hem adı hem geçmişi, Kırım\'dan gelen bir topluluğun hikâyesini taşıyor.\n\n'
        'Yapının ilk olarak ne için ve ne zaman yapıldığı bugüne kadar belirlenemedi. Kaynaklarda bir kilise ya da bir manastırın yemekhanesi olarak anılıyor; Manuil Manastırı\'na ait olduğu düşünülüyor. Bizans dönemine, 11.-12. yüzyıla tarihleniyor; bazı kaynaklar daha erken bir tarih veriyor.\n\n'
        'Fetihten sonraki hikâyesi daha iyi biliniyor. 1475\'te Osmanlılar Kırım\'daki Kefe\'yi alınca, oranın Ermeni ve Katolik halkının bir kısmı Boğaz\'daki Kefeliköy\'e, bir kısmı da bu yapının bulunduğu yere getirildi. Semte ve yapıya adı onlar verdi; yapı bu topluluğa bırakıldı ve Aziz Nikola Kilisesi olarak kullanıldı. 17. yüzyılda, Sultan IV. Murad döneminde camiye çevrildi. Bu tarih bazı kaynaklarda 1626, bazılarında 1630 olarak geçiyor.\n\n'
        'Yapı yaklaşık 25 metreye 13 metrelik, eğimli bir arazinin üzerine oturuyor. Kuzey cephesinde dışarıdan beş köşeli, içeriden yuvarlak bir apsis var. Cepheler sıvasız; taş ve tuğla almaşık örgüyle yapılmış. Camiye çevrilirken yapı en büyük değişiklikleri yaşadı, ama bu döneme ait bir öğe bugün kalmadı. Cami 1968-1971 arasında onarıldı.\n\n'
        'Bu küçük yapıyı Kariye\'den Fethiye\'ye giderken yolunuzun üstünde görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kefeli Camii',
        'https://tr.wikipedia.org/wiki/Kefeli_Camii',
      ),
    ],
  ),
  'osm-w238027309': UzunHikaye(
    metin:
        'Üsküdar\'da, eğimli bir arazide, yükseltilmiş bir platformun üstünde küçük bir cami duruyor. İçeri girince adının neden "Çinili Cami" olduğunu hemen anlarsınız: duvarların çoğu çinilerle kaplı.\n\n'
        'Camiyi, Sultan I. Ahmed\'in eşi Mahpeyker Kösem Valide Sultan yaptırdı; cami 1640-1641\'de ibadete açıldı. Orta Valide Camii ya da Kösem Valide Sultan Camii diye de anılıyor. Caminin gelirleri, Kösem Sultan\'ın 1651\'de Kapalıçarşı\'nın yakınında yaptırdığı büyük kervansaray Büyük Valide Han\'dan geliyordu. Kösem Sultan, I. Ahmed Türbesi\'nde gömülü.\n\n'
        'Çiniler Osmanlı çini üretiminin önemli merkezlerinden biri olan Kütahya\'dan geldi. Klasik dönemin son önemli örneklerinden sayılıyorlar; ama 16. yüzyıldaki zengin renk ve desen çeşitliliği bu döneme gelindiğinde azalmıştı ve çinilerde mavi, turkuaz ve gri ağır basıyor. Lale, şakayık ve sümbül gibi çiçek motiflerine bakın. Mihrabın iki yanında üç duvar boyunca uzanan bir yazı kuşağı, pencerelerin üstündeki alınlıklarda da yazılar var. Mermer minber altın, kırmızı ve yeşil boyalarla vurgulanmış oymalarla süslü; konik külahı da çinilerle kaplı.\n\n'
        'Cami kare planlı ve yaklaşık 9 metre çaplı tek bir kubbeyle örtülü. Minaresi sonradan, Osmanlı barok döneminde eklendi; şerefesinin altındaki akantus yapraklı oymalar bunu gösteriyor.\n\n'
        'Külliyede bir şadırvan, bir medrese, bir sıbyan mektebi, bir çeşme ve bir hamam da var. Cami 1938\'de ve 1965\'te onarıldı, son restorasyonu 2018\'de tamamlandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çinili Cami',
        'https://tr.wikipedia.org/wiki/%C3%87inili_Cami',
      ),
      HikayeKaynagi(
        'Wikipedia: Çinili Mosque',
        'https://en.wikipedia.org/wiki/%C3%87inili_Mosque',
      ),
    ],
  ),
  'osm-w530624261': UzunHikaye(
    metin:
        'Bu türbede, Osmanlı\'nın en kısa ama en hızlı büyüyen saltanatlarından birinin sahibi yatıyor: Yavuz Sultan Selim.\n\n'
        'Selim 10 Ekim 1470\'te Amasya\'da doğdu, şehzadeliğini Trabzon\'da geçirdi. Tahta kolay çıkmadı; babası II. Bayezid\'e karşı ayaklanarak 1512\'de padişah oldu. Kayınpederi Kırım Hanı Mengli Giray ona askerî destek verdi.\n\n'
        'Saltanatı sadece sekiz yıl sürdü, ama bu sekiz yılda imparatorluk yaklaşık yüzde yetmiş büyüdü. 1514\'te Çaldıran\'da Safevî hükümdarı Şah İsmail\'i yendi ve Tebriz\'e kadar ilerledi; "Yavuz" lakabı bu zaferden sonra ona yakıştırıldı. 1515\'te Dulkadiroğulları Beyliği\'ne son verdi. 1516-1517\'de Mısır Seferi\'yle Memlük Devleti\'ni yıktı; Suriye, Filistin, Hicaz ve Mısır Osmanlı topraklarına katıldı. "İki kutsal caminin hizmetkârı" anlamına gelen unvanı aldı ve Mekke ile Medine\'ye giden hac yollarının koruyucusu oldu. Öldüğünde imparatorluk yaklaşık 3,4 milyon kilometrekareye ulaşmıştı.\n\n'
        'Sert bir hükümdar olarak tanınan Selim\'in bir de şair yanı vardı. Divan edebiyatında "Selîmî" mahlasıyla şiirler yazdı.\n\n'
        'Selim 22 Eylül 1520\'de öldü; yerine oğlu Süleyman geçti. Türbenin önünde durup düşünün: bu kadar kısa sürede bu kadar geniş topraklar kazanan bir padişah, şiir yazacak zamanı da bulmuştu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: I. Selim',
        'https://tr.wikipedia.org/wiki/I._Selim',
      ),
      HikayeKaynagi(
        'Wikipedia: Selim I',
        'https://en.wikipedia.org/wiki/Selim_I',
      ),
    ],
  ),
  'osm-n4506783904': UzunHikaye(
    metin:
        'Bu türbede, Osmanlı tahtında en uzun süre oturan padişah yatıyor: Kanuni Sultan Süleyman. Batı onu "Muhteşem Süleyman" diye anar; Doğu\'da ise adil yönetimi ve yaptığı kanunlar yüzünden "Kanuni" denir.\n\n'
        'Süleyman 6 Kasım 1494\'te Trabzon\'da doğdu. Şehzadeyken Şebinkarahisar, Bolu, Kefe ve Saruhan\'da sancakbeyliği yaptı. Saruhan\'dayken, ileride sadrazamı olacak Pargalı İbrahim\'le yakın bir dostluk kurdu. Babası Yavuz Sultan Selim ölünce, 30 Eylül 1520\'de tahtın tek vârisi olarak padişah oldu.\n\n'
        'Saltanatı yaklaşık 46 yıl sürdü. 13 kez sefere çıktı ve saltanatının on yıldan fazlasını seferlerde geçirdi. 1521\'de Belgrad\'ı, 1522\'de Rodos\'u aldı. 1526\'da Mohaç\'ta Macar ordusunu yendi; yaklaşık iki saat süren bu muharebe, tarihin en kısa meydan savaşlarından biri sayılır. 1529\'da Viyana\'yı kuşattı ama alamadı. Onun döneminde imparatorluğun ekonomik, askerî ve siyasi gücü zirveye ulaştı; tebaasının sayısı en az 25 milyona çıktı.\n\n'
        'Süleyman\'ın da bir şair yanı vardı; "Muhibbî" mahlasıyla şiirler yazdı. Eşi Hürrem Sultan\'la ilişkisi de Osmanlı geleneklerini değiştirdi: onu azat edip nikâhladı.\n\n'
        'Süleyman 1566\'da, son seferinde, Zigetvar Kalesi önünde öldü. Bu türbenin hemen yakınında Hürrem Sultan\'ın türbesi var. Türbenin önünde durup düşünün: zirvedeki bir imparatorluğun hükümdarı, yetmiş yaşını geçmişken hâlâ seferdeydi ve son gününü bir kuşatmada geçirdi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: I. Süleyman',
        'https://tr.wikipedia.org/wiki/I._S%C3%BCleyman',
      ),
      HikayeKaynagi(
        'Wikipedia: Suleiman the Magnificent',
        'https://en.wikipedia.org/wiki/Suleiman_the_Magnificent',
      ),
    ],
  ),
  'osm-n4506862293': UzunHikaye(
    metin:
        'Süleymaniye Camii\'nin haziresindeki bu türbede, Osmanlı tarihinin en güçlü ve en çok konuşulan kadınlarından biri yatıyor: Hürrem Sultan. Avrupa\'da Roksolana diye bilinir.\n\n'
        'Hürrem 1502-1506 arasında, büyük olasılıkla o zamanki Lehistan Krallığı topraklarındaki Rohatyn\'de, Ruten kökenli bir ailede doğdu. Bir köle akını sırasında Kırım Tatarları tarafından esir alındı ve İstanbul\'a getirildi. Saraya, harem bölümüne girdi ve Sultan Süleyman\'ın en sevdiği kişi oldu. Süleyman ona "güler yüzlü, neşeli" anlamına gelen Hürrem adını verdi.\n\n'
        'Hürrem, Osmanlı geleneklerini birçok kez bozdu. Eski geleneğe göre bir cariye padişaha yalnızca bir erkek çocuk verebilirdi; Hürrem\'in ise beş oğlu oldu: Mehmed, Abdullah, Selim, Bayezid ve Cihangir. Kızı Mihrimah da tarihte adını bırakan bir sultan oldu. Süleyman, eşi benzeri görülmemiş bir şekilde Hürrem\'i azat etti ve onunla nikâhlandı. Hürrem, onun için yaratılan "haseki sultan" unvanını alan ilk kişi oldu ve hayatının geri kalanını sarayda geçirdi. Onunla birlikte, Osmanlı tarihinde "Kadınlar Saltanatı" denen dönem başladı.\n\n'
        'Hürrem 15 Nisan 1558\'de İstanbul\'da öldü ve yapımı yeni tamamlanan Süleymaniye Camii\'nin haziresine gömüldü. Oğlu Selim, Süleyman\'dan sonra II. Selim adıyla padişah oldu.\n\n'
        'Bu türbeden birkaç adım ötede Kanuni\'nin türbesi var. Esir olarak getirilen bir genç kız ile dünyanın en güçlü hükümdarlarından biri, şimdi aynı bahçede yan yana yatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hürrem Sultan',
        'https://tr.wikipedia.org/wiki/H%C3%BCrrem_Sultan',
      ),
    ],
  ),
  'osm-n1620494633': UzunHikaye(
    metin:
        'Eminönü\'nde, Yeni Cami\'nin yanındaki bu türbede, Osmanlı\'yı yıllarca fiilen yöneten bir kadın yatıyor: Hatice Turhan Sultan.\n\n'
        'Kökeni kesin bilinmiyor. Ukraynalı ya da Rus bir köylü kızı olduğuna, Tatar esirciler tarafından kaçırıldığına dair rivayetler var; gezgin Tavernier ise onun Çerkes olduğunu yazar. Saraya gelen genç kız, Sultan İbrahim\'in eşlerinden biri oldu ve oğlu Mehmed\'i doğurdu.\n\n'
        'Oğlu IV. Mehmed çok küçük yaşta tahta çıktı ve Turhan, sadece 21 yaşında, valide sultan oldu. Bu unvanı alan en genç kadın oydu; üstelik 35 yıl boyunca bu unvanı taşıdı, hiçbir valide sultan bu kadar uzun sürmedi. 1651-1656 arasında resmî naibe olarak imparatorluğu yönetti. Osmanlı tarihinde resmî naibe olarak devleti yöneten iki kadından biri oydu; diğeri Kösem Sultan\'dı. Turhan, "Kadınlar Saltanatı" denen dönemin son büyük temsilcisi sayılır.\n\n'
        'Turhan\'ın en kalıcı izi yaptırdığı yapılar. 1660\'taki büyük İstanbul yangınından sonra, yarım kalmış Yeni Cami\'nin tamamlanmasını ve yanına Mısır Çarşısı\'nın yapılmasını o emretti. Çarşının dükkânlarının kira geliri caminin bakımına ayrıldı.\n\n'
        'Turhan Sultan 4 Ağustos 1683\'te Edirne\'de öldü. Türbeden çıkınca Yeni Cami\'ye ve Mısır Çarşısı\'na bakın: üç yüz altmış yıldır Eminönü\'nün kalbi, bir valide sultanın kararıyla atıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hatice Turhan Sultan',
        'https://tr.wikipedia.org/wiki/Hatice_Turhan_Sultan',
      ),
      HikayeKaynagi(
        'Wikipedia: Turhan Sultan',
        'https://en.wikipedia.org/wiki/Turhan_Sultan',
      ),
      HikayeKaynagi(
        'Vikipedi: Mısır Çarşısı',
        'https://tr.wikipedia.org/wiki/M%C4%B1s%C4%B1r_%C3%87ar%C5%9F%C4%B1s%C4%B1',
      ),
    ],
  ),
  'osm-w530624263': UzunHikaye(
    metin:
        'Fatih\'te, Yavuz Selim Camii\'nin haziresindeki bu türbede, Tanzimat\'ı ilan eden padişah yatıyor: Sultan Abdülmecid.\n\n'
        'Abdülmecid 25 Nisan 1823\'te İstanbul\'da doğdu; II. Mahmud ile Bezmialem Sultan\'ın oğluydu. Batı kültürüyle yetişti, iyi Fransızca konuşur ve Batı müziğini severdi. Babası gibi yenilik yanlısıydı. 1839 yazında, babasının ölümü üzerine tahta çıktı.\n\n'
        'Saltanatının en önemli olayı tahta çıkışının hemen ardından geldi. Dışişleri bakanı Mustafa Reşid Paşa\'nın hazırladığı Tanzimat Fermanı ilan edildi ve Osmanlı\'da reformlar dönemi başladı. Abdülmecid, Mustafa Reşid, Âli ve Fuad paşalar gibi devlet adamlarına reform için alan tanıdı.\n\n'
        'Abdülmecid\'in bir yardım hikâyesi bugün hâlâ anılıyor. 1840\'larda İrlanda\'da milyonu aşkın insanın öldüğü büyük kıtlık sırasında, İrlandalı bir doktor ona kendi ailesini de bu kıtlıkta kaybettiğini anlattı. Bunun üzerine padişah, gemiyle İrlanda\'ya gıda yardımı gönderilmesini sağladı. Türkçe kaynaklara göre bu yardım İrlanda\'da hâlâ takdirle anılıyor.\n\n'
        'Abdülmecid, babası gibi verem hastalığına yakalandı ve 25 Haziran 1861\'de, sadece 38 yaşında, Ihlamur Kasrı\'nda öldü. Osmanlı\'nın son dört padişahı onun oğullarıydı; en çok oğlu padişah olan Osmanlı hükümdarı oydu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Abdülmecid',
        'https://tr.wikipedia.org/wiki/Abd%C3%BClmecid',
      ),
      HikayeKaynagi(
        'Wikipedia: Abdülmecid I',
        'https://en.wikipedia.org/wiki/Abd%C3%BClmecid_I',
      ),
    ],
  ),
  'osm-w109836395': UzunHikaye(
    metin:
        'Bu türbede, hiç sefere çıkmadığı hâlde imparatorluğun en geniş sınırlarına ulaştığı dönemin padişahı yatıyor: Sultan III. Murad.\n\n'
        'Murad 4 Temmuz 1546\'da, babası II. Selim\'in sancakbeyliği yaptığı Manisa\'da doğdu. Annesi Venedik asıllı Nurbanu Sultan\'dı. Dedesi Kanuni Sultan Süleyman onu genç yaşta Akşehir\'e sancakbeyi olarak atadı. Babası ölünce, 27 Aralık 1574\'te tahta çıktı.\n\n'
        'Murad sarayından pek çıkmadı ve hiç sefere gitmedi, ama ordusu çok uzaklarda savaştı. Saltanatının ilk yıllarında Fas Osmanlı\'ya bağlandı. 1578\'de başlayan Osmanlı-Safevî savaşı on iki yıl sürdü ve Osmanlı zaferiyle bitti; imparatorluk doğuda en geniş sınırlarına ulaştı. Onun döneminde İngiltere Kraliçesi I. Elizabeth\'in İngilteresi ile ilişkiler gelişti; iki ülkenin ortak düşmanı İspanya\'ydı.\n\n'
        'Saltanatının ilk yıllarında devleti büyük ölçüde sadrazam Sokollu Mehmed Paşa yönetti. 1579\'da Sokollu bir suikastla öldürüldü. Ondan sonra Murad\'ın eşi Safiye Sultan devlet yönetiminde etkili oldu.\n\n'
        'Murad sanatın büyük bir hamisiydi. "Muradî" mahlasıyla şiirler yazdı ve Hz. Muhammed\'in hayatını anlatan resimli "Siyer-i Nebi" gibi büyük el yazmalarını yaptırdı.\n\n'
        'Saltanatının sonlarında Avusturya ile uzun bir savaş başladı. Murad, bu savaş sürerken 16 Ocak 1595\'te felç geçirerek öldü. Türbenin önünde durup düşünün: sarayından hiç ayrılmayan bir padişahın döneminde imparatorluk Fas\'tan doğudaki en geniş sınırlarına uzanıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: III. Murad',
        'https://tr.wikipedia.org/wiki/III._Murad',
      ),
      HikayeKaynagi(
        'Wikipedia: Murad III',
        'https://en.wikipedia.org/wiki/Murad_III',
      ),
    ],
  ),
  'osm-n13385771382': UzunHikaye(
    metin:
        'Burada, Avrupa\'ya resmî bir gezi yapan ilk Osmanlı padişahı yatıyor: Sultan Abdülaziz.\n\n'
        'Abdülaziz 8 Şubat 1830\'da doğdu; II. Mahmud\'un oğluydu. Ağabeyi Abdülmecid 1861\'de ölünce tahta çıktı. Onun saltanatı, Kırım Savaşı\'ndan sonra imparatorluğun toparlandığı ve yirmi yıldır süren Tanzimat reformlarının devam ettiği bir döneme denk geldi. Ama imparatorluk artık giderek daha çok Avrupa\'dan alınan borçlara dayanıyordu.\n\n'
        'Abdülaziz\'in saltanatının ilk on yılında devlet işlerini büyük ölçüde Fuad Paşa ve Âli Paşa yürüttü; reformlar hızlandı.\n\n'
        'Saltanatının en dikkat çekici olayı 1867 yazında yaptığı yolculuktur. Abdülaziz, Batı Avrupa\'ya diplomatik bir gezi yapan ilk Osmanlı padişahı oldu; Paris, Londra ve Viyana gibi başkentleri ziyaret etti.\n\n'
        'Saltanatı acı bir sonla bitti. 30 Mayıs 1876\'da bir hükümet darbesiyle tahttan indirildi ve birkaç gün sonra, 4 Haziran 1876\'da öldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Abdulaziz',
        'https://en.wikipedia.org/wiki/Abdulaziz',
      ),
    ],
  ),
  'osm-w473891834': UzunHikaye(
    metin:
        'Bu türbede, hayatının yarısını kapalı bir sarayda geçirdikten sonra 64 yaşında padişah olan bir hükümdar yatıyor: Sultan V. Mehmed Reşad.\n\n'
        'Mehmed Reşad 2 Kasım 1844\'te eski Çırağan Sarayı\'nda doğdu; Sultan Abdülmecid\'in oğluydu. Annesi Gülcemal Kadın Efendi verem yüzünden öldüğünde yedi yaşındaydı. Babası ve amcası Abdülaziz\'in saltanatlarında rahat ve özgür bir şehzadelik yaşadı.\n\n'
        'Her şey ağabeyi II. Abdülhamid tahta çıkınca değişti. 1876\'dan 1909\'a kadar, otuz üç yıl boyunca veliaht olarak Dolmabahçe Sarayı\'nın veliaht dairesinde kapalı bir hayat yaşamak zorunda kaldı. Sürekli denetim altındaydı; başkalarıyla görüşmesi ve İstanbul\'da gezmesi yasaktı. Rivayete göre Reşad\'ın gözleri maviydi ve Abdülhamid ona nazar değdireceğinden korktuğu için onunla yüz yüze görüşmekten kaçınırdı.\n\n'
        'Reşad bu uzun yalnızlık yıllarını kitaplarla geçirdi. Fars edebiyatına, Mevleviliğe ve özellikle Mesnevi\'ye derin bir ilgi duyuyordu.\n\n'
        '1909\'da Abdülhamid tahttan indirilince Reşad padişah oldu. Ama meşruti bir hükümdardı; devlet işlerinde etkisi azdı. Saltanatının ilk yarısı sert siyasi çekişmelerle, ikinci yarısı ise Birinci Dünya Savaşı ve İttihat ve Terakki\'nin üç paşasının egemenliğiyle geçti. Reşad, savaşın bitmesine birkaç ay kala, 3 Temmuz 1918\'de İstanbul\'da öldü.\n\n'
        'Türbenin önünde durup düşünün: otuz üç yıl bir sarayın içinde bekleyen bir şehzade, sonunda tahta çıktığında imparatorluğun son büyük savaşının ortasında kaldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: V. Mehmed',
        'https://tr.wikipedia.org/wiki/V._Mehmed',
      ),
      HikayeKaynagi(
        'Wikipedia: Mehmed V',
        'https://en.wikipedia.org/wiki/Mehmed_V',
      ),
    ],
  ),
  'osm-w103953125': UzunHikaye(
    metin:
        'Bu türbede, adını İstanbul\'un en ünlü camilerinden birine veren padişah yatıyor: Sultan I. Ahmed. Sultanahmet Camii\'ni o yaptırdı.\n\n'
        'Ahmed 18 Nisan 1590\'da Manisa\'da doğdu; babası sonradan III. Mehmed adıyla padişah olacak şehzade, annesi Handan Sultan\'dı. Babasının beklenmedik ölümünden sonra, 22 Aralık 1603\'te, henüz 13 yaşındayken tahta çıktı. O güne kadarki en genç Osmanlı padişahı ve bir sancakta yöneticilik yapmadan tahta çıkan ilk padişah oydu.\n\n'
        'Ahmed\'in saltanatının tarihe geçen en önemli kararı, bir kardeşi öldürmemek oldu. Osmanlı\'da yıllardır uygulanan geleneğe göre tahta çıkan padişah, taht kavgasını önlemek için kardeşlerini öldürtürdü. Ahmed ise kardeşi Şehzade Mustafa\'yı öldürtmedi. Bu, kardeş katli geleneğindeki ilk büyük kırılmaydı. Tahta hanedanın en büyük erkek üyesinin geçmesini öngören usul de böylece başladı.\n\n'
        'Saltanatının ilk yıllarında annesi Handan Sultan devlet işlerinde etkili oldu. O dönemde Avusturya ve Safevîlerle savaşlar sürüyordu. 1606\'da Avusturya ile imzalanan Zitvatorok Antlaşması\'yla, Avusturya arşidükü protokolde Osmanlı padişahıyla eşit sayıldı. Ahmed hiç bizzat sefere çıkmadı. "Bahtî" mahlasıyla şiirler yazdı.\n\n'
        'Ahmed 22 Kasım 1617\'de, sadece 27 yaşında öldü. Türbeden çıkınca camiye dönüp bakın: genç yaşta ölen bu padişahın adı, dört yüz yıldır şehrin en ünlü meydanında ve camisinde yaşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: I. Ahmed',
        'https://tr.wikipedia.org/wiki/I._Ahmed',
      ),
      HikayeKaynagi(
        'Wikipedia: Ahmed I',
        'https://en.wikipedia.org/wiki/Ahmed_I',
      ),
    ],
  ),
  'osm-w109836394': UzunHikaye(
    metin:
        'Bu türbede, Kanuni\'den otuz yıl sonra ordusunun başında sefere çıkan ilk padişah yatıyor: Sultan III. Mehmed.\n\n'
        'Mehmed 26 Mayıs 1566\'da Manisa Sarayı\'nda doğdu; III. Murad ile Safiye Sultan\'ın oğluydu. Doğduğunda Osmanlı tahtında hâlâ Kanuni Sultan Süleyman oturuyordu. Babası ölünce, 27 Ocak 1595\'te tahta çıktı.\n\n'
        'Saltanatının başı karanlıktır. Tahta çıktığında, o dönemin geleneğine göre on dokuz kardeşini öldürttü; bu olay halk arasında büyük tepki uyandırdı. Ardından taht kavgalarını önlemek için şehzadelerin sancaklara gönderilmesi usulünü kaldırdı.\n\n'
        'Tahta çıktığında Avusturya ile uzun bir savaş sürüyordu. Mehmed ordunun başına geçti ve Kanuni\'den otuz yıl sonra bizzat sefere çıkan ilk padişah oldu. 12 Ekim 1596\'da Eğri Kalesi\'ni aldı ve "Eğri Fatihi" unvanını kazandı. Ardından Haçova\'da Haçlı ordusuyla karşılaştı; bu savaş, Osmanlı\'nın kazandığı son büyük meydan savaşı oldu. Onun döneminde İngiltere Kraliçesi I. Elizabeth\'in sarayıyla da yazışmalar yapıldı.\n\n'
        'Mehmed "Adlî" mahlasıyla şiirler yazdı. 21 Aralık 1603\'te İstanbul\'da öldü; yerine 13 yaşındaki oğlu Ahmed geçti. Oğlu Ahmed, kardeşini öldürtmeyerek bu geleneği kıracaktı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: III. Mehmed',
        'https://tr.wikipedia.org/wiki/III._Mehmed',
      ),
      HikayeKaynagi(
        'Wikipedia: Mehmed III',
        'https://en.wikipedia.org/wiki/Mehmed_III',
      ),
    ],
  ),
  'osm-w333112194': UzunHikaye(
    metin:
        'Bahçekapı\'daki bu türbede, halkın arasına karışmayı seven, iyi niyetiyle anılan bir padişah yatıyor: Sultan I. Abdülhamid.\n\n'
        'Abdülhamid 20 Mart 1725\'te İstanbul\'da doğdu; III. Ahmed\'in oğlu, III. Mustafa\'nın kardeşiydi. Tahta 1774\'te çıktı. Devraldığı imparatorluk iflasın eşiğindeydi ve Rusya ile kaybedilen bir savaşın içindeydi. Aynı yıl imzalanan Küçük Kaynarca Antlaşması, Rusya\'ya önemli topraklar ve haklar verdi. Saltanatı sırasında Kırım da elden çıktı.\n\n'
        'Abdülhamid bu zor koşullarda yenilik yapmaya çalıştı. Yeniçeri Ocağı\'nın sayımını yaptırdı ve hak etmediği hâlde fazla maaş alanları tespit ettirdi; donanmayı da yenilemeye çalıştı.\n\n'
        'Halkın onu sevmesinin bir nedeni vardı. 1782\'deki büyük İstanbul yangınında bizzat yangın söndürme çalışmalarına katıldı. Kırk dokuz yıl saray duvarları arasında yaşadıktan sonra padişah olunca İstanbul\'u sık sık dolaştı, farklı semtleri ziyaret etti; kıyafet değiştirip kimliğini gizleyerek halkın arasına karıştı ve esnafın derdini dinledi. Kaynaklar onu merhametli, nazik ve şefkatli bir hükümdar olarak anlatır.\n\n'
        'Abdülhamid Beylerbeyi\'nde bir cami ve okul, Emirgan\'da bir cami ve çeşme yaptırdı. Bahçekapı\'da da bir sebil, bir imaret, bir kütüphane ve bu türbeyi yaptırdı; o yapıların çoğunun yerinde bugün Dördüncü Vakıf Han duruyor. Abdülhamid 7 Nisan 1789\'da öldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: I. Abdülhamid',
        'https://tr.wikipedia.org/wiki/I._Abd%C3%BClhamid',
      ),
      HikayeKaynagi(
        'Wikipedia: Abdul Hamid I',
        'https://en.wikipedia.org/wiki/Abdul_Hamid_I',
      ),
    ],
  ),
  'osm-n13385771381': UzunHikaye(
    metin:
        'Bu türbede, Osmanlı tahtına en küçük yaşta çıkan ve Kanuni\'den sonra en uzun süre hüküm süren padişah yatıyor: Sultan IV. Mehmed. Ava düşkünlüğü yüzünden ona "Avcı Mehmed" denir.\n\n'
        'Mehmed 2 Ocak 1642\'de İstanbul\'da doğdu; Sultan İbrahim ile Hatice Turhan Sultan\'ın oğluydu. Babası 1648\'de bir darbeyle tahttan indirilince, henüz altı-yedi yaşındaki Mehmed padişah oldu.\n\n'
        'Saltanatının ilk yılları saray içi bir mücadeleyle geçti. Büyükannesi Kösem Sultan ile annesi Turhan Sultan devlet yönetiminde nüfuz için yarıştı. Kösem Sultan küçük padişahı tahttan indirmeyi planladı, ama plan öğrenildi ve Kösem 1651\'de Turhan Sultan\'ın adamları tarafından öldürüldü.\n\n'
        'Saltanatının orta yılları Köprülü sadrazamlarının dönemiydi ve imparatorluk yeniden güçlendi. Batıda en geniş sınırlara onun döneminde ulaşıldı. Bu dönemde altmış yıldır bitirilemeyen Yeni Cami ve külliyesi tamamlandı, Mısır Çarşısı yapıldı, Rumeli ve Anadolu hisarları onarıldı.\n\n'
        'Mehmed, devletin en buhranlı zamanlarında bile ava gitmekten vazgeçmedi; lakabı buradan geliyor. Çağdaşları ise onu çok dindar bir hükümdar olarak tanıyordu. "Vefâî" mahlasıyla şiirler yazdı. 39 yıllık saltanatı 1687\'de tahttan indirilmesiyle bitti. 6 Ocak 1693\'te Edirne\'de öldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: IV. Mehmed',
        'https://tr.wikipedia.org/wiki/IV._Mehmed',
      ),
      HikayeKaynagi(
        'Wikipedia: Mehmed IV',
        'https://en.wikipedia.org/wiki/Mehmed_IV',
      ),
    ],
  ),
  'osm-w530624260': UzunHikaye(
    metin:
        'Bu türbede, Kanuni Sultan Süleyman\'ın annesi yatıyor: Ayşe Hafsa Sultan. Osmanlı\'nın ilk fiilî valide sultanı sayılır.\n\n'
        'Hafsa Sultan 1478 dolaylarında doğdu. Kökeni uzun süre yanlış bilindi. Yüzyıllar boyunca, Batılı kaynaklar da dahil olmak üzere, onun Kırım Hanı Mengli Giray\'ın kızı olduğu kabul edildi. Son araştırmalar ise başka bir şey söylüyor: Hafsa Sultan kökeni bilinmeyen bir cariyeydi. Mengli Giray\'ın kızı Ayşe Hatun ise Yavuz Sultan Selim\'in başka bir eşiydi. Kayıtlarda babasının adının "Abdülmuin" diye geçmesi de onun bir cariye olduğunun işareti sayılıyor.\n\n'
        'Hafsa Sultan, Şehzade Selim\'in eşi oldu; ondan Süleyman ve en az dört kız çocuğu doğdu. Selim 1512\'de padişah oldu, 1520\'de öldü ve tahta oğlu Süleyman geçti. Böylece Hafsa, padişah annesi oldu.\n\n'
        '1520\'den 1534\'teki ölümüne kadar Hafsa Sultan, Osmanlı İmparatorluğu\'nun en etkili kadınlarından biriydi. Bu yüzden "valide sultan" unvanının resmî olmayan ilk sahibi kabul edilir.\n\n'
        'Hafsa Sultan 19 Mart 1534\'te öldü. Türbenin önünde durup düşünün: kökenini bile bilmediğimiz bir kadın, Osmanlı\'nın en güçlü padişahını yetiştirdi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ayşe Hafsa Sultan',
        'https://tr.wikipedia.org/wiki/Ay%C5%9Fe_Hafsa_Sultan',
      ),
      HikayeKaynagi(
        'Wikipedia: Hafsa Sultan',
        'https://en.wikipedia.org/wiki/Hafsa_Sultan',
      ),
    ],
  ),
  'osm-w498861900': UzunHikaye(
    metin:
        'Kasımpaşa\'daki bu cami, Tersane Camii adıyla da bilinir. Mimar Sinan, onu vezir ve kaptan-ı derya Piyale Mehmed Paşa için 1565 ile 1573 yılları arasında yaptı.\n\n'
        'Caminin asıl şaşırtıcı yanı örtüsü. İstanbul\'daki camilerin çoğu tek büyük kubbenin altında toplanırken burada üçerli iki sıra hâlinde, birbirinin aynı altı kubbe var. Her biri yaklaşık 9 metre çapında ve ortada iki ince granit ayağa yaslanıyor. İstanbul\'da böyle çok kubbeli yalnız iki cami bulunuyor; öbürü Vasat Atik Ali Paşa Camii.\n\n'
        'Minare de alışılmış yerinde değil: kıbleye bakan duvarın karşısındaki duvarın tam ortasında yükseliyor ve 19. yüzyılın ortalarında yeniden yapılmış. İçeride üç duvarı, kobalt mavisi zemin üzerine beyaz sülüs yazılı bir İznik çinisi şeridi dolaşıyor. Duvarlar bugün badanalı, ama başlangıçta süslüymüş; kıble duvarındaki renkli camlar da özgün değil.\n\n'
        'Caminin kuzeybatısındaki kubbeli, sekiz köşeli türbede Piyale Paşa oğulları ve kızlarıyla birlikte yatıyor; içeride toplam on üç sanduka var. Eşi Gevherhan Sultan, II. Selim\'in kızıydı. Paşadan sonra yeniden evlendi ve Ayasofya\'nın yanındaki II. Selim türbesine gömüldü.\n\n'
        'Bir de kayıp çini hikâyesi var. Bugün Paris\'teki Louvre\'da, Lizbon\'daki Calouste Gulbenkian Müzesi\'nde ve Londra\'daki Victoria and Albert Müzesi\'nde sergilenen birbirinin aynı bazı İznik çinili alınlık panolarının, 19. yüzyılda bu camiden sökülmüş olabileceği düşünülüyor. Bu kesin değil, yalnız bir olasılık olarak anılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Piyale Pasha Mosque',
        'https://en.wikipedia.org/wiki/Piyale_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w883967369': UzunHikaye(
    metin:
        'Mihrabat Tabiat Parkı, Beykoz\'da, Kanlıca\'nın güneydoğusunda, Boğaz\'ın hemen yanında uzanan bir koru. 20,12 hektarlık alan 2011 yılında tabiat parkı ilan edildi.\n\n'
        'Burası şehrin ortasında küçük bir orman gibi. Ağaçların çoğu yaprak döken türler: gürgen, Anadolu kestanesi, doğu çınarı, gümüş ıhlamur, kermes meşesi ve sapsız meşe, Norveç akçaağacı ve Balkan akçaağacı. Akdeniz çitlembiği de bu ağaçların arasında. Aralarında erguvan, oya ağacı, puro ağacı, dişbudak, gümüş akasya, kiraz eriği ve güney manolyası da var.\n\n'
        'Ağaçların arasında yalnız insanlar dolaşmıyor. Parkta serçe, kuzgun, ağaçkakan ve saka kuşu görülüyor; yerde de tavşan, sincap, kaplumbağa ve kertenkele yaşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mihrabat Tabiat Parkı',
        'https://tr.wikipedia.org/wiki/Mihrabat_Tabiat_Park%C4%B1',
      ),
    ],
  ),
  'osm-r13234926': UzunHikaye(
    metin:
        'Anadolu Hisarı, Göksu Deresi\'nin Boğaz\'a döküldüğü yerde duruyor. Eski adı Güzelce Hisar; yani "güzel kale". İstanbul\'da ayakta kalan en eski Türk yapısı olarak biliniyor.\n\n'
        'Yeri rastgele seçilmemiş. Kale, Boğaz\'ın en dar noktasında, iki yakanın yalnızca 660 metre olduğu yerde, 7.000 metrekarelik bir alana kuruldu. Bu toprakta daha önce Uranüs\'e adanmış bir Roma tapınağının kalıntıları bulunuyordu. Kaleyi Yıldırım Bayezid, o zaman Bizans\'ın elindeki şehri kuşatmaya hazırlanırken yaptırdı. Tarih konusunda kaynaklar ayrışıyor: Türkçe kaynak 1395 diyor, İngilizce kaynak 1393-1394.\n\n'
        'Boğaz\'dan geçmek o dönemde herkes için hayatiydi. Cenevizliler Bizans\'la birlik olup Karadeniz\'de Kefe, Sinop ve Amasra\'da koloniler kurmuşlardı; gemilerinin buradan geçmesi gerekiyordu. Osmanlılar için de aynı geçit önemliydi. Kale, öncelikle bir gözetleme kalesi olarak yükseldi.\n\n'
        'İç kale, dikdörtgen biçimli, dört katlı bir kule; İngilizce kaynağa göre 25 metre boyunda. İlk yapıldığında giriş kapısı yoktu. Kuleye iç kale surlarına uzanan bir asma köprüden giriliyor, üst katlara içerideki ahşap merdivenlerle çıkılıyordu. İç kale surları üç metre kalınlığında; asıl kalenin surları doğu-batı yönünde 65, kuzey-güney yönünde 80 metre.\n\n'
        'Bayezid\'in kuşatması 1394\'te başladı ama önce Niğbolu Haçlı Seferi, sonra da Ankara Savaşı\'ndaki yenilgiyle yarım kaldı. Ardından 11 yıl süren bir taht kavgası geldi. Yarım asır sonra Fatih Sultan Mehmed, karşı kıyıda Rumeli Hisarı\'nı yaptırırken bu kaleye de dış surlar, gözetleme kuleleri, bir depo ve yaşam alanları ekletti. 1453\'te iki kale birlikte çalışıp Boğaz\'daki gemi trafiğini kesti; bu, şehrin fethine giden yolda önemli bir adım oldu.\n\n'
        'Fetihten sonra kale gümrük binası ve askerî cezaevi olarak kullanıldı, yüzyıllar içinde de harap oldu. Kültür Bakanlığı 1991-1993\'te onardı; son onarıma İstanbul Büyükşehir Belediyesi 2021\'de başladı. Bugün çevresindeki ahşap yalılarla birlikte Boğaz\'ın bu köşesine resim gibi bir görünüm veriyor. İngilizce kaynağa göre içi ziyarete açık değil, ama kıyıdan bakmak da yeterince etkileyici.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Anadolu Hisarı',
        'https://tr.wikipedia.org/wiki/Anadolu_Hisar%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Anadoluhisarı',
        'https://en.wikipedia.org/wiki/Anadoluhisar%C4%B1',
      ),
    ],
  ),
  'osm-w312484207': UzunHikaye(
    metin:
        'Ihlamur Kasrı, Beşiktaş, Yıldız ve Nişantaşı arasındaki vadide, çok eskiden beri Ihlamur Mesiresi diye anılan bir dinlenme alanının içinde duruyor. Bugün çevresinin gürültüsünden ve karmaşasından kendini yüksek duvarlarla koruyor.\n\n'
        'Mesire üç bölümden oluşuyordu: Havuzlu Ihlamur Mahalli, Muhabbet Bahçesi ve Hacı Hüseyin Bağı. III. Ahmed döneminde bir hasbahçeye, yani padişaha ait bir bahçeye dönüştürüldü; I. Abdülhamid ve III. Selim zamanında yeniden düzenlendi.\n\n'
        'Burayı asıl seven Sultan Abdülmecid oldu. Bahçedeki sade bir bağ evine sık sık gelip dinlenir, bazı konuklarını burada kabul ederdi. Ünlü Fransız şair Lamartine de bunlardan biriydi. Sonra Abdülmecid bu küçük evin yerine, 1849-1855 yılları arasında Nigoğos Balyan\'a iki kasır yaptırdı.\n\n'
        'Birincisi Merasim Köşkü; törenler için düşünüldü ve asıl Ihlamur Kasrı odur. Yüksek bir taban üzerinde tek katlı, dikdörtgen planlı, kesme taştan bir yapı. Biraz ilerideki Maiyet Köşkü daha sade ve iki katlı; padişahın maiyeti, kimi zaman da haremi için kullanıldı. Girişinde iki kollu bir merdiven, ortasında bir hol ve köşelerinde dört oda var.\n\n'
        'Bahçenin daha hareketli günleri de oldu. Sultan Abdülaziz horoz ve koç dövüşlerini, güreşlerin bazılarını bu bahçede yaptırırdı. V. Mehmed de sık sık gelip dinlendi; onun zamanında İstanbul\'a gelen Bulgar ve Sırp kralları 1910\'da burada ağırlandı.\n\n'
        'Cumhuriyet\'in ilanından sonra kasır İstanbul Belediyesi\'ne verildi ve Tanzimat Müzesi olarak düzenlendi. 1966\'da Millî Saraylar\'a devredildi, 1985\'te müze-saray olarak ziyarete açıldı. Bugün Cumhurbaşkanlığı Millî Saraylar Başkanlığı\'na bağlı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ihlamur Kasrı',
        'https://tr.wikipedia.org/wiki/Ihlamur_Kasr%C4%B1',
      ),
    ],
  ),
  'osm-w1153649968': UzunHikaye(
    metin:
        'Panorama 1453 Tarih Müzesi, Topkapı Parkı\'nın içinde, İstanbul\'un fethini anlatan bir müze. Yeri bilerek seçilmiş: kuşatmanın geçtiği Topkapı-Edirnekapı surlarının tam karşısında, Osmanlıların surları yardığı noktaya yakın duruyor. Müzenin çevresinden, Konstantinopolis\'e ilk Türk askerinin girdiği Topkapı surları ve Silivrikapı\'daki surlar görülebiliyor.\n\n'
        'Fikrin sahibi ve projenin koordinatörü ressam ve çizgi film yönetmeni Haşim Vatandaş. Tasarım 2003\'te, uygulama 2005\'te başladı; sekiz sanatçı dev resim üzerinde üç yıl çalıştı ve iş 2008\'de bitti. Müze 31 Ocak 2009\'da açıldı. Yaklaşık 5 milyon dolara mal oldu ve Türkiye\'nin ilk panoramik müzesi oldu.\n\n'
        'Resim, 38 metre çaplı bir yarım kürenin iç yüzeyine çizilmiş; 2.350 metrekarelik bu yüzeyde 10.000 figür var. Resimle ziyaretçi platformu arasında, 650 metrekarelik bir alanda üç boyutlu nesneler duruyor. Resimde, 100 yılı aşkın süre eskimeden kalabilen pigment mürekkep kullanıldı.\n\n'
        'Surlardaki yıkılmış bölümler hayal ürünü değil. Yıkıkların yeri ve büyüklüğü, İstanbul\'un ilk belediye başkanı Hızır Bey\'e surların onarımı için sunulan rapora göre çizildi.\n\n'
        'Platforma çıkan ziyaretçi 10 saniye kadar süren bir şaşkınlık yaşayabilir. Gözün başlangıç ve bitiş gibi dayanak noktaları bulamaması yüzünden resmin gerçek boyutu ilk anda kavranamıyor. Kapalı bir binaya girdiğin hâlde yeniden açık havaya, savaşın ortasına çıkmış gibi hissediyorsun. Etrafını top sesleri, askerlerin tekbirleri ve Mehter Marşı sarıyor.\n\n'
        'Müze, T1 ve T4 tramvay hatlarının Topkapı durağında.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Panorama 1453 Tarih Müzesi',
        'https://tr.wikipedia.org/wiki/Panorama_1453_Tarih_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Panorama 1453 History Museum',
        'https://en.wikipedia.org/wiki/Panorama_1453_History_Museum',
      ),
    ],
  ),
  'osm-w1458321039': UzunHikaye(
    metin:
        'Eminönü\'nde, eski adı Acımusluk Sokağı olan bugünkü Cemal Nadir Sokak\'ta, yerin altında Bizans\'tan kalma bir yapı var. Acımusluk Sokağı Sarnıcı\'nın, 1078\'de yapılan Botaneiates, diğer adıyla Kalamanos Sarayı\'nın mahzeni olduğu tahmin ediliyor. Bizans döneminde su deposu olarak kullanıldığı düşünülüyor; Osmanlı döneminde ne işe yaradığı ise net bilinmiyor.\n\n'
        'Sarnıç yer üstünden de fark edilebiliyor: Osmanlı döneminde açılmış, sokağa bakan pencereleri kuzeydoğu duvarında duruyor. İçerisi tuğladan yapılmış, tonozlarla örtülü. Yan yana tonozlu odalar, bir salonun duvar dibinde her sırası altışar sütundan oluşan iki sıra mermer sütun, sağ tarafta sonradan eklendiği sanılan oval bir sarnıç ve bir dehlizle biten uzun bir koridor var. Sütunlu salonun gerisinde su dolu, beşik tonozlu ve mihrap biçiminde apsisi olan bir mekân bulunuyor. Yapı, sokaktaki Hoca Kasım Günani Camii hizasına kadar uzanıyor. İlk planı 1895\'te çizildi.\n\n'
        'Bu sarnıcın hikâyesi biraz da kayboluşun hikâyesi. Bugün yapı şahısların mülkiyetinde; girilebilen bölümleri işyeri ve depo olarak, bir kısmı hurda deposu olarak kullanılıyor; yapının bir bölümü de otopark. Çatısındaki ağaçların kökleri içeri kadar uzanıp çatlaklar açıyor, yağmur suyu tonozlarda rutubet ve tuz bırakıyor. Kaynağa göre sarnıç korunmuyor ve onarımı için resmî bir girişim yok. Bugün içini gezmek mümkün değil; ama sokaktaki pencereleri, altında bir Bizans sarayının mahzeni olabileceğini hatırlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Acımusluk Sokağı Sarnıcı',
        'https://tr.wikipedia.org/wiki/Ac%C4%B1musluk_Soka%C4%9F%C4%B1_Sarn%C4%B1c%C4%B1',
      ),
    ],
  ),
  'osm-w225989341': UzunHikaye(
    metin:
        'Karaköy\'deki Yeraltı Camii\'nin adı kendini anlatıyor: ibadet alanı ve asıl bölümleri yerin altında. Öbür adı Kurşunlu Mahzen. İngilizce kaynağa göre bu ad, esir alınan Emevî askerlerinin eşyalarının burada erimiş kurşunla mühürlenip saklandığı anlatısından geliyor. Osmanlı resmî kayıtlarında ise Mahzen-i Sultani diye geçiyor.\n\n'
        'Yapının yaşı kesin bilinmiyor. Evliya Çelebi\'ye göre burası 711\'de Ömer bin Abdülaziz\'in yaptırdığı, sonra camiye çevrilen bir kuledir. Bizans kaynaklarına göre ise burası Kastellion ton Galatou adlı bir hisarın mahzeniydi. 10. yüzyıla ait bir kaynak, hisarı İmparator Tiberios\'un Konstantinopolis önlerine kadar gelen bir Bulgar kağanına karşı yaptırdığını söyler; Türkçe kaynak Arap akınlarına karşı yapıldığını da yazıyor. Kesin olan, buranın Haliç\'in girişini korumasıydı. Tarihçi Theophanes, 717-718\'deki Emevî kuşatmasında Haliç\'e gerilen zincirin bir ucunun buraya bağlandığını yazar. 15. yüzyılda Cristoforo Buondelmonti\'nin çizimlerinde, yüksek duvarlı bir avlu ve yüksek bir kule görülür.\n\n'
        'Fetihten sonra mahzen cephane deposu ve su sarnıcı olarak kullanıldı. Vezir Köse Bahir Mustafa Paşa onu 1750\'lerde camiye dönüştürdü. 1754 depremi yapıya zarar verdi; I. Mahmud onu yeniden yaptırdı ve cami 1756\'da tamamlandı. Giriş kapısının üstündeki I. Mahmud tuğrası, İstanbul\'da bir kitabe üstünde görülen en eski tuğra.\n\n'
        'Dikdörtgen planlı mahzende elli dört kalın paye tonozları taşıyor. Cami gün ışığını yalnız deniz tarafındaki duvarda açılmış pencerelerden alıyor.\n\n'
        'Asıl hikâye mahzenin içindeki makam kabirlerinde. 1753\'te bir Nakşibendi dervişi, mahzende kabirler olduğunun rüyasında kendisine gösterildiğini söyledi; bunun üzerine sandukalar eklendi. Bir odada sahabeden Amr bin el-Âs\'a ve Vehb bin Hüşeyre\'ye adanmış iki ahşap sanduka, öbüründe Süfyan bin Uyeyne\'nin sandukası var. Yerel anlatılara göre bu kişiler Konstantinopolis\'e yapılan bir sefer sırasında esir düşüp işkenceyle öldürüldü. Kaynaklar burada açık: Amr bin el-Âs\'ın Mısır\'da, Süfyan bin Uyeyne\'nin Mekke\'de öldüğü biliniyor, Vehb bin Hüşeyre adında bir sahabeye dair ise neredeyse hiç kayıt yok. Bu yüzden bunlar mezar değil, hatıra için yapılmış makam kabirleri. Yine de cami, Eyüpsultan\'dan sonra İstanbul\'da en çok ziyaret edilen kutsal mekân olarak görülüyor.\n\n'
        'Camiye Kemankeş Caddesi\'nden ya da Karantina Sokağı\'ndan merdivenlerle girilir; Karaköy vapur iskelesine yakındır.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yeraltı Camii',
        'https://tr.wikipedia.org/wiki/Yeralt%C4%B1_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Yeraltı Mosque',
        'https://en.wikipedia.org/wiki/Yeralt%C4%B1_Mosque',
      ),
    ],
  ),
  'osm-w183279512': UzunHikaye(
    metin:
        'Altunizade Camii, öbür adıyla İsmail Zühtü Paşa Camii, Üsküdar\'da adını mahalleye vermiş bir yapı. Onu Altunizade İsmail Zühtü Paşa yaptırdı. Yapımına 1865\'te başlandı; Türkçe kaynağa göre bir yıl sonra, 1866\'da ibadete açıldı. İngilizce kaynak onu muhtemelen İstanbul\'un Anadolu yakasındaki Osmanlı camilerinin son örneği sayıyor.\n\n'
        'Cami başta bir külliyenin parçasıydı. Etrafına bir sıbyan mektebi ya da rüştiye, hamam, namaz vakitlerini belirleyen bir muvakkithane, çeşme, imam ve müezzin için konutlar, bir fırın ve sıra sıra dükkânlar yapıldı. Bugün bunlardan yalnız bazı dükkânlar kalmış. Yaptıran paşa da caminin haziresinde yatıyor.\n\n'
        'Yapının üslubu dönemini ele veriyor. Cami, Osmanlı\'nın son döneminde görülen barok üslupla yapıldı; bunu en kolay alışılmadık büyüklükteki pencerelerinden anlamak mümkün. Kare planlı, kesme kalkerden bir yapı; tek kubbesi, köşelerdeki dört sütunun taşıdığı dört kemere oturuyor. Kubbenin içi 16 dilime bölünmüş, ortası dikkat çeksin diye maviye boyanmış ve bir ayet taşıyor. Mermer minberi, Hırka-i Şerif Camii\'ndeki gibi bir su bardağı biçiminde.\n\n'
        'En ilginç ayrıntı minarenin tepesinde. Klasik Osmanlı camilerinde külahlar kurşunla kaplanırken burada külah taştan ve bir sadrazam kavuğu biçiminde yapılmış. Minarenin ortasında da süs olarak bir yıldız sırası dolaşıyor.\n\n'
        'Zamanla harap olan cami 2005\'te kapsamlı bir onarımdan geçti ve bugün çok iyi durumda.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Altunizade Camii',
        'https://tr.wikipedia.org/wiki/Altunizade_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Altunizade Mosque',
        'https://en.wikipedia.org/wiki/Altunizade_Mosque',
      ),
    ],
  ),
  'osm-n8330028656': UzunHikaye(
    metin:
        'Bu korugan, yani askerî mevzi, II. Dünya Savaşı yıllarında Trakya\'yı korumak için kurulan Çakmak Hattı\'ndan kalma. Hat, Terkos Gölü yakınlarından başlayıp Büyükçekmece\'ye kadar iki sıra hâlinde uzanıyordu. Bu hatlar boyunca bir kısmı büyük, bir kısmı küçük koruganlar yapıldı ve aralarına duvar, tel ve demir engeller çekildi.\n\n'
        'Hattın adı, onu planlayan Genelkurmay Başkanı Mareşal Fevzi Çakmak\'tan geliyor. Çakmak, Fransızların Majino Hattı\'nı örnek alarak Trakya\'da betonla çeliği birleştiren sabit bir savunma hattı tasarladı ve ona kendi soyadını vermek istedi. Atatürk bu plana karşı çıktı. Kaynağın aktardığına göre şöyle demişti: "Savaş, oldum olası toprak üstünde yapılır ve toprak üstünde kazanılır, yahut kaybedilir. Çakmak Hattı ne kadar güçlü olursa olsun ömrü, bir muharebeninki kadar kısadır. Ben milletimin parasını bir kapris uğruna toprak altına gömdürmem."\n\n'
        'Atatürk\'ün 10 Kasım 1938\'deki ölümünden sonra İsmet İnönü cumhurbaşkanı oldu. Savaşın çıkacağı anlaşılınca Genelkurmay, Balkanlar\'dan gelebilecek bir saldırıya karşı hattı önce Kırklareli\'nin kuzeyinde kurdu. Şubat 1941\'de Almanlar Bulgaristan\'ı işgal edip Türkiye sınırına dayanınca hattın Çatalca\'ya çekilmesine karar verildi. Almanya Yunanistan\'ı da işgal edince Türkiye\'ye Güney Trakya\'dan da komşu oldu; kuzeydeki hat arkadan kesilebilirdi. Bu yüzden İnönü ordunun Çatalca hattına çekilmesini istedi.\n\n'
        'İnşaat kolay ilerlemedi. Ülke yılda ancak 380.000 ton çimento üretebiliyordu ve çimentonun, demirin yetmemesi yapımı yavaşlattı. Kaynak, Çakmak Hattı\'nda soğuktan birçok askerin hayatını kaybettiğini, Çatalca\'daki köylerde halkın sıkıntı çektiğini, bir kısmının Anadolu\'ya geçtiğini de yazıyor.\n\n'
        'Bugün Doğu Trakya\'da bu hatta ait koruganlar hâlâ görülebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çakmak Hattı',
        'https://tr.wikipedia.org/wiki/%C3%87akmak_Hatt%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Çakmak Line',
        'https://en.wikipedia.org/wiki/%C3%87akmak_Line',
      ),
    ],
  ),
  'osm-w1037217033': UzunHikaye(
    metin:
        'Beşiktaş\'ta, Serencebey Yokuşu\'ndaki Ertuğrul Tekke Camii bir külliyenin parçası: cami, tekke, misafirhane, türbe, çeşme ve kütüphane. Onu II. Abdülhamid yaptırdı ve yapı 1887\'de bitti. Asıl mimarı bilinmiyor.\n\n'
        'Külliye, Şazelî tarikatının Medenî kolunun kurucusu, Libyalı sufi Şeyh Hamza Zafir\'e adandı. Adını, Osman Gazi\'nin babası Ertuğrul Gazi\'den aldı. İngilizce kaynağa göre ad, Domaniç yöresinden Türklerden oluşan saray muhafız birliği Ertuğrul Alayı\'ndan da geliyor.\n\n'
        'Bu yapının bir amacı vardı. Külliye esas olarak, İslam dünyasından İstanbul\'a gelen şeyhler ve âlimler için bir konukevi olarak yapıldı. Böylece halifeliğin İslam dünyasındaki konumu güçlendirilmek isteniyordu.\n\n'
        'Şeyh Hamza Zafir 1903\'te öldü. Türbesini İtalyan mimar Raimondo D\'Aronco, 1905-1906\'da caminin yanına yaptı; kütüphane ve çeşme de bu sırada eklendi. Şeyhin ölümünden sonra iki kardeşi Muhammed Zafir Efendi ve Beşir Zafir Efendi tekkenin şeyhi oldu; onlar da ağabeylerinin yanında, aynı türbede yatıyor.\n\n'
        'Cami ve konukevleri ahşap. İngilizce kaynağa göre cami geç Osmanlı\'nın klasik mimarisini yansıtıyor, türbe, kütüphane ve çeşme ise art nouveau üslubunda. Türkçe kaynak ise camiyi de art nouveau ile anıyor.\n\n'
        '1925\'te tekkeler kapatılınca cami ve tekke de kapandı; iki konukevi Şair Nedim İlkokulu olarak kullanıldı. Yıpranan binalar 1960\'ta kapatıldı. Vakıflar Genel Müdürlüğü camiyi 1969-1973\'te onardı ve 1973\'te açtı. 2008\'de başlayan ikinci onarımdan sonra cami ve türbe 21 Mayıs 2010\'da yeniden ziyarete açıldı. İngilizce kaynağa göre konukevleri 2010 itibarıyla harap durumdaydı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ertuğrul Tekke Camii',
        'https://tr.wikipedia.org/wiki/Ertu%C4%9Frul_Tekke_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Ertuğrul Tekke Mosque',
        'https://en.wikipedia.org/wiki/Ertu%C4%9Frul_Tekke_Mosque',
      ),
    ],
  ),
  'osm-w1015392049': UzunHikaye(
    metin:
        'Büyükdere\'den Bahçeköy\'e çıkan yolda, yol bir su kemerinin altından geçer. Bahçeköy Su Kemeri, I. Mahmud döneminde, 1732\'de yapıldı. Amacı, büyüyen şehrin Beyoğlu, Galata, Beşiktaş ve Boğaziçi\'ndeki artan su ihtiyacını karşılamaktı. Döneminin büyük su yapılarından biri sayıldı ve yapımı 500.000 kuruşa mal oldu.\n\n'
        'Kemer, Kanuni zamanında Mimar Sinan\'ın tasarladığı Kırkçeşme su sisteminin mantığıyla çalışıyordu: Bahçeköy ve çevresindeki derelerden toplanan su; bentler, maslaklar ve kemerlerle şehre taşınıyordu. Bu kemer de suyun bir vadiyi aşıp iletim hattına katılmasını sağlıyordu.\n\n'
        'Kemer yaklaşık 400 metre uzunluğunda, 11 metre yüksekliğinde ve 3 metre genişliğinde. Toplam 21 gözü var; yirmisinin açıklığı 5-6 metre arasında. Vadinin en alçak yerinde, dere yatağını geçmek için ikinci bir sıra oluşturan ek bir göz bulunuyor. Yüzeyleri küfeki taşıyla kaplı. Tarihî metinlere göre kemerin üstünde bir su haznesi ve küçük bir köşk vardı; köşk bugüne ulaşmadı.\n\n'
        'Kemeri asıl ünlü yapan, manzarası. En büyük gözünün altından Boğaziçi görülebiliyor. Bu yüzden 18. ve 19. yüzyıllarda bölgeye gelen seyyahların ve diplomatların yazılarında sık sık yer aldı. Tchihatcheff 1877\'de kemeri mimari açıdan "sıradan" bulsa da, İstanbul\'daki en etkileyici manzaralı su yapılarından biri olduğunu yazdı. Müller de 1897\'de Belgrad Ormanı\'na yapılan gezilerde kemerin ihtişamından söz etti. Boğaziçi\'nde yaşayan Avrupalı diplomatların ve yerli seçkinlerin de bu manzaradan sık sık etkilendiği aktarılıyor.\n\n'
        'Bahçeköy\'ün içinde, su yolunu destekleyen tek açıklıklı, tonozlu küçük bir taş kemer daha var; o da bu sistemin bir parçası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bahçeköy Su Kemeri',
        'https://tr.wikipedia.org/wiki/Bah%C3%A7ek%C3%B6y_Su_Kemeri',
      ),
    ],
  ),
  'osm-r9948513': UzunHikaye(
    metin:
        'Büyük Çamlıca Tepesi, Üsküdar\'da, İstanbul\'un en bilinen seyir yerlerinden biri. Yüksekliği konusunda kaynaklar ayrışıyor: Türkçe kaynak 262 metre, İngilizce kaynak 288 metre diyor. Tepeden Boğaz\'ın güney kısmı ve Haliç\'in ağzı geniş bir manzara hâlinde görünüyor. Yakındaki Küçük Çamlıca\'dan ayırmak için "Büyük" deniyor.\n\n'
        'Tepenin altında çok eski bir tarih var. Çamlıca, dayanıklı kayaçlardan oluşmuş bir şahit tepe. Burada Silüriyen ve Devoniyen dönemlerine ait iki farklı kaya serisi bulunuyor; İstanbul çevresindeki Çamlıca, Aydos ve Adalar gibi tepeler kuvarsitten yapılmış.\n\n'
        'Tepedeki tesisler, Turing Başkanı Çelik Gülersoy tarafından onarılıp halka kazandırıldı. Bugün İstanbul Büyükşehir Belediyesi\'nin işlettiği 154.147 metrekarelik koruda anıtsal ağaçlar, çiçek bahçeleri, çeşmeler, Osmanlı tarzı çay bahçeleri, kafeler, çocuk oyun alanları, spor ve piknik alanları ile seyir alanları var. Tepe göçmen kuşların geçiş yolu üzerinde olduğu için kuş gözlem etkinlikleri de düzenleniyor.\n\n'
        'Tepenin silueti son yıllarda değişti. Eskiden üzerinde çok sayıda radyo ve televizyon direği vardı. Ulaştırma Bakanlığı bunları tek bir kulede topladı; 369 metre yüksekliğindeki Çamlıca Kulesi 29 Mayıs 2021\'de açıldı ve seyir terasları ile restoranlar barındırıyor. Tepede 2019\'da tamamlanan Çamlıca Camii de var; 63.000 kişilik kapasitesiyle Anadolu\'nun en büyük camisi oldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Çamlıca Tepesi',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_%C3%87aml%C4%B1ca_Tepesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Çamlıca Hill',
        'https://en.wikipedia.org/wiki/%C3%87aml%C4%B1ca_Hill',
      ),
    ],
  ),
  'osm-w225610547': UzunHikaye(
    metin:
        'Tophane\'deki Karabaş Mustafa Ağa Camii\'ni 16. yüzyılda Babüssaade Ağası Karabaş Mustafa bin Korkut Bey yaptırdı. Defalarca onarıldı; 1957\'de Başbakan Adnan Menderes\'in emriyle temelden yıkılıp yeniden yapıldı. Camiyle birlikte bir bütün oluşturan zaviye, sıbyan mektebi ve namazgâhtan bugün iz kalmadı.\n\n'
        'Buradaki zaviye bir Halvetî zaviyesiydi; bazı kaynaklara göre son dönemlerde burada Kadirî ayinleri de yapılıyordu. Haziredeki mezar taşları da bunu doğruluyor. Zaviyenin şeyhleri, ölüm tarihlerine göre 1506\'dan 1908\'e kadar sıralanıyor; aralarında Molla-zade Şeyh Mehmed Kasım Çelebi, Karabaş Ramazan ve Mısırlı Ömer gibi adlar var.\n\n'
        'Bu caminin en ilginç hikâyesi, haziresinde yatan bir hattata ait. Kılıç Ali Paşa Camii\'nin yazılarını yazan hattat Demircikulu Yusuf Efendi burada gömülü. Asıl adı Yusuf bin Abdullah\'tı. Hemen yandaki Topçu Ocağı\'nda görevli Demirci Ali Ağa\'nın kölesi olduğu için "Demircikulu" lakabıyla anıldı. Kaynak, kölelerin baba adı olarak Abdullah yazıldığını da hatırlatıyor. Demircikulu, hattat Ahmed Karahisarî ekolünün son temsilcisi sayılıyor.\n\n'
        'Yusuf Efendi\'nin bir görevi daha vardı. Tophane-i Amire\'de "ulufeli duacı" olarak çalıştı. Top dökümü sırasında, ateş yakılmadan önce ocağın başında dua eden kişilere bu ad verilirdi. Bu görev daha sonra Karabaş Zaviyesi\'nin şeyhliğine bağlandı. Yani bir dönem top dökümünde dua etme görevi, bu caminin zaviyesindeki şeyhlere geçti.\n\n'
        'Cami, 295 metrekarelik bir arsa üzerinde, taş ve tuğla duvarlı, kare planlı ve ahşap çatılı. Tek şerefeli minaresi tuğladan, külahı onarımlarda taştan yapılmış. Dış giriş kapısının sağındaki duvara, eskiden çevrede bulunan bir çeşmenin kitabesi sonradan yerleştirilmiş. Avluda, tek parça mermerden oyulmuş, servi motifleriyle süslü tarihî bir su haznesi var. Haziredeki bir köşede de antik bir porfir sütundan dönüştürülmüş bir sadaka taşı duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Karabaş Mustafa Ağa Camii',
        'https://tr.wikipedia.org/wiki/Karaba%C5%9F_Mustafa_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-r7318631': UzunHikaye(
    metin:
        'Topkapı\'daki Gazi Ahmed Paşa Camii, öbür adıyla Kara Ahmed Paşa Camii, 1558\'de tamamlandı. Onu yaptıran Kara Ahmed Paşa, Yavuz Selim\'in damadıydı. Ama caminin bitişini göremedi.\n\n'
        'Hikâye Edirnekapı\'da başlıyor. Caminin yapımına 1555\'te Edirnekapı civarında başlandı. Aynı yıl Kara Ahmed Paşa, kaynağa göre muhtemelen Rüstem Paşa ile aralarındaki düşmanlık yüzünden idam edildi. İnşaat Mihrimah Sultan\'ın isteğiyle durduruldu ve o bölgede Mihrimah Sultan Camii\'nin yapımına başlandı. Bunun üzerine Kara Ahmed Paşa\'nın camisi ve türbesi Topkapı\'daki yeni bir vakıf arazisine yapıldı.\n\n'
        'Cami; medrese, türbe ve sıbyan mektebiyle birlikte bir külliye olarak yapıldı. Ana kubbe altı fil ayağı üzerindeki kemerlere yaslanıyor ve dört yarım kubbeyle çevrili. Kasnak pencereleri ve iç avludan giriş kapısının iki yanındaki dev pencereler dikkat çekiyor. Minare caminin sağına bitişik ve üzerinde yıldız işaretleri var. Güneybatı duvarında üçgen bir güneş saati bulunuyor.\n\n'
        'İç avlu dört çimenlik bölüme ayrılmış; ortasında ahşap çatılı, çokgen, büyük bir şadırvan var ve muslukları eski bakır işçiliği. Revaklı avlunun üç tarafında medrese odaları sıralanıyor; bu bölüm 22 sütunlu, kubbeli bir yapı oluşturuyor. İçeride pencereler renkli ve hat yazılı çinilerle çevrili; müezzin mahfilinin tavanı ise kaynakta nadir bir sanat eseri olarak anılıyor.\n\n'
        'Caddedeki avlu kapısında bir zincir asılı. Dış avlunun 50 metre ötesinde, kubbeli, çokgen taş bir türbe var. Türbede Gazi Ahmed Paşa ve kaynağın deyişiyle sevdiği eşi Fatma Sultan yatıyor. Caminin bulunduğu mahallenin adı da Fatma Sultan.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gazi Ahmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Gazi_Ahmed_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w317507205': UzunHikaye(
    metin:
        'Arnavutköy\'ün merkezindeki Osmanlı Camii, ilginç bir dönüşümün yapısı. Kaynağa göre 1595\'te yapıldı ve mimarı bilinmiyor. Bölgeye Rumların yerleşmesiyle birlikte buranın bir kilise olarak yapıldığı düşünülüyor. 1991\'de Anıtlar Genel Müdürlüğü\'nden alınan izinle cami olarak ibadete açıldı.\n\n'
        'Kiliseden camiye geçiş, cemaatin yardımıyla adım adım yapıldı. Kilisenin bölümleri ya yıkıldı ya da camiye uygun hâle getirildi. Papaz yeri olan oval bölümün önüne duvar çekildi ve oraya imamın vaaz verdiği kürsü yapıldı; bu duvara bir kapı açılıp içerisi imamın giyinme yerine dönüştürüldü. Kıbleye bakan yere bir kaldırım yüksekliğinde mihrap yapıldı. Bahçenin yıkık duvarları onarıldı ya da yeniden örüldü.\n\n'
        'Minare de ayrı bir hikâye. Sonradan, betonarme olarak, temelden yapıldı; yaptıran bir bisiklet fabrikası olan Salcano. Şerefesine beton bir merdivenle çıkılıyor. 2006\'da caminin içi ve minare yeniden düzenlenip boyandı.\n\n'
        'Yapı, 1.464 metrekarelik bir arsada, tek katlı, dışı kaba taş örgülü ve Marsilya kiremidi çatılı. Avluya Akşemsettin ve Yıldırım Beyazıt caddelerinden iki giriş var; Akşemsettin Caddesi\'nden merdivenlerle iniliyor. Duvarlardaki çatlaklar için İTÜ\'den Prof. Dr. Feridun Çılı\'nın hazırladığı rapora göre güçlendirme yapıldı: saçak hizasında paslanmaz bir hatıl eklendi, çatlaklara özgün harç karışımıyla enjeksiyon yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Osmanlı Camii',
        'https://tr.wikipedia.org/wiki/Osmanl%C4%B1_Camii',
      ),
    ],
  ),
  'osm-w410544757': UzunHikaye(
    metin:
        'Beşiktaş\'taki Vişnezade Parkı\'nın bir bölümü Şairler Sofası adını taşıyor. Burada 19. ve 20. yüzyıllarda Beşiktaş ve çevresinde yaşamış şairlerin heykelleri var. Parkın mimari tasarımı Erhan İşözen\'e ait ve park 1998\'de ilk heykellerle birlikte açıldı.\n\n'
        'Parka adını veren eser, Gürdal Duyar\'ın 1998 tarihli "Şairler Sofası" heykeli. Duyar şairleri "el ele" ve "omuz omuza" duracak biçimde tasarladı. Aynı kompozisyonda Behçet Necatigil, Sabahattin Kudret Aksal, Cahit Sıtkı Tarancı, Oktay Rıfat, Orhan Veli, Neyzen Tevfik ve Nigâr Hanım bir arada. Türkçe kaynak, parktaki şairler arasında Melih Cevdet Anday\'ı ve Özdemir Asaf\'ı da sayıyor. Heykeller Gürdal Duyar, Yunus Tonkuş ve Namık Denizhan\'ın elinden çıktı.\n\n'
        'Açılışta dönemin Beşiktaş Belediye Başkanı Ayfer Atay, parkın kitapların imzalanacağı ve şiirlerin okunacağı bir yer olacağını söyledi. Park yıllar içinde büyüdü. 2001\'de ölen Necati Cumalı\'nın heykeli, Gürdal Duyar\'ın elinden, 2002\'de eklendi. Neslihan Pala\'nın yaptığı Süleyman Seba heykeli de sonradan buraya geldi. 13 Nisan 2016\'da Ataol Behramoğlu\'nun heykeli açıldı; 2017\'de Alâeddin Yavaşça\'nın heykeli dikildi. Bir ara Cahit Külebi\'nin heykeli de eklendi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şairler Sofası',
        'https://tr.wikipedia.org/wiki/%C5%9Eairler_Sofas%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Şairler Sofası',
        'https://en.wikipedia.org/wiki/%C5%9Eairler_Sofas%C4%B1',
      ),
    ],
  ),
  'osm-w112619334': UzunHikaye(
    metin:
        'İstiklal Caddesi\'nde, Galatasaray\'dan Tünel\'e doğru yürürken solda, iki binanın arasındaki bir kapıdan avluya girilir. Arkada, kırmızı tuğla cepheli St. Antuan Kilisesi durur. İstanbul\'un en büyük ve cemaati en kalabalık Katolik kilisesi; Fransisken tarikatına bağlı ve bugün İtalyan rahipler tarafından yönetiliyor.\n\n'
        'Kilisenin geçmişi buradan çok daha eskiye, Galata\'ya uzanıyor. Türkçe kaynağa göre rahipler 1230\'da, kurucuları Assisili Aziz Fransua adına Galata civarında bir kilise yaptılar. Bu kilise 1639 ve 1660 yangınlarında iki kez yandı ve her seferinde aynı yerde yeniden kuruldu. Bütün çevresini yutan 1696 yangınından sonra ise Beyoğlu\'na taşındı. Pera\'daki yeni kilise, Aziz Antuan adıyla, Osmanlı sarayında ve devlet hizmetinde çalışan ya da ticaret yapan, çoğu İtalyan ve Fransız Katoliklerle ailelerinin ibadeti için yapıldı. Türkçe kaynak bu kilisenin kutsanmasını 1724, İngilizce kaynak yapımını 1725 olarak veriyor.\n\n'
        'Bugünkü yapı, eskisinin yerine 1906 ile 1912 arasında, yine şehrin İtalyan cemaati tarafından yaptırıldı. İngilizce kaynağa göre çoğu Ceneviz ve Venedik kökenli olan bu cemaat, 20. yüzyılın başında 40.000 kişi kadardı. Mimarı İstanbul doğumlu Levanten Giulio Mongeri; Maçka Palas\'ı, Karaköy Palas\'ı ve Ankara\'daki ilk İş Bankası genel müdürlüğü binasını da o tasarladı. Kilise Venedik Gotik üslubunda, betonarme, 20x50 metre ölçülerinde ve Latin haçı planında. Rahipler yeni kiliselerine, Aziz Antuan\'ın naaşının Padova Bazilikası\'na taşınmasının yıldönümü olan 15 Şubat 1912\'de geçtiler. Kilisenin iki yanındaki St. Antoine Apartmanları, kiliseye gelir sağlamak için yapıldı.\n\n'
        'Bu kilisenin en sevilen hikâyesi bir papaya ait. Sonradan Papa XXIII. Ioannes olacak din adamı, Vatikan\'ın Türkiye büyükelçisiyken burada 10 yıl vaaz verdi. Türkçeyi akıcı konuşması ve İstanbul\'a duyduğu sevgiyi sık sık dile getirmesi yüzünden "Türk Papa" diye anılır. Avludaki heykel onun.\n\n'
        'İngilizce kaynak, 2016\'dan beri kilisenin arazisiyle ilgili bir hukuk kavgası sürdüğünü de yazıyor: arazi sahiplerinden vekâlet aldığı söylenen bir kişi araziyi satmaya kalkmış, Vatikan adına hareket eden avukatlar satışı engellemek için adım atmıştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: St. Antuan Katolik Kilisesi',
        'https://tr.wikipedia.org/wiki/St._Antuan_Katolik_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Anthony of Padua, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Anthony_of_Padua%2C_Istanbul',
      ),
    ],
  ),
  'osm-w51814119': UzunHikaye(
    metin:
        'Göztepe 60. Yıl Parkı, Kadıköy\'de, kuzeyde Bağdat Caddesi ile güneyde Operatör Cemil Topuzlu Caddesi arasında uzanan büyük bir yeşil alan. 80.475 metrekarelik park 2005\'te açıldı, 2013\'te yenilenip aynı yıl yeniden hizmete girdi. Caddebostan sahiline 150 metre, Marmaray Göztepe İstasyonu\'na 10 dakika yürüme uzaklığında.\n\n'
        'Parkın iki yüzü var. Bağdat Caddesi\'ne bakan kuzey kesim, farklı simetrik biçimlerde budanmış şimşirlerle barok bahçe tarzında düzenlenmiş. Sahile bakan güney kesimde ise çoğu gül ve laleden oluşan çiçek bahçeleri var; gül bahçesi tek başına 8.600 metrekare. Parkta biyolojik bir gölet, kuru havuz, iki çocuk oyun alanı ve egzersiz alanı da bulunuyor.\n\n'
        'Ağaçlar da sayılmış. 2017\'deki bir çalışmaya göre parkta 998 ağaç var ve en çok bulunan tür güney manolyası. İncelenen 855 ağacın 518\'i iyi, 270\'i orta, 67\'si kötü durumdaydı.\n\n'
        'Bu parkın bir de mücadele hikâyesi var. Eylül 2005\'te dönemin İBB yönetimi parka cami yapılmasına karar verince, yeşil alanın korunması gerekçesiyle protestolar ve imza kampanyası başladı. Tepkiye Mimarlar Odası, Şehir Plancıları Odası, Kadıköy Belediyesi, Kadıköy Kent Konseyi ve başka kuruluşlar da katıldı. Karar Mart 2007\'de İstanbul 5. İdare Mahkemesi tarafından iptal edildi; 2011\'de İBB Meclisi alanın park ve dinlenme alanı olarak kalmasına karar verdi.\n\n'
        'Mart 2024\'te parkın içinde Kemal Sunal Müzesi açıldı. Böylece parka, Kemal Sunal\'a adanmış bir müze de eklenmiş oldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Göztepe 60. Yıl Parkı',
        'https://tr.wikipedia.org/wiki/G%C3%B6ztepe_60._Y%C4%B1l_Park%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Göztepe 60. Year Park',
        'https://en.wikipedia.org/wiki/G%C3%B6ztepe_60._Year_Park',
      ),
    ],
  ),
  'osm-w330900993': UzunHikaye(
    metin:
        'Kocamustafapaşa\'daki Ramazan Efendi Camii\'ni 1585\'te Mimar Sinan yaptı. Sinan\'ın ustalık döneminin yapılarından biri; küçük ölçekli, sade ama simetrik planlı bir mahalle camisi. Kaynak onu, klasik Osmanlı mimarisinin anıtsal olmayan ama işlevsel ibadet yerlerine örnek gösteriyor.\n\n'
        'Caminin birkaç adı var: Hüsrev Çelebi Camii ve Bezirganbaşı Camii diye de anılıyor. Ramazan Efendi adı ise buradaki tekkenin şeyhinden geliyor. Ramazan Efendi, 16. yüzyılda İstanbul\'da irşad faaliyeti yürüten Halvetî mutasavvıflardan biriydi; cami ve çevresinde kurduğu zaviye, dönemin önemli tasavvuf yapıları arasındaydı. Bugün giriş kapısının solunda, yapıya bitişik türbesinde yatıyor.\n\n'
        'Kaynağa göre Dede Efendi de caminin onarımına destek vermiş.\n\n'
        'Avluya aynı caddeden iki kapıyla girilir. İçeride duvarla çevrili geniş bir bahçe, yaşlı ağaçlar, arkada bir mezarlık ve ortasında dört sütunlu bir çatının örttüğü dikdörtgen bir şadırvan var. Tek minareli, kırma çatılı yapının içinde mermer mihrap ve minberi çevreleyen değerli çiniler göze çarpıyor. Döşeme ve tavan ahşap; tavan kare desenli ve boyalı. Mihrabın iki yanında dev mumlar, ortada bir topaç avize var. Hemen yakınında Sümbül Efendi Camii bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ramazan Efendi Camii',
        'https://tr.wikipedia.org/wiki/Ramazan_Efendi_Camii',
      ),
    ],
  ),
  'osm-w103339340': UzunHikaye(
    metin:
        'Eski Şark Eserleri Müzesi, İstanbul Arkeoloji Müzeleri\'nin bir parçası ve ana binanın tam karşısında duruyor. Binanın kendisinin de bir hikâyesi var: burası, Osman Hamdi Bey\'in yaptırdığı ve 1883\'te Alexandre Vallaury\'nin tasarladığı Sanâyi-i Nefîse Mektebi, yani Osmanlı\'nın güzel sanatlar okuluydu. Okul 1916\'da başka yere taşındı.\n\n'
        'Bina boşalınca Müzeler Müdürlüğü\'ne verildi. Müzenin o zamanki müdürü Halil Ethem Eldem, Yakın Doğu\'nun kadim kültürlerine ait eserlerin Yunan, Roma ve Bizans eserlerinden ayrı sergilenmesi gerektiğini düşündü ve binayı Eski Şark Eserleri Müzesi olarak düzenletti. Bu iş için Alman asurolog Eckhard Unger davet edildi. Unger 1917-1919 ve 1932-1935 yıllarında İstanbul\'da çalıştı, sergiyi 1935\'te tamamladı ve eserler üzerine bir dizi yayın yaptı.\n\n'
        'Müzede Helenistik çağ öncesi Anadolu ve Mezopotamya\'nın, İslam öncesi Mısır\'ın ve Arap Yarımadası\'nın eserleri var. Urartu ve Arami eserleri ile çivi yazılı belgelere ayrılmış bölümler de bulunuyor. Eserlerin çoğu, 19. yüzyılın sonunda başlayıp I. Dünya Savaşı\'na kadar süren Osmanlı dönemi kazılarında çıkarılıp İstanbul\'a getirildi.\n\n'
        'Müze II. Dünya Savaşı\'nda korunmak için boşaltıldı, sonra Osman Sümer tarafından Unger\'in ilkelerine göre yeniden düzenlendi. 1963\'te büyük bir düzenlemeden geçti ve 1974\'te yeniden açıldı. Son bakım ve onarımdan sonra 8 Eylül 2000\'de bugünkü görünümüne kavuştu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Eski Şark Eserleri Müzesi',
        'https://tr.wikipedia.org/wiki/Eski_%C5%9Eark_Eserleri_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Museum of the Ancient Orient',
        'https://en.wikipedia.org/wiki/Museum_of_the_Ancient_Orient',
      ),
    ],
  ),
  'osm-n5244807623': UzunHikaye(
    metin:
        'Çemberlitaş\'taki Basın Müzesi, Türkiye Gazeteciler Cemiyeti\'ne bağlı. Türkiye\'nin ilk, dünyanın dördüncü basın müzesi ve 9 Mayıs 1988\'de açıldı. Ama bu müzenin en etkileyici hikâyesi, içinde bulunduğu binanın kendisi.\n\n'
        'Dört katlı, neoklasik bina 1865\'te Maarif Nazırı Safvet Paşa tarafından yaptırıldı ve önce Maarif-i Umumiye Nezareti ile Darülfünun, yani üniversite için kullanıldı. 1 Temmuz 1875\'te Türk resim sanatının ikinci sergisi burada açıldı. Şeker Ahmet Paşa\'nın öncülüğündeki bu karma sergide, onun kendi resimleriyle birlikte başka Türk ve yabancı ressamların eserleri vardı.\n\n'
        'Sonra binanın kaderi tersine döndü. II. Abdülhamid döneminde burası Sansür Heyeti\'ne verildi. Her akşam gazetelerin yazı işleri müdürleri, ertesi gün çıkacak bütün yazıların provalarını buraya getirirdi. Sansür memurları kimi yazıları, paragrafları, bölümleri çıkarır, gazeteye ancak ondan sonra izin verilirdi. Yani bugün basının tarihini anlatan bu bina, bir zamanlar gazete yazılarının sansürden geçtiği yerdi.\n\n'
        'Bina 1908\'de Şehremaneti\'ne, yani İstanbul Belediyesi\'ne devredildi ve 1983\'e kadar belediyenin çeşitli birimleri burada çalıştı. Sonra Gazeteciler Cemiyeti\'ne kiralandı, 1984-1988\'de onarıldı ve müze oldu.\n\n'
        'İçeride, İbrahim Müteferrika\'nın kurduğu ilk Osmanlı matbaasının birebir maketi, o matbaada basılmış örnekler ve 1828 tarihli Vekayi-i Mısriye gazetesi var. Taşbaskı örnekleri, düz baskı makinesi, rotatif, giyotin, eski daktilolar, teleksler ve telefotolar basın teknolojisinin nasıl değiştiğini gösteriyor. 19. yüzyıldan kalma, hâlâ çalışabilir durumda bir cilt presi ile bir kabartma makinesi de sergileniyor. Bir bölümde de Türk basınında iz bırakmış gazetecilerin anı eşyaları duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Türkiye Gazeteciler Cemiyeti Basın Müzesi',
        'https://tr.wikipedia.org/wiki/T%C3%BCrkiye_Gazeteciler_Cemiyeti_Bas%C4%B1n_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w573564519': UzunHikaye(
    metin:
        'Göztepe\'deki İstanbul Oyuncak Müzesi\'ni şair Sunay Akın kurdu. Fikir, Almanya\'nın Nürnberg kentindeki oyuncak müzesini gezdiğinde doğdu. Akın, ardından oyuncağın tarihini araştırdı ve 20 yıl boyunca 40\'tan fazla ülkeden, koleksiyonerlerden antika oyuncaklar satın aldı. Sonunda müzeyi, ailesinden kalma tarihî bir köşkte kurdu.\n\n'
        'Müze 23 Nisan 2005\'te, yani Ulusal Egemenlik ve Çocuk Bayramı\'nda açıldı. 1990\'da Ankara Üniversitesi bünyesinde açılan müzeden sonra Türkiye\'nin ikinci oyuncak müzesi oldu. Yönetimini Sunay Akın\'ın eşi, felsefe öğretmeni Belgin Akın üstlendi; tasarımını sahne tasarımcısı Ayhan Doğan yaptı. İngilizce kaynağa göre müzede yurt içinden ve dışından yaklaşık 4.000 oyuncak ve minyatür var; bazıları neredeyse 200 yıllık. Birinci katta, 1950\'lerde kapanan ünlü Eyüp Oyuncakçısı yer alıyor.\n\n'
        'Müzenin logosu bile bir hikâye anlatıyor: sallanan bir tahta eşeğin üzerine, Nasreddin Hoca gibi ters oturmuş bir Keloğlan. Bahçede Keloğlan ve Nasreddin Hoca heykelleri de var.\n\n'
        'Bahçenin en ilginç konukları üç zürafa. Altın, gümüş ve bronz renkli, gerçek boyutta üç beton zürafa heykeli geceleri sokak lambası gibi ışık veriyor. Bunlar, aynı sokaktaki Münif Tahir Paşa Köşkü\'nde, bugünkü Kâzım Karabekir Köşkü\'nde, bir zamanlar bulunan zürafa heykelinin hatırasını yaşatıyor.\n\n'
        'Müze 2012\'de Avrupa Müzeler Akademisi tarafından Avrupa\'nın en iyi 13 oyuncak müzesinden biri seçildi. Aynı yıl, Sunay Akın\'ın kurduğu Oyuncak ve Çocuk Müzeleri Birliği\'nin ilk buluşmasına ev sahipliği yaptı. Antalya, Ataşehir ve Gaziantep\'te açılan oyuncak müzelerine de örnek oldu. Hikâye bir daire çizerek kapandı: 2023\'te İstanbul Oyuncak Müzesi, kendisine ilham veren Nürnberg Oyuncak Müzesi\'nde bir yıl süren bir "Türkiye Oyuncakları" sergisi açtı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Oyuncak Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_Oyuncak_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Istanbul Toy Museum',
        'https://en.wikipedia.org/wiki/Istanbul_Toy_Museum',
      ),
    ],
  ),
  'osm-w1039501845': UzunHikaye(
    metin:
        'Harbiye\'deki Cemil Topuzlu Açıkhava Tiyatrosu, Dolmabahçe Vadisi\'nde, Hilton Oteli ile Lütfi Kırdar Kongre ve Sergi Sarayı\'nın yanında duruyor. İstanbul\'un yazın en sevilen açık hava sahnesi; yerli ve yabancı sanatçıların konserlerine ve yaz festivallerinin etkinliklerine ev sahipliği yapıyor.\n\n'
        'Fikir, şehirci Henri Prost\'un 1930\'larda İstanbul için hazırladığı imar planından çıktı. Tiyatroyu Nihat Yücel ve Nahit Uysal tasarladı; temeli Temmuz 1946\'da, Lütfi Kırdar\'ın İstanbul valisi ve belediye başkanı olduğu dönemde atıldı. Cephelerde küfeki taşı ile Uzunköprü taşı karıştırılarak renk farkı yaratıldı, döşemeler Uzunköprü taşından yapıldı.\n\n'
        'Tiyatro 9 Ağustos 1947\'de törenle açıldı, ama işi henüz bitmemişti. Son şeklini, Ankara Devlet Konservatuvarı\'nın yönetmenlerinden Alman sahne yönetmeni Carl Ebert\'in sahneye göre yaptırdığı değişikliklerle aldı. Bütün eksikler ancak 1950\'de tamamlandı ve maliyet 900.000 lirayı buldu. Sahnede oynanan ilk eser, Ankara Devlet Tiyatrosu sanatçılarının sergilediği Sofokles\'in Kral Oidipus\'uydu. 1958\'de tiyatroya, İstanbul\'un eski belediye başkanlarından Cemil Topuzlu\'nun adı verildi.\n\n'
        'Yapı, antik amfitiyatroları hatırlatıyor: basamak basamak yükselen yarım daire biçimli oturma yerleri düz bir sahneye bakıyor. 4.532 kişilik; 80 kişilik bir orkestra yeri var. Sahne, 200-300 figüranın rahatça hareket edebileceği genişlikte tutuldu; geçitler ve kapılar sahnenin bir anda boşaltılabileceği biçimde yapıldı. 2009\'da önündeki Taşkışla Caddesi yerin altına alınınca, tiyatro ile Lütfi Kırdar arasındaki alan yayalara açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cemil Topuzlu Açıkhava Tiyatrosu',
        'https://tr.wikipedia.org/wiki/Cemil_Topuzlu_A%C3%A7%C4%B1khava_Tiyatrosu',
      ),
      HikayeKaynagi(
        'Wikipedia: Cemil Topuzlu Open-Air Theatre',
        'https://en.wikipedia.org/wiki/Cemil_Topuzlu_Open-Air_Theatre',
      ),
    ],
  ),
  'osm-w569917144': UzunHikaye(
    metin:
        'Galata\'da, Avusturya Sen Jorj Hastanesi\'nin arkasında, Felek Sokağı\'nda bir sinagog var: Terziler Sinagogu, öbür adlarıyla Tofre Begadim ya da Almanca Schneidertempel. Adı, cemaatinin kim olduğunu söylüyor.\n\n'
        '19. yüzyılın sonunda Galata\'da yaşayan Aşkenaz cemaati bir ibadethane istedi ve II. Abdülhamid\'e başvurdu. 1893\'te bir fermanla izin çıktı. Yapım, cemaatin bağışları ve Osmanlı Bankası\'ndan alınan krediyle karşılandı. Bir yıllık inşaatın ardından sinagog 8 Eylül 1894\'te ibadete açıldı. 1940\'lara kadar yoğun biçimde kullanıldı; cemaati genellikle esnaf ve zanaatkârlardan oluşuyordu.\n\n'
        'Sonra cemaat başka sinagoglara gitmeye ve bölgeden taşınmaya başladı. 1964\'te sinagog kapanmak zorunda kaldı; kalan az sayıdaki cemaat için Yüksekkaldırım\'daki Avusturya Sinagogu\'yla ortak ayin yapılmasına karar verildi. Binada yalnız cemaatin yönetim büroları kaldı.\n\n'
        'Ardından uzun bir mahkeme süreci geldi. Kurucuları vâris bırakmadan ölünce bina mahkemelik oldu. Vakıflar Genel Müdürlüğü ile Yüksekkaldırım Aşkenaz Sinagogu Vakfı arasındaki mülkiyet davası, 21 Aralık 1983\'teki son duruşmada vakıf lehine sonuçlandı. Vakfın girişimiyle sinagog 1985\'te kapsamlı bir onarım gördü.\n\n'
        '1998\'de, Galata Etkinlikleri kapsamında, bina bir sanat galerisi olarak yeniden hayata döndü. Bugün Schneidertempel Sanat Merkezi adıyla biliniyor. İki bina arasındaki yapının ön cephesi Felek Sokağı\'na, arka cephesi Banker Sokağı\'na bakıyor; eklektik cepheli yapıya üç basamaklı gösterişli bir kapıdan giriliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Terziler Sinagogu',
        'https://tr.wikipedia.org/wiki/Terziler_Sinagogu',
      ),
    ],
  ),
  'osm-w59595672': UzunHikaye(
    metin:
        'Harbiye Muhsin Ertuğrul Sahnesi, İstanbul Büyükşehir Belediyesi Şehir Tiyatroları\'nın sahnelerinden biri. Adını, Türk tiyatrosunun büyük oyuncu ve yönetmeni Muhsin Ertuğrul\'dan (1892-1979) alıyor.\n\n'
        'Tiyatro ilk kez 1964\'te açıldı. Daha büyük ve modern bir bina yapmak için eski yapının bir kısmı yıkıldı; temel 14 Şubat 2008\'de atıldı. 17 milyon liraya mal olan yeni sahne 14 Ocak 2010\'da yeniden açıldı. Hemen yanında, 2009\'daki IMF ve Dünya Bankası yıllık toplantısı için yapılan İstanbul Kongre Merkezi var.\n\n'
        'Bu sahnenin güzel bir kapanış ve açılış hikâyesi var. Eski tiyatro perdelerini son kez Haldun Taner\'in ünlü müzikli oyunu Keşanlı Ali Destanı\'yla kapattı. Yeni bina açıldığında, sahneye yine aynı oyun kondu. Yani bir oyun eski binayı uğurladı, yenisini karşıladı.\n\n'
        'Yeni binanın kapalı alanı eskisinin iki katı; 400 metrekarelik bir fuayesi, döner sahnesi ve orkestra çukuru var. Salon 598 kişilik. Binada altı oyuncu odası ve iki prova salonu bulunuyor. Tiyatro İstanbul Kongre Merkezi\'ne bağlı; trafiğe kapalı cadde üzerinden de karşıdaki Lütfi Kırdar\'a geçiliyor. Sahnede yıllar içinde Aziz Nesin\'in, Aristofanes\'in, Hagop Baronyan\'ın oyunları da oynandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Harbiye Muhsin Ertuğrul Stage',
        'https://en.wikipedia.org/wiki/Harbiye_Muhsin_Ertu%C4%9Frul_Stage',
      ),
    ],
  ),
  'osm-w733808431': UzunHikaye(
    metin:
        'Üsküdar\'daki Aziz Mahmud Hüdayi Camii, adını taşıdığı mahallede, Aziz Mahmud Hüdayi\'nin tekkesi olarak doğdu. Kaynağa göre onu Kanuni Sultan Süleyman\'ın torunu Asiye Hümaşah Sultan, üçüncü eşi Aziz Mahmud Hüdayi adına yaptırdı. Yapımına 1589\'da başlandı ve altı yıl sonra, 1595\'te ibadete açıldı.\n\n'
        'Yapı önce bir tekke olarak planlandı. Sonra etrafına bir külliye büyüdü: cami, imaret, türbe, kütüphane, hünkâr mahfili, çeşme, derviş hücreleri, şeyh evi, fırın ve hamam. Mahallenin adı 2008\'deki düzenlemeye kadar Gülfem Hatun Mahallesi\'ydi; bugün ise doğrudan Hüdayi\'nin adını taşıyor.\n\n'
        'Türbede Aziz Mahmud Hüdayi (ö. 1628) ailesiyle birlikte yatıyor. Yanında oğulları Evliya Mehmet Muhtar Efendi, Mustafa Ebrar Efendi, Ali Murtaza Efendi, Abdülvahit Efendi ve Ahmet Sıddık Efendi; kızları Asiye, Fatma Zehra ve Zeynep hanımlar; bir de torunu Fatma Zehra Hanım var. Oğullarından ikisi, caminin açıldığı 1595 yılında öldü.\n\n'
        'Cami birçok kez onarıldı. Zamanla harap olunca 1855\'te Sultan Abdülmecid onu yeniletti; giriş kitabesini o sırada Süleyman Senih Efendi yazdı. 1910\'da minareye yıldırım düşüp yıktı ve minare yeniden yapıldı. 1912\'de Hıdiv İsmail Paşa\'nın kızı Prenses Fatma\'nın öncülüğünde, 1975\'te de Vakıflar Genel Müdürlüğü eliyle onarıldı. Kaynağa göre cami şu anda yine kapsamlı bir onarımdan geçiyor.\n\n'
        'Burası bugün de yaşayan bir zikir yeri. Kaynağa göre her pazar sabah namazından sonra ve perşembe yatsı namazından sonra zikir programı yapılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Aziz Mahmud Hüdayi Camii',
        'https://tr.wikipedia.org/wiki/Aziz_Mahmud_H%C3%BCdayi_Camii',
      ),
    ],
  ),
  'osm-w915140738': UzunHikaye(
    metin:
        'Üsküdar\'da, Koşuyolu ile Altunizade arasındaki Validebağ Korusu\'nun içinde, tek katlı ahşap bir köşk duruyor: Sultan Abdülaziz\'in av köşkü. Koru yaklaşık 354.000 metrekare; değerli ağaçları, zengin kuş çeşitliliği ve bol su kaynaklarıyla biliniyor. Aynı koruda Adile Sultan Kasrı da var.\n\n'
        'Abdülaziz ok atmaya, ata binmeye ve avlanmaya meraklı bir padişahtı. Bu köşkü, Alemdağı\'na ava gittiğinde dinlenmek ve geceyi geçirmek için yaptırdı. Mimarı Sarkis Balyan. Bir rivayete göre köşkün yerinde daha önce Altunizade İsmail Paşa\'nın köşkü vardı.\n\n'
        'Yapım tarihi küçük bir bilmece. Kapının yanında "Abdülaziz Köşkü-1856" yazan bir levha asılı. Ama Abdülaziz 1861\'de tahta çıktı. Kaynağa göre bu, köşkün onun şehzadeliği sırasında yapılmış olabileceğini ya da tarihin yanlış yazılmış olabileceğini gösteriyor; bazı kaynaklar 1866\'yı veriyor.\n\n'
        'Köşkün dört yanı, ahşap sütunlara oturan revaklarla sarılı; cephesi kalem işiyle bezeli. On penceresi sayesinde bol ışık alıyor, üst pencereleri renkli camlı. Arka kapının önünde fıskiyeli mermer bir havuz var. Havuzun birkaç metre ilerisinde, Osmanlı\'da okçuluk rekorlarının kırıldığı menzilleri belgelemek için dikilen nişan taşlarından ikisi duruyor. Söylenene göre kapının iki yanında ve bahçede, Sultanahmet Meydanı\'ndakilerin aynısı dökme havagazı fenerleri de vardı; bunlar bugün yok.\n\n'
        'İçerisi rengârenk. Salonun bir köşesinde İtalyan çinileriyle süslü, şömineye benzeyen bir kahve ocağı, öbür köşesinde mermer yalaklı bir çeşme var. Zemin renkli çini döşeli; duvarlar pembe tonlu İtalyan çinisi panolar ve zümrüt yeşili çini bantlarla kaplı. Bir oda, önü parmaklıklı, yatak yapmak için kullanılan şirvana çıkan merdivene açılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Abdülaziz Av Köşkü (İstanbul)',
        'https://tr.wikipedia.org/wiki/Abd%C3%BClaziz_Av_K%C3%B6%C5%9Fk%C3%BC_%28%C4%B0stanbul%29',
      ),
    ],
  ),
  'osm-w175520628': UzunHikaye(
    metin:
        'Balat\'taki Ahrida Sinagogu, İstanbul\'un en eski sinagogu sayılıyor. İngilizce kaynağa göre yaklaşık 1430\'da tamamlandı ve şehirdeki 26 sinagogun en eskisi; Türkçe kaynak ise onu 15. yüzyılın başlarına tarihliyor. Bugün de İstanbul\'un en geniş kapasiteli sinagogu.\n\n'
        'Adı, bir göç hikâyesini taşıyor. Sinagogu, bugün Kuzey Makedonya\'da kalan Ohri kentinden İstanbul\'a göç eden Romanyotlar, yani Yunanca konuşan Yahudiler kurdu. Ohri\'nin Yunanca adı Ahrid\'di; sinagog da adını buradan aldı. 1492\'den sonra İber Yarımadası\'ndan Sefarad Yahudileri geldi; Romanyotlar zamanla onların içinde eridi ve Ahrida da bir Sefarad sinagoguna dönüştü.\n\n'
        'Sinagogun en ünlü parçası, tevası, yani dua kürsüsü. Bir gemi pruvası biçiminde yapılmış. Geleneğe göre bu ya Nuh\'un Gemisi\'ni ya da 1492\'de Sefarad Yahudilerini İspanya\'dan getiren Osmanlı gemilerini temsil ediyor.\n\n'
        '17. yüzyılın sonundaki bir yangın sinagoga zarar verdi; 1694\'te çıkan bir fermanla yeniden yapıldı. Sonraki bir onarım, üst üste binmiş farklı mimari üslupları ortaya çıkardı. 1992\'de, Sefarad Yahudilerinin Osmanlı topraklarına gelişinin 500. yılı için yenilendi.\n\n'
        'İki ilginç anısı daha var. Sabetaycılığın kurucusu Sabetay Sevi\'nin İstanbul\'da dua ettiği tek sinagog burası. 1877-1878 Osmanlı-Rus Savaşı sırasında da burada Rus ordularına karşı savaşan Osmanlı askerleri için bir dua töreni yapıldı; İngilizce kaynağa göre törene Sadrazam İbrahim Edhem Paşa da katıldı. Törenin ayrıntıları The Illustrated London News gazetesinde ve L\'Illustration dergisinde yayımlandı.\n\n'
        'Sinagog, 16 Eylül 1987\'de Kültür Varlıklarını Koruma Yüksek Kurulu kararıyla koruma altına alındı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahrida Sinagogu',
        'https://tr.wikipedia.org/wiki/Ahrida_Sinagogu',
      ),
      HikayeKaynagi(
        'Wikipedia: Ahrida Synagogue',
        'https://en.wikipedia.org/wiki/Ahrida_Synagogue',
      ),
    ],
  ),
  'osm-w1087432624': UzunHikaye(
    metin:
        'Kadıköy\'ün Osmanağa Mahallesi\'nde, Yoğurtçu Parkı yakınında, eski bir köşkün görünümünde bir sinema evi var: Sinematek/Sinema Evi. 2021\'in sonunda açıldı; içinde 160 kişilik bir sinema salonu, film arşivi, kitaplık, sergi ve film izleme alanları bulunuyor.\n\n'
        'Hikâyesi 1965\'te kurulan Türk Sinematek Derneği\'ne uzanıyor. Derneğin 50. yılı için 2016\'da, Türkiye\'de ve Fransa\'da sinematek çalışmalarında görev almış Jak Şalom\'un fikriyle "Sinematek Yaşıyor! 50. yılda, 50 film, 50 sunum" adlı bir etkinlik düzenlendi. Etkinliği Kadıköy Belediyesi, Boğaziçi Üniversitesi Mithat Alam Film Merkezi ve Pera Müzesi küçük bir gönüllü ekiple birlikte yürüttü. Ocak 2017\'de bitince, gösterimlerin sürmesi için Kadıköy\'de kalıcı bir yer ayrılması gündeme geldi.\n\n'
        'Bina da başlı başına bir geri dönüş hikâyesi. Burada 19. yüzyılın sonunda Celalettin ve Şadiye Erk\'in yaptırdığı bir köşk vardı; 1980\'lerde yıktırıldı. Köşk aslına uygun olarak yeniden yapıldı, eskiden limonluğun bulunduğu bölüme de binanın modern kısmı eklendi. İnşaat 2018-2019\'da bitti, ama salgın yüzünden açılış ertelendi. İlk toplu gösterimler 2019\'da Kadıköy Sineması\'nda yapıldı. Kendi binasındaki ilk gösterimler 13 Kasım 2021\'de, 1920\'lerin Alman Dışavurumcu sinemasını ele alan bir programla başladı.\n\n'
        'Bina, mimari projesiyle Marmara Belediyeler Birliği\'nin Altın Karınca Ödülleri\'nde ve Tarihi Kentler Birliği\'nin miras koruma yarışmasında ödül aldı. Ekibe ayrıca 54. SİYAD Ödül Töreni\'nde Emek Ödülü verilmesine karar verildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sinematek/Sinema Evi',
        'https://tr.wikipedia.org/wiki/Sinematek/Sinema_Evi',
      ),
    ],
  ),
  'osm-n9062385906': UzunHikaye(
    metin:
        'Falih Rıfkı Atay Tabiat Parkı, Sarıyer\'de, Bahçeköy\'ün 7 kilometre kuzeybatısında, Belgrad Ormanı\'nın içindeki dokuz tabiat parkından biri. 16,33 hektarlık park 2011\'de kuruldu ve adını gazeteci, yazar ve siyasetçi Falih Rıfkı Atay\'dan (1894-1971) aldı. Hemen yanında Neşet Suyu Tabiat Parkı var.\n\n'
        'Parkın geçmişinde bir sürgün hikâyesi var. 1521\'de Kanuni Sultan Süleyman Belgrad\'ı kuşattığında esir alınan Sırplar İstanbul\'a getirildi ve bugünkü park sınırları içinde kalan bir köye yerleştirildi. Parkta, Kasım 1999\'da kültür varlığı olarak tescil edilmiş bir kilisenin kalıntıları hâlâ duruyor.\n\n'
        'Ormanın ağaçları ağırlıkla meşe ve gürgen. Aralarında sapsız meşe ve kasnak meşesi, daha seyrek olarak gümüş ıhlamur ve doğu kayını var. Çalılar arasında böğürtlen, tavşanmemesi, funda ve defne; çiçekler arasında yabani çilek, kedinanesi ve saparna yetişiyor.\n\n'
        'Parkta kirpi, sincap, kaplumbağa, saksağan, karga, ağaçkakan, serçe ve ispinoz görülüyor. Parkın yakınında bir geyik üretme istasyonu da bulunuyor.\n\n'
        'Park; yürüyüş, bisiklet ve piknik için açık. İngilizce kaynağa göre çocuk oyun alanları ve bir açık hava restoranı var; ziyaretçilerden ve araçlardan giriş ücreti alınıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Falih Rıfkı Atay Tabiat Parkı',
        'https://tr.wikipedia.org/wiki/Falih_R%C4%B1fk%C4%B1_Atay_Tabiat_Park%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Falih Rıfkı Atay Nature Park',
        'https://en.wikipedia.org/wiki/Falih_R%C4%B1fk%C4%B1_Atay_Nature_Park',
      ),
    ],
  ),
  'osm-n768706518': UzunHikaye(
    metin:
        'Karaköy\'deki Neve Şalom Sinagogu, İstanbul\'un en büyük sinagogu. Adı İbranicede "Barış Vahası" ya da "Barış Vadisi" anlamına geliyor.\n\n'
        'Sinagog, 1930\'ların sonunda eski Galata semtinde artan Yahudi nüfusuna yer açmak için yapıldı. Bunun için 1949\'da bir Yahudi ilkokulu yıkıldı ve sinagog onun yerine kuruldu. Mimarları iki genç Türk Musevisi, Elyo Ventura ve Bernar Motola\'ydı. Açılış, Pazar, 25 Mart 1951\'de, İbrani takvimiyle 17 Adar 5711\'de, dönemin Türkiye Hahambaşısı Rav Rafael David Saban\'ın katılımıyla yapıldı.\n\n'
        'Neve Şalom, İstanbul\'daki merkezî ve en büyük Sefarad sinagogu. Şehrin birçok sinagogundan farklı olarak çok canlı: Şabat ayinleri, düğünler, cenazeler, bar mitsvalar, sünnetler ve dinî bayramlar burada yapılıyor.\n\n'
        'Bu binanın acı bir hafızası da var. Sinagog üç kez saldırıya uğradı. 6 Eylül 1986\'da bir Şabat ayini sırasında silahlı saldırganlar ateş açtı ve 22 kişi hayatını kaybetti. 1 Mart 1992\'de bir bombalı saldırı oldu, ama hasar ya da kayıp olmadı. Kasım 2003\'te ise İstanbul\'da o hafta yapılan dört bombalı araç saldırısından biri sinagogu hedef aldı; tarih Türkçe kaynakta 15, İngilizce kaynakta 16 Kasım olarak geçiyor.\n\n'
        'Sinagog bugün de cemaatin en canlı buluşma yerlerinden biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Neve Şalom Sinagogu',
        'https://tr.wikipedia.org/wiki/Neve_%C5%9Ealom_Sinagogu',
      ),
      HikayeKaynagi(
        'Wikipedia: Neve Shalom Synagogue',
        'https://en.wikipedia.org/wiki/Neve_Shalom_Synagogue',
      ),
    ],
  ),
  'osm-w766654075': UzunHikaye(
    metin:
        'İTÜ\'nün Ayazağa Kampüsü\'ndeki Abdülhakim Sancak Camii, ya da İTÜ Camii, 7 Eylül 2019\'da açıldı. Kampüsün içinde olduğu için camiye girmek için İTÜ\'ye girmek gerekiyor; cami öğrencilerin, öğretim üyelerinin ve çalışanların kullanımı için yapıldı.\n\n'
        'Caminin en dikkat çeken parçası minaresi. 39 metre yüksekliğindeki tek minare, bir üniversitenin parçası olduğunu vurgulamak için kalem biçiminde yapıldı.\n\n'
        'Yapı modern ve alışılmadık bir üslupta. Dış cephede ağırlıkla beyaz mermer ve cam kullanıldı; dış merdivenler tamamen siyah mermer. Merdivenlerin yanında rampalar da var. Cami üç katlı: giriş katında mavi, kısmen yer altındaki alt katta sarı halı var. Daha küçük olan üst kat kadınlar bölümü. Tek avize giriş katında ve üst kattan da görülebiliyor.\n\n'
        'Cami 11.500 metrekarelik bir alana kurulu; ibadet alanı 1.200 metrekare. Yaklaşık 2.500 kişi alıyor, avluyla bu sayı 5.000\'e çıkabiliyor. Beyaz mermer kaplı avlunun ortasında bir havuz var. Avlunun çevresindeki güneş panelleri caminin enerjisini sağlıyor.\n\n'
        'Üniversiteye yakışan bir ayrıntı da içeride. Camide din ve din felsefesi kitaplarının yanında, öğrencilerin kullanması için başka derslerin kitapları ve birkaç çalışma masası bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Abdülhakim Sancak Camii',
        'https://tr.wikipedia.org/wiki/Abd%C3%BClhakim_Sancak_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Abdulhakim Sanjak Mosque',
        'https://en.wikipedia.org/wiki/Abdulhakim_Sanjak_Mosque',
      ),
    ],
  ),
  'osm-w815893478': UzunHikaye(
    metin:
        'Boğaz\'ın hemen kıyısındaki Emirgan Camii\'nin resmî adı Hamid-i Evvel Camii, yani "Birinci Abdülhamid\'in Camii". Onu 1781\'de Sultan I. Abdülhamid, küçük yaşta ölen oğlu Şehzade Mehmed ve onun annesi Hümaşah Kadınefendi\'nin anısına yaptırdı. Yani bu cami, bir babanın yası üzerine kuruldu.\n\n'
        'Başlangıçta bir külliyenin parçasıydı: bugün hâlâ duran kare bir çeşme, bir de artık var olmayan hamam, fırın ve değirmen. İngilizce kaynağa göre külliye, daha önce Emirgüneoğlu Yusuf Paşa\'ya ait bir sahil sarayının yerine kuruldu.\n\n'
        'Bugünkü yapı ise aslında Abdülhamid\'in değil, oğlu II. Mahmud\'un eseri. Mahmud camiyi yeniden yaptırdı. Bu yüzden süslemeleri, Abdülhamid döneminin barok üslubuna değil, Mahmud döneminin Ampir üslubuna uyuyor. İngilizce kaynağa göre binanın ilk yapılışını belgeleyen kitabe dışında özgün bir parçası kalmamış; o kitabe de saygı gereği yerinde bırakılmış.\n\n'
        'Cami kesme taştan, kare planlı ve ahşap çatılı. İki sıra hâlindeki geniş pencereler içeriyi aydınlatıyor. Kare bir kaide üzerinde yükselen ince, tek şerefeli minaredeki akantus yaprağı süslemeleri, onun 19. yüzyılda değiştirildiğini gösteriyor. Doğu duvarına bitişik, ayrı girişi olan iki katlı bir hünkâr kasrı var; altı sütunun taşıdığı cumbası padişahın dinlenme odasıydı.\n\n'
        'Avlunun kuzey köşesindeki şadırvanın da kendi hikâyesi var. Üstündeki iki satırlık manzum kitabeye göre şadırvanı, Mısır Valisi Kavalalı Mehmed Ali Paşa\'nın eşi Mümtaz Kadın\'ın hizmetkârlarının başı Rebgigül Hanım yaptırdı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Emirgan Hamid-i Evvel Camii',
        'https://tr.wikipedia.org/wiki/Emirgan_Hamid-i_Evvel_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Emirgan Mosque',
        'https://en.wikipedia.org/wiki/Emirgan_Mosque',
      ),
    ],
  ),
  'osm-w260976707': UzunHikaye(
    metin:
        'Eminönü\'nde, Bankalar Caddesi\'nde, Haliç\'e 200 metre uzaklıkta bir banka müzesi var: Türkiye İş Bankası Müzesi. Burada hem bankanın tarihi, hem de Cumhuriyet\'ten bu yana Türkiye\'nin ekonomik bağımsızlık çabası anlatılıyor.\n\n'
        'İş Bankası 1924\'te kuruldu; Cumhuriyet döneminde kurulan ilk banka oldu ve kurucuları arasında Atatürk de vardı. Müzenin binası ise bundan daha eski. Bina bir postane olarak yapıldı; Türkçe kaynak 1890, İngilizce kaynak 1892 diyor. İngilizce kaynağa göre 1917\'de yerel bir bankaya satıldı; İş Bankası o bankayı 1927\'de satın alınca bina da İş Bankası\'nın İstanbul şubesi oldu. 1950\'lerde şehirde başka şubeler açılınca, hemen yanındaki camiye atıfla Yeni Cami Şubesi adını aldı. Şube 2004\'e kadar çalıştı.\n\n'
        '2005\'te banka burayı müzeye dönüştürmeye karar verdi. Müze 2007\'de açıldı; Türkçe kaynak açılışı 14 Kasım, İngilizce kaynak 14 Ekim olarak veriyor. 2011\'den beri öğrencilere atölyeler de düzenleniyor.\n\n'
        'Müzenin güzel yanı, bankanın kendisinin sergi olması. Bodrum kattaki ana kasa ve kiralık kasalar olduğu gibi duruyor. Giriş katındaki banka kasası ve bankolar korunmuş; eski güvenlik odaları kitapçıya dönüştürülmüş. Birinci katta sekiz salon boyunca bankanın tarihi sırayla anlatılıyor: eski daktilolar, hesap makineleri, kumbaralar, promosyon malzemeleri, reklam filmleri, belgeler ve fotoğraflar. Atatürk\'ün bankada ağırlandığı oda da sergileniyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Türkiye İş Bankası Müzesi',
        'https://tr.wikipedia.org/wiki/T%C3%BCrkiye_%C4%B0%C5%9F_Bankas%C4%B1_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: İşbank Museum',
        'https://en.wikipedia.org/wiki/%C4%B0%C5%9Fbank_Museum',
      ),
    ],
  ),
  'osm-w1427911102': UzunHikaye(
    metin:
        'İstanbul Üniversitesi\'nin Beyazıt kapısından girip rektörlük binasına doğru yürürken, karşına bronz bir anıt çıkar: Atatürk ve Gençlik Anıtı. Üniversitenin simgelerinden biri ve 19 Mayıs 1955\'te açıldı.\n\n'
        'Anıtta Atatürk, bilgeliği ve eğitimi temsil eden bir giysiyle, sol kolunu havaya kaldırmış hâlde duruyor. Sağında bir genç kız, solunda bir genç erkek var. Kızın elinde bilginin aydınlığını simgeleyen bir meşale, erkeğin elinde ulusal devleti simgeleyen bir bayrak var. İkisi de Atatürk\'ün bir adım önünde yürüyor.\n\n'
        'Heykellerin modelleri de ünlü kişiler. Genç kıza 1952 Avrupa ve Türkiye Güzeli Günseli Başar, genç erkeğe 1953 Türkiye Halter Şampiyonu İbrahim Reşit Orer modellik yaptı.\n\n'
        'Anıt, öğrencilerin emeğiyle yapıldı. Millî Türk Talebe Birliği 3 Mart 1951\'de böyle bir anıt dikilmesine karar verdi. Para, yurdun her yanından gelen bağışlarla, "Atatürk Heykeli\'nin Yapılması Menfaatine" düzenlenen spor karşılaşmaları ve kantinlerdeki çay partileriyle toplandı. Şubat 1952\'deki yarışmaya 28 eser katıldı; birinciliğe değer eser bulunamadı ve Yavuz Görey ile Hakkı Atamulu\'nun ortak tasarımı ikinci seçildi.\n\n'
        'Bir de duygusal ayrıntı var. Şubat 1953\'te, anıtın harcında kullanılmak üzere, ses sanatçısı Gülter Biliş Atatürk\'ün Selanik\'teki evinden toprak getirdi.\n\n'
        'Anıt zamanla siyasi bir anlam da kazandı. 28 Nisan 1960\'ta Tahkikat Komisyonu\'nu protesto eden öğrenciler onun önünde toplandı ve anıt, 1960 Gençlik Hareketi ile özdeşleşti. 2015\'te aslına uygun olarak onarıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Üniversitesi Atatürk ve Gençlik Anıtı',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_%C3%9Cniversitesi_Atat%C3%BCrk_ve_Gen%C3%A7lik_An%C4%B1t%C4%B1',
      ),
    ],
  ),
  'osm-n4833359922': UzunHikaye(
    metin:
        'Kadıköy\'ün Bahariye semtindeki Baba Sahne, 1 Nisan 2017\'de açılan 236 koltuklu bir tiyatro. Kurucusu oyuncu Şevket Çoruh. Ama binanın tiyatroyla bağı çok daha eski: Türkiye\'de tapusunda "tiyatro" yazan tek sahne olarak biliniyor.\n\n'
        'Hikâyesi bir hayranlıkla başlıyor. Müteahhit Mustafa Ekşioğlu binayı, hayranı olduğu oyuncu Yıldırım Önal için tiyatro olarak yaptırdı. 1967\'de Özel Kadıköy Tiyatrosu burada oyunlar sahneledi; ardından Abdurrahman Palay, Nezih Tuncay İl Tiyatrosu, Ani-Çetin İpekkaya ve Zafer Diper Tiyatrosu bu sahnede çalıştı.\n\n'
        '1980\'den sonra bina sinema, atari salonu ve oyun alanı olarak kullanıldı. 2015-2017 arasındaki inşaatla ilk çizimlerine uygun biçimde yeniden tiyatroya dönüştürüldü.\n\n'
        'Açılış günü bile bilerek seçildi. Baba Sahne, Şevket Çoruh\'un ustası Savaş Dinçel\'in 75. doğum günü olan 1 Nisan 2017\'de açıldı ve aynı gün burada 10. Savaş Dinçel Tiyatro Ödülleri verildi. Açılış töreninde anlamlı bir an da yaşandı: Müjdat Gezen, İsmail Dümbüllü\'den devraldığı tuluat fesini Şevket Çoruh\'a devretti.\n\n'
        'Sahnede oynanan ilk oyun, 14 Nisan 2017\'de Günay Karacaoğlu\'nun tek kişilik "AşkÖlsün"ü oldu. İkincisi, Şevket Çoruh ve Murat Akkoyunlu\'nun oynadığı "Bir Baba Hamlet" adlı Hamlet uyarlamasıydı. Baba Sahne 2019\'da "Kadın" konulu bir oyun yazma yarışması da düzenledi. Bugün kendi oyunlarının yanında konuk toplulukları ve konserleri de ağırlıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Baba Sahne',
        'https://tr.wikipedia.org/wiki/Baba_Sahne',
      ),
    ],
  ),
  'osm-w333122079': UzunHikaye(
    metin:
        'Fatih\'in Molla Fenari Mahallesi\'ndeki Çorlulu Ali Paşa Camii\'ni, II. Mustafa\'nın damadı ve dönemin sadrazamı Çorlulu Ali Paşa 1707-1708\'de yaptırdı. Yapım tarihi, Sabit Efendi\'nin yazdığı kitabede kayıtlı.\n\n'
        'Cami tek başına değil, bir külliyenin merkezinde duruyor. Çevresinde medrese, dershane, tekke, kütüphane, çeşme ve şadırvan var.\n\n'
        'Bu caminin en çarpıcı hikâyesi, yaptıranının sonunda saklı. Çorlulu Ali Paşa Midilli\'de idam edildi. Başı İstanbul\'a getirilip caminin haziresine gömüldü; mezar taşı bugün de yerinde duruyor. Paşanın adını taşıyan bir cami daha var: Beyoğlu\'nda, Haliç kıyısındaki Çorlulu Ali Paşa Camii.\n\n'
        'Cami kesme küfeki taşından, tek kubbeli ve tek minareli. Kare planlı harimin önünde beş gözlü bir son cemaat yeri var; burada taşıyıcılarda ve kemerlerde beyaz mermer kullanılmış. Kemerlerin oturduğu püsküllü başlıklar, değişik tasarımlarıyla dikkat çekiyor. Kaynağa göre bunlar, Lale Devri\'nden sonra Osmanlı mimarisinde ağırlığı hissedilecek barok etkilerin muhtemelen ilk belirtilerinden biri. Yani bu küçük ayrıntılar, büyük bir üslup değişiminin habercisi olabilir.\n\n'
        'Cami 1766 depreminde zarar gördü, 1894 depreminde daha ağır hasar aldı. Vakıflar Genel Müdürlüğü 1961-1965 arasında onu kapsamlı biçimde onardı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çorlulu Ali Paşa Camii (Fatih)',
        'https://tr.wikipedia.org/wiki/%C3%87orlulu_Ali_Pa%C5%9Fa_Camii_%28Fatih%29',
      ),
    ],
  ),
  'osm-w539314469': UzunHikaye(
    metin:
        'Vaniköy\'ün adı, bu caminin yaptıranından geliyor. Vani Mehmed Efendi, IV. Mehmed döneminde Köprülüzade Fazıl Ahmed Paşa\'nın himayesini kazanmış, dönemin ünlü müfessir ve vaizlerinden biriydi; aynı zamanda padişahın hocasıydı.\n\n'
        'IV. Mehmed, Üsküdar yakınlarında o zaman Papaz Bahçesi ya da Papaz Korusu diye bilinen yeri hocasına hediye etti. Vani Mehmed Efendi semti imar etti ve 1665\'te buraya bir cami yaptırdı. Yanına kendisi için bir yalı ve bir medrese inşa ettirdi. Zamanla semt onun adıyla, Vaniköy diye anılmaya başladı.\n\n'
        'Cami ahşap karkastı. Deniz tarafında bir duvar çeşmesi, koru tarafında yüksek sütunlu bir sundurma vardı. Cami ve yalı, yüzyıllar boyunca ayakta kalmayı başardı.\n\n'
        'Sonra acı bir gün geldi. 15 Kasım 2020\'de elektrik tesisatından çıkan bir yangında caminin ahşap kısımları yandı; içerideki hat ve tezhip gibi eserler de zarar gördü. Bilirkişi raporu, camiyi yöneten vakfı sorumlu buldu.\n\n'
        'Kasım 2022\'den sonra başlayan onarım yaklaşık iki buçuk yıl sürdü. Yanan ahşaplar ve sonradan eklenen betonarme kısımlar kaldırıldı, yapı güçlendirildi. Özgün kalem işi süslemeler korunarak yeniden yerine kondu, gereken yerler horasan harcıyla sıvandı, minarenin külahı yeniden yapıldı. Kaynakta onarımın süresi ile yeniden açılış tarihi birbiriyle uyuşmuyor; kaynağa göre cami 16 Haziran 2023\'te düzenlenen bir törenle yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Vaniköy Camii',
        'https://tr.wikipedia.org/wiki/Vanik%C3%B6y_Camii',
      ),
    ],
  ),
  'osm-r7317847': UzunHikaye(
    metin:
        'Beşiktaş İskelesi\'nin karşısındaki Sinan Paşa Camii, çevresindeki mahalleye de adını vermiş. Mimar Sinan onu, Osmanlı donanmasının kaptan-ı deryası Sinan Paşa için yaptı. İngilizce kaynağa göre Sinan Paşa, Sadrazam Rüstem Paşa\'nın küçük kardeşiydi. Hemen caddenin karşısında, bir başka büyük denizcinin, Barbaros Hayreddin Paşa\'nın türbesi duruyor.\n\n'
        'Ama Sinan Paşa camisinin bittiğini göremedi. Türkçe kaynağa göre cami 1550-1553 arasında yapılırken, 1553\'te öldü; İngilizce kaynak ölüm tarihini 1554 veriyor ve yapımın ölümünden sonra başladığını söylüyor. Paşa, Üsküdar\'daki Mihrimah Sultan Camii\'nin haziresine gömüldü. Cami 1555\'te tamamlandı; kapının üstündeki yaldızlı Arapça kitabe bitişi Kasım-Aralık 1555 olarak kaydediyor.\n\n'
        'Caminin önündeki avlu üç yandan medreseyle çevrili; ortasında dikdörtgen bir şadırvan var. Şadırvanın üstü, havuzdaki suyun kirlenmemesi için mermer bir eteklikle kapatılmış. Yapı, kesme taş ve tuğla sıralarının dönüşümlü örülmesiyle yapıldı.\n\n'
        'Plan dikdörtgen. 12,60 metre çapındaki merkezî kubbe, kemerlerle altıgen biçimde ayaklara oturuyor; iki yanda ikişer kubbe daha var. Caminin kuzey tarafında başlangıçta çift sıra revak vardı, ama 1749\'da içteki beş kubbeli revak ibadet alanına katıldı. Tek minareli caminin hünkâr mahfili bugün yok. Kaynak, Kulaksız Hamamı\'nın da bu camiye gelir sağlamak için yapıldığını hatırlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sinan Paşa Camii (Beşiktaş)',
        'https://tr.wikipedia.org/wiki/Sinan_Pa%C5%9Fa_Camii_%28Be%C5%9Fikta%C5%9F%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Sinan Pasha Mosque (Istanbul)',
        'https://en.wikipedia.org/wiki/Sinan_Pasha_Mosque_%28Istanbul%29',
      ),
    ],
  ),
  'osm-w366439346': UzunHikaye(
    metin:
        'Üsküdar Bağlarbaşı\'ndaki Marmara İlahiyat Camii, tam adıyla Marmara Üniversitesi İlahiyat Fakültesi Abdullah Tivnikli Tatbikat Camii ve Kültür Merkezi, çağdaş Türk camilerinin önemli örneklerinden biri sayılıyor. Mimarı Hilmi Şenalp ve 23 Ekim 2015\'te ibadete açıldı.\n\n'
        'Bu caminin yerinde daha önce 1982\'de yapılan Marmara Üniversitesi İlahiyat Vakfı Camii vardı. O bina depreme dayanıklı olmadığı için 2012\'de yıkıldı ve yerine bu yapı kuruldu. Hemen önünde M5 Bağlarbaşı metro istasyonu var.\n\n'
        'Tasarımın çıkış noktası ilginç: cami, ilhamını kâinattaki dönme hareketinden alıyor. On iki kenarlı planı olan iki katlı yapının bir katı meydanın üstünde, öbürü yerin altında. Her iki kat da kubbeli, merkezî bir planla örtülü. Üst katın ortasında, kubbenin cam açıklığının altında, şadırvan havuzunun içinde cami biçiminde bir fıskiye duruyor.\n\n'
        'Minareler de alışılmışın dışında. Kıble duvarı yönündeki iki minare 57,8 metre yüksekliğinde; şerefe yerine baklava dilimi biçimindeki Türk üçgenlerinden oluşan bir bölüm taşıyorlar.\n\n'
        'Yapı, üçgen bir arazi üzerinde bir külliye gibi kurulu. Meydanı ve altındaki kültür merkeziyle birlikte yaklaşık 30.000 metrekarelik bir inşaat alanı var ve 3.600 kişi alıyor. Cadde seviyesinin altındaki dört katta fuaye, konferans salonu, sanat galerisi, derslikler, kütüphane ve kantinler bulunuyor. Aynı anda 134 kişinin abdest alabildiği abdesthaneler de var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Marmara İlahiyat Camii',
        'https://tr.wikipedia.org/wiki/Marmara_%C4%B0lahiyat_Camii',
      ),
    ],
  ),
  'osm-w894905719': UzunHikaye(
    metin:
        'Kanlıca iskelesinin önündeki küçük meydanda, kırma çatılı sade bir cami var. Kanlıca Camii ya da asıl adıyla İskender Paşa Camii, Mimar Sinan\'ın Boğaz kıyısındaki küçük eserlerinden biri.\n\n'
        'Camiyi Kanuni Sultan Süleyman ve II. Selim dönemlerinin devlet adamlarından Gazi İskender Paşa yaptırdı. İskender Paşa "Mağusa Fatihi" diye tanınırdı. Caminin tasarımı Mimar Sinan\'a ait; Sinan\'ın eserlerini listeleyen tezkirelerde cami "Kanlıca\'da merhum İskender Paşa" diye kayıtlı. Kapının üstündeki kitabede 1559-60 tarihi yazıyor; bu, külliyenin tamamlandığı tarih kabul ediliyor. İskender Paşa\'nın türbesi de caminin avlusunda.\n\n'
        'Cami zamanla bir külliyenin merkezi oldu. 19. yüzyılda Tanzimat devlet adamlarından Sadık Rıfat Paşa türbenin yanına bir muvakkithane, yani namaz vakitlerini hesaplayan bir zaman evi yaptırdı. Aynı yıllarda caminin doğusuna, zemin katı kahvehane olan iki katlı bir mektep eklendi.\n\n'
        'Külliyenin başına en büyük felaket bir yol yüzünden geldi. 1925\'te Üsküdar\'ı Beykoz\'a bağlayan yolun genişletilmesi için, Kanlıca\'nın çekirdeğini oluşturan bu küçük külliye büyük ölçüde yıkıldı. 1916\'daki bir yangında harap olan hamam, camiyi üç yandan saran mezarlık, avlu duvarları ve kapıları, mektep, imam evi ve imaret ortadan kaldırıldı. Mezarlığı gölgeleyen asırlık ağaçların bir kısmı da kesildi.\n\n'
        'Bugün cami, iskeleye gelen vapurları karşılayan küçük meydanda tek başına duruyor. Avludaki türbeye gidin ve düşünün: bir zamanlar bu caminin etrafında hamamı, mektebi, imareti ve gölgeli bir mezarlığıyla küçük bir mahalle merkezi vardı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İskenderpaşa Camii (Beykoz)',
        'https://tr.wikipedia.org/wiki/%C4%B0skenderpa%C5%9Fa_Camii_%28Beykoz%29',
      ),
      HikayeKaynagi(
        'Wikipedia: İskender Pasha Mosque, Kanlıca',
        'https://en.wikipedia.org/wiki/%C4%B0skender_Pasha_Mosque%2C_Kanl%C4%B1ca',
      ),
    ],
  ),
  'osm-w527404945': UzunHikaye(
    metin:
        'Fener\'de, Haliç kıyısına yakın bu yer, bir zamanlar Bulgar Ortodoks Kilisesi\'nin merkeziydi. Rum patriğinin oturduğu yere "patrikhane" dendiği gibi, Bulgar dinî liderinin oturduğu bu yere de "Eksarhhane" denirdi.\n\n'
        'Osmanlı\'da uzun süre, "millet sistemi" denen düzene göre, Bulgarlar da Rum Ortodoks cemaatinin bir parçası sayılıyordu ve dinî işleri İstanbul\'daki Rum Patrikhanesi\'ne bağlıydı. 1840\'larda Bulgarlar, Rum patrikhanesinin yönetiminden ayrılmak için mücadele etmeye başladı. Bu mücadele, Sultan Abdülaziz\'in 1870 tarihli fermanıyla sonuçlandı. Ferman, Bulgarlar için ayrı bir kilise yönetimi, yani bir eksarhlık kurdu.\n\n'
        'Bu ferman sadece dinî bir belge değildi. Fermanın onuncu maddesi eksarhlığın sınırlarını çizerken, aslında Bulgar milletinin sınırlarını da çiziyordu. Bu yüzden ferman, Bulgar milletinin ayrı bir varlığı olduğunu gösteren ilk resmî belge sayılır. O yıllarda İstanbul\'da yaklaşık 30.000 Bulgar kökenli Osmanlı vatandaşı yaşıyordu ve eksarhlığın merkezi İstanbul\'da kuruldu. 1872\'de eksarhlık Rum Patrikhanesi ile bağını kopardı.\n\n'
        'Eksarhhane\'nin İstanbul\'daki hayatı Bulgaristan\'ın bağımsızlığıyla değişti. Bulgaristan 1908\'de bağımsızlığını ilan edince merkezin taşınması gündeme geldi. Balkan Savaşları\'ndan sonra, 1913\'te, Eksarh I. Josef döneminde merkez Sofya\'ya taşındı. İstanbul\'da yalnızca bir vekillik kaldı. 1945\'te bu vekillik de patrikhaneye bağlandı ve Eksarhhane\'nin İstanbul\'daki faaliyeti sona erdi.\n\n'
        'Fener sokaklarında dolaşırken bu yeri hatırlayın: bir milletin ayrı kilise yönetimi için verdiği mücadele, bir İstanbul mahallesinde sonuçlandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bulgar Eksarhlığı',
        'https://tr.wikipedia.org/wiki/Bulgar_Eksarhl%C4%B1%C4%9F%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Bulgarian Exarchate',
        'https://en.wikipedia.org/wiki/Bulgarian_Exarchate',
      ),
    ],
  ),
  'osm-n9698150917': UzunHikaye(
    metin:
        'Dolapdere\'de, yokuşların ve eski atölyelerin arasında, çağdaş tasarımıyla göze çarpan büyük bir bina var. Arter, Vehbi Koç Vakfı\'nın çağdaş sanat müzesi.\n\n'
        'Arter 2010\'da İstiklal Caddesi\'ndeki bir binada açıldı. Açılış sergisi "Starter", kurumun koleksiyonundan 87 sanatçının 160\'tan fazla eserini bir araya getirdi. 2010-2018 arasında burada 26 kişisel ve 9 grup sergisi düzenlendi. İstiklal\'deki bina, 13. ve 14. İstanbul Bienali ile 4. İstanbul Tasarım Bienali\'nin ana sergi mekânlarından biri oldu.\n\n'
        'Eylül 2019\'da Arter, Grimshaw Mimarlık\'ın tasarladığı yeni binasına taşındı. Yeni bina 9 Eylül 2019\'da, dördü koleksiyondan olmak üzere yedi sergiyle açıldı. Arter, Dolapdere\'de açılan ilk kültür sanat kurumu oldu.\n\n'
        'Arter sadece sergileyen değil, üreten bir yer olmayı amaçladı. Mayıs 2010 ile Eylül 2023 arasında 64 sergi düzenledi ve bu sergiler için 210\'dan fazla yeni eserin üretilmesine destek oldu. Yeni binada sergilerin yanında performanslar, konserler ve farklı sanat dallarından etkinlikler de yapılıyor.\n\n'
        'Binaya girdiğinizde bir an durun: buradaki eserlerin bir kısmı, başka hiçbir yerde görülmeyen, bu kurumun desteğiyle üretilmiş yapıtlar.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arter (sanat mekanı)',
        'https://tr.wikipedia.org/wiki/Arter_%28sanat_mekan%C4%B1%29',
      ),
    ],
  ),
  'osm-w265741308': UzunHikaye(
    metin:
        'Şişli\'de, Halaskargazi Caddesi ile Abide-i Hürriyet Caddesi\'nin kesiştiği yerde, bir adacığın üstünde kubbeli bir cami duruyor. Şişli Camii, Cumhuriyet\'ten sonra İstanbul\'da yapılan ilk cami.\n\n'
        'Hikâye iki kardeşin bağışıyla başlar. 1940\'larda Şişli\'den Tünel\'e kadar uzanan bölgede Hüseyin Ağa Camii dışında cami yoktu. 1944\'te Şükrü ve Yusuf Gürün adlı iki tüccar kardeş, Şişli\'de bir cami yapılması için 100 bin lira bağışladı. Uygun yer aranırken, Şişli Meydanı\'na bakan ve daha önce süvari kışlası olan belediye arazisi seçildi. Vali ve Belediye Başkanı Lütfi Kırdar\'ın onayıyla arazi camiye ayrıldı.\n\n'
        'Camiyi Vakıflar\'ın başmimarı Vasfi Egeli tasarladı. Temeli 22 Haziran 1945\'te atıldı. İnşaatın bütün masrafı bağışlarla karşılandı. Cami henüz tamamlanmamışken, Ramazan ayına denk gelen Haziran 1949\'da ibadete açıldı; ertesi yıl inşaat bitti.\n\n'
        'Cami, mimarlık tarihi açısından da özel. Neoklasik Osmanlı üslubunu yeniden canlandıran İkinci Ulusal Mimarlık akımının bir örneği. Kaynaklara göre, 1665\'te tamamlanan Yeni Cami\'den sonra klasik Türk mimarisi üslubunda yapılan ilk cami. Duvarları küfeki taşından, kubbesi ve üç yarım kubbesi ise betonarme; yani eski bir üslup, yeni bir malzemeyle yapıldı. Son cemaat yeri beş kubbeyle örtülü. Hat süslemelerini Hamit Aytaç, Macid Ayral ve Mustafa Halim Özyazıcı yaptı.\n\n'
        'Avluya girip mermer şadırvana bakın, sonra kubbeyi izleyin. Yaklaşık üç yüz yıl aradan sonra, klasik bir caminin İstanbul\'a yeniden eklendiği yer burası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şişli Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Ei%C5%9Fli_Camii',
      ),
    ],
  ),
  'osm-n554083364': UzunHikaye(
    metin:
        'Emirgan\'da, Boğaz\'a bakan bir bahçenin içinde, önünde bronz bir at heykeli duran zarif bir köşk var. Halk ona bu yüzden Atlı Köşk der. Bugün burası Sabancı Üniversitesi Sakıp Sabancı Müzesi.\n\n'
        'Köşkün yerinde 19. yüzyılda bir yalı vardı. Sultan II. Abdülhamid bu yalıyı 1889\'da Karadağ Prensi Nikola\'ya armağan etti. Yalı bir süre Karadağ elçiliği olarak kullanıldı; prens de İstanbul\'a geldiğinde burada kalırdı. Nikola 1910\'da kral oldu; tahttan indirildikten sonra yalıyı sattı. Yalı 1913\'te Sultan Reşad\'ın torunu Behiye Sultan\'a geçti.\n\n'
        '1923\'te Mısır Hidivi İsmail Paşa\'nın torunu Prens Mehmed Ali Hasan harap yalıyı satın alıp yıktırdı ve İtalyan mimar Edouard De Nari\'ye yeni bir köşk çizdirdi. Köşk 1927\'de tamamlandı. Ama hikâyenin hüzünlü bir yanı var: prens tam o sıralarda eşinden ayrıldı ve bir daha dönmemek üzere Mısır\'a gitti. Kendi yaptırdığı köşkte hiç oturmadı.\n\n'
        '17 Eylül 1951\'de Hacı Ömer Sabancı köşkü, içindeki bazı değerli eşyalar ve mobilyalarla birlikte satın aldı. Bir yıl sonra, 1952\'de, Moda\'daki Mermer Konak\'ın müzayedesinden 1864\'te Fransız heykeltıraş Louis Daumas\'ın yaptığı bronz bir at heykeli alınıp bahçeye kondu. Köşkün adı bu heykelden geliyor. Girişteki ikinci at ise, 1204\'te Haçlılar tarafından İstanbul\'dan alınıp Venedik\'teki San Marco Kilisesi\'nin önüne konan dört bronz attan birinin kopyası.\n\n'
        'Sakıp Sabancı 1970\'lerde ailesiyle köşke yerleşti. ABD Başkanı Jimmy Carter ve Singapur Başbakanı Lee Kuan Yew gibi devlet adamları burada ağırlandı. Aile 1998\'de köşkü, içindeki resim, kitap sanatları ve hat koleksiyonuyla birlikte müze yapılmak üzere Sabancı Üniversitesi\'ne verdi ve müze 2002\'de açıldı. Alt kattaki anı odalarında ailenin mobilyaları, üst katta hat ve kitap sanatları sergileniyor. Müzenin modern galerisinde Picasso, Rodin, Dalí, Monet ve Rembrandt gibi sanatçıların sergileri düzenlendi.\n\n'
        'Bahçedeki at heykelinin yanında durun ve Boğaz\'a bakın. Bu toprak, yüz yılı aşkın bir sürede bir Karadağ prensine, bir Osmanlı sultanına, bir Mısır prensine ve bir İstanbul ailesine ev oldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sakıp Sabancı Müzesi',
        'https://tr.wikipedia.org/wiki/Sak%C4%B1p_Sabanc%C4%B1_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w236009664': UzunHikaye(
    metin:
        'Kadıköy\'ün Bahariye semtindeki Nâzım Hikmet Kültür Merkezi, adını şair Nâzım Hikmet\'ten alan bir kültür kurumu. Kaynak onu, sanatsal çalışmalara odaklanan ve Türkiye\'de alternatif düşünceyi geliştirmeyi amaçlayan sol odaklı bir kurum olarak tanımlıyor. Merkez, Nâzım Hikmet ve onun geleneği aracılığıyla ülkedeki genel kültür ortamını etkilemeyi kendine görev sayıyor.\n\n'
        'Kurumun hikâyesi 1997\'de Kadıköy\'de açılan bir kültürevi ile başladı. Ekim 2004\'te adı Nâzım Hikmet Kültür Merkezi olarak değiştirildi. Bugün İstanbul\'da Kadıköy, Maltepe ve Bakırköy\'de, ayrıca Ankara, İzmir, Sakarya ve Kocaeli\'nde çalışıyor.\n\n'
        'Merkezin içinde sinema, fotoğraf, tiyatro, edebiyat ve müzik alanlarında çalışan birimler ve atölyeler var. Yıllar içinde burada Nâzım Üniversitesi, öğrencilerin ücretsiz ders aldığı Nâzım Dershanesi, Onat Kutlar Sinema Okulu ve bir fotoğraf atölyesi kuruldu. Sanat Cephesi ve Yeni İnsan Yeni Sinema dergileri ile Kültürevi Kitap Dizisi yayımlandı. Tiyatro toplulukları, müzik grupları, gitar, bağlama ve koro çalışmaları, seminerler ve paneller de merkezin etkinlikleri arasında.\n\n'
        'Yani burası bir anıt ya da müze değil; Nâzım Hikmet\'in adını yaşayan bir kültür ve sanat buluşma yeri olarak sürdüren bir mekân.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nâzım Hikmet Kültür Merkezi',
        'https://tr.wikipedia.org/wiki/N%C3%A2z%C4%B1m_Hikmet_K%C3%BClt%C3%BCr_Merkezi',
      ),
    ],
  ),
  'osm-w1096889355': UzunHikaye(
    metin:
        'Beykoz\'un Göksu Mahallesi\'nde, Küçüksu Kasrı\'nın karşısında, Küçüksu Mesire Yeri\'nin hemen yanında küçük bir cami var: Göksu Mihrişah Valide Sultan Camii, halk arasında Küçüksu Camii. Gördüğün yapı 2014\'te yapıldı, ama aslında 18. yüzyıldan kalma bir caminin yeniden doğuşu.\n\n'
        '18. yüzyılda Göksu\'da Bostancı Ocağı\'na ait bir yapı ve bir cami bulunuyordu. Cami sonra III. Mustafa\'nın eşi Mihrişah Sultan tarafından yenilendi ve onun adını aldı. Kesin yapım tarihi bilinmiyor; II. Mahmud\'un fermanıyla 1835\'te onarıldığı biliniyor.\n\n'
        'Sonra caminin talihi değişti. Minaresi bilinmeyen bir tarihte, bilinmeyen bir sebeple yıkıldı; İstanbul\'un işgal yıllarında yıkıldığı düşünülüyor. Minaresiz bina 1938-1948 arasında Anadoluhisarı İdman Yurdu, Anadoluhisarı Karakolu, Nahiye Müdürlüğü ve Cumhuriyet Halk Partisi\'nin ortak kullandığı bir yer oldu.\n\n'
        'Çok partili döneme geçildikten sonra caminin yeniden ibadete açılması için Vakıflar Genel Müdürlüğü\'ne dilekçeler verildi, ama bir şey değişmedi. Kaynağa göre tartışmalara son vermek isteyen Celal Bayar, boş kalan binayı 1959\'da tamamen yıktırdı.\n\n'
        'Yarım asır sonra cami geri döndü. 1997\'de koruma kurulu yapının restitüsyon projesinin hazırlanmasına karar verdi. Bülent ve Nihal Uluengin\'in hazırladığı proje 2004\'te onaylandı. Cami 2013-2014\'te yeniden yapıldı ve ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Göksu Mihrişah Valide Sultan Camii',
        'https://tr.wikipedia.org/wiki/G%C3%B6ksu_Mihri%C5%9Fah_Valide_Sultan_Camii',
      ),
    ],
  ),
  'osm-w235463553': UzunHikaye(
    metin:
        'Kadıköy\'ün Fenerbahçe Mahallesi\'ndeki Fenerbahçe Camii 1986\'da yapıldı. Ama caminin hikâyesi, onun yerinde duran bir köşkün ve o köşk için yıllarca süren bir hukuk kavgasının hikâyesi.\n\n'
        'Burada eskiden konut olarak kullanılan bir köşk vardı. 1949\'da onu Ernestuğ Vapurci adında bir Rum vatandaş satın aldı. Vapurci 1971\'de ölünce köşk kardeşleri, Fener Patriği Maksimos Vapurci ve Yani Vapurci\'ye kaldı. Onlar da ölünce köşk Kornilla Vapurci\'ye geçti. Kornilla Vapurci de 1982\'de köşkü, evlat edindiği, Yunan kökenli Türk vatandaşı Stamatis Papamanolaki\'ye bıraktı.\n\n'
        'Bunun üzerine Hazine, Bakanlar Kurulu\'nun Rumların Türkiye\'de mal alıp satmasını engelleyen 1964 tarihli kararına dayanarak dava açtı. Mahkeme veraset belgesini iptal etti; köşk ve arazi devlete geçti. 1986\'da köşk yıkıldı ve yerine bu cami yapıldı.\n\n'
        'Dava burada bitmedi. Papamanolaki 2008\'de taşınmazın kendi adına tescili için dava açtı. Yerel mahkeme onu haklı buldu; Yargıtay bu kararı bozdu. Yerel mahkeme, 1964 kararının 1988\'de çıkan başka bir kararla değiştirildiğini belirtti. Sonunda Yargıtay Hukuk Genel Kurulu, iki ülke arasında mal edinmede karşılıklılık olup olmadığının araştırılmasını istedi. Resmî makamlardan karşılıklılığın bulunduğu öğrenildi ve mahkeme taşınmazın tapusunun Papamanolaki adına tesciline karar verdi.\n\n'
        'Kaynağa göre Papamanolaki, caminin kutsal olduğunu söyleyerek, taşınmazın bedelini alıp onu Hazine\'ye devredebileceğini ifade etti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fenerbahçe Camii',
        'https://tr.wikipedia.org/wiki/Fenerbah%C3%A7e_Camii',
      ),
    ],
  ),
  'osm-n4695996389': UzunHikaye(
    metin:
        'Gülhane Parkı\'nın Sarayburnu girişine yakın, yüksek ağaçların arasına saklanmış gibi duran bir sütun var: Gotlar Sütunu. Roma döneminden bugüne neredeyse hiç değişmeden ulaşan bu sütun, şehrin en eski anıtlarından biri sayılıyor.\n\n'
        'Sütun 18,5 metre yüksekliğinde ve Prokonnesos mermerinden tek parça yapılmış. Tepesinde Korint üslubunda, kartal armasıyla süslü bir başlık var.\n\n'
        'Adını kaidesindeki kısa Latince yazıttan alıyor: "FORTUNAE REDUCI OB DEVICTOS GOTHOS", yani "Gotların yenilmesi sayesinde geri dönen Fortuna\'ya". İngilizce kaynağa göre bu yazıt, daha önceki bir Latince yazıtın yerine konmuş. Sütunun kesin tarihi ve kime adandığı bilinmiyor. Büyük olasılıkla ya Gotlara karşı zaferler kazanan II. Claudius (268-270) ya da Büyük Konstantin (306-337) onuruna dikildi; Türkçe kaynak Konstantin\'in 331-332\'deki zaferlerini anıyor olabileceğini yazıyor.\n\n'
        'Sütunun tepesinde bir zamanlar ne olduğu da bir bilmece. 6. yüzyıl tarihçisi Lidyalı Ioannes\'e göre başlık, Yunanların şans ve talih tanrıçası Tyche\'nin heykelini taşıyordu; pagan bir tanrıça olduğu için Hristiyanlık resmî din olduktan sonra kaldırılmış olabilir. Bizanslı tarihçi Nikeforos Gregoras ise sütunun üstünde, şehre adını veren yarı efsanevi kurucu Megaralı Byzas\'ın heykeli olduğunu söyler. Bu iddiayı destekleyen bir neden de var: şehrin kurucularının karaya çıktığı yerin bu sütunun çok yakınında olduğu düşünülüyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gotlar Sütunu',
        'https://tr.wikipedia.org/wiki/Gotlar_S%C3%BCtunu',
      ),
      HikayeKaynagi(
        'Wikipedia: Column of the Goths',
        'https://en.wikipedia.org/wiki/Column_of_the_Goths',
      ),
    ],
  ),
  'osm-w165517351': UzunHikaye(
    metin:
        'Galata Kulesi\'nin yakınındaki Aşkenaz Sinagogu, İstanbul\'da bugün ziyarete ve ibadete açık tek Aşkenaz sinagogu. Avusturya-Macaristan\'dan Osmanlı topraklarına yerleşen Aşkenaz Yahudileri onu 1900\'de kurdu.\n\n'
        'Bu toprağın sinagogla bağı daha da eski. İngilizce kaynağa göre bugünkü sinagogun yerinde, 1831\'de yapılan ve Avusturya Tapınağı diye bilinen bir sinagog vardı. 19. yüzyılda Aşkenaz cemaatinin buluşma yeriydi, ama 1866\'daki büyük bir yangında yok oldu. Bugünkü sinagog onun yerinde duruyor.\n\n'
        'Aşkenazlar bugün Türkiye\'deki Yahudi nüfusunun yaklaşık yüzde 4\'ünü oluşturuyor. Kurdukları üç sinagogdan ayakta kalan tek sinagog bu.\n\n'
        'İçerisi büyük bir avizenin aydınlattığı tek bir açık salon; bölümleri merdivenler birbirine bağlıyor. Mimari, Avrupa sinagoglarını örnek alıyor ve pencerelerde süslü vitraylar var.\n\n'
        'Sinagogun hafızasında önemli isimler var. Bir Yahudi kuruluşu olan B\'nai B\'rith\'in de kurucusu olan Dr. David Marcus, 1938\'deki ölümüne kadar sinagogun ruhani lideriydi. 2003\'ten beri sinagogun hahamı Mendy Chitrik; kendisi İslam Ülkelerindeki Hahamlar Birliği\'nin de başkanı.\n\n'
        'Sinagog hafta içi sabah dualarında ve cumartesi sabahı Şabat ayininde açık. Düğünler, bar mitsvalar ve öbür dinî törenler burada Aşkenaz geleneğine göre yapılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Aşkenaz Sinagogu',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_A%C5%9Fkenaz_Sinagogu',
      ),
      HikayeKaynagi(
        'Wikipedia: Ashkenazi Synagogue of Istanbul',
        'https://en.wikipedia.org/wiki/Ashkenazi_Synagogue_of_Istanbul',
      ),
    ],
  ),
  'osm-w499172486': UzunHikaye(
    metin:
        'Üsküdar\'da, tarihî Karacaahmet Mezarlığı\'nın girişlerinden birinde, üç yanı camla çevrili modern bir cami duruyor: Şakirin Camii. 7 Mayıs 2009\'da açıldı ve adı Arapçada "şükredenler, minnettar olanlar" anlamına geliyor.\n\n'
        'Caminin hikâyesi bir aile yasıyla başlıyor. Semiha Şakir öldükten sonra Karacaahmet Mezarlığı\'na gömüldü. Çocukları, mezarlıktaki eski caminin yetersiz olduğunu düşündü ve anne babaları İbrahim ve Semiha Şakir\'in anısına yeni bir cami yaptırmaya karar verdi. İstanbul Büyükşehir Belediyesi\'nin verdiği arazide, Semiha Şakir Vakfı aracılığıyla cami 2005-2009 arasında yapıldı.\n\n'
        'Mimarı, Ankara\'daki Kocatepe Camii ile tanınan Hüsrev Tayla. İç tasarımını ise Semiha Şakir\'in yeğeninin kızı olan mimar Zeynep Fadıllıoğlu yaptı. Cami bu yüzden "bir kadın tarafından tasarlanan ilk cami" diye tanıtıldı; ama Türkçe kaynak, caminin mimarının Tayla olduğunu, Fadıllıoğlu\'nun iç mimariyi yaptığını özellikle vurguluyor.\n\n'
        'İçerideki her parçanın bir tasarımcısı var. Kubbe alüminyum kompozitten; içindeki hat yazılarını Semih İrteş yazdı. Üç yandaki büyük pencereleri Orhan Koçan, akrilik minberi Tayfun Erdoğmuş tasarladı. Süslemeler Selçuklu sanatından esinleniyor. En dikkat çekeni, Nahide Büyükkaymakçı\'nın su damlası biçimli cam kürelerden yaptığı büyük, asimetrik avize; İngilizce kaynağa göre bu avize, Allah\'ın nurunun ibadet edenlerin üzerine yağmur gibi yağması duasını yansıtıyor. Kadınlar bölümü avizeyi rahatça görecek biçimde tasarlandı. Avludaki çeşmeyi William Pye tasarladı.\n\n'
        'Cami 3.000 metrekarelik bir zemine kurulu ve 500 kişi alıyor; her biri 35 metre yüksekliğinde iki minaresi var. Altında bir otopark ve bir sergi alanı bulunuyor. Gazete haberlerine göre Türkiye\'nin en karbon nötr camisi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şakirin Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Eakirin_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Şakirin Mosque',
        'https://en.wikipedia.org/wiki/%C5%9Eakirin_Mosque',
      ),
    ],
  ),
  'osm-w516901046': UzunHikaye(
    metin:
        'Sarıyer\'de, Kemerburgaz-Bahçeköy yolu üzerinde, Belgrad Ormanı\'nın güneydoğu ucunda, ağaçların ve odunsu bitkilerin sergilendiği büyük bir bahçe var: Atatürk Arboretumu. 296 hektarlık alanı Orman Genel Müdürlüğü\'ne ait; İstanbul Üniversitesi Orman Fakültesi de yönetimin bilimsel ortağı.\n\n'
        'Arboretum fikri 1949\'da doğdu. Orman Fakültesi\'nden Prof. Hayrettin Kayacık, Orman Genel Müdürlüğü\'ne bir arboretum kurulmasını önerdi; başlangıçta 38 hektarlık bir alan düşünüldü. Projeyi hazırlamak için Sorbonne Üniversitesi Botanik Bahçesi\'nin müfettişlerinden Camille Guinet İstanbul\'a davet edildi ve 1959-1961 arasında arboretumun yol ağını planladı. Para yetmediği için iş uzun sürdü; dikimler 1982\'ye kadar devam etti. Arboretum 12 Temmuz 1982\'de açıldı ve Atatürk\'ün doğumunun 100. yılı onuruna onun adını aldı.\n\n'
        'Burası hem bir gezi yeri hem de bir araştırma alanı. Asıl amacı, orman fakültesinin öğretim üyelerine ve öğrencilerine, orman mühendislerine, peyzaj mimarlarına ve bilim insanlarına araştırma imkânı sunmak; ama doğa severler için de açık. Arboretumda Veymut çamı, Apaçi çamı, mamut ağacı, ak ladin, mavi ladin, İspanya göknarı, Uludağ göknarı ve Japon çamı gibi türler var.\n\n'
        'İçinde tarihî parçalar da bulunuyor: 1818\'de yapılan Kirazlı Bent ve 1916\'da kurulan bir fidanlık. Göletler, yürüyüş yolları, gözlem kuleleri ve bir müze ile eğitim merkezi de arboretumun bölümleri arasında.\n\n'
        '2019\'da arboretumu da içine alan bir projeyle burada konferans salonu ve sosyal tesisleri olan bir "Tabiat Bilimleri Bahçesi" kurulacağı duyuruldu. Buna karşı, arboretumun bugünkü hâlinin türleri görmek ve araştırmak için değerli olduğu, yapılaşmanın bu imkânları kısıtlayacağı eleştirisi dile getirildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Atatürk Arboretumu',
        'https://tr.wikipedia.org/wiki/Atat%C3%BCrk_Arboretumu',
      ),
      HikayeKaynagi(
        'Wikipedia: Atatürk Arboretum',
        'https://en.wikipedia.org/wiki/Atat%C3%BCrk_Arboretum',
      ),
    ],
  ),
  'osm-w201141056': UzunHikaye(
    metin:
        'Fatih\'te, Horhor Caddesi ile Halit Ağa Sokağı\'nın köşesinde, kırmızı tuğla minaresiyle hemen fark edilen bir yapı var: Kızıl Minare Camii. Öbür adı Kiremitçibaşı Camii. Aslında yan yana iki yapı: kubbeli bir cami ve onun sağında, ondan daha alçak, ahşap bir mescit. Kırmızı tuğlalı, şerefeden yukarısı kısa kalmış minare bu ikisinin arasında duruyor.\n\n'
        'Mescidin girişindeki levhaya göre yapıyı 1521\'de Mehmet bin İlyas yaptırdı. 1718\'deki Unkapanı yangını bu semte kadar yayıldı ve mescidi yok etti. Sonra Halil Ağa adında biri onu yeniden yaptırdı. 1965\'te mahalle halkı büyük bir onarım yaptırdı ve yapı caddeye doğru genişletildi.\n\n'
        'Bu caminin en ilginç özelliği minaresi. Kaynağa göre burası, İstanbul\'da hatta Türkiye\'de minare kaidesinin cami içinde kaldığı tek cami.\n\n'
        'Mescit, alçak tavanlı bir girişin ardından kıbleye doğru uzanan dikdörtgen bir salondan oluşuyor. Ortada mermer mihrap, sağda ahşap minber, solda ahşap kürsü var; girişin üstünde kadınlar balkonu bulunuyor. Sol duvardaki bir kapı eski camiye açılıyor ve oradan caminin içi görülebiliyor.\n\n'
        'Kubbeli cami bölümü 7,65 x 11,60 metre ölçülerinde, kâgir bir yapı. İç duvarları boydan boya çinilerle kaplı. Uzun süre kullanılmayan bu bölüm Mayıs 2008\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kızıl Minare Camii',
        'https://tr.wikipedia.org/wiki/K%C4%B1z%C4%B1l_Minare_Camii',
      ),
    ],
  ),
  'osm-w1338593489': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın Marmara surları üzerinde, Değirmen ve Balıkhane kapıları arasında, taş kemerli bir altyapı duruyor. Bunlar, bir zamanlar sarayın en süslü köşklerinden birinin, İncili Köşk\'ün kalıntıları.\n\n'
        'Köşkü Sultan III. Murad döneminde Sadrazam Koca Sinan Paşa, Mimar Davud Ağa\'ya yaptırdı. Yapım tarihi Türkçe kaynakta 1589-1591, İngilizce kaynakta 1590 olarak geçiyor. Bu yüzden Sinan Paşa Kasrı diye de anıldı.\n\n'
        'Adı süslemelerinden geliyor. Köşkün orta sofası, yan odaları ve özellikle kubbesinden sarkan inci süslemeler yüzünden ona "İncili" dendi. Kara ve deniz yönüne çıkmaları olan, külahla örtülü bir orta sofası ve yanlarında hizmetkâr odaları vardı.\n\n'
        'Padişahlar bu köşkü bir seyir yeri olarak kullandı. Deniz ve hasbahçe tarafındaki alayları, cirit ve güreş gibi spor karşılaşmalarını buradan izlerlerdi.\n\n'
        'Köşkün sonu bir trenle geldi. 1871\'de Rumeli Demiryolu yapılırken, Sepetçiler Kasrı dışındaki bütün sahil köşkleri gibi İncili Köşk de ortadan kalktı. Bu zengin süslü yapıdan bugüne yalnız kesme taştan, kemerli ve konsollu altyapısı ulaştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İncili Köşk',
        'https://tr.wikipedia.org/wiki/%C4%B0ncili_K%C3%B6%C5%9Fk',
      ),
      HikayeKaynagi(
        'Wikipedia: Pearl Kiosk',
        'https://en.wikipedia.org/wiki/Pearl_Kiosk',
      ),
    ],
  ),
  'osm-w437709811': UzunHikaye(
    metin:
        'Beşiktaş\'ta, Barbaros Bulvarı\'nın kuzeyinde, Yıldız Sarayı\'na giden yol üzerinde, kendine özgü görünüşüyle bir cami duruyor. Asıl adı Hamidiye Camii, ama herkes onu Yıldız Camii diye biliyor.\n\n'
        'Camiyi II. Abdülhamid, Yıldız Sarayı\'na yerleştikten sonra yaptırdı. Türkçe kaynak yapımı 1885-1886, İngilizce kaynak 1884-1886 olarak veriyor. Mimarı Sarkis Balyan. Cami, son dönem Osmanlı mimarisinin en tipik örneklerinden biri sayılıyor; ama süslemeleriyle klasik Osmanlı çizgisinden epey uzak. Neogotik üslup ile klasik Osmanlı motiflerini bir arada kullanıyor.\n\n'
        'Küçük ve yüksek kubbesi, on altı pencereli çokgen bir kasnağa oturuyor. Neogotik pencereler ve mukarnas dizisi kasnağa ayrı bir hava veriyor. Kubbenin içindeki mavi zemin üzerine yıldız işlemeleri pek rastlanmayan bir süsleme; hünkâr kasrındaki altın varaklar da öyle. Minarenin gövdesi tepesine kadar yivli, şerefesi mukarnaslı.\n\n'
        'Caminin bir de uzak bir ikizi var. Abdülhamid\'in Şam\'daki Merce Meydanı\'na diktirdiği bronz sütunun tepesinde, Yıldız Camii\'nin bir maketi duruyor.\n\n'
        'Bu caminin önü, bir suikast girişimine de sahne oldu. 21 Temmuz 1905\'te Abdülhamid\'i öldürmek için cami önüne bombalı bir araba yerleştirildi. İngilizce kaynağa göre girişimi Ermeni Devrimci Federasyonu üyeleri düzenledi. Beklenmedik bir gecikme yüzünden padişah kurtuldu, ama patlamada 26 kişi öldü, 58 kişi yaralandı. Bu olay Yıldız Suikastı diye bilinir.\n\n'
        'Cami, dört yıl süren ve 27 milyon liraya mal olan bir onarımın ardından 4 Ağustos 2017\'de yeniden açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yıldız Camii',
        'https://tr.wikipedia.org/wiki/Y%C4%B1ld%C4%B1z_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Yıldız Hamidiye Mosque',
        'https://en.wikipedia.org/wiki/Y%C4%B1ld%C4%B1z_Hamidiye_Mosque',
      ),
    ],
  ),
  'osm-w487484996': UzunHikaye(
    metin:
        'Çatalca\'nın yaklaşık 9 kilometre kuzeybatısındaki İnceğiz köyünde, Karasu Deresi\'ne bakan bir kayalığın içine oyulmuş dört katlı bir yapı var. İnceğiz Mağara Manastırı, kaya oyma mimarinin İstanbul\'daki şaşırtıcı örneklerinden biri. Kolay biçimlenen kireçtaşına oyulmuş bu yapıya, patikadaki ahşap bir merdivenle çıkılıyor.\n\n'
        'Başlangıçta dört kat birbirine bağlıydı. Ama aşınma ve depremler yüzünden bazı bölümler çöktü ve bağlantılar koptu. Birinci katta üç oda var. Yukarı çıkan iç merdiven yıkılmış; ikinci katın altında yalnız birkaç basamak kalmış. İkinci kata dışarıdan ulaşılabiliyor.\n\n'
        'Asıl etkileyici bölüm ikinci kattaki kilise. 4,50 x 7 metre ölçülerindeki bu odanın duvarında büyük bir haç kabartması var; haç biçimli odanın kubbesi 2,60 metre çapında. Üçüncü katta ikisi büyük üç oda, dördüncü katta ise 5 x 5 metrelik bir yaşam odası ve bir şapel bulunuyor.\n\n'
        'Manastır 1950\'lerden beri biliniyor. Bir süre Hristiyanlar tarafından yoğun biçimde kullanıldığı, 4. yüzyıldan 12. yüzyılın sonuna kadar Bizans manastırı olarak yaşandığı düşünülüyor. Ama 1992-1995 arasındaki kazılar, bölgede çok daha eski yerleşim izleri olduğunu gösterdi.\n\n'
        'Bugün kayalıktaki açıklıklar zincirlerle kapatılmış.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: İnceğiz Cave Monastery',
        'https://en.wikipedia.org/wiki/%C4%B0nce%C4%9Fiz_Cave_Monastery',
      ),
    ],
  ),
  'osm-w1204498299': UzunHikaye(
    metin:
        'Kasımpaşa\'da, Şişhane\'ye yakın, kare planlı ve kubbeli küçük bir türbe var: Lohusa Sultan Türbesi. Rahime Hatun ya da Saliha Hatun Türbesi diye de biliniyor. Özellikle çocuğu olmayan kadınlar burayı ziyaret ediyor; bunun nedeni de türbenin efsanesinde saklı.\n\n'
        'Evliya Çelebi\'nin Seyahatname\'sinin birinci cildindeki rivayete göre Lohusa Sultan, 1596\'da Sultan III. Mehmed\'in sefer çağrısıyla savaşa giden bir askerin eşiydi ve kocası dönmeden birkaç gün önce öldü. Asker döndüğünde karısının mezarını ziyaret etti ve mezardan bir bebek sesi duydu. Mezarı açınca, ölü annesini emen bebeğini buldu. Rivayete göre bu çocuk büyüyüp ünlü bir âlim oldu, anne ise bir evliya gibi anılmaya başlandı.\n\n'
        'Başka bir rivayete göre Lohusa Sultan, I. Ahmed döneminde yaşadığı söylenen ve "Meyyit-zade", yani "ölünün oğlu" diye bilinen bir âlimin annesiydi. Ama kaynak, tarihî kayıtlarda bu âlimden söz edilmediğini belirtiyor.\n\n'
        'Türbenin kendi yazıtları ise efsaneyle pek uyuşmuyor. Kitabeye göre Lohusa Sultan 1647\'de ölmüş biri. İçerideki dört sandukadan birinin mezar taşı 1537\'de ölen Hüma binti Havva\'ya, bir başkası 1535\'te ölen Kâtip Mehmed Çelebi\'ye ait. Güney penceresinin üstündeki kitabede ise "Saliha Hatun" yazıyor. Yani efsane, tarih ve taşlar burada birbirine karışıyor.\n\n'
        'Türbe, I. Dünya Savaşı yıllarında ortadan kalkan Küçük Mezaristan\'ın içindeydi. 1940\'larda Şişhane yol ve park olarak düzenlenirken, Evliya Çelebi\'nin mezarı sanılarak yıkılmadan bırakıldı. 2020\'de, salgın sırasındaki sokağa çıkma yasağında kurşun çatı kaplaması çalındı. Türbe sonra onarıldı ve üstü özgün mimarisine uygun olarak kiremitle kaplandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Lohusa Sultan Türbesi',
        'https://tr.wikipedia.org/wiki/Lohusa_Sultan_T%C3%BCrbesi',
      ),
    ],
  ),
  'osm-w203119824': UzunHikaye(
    metin:
        'Cihangir Yokuşu\'ndaki Cihangir Camii, bir şehzadenin hatırasını taşıyor. İlk camiyi Kanuni Sultan Süleyman, oğlu Şehzade Cihangir için 1559\'da Mimar Sinan\'a yaptırdı. Cami sonra depremlerde ve yangınlarda defalarca yıkılıp yeniden yapıldı; en son 1889\'da II. Abdülhamid tarafından yenilendi. Yani bugün gördüğün yapı, Sinan\'ın değil, Abdülhamid döneminin camisi.\n\n'
        'Cami eğimli bir arazide, dikdörtgen planlı olarak kurulmuş. İstinat duvarlı avlusunun iki kapısı var. 14 metre çaplı kubbeyi taşıyan dört kemerin köşelerinde kuleler yükseliyor. Kemer duvarları geniş yelpaze pencerelerle dolu, üst kısımları süslü. Kubbe ve pandantifler kurşunla kaplı. Caminin iki köşesinde tek şerefeli ikiz minareler var.\n\n'
        'Haziresinde tekke şeyhi Hasan Cihangiri yatıyor. Duvara bitişik bir çeşmesi, doğu duvarında bir sarnıcı, kuzey duvarında da kabartmalı bir mermer levhası bulunuyor.\n\n'
        'Caminin en değerli hazinelerinden biri hat levhalarıydı. Vakıflar Genel Müdürlüğü 2015\'te başlattığı üç yıllık onarımın ardından camiyi 2018\'de yeniden açtı. Onarım sırasında, 1868-1890 arasına tarihlenen otuz dokuz hat levhası, hırsızlık olayları yüzünden camiden alınıp müzeye kaldırıldı. Bu levhaları Mustafa İzzet, Sâmi, Râkım, Hasan Rızâ, Mehmed Tâhir ve Şevki gibi hattatlar yazmıştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cihangir Camii',
        'https://tr.wikipedia.org/wiki/Cihangir_Camii',
      ),
    ],
  ),
  'osm-w523879940': UzunHikaye(
    metin:
        'Fatih\'in İskenderpaşa Mahallesi\'nde, sekiz köşeli bir cami var: Ahmediye Camii, öbür adıyla Orta Camii. Bu ikinci ad, onun nasıl bir yerde doğduğunu anlatıyor.\n\n'
        'Camiyi 1527\'de, Yeniçeri ortaları için Pargalı İbrahim Paşa yaptırdı. O dönemde buradaki yeniçeri odalarının tam ortasında yapıldığı için Orta Camii diye anıldı. Semtin adı da Etmeydanı. Yani burası bir zamanlar yeniçerilerin yaşadığı, toplandığı bir yerdi.\n\n'
        'Yeniçerilerin sonu, caminin de sonu oldu. 1826\'da Yeniçeri Ocakları topa tutulduğunda cami de yıkıldı. Üzerindeki kitabeye göre ancak 1913\'te yeniden yapıldı.\n\n'
        'Bugünkü cami kâgir ve sekizgen planlı; çatısı ve pencereleri ahşap. Her duvarda alt alta dörder pencere var. Alçak duvarları yüksek parmaklıklarla çevrili geniş bir bahçenin ortasında, caddeden 3 metre yüksekte duruyor. Bahçedeki çam ağaçları 15 metrelik minarenin boyuna ulaşmış. Çatısı ve tavanı koyu yeşil, dışı açık yeşil. Kıble kapısının alınlığında talik yazıyla bir ayet var.\n\n'
        'Caminin karşısında, köşede, üzeri kitabelerle kaplı terk edilmiş bir bölüm duruyor. Kaynağa göre buradaki mermer kitabeler giderek yok oluyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahmediye Camii (Fatih)',
        'https://tr.wikipedia.org/wiki/Ahmediye_Camii_%28Fatih%29',
      ),
    ],
  ),
  'osm-n11978636718': UzunHikaye(
    metin:
        'Kadıköy\'ün Sahrayıcedid Mahallesi\'nde, Şemsettin Günaltay Caddesi\'ndeki Sahrayıcedid Camii\'nin avlusunda, 20. yüzyılda yapılmış bir meydan çeşmesi duruyor: Kayışdağı Suyu Çeşmesi. Kaynağa göre 2017\'de hâlâ suyu akıyordu.\n\n'
        'Çeşme tek yüzlü ve tepesinde alemi olan, saçaklı bir kubbeyle örtülü. Alınlığında, iki yandaki rozet kabartmalarının arasında kıvrım dallar ve bitkiler işlenmiş; ortadaki yuvarlak madalyonda celî sülüs yazıyla Enbiya Suresi\'nin 30. ayetinden bir bölüm yazılı. Cephenin iki yanında, saçağa kadar uzanan oluklu silindirik sütunçeler var. Ortadaki yuvarlak kemerin kilit taşında bir istiridye kabartması, kemerin çevresinde de kıvrım dal, palmet ve rumi motifleri bulunuyor.\n\n'
        'Çeşmenin en sevimli yanı yazısı. Kemerin içindeki madalyonda "kayışdağı suyu" yazıyor. Altındaki çerçevede ise büyük harflerle şu dizeler var: "Allahın lütfü ile / Tamam oldu iş bu eser / Çek Besmeleyi Şerifi / İç abı hayatı deyi ver / Elhamdülillah / Girsin vücuduna / Eseri hayat." Yani çeşme, yoldan geçeni besmeleyle bu "hayat suyunu" içmeye çağırıyor.\n\n'
        'Çeşmenin yan cephelerinde de yazılar var: sağda İnsan Suresi\'nin 21. ayetinden bir bölüm, solda bir hadis, ikisi de celî sülüs yazıyla. Musluğunu yaprak kabartmaları çevreliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kayışdağı Suyu Çeşmesi (Erenköy)',
        'https://tr.wikipedia.org/wiki/Kay%C4%B1%C5%9Fda%C4%9F%C4%B1_Suyu_%C3%87e%C5%9Fmesi_%28Erenk%C3%B6y%29',
      ),
    ],
  ),
  'osm-w331897879': UzunHikaye(
    metin:
        'Galata Kulesi\'nin hemen altında, küçük, ahşap çatılı bir mahalle camisi var: Bereketzade Ali Efendi Camii. İstanbul\'un fethinden sonra Galata\'da yapılan ilk cami olarak biliniyor ve bulunduğu Bereketzade Mahallesi\'ne adını veriyor. Yaptıran, Galata Kulesi\'nin dizdarlarından, yani kule muhafızlarından Bereketzade Hacı Ali bin Hasan.\n\n'
        'Caminin en ilginç hikâyesi bir sır. Kitabesine göre Galata Kulesi\'nden caminin minaresine, oradan da aşağıda Karaköy\'deki eski limana inen, ancak bir kişinin geçebileceği gizli bir geçit vardı.\n\n'
        'Kaynaklar caminin bir medresesi ve çeşmesi olduğundan da söz ediyor. Medrese bugüne ulaşmadı. Harap olan çeşmenin yerine 1732\'de Defterdar Mehmed Efendi yeni bir çeşme yaptırdı.\n\n'
        'Caminin 20. yüzyılı zor geçti. 1920\'lerde ibadete kapatıldı. 1939\'da korunması gereken yapı olarak tescil edildi, ama buna rağmen 1948-1952 yıllarında belediye tarafından tamamen yıkıldı ve arsası otoparka çevrildi. Çeşme yerinden sökülüp Galata Kulesi\'nin Beyoğlu yönündeki sur kalıntısının önüne taşındı.\n\n'
        'Cami, 1990\'larda koruma kurulunun onayıyla İstanbul Büyükşehir Belediyesi tarafından aslına uygun olarak yeniden yapıldı. Hüseyin Ayvansarayî\'nin Hadikatü\'l-Cevami adlı eserinde, caminin çevresinde Bereketzade Ali Efendi\'ye ait, üzerinde yazı olmayan bir mezar taşından söz ediliyor; ama böyle bir mezar bugüne ulaşmadı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bereketzade Ali Efendi Camii',
        'https://tr.wikipedia.org/wiki/Bereketzade_Ali_Efendi_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Bereketzade Ali Efendi Mosque',
        'https://en.wikipedia.org/wiki/Bereketzade_Ali_Efendi_Mosque',
      ),
    ],
  ),
  'osm-w333931792': UzunHikaye(
    metin:
        'Üsküdar\'da, Boğaz\'ı gören bir tepede, iki dünyanın izlerini taşıyan bir cami var: Rum Mehmed Paşa Camii. İstanbul\'un fethinden sonra Anadolu yakasında yapılan ilk cami olarak biliniyor.\n\n'
        'Yaptıranın adı da bir hikâye anlatıyor. Sadrazam Rum Mehmed Paşa Rum asıllıydı. İngilizce kaynağa göre "Rum" lakabı, Doğu Roma\'nın Yunanlarının kendilerine "Romalı" demesinden geliyordu. Caminin yapımına 1469\'da başlandı ve 1471\'de tamamlandı. Taş ve tuğladan yapılan cami, Bizans ve Osmanlı mimarisinin öğelerini bir arada taşıyor.\n\n'
        'Paşa, camisinin bittiğini göremedi; yapım tamamlanmadan idam edildi. Naaşı, caminin kıble duvarına bitişik haziresindeki sekizgen, kesme taş bir türbeye gömüldü. Ondan sonra ölen yakınları da caminin arkasındaki küçük mezarlıkta yatıyor.\n\n'
        'Cami ters T planlı, zaviyeli bir yapı. İki yanında ikişer, toplam dört oda var; sağdaki odalar birbirine geçişli, soldaki büyük oda mutfak olarak düzenlenmiş. Başlangıçta bir külliyenin parçasıydı, ama medresesi, hamamı ve imareti bugüne ulaşmadı; çevredeki bazı duvar kalıntılarının hamam ve imarete ait olduğu biliniyor. Son kapsamlı onarımı 1953\'te yapıldı.\n\n'
        'Mahallenin adı 2008\'e kadar Rumi Mehmed Paşa Mahallesi\'ydi. Cami, ondan sonra yapılan Şemsi Paşa ve Hüsrev Ağa camilerine ve Marmaray\'a çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rum Mehmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Rum_Mehmed_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Rum Mehmed Pasha Mosque',
        'https://en.wikipedia.org/wiki/Rum_Mehmed_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w526163285': UzunHikaye(
    metin:
        'Cibali\'de, Salih Paşa Caddesi\'nde küçük bir cami var: Salih Paşa Camii. Ama asıl hikâyesi, onu ilk yaptıran ve İstanbul\'un fethine katılan bir âlime ait.\n\n'
        'Camiyi Fatih Sultan Mehmed döneminde, İbn-i Meddas diye bilinen âlim Tokatlı Paşmakçı Hüsameddin Efendi yaptırdı. Hüsameddin Efendi 1442\'de Amasya müftüsü olmuş ve Amasya\'da Hüsamiye Medresesi\'ni yaptırmıştı. İstanbul\'un fethine katılmak için şehre geldi ve fetihten sonra Cibali\'de yaşadı. 1456\'da öldüğünde mescidin haziresine gömüldü. Mezar taşında ilginç bir unvan yazıyor: "Ebu\'l-feth Sultan Mehmed Han\'ın mestçibaşısı".\n\n'
        'Caminin bugünkü adı ise iki yüzyıl sonrasından geliyor. 1647\'de Salih Paşa mescidin duvarlarından birine bir çeşme yaptırdı; cami de bu yüzden Salih Paşa Camii diye tanındı. Hâlâ Paşmakzade Mescidi ve İbn-i Meddas Mescidi adlarıyla da anılıyor.\n\n'
        'Cami 1830\'da onarıldı. 1912\'de Zeynep Hanım adında bir hayırsever, Salih Paşa\'nın çeşmesini onarttı. 1977-1980 arasında yapılan onarımda caminin üstüne ikinci bir kat eklendi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Salih Paşa Camii',
        'https://tr.wikipedia.org/wiki/Salih_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w733806141': UzunHikaye(
    metin:
        'Üsküdar\'ın Zeynep Kamil Mahallesi\'ndeki Nalçacı Halil Camii, aynı zamanda Şeyh Tului Tekkesi ve Nalçacı Camii diye de biliniyor. Onu Şeyh Halil Efendi yaptırdı. Kaynakta tarihler soru işaretiyle veriliyor: yapımına muhtemelen 1625\'te başlandı ve 1626\'da ibadete açıldı.\n\n'
        'Önce bir mescit olarak yapıldı; sonra yanına haziresi ve dergâhı eklendi. 1750\'de dönemin Maraş valisi Abdullah Paşa mescide bir minber ekletti. 1874\'te Mehmed Namık Paşa\'nın oğlu Hüseyin Cemil Paşa yapıyı onarttı ve Nalçacı Halil Efendi\'nin türbesini yaptırdı. Yapı 1940\'larda yıkıldı ve 2011\'de kapsamlı bir onarımdan geçti.\n\n'
        'Bu caminin asıl değeri, haziresinde yatanların hikâyesi. Burada kurucusu Şeyh Nalçacı Halil Efendi (ö. 1657) yatıyor; yanında tekkenin sonraki şeyhleri ve mahallenin insanları var. Aralarında İplikçi Ebubekir Efendi, Debbağ Hacı Hasan Ağa, Şeyh Mehmed Tului Efendi ve Bosnavî Muhammed Tevfik Efendi gibi adlar var. Adlardaki lakaplar, mahallenin esnaf hayatını hatırlatıyor; mahallenin adı da 2008\'e kadar Tabaklar Mahallesi\'ydi.\n\n'
        'Hazirede yatan son kişi, 1946\'da ölen İhsan Efendi. Yani bu küçük mezarlık, yaklaşık üç yüz yıllık bir tekke hayatının izlerini taşıyor. Cami, Arakiyeci Hacı Cafer Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nalçacı Halil Camii',
        'https://tr.wikipedia.org/wiki/Nal%C3%A7ac%C4%B1_Halil_Camii',
      ),
    ],
  ),
  'osm-w498861887': UzunHikaye(
    metin:
        'Atatürk Köprüsü\'nün Galata ayağının dibinde, Azapkapı\'da, denize çok yakın bir Mimar Sinan eseri var: Sokollu Mehmed Paşa Camii. Sinan onu 1578\'de Sadrazam Sokollu Mehmed Paşa adına yaptı.\n\n'
        'Caminin altı bir mahzen ve kaynağa göre denize yakın camiler arasında sağlam temelli olanlardan. Girişi köprü tarafında; caddeden gelen bir patikadan dönülerek giriliyor. Avlusu yok; son cemaat yerine iki yandan merdivenlerle çıkılıyor.\n\n'
        'Bu caminin en ilginç ayrıntısı minaresi. Camilerde alışılanın aksine tek minaresi solda duruyor. Kaynağa göre bunun nedeni caminin denize çok yakın olması.\n\n'
        'Cami Selimiye üslubunda yapılmış. Dikdörtgen planlı yapının ana kubbesi sekiz kemere dayanıyor; kubbenin çevresinde destek kuleleri ve sırayla biri büyük biri küçük sekiz yarım kubbe var. Mihrap önü dışa taşırılmış ve yarım kubbeyle örtülmüş. Kubbe U biçiminde bir koridorla çevrili. İçeride çini süslemeler görülüyor.\n\n'
        'Caminin talihi pek iyi gitmedi. 1807 yangınında zarar gördü ve minaresi kısmen yıkıldı; kürsü kısmından itibaren yeniden yapıldı. Balkan Savaşları ve I. Dünya Savaşı\'ndan kısa süre önce bir onarım başladı, ama savaş yüzünden yarım kaldı ve cami uzun yıllar harabe hâlinde bekledi. Ancak 1938 civarında başlayan büyük bir onarımla 1941\'de yeniden ibadete açıldı. Kapılardan birinin üstündeki asıl kitabe kırık olduğu için, yine 1941\'de Kâmil Akdik tarafından eski kalıbına göre yeniden yazıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sokollu Mehmet Paşa Camii (Azapkapı)',
        'https://tr.wikipedia.org/wiki/Sokollu_Mehmet_Pa%C5%9Fa_Camii_%28Azapkap%C4%B1%29',
      ),
    ],
  ),
  'osm-w175523076': UzunHikaye(
    metin:
        'Dolmabahçe Sarayı\'nın Veliaht Dairesi\'nde, 2014\'te açılan bir müze var: Millî Saraylar Resim Müzesi. Burada 19. yüzyıl Osmanlı padişahlarının yaptırdığı ve satın aldığı resimler, 30 salonda konularına göre sergileniyor. Millî Saraylar\'a bağlı saraylardaki resimlerin yanında Topkapı Sarayı\'ndan ödünç alınan eserler de var; toplam 533 eser.\n\n'
        'Binanın kendisi de bir sanat yuvası. 1856\'da yapılan bu yapıda 1937\'den 2010\'a kadar Mimar Sinan Güzel Sanatlar Üniversitesi\'ne bağlı İstanbul Resim ve Heykel Müzesi çalıştı. 2010-2014 arasındaki onarımla bina bugünkü müzeye dönüştü; Resim ve Heykel Müzesi ise Fındıklı\'daki Antrepo 5\'te yapılan yeni binasına taşındı.\n\n'
        'Müzenin en büyük eseri, Türkiye\'nin en büyük oryantalist tablosu sayılıyor: Félix-Auguste Clément\'in "Gatah Çölü\'nde Prens Halim\'in Ceylan Avı: Tazı Payı" adlı resmi. Bu tablo eskiden Said Halim Paşa Yalısı\'ndaydı.\n\n'
        'Salonlar, Osmanlı sarayının resme nasıl baktığını adım adım anlatıyor. Sultan Abdülmecid ve Sultan Abdülaziz salonu, Batılılaşma dönemi resimleri, Abdülmecid\'in kütüphane olarak kullandığı bölümdeki İstanbul görünümleri, Paris\'teki Goupil Galerisi\'nden satın alınan tablolar, Ayvazovski salonu, saray ressamları, oryantalist ressamlar ve yaver ressamlar salonları var. Son salonlar, 1870\'lerden 1930\'lara kadar etkin olan Türk ressamlarına ayrılmış. Yani burada dolaşırken, Osmanlı sarayında başlayan resim merakının Türk resim sanatına nasıl dönüştüğünü görebiliyorsun.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Millî Saraylar Resim Müzesi',
        'https://tr.wikipedia.org/wiki/Mill%C3%AE_Saraylar_Resim_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-n5599930452': UzunHikaye(
    metin:
        'Karaköy\'deki Surp Pırgiç Kilisesi, Osmanlı\'daki Katolik Ermenilerin İstanbul\'da yaptıkları ilk kilise. Hikâyesi, bir cemaatin resmî olarak tanınmasıyla başlıyor.\n\n'
        'Sultan II. Mahmud 6 Nisan 1830\'da bir ferman yayımladı ve "Katolik Milleti" adıyla ayrı bir cemaat oluşturdu. Ardından 7 Ekim 1831 tarihli fermanla kilisenin yapımına izin verdi. Temeli 12 Mayıs 1832\'de Başpiskopos Andon Nuriciyan ve Nazır Agopos Çukuryan attı. Ermeni Katolik cemaatinin bağışlarıyla kâgir olarak yapılan kilise, 13 Ocak 1834\'te, İsa\'nın sünnet gününde ibadete açıldı.\n\n'
        'Yapım sürerken Karaköy\'de bir veba salgını çıktı. Kaynağa göre 25 Mart günü sokaklarda Meryem Ana\'nın resmi dolaştırıldı. Bu, vebanın azalmasına etki edince Sultan II. Mahmud kiliseye elmas taşlı bir hediye verdi. O ikona hâlâ kilisede saklanıyor ve Paskalya döneminde nişin üzerine konuyor. Kaynak, bu olayın o zamandan beri 25 Mart\'ta "Ölüler Günü" olarak anıldığını yazıyor.\n\n'
        'Kilisenin içinde, Lübnan Emiri Beşar Şıhabi\'nin mezarı da var.\n\n'
        'Kilise 10 arşın yüksekliğinde, 45 arşın uzunluğunda ve 31 arşın genişliğinde. Avluya basamaklarla açılıyor; kare payelerle vurgulanan girişi anıtsal. Ana mihrabın yanında dört küçük mihrabı daha var. Batıdaki narteks üç bölümden oluşuyor, iç mekân üç nefli ve haç planlı. Dış cephesi, yarım yuvarlak kemerli pencereleri ve anıtsal girişi dışında sade.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Pırgiç Ermeni Katolik Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_P%C4%B1rgi%C3%A7_Ermeni_Katolik_Kilisesi',
      ),
    ],
  ),
  'osm-w330643681': UzunHikaye(
    metin:
        'Zeyrek\'te, Kırbacı Sokağı\'nda, apartmanların arasına sıkışmış küçük bir cami var. Ama adı, sevilen bir hikâyeyi taşıyor: Sanki Yedim Camii.\n\n'
        'Rivayete göre Keçecizade Hayreddin adında orta hâlli bir esnaf, padişahların yaptırdığı büyük selatin camilerini görüp imrendi ve kendisi de bir cami yaptırmayı diledi. Bunun için para biriktirmeye başladı. Canı bir şey çektiğinde onu almadı; "sanki yedim" deyip o parayı bir kenara koydu. Yirmi yıl boyunca biriktirdiği parayla, küçük de olsa bir cami yaptırdı. Halk da camiye "Sanki Yedim" adını verdi.\n\n'
        'Gerçek tarih ise biraz daha bulanık. Resmî kayıtlarda camiyi kimin yaptırdığına dair bilgi yok; Keçecizade Hayreddin\'in yanında Adanalı Şakir Efendi\'nin adı da anılıyor. Caminin 18. yüzyılda yapıldığı sanılıyor. Kaynaklar sonraki yangınları da farklı anlatıyor: Türkçe kaynağa göre bina I. Dünya Savaşı yıllarındaki büyük Unkapanı yangınında zarar gördü. İngilizce kaynağa göre ise bir yangından sonra İmamzade Hasan Efendi tarafından onarılıp 1868\'de yeniden açıldı, 1908\'deki Çırçır yangınında yine yandı.\n\n'
        'Bina 1959\'a kadar terk edilmiş hâlde kaldı ve bir süre marangozhane olarak kullanıldı. Sonra yeniden yapıldı; Türkçe kaynak bunu mahalle halkının topladığı paralara, İngilizce kaynak 1959-1961\'de Türkiye Anıtlar Derneği\'ne bağlıyor. Bugünkü cami betonarme, yaklaşık 100 metrekarelik iç mekânında 200 kişi namaz kılabiliyor ve tek şerefeli, beyaz boyalı bir minaresi var.\n\n'
        'Mimarisi gösterişli değil. Ama adı, canının çektiğinden vazgeçerek bir cami yaptıran bir esnafın hikâyesini yaşatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sanki Yedim Camii',
        'https://tr.wikipedia.org/wiki/Sanki_Yedim_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Sanki Yedim Mosque',
        'https://en.wikipedia.org/wiki/Sanki_Yedim_Mosque',
      ),
    ],
  ),
  'osm-w185428559': UzunHikaye(
    metin:
        'Mersin\'in şehir dokusu içinde, alçak bir tepenin üzerinde, üstünde hiçbir modern yapı olmayan bir höyük duruyor: Tırmıl Höyüğü. Yaklaşık 130 metre yarıçaplı dairesel bir alanı kaplıyor. Batısında toptancı halleri, doğusunda yeni konut mahalleleri var. Mersin\'in en eski ören yeri Yumuktepe\'ye kuş uçuşu yaklaşık 6 kilometre uzaklıkta.\n\n'
        'Burada Bakır Çağı\'nda yerleşim olduğu düşünülüyor ve yerleşim Orta Çağ\'a kadar sürdü. Ama ilginç bir biçimde, Tırmıl hiçbir antik ya da Orta Çağ belgesinde geçmiyor.\n\n'
        'Höyükle ilgili muhtemelen ilk kayıt Sir Francis Beaufort\'a ait. Beaufort, 1812\'de Türkiye\'nin güney kıyılarındaki görevi sırasında ölçüm aleti teodoliti bu tepeye kurdu. İngilizce kaynağa göre Beaufort, üzerinde durduğu tepenin tarihî önemini bilmiyordu. Höyük ancak 1951\'de Veronica Seton-Williams tarafından keşfedildi.\n\n'
        'Höyüğün tepesinde eski bir kalenin kalıntıları görülebiliyor; kuzeydoğu ve kuzeybatıdaki iki burç kısmen ayakta. Höyüğün her yanında eski çanak çömlek parçalarının izleri var.\n\n'
        'Adı bugün şehrin gündelik hayatında da yaşıyor. Kuzeyindeki sanayi sitesi Tırmıl Sanayi Sitesi diye anılıyor. Güneyinden geçen Mersin-Adana banliyö treninin ilk durağının adı da Tırmıl.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tırmıl',
        'https://tr.wikipedia.org/wiki/T%C4%B1rm%C4%B1l',
      ),
      HikayeKaynagi(
        'Wikipedia: Tırmıl',
        'https://en.wikipedia.org/wiki/T%C4%B1rm%C4%B1l',
      ),
    ],
  ),
  'osm-r15509376': UzunHikaye(
    metin:
        'Gaziantep\'in Şahinbey ilçesinde, Akkent Meydanı\'nda yükselen Şahinbey Millet Camii ve Külliyesi, kaynağa göre Türkiye\'nin en büyük ikinci camisi. 19.558 metrekarelik bir alana kurulu, altı minaresi var ve içiyle dışıyla toplam 34.000 kişi alıyor. Cami 4 Şubat 2024\'te açıldı.\n\n'
        'Bu büyük yapının yapım sürecinde acı bir olay da yaşandı. 14 Kasım 2019\'da bir iskele çöktü ve inşaat mühendisi Korkut Küçükcan enkaz altında kaldı. 33 saat süren arama kurtarma çalışmalarının ardından bedenine ulaşıldı, ama kurtarılamadı.\n\n'
        'Caminin hemen çevresinde Akkent Meydanı tramvay durağı ve Gaziantep Şehir Hastanesi bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şahinbey Millet Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Eahinbey_Millet_Camii',
      ),
    ],
  ),
  'osm-w109980654': UzunHikaye(
    metin:
        'Eminönü\'de, Yoğurtçular Sokağı\'nda, Zindan Han\'ın yakınında küçük bir cami var: Ahi Çelebi Camii. Kanlıfırın Mescidi ve Yemişçiler Camii diye de biliniyor. Küçük olabilir, ama İstanbul folklorunda ayrı bir yeri olan bir rüya burada görüldü.\n\n'
        'Rivayete göre Evliya Çelebi bu camide bir rüya gördü. Rüyasında "şefaat ya Rasulullah" diyecekken "seyahat ya Rasulullah" dedi. Cami bu yüzden İstanbul folklorunda ayrı bir yer tutar.\n\n'
        'Camiyi yaptıran Ahi Mehmed Çelebi, II. Bayezid ve Yavuz Sultan Selim dönemlerinde iki kez hekimbaşılık yapmış bir Türk hekimdi. Kaynaklarda adı Ahmed ve Mahmud olarak da geçiyor. Babası, Fatih ve II. Bayezid dönemlerinin ünlü hekimlerinden, Tebriz ya da Şirvan asıllı Mevlana Kemal\'di ve Ahi Çelebi hekimliği daha çok ondan öğrendi. Kaynaklara göre doksan yaşını geçmişken hacdan dönerken Kahire\'de öldü ve İmam Şafii\'nin kabrinin yakınına gömüldü.\n\n'
        'Yapı, Mimar Sinan\'ın eserlerini sayan Tezkiretü\'l-Ebniye ve Tezkiretü\'l-Bünyan\'da Sinan\'ın eserleri arasında gösteriliyor. Cami 1539 ve 1653\'te iki kez yandı, 1892 depreminde büyük hasar gördü ve uzun yıllar harap kaldı. 1990\'larda onarılıp yeniden açıldı; bu sırada minaresi de yenilendi.\n\n'
        'Dikdörtgen planlı, tek kubbeli, taş ve tuğladan bir yapı. Kubbe kasnağı demir bir çemberle sarılı ve kapısına merdivenlerle çıkılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahi Çelebi Camii',
        'https://tr.wikipedia.org/wiki/Ahi_%C3%87elebi_Camii',
      ),
    ],
  ),
  'osm-w533352553': UzunHikaye(
    metin:
        'Eyüpsultan\'daki Defterdar Camii\'nin tepesine bakarsan, alışılmış hilalin yanında başka bir şey görürsün: bir hokka ve bir divit, yani mürekkep hokkası ve kalem. Bu, yapıyı yaptıranın mesleğini ve tutkusunu anlatan küçük ama çok sevimli bir imza.\n\n'
        'Camiyi 1542\'de Defterdar Nazlı Mahmud Efendi yaptırdı; mimarı Mimar Sinan. Defterdar, devletin mali işlerinden sorumlu kişiydi. İngilizce kaynağa göre bu unvan "defter" kelimesinden geliyor; tepedeki hokka ve kalem de bu mesleği temsil ediyor. Türkçe kaynak ise bir başka sebebi daha anlatıyor: Mahmud Çelebi, hat sanatında çığır açan Şeyh Hamdullah\'tan altı çeşit yazıyı meşk etmiş, hatta gönül vermiş biriydi. Çeşitli kaynaklara göre hokka ve diviti minaredeki çift hilalin üstüne bu sevgisi yüzünden koydurdu.\n\n'
        'Hokka ve divitin kendi hikâyesi de var. 1997\'deki bir fırtınada düşüp kırıldılar. On yıl sonra, 30 Mayıs 2007\'de yerlerine yenileri kondu.\n\n'
        'Caminin mektebi, medresesi ve çeşmesi de aynı yıl yapıldı. Mektep ve medrese bugüne ulaşmadı; çeşme giriş kapısının sağında duruyor. Mahmud Çelebi 1546\'da ölünce, caminin kıble tarafına onun için kubbeli, açık bir türbe yapıldı. Kaynağa göre türbedeki mezar taşı yakın zamanda kayboldu. Kapıdaki 1541 tarihli manzum kitabe de Mahmud Çelebi\'ye ait.\n\n'
        'Kaynağa göre cami Kasım 2023 itibarıyla ibadete kapalıydı ve onarılıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Defterdar Camii',
        'https://tr.wikipedia.org/wiki/Defterdar_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Defterdar Mosque',
        'https://en.wikipedia.org/wiki/Defterdar_Mosque',
      ),
    ],
  ),
  'osm-w110234148': UzunHikaye(
    metin:
        'Beyazıt Meydanı\'ndaki Türk Vakıf Hat Sanatları Müzesi, Vakıflar Genel Müdürlüğü\'ne bağlı bir hat müzesi. Müze, II. Bayezid Külliyesi\'nin medresesinde bulunuyor. Medrese, caminin 1505\'te bitmesinden sonra yapılmaya başlandı ve 1507\'de tamamlandı. Yani burada, beş yüz yıllık bir okulun odalarında yazı sanatının ustalarını görüyorsun.\n\n'
        'Müzenin hikâyesi 1968\'de, Yavuz Selim Külliyesi\'nin medresesinde "Yazı Müzesi" adıyla başladı. 1984\'te bugünkü yerine taşındı ve Türk Vakıf Hat Sanatları Müzesi adını aldı. İngilizce kaynağa göre koleksiyonunda 3.121 eser var. Müze 2015\'te onarım için kapandı; Türkçe kaynağa göre 6 Mayıs 2026\'da yeniden açıldı.\n\n'
        'Müzede eserler kronolojik sırayla sergileniyor. Mustafa Dede, Hâfız Osman, Yedikuleli Seyyid Abdullah, Râkım Efendi, Kazasker Mustafa İzzet Efendi, Sâmi Efendi, Hasan Rıza, Kâmil Akdik, Necmeddin Okyay ve Hamit Aytaç gibi hat ustalarının yanında, yazıya meraklı padişahların da eserleri var: III. Murad, III. Ahmed, II. Mahmud, Sultan Abdülmecid ve II. Abdülhamid.\n\n'
        'Medresenin dershanesi "Kutsal Emanetler" bölümü olarak düzenlenmiş. Ortasında 1884 tarihli bir Kâbe kapısı örtüsü duruyor. Bu bölümün en değerli parçaları, bir sakal-ı şerif ve bir şişe içinde Hz. Peygamber\'in kabrinden alınmış toprak. Mekke, Medine, Mina ve Müzdelife\'yi gösteren minyatürler de var.\n\n'
        'Avluda Ali, Sâmi Efendi ve Mustafa İzzet imzalı taş kitabeler, bahçede ise Ahmet Ziya Bey\'in yaptığı iki güneş saati bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Türk Vakıf Hat Sanatları Müzesi',
        'https://tr.wikipedia.org/wiki/T%C3%BCrk_Vak%C4%B1f_Hat_Sanatlar%C4%B1_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Museum of Turkish Calligraphy Art',
        'https://en.wikipedia.org/wiki/Museum_of_Turkish_Calligraphy_Art',
      ),
    ],
  ),
  'osm-w1274399380': UzunHikaye(
    metin:
        'Gaziantep\'te, adını şehirle paylaşan bir meyveye adanmış bir müze var: Gaziantep Fıstık Müzesi. Kaynağa göre dünyanın ilk ve tek fıstık müzesi. Bina bile fıstık biçiminde tasarlanmış.\n\n'
        'Antep fıstığı bu topraklar için temel tarım ürünlerinden biri. Müze, fıstığın şehrin tarihindeki ve ekonomisindeki yerini anlatmak ve onu dünyaya tanıtmak için Gaziantep Büyükşehir Belediyesi tarafından yapıldı ve 21 Eylül 2018\'de açıldı. İlk beş yılında 180.000 kişi ziyaret etti; 2019\'da Tarihi Kentler Birliği\'nden "Yaşayan Müze" ödülü aldı.\n\n'
        'Müze, Antep Fıstığı Araştırma Enstitüsü\'nün arazisindeki Fıstık Parkı\'nın içinde ve dokuz bölümden oluşuyor: fıstığın tarihi, yetiştiği bölgeler, aynı familyadaki öbür bitkiler, teknik bilgiler, hasat, fıstık çeşitleri, besin değerleri, kullanım alanları ve sözlü tarih. Hasat ve işleme süreci hareketli, mekatronik heykellerle canlandırılıyor. Gaziantep\'te yetişen on fıstık çeşidinin hepsi burada sergileniyor.\n\n'
        'Fıstık üreticileri, işletmecileri ve akademisyenlerle yapılan sözlü tarih çalışmaları, müzenin odak noktalarından biri.\n\n'
        'Bahçede çeşitli fıstık ağaçları var. Kaynağa göre ziyaretçilere ücretsiz menengiç kahvesi ikram ediliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gaziantep Fıstık Müzesi',
        'https://tr.wikipedia.org/wiki/Gaziantep_F%C4%B1st%C4%B1k_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-n12395478630': UzunHikaye(
    metin:
        'Avcılar\'daki İstanbul Robot Müzesi, Dr. Özgür Akın tarafından 15 Aralık 2022\'de kurulan, Kültür ve Turizm Bakanlığı\'na bağlı bir teknoloji müzesi. Burada Türkiye\'de yerli olarak üretilen robotlar sergileniyor: insansı robotlar, sosyal robotlar, hizmet robotları, tarım robotları ve endüstriyel robotlar.\n\n'
        'Sayılar etkileyici. Müzede 105 robotun yanında 214 parçalık bir motor koleksiyonu, 805 parçalık elektronik devre koleksiyonu, 442 parçalık mekanik ürün koleksiyonu ve 241 eskizden oluşan bir çizim koleksiyonu var. Toplamda 8.556 robotik üründen oluşan bir koleksiyondan söz ediliyor.\n\n'
        'Burası sessizce dolaşılan bir müze değil. Robotlar ziyaretçilerle sohbet edebiliyor ve dans gösterileri yapabiliyor. ARAT adlı dört ayaklı bir robot, engelleri aştığı bir parkur gösterisi sunuyor. Bir robot kolla Tic Tac Toe oynanabiliyor; etkileşimli panellerden gezegenler hakkında bilgi edinilebiliyor. Müzenin teması genel olarak teknoloji ve uzay üzerine kurgulanmış.\n\n'
        '1.024 metrekarelik müzenin ilk katında robot yapımında kullanılan motorlar, bağlantı parçaları ve devre kartları sergileniyor. İkinci kat tamamen robotlara ayrılmış; burada robotların günlük hayatta kullanıldığı yerleri gösteren dioramalar kurulmuş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Robot Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_Robot_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w396129316': UzunHikaye(
    metin:
        'Mersin\'in çarşısında, Uray Caddesi üzerinde küçük, sade bir cami var: Eski Camii. İngilizce kaynağa göre bugün Mersin\'in hâlâ kullanılan en eski camisi ve adı da buradan geliyor.\n\n'
        'Hikâyesi Mersin\'in küçük bir kasaba olduğu zamanlara uzanıyor. 19. yüzyılda kasabanın sahil şeridinin büyük kısmı, Sultan Abdülmecid\'in annesi Bezmialem Sultan adına kurulmuş bir vakfa aitti. Abdülmecid\'den sonra tahta çıkan Sultan Abdülaziz, bu vakıf arazisine bir çeşme ve bir cami yaptırmaya karar verdi. Çeşme 1865\'te, o zaman deniz kenarında olan bu noktaya yapıldı. Beş yıl sonra, 1870\'te, çeşmenin yanına cami eklendi. İkisi de başta, Abdülaziz\'in üvey annesi olan vakıf sahibi Bezmialem Sultan\'ın adıyla anılıyordu.\n\n'
        'Yani bugün çarşının içinde kalan bu nokta, o zaman deniz kenarındaydı.\n\n'
        'Cami padişah adına yapılmış olsa da İstanbul\'daki selatin camileriyle kıyaslanamayacak kadar küçük ve süssüz. Tek minareli, dikdörtgen planlı; son cemaat yeri ve avlusuyla birlikte toplam alanı yaklaşık 600 metrekare. Kubbe yerine ahşap, beşik çatısı var. Çeşmesi de alışılmışın aksine avluda değil; caminin güneyinde, Uray Caddesi\'ne bakıyor. Cami 1901, 1943 ve 2008\'de onarıldı. Valiliğe 200, belediyeye 400 metre uzaklıkta.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Eski Camii',
        'https://tr.wikipedia.org/wiki/Mersin_Eski_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Old Mosque',
        'https://en.wikipedia.org/wiki/Mersin_Old_Mosque',
      ),
    ],
  ),
  'osm-w1087439794': UzunHikaye(
    metin:
        'Kadıköy\'ün Çiftehavuzlar semtinde, 20. yüzyılın başında yapılmış, art nouveau üslubunda üç katlı bir köşk duruyor: Cemil Topuzlu Paşa Köşkü, sonraki adıyla İpar Köşkü.\n\n'
        'Köşkü Cemil Paşa, denize 165 metre cephesi olan 30 dönümlük bir arazi üzerine yaptırdı. Mimarının Alexandre Vallaury olduğu düşünülüyor, ama Mimar Vedat Tek\'in yapıları arasında da adı geçiyor. Güzel bir anlatıya göre, Sadrazam Gazi Ahmed Muhtar Paşa köşkü görünce çok beğendi ve sahibinin güzellik anlayışına hayran kalarak ona İstanbul şehreminliğini, yani belediye başkanlığını teklif etti.\n\n'
        'Cemil Paşa burada 30 yıl yaşadı ve 1931\'de köşkü sanayici Hayri İpar\'a sattı. O zamandan sonra köşk İpar Köşkü diye anıldı. İpar ailesinin verdiği renkli davetlerle sık sık gündeme geldi.\n\n'
        'Sonra köşkün kaderi değişti. Hayri İpar\'ın ölümünden sonra mirasçıları arasında basına yansıyan davalar yaşandı ve köşk 1980\'de "Banker Kastelli" diye tanınan müteahhit Cevher Özden\'e satıldı. Özden, köşkü ailesiyle oturmak için aldığını söylemişti; ama 1986\'da belediyeden imar izni çıkarıldı. Bahçedeki nadide ağaçlar kesildi; havuzun, tenis kortunun ve ahırların bulunduğu alana apartmanlar yapıldı.\n\n'
        'Tarihî eser olduğu için köşkün kendisi yıkılmadı. Köşk ve küçülen arazisi 1997\'de Şadan Kalkavan tarafından satın alındı. Bugün köşk, küçülen bahçesiyle, eski arazisine yapılan apartmanların arasında duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cemil Topuzlu Köşkü',
        'https://tr.wikipedia.org/wiki/Cemil_Topuzlu_K%C3%B6%C5%9Fk%C3%BC',
      ),
    ],
  ),
  'osm-w710990096': UzunHikaye(
    metin:
        'Kadıköy\'ün Hasanpaşa Mahallesi\'nde, üçgen biçimli yolların arasında, ampir üslubunda bir cami duruyor: Hasan Paşa Camii, öbür adıyla Kaptan Hasan Paşa Camii.\n\n'
        'Camiyi 1899\'da, Sultan II. Abdülhamid\'in Bahriye Nazırı Bozcaadalı Hasan Hüsnü Paşa yaptırdı. Daha önce burada bulunan ve yanan Divittar Camii\'nin yerine kuruldu; yanına bir sıbyan mektebi ve bir meydan çeşmesi de yapıldı.\n\n'
        'Caminin en değerli parçası kubbesi. Kare planlı yapının kubbesi içten kubbe, dıştan kiremitli bir çatı gibi görünüyor. Bu ahşap kubbe, Osmanlı kaynaklarında "çarpuşta kubbe" diye anılan, ahşap iskeletli kubbelerin son örneklerinden biri.\n\n'
        'İçerisi kalem işi süslemelerle bezeli. Mihrap, mermer sütunlar arasında yer alıyor. Son cemaat yerinden, iki direğin taşıdığı, dışarı doğru çıkma yapan ahşap korkuluklu kadınlar mahfiline, oradan da basık ikinci bir mahfile çıkılıyor.\n\n'
        'Minaresi de dikkat çekiyor. Şerefe altındaki akantus yapraklı süslemeleri, antik Korint sütun başlıklarını hatırlatıyor; kaynağa göre son dönem Osmanlı minareleri arasında önemli bir yeri var. Minare 1961\'de yenilendi.\n\n'
        '1993\'te daha fazla cemaat alabilmesi için camiye bir bodrum kat eklendi. 2023\'te başlayan onarımda, son cemaat yerinde ve harimde özgün kalem işi süslemeler ortaya çıkarıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hasan Paşa Camii (İstanbul)',
        'https://tr.wikipedia.org/wiki/Hasan_Pa%C5%9Fa_Camii_%28%C4%B0stanbul%29',
      ),
    ],
  ),
  'osm-w552205507': UzunHikaye(
    metin:
        'Eyüp Sultan Camii meydanına çok yakın, Kalenderhane Caddesi üzerinde, 16. yüzyıldan kalma, tek kubbeli bir cami var: Saçlı Abdülkadir Efendi Camii. Ama bugün cami olarak kullanılan yapı, aslında ilk cami değil.\n\n'
        'Hikâye karışık ve ilginç. Kanuni Sultan Süleyman döneminin şeyhülislamlarından, "Şeyhî" lakaplı Saçlı Abdülkadir Efendi, 1538\'de babası Sivasî Tekkesi şeyhi Abdürrahim Efendi\'nin türbesi üzerine bir cami yaptırdı. O asıl cami, bugünkü yapının sağına bitişik olan ve şimdi üstü açık duran bölümdü. Zamanla harap olup yıkıldı. Bugün cami olarak kullanılan yapı ise 1585-1590 arasında Şeyhülislam Hoca Sadeddin Efendi tarafından bir darülkurra, yani Kuran okuma okulu olarak yaptırılmıştı. Asıl cami yıkılınca, bu yapı camiye dönüştürüldü.\n\n'
        'Caminin eski yerinde Şeyh Abdürrahim Efendi ile oğlu, yani caminin banisi Saçlı Abdülkadir Efendi\'nin kabirleri bulunuyor. Eyüp Sultan Camii tarafındaki bitişik türbede de üç kabir var.\n\n'
        'Camiyi çevreleyen hazirede, 16. ile 19. yüzyıllar arasından kalma yüzden fazla tarihî mezar var. Bunlar arasında Hoca Sadeddin Efendi\'nin mezarı da bulunuyor. Bir de edebiyatla ilgili sürpriz var: Samiha Ayverdi\'nin "İbrahim Efendi Konağı" romanının kahramanı İbrahim Efendi de burada yatıyor.\n\n'
        'Yapı fevkani, yani yüksek bir kat üzerine kurulmuş bir cami; klasik dönem mimarisinin özelliklerini kısmen yansıtıyor. Bugün hâlâ ibadete açık.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Saçlı Abdülkadir Efendi Cami',
        'https://tr.wikipedia.org/wiki/Sa%C3%A7l%C4%B1_Abd%C3%BClkadir_Efendi_Cami',
      ),
    ],
  ),
  'osm-r3325490': UzunHikaye(
    metin:
        'Maçka\'daki büyük, üç katlı Maçka Silahhanesi, bugün bir üniversite binası. Ama adı, onun asıl görevini hatırlatıyor: burası bir silah deposu olarak yapıldı.\n\n'
        'Osmanlı\'nın son döneminde orduyu yenilemek için silahları modernleştirme çabası vardı. Sultan Abdülaziz\'in emriyle, piyadenin kullanması için Amerika\'dan çok sayıda Martini-Henry tüfeği getirildi; kaynağa göre bazı kaynaklar bu sayıyı 600.000 ile 1.000.000 arasında veriyor. Maçka Silahhanesi, bu tüfekleri depolamak için 1873-1875 arasında yapıldı.\n\n'
        'Bina sonra pek çok el değiştirdi. Osmanlı\'nın son döneminde Jandarma Kumandanlığı\'na verildi. Cumhuriyet\'ten sonra sırasıyla Nakliye, Topçu, İstihkam ve Jandarma okulu olarak kullanıldı. Kaynağa göre 1956\'da Millî Eğitim Bakanlığı\'na verildi, bir süre Teknik Okul olarak çalıştıktan sonra İstanbul Teknik Üniversitesi\'ne bırakıldı; kaynağın başka bir yerinde İTÜ\'ye verilişi 1955 olarak geçiyor.\n\n'
        'Bugün İTÜ\'nün Maçka Yerleşkesi\'nin ana binası. Yerleşkede İşletme Fakültesi, Devlet Konservatuvarı ve Yabancı Diller Okulu bulunuyor. Kaynakta binanın bugünkü kullanımı iki farklı biçimde geçiyor: bir yerde Yabancı Diller Okulu, bir yerde İşletme Fakültesi olarak kullanıldığı yazıyor.\n\n'
        'Yani bir zamanlar binlerce tüfeğin saklandığı koridorlarda, bugün öğrenciler ders çalışıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Maçka Silahhanesi',
        'https://tr.wikipedia.org/wiki/Ma%C3%A7ka_Silahhanesi',
      ),
    ],
  ),
  'osm-w324022454': UzunHikaye(
    metin:
        'Beşiktaş\'ta, Yıldız Sarayı\'nın birinci avlusunda, Büyük Mabeyn Köşkü duruyor. Burası, Osmanlı\'nın son döneminde devletin en önemli konuklarının ağırlandığı yerlerden biriydi; bugün de Cumhurbaşkanlığı\'nın kabul sarayı olarak kullanılıyor.\n\n'
        'Yıldız tepesinin hikâyesi çok eskiye gidiyor. Kanuni Sultan Süleyman\'dan beri padişahlar bu araziyi av sahası olarak kullandı. Buraya ilk kasrı Sultan I. Ahmed (1603-1617) yaptırdı. 18. yüzyılın sonunda III. Selim, annesi Mihrişah Valide Sultan için bir kasır ve babası III. Mustafa adına, bugüne ulaşan dört cepheli, rokoko üslubunda bir çeşme yaptırdı. Sonraki padişahlar da tepeye çeşitli köşkler ve kasırlar ekledi; burada barok, art nouveau ve neoklasik gibi farklı üsluplarda yapılar yükseldi.\n\n'
        'Mabeyn Köşkü\'nü 1866\'da Sultan Abdülaziz, Sarkis Balyan\'a yaptırdı. Ama köşkün en parlak dönemi II. Abdülhamid zamanında geldi. Abdülhamid resmî toplantıları, bazı ziyaretleri ve davetleri burada yaptı.\n\n'
        'Köşkün konuk defteri tarih kitaplarından çıkmış gibi. Avusturya-Macaristan Veliahtı Rudolf ve eşi 1884\'te, Alman İmparatoru II. Wilhelm 1889\'da burada II. Abdülhamid tarafından ağırlandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Mabeyn Köşkü',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_Mabeyn_K%C3%B6%C5%9Fk%C3%BC',
      ),
    ],
  ),
  'osm-w41724831': UzunHikaye(
    metin:
        'Bebek\'te, iskelenin hemen yanında, Boğaz kıyısında yeşil bir park var: Bebek Parkı, 2008\'den beri resmî adıyla Türkan Sabancı Bebek Parkı.\n\n'
        'Parkın geçmişi bir saray bahçesine uzanıyor. 18. yüzyılda burası Hümayunabad Kasrı\'nın bahçesiydi. 1908\'de, İkinci Meşrutiyet\'in ilanından sonra halka açık bir park oldu. Cumhuriyet döneminde Bebek Kasrı\'nın yerine Bebek Gazinosu yapıldı. Bedrettin Dalan\'ın belediye başkanlığı döneminde bölge kamulaştırıldı ve parkın ortasına şair Fuzuli\'nin heykeli dikildi.\n\n'
        '2008\'de Sabancı Vakfı parkı yeniledi. Tasarım ve yenileme işini İtalyan mimar Ermanno Casasco ve ekibi yaptı. Park, 13 Ekim 2008\'de Türkan Sabancı Bebek Parkı adını aldı.\n\n'
        'Bugün 16.000 metrekarelik parkın 8.800 metrekaresi yeşil alan; 5.500 metrekarelik yürüme yolları, 1.000 metrekarelik bir oyun alanı ve 820 metrekarelik bir köpek gezdirme alanı var. Önünde Bebek otobüs durağı, sahil tarafında Bebek İskelesi bulunuyor.\n\n'
        'Park mahallenin buluşma yeri de. Bebekliler Derneği her yıl Haziran ayında burada Bebek Şenliği düzenliyor; yıl boyunca koşu ve yoga etkinlikleri de yapılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bebek Parkı',
        'https://tr.wikipedia.org/wiki/Bebek_Park%C4%B1',
      ),
    ],
  ),
  'osm-n11985288314': UzunHikaye(
    metin:
        'Şişli\'de, tarihî Bomonti Bira Fabrikası yerleşkesinde, Bomontiada\'da bir fotoğraf müzesi var: Ara Güler Müzesi. Burada "İstanbul\'un Gözü" ya da "İstanbul\'un Fotoğrafçısı" diye anılan foto muhabiri Ara Güler\'in (1928-2018) eserleri ve arşivi korunuyor.\n\n'
        'Müzenin hikâyesi 2016\'da, Doğuş Grubu ile Ara Güler arasındaki bir iş birliğiyle başladı. Müze 16 Ağustos 2018\'de, yani Ara Güler\'in 90. doğum gününde, "Islık Çalan Adam" sergisiyle açıldı. Ara Güler bu açılıştan yaklaşık iki ay sonra, 17 Ekim 2018\'de hayatını kaybetti. Müze aynı yıl Kültür ve Turizm Bakanlığı\'nın Bakanlık Özel Ödülü\'nü aldı. 2019\'da ikinci sergisi "Aphrodisias" açıldı.\n\n'
        'Güler\'in fotoğrafları 20. yüzyılın ikinci yarısında insanları, İstanbul\'u ve Türkiye\'yi anlatıyor. İngilizce kaynağa göre bu fotoğraflar, bu toprakların bireysel ve toplumsal hafızasını biçimlendirdi.\n\n'
        'Müzede bir arşiv ve araştırma merkezi de var. Bir arşiv ekibi, Güler\'in yüz binlerce eserini sınıflandırmak, korumak ve dijitale aktarmak için iki yıllık bir çalışma yaptı. Bu koleksiyonlar fotoğraf meraklılarına ve araştırmacılara bir portal üzerinden açık.\n\n'
        'Müze binası, fabrikanın dört tonozlu yapısının yenilenmesiyle oluşturuldu; toplam 971 metrekare. Tasarımı Pınar Gökbayrak, Ali Eray, Burçin Yıldırım ve Berin Erikçi\'den oluşan bir mimar ekibi yaptı. İçerideki taşınabilir duvarlar sayesinde salonlar, tarihî yapıya zarar vermeden istenildiği gibi düzenlenebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ara Güler Müzesi',
        'https://tr.wikipedia.org/wiki/Ara_G%C3%BCler_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Ara Güler Museum',
        'https://en.wikipedia.org/wiki/Ara_G%C3%BCler_Museum',
      ),
    ],
  ),
  'osm-w330787127': UzunHikaye(
    metin:
        'Fatih\'te, Akşemseddin Caddesi\'nin Vatan Caddesi tarafında, küçük bir mescit duruyor: Mimar Sinan\'ın kendi adına yaptırdığı Mimar Sinan Mescidi.\n\n'
        'Koca Sinan bu mescidi 1573\'te kendi hayratı olarak yaptırdı. Hayatını anlatan Tezkiretü\'l-Bünyan\'da onu alçakgönüllü bir ifadeyle "bu fakirin mescidi" diye anar.\n\n'
        'Mescit dikdörtgen planlı ve kırma çatılı. Duvarları bir sıra kesme taş, iki sıra tuğla ile örülmüş. Biri açık, biri kapalı olmak üzere yazlık ve kışlık iki bölümü var; yazlık bölüm L biçiminde bir son cemaat yeri. Harim pencereleri iki katlı. Kuzeydeki müezzin mahfilinden demir merdivenlerle kadınlar bölümüne çıkılıyor; ahşap kürsü güneydoğu duvarına bitişik.\n\n'
        'Minaresi de çok sevimli. Kürsüsüz ve pabuçsuz, küfeki taşından, 10 metre yüksekliğinde, sekizgen gövdeli, küçük kubbeli köşk tipi bir minare; her yüzünde bir pencere var.\n\n'
        'Mescit 1970\'ler civarında yıkıldı. Sonra Ali Saim Ülgen\'in çizimleri, Cornelius Gurlitt\'in 1918\'den önce çizdiği kroki ve 1973 kazıları temel alınarak yeniden yapıldı. 2011\'de onarıldı ve çevresi düzenlendi; hemen yanında bir çocuk parkı var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mimar Sinan Mescidi',
        'https://tr.wikipedia.org/wiki/Mimar_Sinan_Mescidi',
      ),
    ],
  ),
  'osm-w316903986': UzunHikaye(
    metin:
        'Aksaray Meydanı\'nda, Millet ve Vatan caddelerinin arasında, iki kalabalık yolun ortasına sıkışmış eski bir cami duruyor: Murad Paşa Camii. Trafiğin uğultusu içinde, şehrin fetihten hemen sonraki yıllarından kalma bir yapı.\n\n'
        'Camiyi Has Murad Paşa yaptırdı. Türkçe kaynak yapımı 1465-1471 olarak veriyor. İngilizce kaynağa göre cami 1465-1466\'da Murad Paşa tarafından yaptırılmaya başlandı, ama onun ölümünden sonra kardeşi Mesih Paşa tarafından tamamlandı; Mesih Paşa da buraya gömüldü.\n\n'
        'Cami, Bursa\'da olgunlaşan erken Osmanlı üslubunun İstanbul\'daki örneklerinden. Ters T planlı, zaviyeli bir yapı. Ana mekân, birbirinin aynı iki kubbeyle örtülü 2\'ye 1 oranında bir dikdörtgen; İngilizce kaynağa göre her kubbe 21 metre yüksekliğinde ve 10,5 metre çapında. Ana mekâna, Bizans kiliselerindekine benzer bir giriş bölümünden, onun önündeki revaktan geçerek ulaşılıyor.\n\n'
        'Duvarlar almaşık; iki sıra tuğla, bir sıra kesme taşla örülmüş. Cephede iki kat pencere var: üsttekiler yuvarlak ve açılmıyor, alttakiler dikdörtgen ve dışa açılıyor. Revaktaki sütunlar farklı yükseklikte ve farklı malzemeden; son cemaat yerinin önünde iki küçük mihrap bulunuyor. Giriş kapısı sade, yüksek ve mermerden.\n\n'
        'Başlangıçta bir külliye olarak yapılmıştı, ama bugüne yalnız cami ve haziresinin bir kısmı ulaştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Murad Paşa Camii (İstanbul)',
        'https://tr.wikipedia.org/wiki/Murad_Pa%C5%9Fa_Camii_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Murat Pasha Mosque, Aksaray',
        'https://en.wikipedia.org/wiki/Murat_Pasha_Mosque%2C_Aksaray',
      ),
    ],
  ),
  'osm-w329087345': UzunHikaye(
    metin:
        'Kocamustafapaşa\'da, avlusunda yüzyıllık ağaçların gölgelediği türbelerle çevrili bir cami var. Halk ona Sümbül Efendi Camii der; resmî adı Koca Mustafa Paşa Camii. Ama yapının temeli bundan çok daha eskiye, Bizans\'ın ilk yüzyıllarına uzanıyor.\n\n'
        'Burası bir zamanlar Aziz Andreas Manastırı\'ydı. Manastırın ne zaman kurulduğu bilinmiyor, ama içinde bulunan 6. yüzyıldan kalma sütun başlıkları, burada o dönemde bir ibadet yeri olduğunu gösteriyor. Bu yüzden İstanbul\'da temeli 6. yüzyıla uzanan az sayıdaki kiliseden biri sayılıyor. Manastır, ikonaların yasaklandığı ikonoklazma döneminde ağır hasar gördü. 1284 dolaylarında İmparator VIII. Mikhail\'in yeğeni Prenses Theodora Raulaina manastırı ve kiliseyi yeniden yaptırdı; ömrünün son on beş yılını burada geçirdi ve burada gömüldü.\n\n'
        '1486\'da, II. Bayezid döneminde, Sadrazam Koca Mustafa Paşa yapıyı camiye çevirdi. Caminin çevresine Halvetî tarikatına bağlı bir tekke ve medrese yapıldı. Bu tekkenin ünlü şeyhi Yusuf Sümbül Sinan Efendi, Halvetîliğin Sümbülîye kolunun kurucusuydu. 1493\'te öldü ve türbesi cami avlusunda. Caminin halk arasındaki adı ondan geliyor.\n\n'
        'Avlunun en ilginç köşesi bir efsaneye ait. Avluda, küçük yuvarlak bir yapının içinde, yıllar önce kurumuş ama hâlâ ayakta duran bir servi ağacı ve ona asılı bir zincir var. Anlatılana göre birbirine zıt şeyler iddia eden iki kişi zincirin altına gelirdi; zincir sallanır ve doğruyu söyleyene değerdi. Bu, caminin Bizans kökenli birçok halk hikâyesinden biri.\n\n'
        'Avluda ayrıca Sümbül Efendi Türbesi ile şadırvan arasında, koruma altına alınmış beş yüz yıllık bir servi ve yanında beyaz mermer sütundan bir çeşme var. Zincirin asılı olduğu o kuru serviyi bulun. Bizans\'tan kalma bir manastırın avlusunda, bir Osmanlı tekkesinin efsanesi hâlâ asılı duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sümbül Efendi Camii',
        'https://tr.wikipedia.org/wiki/S%C3%BCmb%C3%BCl_Efendi_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Koca Mustafa Pasha Mosque',
        'https://en.wikipedia.org/wiki/Koca_Mustafa_Pasha_Mosque',
      ),
    ],
  ),
  'osm-n1352425761': UzunHikaye(
    metin:
        'Haliç\'in kuzey kıyısında, bir parkın içinde, Türkiye\'nin ve çevresinin en ünlü yapıları birkaç adımda gezilebilecek kadar küçülmüş hâlde duruyor. Miniatürk, dünyanın en büyük minyatür parklarından biri.\n\n'
        'Parkın temeli 30 Haziran 2001\'de atıldı ve park 2 Mayıs 2003\'te ziyarete açıldı. Sloganı "Büyük ülkenin küçük bir modeli". Toplam alanı 60.000 metrekare; maketlerin bulunduğu alan yaklaşık 15.000 metrekare. Parkta göller ve küçük su yolları da var.\n\n'
        'Maketler 1/25 oranında küçültülmüş. Türkçe kaynaklar 137, İngilizce kaynaklar 135 maketten söz ediyor. Bunlar Hitit, Antik Yunan, Roma, Bizans, Selçuklu, Osmanlı ve Cumhuriyet dönemlerinin yapıları. Eserlerin yaklaşık 60\'ı İstanbul\'dan, 63\'ü Anadolu\'dan, 13\'ü ise bugün Türkiye sınırları dışında kalan eski Osmanlı topraklarından. Parkta bugün artık var olmayan yapılar da var: Antik çağın yedi harikasından Efes\'teki Artemis Tapınağı ve Halikarnas Mozolesi, yorumlanarak yeniden canlandırılmış.\n\n'
        'Maketler seçilirken bilinirlik, dönemini temsil etme ve maketinin yapılabilmesi ölçüt olarak alındı. Miniatürk, Türkiye\'de sesli rehber sisteminin ilk uygulandığı yer. Her maketin yanındaki bilgi kartlarından ve mobil uygulamadan eser hakkında dokuz dilde bilgi alınabiliyor. Park, İstanbul Büyükşehir Belediyesi tarafından işletiliyor ve özellikle okulların sevdiği bir gezi yeri.\n\n'
        'Maketlerin arasında dolaşırken gerçeğini gördüğünüz bir yapıyı bulun ve iki hâlini karşılaştırın. Koca bir yapının birkaç adımda dolaşılabilecek kadar küçüldüğünü görmek, gerçeğinin büyüklüğünü daha iyi anlamanızı sağlıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Miniatürk',
        'https://tr.wikipedia.org/wiki/Miniat%C3%BCrk',
      ),
      HikayeKaynagi(
        'Wikipedia: Miniatürk',
        'https://en.wikipedia.org/wiki/Miniat%C3%BCrk',
      ),
    ],
  ),
  'osm-n3386270532': UzunHikaye(
    metin:
        'Beyoğlu\'nda, Galatasaray Lisesi\'nin yanında küçük bir müze var. Galatasaray Müzesi, Türkiye\'nin ilk spor müzesi sayılıyor; ama hikâyesi bir okulla ve bir mamutla başlıyor.\n\n'
        '1868\'de Galatasaray Lisesi Tanzimat döneminde yeniden açıldığında, okulda bir doğa tarihi müzesi kuruldu. Bu müzenin en dikkat çekici eseri, Fransa İmparatoru III. Napolyon\'un hediyesi olan içi doldurulmuş bir mamuttu. Galatasaray, müze kavramıyla böyle tanıştı.\n\n'
        'Galatasaray Spor Kulübü de bir müze istedi. 1909\'da Fransızca konuşularak yapılan bir genel kurulda, "okulumuzun bir köşesinde hatıralarımızı saklayacağımız bir müze" kurmak bir amaç olarak kabul edildi. Kulübün bir numaralı kurucusu Ali Sami Yen, 1912\'de ilk Galatasaray Müzesi\'ni Kalamış\'ta açtı. Müzede o güne kadar kazanılan madalyalar ve kupaların yanında tarihî fotoğraflar, belgeler, formalar ve şiltler vardı.\n\n'
        'Müzenin hayatında heyecanlı bir an da var. Birinci Dünya Savaşı\'nın sonunda Ali Sami Yen, kulübün hatıralarına el konulacağı haberini aldı. 15 Mayıs 1919 tarihli genel kurul kararıyla müzeyi Galatasaray Lisesi\'ne taşıdı ve kurtardı. Müze daha sonra eski Galatasaray Postanesi binasına yerleşti ve 2009\'da yenilenerek açıldı.\n\n'
        'Müzenin birinci katında Galatasaray Lisesi\'nin kuruluşundan bugüne hikâyesi anlatılıyor; öğrencilerin üniformaları ve derslerde kullandıkları aletler sergileniyor. Üst katta kulübün kazandığı önemli kupalar ve efsane futbolcu Metin Oktay\'ın forması var. 2018\'de kulüp stadyumunda yeni bir müze açıldı ve kupaların çoğu oraya taşındı; ama Beyoğlu\'ndaki müzede hâlâ seçilmiş kupalar duruyor. Metin Oktay\'ın formasının önünde durun: bu müze, bir okulun köşesinde saklanan hatıralarla başladı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Galatasaray Müzesi',
        'https://tr.wikipedia.org/wiki/Galatasaray_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Galatasaray Museum',
        'https://en.wikipedia.org/wiki/Galatasaray_Museum',
      ),
    ],
  ),
  'osm-n4735960522': UzunHikaye(
    metin:
        'Büyükdere\'de, Boğaz\'ın kıyısına yakın, neoklasik cepheli bir kilise duruyor. Meryem Ana Doğuş Kilisesi, Boğaz kıyısındaki tek Latin Katolik kilisesi.\n\n'
        '19. yüzyılda Büyükdere, Ermeni, Rum ve Levanten ailelerin yaşadığı bir semtti. Pera ve Galata\'da yaşayan birçok Levanten aile yazlarını burada geçirirdi; elçiliklerin yazlık konutları da buradaydı. Yazın Büyükdere\'ye taşınan Katoliklerin bir kiliseye ihtiyacı vardı. 12 Ekim 1807\'de Katolik cemaatleri, Beyoğlu\'ndaki Aziz Antuan Kilisesi\'nin rahiplerini Büyükdere\'deki dinî işlerle görevlendirdi.\n\n'
        '1815\'te burada küçük, ahşap bir kilise yapıldı. 1817\'de kilisenin hizmet alanı Rumelihisarı\'ndan Anadolu Hisarı\'na, Belgrad Ormanı\'ndan Karadeniz kıyısındaki kasabalara kadar genişletildi. Yani bu küçük ahşap kilise, Boğaz\'ın kuzey yarısındaki bütün Katoliklerin kilisesiydi.\n\n'
        'Zamanla ahşap kilise harap oldu. Osmanlı arşivlerindeki bir belge, yerine kâgir yeni bir kilise yapılması için verilen izni kaydediyor. Yeni kilise 1866\'da tamamlandı ve 8 Ekim 1866\'da takdis edildi. Kilisenin mimarı konusunda kaynaklar farklı: İngilizce kaynaklar İsviçreli mimar Gaspare Fossati\'yi gösteriyor; Türkçe kaynaklara göre tasarım Fossati\'nin çizimlerine çok benziyor ama resmî belgelerde mimar Luigi Leone olarak geçiyor.\n\n'
        'Kilise iki katlı, bazilika planlı ve neoklasik üslupta. Sunağında ve iç duvarlarında Meryem\'in ve İncil\'in hikâyelerini anlatan büyük yağlı boya tablolar var. Kilisede Rieger Orgelbau firmasının yaptığı bir org da bulunuyor. İçerideki tablolara bakın: yazlarını Boğaz\'da geçiren İstanbullu Katolik aileler, yüz altmış yıl önce bu resimlerin karşısında dua ediyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Meryem Ana Doğuş Kilisesi',
        'https://tr.wikipedia.org/wiki/Meryem_Ana_Do%C4%9Fu%C5%9F_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Mary of Büyükdere, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Mary_of_B%C3%BCy%C3%BCkdere%2C_Istanbul',
      ),
    ],
  ),
  'osm-n12382547352': UzunHikaye(
    metin:
        'Cerrahpaşa\'da, Haseki Kadın Sokağı\'nda, modern binaların arasında sıkışmış iri bir taş kaide duruyor. Halk ona Avrat Taşı der. Bu kaide, bir zamanlar Konstantinopolis\'in en yüksek anıtlarından birinin ayağıydı: Arkadios Sütunu.\n\n'
        'Sütunun hikâyesi bir isyanla başlar. 5. yüzyılın başında, İmparator Arkadios döneminde Gotlar ayaklandı. İsyanın lideri Gainas, bir Hun hükümdarı tarafından yenildi ve kesik başı İstanbul\'a gönderildi. Arkadios bu zaferin anısına şehrin yedinci tepesindeki forumun ortasına bir zafer sütunu diktirdi. Tarihçi Theophanes\'e göre sütun 403-404\'te yapılmaya başlandı. Temmuz 421\'de, Arkadios\'un oğlu II. Theodosios döneminde, tepesine Arkadios\'un heykeli konarak bir törenle tamamlandı.\n\n'
        'Sütunun yüksekliği kaynaklarda 46 ile 50 metre arasında veriliyor; yani hem İstanbul\'daki hem de Roma\'daki benzer sütunlardan daha yüksekti. Mermer gövdesi spiral bir kabartma şeridiyle süslüydü. İçi boştu; içindeki döner merdivenle tepeye çıkılabiliyordu.\n\n'
        'Sütunun tepesindeki heykel 6. yüzyılda depremlerde zarar gördü ve 26 Ekim 740\'taki depremde düştü; bir daha yerine konmadı. Osmanlı döneminde sütun, kadın esirlerin satıldığı Avrat Pazarı\'nın ortasında kaldı ve Avrat Taşı adını aldı. 1711\'de onarılamayacak kadar hasarlı olduğu ve yıkılma tehlikesi taşıdığı için kaidesi dışında yıktırıldı.\n\n'
        'Bugün geriye sadece yaklaşık 11 metrelik bir bölüm kaldı: taban, kaide ve gövdenin en alt kısmı. Kaidenin önünde durun ve başınızı kaldırın: bin altı yüz yıl önce burada, gözünüzün göremeyeceği kadar yüksekte, bir imparatorun heykeli şehre bakıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arkadios Sütunu',
        'https://tr.wikipedia.org/wiki/Arkadios_S%C3%BCtunu',
      ),
      HikayeKaynagi(
        'Wikipedia: Column of Arcadius',
        'https://en.wikipedia.org/wiki/Column_of_Arcadius',
      ),
    ],
  ),
  'osm-w1355926686': UzunHikaye(
    metin:
        'Yeşilköy\'de, onlarca yıl uçakların kalkıp indiği bir arazi bugün parka dönüşüyor. Atatürk Havalimanı Millet Bahçesi, eski Atatürk Havalimanı\'nın arazisi üzerinde kuruluyor.\n\n'
        'Atatürk Havalimanı uzun yıllar İstanbul\'un ana uluslararası havalimanıydı. Nisan 2019\'da bütün tarifeli ticari uçuşlar yeni İstanbul Havalimanı\'na taşındı ve eski havalimanının büyük bölümü kullanılmaz hâle geldi. Arazinin parka dönüştürülmesi fikri 2018\'de gündeme gelmişti; bu proje, Türkiye genelinde eski stadyumlar ve kamu arazilerinde "millet bahçeleri" kurulmasını öngören kapsamlı bir projenin parçası oldu.\n\n'
        'Parkın ilk etabı 7 Mayıs 2023\'te düzenlenen bir törenle resmen açıldı. Türkçe kaynaklara göre tören yapıldığında inşaat henüz tamamlanmamıştı ve çalışmalar sürüyordu. Proje tamamlandığında parkın yaklaşık 2 milyon metrekarelik bir alanı kaplaması, böylece Türkiye\'nin en büyük ve dünyanın sayılı büyük şehir parklarından biri olması planlanıyor.\n\n'
        'Bu arazinin geçmişi ilginç. Bugün parkın bulunduğu Yeşilköy, Osmanlı İmparatorluğu\'nda ilk havacılık tesislerinin 1912\'de kurulduğu yerdi. Yani bu toprak, yüz yılı aşkın bir süredir uçuşun ve havacılığın toprağı.\n\n'
        'Parkta yürürken ayağınızın altını düşünün: belki de tam burada, bir zamanlar dev yolcu uçakları pistten havalanıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Atatürk Havalimanı Millet Bahçesi',
        'https://tr.wikipedia.org/wiki/Atat%C3%BCrk_Havaliman%C4%B1_Millet_Bah%C3%A7esi',
      ),
      HikayeKaynagi(
        'Wikipedia: Atatürk Airport National Garden',
        'https://en.wikipedia.org/wiki/Atat%C3%BCrk_Airport_National_Garden',
      ),
      HikayeKaynagi(
        'Wikipedia: Yeşilköy',
        'https://en.wikipedia.org/wiki/Ye%C5%9Filk%C3%B6y',
      ),
    ],
  ),
  'osm-w175519383': UzunHikaye(
    metin:
        'Haliç kıyısında, Balat ile Fener arasında, kubbeleri ve çan kulesiyle bir kilise duruyor. Uzaktan taş gibi görünür, ama yakınına gidip duvarına dokunursanız şaşırırsınız: bu kilise baştan sona demirden. Sveti Stefan Bulgar Kilisesi, halk arasında Demir Kilise diye bilinir.\n\n'
        'Kilisenin hikâyesi Bulgarların kendi kiliselerine kavuşma mücadelesiyle başlar. Osmanlı\'da Bulgar Ortodokslar uzun süre Fener Rum Patrikhanesi\'nin kiliselerinde dua ederdi. 19. yüzyılda ayrı bir Bulgar kilise yönetimi istediler. Bu yere önce devlet adamı Stefan Bogoridi\'nin bağışladığı bir ev, ahşap bir kiliseye dönüştürüldü ve 9 Ekim 1849\'da açıldı. Bu ahşap kilise, Bulgar ulusal uyanışının önemli mekânlarından biri oldu. Bulgar Eksarhlığı\'nı kuran 1870 tarihli padişah fermanı ilk olarak burada okundu.\n\n'
        'Ahşap kilisenin yerine yenisi demirden yapılmaya karar verildi. Kilisenin parçaları Viyana\'da, Avusturyalı R. Ph. Waagner şirketi tarafından 1893-1896 arasında üretildi. 500 ton ağırlığındaki parçalar gemilerle Tuna Nehri ve Karadeniz üzerinden İstanbul\'a getirildi. Çelik iskelet metal levhalarla kaplandı; bütün parçalar somun, cıvata, perçin ve kaynakla birleştirildi. Kilise bir buçuk yılda kuruldu ve 8 Eylül 1898\'de Eksarh Josef tarafından açıldı.\n\n'
        'Demir kiliseler 19. yüzyılın bir deneyiydi; İngilizler sömürgelerine taşınabilir demir kiliseler gönderdi, Eyfel Kulesi\'nin mimarı Gustave Eiffel de Filipinler\'e ve Peru\'ya demir kiliseler tasarladı. Sveti Stefan bu deneyin günümüze kalan nadir örneklerinden biri. Kilise üç kubbeli, haç planlı bir bazilika; narteksin üstünde, altı çanı Rusya\'nın Yaroslavl kentinde dökülmüş 40 metrelik bir çan kulesi yükseliyor. Yedi yıl süren restorasyondan sonra 2018\'de yeniden açıldı.\n\n'
        'Kilisenin duvarına elinizi koyun. Soğuk metal, Viyana\'dan Tuna ve Karadeniz yoluyla parça parça gelip burada birleştirilmiş bir kiliseyi anlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sveti Stefan Kilisesi',
        'https://tr.wikipedia.org/wiki/Sveti_Stefan_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Bulgarian St. Stephen Church',
        'https://en.wikipedia.org/wiki/Bulgarian_St._Stephen_Church',
      ),
    ],
  ),
  'osm-w165502587': UzunHikaye(
    metin:
        'Karaköy\'de Kemeraltı Caddesi\'nde, bir merdivenin tepesindeki terasta, eski bir kilise ve yanında bir lise var. Saint Benoît Kilisesi, İstanbul\'da hâlâ kullanılan en eski Katolik kilisesi.\n\n'
        'Kilise İstanbul\'un fethinden önce kuruldu. 12 Mayıs 1427\'de Benedikten keşişi Dom Nicolas Meynet ve Cenovalı keşişler, Galata tepesinin güneydoğu yamacında bir manastır kurdu. Cenevizliler o yıllarda Galata\'yı koruyan surları altıncı ve son kez genişletmişti; manastır yeni surların hemen içine yapıldı. İtalyanca adı Santa Maria della Cisterna, yani Sarnıçlı Meryem. 1540\'ta burayı ziyaret eden Pierre Gilles, 300 sütunlu dev bir sarnıçtan söz eder; bu sütunlar sonradan sökülüp satıldı.\n\n'
        'Kilisenin en zor anı Kanuni döneminde geldi. Kanuni, kiliseyi İspanya\'dan sürülüp Galata\'ya yerleşen Endülüslü Müslümanlar için camiye çevirmekle tehdit etti. Fransa Kralı I. François\'nın aracılığıyla keşişler kalabildi ve kilise, Fransa\'nın İstanbul büyükelçisinin kraliyet şapeli oldu. 1583\'te Cizvitler buraya geldi.\n\n'
        'Kilisede yatanlardan biri ayrıca anılmaya değer. Macarların ulusal kahramanı sayılan sürgün Prens II. Ferenc Rákóczi, 6 Temmuz 1735\'te burada, annesi Ilona Zrínyi\'nin yanına gömüldü. Mezarları İstanbul\'a gelen Macar ziyaretçilerin sık uğradığı bir yer oldu; kalıntılar 1906\'da Macaristan\'a taşındı.\n\n'
        '1783\'te Fransız Lazarist rahipleri yapıyı devraldı. 1804\'te mevcut okulu Saint-Benoît Fransız Lisesi\'ne dönüştürdüler; okul bugün de İstanbul\'un köklü özel okullarından biri. Merdivenleri çıkıp kilisenin terasında durun. Burası, İstanbul Osmanlı\'ya geçmeden yirmi altı yıl önce kurulmuş bir manastırın yeri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Saint Benoît Latin Katolik Kilisesi',
        'https://tr.wikipedia.org/wiki/Saint_Beno%C3%AEt_Latin_Katolik_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Benoit, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Benoit%2C_Istanbul',
      ),
    ],
  ),
  'osm-w261825033': UzunHikaye(
    metin:
        'Fener\'de, Haliç\'e bakan bir yamacın tepesinde, yüksek duvarların ardında küçük bir kilise saklanıyor. Kanlı Kilise ya da Moğolların Meryem Kilisesi, İstanbul\'da hiç camiye çevrilmeden, Bizans\'tan beri kesintisiz olarak Rum Ortodoks ibadetine açık kalan tek kilise.\n\n'
        'Bu tepede 7. yüzyılın başında, İmparator Maurikios\'un kızı Prenses Sopatra ve arkadaşı Eustolia bir manastır kurmuştu. Manastır, Dördüncü Haçlı Seferi\'nden sonra kurulan Latin İmparatorluğu döneminde yıkıldı. 1261\'de şehir yeniden Bizanslıların eline geçince, aynı yerde basit bir manastır yapıldı.\n\n'
        'Kilisenin asıl hikâyesi bir prensese ait. Maria Despina Palaiologina, İmparator VIII. Mikhail\'in kızıydı ve Moğol İlhanlı hükümdarı Abaka Han ile evlendirilmişti. Kocası ölünce 1281\'de İstanbul\'a döndü ve bugün gördüğümüz manastırı ve kiliseyi yaptırdı. Bu yüzden kiliseye "Muhliotissa", yani "Moğolların" Meryem\'i denir. Moğol hanının dul eşi, babasının şehrinde bir kilise kurmuştu.\n\n'
        'Kilisenin camiye çevrilmemesinin de bir hikâyesi var. Fetihten sonra Fatih Sultan Mehmed kiliseyi, Fatih Camii\'nin mimarı Atik Sinan\'ın annesine bağışladı. II. Bayezid de kiliseyi Atik Sinan\'ın yeğenine verdi. Bu fermanlar sayesinde kilise Rum cemaatinin elinde kaldı; 17. yüzyılın sonunda Sadrazam Köprülü\'nün camiye çevirme girişimi de, kaynaklara göre Dimitrie Kantemir\'in araya girmesiyle önlendi.\n\n'
        'Kilise Fener\'de çıkan yangınlarda 1633, 1640 ve 1729\'da hasar gördü ve onarıldı; 1892\'de küçük bir çan kulesi eklendi. 1955 olaylarında da zarar gördü, sonra onarıldı. Genellikle halka açık değil. Duvarın önünden geçerken düşünün: bu duvarların ardında, yedi yüz yılı aşkın süredir aynı dua okunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kanlı Kilise',
        'https://tr.wikipedia.org/wiki/Kanl%C4%B1_Kilise',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saint Mary of the Mongols',
        'https://en.wikipedia.org/wiki/Church_of_Saint_Mary_of_the_Mongols',
      ),
    ],
  ),
  'osm-w1033475871': UzunHikaye(
    metin:
        'Sultangazi\'de, Cebeci köyü yakınlarında, Alibey Deresi vadisinin üzerinde iki katlı dev bir su kemeri yükseliyor: Mağlova Kemeri, öbür adıyla Muallakkemer. Kaynağa göre dünya su mimarisinin başyapıtlarından biri sayılıyor.\n\n'
        'Kemeri, Kanuni Sultan Süleyman\'ın emriyle Mimar Sinan 1555-1562 yılları arasında yaptı. 1563\'te bir sel kemere zarar verdi, ama aynı yıl onarılıp eski hâline getirildi. Ve bugün hâlâ İstanbul\'a su taşıyor.\n\n'
        'Ölçüleri etkileyici: 35 metre yüksekliğinde ve 257 metre uzunluğunda. Alt katında 8 büyük, üst katında 8 küçük göz var. Alt kattaki gözlerden dördü ötekilerden daha büyük, her biri 18,4 metre genişliğinde; üst kattaki ortadaki dört göz ise 13,4 metre genişliğinde.\n\n'
        'Bu kemerin bir de hüzünlü yanı var. Alibeyköy Barajı\'nın göl suyu bugün yapının dörtte birini kaplıyor; kemer ancak baraj suları çekildiğinde tam olarak görülebiliyor. Tarihçi Semavi Eyice bu konuda sert konuşmuştu: "Dini mimaride Süleymaniye ve Selimiye camileri neyse, sivil mimaride de Mağlova kemeri o derece önemli bir eserdir. Benim nazarımda onu baraj gölü içinde bırakmak Türk sanat tarihi açısından yapılmış en büyük cinayettir."\n\n'
        'Kemerin değeri başka biçimlerde de tanındı: 2005\'te 20 lira değerinde, 1.250 adet Mağlova Kemeri hatıra parası basıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mağlova Kemeri',
        'https://tr.wikipedia.org/wiki/Ma%C4%9Flova_Kemeri',
      ),
      HikayeKaynagi(
        'Wikipedia: Mağlova Aqueduct',
        'https://en.wikipedia.org/wiki/Ma%C4%9Flova_Aqueduct',
      ),
    ],
  ),
  'osm-w697224044': UzunHikaye(
    metin:
        'Nişantaşı\'nın kalabalık sokaklarında, büyük beyaz sütunlu ön cephesiyle hemen fark edilen bir cami var: Teşvikiye Camii. İngilizce kaynağa göre semtin bir tür simgesi hâline gelmiş.\n\n'
        'Caminin hikâyesi bir avcı padişahla başlıyor. 18. yüzyılın sonuna kadar burası ıssız, ormanlık bir araziydi. Sultan III. Selim 1790-1791\'de avlanmak ya da atış talimi yapmak için buraya geldi ve ilk nişan taşını dikti. Kendisi ve yanındakiler için bir mescide ihtiyaç duyuldu ve 1794-1795\'te burada bir mescit yapıldı.\n\n'
        'Bugünkü yapı ise 1854\'te Sultan Abdülmecid döneminde tamamlandı. İngilizce kaynağa göre mimarı Balyan ailesinden Krikor Balyan. Cami, Ortaköy Camii ve Dolmabahçe Sarayı gibi Avrupa\'dan gelen üsluplarla yapılan yapıların yükseldiği bir dönemin ürünü; neobarok üslupta. Ona bugünkü kendine özgü görünüşünü veren dev beyaz sütunlu ön cephe ise 19. yüzyılın sonlarındaki bir onarımda eklendi.\n\n'
        'Cami, ünlü kişilerin cenaze törenlerinin sık sık başladığı yer olarak da bilinir. Romancı Orhan Pamuk da anılarından birinde bu camiden söz eder.\n\n'
        '2018\'de onarım için kapanan cami, Nisan 2021\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Teşvikiye Camii',
        'https://tr.wikipedia.org/wiki/Te%C5%9Fvikiye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Teşvikiye Mosque',
        'https://en.wikipedia.org/wiki/Te%C5%9Fvikiye_Mosque',
      ),
    ],
  ),
  'osm-w331401901': UzunHikaye(
    metin:
        'Fatih\'teki İsmailağa Camii\'ni 1723\'te Osmanlı Şeyhülislamı Ebu İshak İsmail Efendi yaptırdı. Kaynağa göre cami Kâbe ölçülerinde yapıldı. Çevresindeki darülhadis ile medreseyi ise oğlu, yine şeyhülislam olan Ebuishakzade Mehmed Esad Efendi yaptırdı.\n\n'
        'Caminin hikâyesi iniş ve çıkışlarla dolu. 1894\'teki büyük İstanbul depreminde cami büyük hasar gördü ve minaresi yıkıldı. Cumhuriyet döneminde medreseler kapatılınca, 200 yıllık bir medreseye sahip olan cami uzun yıllar bakımsız kaldı; kaynağa göre atların bağlandığı terk edilmiş bir yapıya döndü.\n\n'
        'Cami 1952\'de onarıldı. Bu onarımda ilginç bir para kaynağı da kullanıldı: II. Abdülhamid\'in Ali Haydar Efendi\'ye hediye ettiği altınlar. 1954\'te Mahmut Ustaosmanoğlu caminin imamı oldu ve bu görevi 1997\'ye kadar sürdürdü. Bugün cami, İsmailağa Cemaati\'nin merkezi olarak biliniyor.\n\n'
        'Caminin haziresi bir aile mezarlığı gibi. Burada yaptıran Ebu İshak İsmail Efendi\'nin yanında oğulları Ebuishakzade İshak Efendi, Ebuishakzade Mehmed Esad Efendi, Şeyh Mehmed, Lütfullah ve Mesud ile ailenin başka üyeleri yatıyor. Yani burası, Osmanlı\'da birden fazla şeyhülislam yetiştiren bir ailenin izlerini taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İsmailağa Camii',
        'https://tr.wikipedia.org/wiki/%C4%B0smaila%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-n4977947521': UzunHikaye(
    metin:
        'Saraçhane\'de, İstanbul Büyükşehir Belediyesi binasının yakınında eski kalıntılar görülebiliyor. Bunlar, bir zamanlar şehrin en görkemli kiliselerinden biri olan Hagios Polieuktos Kilisesi\'nden kalanlar.\n\n'
        'Kilise, Hristiyan olduğu için öldürülen Romalı asker Polieuktos\'un anısına 524-527 yılları arasında yapıldı. Ayasofya\'dan önce, şehrin en büyük bazilikalarından biriydi. Bugünkü Saraçhane\'ye denk gelen bölgede, Tauri Forumu ile Konstantinos Martirionu arasında, 2.500 metrekarelik bir alanda duruyordu. Kaynağa göre eski Anikia Iuliana sarayının kilisesiydi.\n\n'
        'Kilise süslemeleriyle ünlüydü. Sütun başlıkları geç Roma sanatının en önemli örnekleri arasında sayılıyor. Ama bu güzellik, kilisenin başına da iş açtı.\n\n'
        'Kilise 12. yüzyılda terk edildi ve mimari süslemeleri Haçlılardan önce ve Haçlılar tarafından yağmalandı. Bu parçaların bir kısmı bugün çok uzakta: Venedik\'teki San Marco Kilisesi\'ndeki bazı parçalar ve Piazzetta\'daki süslü payandalar bu kiliseden götürüldü. Yani Venedik\'e gidenler, farkında olmadan İstanbul\'dan götürülmüş taşlara bakıyor.\n\n'
        'Kilise yüzyıllarca toprağın altında unutuldu. Kalıntıları ancak 1960\'larda, bir yeraltı geçidi yapılırken ortaya çıktı. İstanbul Büyükşehir Belediyesi kalıntıları en son Ağustos 2020\'de temizledi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ayios Polieuktos Kilisesi',
        'https://tr.wikipedia.org/wiki/Ayios_Polieuktos_Kilisesi',
      ),
    ],
  ),
  'osm-w264998558': UzunHikaye(
    metin:
        'Cağaloğlu\'ndaki Cezeri Kasım Paşa Camii, birkaç kez yok olup yeniden doğmuş bir yapı. Adı da bir soyağacı anlatıyor: camiyi yaptıran Kasım Paşa, kıraat âlimi Cezerî\'nin torunu olduğu için "Cezeri" lakabıyla anıldı. Paşanın aynı adı taşıyan bir camisi daha Eyüpsultan\'da bulunuyor.\n\n'
        'Cami 1860\'ta yandı ve Sultan Abdülaziz onu yeniden yaptırdı. Ama 1957\'de İstanbul Belediyesi tarafından yıktırıldı ve arsası uzun süre otopark olarak kullanıldı. Türkiye Diyanet Vakfı camiyi yeniden yaptırdı; cami, Ramazan ayının son günü olan 29 Nisan 1989\'da yeniden ibadete açıldı.\n\n'
        'Bugünkü yapının alt katında Türkiye Diyanet Vakfı Yayınevi var; cam vitrinli bu yayınevi, caminin sokak katını bir kitapçıya dönüştürüyor. Dış kapıdan yüksek merdivenlerle mihraplı son cemaat yerine çıkılıyor. Yaklaşık 200 metrekarelik ana bölümde mihrap ve yan duvarlar tarihî çinilerle kaplı. Üst kattaki kadınlar bölümü kubbeli; kubbe ve çevresi hat yazılarıyla süslü. Ortada büyük bir avize, yanlarda daha küçükleri asılı. Meydandan bakınca, yan yana sıralanmış on pencere görülüyor. Minare, kıbleye göre sağ köşede.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cezeri Kasım Paşa Camii (Fatih)',
        'https://tr.wikipedia.org/wiki/Cezeri_Kas%C4%B1m_Pa%C5%9Fa_Camii_%28Fatih%29',
      ),
    ],
  ),
  'osm-w236642397': UzunHikaye(
    metin:
        'Kadıköy\'de, Boğa Heykeli\'nin bulunduğu Altıyol Meydanı\'nda bir Ermeni Katolik kilisesi var: Surp Levon Kilisesi. Kaynağa göre Türkiye\'de padişah fermanıyla yapılmış son kilise.\n\n'
        'Hikâyesi küçük bir ahşap şapelle başlıyor. Şapel 1890\'da yapıldı, ama zamanla yetersiz kaldı. 14 Mayıs 1905 tarihli fermanla şapel yıkıldı ve yerine bir kilise yapılmasına izin verildi. 1908\'de Başrahip Andon İskenderyan ve yüz kadar kişinin katıldığı bir törenle temel kazıldı. Kâgir kilise 1911\'de tamamlandı ve ibadete açıldı.\n\n'
        'Kilise adını, 440-461 yılları arasında papalık yapan I. Leo\'dan, Ermenice adıyla Surp Levon\'dan alıyor. Apsisteki ana sunakta, İtalyan ressam Giovanni Cingolani\'nin 1890\'da yaptığı bir Surp Levon tablosu duruyor.\n\n'
        'Kilisenin planı Roma bazilikalarını örnek alıyor. Çan kulesinde farklı boyutlarda dört çan var: üçü Venedik\'ten getirildi, dördüncüsü eski kiliseden kaldı. Çan kulesinin tepesinde, kaynağa göre kutsal bilgeliğin simgesi sayılan bir horoz figürü duruyor.\n\n'
        'Kilisenin bir başka özelliği sesi. Akustiği çok iyi olduğu için konserler için de kullanılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Levon Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Levon_Kilisesi',
      ),
    ],
  ),
  'osm-w330502465': UzunHikaye(
    metin:
        'Fatih\'in Binbirdirek Mahallesi\'nde, Peykhane Caddesi ile Klodfarer Caddesi\'nin oluşturduğu üçgen alanda, sekizgen planlı küçük bir cami duruyor: Fuad Paşa Camii. Avlusunda da onu yaptıran devlet adamı Keçecizade Fuad Paşa\'nın türbesi bulunuyor.\n\n'
        'Bu yerde daha önce de bir cami vardı. 15. yüzyılda, Sultan I. Mehmed\'in şatırlarından Uzun Şücaeddin bir mescit yaptırmıştı. Bugünkü caminin yapım tarihi ise ilginç bir ipucuyla belirleniyor. Keçecizade Fuad Paşa\'nın 1869\'daki cenaze törenini gösteren bir gravürün arka planında harap bir cami görülüyor ve bu yapı Uzun Şücaeddin Mescidi olarak tanımlanıyor. Buradan yola çıkılarak caminin 1869\'dan sonra yapıldığı düşünülüyor; kaynak, yapımın Fuad Paşa\'nın ölümünden önce mi sonra mı gerçekleştiğini kesin olarak vermiyor.\n\n'
        'Kâgir yapıyı 8,40 metre çapında bir kubbe örtüyor. Son cemaat yeri içeri alınınca, sekizgenin iki kenarını içine alan bir giriş bölümü oluşturuldu. Son cemaat yerine bitişik, kesme taştan, tek şerefeli minarenin gövdesinin ortasında yıldız motifli bir kuşak dolanıyor. Altı yıl boyunca yıkık duran minarenin petek ve külah kısımları 1971\'de onarıldı.\n\n'
        'Caminin içi yaklaşık 100 metrekare. Üst mahfili üç balkon biçiminde; mihrabı, minberi ve kürsüsü mermerden.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fuad Paşa Camii',
        'https://tr.wikipedia.org/wiki/Fuad_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1178159427': UzunHikaye(
    metin:
        'Mersin\'in yaklaşık 15 kilometre doğusunda, ovanın ortasında bir kale kalıntısı duruyor: Yaka Kalesi. Asıl adı Güdübeş Kalesi, ama halk ona doğusundaki eski Yaka köyünden dolayı Yaka diyor. Mersin\'i Tarsus\'a bağlayan D.400 kara yolundan ayrılan kısa bir yolla ulaşılıyor.\n\n'
        'Bu kalenin hikâyesi bir gizemle dolu. Hakkında bilinen tek şey, Haçlı seferleri sırasında, 12. ya da 13. yüzyılda Haçlılar tarafından yapıldığı. Geçmişine dair başka hiçbir şey bilinmiyor.\n\n'
        'Haçlılara ait olduğu düşüncesi de mimarisinden geliyor. Kalenin üç gözetleme kulesi birbirinden farklı: güneydoğudaki kare, doğudaki yuvarlak, kuzeydoğudaki çokgen planlı. Kaynağa göre bu tür bir mimari, bölgedeki Roma, Bizans ya da Ermeni yapılarında görülmüyor. İngilizce kaynak, kıyının bu bölümünün 12. yüzyılın sonu ile 13. yüzyılda Hospitalier şövalyelerinin elinde olduğunu da hatırlatıyor.\n\n'
        'Zemin incelemeleri kalenin kare planlı olduğunu gösteriyor. Ama duvarlar büyük ölçüde yıkılmış. Hangi duvarların kısmen ayakta kaldığı konusunda kaynaklar ayrışıyor: Türkçe kaynak doğu ve kuzey, İngilizce kaynak kuzey ve batı duvarlarından söz ediyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yaka Kalesi',
        'https://tr.wikipedia.org/wiki/Yaka_Kalesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Yaka Castle',
        'https://en.wikipedia.org/wiki/Yaka_Castle',
      ),
    ],
  ),
  'osm-w697211997': UzunHikaye(
    metin:
        'Nişantaşı\'nda, Valikonağı Caddesi ile Süleyman Nazif Sokağı\'nın köşesinde, bir mimarın kendisi için tasarladığı bir ev duruyor: Vedat Tek Evi. Tanınmış Türk mimarı Vedat Tek bu evi 1913-1914\'te kendisi ve ailesi için yaptı.\n\n'
        'Ev, köşeli ve dar bir şehir parselinin üzerine ustalıkla yerleştirilmiş. Eğimli arazi yüzünden üç katlı evin zemin seviyesinde dördüncü bir kat oluşmuş. Kaynağa göre ev ulusal mimarinin izlerini taşıyor, ama Vedat Tek\'in öbür eserlerinden bambaşka bir kompozisyona sahip. Yine de mimar, sevdiği çinilerden vazgeçmemiş: pencerelerin üstlerinde turkuaz çiniler var. İslam geometrisini izleyen kemerler ve klasik Osmanlı evlerine özgü çıkmalar, evin başlıca tasarım öğeleri.\n\n'
        'Vedat Tek 1928\'de bu eve yerleşti ve 1942\'de burada hayatını kaybetti. Sonra kızı Selime Hanım ve eşi Yekta Işıtan, binayı "Yekta" adlı bir restoran olarak işletti. İngilizce kaynağa göre zemin kat bugün de restoran olarak kullanılıyor.\n\n'
        'Evin karşısında Askerî Müze ve Cemal Reşit Rey Konser Salonu bulunuyor. Bir zamanlar karşısında, yine Vedat Tek\'in 1939\'da tasarladığı art deco Yayla Apartmanı da vardı; ama o bina 1989\'da yıkıldı. En yakın metro durağı, yaklaşık 500 metre kuzeydeki Osmanbey.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Vedat Tek Evi',
        'https://tr.wikipedia.org/wiki/Vedat_Tek_Evi',
      ),
      HikayeKaynagi(
        'Wikipedia: Vedat Tek House',
        'https://en.wikipedia.org/wiki/Vedat_Tek_House',
      ),
    ],
  ),
  'osm-w177436492': UzunHikaye(
    metin:
        'Kadıköy\'ün Selamiçeşme semtinde, Göztepe Mahallesi sınırlarında büyük bir şehir parkı var: Özgürlük Parkı. Kadıköy Belediyesi parkı 2005\'te açtı ve kaynağa göre bölge halkı için önemli bir nefes alma yeri oldu.\n\n'
        'Park daha çok etkinlikleriyle tanınıyor. Bir bölümü, özellikle bahar ve yaz aylarında yoğun kullanılan etkinlik alanlarına ve konserlere ayrılmış. Burada tiyatro gösterileri ve açık hava sinema geceleri yapılıyor; park pek çok festivale ev sahipliği yapıyor. Bir de amfitiyatrosu var.\n\n'
        'Parkta çok sayıda ağaç türü bulunuyor; palmiyeler ve geniş çimenlik alanlar özellikle dikkat çekiyor. Parkın çevresini koşu ve yürüyüş için geniş bir parkur dolanıyor. Futbol ve basketbol sahaları, tenis kortu, çocuk oyun alanları, yetişkinler için spor aletleri, bisiklet yolu, süs havuzları, hayvan gezdirme alanları, piknik alanı ve bir kafeterya da var. Parka yerleştirilmiş heykeller, yürüyüşe küçük sanat durakları ekliyor.\n\n'
        'Parkın bir de tartışmalı komşusu oldu: hemen yanındaki Meteoroloji Bölge Müdürlüğü arazisine üç kuleden oluşan bir rezidans yapılması kamuoyunda tartışmalara yol açtı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Özgürlük Parkı',
        'https://tr.wikipedia.org/wiki/%C3%96zg%C3%BCrl%C3%BCk_Park%C4%B1',
      ),
    ],
  ),
  'osm-w734552094': UzunHikaye(
    metin:
        'Üsküdar\'ın Sultantepe Mahallesi\'nde, apartmanların arasına sıkışmış küçük bir cami var: Hacı Hesna Hatun Camii. Bir saray dadısının adını yaşatıyor.\n\n'
        'Hacı Hesna Hatun, Mihrimah Sultan\'ın dadısıydı. Camiyi onun adına eşi Arslan Ağa yaptırdı. Yapımına 1584\'te başlandı ve bir yıl sonra, 1585\'te ibadete açıldı. Önce yalnız bir cami olarak yapıldı; haziresi sonradan eklendi. Hacı Hesna Hatun da mihrabın önünde gömülü.\n\n'
        'Cami 1900\'de bir yangın geçirdi ve II. Abdülhamid tarafından yeniden yaptırıldı. Zamanla harap olunca 1957\'de Hatice Hanım adında bir hayırsever onu onarttı. 1982\'de yeniden onarıldı, 2010\'da da kapsamlı bir onarımdan geçti.\n\n'
        'Mahallenin adı 2008\'deki düzenlemeye kadar Hacı Hesna Hatun Mahallesi\'ydi; yani bir dadının adı, yüzyıllar boyunca bir mahallenin adı olarak yaşadı. Cami, Müderris Abdülbaki Efendi Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hacı Hesna Hatun Camii',
        'https://tr.wikipedia.org/wiki/Hac%C4%B1_Hesna_Hatun_Camii',
      ),
    ],
  ),
  'osm-w106620854': UzunHikaye(
    metin:
        'Beyoğlu\'nun Küçük Piyale Mahallesi\'nde, iki minareli, tek kubbeli, süslü bir cami duruyor: Kasım Paşa Camii, öbür adıyla Güzelce Kasım Paşa Camii. Yaptıranı denizcilik tarihine bağlı bir isim.\n\n'
        'Güzelce Kasım Paşa, Kanuni Sultan Süleyman döneminde Osmanlı donanmasının Gelibolu\'dan Haliç\'e taşınması görevini üstlenen kişiydi. Camiyi 1533-1534\'te Mimar Sinan\'a yaptırdı. Ahşaptan yapılan bu ilk cami 1722\'de tamamen yandı. Feyzullah Efendi onu yeniden yaptırdı. Ama 19. yüzyılda cami bir kez daha yandı ve son kez, tek kubbeli ve iki minareli olarak yeniden yapıldı.\n\n'
        'Kaynakta bu son yapımla ilgili bir çelişki var: bir yerde caminin son hâlini Abdülaziz döneminde aldığı, bir yerde ise bugünkü yapının 1891\'de yapıldığı yazıyor. Kaynağa göre dönemin üslubuna uygun olarak yoğun süslemelere sahip.\n\n'
        'Caminin çevresi küçük bir külliye gibi. Avluda 1737 tarihli Feyzullah Efendi Çeşmesi ve 1870 tarihli bir şadırvan var. Kıble tarafında bir muvakkithane ile bir sebil bulunuyor. Avlunun dışında ise Büyük Hamam yer alıyor; kadınlar ve erkekler bölümü olan, klasik hamam mimarisini taşıyan bu hamam hâlâ çalışıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kasım Paşa Camii',
        'https://tr.wikipedia.org/wiki/Kas%C4%B1m_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w530509386': UzunHikaye(
    metin:
        'Hocapaşa Mahallesi\'ndeki Karaki Hüseyin Çelebi Camii, öbür adıyla Salkım Söğüt Camii, bugünkü hâliyle 1871 yapımı. Ama anlatılan hikâyesi, İstanbul\'un fethinden yarım asır öncesine gidiyor.\n\n'
        'Rivayete göre Yıldırım Bayezid, İstanbul kuşatmasını kaldırırken şehirde iki mescit yapılmasını şart koştu. Burada daha önce duran tarihî mescidin bu iki mescitten biri olduğu düşünülüyor. Adının da, mescidin idaresi için İstanbul\'da kalan, Karaki doğumlu, kadılık yapmış Hüseyin Çelebi\'den geldiği sanılıyor. Yani bu küçük caminin kökü, şehir henüz Bizans\'ın elindeyken yapılmış bir mescide uzanıyor olabilir.\n\n'
        'Adının yazılışı da bir bilmece. Kaynaklarda "Karaki", "Karaköy", "Karakadı" ve hatta "Kara Kedi" gibi çok farklı biçimlerde geçiyor. Ekrem Hakkı Ayverdi\'ye göre asıl adı "Kara Kadı" olmalı.\n\n'
        'Tarihî yapı Hocapaşa yangınında büyük hasar gördü ve 1871\'de yıkıldı; yerine Devai Nazırı Mümtaz Ebubekir bugünkü camiyi yaptırdı. 1938\'de tramvay yolu geçirilirken, caddeye taşan minare içeri alındı. Kesme taş duvarlı yapının dış kaplaması 1960\'larda yapıldı; çürüyen tavanı da betonla yenilendi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Karaki Hüseyin Çelebi Camii',
        'https://tr.wikipedia.org/wiki/Karaki_H%C3%BCseyin_%C3%87elebi_Camii',
      ),
    ],
  ),
  'osm-w334023718': UzunHikaye(
    metin:
        'Üsküdar\'ın Ahmediye Mahallesi\'nde, bir köşe başında, Ahmediye Camii duruyor. Halk arasında Kefçe Dede Camii diye de anılıyor ve bu ikinci ad, onun yerinde daha önce ne olduğunu anlatıyor.\n\n'
        'Kapısının üstündeki manzum kitabeye göre burada önce Kefçe Hoca ya da Kefçe Dede diye bilinen birine ait bir mescit vardı. Mescit harap olunca, yerine İbnü\'l-Emin Ahmed Ağa bugünkü camiyi yaptırdı. Yapımına 1721\'de başlandı ve bir yıl sonra, 1722\'de ibadete açıldı. Mahallenin adı da 2008\'e kadar Kefçe Dede Mahallesi\'ydi.\n\n'
        'Cami önce yalnız başına yapıldı, sonra etrafında bütün bir külliye büyüdü: hazire, imaret, muvakkithane, çeşme, sıbyan mektebi, medrese, kütüphane ve sebil. Yani bir hayırseverin yaptırdığı cami, zamanla mahallenin eğitim, su ve yardım merkezine dönüştü.\n\n'
        'Zamanla harap olan cami 1861 ve 1885\'te onarıldı. Yaptıran İbnü\'l-Emin Ahmed Ağa haziresinde yatıyor. Cami, Malatyalı İsmail Ağa Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahmediye Camii (Üsküdar)',
        'https://tr.wikipedia.org/wiki/Ahmediye_Camii_%28%C3%9Csk%C3%BCdar%29',
      ),
    ],
  ),
  'osm-w330902933': UzunHikaye(
    metin:
        'Eminönü\'nde, Yalıköşkü Caddesi\'nde, alışılmadık görünüşlü bir cami var: Hidayet Camii. Adı "doğru yol" anlamına geliyor ve bu ad bilerek seçildi.\n\n'
        'Caminin yapıldığı yer, Eminönü ile Sirkeci arasındaki Bahçekapı\'ydı. İngilizce kaynağa göre burası cinayetleri, fuhşu ve kötü yaşam koşullarıyla bilinen bir semtti. Halk ona "Melek Girmez Sokağı" diyordu. Türkçe kaynağa göre bölge yeniçerilerin denetimindeydi. İngilizce kaynak, 1812\'deki veba salgınından sonra II. Mahmud\'un Bahçekapı da dahil birçok semti yıktırdığını yazıyor. Semtin kötü şöhretini unutturmak için de buraya yapılan camiye "Hidayet" adı verildi.\n\n'
        'İlk cami ahşaptı ve 1813-1814\'te yapıldı; kaynaklar yılı farklı veriyor. 1887\'de II. Abdülhamid camiyi mimar Alexandre Vallaury\'ye yeniden yaptırdı. Avlu kapısındaki kitabe bu yenilemeden söz ediyor; kapının kendisi de geniş saçaklı, Batı süsleme tarzında.\n\n'
        'İki katlı cami, karışık üslubu yüzünden belirli bir tarza bağlanamayan oryantalist bir deneme olarak tanımlanıyor. Doğu ve batı cephelerinde sivri kemerli iki büyük pencere, kubbesinde 21 pencere var. Merdivenle çıkılan üst katta son cemaat yeri ve kubbeli bir harim bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hidayet Camii',
        'https://tr.wikipedia.org/wiki/Hidayet_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Hidayet Mosque',
        'https://en.wikipedia.org/wiki/Hidayet_Mosque',
      ),
    ],
  ),
  'osm-w330906436': UzunHikaye(
    metin:
        'Fatih\'in Mevlanakapı Mahallesi\'ndeki Arakiyeci Mehmed Ağa Camii, Takkeci Mehmed Ağa Camii ve Yeni Çeşme Camii adlarıyla da anılıyor.\n\n'
        'Arakiyeci Mehmed Ağa burayı 1520\'de ahşap bir mescit olarak yaptırdı. Daha sonra Sadrazam Maktul İbrahim Paşa\'nın mühürdarı Reis Abdullah Efendi mescide bir minber koydurdu ve böylece mescit camiye dönüştü. Arakiyeci Mehmed Ağa da mihrabın önüne gömüldü.\n\n'
        'Cami uzun yıllar bakımsız kaldı ve 1951-1958 arasında betonarme olarak yenilendi. 1958\'de eklenen mozaikli minare caminin sağında; tek şerefeli, külahı kurşun kaplı ve girişi içeriden.\n\n'
        'Caminin içi 113, mezarlığı ve bahçesi 180 metrekare. On bir penceresi sahabe adlarıyla süslü. Bütün duvarlar pencerelerin üst hizasına kadar çiniyle kaplı; düz tavan beyaz. Minber ve kürsü ahşap, mihrap alçıdan.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arakiyeci Mehmed Ağa Camii',
        'https://tr.wikipedia.org/wiki/Arakiyeci_Mehmed_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w315747282': UzunHikaye(
    metin:
        'Fatih\'te, Çapa\'ya çıkan Başvekil Caddesi ile Mevlanakapı ve Ahmet Vefik Paşa caddelerinin kavşağında, bir semte adını vermiş bir Mimar Sinan camisi duruyor: Has Odabaşı Behruz Ağa Camii, kısaca Odabaşı Camii. Çevresindeki semt de Odabaşı diye anılıyor.\n\n'
        'Camiyi 1562\'de Kanuni Sultan Süleyman\'ın odabaşısı Behruz Ağa yaptırdı. Yanında bir sıbyan mektebi, bir çeşme ve bugüne ulaşmayan bir hamam da vardı. Behruz Ağa\'nın yaptırdığı bir başka eser, İshak Ağa Çeşmesi diye biliniyor.\n\n'
        'Cami 1782\'de yandı. 1836\'da II. Mahmud onu onarttı. Bugünkü hâlini 1983\'teki bir onarımdan sonra aldı.\n\n'
        'Mevlanakapı Caddesi\'ndeki ana kapıdan avluya girince solda Has Odabaşı Behruz Ağa\'nın mezarı, sağda şadırvan ve imam odaları var. İkinci avlu kapısı kıble yönündeki caddeye açılıyor.\n\n'
        'Cami ahşap, tek minareli, kırma çatılı ve dikdörtgen planlı. Tahta kapıdan girince sağlı sollu yüksek bir platform görülüyor; son cemaat yeri caminin içinde. İkinci kapıdan da asıl ibadet alanına geçiliyor. Yani dışarıdan sade görünen bu yapı, Sinan\'ın küçük mahalle camilerinden birinin izini yaşatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Odabaşı Camii',
        'https://tr.wikipedia.org/wiki/Odaba%C5%9F%C4%B1_Camii',
      ),
    ],
  ),
  'osm-w48733129': UzunHikaye(
    metin:
        'Maslak\'ta, Büyükdere Caddesi üzerinde, İstinye ve Tarabya yollarının kesiştiği yerde, 170 hektarlık bir korunun içinde bir saray yapıları topluluğu var: Maslak Kasrı. Kasır, adını bulunduğu semtten alıyor.\n\n'
        'Arazideki ilk yapılar II. Mahmud döneminde başladı, ama kasırların bugünkü hâlinin büyük kısmını Sultan Abdülaziz 1860\'larda yaptırdı.\n\n'
        'Burası en çok II. Abdülhamid\'in hikâyesiyle bağlı. Abdülhamid şehzadeliğinde bu yeri kullandı; Türkçe kaynağa göre şehzadelik yıllarını ailesiyle burada geçirdi, İngilizce kaynağa göre burayı bir av köşkü olarak kullandı. Çevredeki arazileri de satın alarak burayı bir çiftliğe dönüştürdü. Ve 1876\'da, V. Murad\'ın tahttan indirildiğini ve kendisinin yeni padişah olduğunu burada öğrendi. Yani Abdülhamid\'in uzun saltanatı, bu kasırda gelen bir haberle başladı. Padişahlığı döneminde çiftlik "Maslak Çiflikât-ı Hümâyûnu" diye anıldı.\n\n'
        'Kasır beş bölümden oluşuyor: Kasr-ı Hümayun, Mabeyn-i Hümayun, Paşa Dairesi, Çadır Köşk ve Limonluk. Geleneksel Türk evi plan tipine göre yapılmış.\n\n'
        'Cumhuriyet döneminde burası 1937-1982 arasında askerî prevantoryum olarak kullanıldı. 1984\'teki onarımdan sonra Millî Saraylar\'a bağlı bir müze olarak ziyarete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Maslak Kasrı',
        'https://tr.wikipedia.org/wiki/Maslak_Kasr%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Maslak Pavilion',
        'https://en.wikipedia.org/wiki/Maslak_Pavilion',
      ),
    ],
  ),
  'osm-w1156290681': UzunHikaye(
    metin:
        'Üsküdar\'ın Mimar Sinan Mahallesi\'nde, bir meydanın kenarında küçük bir mescit-tekke duruyor: Balaban Tekkesi Mescidi. İsfendiyar Tekkesi Mescidi ve Yağcızade Tekkesi adlarıyla da biliniyor.\n\n'
        'Mescidi, İsfendiyar namıyla ünlü Balaban Ahmed Baba yaptırdı. Yapımına 1634\'te başlandı ve bir yıl sonra, 1635\'te ibadete açıldı. Balaban Ahmed Baba bundan iki yıl sonra, 1637\'de öldü ve yaptırdığı mescidin haziresine gömüldü.\n\n'
        'Yapı hem mescit hem tekke olarak tasarlandı; haziresi sonradan eklendi. Kaynağa göre tekke, tarihte bir Cerrahî tekkesi olarak kullanıldı.\n\n'
        'Mescit zamanla harap oldu. 1909\'da Şeyh Âşir Efendi ve eşi Ayşe Sıdıka Hanım onu onarttı. Sonra yine yıkıldı ve 2008\'de yeniden yapıldı. Yani bugün gördüğün yapı yeni, ama yaklaşık dört yüz yıllık bir tekke geleneğinin yerinde duruyor.\n\n'
        'Mahallenin adı 2008\'e kadar Gülfem Hatun Mahallesi\'ydi. Mescit, Yeni Valide Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Balaban Tekkesi Mescidi',
        'https://tr.wikipedia.org/wiki/Balaban_Tekkesi_Mescidi',
      ),
    ],
  ),
  'osm-w59595670': UzunHikaye(
    metin:
        'Harbiye\'deki Cemal Reşit Rey Konser Salonu, Türkiye\'de klasik müzik için tasarlanmış ilk konser salonu ve ülkenin büyük konser salonlarından biri. Adını Türk besteci Cemal Reşit Rey\'den (1904-1985) alıyor.\n\n'
        'İlginç bir başlangıcı var: bina aslında bir evlendirme dairesi olarak planlanmıştı. Sonra konser salonuna dönüştürüldü ve Mart 1989\'da açıldı. 860 kişilik salon İstanbul Büyükşehir Belediyesi\'ne ait.\n\n'
        '1994\'te opera sanatçısı Arda Aydoğan salonun müdürü ve genel sanat yönetmeni oldu. Aydoğan, 1995\'te Cemal Reşit Rey Opera Orkestrası ve Korosu\'nu, 1996\'da Cemal Reşit Rey Senfoni Orkestrası\'nı, 2003\'te de Cemal Reşit Rey Dans Tiyatrosu\'nu kurdu. Bugün salon CRR İstanbul Senfoni Orkestrası, Türk Musikisi Topluluğu, CRR Big Band Caz ve CRR Enstrümantal Solistler\'e ev sahipliği yapıyor.\n\n'
        'Salonda her yıl Ekim\'den Mayıs\'a kadar konserler, bale ve dans gösterileri düzenleniyor. Ağustos 2007\'de sahne ve salon akustiği, fuaye, salon tasarımı ve iklimlendirme yenilendi; yaklaşık 4 milyon liraya mal olan bu çalışma yeni konser sezonu başlamadan tamamlandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cemal Reşit Rey Konser Salonu',
        'https://tr.wikipedia.org/wiki/Cemal_Re%C5%9Fit_Rey_Konser_Salonu',
      ),
      HikayeKaynagi(
        'Wikipedia: Cemal Reşit Rey Concert Hall',
        'https://en.wikipedia.org/wiki/Cemal_Re%C5%9Fit_Rey_Concert_Hall',
      ),
    ],
  ),
  'osm-w264995270': UzunHikaye(
    metin:
        'Cağaloğlu\'nda, eski Babıâli\'nin, bugünkü valilik binasının yakınında, küçük ama değerli bir külliye var: Hacı Beşir Ağa Külliyesi. 1744-1745\'te Kızlar Ağası Hacı Beşir Ağa tarafından yaptırıldı.\n\n'
        'Yaptıranın hikâyesi etkileyici. Beşir Ağa İstanbul\'a bir köle olarak geldi ve Osmanlı sarayında çeşitli kademelerde görev aldı. 1717\'nin sonlarında Amber Mehmed Ağa\'nın yerine Darüssaade Ağası, yani Kızlar Ağası oldu. Bu görevde Sultan III. Ahmed döneminde 13 yıl kaldı; I. Mahmud tahta geçince de görevinde bırakıldı ve ölümüne kadar bu makamda kaldı. Yani köle olarak gelen bu adam, sarayın önemli makamlarından birinde yaklaşık otuz yıl görev yaptı. 1746 tarihli kabri, Eyüp Sultan Camii avlusunun sağ arka köşesinde.\n\n'
        'Külliye cami, kütüphane, sebil, tekke, sıbyan mektebi ve medreseden oluşuyordu; sıbyan mektebi bugüne ulaşmadı. Ön cephesinde bir çeşme ve bir sebil var. Kaynağa göre bu külliye, Türk mimarisinde Batı etkileriyle ortaya çıkan yeni sanat akımının ilk eserlerinden biri; İngilizce kaynak üslubunu barok olarak tanımlıyor.\n\n'
        'II. Mahmud külliyeyi 1826-1839 arasında esaslı bir biçimde onarttı. Cami bugün hâlâ ibadete açık; öbür bölümler başka amaçlarla kullanılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Beşir Ağa Külliyesi',
        'https://tr.wikipedia.org/wiki/Be%C5%9Fir_A%C4%9Fa_K%C3%BClliyesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Hacı Beşir Ağa Mosque',
        'https://en.wikipedia.org/wiki/Hac%C4%B1_Be%C5%9Fir_A%C4%9Fa_Mosque',
      ),
    ],
  ),
  'osm-w984958429': UzunHikaye(
    metin:
        'Küçükçekmece Gölü ile Büyükçekmece Gölü arasında, eski Rumeli yolunun üzerinde, kesme taştan yapılmış tarihî bir köprü duruyor: Haramidere Köprüsü, öbür adıyla Kapıağası Köprüsü.\n\n'
        'Köprünün ne zaman ve kim tarafından yapıldığı tam olarak bilinmiyor. Ama Mimar Sinan\'ın eserlerini sayan çeşitli tezkirelerde adı geçiyor.\n\n'
        'Köprü üç sivri kemerli gözden oluşuyor. Büyük gözlerin açıklıkları 7,37, 8,79 ve 7,37 metre. Yanlarda taşkın gözleri var; gözlerin arasındaki 3 metre kalınlığındaki ayaklarda mahmuzlar bulunuyor.\n\n'
        'Ölçüleri konusunda kaynaklar ayrışıyor: Orhan Bozkurt\'a göre köprü 74,40 metre uzunluğunda ve 6,29 metre genişliğinde, Gülgün Tunç\'a göre ise 69,90 metre uzunluğunda ve 6,20 metre genişliğinde.\n\n'
        'Bugün köprü kullanılmıyor. Yeni şehirlerarası yol yapılırken güzergâhın dışında ve bir çukurda kaldı. Yani köprü bugün yol olarak değil, bir tarih parçası olarak duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Harâmidere Köprüsü',
        'https://tr.wikipedia.org/wiki/Har%C3%A2midere_K%C3%B6pr%C3%BCs%C3%BC',
      ),
    ],
  ),
  'osm-w334023059': UzunHikaye(
    metin:
        'Üsküdar\'ın Ahmediye Mahallesi\'nde, apartmanların arasında kalmış küçük bir cami var: Kurban Nasuh Baba Camii, öbür adıyla Şeyh Nuri Efendi ya da Çarşamba Tekkesi.\n\n'
        'Camiyi Şeyh Kurban Nasuh Baba yaptırdı. Yapımına 1586\'da başlandı ve bir yıl sonra, 1587\'de ibadete açıldı. Kurban Nasuh Baba mihrabın önünde gömülü.\n\n'
        'Yapının adlarından da anlaşılacağı gibi, burası uzun süre bir tekke olarak yaşadı. Haziresinde Kurban Nasuh Baba\'nın yanında Es-Seyyid Şeyh Mehmed Nuri Efendi (1766-1826), Es-Seyyid Tevfik Efendi (ö. 1899) ve Eş-Şerife Hediyetullah Hanım yatıyor.\n\n'
        'Zamanla harap olan yapıya, 1600\'lerde El-Hac Ebu Bekir adında biri bir minber ekletti ve mescit camiye dönüştü. Sonra muvakkithane ve şadırvan eklendi. Cami daha sonra yıkıldı ve 1973\'te yeniden yapıldı.\n\n'
        'Mahallenin adı 2008\'e kadar Tavaşi Hasan Ağa Mahallesi\'ydi. Cami, Tabaklar Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kurban Nasuh Baba Camii',
        'https://tr.wikipedia.org/wiki/Kurban_Nasuh_Baba_Camii',
      ),
    ],
  ),
  'osm-w520334251': UzunHikaye(
    metin:
        'Fatih\'in Mercan Mahallesi\'nde, Mercan Caddesi ile Fuatpaşa Caddesi\'nin kesiştiği yerde, alışılmadık biçimli bir cami duruyor: Âlî Paşa Camii. Yakub Ağa Camii ya da kısaca Ağa Camii diye de biliniyor.\n\n'
        'İlk camiyi, 1547 ya da 1548\'de ölen Eski Saray Ağası Yakub Ağa yaptırdı. Kitabesine göre cami, İstanbul\'un fethinin 85. yılında, yani 1538\'de yapıldı.\n\n'
        'Bir yangında zarar görünce, 1869-1870\'te Sadrazam Mehmed Emin Âlî Paşa camiyi yeniden yaptırdı; caminin bugünkü adı da buradan geliyor. Mimarı hakkında küçük bir bilmece var. İstanbul Ansiklopedisi\'nde caminin mimarı için "İtalyan mimar Bariori" deniyor. Bu yüzden bazı kaynaklar mimarın Giovanni Battista Barborini olduğunu yazıyor, ama kaynağa göre buna dair bir belge bulunamadı.\n\n'
        'Cami 1912\'deki yangında yine hasar gördü. 1949\'da onarımına başlandı ve 1953\'te yeniden ibadete açıldı.\n\n'
        'Caminin biçimi de ilginç: ana ibadet alanı içeriden yuvarlak, dışarıdan sekizgen. Tek minaresi tek şerefeli, sarkıtlı ve yedi kenarlı; gövdesinde yedi pencere var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Âlî Paşa Camii (İstanbul)',
        'https://tr.wikipedia.org/wiki/%C3%82l%C3%AE_Pa%C5%9Fa_Camii_%28%C4%B0stanbul%29',
      ),
    ],
  ),
  'osm-w315742592': UzunHikaye(
    metin:
        'Karagümrük\'te, Fevzipaşa Caddesi üzerinde, sıra dışı bir cami duruyor: Vasat Atik Ali Paşa Camii. Şehirde yalnız iki çok kubbeli cami var ve bu onlardan biri; tek büyük kubbe yerine altı kubbe taşıyor. Öbürü Kasımpaşa\'daki Piyale Paşa Camii.\n\n'
        'Camiyi, II. Bayezid\'in sadrazamı Hadım Atik Ali Paşa yaptırdı; Çemberlitaş\'taki Atik Ali Paşa Camii de onun eseri. Tarih konusunda kaynaklar ayrışıyor: Türkçe kaynak caminin 1502\'de ibadete açıldığını söylüyor, İngilizce kaynak ise yapımın 1502\'de emredildiğini ve paşanın ölümünden bir yıl sonra, 1512\'de tamamlandığını yazıyor.\n\n'
        'Caminin uzun süre kullanılan bir lakabı var: Zincirlikuyu Camii. Bu ad, hemen yanındaki, "zincirli kuyu" diye bilinen bir kuyudan geliyordu. Camiye su tesisatı bağlanınca kuyu kapatıldı. Caminin İngilizce kaynakta geçen bir başka adı da Karagümrük Camii.\n\n'
        'Minare Haziran 1648\'deki bir depremde yıkıldı. 2013\'te yaklaşık 2,2 milyon liralık bir onarıma başlandı; İngilizce kaynağa göre 2015 tarihli fotoğraflar onarımın bittiğini gösteriyor. Caminin cadde tarafında uzun süre boş kalan arazi bugün bir çay bahçesi olarak kullanılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Vasat Atik Ali Paşa Camii',
        'https://tr.wikipedia.org/wiki/Vasat_Atik_Ali_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Vasat Atik Ali Pasha Mosque',
        'https://en.wikipedia.org/wiki/Vasat_Atik_Ali_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w928019621': UzunHikaye(
    metin:
        'Üsküdar\'ın Mimar Sinan Mahallesi\'nde, İstanbul\'un Anadolu yakasındaki erken Osmanlı camilerinden biri duruyor: Selman Ağa Camii.\n\n'
        'Camiyi, II. Bayezid\'in kapı ağası ve Darüssaade Ağası olan Abdullah oğlu Selman Ağa yaptırdı. Yapımına 1506\'da başlandı ve aynı yılın Kasım ayında bitirildi. Ama yaptıranın sonu trajik oldu. Caminin yanındaki mezar taşına göre Selman Ağa, 1508\'de, yani camiyi bitirdikten yalnızca iki yıl sonra, II. Bayezid\'in fermanıyla idam edildi. Mezarı hâlâ caminin yanında duruyor.\n\n'
        'Caminin duvarları taş ve tuğladan; çatısı, minberi ve son cemaat yeri ahşap. Kıble tarafında ve sağında ikişer, solunda üç pencere var. Kaynak mabedin mimari bakımdan pek değerli olmadığını açıkça söylüyor, ama sağındaki tuğla minarenin eski olduğunu özellikle belirtiyor.\n\n'
        'Yapının en güzel ayrıntısı belki de dış köşesindeki üç yüzlü çeşme; üst kenarlarında çiniler görülüyor. Selman Ağa\'nın ölümünden sonra bir hayırsever camiyi onarttı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Selman Ağa Camii',
        'https://tr.wikipedia.org/wiki/Selman_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1111166502': UzunHikaye(
    metin:
        'Üsküdar\'ın Zeynep Kamil Mahallesi\'nde, apartmanların arasında kalmış küçük bir cami var: Tabaklar Camii. Konyalı Biraderler Camii ve Debbağlar Camii adlarıyla da biliniyor. Bu adlar, caminin hem yaptıranlarını hem de mahallesini anlatıyor.\n\n'
        'Camiyi Hacı Ferhat Ağa ve Hacı Mehmed Ağa yaptırdı. Yapımına 1587\'de başlandı ve bir yıl sonra, 1588\'de ibadete açıldı. Mahallenin adı da 2008\'e kadar Tabaklar Mahallesi\'ydi; Caminin öbür adlarından Tabaklar ve Debbağlar da bu mahalleyle bağlantılı.\n\n'
        'Cami önce tek başına yapıldı; haziresi sonradan eklendi. Hazirede Abdullah Efendi (ö. 1726), İmam Ali Efendi (ö. 1797) ve Serhalife-i Meczuban-ı İlahi Sadık Baba (ö. 1869) yatıyor. Kaynağa göre yaptıranlar Hacı Ferhat Ağa ve Hacı Mehmed Ağa ise başka bir yerde, Seyyid Ahmed Deresi denen yerde gömülü.\n\n'
        'Zamanla harap olan cami 1803\'te, sonra da 1973\'te onarıldı. Kurban Nasuh Baba Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tabaklar Camii',
        'https://tr.wikipedia.org/wiki/Tabaklar_Camii',
      ),
    ],
  ),
  'osm-w1087468138': UzunHikaye(
    metin:
        'Üsküdar\'ın Toptaşı Meydanı\'nda, iki adı olan küçük bir cami duruyor: Hacı Bedel Mustafa Efendi Camii, öbür adıyla Osman Efendi Mescidi. Bu iki ad, caminin iki farklı dönemini anlatıyor.\n\n'
        'Camiyi, dönemin Hüdayi Dergâhı şeyhi Şeyh Osman Efendi yaptırdı. Yapımına 1720\'de başlandı ve bir yıl sonra, 1721\'de ibadete açıldı. İlk adı Osman Efendi Mescidi bu yüzden.\n\n'
        'Zamanla harap olan cami, 20. yüzyılın başlarında Hacı Bedel Mustafa Efendi adında biri tarafından onarıldı ve bugünkü adını bu onarımdan aldı. Kaynak Hacı Bedel Mustafa Efendi\'yi caminin banisi olarak da anıyor ve 1915\'te öldüğünü yazıyor.\n\n'
        '1984\'te hayırsever Semiha Şakir camiyi yeniden yaptırdı.\n\n'
        'Caminin batı yönüne sonradan bir kız mektebi yapıldı. Mahallenin adı 2008\'e kadar Hayrettin Çavuş Mahallesi\'ydi. Cami, Kurban Nasuh Baba Camii\'ne çok yakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hacı Bedel Mustafa Efendi Camii',
        'https://tr.wikipedia.org/wiki/Hac%C4%B1_Bedel_Mustafa_Efendi_Camii',
      ),
    ],
  ),
  'osm-w319030569': UzunHikaye(
    metin:
        'Üsküdar\'ın Salacak Mahallesi\'nde, İmrahor Meydanı\'nın üstünde küçük bir cami duruyor: İmrahor Camii, öbür adıyla Mirahur Camii. Kaynağa göre yapıldığı günden bu yana özgün özelliklerini koruyor.\n\n'
        'Caminin adı, yaptıranının görevinden geliyor. Camiyi, Sinan Paşa\'nın imrahoru, yani ahırlardan sorumlu görevlisi Mehmed Ağa yaptırdı. Yapımına 1597\'de başlandı ve bir yıl sonra, 1598\'de ibadete açıldı. Yaptıran Mehmed Ağa\'nın mezarının nerede olduğu ise bilinmiyor.\n\n'
        'Cami, 10 Ekim 1970\'te korunması gereken kültür varlığı olarak tescil edildi. Mahallenin adı 2008\'e kadar İmrahor-Salacak Mahallesi\'ydi; yani caminin adı mahalleye de geçmişti.\n\n'
        'Cami, Ayazma Camii\'ne çok yakın. 2023\'te burada onarım çalışmaları başladı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İmrahor Camii (Üsküdar)',
        'https://tr.wikipedia.org/wiki/%C4%B0mrahor_Camii_%28%C3%9Csk%C3%BCdar%29',
      ),
    ],
  ),
  'osm-w238749538': UzunHikaye(
    metin:
        'Balat\'ta küçük, tek minareli bir cami var: Hızır Çavuş Camii. Çavuş Mescidi ve Sefer Çavuş Mescidi adlarıyla da biliniyor. Bu fazla isim, caminin kökeni hakkındaki belirsizliği de gösteriyor.\n\n'
        'Kesin yapım tarihi bilinmiyor. Kaynağa göre fetihten sonraki dönemde, Fatih Sultan Mehmed\'in divan çavuşu Hızır Ağa tarafından yaptırıldı. Caminin iç avlusunda Hızır Çavuş\'un mezarı bulunuyor.\n\n'
        'Ama tarihçiler bu konuda aynı fikirde değil. Ekrem Hakkı Ayverdi, "Osmanlı Mimarisinde Fatih Devri" adlı eserinde avludaki mezarın Hızır Ağa\'ya ait olmadığını söylüyor. Tahsin Öz\'ün "İstanbul Camileri" adlı eserinde ise caminin adı ve yaptıranı "Sefer Çavuş" olarak geçiyor. Yani caminin kime ait olduğu hâlâ küçük bir tarih bilmecesi.\n\n'
        'Cami 1854\'teki Büyük Balat Yangını\'nda yandı ve bir hayırsever onu yeniden yaptırdı. 1963-1964\'te betonarme olarak onarıldı. Bugün kâgir, kiremit düz çatılı bir yapı; iç ve dış duvarları çimento sıvalı, minberi ve kürsüsü ahşap, mihrabı mermer. Yanında aynı adı taşıyan bir Kuran kursu var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hızır Çavuş Camii',
        'https://tr.wikipedia.org/wiki/H%C4%B1z%C4%B1r_%C3%87avu%C5%9F_Camii',
      ),
    ],
  ),
  'osm-w1305531124': UzunHikaye(
    metin:
        'Şişli\'de, Efe Sokağı\'nda, Türkiye\'nin en kalabalık cemaatli sinagogu duruyor: Bet İsrael Sinagogu. Neve Şalom Sinagogu ile birlikte Neve Şalom Vakfı tarafından yönetiliyor.\n\n'
        'Sinagogun büyümesi, bir göç hikâyesiyle bağlı. İlk sinagog 1920\'lerde yapıldı. 1950\'lerin başında, Yahudi nüfusunun büyük kısmının bu bölgeye taşınması ve Nazi işgalindeki topraklardan gelen göçler yüzünden bugünkü büyüklüğüne genişletildi. Yani bu sinagog, savaştan kaçan insanların da yeni bir yuva bulduğu bir topluluğun merkezi oldu.\n\n'
        'Sinagogun acı bir hatırası da var. 15 Kasım 2003\'te İstanbul\'daki bombalı saldırılarda hedef alınan yerlerden biri oldu.\n\n'
        'Bugün Türkiye\'de en sık kullanılan sinagog. Ziyaret etmek isteyenler Neve Şalom Vakfı\'ndan randevu alarak gezebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bet İsrael Sinagogu (İstanbul)',
        'https://tr.wikipedia.org/wiki/Bet_%C4%B0srael_Sinagogu_%28%C4%B0stanbul%29',
      ),
      HikayeKaynagi(
        'Wikipedia: Bet Israel Synagogue (Istanbul)',
        'https://en.wikipedia.org/wiki/Bet_Israel_Synagogue_%28Istanbul%29',
      ),
    ],
  ),
  'osm-w523095348': UzunHikaye(
    metin:
        'Kocamustafapaşa\'daki Abdi Çelebi Camii\'nin birkaç adı var: "Yeni Camii", Hadikatü\'l-Cevami\'de geçen adıyla "Çilingirler Mescidi" ve en ilginci, "Yedim İçtim Camii". Adını aldığı Abdi Çelebi hakkında ise kaynaklarda net bir bilgi yok.\n\n'
        'Caminin ilk yapısı Kanuni Sultan Süleyman döneminde, 1533\'te tamamlandı ve Mimar Sinan\'ın eserleri arasında sayılıyor. Ama zamanla önemini yitirdi, bakımsız kaldı ve neredeyse bir harabeye döndü.\n\n'
        'Caminin kurtuluşu beklenmedik bir yerden geldi. II. Abdülhamid döneminde semtte bir itfaiye karakolu yapılmasına karar verildi ve karakol bu caminin yanına yapıldı. Karakol yapılırken Mehmed Rıza Paşa camiyi de onarttı. Ama bu onarımla birlikte caminin ilk yapısından bugüne hiçbir şey kalmadı.\n\n'
        'Sonra cami yine zor günler geçirdi. Trablusgarp, Balkan ve I. Dünya savaşları sırasında bakımsız kaldı ve sucuların deposu hâline geldi. Sonunda Süeda Hanım adında hayırsever bir kadının onarımıyla bugünkü hâlini aldı. Yani Sinan\'a atfedilen bu küçük caminin bugünkü yapısı, onu birkaç kez ayağa kaldıran insanların emeğini taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Abdi Çelebi Camii',
        'https://tr.wikipedia.org/wiki/Abdi_%C3%87elebi_Camii',
      ),
    ],
  ),
  'osm-w1317516483': UzunHikaye(
    metin:
        'Üsküdar\'ın Aziz Mahmud Hüdayi Mahallesi\'nde, sade görünümlü ama eski bir cami duruyor: Gülfem Hatun Camii. Onu 1539-1540\'ta Kanuni Sultan Süleyman\'ın hareminde bulunan Gülfem Hatun yaptırdı. Kaynağa göre bu yapı, Osmanlı\'da kadın banilerin yaptırdığı eserlerin erken örneklerinden biri.\n\n'
        'Cami başlangıçta küçük bir külliyeydi; bir sıbyan mektebi ve bir türbe de vardı. Ama yüzyıllar boyunca büyük zorluklar atlattı. 1850\'deki büyük yangında ağır hasar gördü ve mahalle halkının yardımıyla yeniden onarıldı. 1930\'daki yol genişletme çalışmalarında ise mektep ve türbe tamamen kaldırıldı; külliyenin bütünlüğü bozuldu.\n\n'
        'Yangınlar, yıkımlar ve onarımlar yüzünden cami özgün mimarisini büyük ölçüde yitirdi. Bugün düz ahşap bir çatısı ve sonradan yenilenmiş mütevazı bir minaresi var.\n\n'
        'Ama caminin en önemli hatırası hâlâ yerinde: haziresinde, camiyi yaptıran Gülfem Hatun\'un kabri bulunuyor. Yani yaklaşık beş yüz yıl önce bir saray kadınının yaptırdığı bu cami, hem onun adını hem de mezarını bugüne taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Gülfem Hatun Camii',
        'https://tr.wikipedia.org/wiki/G%C3%BClfem_Hatun_Camii',
      ),
    ],
  ),
  'osm-n3254468506': UzunHikaye(
    metin:
        'Beyoğlu\'nun Dolapdere tarafında, Polonyalı büyük şair Adam Mickiewicz\'in hayatının son günlerini geçirdiği ve öldüğü ev, bugün onun adını taşıyan bir müze.\n\n'
        'Mickiewicz İstanbul\'a Eylül 1855\'te geldi. Amacı, Osmanlı ordusu içindeki Polonyalı kuvvetlerin örgütlenmesine yardım etmekti. Burada, Polonyalı kuvvetlere komuta eden ve kendisi de Polonya kökenli olan Sadık Paşa, yani Michał Czajkowski ile dost oldu. Ama İstanbul\'daki günleri kısa sürdü: Mickiewicz geldikten yalnızca iki ay sonra, 26 Kasım 1855\'te hastalanarak öldü.\n\n'
        'Evin bodrum katında, Mickiewicz\'in bir ay boyunca geçici olarak gömüldüğü mahzen hâlâ duruyor. Yani bu ev, bir şairin hem son durağı hem de ilk mezarı oldu.\n\n'
        'Ev 1870\'teki yangından sonra yenilendi. Varşova\'daki Edebiyat Müzesi\'nin yardımıyla 1955\'te, yani Mickiewicz\'in ölümünün yüzüncü yılında müze olarak açıldı. Müzede şairin bazı el yazmaları, tarihî belgeler ve resimler sergileniyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Adam Mickiewicz Müzesi',
        'https://tr.wikipedia.org/wiki/Adam_Mickiewicz_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Adam Mickiewicz Museum, Istanbul',
        'https://en.wikipedia.org/wiki/Adam_Mickiewicz_Museum%2C_Istanbul',
      ),
    ],
  ),
  'osm-n269497288': UzunHikaye(
    metin:
        'Beşiktaş\'ta, vapur iskelesinin yakınında, Sinan Paşa Camii\'nin karşısında, sekizgen bir türbe duruyor. Burada Osmanlı\'nın ünlü kaptan-ı deryası Barbaros Hayreddin Paşa yatıyor. İngilizce kaynağa göre deniz zaferleri, 16. yüzyılın ortalarında Osmanlı\'nın Akdeniz\'deki üstünlüğünü sağladı.\n\n'
        'Yer rastgele seçilmedi. İngilizce kaynağa göre türbe, Barbaros\'un donanmasının toplandığı yerin yakınında. Türbeyi Mimar Sinan yaptı; kitabesine göre 1541-1542\'de. İngilizce kaynak, türbenin özgün özelliklerini hâlâ koruduğunu söylüyor.\n\n'
        'Kesme taştan, sekizgen planlı, tek kubbeli bir yapı. Giriş dışındaki cephelerde alt ve üst sıra hâlinde ikişer pencere var. İçeride dört sanduka bulunuyor: Barbaros Hayreddin Paşa, eşi Bâlâ Hatun, Cafer Paşa ve Cezayirli Hasan Paşa. Zemini yeşil ipekten, iki yüzünde dört halifenin adları ve bir Zülfikar tasviri bulunan bir sancak, 1975\'e kadar sandukanın üzerinde asılı durdu.\n\n'
        'Türbenin güzel bir geleneği de var. Osmanlı donanması büyük seferlerden önce türbeyi ziyaret eder, törenler yapar ve adaklar sunardı. İngilizce kaynağa göre Türk Deniz Kuvvetleri de bu geleneği sürdürüyor.\n\n'
        'Türbe bugün Barbaros Meydanı\'nda, Barbaros Anıtı ve Deniz Müzesi ile aynı alanda; Barbaros Bulvarı da burada başlıyor. 1944 civarında anıtın yapılmasına karar verilince türbenin çevresindeki hazire kaldırıldı ve türbe onarıldı. İngilizce kaynağa göre türbe yalnız 1 Temmuz Denizcilik ve Kabotaj Bayramı ile 4 Nisan Deniz Şehitlerini Anma Günü gibi özel günlerde halka açılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Barbaros Hayreddin Paşa Türbesi',
        'https://tr.wikipedia.org/wiki/Barbaros_Hayreddin_Pa%C5%9Fa_T%C3%BCrbesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Tomb of Hayreddin Barbarossa',
        'https://en.wikipedia.org/wiki/Tomb_of_Hayreddin_Barbarossa',
      ),
    ],
  ),
  'osm-w1364794831': UzunHikaye(
    metin:
        'Üsküdar\'ın Sultantepe Mahallesi\'nde, apartmanların arasında kalmış bir cami var: Müderris Abdülbaki Efendi Camii, kısaca Baki Efendi Camii. Yaptıranının soyağacı, İstanbul\'un iki ünlü ismini bir araya getiriyor.\n\n'
        'Camiyi Müderris Abdülbaki Efendi yaptırdı. Abdülbaki Efendi, Aziz Mahmud Hüdayi\'nin damadı ve Tiryaki Hasan Paşa\'nın oğluydu; İzmir ve Halep kadılığı yapmıştı. Yapımına 1644\'te başlandı ve aynı yıl ibadete açıldı.\n\n'
        'Cami önce tek başına yapıldı; sonra haziresi, meşrutası ve bir mektebi eklendi. Abdülbaki Efendi 1659\'da öldü ve mihrabın önüne gömüldü.\n\n'
        'Zamanla harap olan cami 1877 ve 1965\'te onarıldı. Mahallenin adı 2008\'e kadar Hacı Hesna Hatun Mahallesi\'ydi. Cami, Hacı Hesna Hatun Camii\'ne çok yakın; yani bu küçük Üsküdar sokaklarında, iki komşu cami iki farklı yüzyılın hikâyesini yan yana anlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Müderris Abdülbaki Efendi Camii',
        'https://tr.wikipedia.org/wiki/M%C3%BCderris_Abd%C3%BClbaki_Efendi_Camii',
      ),
    ],
  ),
  'osm-w330654244': UzunHikaye(
    metin:
        'Fatih\'in Topkapı semtinde bir Ermeni kilisesi var: Surp Nigoğayos Kilisesi. Ne zaman yapıldığı bilinmiyor, ama 1630 tarihli bir el yazmasında bu bölgede bir kilise olduğundan söz ediliyor. Yani burada en az dört yüz yıllık bir ibadet geleneği var.\n\n'
        'Kilisenin kayıtlı tarihi, yıkılıp yeniden yapılmalarla dolu. Kayıtlara göre yapımına 1813\'te başlandı, 1823\'te ikinci kez yapıldı. Kaynak üçüncü yapımı 1832 olarak veriyor, ama aynı kaynakta, harap olan kilise için İstanbul Ermeni Patriği II. Isdepanos Ağavni\'nin yeni bir kilise yapmak üzere 1831\'de Sultan II. Mahmud\'a başvurduğu da yazıyor; tarihler tam uyuşmuyor. Yeni kilise mimar Vartan Kalfa Tıngıryan tarafından yapıldı.\n\n'
        'Sonraki yüzyılda da kilise rahat yüzü görmedi. 1894 depreminde zarar gördü ve yenilendi. I. Dünya Savaşı\'nda askerî amaçlarla kullanıldı. 1927\'de yenilenerek Patrik I. Mesrob Naroyan tarafından yeniden açıldı. 1987\'de onarıldı; 2000\'deki bir başka onarımdan sonra Aram Ateşyan tarafından yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Nigoğayos Ermeni Kilisesi (Fatih)',
        'https://tr.wikipedia.org/wiki/Surp_Nigo%C4%9Fayos_Ermeni_Kilisesi_%28Fatih%29',
      ),
    ],
  ),
  'osm-w520447847': UzunHikaye(
    metin:
        'Fatih\'te, Haseki ile Cerrahpaşa arasında, Avratpazarı\'nda bir cami duruyor: Haseki Sultan Camii. Kanuni Sultan Süleyman, onu eşi Hürrem Sultan adına yaptırdı. Ama caminin asıl önemi başka: bu cami ve külliyesi, Mimar Sinan\'ın mimarbaşı olarak yaptığı ilk eser.\n\n'
        'Yani Sinan\'ın mimarbaşı olarak yolculuğu burada başladı. Cami 1538-1539 arasında tamamlandı.\n\n'
        'Sinan camiyi tek kubbeli olarak yaptı. Ama 1612\'de Sedefkâr Mehmed Ağa camiyi genişletti: doğu tarafına bir kubbe daha ekleyerek onu enine uzanan dikdörtgen bir mekâna dönüştürdü ve bir son cemaat yeri ekledi. Cami tek minareli.\n\n'
        'Külliyenin bir parçası bugün başka bir yerde. Medresenin pencerelerinin üstündeki iki çini pano, Topkapı Sarayı Müzesi\'nin Türk Çinileri Dairesi\'nde sergileniyor. Yani bu caminin hikâyesini tam görmek isteyen, Avratpazarı\'ndan Topkapı\'ya kadar yürümeli.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Haseki Sultan Camii',
        'https://tr.wikipedia.org/wiki/Haseki_Sultan_Camii',
      ),
    ],
  ),
  'osm-w330343768': UzunHikaye(
    metin:
        'Fatih\'in Şehremini semtinde, Küçüksaray Meydanı Caddesi ile Mevlanakapı Caddesi\'nin kesiştiği yerde, birkaç adı olan bir cami duruyor: Mimar Acem Camii. Şeyh Seyyid Tekkesi ve Örümceksiz Camii diye de anılıyor.\n\n'
        'Camiyi 1523-1524\'te Acem Ali yaptırdı. Yanında bir Halvetî-Sünbülî tekkesi ve bir mektebi vardı; ikisi de bugüne ulaşmadı. Acem Ali\'nin lahdi hazirenin güney tarafında duruyor.\n\n'
        'Caminin "Örümceksiz" adıyla bağlantılı olabilecek bir komşusu da var: caminin kıble tarafında, caddenin karşısında Örümceksiz Dede\'nin türbesi bulunuyor.\n\n'
        'Haziresinde ilginç bir mezar daha var. Mihrap duvarıyla dış duvar arasındaki hazirenin ortasında, Sultan II. Mustafa\'nın kızı Emine Sultan\'ın açık türbesi yer alıyor.\n\n'
        'Kırma çatılı caminin minaresi sağında, yapıya bitişik. Cümle kapısının solunda bir çeşme var. Avluya üç yönden üç kapıyla giriliyor; şadırvan avluda. Son cemaat yeri kapalı ve iki katlı. Tarihçi Baha Tanman, şadırvan sütunlarının alt ve üst uçlarında kum saati motifleri bulunduğunu yazıyor; küçük ama gözden kaçmaması gereken bir ayrıntı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mimar Acem Camii',
        'https://tr.wikipedia.org/wiki/Mimar_Acem_Camii',
      ),
    ],
  ),
  'osm-w1322491041': UzunHikaye(
    metin:
        'Hasköy\'de, Rahmi M. Koç Müzesi\'nin arkasında, eski Yün-İplik Fabrikası\'nın yanında, minaresinin rengiyle tanınan bir cami var: Kırmızı Minare Camii, asıl adıyla Kiremitçi Ahmed Ağa Camii. Halk arasındaki adı, kırmızı tuğladan yapılmış tek şerefeli minaresinden geliyor.\n\n'
        'Camiyi 1591\'de, ona adını veren Kiremitçi Ahmed Ağa yaptırdı; İngilizce kaynak bu tarihi "muhtemelen" diye veriyor. Caminin minberini ise sarayda görev yapan kapıcıbaşı Esedullah Ağa ve eşi ekletti. Yaptıran Ahmed Ağa, caminin yanında etrafı çevrili bir mezarda yatıyor.\n\n'
        'Cami 200 metrekarelik bir arsa üzerinde; duvarları kâgir, müezzin mahfili ve minberi ahşap.\n\n'
        'Cami 1889\'da kapsamlı bir onarım geçirdi. Türkçe kaynak bu onarımı III. Ahmed dönemine bağlıyor, ama III. Ahmed 18. yüzyılın başında hüküm sürdüğü için bu iki bilgi birbiriyle uyuşmuyor. Son onarım 1994\'te Vakıflar Bölge Müdürlüğü tarafından yapıldı.\n\n'
        'Bu küçük cami, Hasköy\'ün sanayi mirasıyla iç içe; bir yanda eski fabrikalar ve müze, bir yanda dört yüz yılı aşkın bir mahalle camisi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kırmızı Minare Camii',
        'https://tr.wikipedia.org/wiki/K%C4%B1rm%C4%B1z%C4%B1_Minare_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Kırmızı Minare Mosque',
        'https://en.wikipedia.org/wiki/K%C4%B1rm%C4%B1z%C4%B1_Minare_Mosque',
      ),
    ],
  ),
  'osm-w525963959': UzunHikaye(
    metin:
        'Zeyrek\'in dar sokaklarında, kubbesi ve tuğla duvarlarıyla eski bir yapı duruyor. Eski İmaret Camii, İstanbul\'da bütünüyle ayakta kalan, belgelerle bilinen tek 11. yüzyıl kilisesi. Ama şehrin en az incelenen yapılarından biri.\n\n'
        'Kilise geleneksel olarak "Her Şeyi Gören İsa" anlamına gelen Pantepoptes Manastırı\'nın kilisesi sayılır. 1081-1087 arasında yapıldığı tahmin ediliyor. Kaynaklara göre onu Komnenos hanedanının kurucusu İmparator I. Aleksios yaptırdı. Orta Bizans mimarisinin anahtar eserlerinden biri kabul ediliyor.\n\n'
        'Yapının adı Osmanlı dönemindeki görevinden geliyor. Fatih Sultan Mehmed döneminde, yakındaki Zeyrek Camii bir süre medrese olarak kullanılıyordu; bu yapı da onun imarethanesi, yani aşevi oldu. Fatih medreseleri yapılınca imaret işlevi bitti ve yapı camiye dönüştürüldü. "Eski İmaret" adı o günlerin hatırası.\n\n'
        'Yapı iki restorasyon geçirdi. 1970\'lerde Mimar Fikret Çuhadaroğlu\'nun yaptığı restorasyonda, Osmanlı döneminde düz bir çatıyla örtülmüş olan dalgalı çatı çizgisi yeniden yapıldı. 1990\'larda ise izinsiz bir restorasyon yapıldı. 2015\'te başlayan ve 2019\'da bitirilmesi planlanan restorasyon bilinmeyen bir nedenle durdu; Türkçe kaynaklara göre çalışmalar 2026\'da hâlâ sürüyor.\n\n'
        'Yapının dışından geçerken çatının dalgalı çizgisine bakın. Bu kıvrımlı çizgi Osmanlı döneminde düz bir çatının altında kaybolmuştu; yarım yüzyıl önceki restorasyonda yeniden yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Eski İmaret Camii',
        'https://tr.wikipedia.org/wiki/Eski_%C4%B0maret_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Eski Imaret Mosque',
        'https://en.wikipedia.org/wiki/Eski_Imaret_Mosque',
      ),
    ],
  ),
  'osm-w175518809': UzunHikaye(
    metin:
        'Karaköy\'de, Galata\'nın beton binaları arasında, sivri külahlı uzun, kare bir kule göreceksiniz. Bu kule bir minare olarak kullanılıyor ama aslında bir çan kulesiydi. Arap Camii, İstanbul\'da fetihten önceden kalan tek Gotik kilise.\n\n'
        'Bu yerde 6. yüzyılda, belki Aziz İrini\'ye adanmış bir Bizans kilisesi vardı; ondan bugün sadece bir duvar parçası kaldı. Bugünkü yapıyı Dominiken rahipleri 1325\'te, Aziz Paolo\'ya adanmış daha eski bir şapelin yanında ya da üstünde yaptı. Ortaçağ Gotik dinî mimarisinin İstanbul\'daki tek örneği bu.\n\n'
        'Yapının bir de efsanevi bir geçmişi var. Bir rivayete göre 717-718\'deki Arap kuşatması sırasında Emevî komutanı Mesleme bin Abdülmelik burada bir mescit yaptırdı ve İstanbul\'da ezanın ilk okunduğu yer burası oldu. Bu bir rivayet; tarihçiler arasında tartışmalı.\n\n'
        'Kesin olan şu: Fatih Sultan Mehmed döneminde, 1475-1478 arasında kilise camiye çevrildi ve Galata Camii diye anılmaya başlandı. 1492\'de İspanya\'da Engizisyondan kaçan Endülüslü Müslümanlar İstanbul\'a geldi ve Galata\'ya yerleşti. Sultan II. Bayezid camiyi onlara verdi. Caminin "Arap Camii" adı, o göçmenlerden geliyor.\n\n'
        'Kilisenin rahipleri ise uzağa gitmedi. Kiliseleri camiye çevrilince Dominikenler 1476\'da iki yüz metre doğuya, Galata Kulesi\'nin altına taşındı; orada bugünkü Sen Piyer ve Pol Kilisesi\'ni kurdular. Arap Camii bugün zanaatkâr dükkânlarıyla çevrili. Kulenin dibine gidip başınızı kaldırın: yedi yüz yıl önce bu kuleden çan sesi yükseliyordu, bugün ezan.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arap Camii',
        'https://tr.wikipedia.org/wiki/Arap_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Arap Mosque',
        'https://en.wikipedia.org/wiki/Arap_Mosque',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of Saints Peter and Paul, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saints_Peter_and_Paul%2C_Istanbul',
      ),
    ],
  ),
  'osm-r4465530': UzunHikaye(
    metin:
        'Karagümrük\'te, Nişanca Caddesi\'nde, Mimar Sinan\'ın son eserlerinden biri sayılan bir cami var. Nişancı Mehmed Paşa Camii, büyük ustanın son yıllarına ve öğrencilerinin elinde olgunlaşan üslubuna tanıklık ediyor.\n\n'
        'Camiyi yaptıran Nişancı Mehmed Paşa, Osmanlı divanında kalemden yetişmiş bir devlet adamıydı. Önce reisülküttap, 1567\'de nişancı oldu. Nişancı, padişah adına yazılan belgelere tuğra çekmekle görevli yüksek bir devlet adamıydı. Bir süre Halep valiliği yaptı, 1580\'de III. Murad döneminde vezir oldu. Caminin kapısının üstündeki III. Murad tuğrasının tasarımını da bizzat Nişancı Mehmed Paşa\'nın yaptığı biliniyor.\n\n'
        'Kapıdaki kitabeye göre caminin yapımı 1584\'te başladı ve 1589\'da bitti. Evliya Çelebi camiyi Mimar Sinan\'ın eseri olarak yazar. Ama Sinan 1588\'de öldü; cami ertesi yıl tamamlandı. Bu yüzden kaynakların çoğu, caminin Sinan tarafından başlanıp kalfalarından biri tarafından bitirildiğini söyler. Aptullah Kuran ve Doğan Kuban\'a göre en güçlü ihtimal, Sinan\'ın üslubunu sürdüren Mimar Davud Ağa\'nın camiyi tamamlamasıdır.\n\n'
        'Cami bir külliye olarak tasarlandı; eskiden iki medresesi ve bir tekkesi vardı. Bugün kurucusu Nişancı Mehmed Paşa\'nın türbesi de külliyenin parçası. Kuzeydoğu tarafında Keskin Dede yatıyor. Deprem ve yangınlarda harap olan cami, 1766\'da III. Mustafa, 1835\'te II. Mahmud ve 1958\'de Cumhuriyet döneminde olmak üzere üç büyük onarım geçirdi.\n\n'
        'Caminin kapısına gidip tuğraya bakın. O kıvrımlı imzayı, padişahın tuğrasını çekmekle görevli olan caminin sahibi kendi eliyle tasarlamıştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nişancı Mehmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Ni%C5%9Fanc%C4%B1_Mehmed_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Nışançı Mehmed Pasha Mosque',
        'https://en.wikipedia.org/wiki/N%C4%B1%C5%9Fan%C3%A7%C4%B1_Mehmed_Pasha_Mosque',
      ),
    ],
  ),
  'osm-n5478162925': UzunHikaye(
    metin:
        'Sarayburnu\'nda, Boğaz\'ın Marmara\'ya açıldığı noktada, Gülhane Parkı\'nın ucunda bir heykel duruyor. Sarayburnu Atatürk Heykeli, Türkiye\'de dikilen ilk Atatürk anıtı.\n\n'
        'Osmanlı döneminde heykel yapmak dinen günah sayılıyordu; heykel sanatı toplum hayatına ancak Kurtuluş Savaşı\'ndan sonra girebildi. Başkomutanlık Meydan Muharebesi\'nin kazanılmasından sonra Gazi Mustafa Kemal Paşa adına anıtlar yapılması için bir kampanya başladı. Mustafa Kemal 22 Ocak 1923\'te Bursa\'da yaptığı bir konuşmada, anıt ve heykel yapmanın İslam dinine aykırı olmadığını vurguladı.\n\n'
        'İstanbul bu konuda diğer şehirlerden hızlı davrandı. İngilizce kaynaklara göre bunun bir nedeni, eski başkentin Kurtuluş Savaşı yıllarında zayıflayan Mustafa Kemal\'le bağını yeniden güçlendirme isteğiydi. Başkentin Ankara olacağı belli olunca İstanbul, kurtuluşun önderiyle ilişkisini pekiştirmenin yollarını aradı.\n\n'
        'Heykeli İstanbul Şehremini Emin Erkul ısmarladı. Avusturyalı heykeltıraş Heinrich Krippel yaptı. Heykel 3 Ekim 1926\'da açıldı ve Türkiye\'de dikilen ilk Atatürk anıtı oldu.\n\n'
        'Heykelin önünde durup çevrenize bakın. Boğaz\'ın Marmara\'ya açıldığı bu noktada, yeni Cumhuriyet\'in ilk anıtı 1926\'dan beri duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Statue of Atatürk (Sarayburnu)',
        'https://en.wikipedia.org/wiki/Statue_of_Atat%C3%BCrk_%28Sarayburnu%29',
      ),
    ],
  ),
  'osm-n3360668134': UzunHikaye(
    metin:
        'Galata Kulesi\'nin hemen altında, Galata Kulesi Sokağı\'nda, bir avlunun içinde saklı bir kilise var. Sen Piyer ve Pol Kilisesi\'nin hikâyesi, iki yüz metre ötedeki Arap Camii ile başlar.\n\n'
        '1475\'te Fatih Sultan Mehmed, Dominiken rahiplerinin Galata\'daki San Paolo Kilisesi\'ni camiye çevirdi; bu bina bugünkü Arap Camii. Yurtsuz kalan rahipler 1476\'da iki yüz metre doğuya, yine Galata Kulesi\'nin altına taşındı. Burada Cenevizli Zaccaria ailesine ait bir arazide, şapeli olan bir eve yerleştiler.\n\n'
        'Zaccaria ailesi kiliseyi rahiplere sığınak olarak verdi, ama şartları vardı. Aile kilisenin hamisi olarak haklarını korudu; rahiplerin hesaplarını denetliyor ve gerekirse görevden alabiliyordu. Rahipler ise bütün onarımları karşılayacak, Mum Bayramı\'nda aileye kutsanmış bir mum sunacak ve ailenin ölüleri için ayin yapacaktı. Bu anlaşma her on iki yılda bir yenilenirdi.\n\n'
        '1603-1604\'te şapel, bir manastırla birlikte daha büyük bir kilise olarak yeniden yapıldı. 1608\'de bir padişah fermanı kiliseyi Fransa Kralı\'nın korumasına verdi; kilise Venedik Cumhuriyeti\'nden de yıllık yardım alıyordu. 1640\'ta, aslen Kırım\'daki Kefe\'de bulunan büyük bir Hodegetria tipi Meryem ikonası bu kiliseye getirildi. Bu ikona bugün de kilisede.\n\n'
        'Bugünkü bina, 1841-1843\'te Fossati kardeşler tarafından yeniden yapıldı. Kilisenin avlusuna girdiğinizde düşünün: buradaki rahipler, kiliseleri camiye çevrildiğinde sadece iki yüz metre yürüyüp yeniden başladılar ve beş yüz yıldır buradalar.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Church of Saints Peter and Paul, Istanbul',
        'https://en.wikipedia.org/wiki/Church_of_Saints_Peter_and_Paul%2C_Istanbul',
      ),
    ],
  ),
  'osm-w315745065': UzunHikaye(
    metin:
        'Fatih\'in Hırka-i Şerif Mahallesi\'nde, Melek Hoca Caddesi üzerinde, adı ilk duyuşta gülümseten bir cami var: Öküz Mehmed Paşa Camii. Yaptıranı, 17. yüzyılın sadrazamlarından ve Sultan I. Ahmed\'in damadı Öküz Mehmed Paşa. Paşa Karagümrük semtinde doğmuştu.\n\n'
        'İlk cami 1617\'de ahşap olarak yapıldı. Ama 1729\'daki Büyük Balat Yangını\'nda tamamen yandı. Bundan sonra arsada yıllarca yalnız temel kalıntıları kaldı. Ancak 1987\'de, aynı yerde betonarme olarak yeniden yapıldı.\n\n'
        'Bugünkü cami, bir ana kubbe ve etrafındaki dört küçük kubbeyle örtülü; son cemaat yerinde de üç küçük kubbe var. Kubbeleri ve tek şerefeli minaresi kurşunla kaplı. Minber ve kürsü ahşap, mihrap çini kaplı. Avlu, yol seviyesinden birkaç basamak yüksekte; şadırvan avlunun altında.\n\n'
        'Caminin yanında, yine paşanın adını taşıyan Öküz Mehmed Paşa Çeşmesi duruyor. Kaynağa göre çeşme özgün yapısını korumuş, ama bakımsız durumda ve suyu akmıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Öküz Mehmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/%C3%96k%C3%BCz_Mehmed_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w733805502': UzunHikaye(
    metin:
        'Üsküdar\'ın Ahmediye Mahallesi\'nde, apartmanların arasında kalmış bir cami var: Malatyalı İsmail Ağa Camii, kısaca Ağa Camii.\n\n'
        'Camiyi, dönemin Babüssaade Ağası Malatyalı İsmail Ağa yaptırdı. Yapımına 1608\'de başlandı ve bir yıl sonra, 1609\'da ibadete açıldı. Önce yalnız cami olarak yapıldı; sonra yanına bir hamam ve bir çeşme eklendi.\n\n'
        'Bu caminin en ilginç ayrıntısı, yaptıranının mezarının yeri. Malatyalı İsmail Ağa İstanbul\'da değil, çok uzakta, Rodos\'ta, Murat Reis Türbesi\'nin haziresinde gömülü. Yani bu Üsküdar camisinin hikâyesi, Ege\'deki bir adaya kadar uzanıyor.\n\n'
        'Zamanla harap olan cami, 1902\'de Mahmud Şevket Paşa tarafından onarıldı. Mahallenin adı 2008\'e kadar Kefçe Dede Mahallesi\'ydi. Cami, Tavaşi Hasan Ağa Camii\'ne çok yakın; aynı mahallede Ahmediye Camii ve Kurban Nasuh Baba Camii de bulunuyor. Bu küçük Üsküdar sokaklarında birkaç dakikalık bir yürüyüşle dört yüz yıllık birkaç caminin önünden geçmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Malatyalı İsmail Ağa Camii',
        'https://tr.wikipedia.org/wiki/Malatyal%C4%B1_%C4%B0smail_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w303491953': UzunHikaye(
    metin:
        'Gülhane Parkı\'nın köşesinde, Topkapı Sarayı\'nın dış surunun üzerinde, yuvarlak bir köşk duruyor: Alay Köşkü. Tam karşısında Babıâli var. Padişahlar bu köşkten, önünden geçen alayları seyrederdi; İngilizce kaynağa göre yeniçerilerin selamını burada kabul ederlerdi ve köşk aynı zamanda bir dinlenme yeriydi.\n\n'
        'Bu yerde 16. yüzyılda ahşap bir köşk vardı. Bugünkü binayı II. Mahmud yaptırdı. Köşke Gülhane Parkı\'nın içinden geniş bir rampayla çıkılıyor. Yuvarlak bir hünkâr salonu, bir sofa ve üç odadan oluşuyor; yedi penceresi var. Pencere kemerlerinin üzerindeki on dört satırlık kitabeyi Keçecizade İzzet Molla yazdı.\n\n'
        'Cumhuriyet döneminde köşkün hikâyesi sanata ve edebiyata döndü. Atatürk\'ün emriyle 1926\'da Güzel Sanatlar Birliği\'ne verildi. Bir süre Eminönü Halkevi\'nin oyun salonu olarak kullanıldı. 1938\'de Topkapı Sarayı Müdürlüğü\'ne bağlandı ve önemli bir onarımdan geçti.\n\n'
        'Bugün köşk, Kültür ve Turizm Bakanlığı tarafından düzenlenen Ahmet Hamdi Tanpınar Edebiyat Müze Kütüphanesi; 12 Kasım 2011\'de açıldı. Yani padişahların alay seyrettiği köşk, bugün bir yazarın adını taşıyan bir edebiyat kütüphanesi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Alay Köşkü',
        'https://tr.wikipedia.org/wiki/Alay_K%C3%B6%C5%9Fk%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Procession Kiosk',
        'https://en.wikipedia.org/wiki/Procession_Kiosk',
      ),
    ],
  ),
  'osm-w733841841': UzunHikaye(
    metin:
        'Üsküdar\'ın Mimar Sinan Mahallesi\'nde, Selam-ı Ali Efendi Caddesi ile Kassam Çeşme Sokağı\'nın kesiştiği yerde bugün betonarme bir cami duruyor: Karakadı Alâeddin Camii. Ama bu yerin asıl hikâyesi, burada bir zamanlar duran ahşap bir camiye ait.\n\n'
        'O eski camiyi, 1591 ya da 1592\'de ölen Kadı Alâeddin Efendi yaptırdı. Minberini İmamzade Mustafa Efendi koydu. Daha sonra Diyarbakırlı Feyzullah Efendi camiyi bir tekkeye dönüştürdü. Ahşap yapının minaresi de ahşaptı.\n\n'
        'Caminin birden fazla adı vardı ve her birinin bir hikâyesi var. En ilginci "Çingene Fırını Camii"; bu ad, yolun karşısındaki bir fırından geliyordu. Halk ona "Kara Kadı" da diyordu; bu ad zamanla "Kara Gazi"ye dönüştü.\n\n'
        'Cami 1936 ile 1938 arasında bir tarihte yıkıldı. Minaresi sökülüp Geredeli Çelebi Camii\'ne taşındı; yani eski caminin bir parçası hâlâ başka bir camide yaşıyor. Arsa sonra hurda deposu olarak kullanıldı. 1988\'de buraya Karakadı Alâeddin Camii adıyla betonarme bir cami yapıldı. Eski caminin haziresinde, yaptıran Kadı Alâeddin Efendi\'nin kabri yer alıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çingene Fırını Camii',
        'https://tr.wikipedia.org/wiki/%C3%87ingene_F%C4%B1r%C4%B1n%C4%B1_Camii',
      ),
    ],
  ),
  'osm-w331838750': UzunHikaye(
    metin:
        'Beyoğlu\'nda, Sakızağacı\'nda, İstanbul\'un Ermeni Katolik katedrali duruyor: Surp Asdvadzadzin Kilisesi, yani Sakızağacı Kutsal Meryem Ana Katedrali.\n\n'
        'Kilise 6 Kasım 1866\'da ibadete açıldı ve Bedros Bey Mısırlıyan\'ın bağışlarıyla yapıldı. 1880-1881\'de Ermeni Katolik Kilisesi Patriği Andon Hasun tarafından onarıldı.\n\n'
        'Bu kilise, kendine özgü bir cemaatin merkezi. İngilizce kaynağa göre Ermeni Katolik Kilisesi, Ermeni ayinini sürdüren ama Papa ile tam birlik içinde olan bir kilise. Surp Asdvadzadzin, 1830\'da Papa VIII. Pius\'un bir papalık belgesiyle kurulan İstanbul Ermeni Katolik Başpiskoposluğu\'nun ana kilisesi.\n\n'
        'İstanbul\'un aynı bölgesinde üç farklı Katolik katedrali var ve bunlar birbirine karıştırılmamalı: Latin ayinini izleyen Saint Esprit Katedrali, Rum Katolik ayininin Aya Triada Kilisesi ve Ermeni Katolik ayininin bu katedrali. Yani Beyoğlu\'nda birkaç sokak arasında, aynı inancın üç farklı geleneği yan yana yaşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Asdvadzadzin Ermeni Katolik Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Asdvadzadzin_Ermeni_Katolik_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: St. Mary of Sakızağaç Cathedral',
        'https://en.wikipedia.org/wiki/St._Mary_of_Sak%C4%B1za%C4%9Fa%C3%A7_Cathedral',
      ),
    ],
  ),
  'osm-w163232377': UzunHikaye(
    metin:
        'Beşiktaş\'ın Akat Mahallesi\'nde, 48.000 metrekarelik bir alanda, sanatçılara adanmış bir park var: Cüneyt Arkın Sanatçılar Parkı. Burada sanatın farklı dallarında önemli eserler vermiş 250 sanatçının büstleri, kabartmaları ve sağ el izleri bulunuyor.\n\n'
        'Parkın eski adı yalnızca Sanatçılar Parkı\'ydı. Türk sinemasının oyuncusu Cüneyt Arkın\'ın ölümünün hemen ardından, onun anısına Beşiktaş Belediye Meclisi kararıyla adı Cüneyt Arkın Sanatçılar Parkı olarak değiştirildi.\n\n'
        'Parkın içinden 1,5 kilometrelik Alman Deresi Yürüyüş Parkı geçiyor; yani burası hem yürüyüş hem de sanatçıları anma yeri. Bölümlerinin adları bile sanatla ilgili: Sanat Meydanı, Yedi Sanat Meydanı, Hayal Bahçesi, Sanat Bulvarı, Yeşilçam Sokağı ve Gülizar Sokak. Bir amfitiyatro ve sanat duvarı, müzik ritimli bir havuz, imza günleri için bir alan, bir çocuk bahçesi ve bir sanat kafeteryası da var.\n\n'
        'Park, yıllar içinde EtilerFest, PSM Caz Festivali, Bir Sıcak Aralık ve Farmina Pati Festivali gibi etkinliklere ev sahipliği yaptı. Yürürken el izlerinin arasında sevdiğin bir sanatçının izini aramak, bu parkta yapılabilecek güzel şeylerden biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cüneyt Arkın Sanatçılar Parkı',
        'https://tr.wikipedia.org/wiki/C%C3%BCneyt_Ark%C4%B1n_Sanat%C3%A7%C4%B1lar_Park%C4%B1',
      ),
    ],
  ),
  'osm-w309191786': UzunHikaye(
    metin:
        'Eyüpsultan\'da, Zalpaşa Caddesi üzerinde, beş yüz yılı aşkın bir cami duruyor: Cezeri Kasım Paşa Camii. Onu 1515\'te Cezerizade Nişancı Kasım Paşa yaptırdı. Paşanın Cağaloğlu\'nda ve Selanik\'te de birer camisi, Selanik\'te bir imareti, Bursa\'da da bir medresesi ve hamamı vardı.\n\n'
        'Cami, tuğla hatıllı kesme taştan yapılmış; tek, sağır bir kubbeyle örtülü. Önünde üç kubbeli bir revak var. Tek minaresi ve bir şadırvanı bulunuyor; kıble yönünde küçük bir hazire yer alıyor.\n\n'
        'Ama bu caminin en heyecanlı hikâyesi bir çini panoya ait. İstanbul\'da sayısı az olan Kâbe tasvirli çini panolardan biri, caminin kıble yönünde, mihrabın sağında duruyordu. 2003\'te çalındı ve yurt dışına kaçırıldı. Üç yıl sonra, 2006\'da, İngiltere\'de bir müzayedede satılırken fark edildi; gerekli girişimlerle Türkiye\'ye geri getirildi.\n\n'
        'Bugün asıl pano Vakıflar Genel Müdürlüğü Müzesi\'nde sergileniyor; camideki boş kalan yerine bir kopyası asıldı. Yani camiyi ziyaret edenler panonun kopyasını, müzeyi ziyaret edenler ise asıl panoyu görüyor. Kaynağa göre cami 2023 itibarıyla onarım kapsamına alındı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cezeri Kasım Paşa Camii (Eyüpsultan)',
        'https://tr.wikipedia.org/wiki/Cezeri_Kas%C4%B1m_Pa%C5%9Fa_Camii_%28Ey%C3%BCpsultan%29',
      ),
    ],
  ),
  'osm-w314677393': UzunHikaye(
    metin:
        'Fatih\'teki Reşat Nuri Sahnesi, İstanbul Şehir Tiyatroları\'nın sahnelerinden biri.\n\n'
        'Sahne, Muhsin Ertuğrul\'un tiyatroyu geniş halk kitlelerine ulaştırma çabalarının bir parçası olarak açılan sahnelerden biri. 1961\'de "Fatih Tiyatrosu" adıyla açıldı; bugün "Fatih Reşat Nuri Sahnesi" adıyla anılıyor. Yani bu sahne, tiyatroyu daha geniş kitlelere ulaştırma düşüncesinin bir ürünü.\n\n'
        'Sahnenin yakın tarihi bir yenilenme hikâyesi. İstanbul Büyükşehir Belediyesi 2024\'te, binanın yeniden yapılması, teknik altyapısının güçlendirilmesi ve depreme dayanıklı hâle getirilmesi için bir proje başlattı. Yeniden yapım için temel atma töreni 21 Mart 2024\'te yapıldı. Temmuz 2025\'te yenileme çalışmalarının ilk aşamasının tamamlandığı açıklandı. Proje bittiğinde sahnenin yeniden Şehir Tiyatroları bünyesinde hizmet vermesi planlanıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fatih Reşat Nuri Sahnesi',
        'https://tr.wikipedia.org/wiki/Fatih_Re%C5%9Fat_Nuri_Sahnesi',
      ),
    ],
  ),
  'osm-n5112750825': UzunHikaye(
    metin:
        'Balat\'ta, Hoca Çakır Caddesi üzerinde, ardında bina olmayan bir kapı ve birkaç dış duvar duruyor. Bunlar, bir zamanlar burada bulunan Kasturya Sinagogu\'ndan geriye kalanlar.\n\n'
        'Sinagogu, bugün Yunanistan\'ın Makedonya bölgesinde bulunan Kastorya kentinden gelen birkaç Sefarad Yahudi ailesi kurdu; adı da bu kentten geliyor. Ne zaman yapıldığı kesin bilinmiyor, ama Fatih Sultan Mehmed döneminde yapıldığı sanılıyor.\n\n'
        'Kapının üstündeki yazıt, sinagogun geçmişinden iki tarih veriyor: 1893\'te ana binanın, 1865\'te de midraş denen din okulunun onarıldığını söylüyor.\n\n'
        'Ahşap bina 1937\'de terk edildi ve zamanla yıkılarak bugüne ulaşamadı. Ayakta kalan son parça olan avlu kapısı da 21 Mart 2021\'de kimliği belirsiz kişiler tarafından ateşe verildi.\n\n'
        'Sokaktan geçerken bu kapıya bakmak, artık var olmayan bir ibadet yerinin hikâyesini hatırlamak demek.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kasturya Sinagogu',
        'https://tr.wikipedia.org/wiki/Kasturya_Sinagogu',
      ),
    ],
  ),
  'osm-w308038550': UzunHikaye(
    metin:
        'Silivrikapı\'da, Cambaziye Mahallesi\'nde, dış duvarları Silivrikapı Caddesi boyunca uzanan bir Mimar Sinan camisi duruyor: Hadım İbrahim Paşa Camii.\n\n'
        'Camiyi Hadım İbrahim Paşa 1551\'de Mimar Sinan\'a yaptırdı. Yapı aslında bir külliye olarak tasarlandı, ama bugüne yalnız camisi ulaştı. Yaptıran paşa da caminin yanındaki açık türbede yatıyor.\n\n'
        'Kesme taş ve tuğladan yapılan cami, kare planlı, kübik bir yapı. Kubbenin tromplarının dayandığı payanda duvarları ve petek pencereli kasnağı, yapının dikkat çeken ayrıntıları. Minare yapıya bitişik; çeşme de duvara bitişik.\n\n'
        'Caminin içindeki en özel parça, mavi-beyaz çinileriyle süslenmiş mihrabı. Minber ve müezzin mahfili mermerden. Beş kubbeli, altı sütunlu son cemaat yerinin revak araları bugün alüminyumla kapatılmış.\n\n'
        'Avluya üç kapıyla giriliyor. Cami 2007\'de onarıldı ve bakımdan geçti; bugün ibadete açık.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hadım İbrahim Paşa Camii',
        'https://tr.wikipedia.org/wiki/Had%C4%B1m_%C4%B0brahim_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w165521220': UzunHikaye(
    metin:
        'Karaköy\'de, alt katında tonozlu dükkânlar bulunan küçük, iki katlı bir cami var. Adı, yaptıranının hayatını taşıyor: Makbul İbrahim Paşa Camii.\n\n'
        'Camiyi 1536\'da Osmanlı sadrazamı Pargalı İbrahim Paşa yaptırdı. Paşanın yaşarken lakabı "Makbul", yani "sevilen, gözde" idi. Ölümünden sonra ise "Maktul", yani "öldürülmüş" İbrahim Paşa diye anılmaya başlandı. Cami de bu iki adı taşıyor: Makbul İbrahim Paşa Camii ve Maktul İbrahim Paşa Camii. Bugün Karaköy Pargalı İbrahim Paşa Camii diye de biliniyor.\n\n'
        'Cami, bugüne ulaşana kadar birçok kez yangın geçirdi ve onarıldı. Son olarak Cumhuriyet\'in ilk yıllarında bir yangın geçirdi ve yeniden onarıldı. Bugünkü hâlini 1900\'lerin başında aldı.\n\n'
        '225 metrekarelik bir arsa üzerindeki cami, iki katlı, taştan bir yapı. Tek şerefeli minaresi ahşap. 1990\'da süslemeleri betonla yenilendi. Caminin altındaki tonozlu dükkân gözleri, Karaköy\'ün ticaret hayatıyla iç içe bir yapı olduğunu gösteriyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Makbul İbrahim Paşa Camii',
        'https://tr.wikipedia.org/wiki/Makbul_%C4%B0brahim_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1114885979': UzunHikaye(
    metin:
        'Bahçelievler\'in Çobançeşme Mahallesi\'nde, E-5 otoyolu ile Basın Ekspres Yolu\'nun kesiştiği yerde, Roma döneminden kalma bir köprü duruyor: Çobançeşme Köprüsü. Adını, yanındaki Çoban Çeşmesi\'nden alıyor.\n\n'
        'Köprünün ne zaman ve kim tarafından yapıldığı bilinmiyor. Ama tamamen kesme taştan yapılmış; altı kemerli gözü var. En büyük kemerin açıklığı 3,5 metre. Köprü 38,85 metre uzunluğunda ve 4,25 metre genişliğinde.\n\n'
        'Bu köprünün bugünkü hâli, şehrin hızla büyümesinin bir hikâyesi. Bir zamanlar Ayamama Deresi\'nin üzerinde duruyordu; ama yol yapımı sırasında derenin yatağı değiştirildi ve köprünün dereyle bağı koptu. Yani bugün altından su akmayan bir köprü.\n\n'
        'Bir uyarı da gerekli: köprü bugün otoyol kavşağının ortasında kaldığı için kaynağa göre yaya olarak ulaşmak mümkün değil. Bu yüzden onu yakından görmek yerine, ancak uzaktan, kavşağın kenarından fark etmek mümkün olabilir. Yine de yüzyıllardır ayakta duran bu taş kemerler, İstanbul\'un otoyollarının arasında saklı kalmış eski izlerden biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çobançeşme Köprüsü',
        'https://tr.wikipedia.org/wiki/%C3%87oban%C3%A7e%C5%9Fme_K%C3%B6pr%C3%BCs%C3%BC',
      ),
    ],
  ),
  'osm-w468653131': UzunHikaye(
    metin:
        'Esenler\'in Havaalanı Mahallesi\'nde geniş bir park var: Esenler Bölge Parkı. Arazisinin hikâyesi, bir askerî kışladan bir şehir parkına uzanıyor.\n\n'
        'Parkın yeri, eskiden Metris Kışlası\'nın bir parçasıydı. Kışlanın bu bölümü devralındıktan sonra arazi 2009\'da Kurban Bayramı için kurban pazarı olarak kullanıldı. 2010\'da parkın temeli atıldı ve 2011\'de, ilçe belediye başkanı Mehmet Tevfik Göksu, dönemin İstanbul Büyükşehir Belediye Başkanı Kadir Topbaş ve dönemin başbakanı Recep Tayyip Erdoğan\'ın katıldığı bir törenle açıldı. Parkın yaklaşık 3 milyon liraya mal olduğu tahmin ediliyor.\n\n'
        '15 Temmuz Millet Bahçesi açılana kadar, Esenler\'in en büyük parkıydı. Bugün parkta iki futbol sahası var; bunlardan biri 2019\'da bir basketbol sahasının yerine yapıldı.\n\n'
        'Parkın bir de gerçekleşmeyen bir planı var. Metris Kışlası\'nın kalan kısmına bir kent ormanı yapılması planlanmıştı. Ama 2016\'da devralınan bu araziye 15 Temmuz Mahallesi adıyla konutlar yapıldı ve kent ormanı hiçbir zaman hayata geçmedi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Esenler Bölge Parkı',
        'https://tr.wikipedia.org/wiki/Esenler_B%C3%B6lge_Park%C4%B1',
      ),
    ],
  ),
  'osm-w330345672': UzunHikaye(
    metin:
        'Sultanahmet Mahallesi\'nde, yüksek bir kat üzerine kurulmuş bir Mimar Sinan camisi var: Kapı Ağası Camii. Onu, sarayın Babüssaade Ağası, yani kapı ağası Mahmud Ağa, Mimar Sinan\'a yaptırdı. Yapının Farsça kitabesine göre cami 1553\'te yapıldı.\n\n'
        'Mahmud Ağa yalnız camiyi değil, yanına bir çeşme ve bir sıbyan mektebi de yaptırdı. Kendisi de caminin haziresinde gömülü.\n\n'
        'Caminin kaderi yangınlarla şekillendi. 1766 ve 1825\'teki yangınlarda zarar gördü ve her ikisinden sonra yeniden yapıldı. Kaynağa göre bu yeniden yapımlar yüzünden cami özgün mimari karakterini büyük ölçüde yitirdi. Yani bugün gördüğün yapı, Sinan\'ın planının yangınlardan sonra yeniden kurulan bir yorumu.\n\n'
        'Cami fevkani, yani zeminden yükseltilmiş bir planla yapılmış. Duvarları kesme taştan, dışı sıvalı; üstü kiremit çatıyla örtülü ve tek minareli.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kapı Ağası Camii',
        'https://tr.wikipedia.org/wiki/Kap%C4%B1_A%C4%9Fas%C4%B1_Camii',
      ),
    ],
  ),
  'osm-n4630953457': UzunHikaye(
    metin:
        'Kadıköy\'ün Göztepe semtinde, Taş Mektep Sokağı\'nda bir sinagog var: Caddebostan Sinagogu. Kaynağa göre İstanbul\'un Anadolu yakasındaki en kalabalık cemaatli sinagog.\n\n'
        'Sinagogu Albert Arditi tasarladı ve 1954\'te tamamlandı. Yapılmasının nedeni, bölgede artan Yahudi nüfusuydu. İngilizce kaynağa göre sinagog, Hahambaşılığın Türk makamlarına yaptığı başvuruyla 1 Nisan 1961\'de faaliyete geçti.\n\n'
        'Yani bu sinagog, 20. yüzyılın ortasında İstanbul\'un Anadolu yakasına, özellikle Caddebostan ve Göztepe çevresine yerleşen Yahudi ailelerin buluşma yeri olarak doğdu.\n\n'
        'Sinagog bugün hâlâ etkin. Ziyaret etmek ya da dualara katılmak isteyenler, Hahambaşılık ile iletişime geçerek bunu yapabiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Caddebostan Synagogue',
        'https://en.wikipedia.org/wiki/Caddebostan_Synagogue',
      ),
    ],
  ),
  'osm-w1321856803': UzunHikaye(
    metin:
        'Boğaziçi\'nde, Anadoluhisarı\'nın biraz kuzeyinde, eski bir yalı duruyor: Amcazade Hüseyin Paşa Yalısı. 1699\'da yapılan bu yalı, kaynağa göre İstanbul\'un en eski konutu.\n\n'
        'Yalı, Köprülü ailesinden Sadrazam Amcazade Hüseyin Paşa için yapıldı. Bu evin tarihî bir önemi de var: Karlofça Antlaşması\'nın taslakları bu yalıda hazırlandı.\n\n'
        'Yalı başlangıçta çok daha büyük bir yapı topluluğuydu. Harem ve selamlık olmak üzere iki bölümden oluşuyordu; aralarında bir bahçe vardı. Bugün yalnız selamlık bölümüne ait divanhane ayakta.\n\n'
        'Haremin ne olduğunu ancak eski fotoğraflardan biliyoruz. Fotoğraflara göre harem iki katlı, iki sofalı ve 15-20 odalı bir yapıydı. 1877-1878 Osmanlı-Rus Savaşı sırasında buraya yerleştirilen göçmenler yüzünden harap oldu.\n\n'
        'Yani bugün Boğaz\'dan geçerken gördüğün divanhane, üç yüz yılı aşkın bir geçmişin ve bir zamanlar çok daha büyük bir yapı topluluğunun son parçası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Amcazâde Yalısı',
        'https://tr.wikipedia.org/wiki/Amcaz%C3%A2de_Yal%C4%B1s%C4%B1',
      ),
    ],
  ),
  'osm-w237833975': UzunHikaye(
    metin:
        'Üsküdar\'ın Salacak Mahallesi\'nde, apartmanların arasında kalmış bir cami var: Salacak Fatih Camii. Kaynağa göre onu İstanbul\'u fetheden padişah, Fatih Sultan Mehmed yaptırdı ve cami 1453\'te, yani fetih yılında yapılıp aynı yıl ibadete açıldı. Bu bilgi doğruysa, burası Osmanlı\'nın İstanbul\'daki en erken camilerinden biri olmalı.\n\n'
        'Cami önce yalnız başına yapıldı; çeşmesi sonradan eklendi. Zamanla harap olunca, 1753\'te Sultan I. Mahmud onu onarttı. Daha sonra da çeşitli onarımlardan geçti.\n\n'
        'Yaptıranı Fatih Sultan Mehmed, kendi adını taşıyan Fatih Sultan Mehmed Türbesi\'nde yatıyor.\n\n'
        'Cami, aynı mahalledeki İmrahor Camii\'ne yakın; Salacak\'ta yapılacak kısa bir yürüyüşte ikisini birlikte görmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Salacak Fatih Camii',
        'https://tr.wikipedia.org/wiki/Salacak_Fatih_Camii',
      ),
    ],
  ),
  'osm-w1033475892': UzunHikaye(
    metin:
        'Sultangazi\'nin Cebeci Mahallesi sınırlarında, Alibeyköy Barajı\'nın havzasında, bir Mimar Sinan su kemeri duruyor: Güzelce Kemeri. Gözlüce Kemeri ya da Cebeciköy Kemeri diye de biliniyor.\n\n'
        'Kemer 29,5 metre yüksekliğinde ve 155 metre uzunluğunda. Altta 8, üstte 11 gözü var. Duvarları en altta 5,4 metre, üstte 2,6 metre kalınlığında; tamamen kesme taştan yapılmış.\n\n'
        'Bu kemerin ilginç bir kaderi var. Bugün neredeyse yarısına kadar baraj gölünün suları içinde kalıyor. Ama bu, onu korumuş da olabilir: kaynağa göre yakın çevresinde yerleşim olmadığı ve yarısına kadar su içinde kaldığı için bugün tahrip olma tehlikesi en düşük seviyede. Kemer, yapıldığı 16. yüzyılın mimari özelliklerini bozulmadan korumayı başarmış.\n\n'
        'Onu yakından görmek isteyenler için bir ipucu: kaynağa göre kemer, yaz aylarında baraj gölünün suları çekildiğinde yakından incelenebiliyor. Aynı havzada, yine Sinan\'ın eseri olan Mağlova Kemeri de bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Güzelce Kemeri',
        'https://tr.wikipedia.org/wiki/G%C3%BCzelce_Kemeri',
      ),
    ],
  ),
  'osm-n13231578877': UzunHikaye(
    metin:
        'Mersin\'in yaklaşık 30 kilometre batısında, Mezitli\'nin Cemilli Mahallesi\'nin doğusunda, Toros Dağları\'nın eteklerinde küçük bir Orta Çağ kalesi duruyor: Cemilli Kalesi, öbür adıyla Kaleburnu Kalesi. İngilizce kaynak onu bir kale ya da bir gözetleme kulesi olarak tanımlıyor.\n\n'
        'Kale 540 metre yükseklikte. Hem köye hem de Mersin\'i Fındıkpınarı\'na bağlayan yola bakıyor. Bu konum, onun neden yapıldığını da açıklıyor: kaynağa göre muhtemelen kuzeye giden yolu denetlemek için yapıldı.\n\n'
        'Kalenin asıl adı bilinmiyor. Bugünkü iki adı, Cemilli ve Kaleburnu, Türkçe adlar; asıl adını kimin, ne zaman verdiği ise unutulmuş.\n\n'
        'Bugün kalenin büyük kısmı yıkılmış. Ama çevresinde kırık seramik parçaları bulunuyor ve bu parçalar Bizans, Selçuklu ve Osmanlı dönemlerine ait. Yani bu küçük kale, farklı uygarlıkların ardı ardına geçtiği bir yolun üzerinde, yüzyıllarca kullanılmış olabilir. Toroslar\'ın eteklerinde, manzaraya ve tarihe birlikte bakan bir yürüyüş durağı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kaleburnu Kalesi',
        'https://tr.wikipedia.org/wiki/Kaleburnu_Kalesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Cemilli Castle',
        'https://en.wikipedia.org/wiki/Cemilli_Castle',
      ),
    ],
  ),
  'osm-w601313633': UzunHikaye(
    metin:
        'Boğaz\'ın kuzeyinde, Yeniköy\'de, Köybaşı Caddesi üzerinde bir sinagog var: Yeniköy Sinagogu, öbür adıyla Tiferet İsrael Sinagogu.\n\n'
        'Sinagogun yapılışına dair bir rivayet var. Anlatılana göre, 19. yüzyılda, İngilizce kaynağa göre bu yüzyılın sonlarında, Abraham Salomon Camondo tarafından yaptırıldı. Kaynak bunu kesin bir bilgi olarak değil, bir rivayet olarak veriyor.\n\n'
        'Sinagogun hikâyesinde bir yeniden doğuş da var. Bölgeye yeniden taşınan Yahudi aileler, yani artan Yahudi nüfusu sayesinde sinagog yenilendi ve yeniden dualara açıldı.\n\n'
        'Bugün sinagog yalnızca Şabat ayinleri için açılıyor. Köybaşı Caddesi\'nde 132 numarada bulunan yapıyı, Yeniköy\'de Boğaz kıyısı boyunca yapılan bir yürüyüşte dışarıdan görmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yeniköy Sinagogu',
        'https://tr.wikipedia.org/wiki/Yenik%C3%B6y_Sinagogu',
      ),
      HikayeKaynagi(
        'Wikipedia: Yeniköy Synagogue',
        'https://en.wikipedia.org/wiki/Yenik%C3%B6y_Synagogue',
      ),
    ],
  ),
  'osm-w1282378824': UzunHikaye(
    metin:
        'Sarıyer\'in İstinye Mahallesi\'nde, bir denizcinin yaptırdığı bir cami var: Osman Reis Camii. Onu, derya reislerinden El-Hac Osman bin Abdullah 1645\'te, yanındaki bir mektep binasıyla birlikte yaptırdı. Mektep bugüne ulaşmadı. Yaptıran Osman Reis caminin haziresinde gömülü.\n\n'
        'Cami yıllar içinde birçok kez onarıldı. Ama bugünkü hâlini 20. yüzyılın başında aldı. Harim kapısının üzerindeki tarihe göre, 1903-1904\'te Ahmed Afif Paşa camiyi mimar Alexandre Vallaury\'ye eklektik üslupta yeniden yaptırdı.\n\n'
        'Bugünkü cami kare planlı, ahşap çatılı ve kâgir bir yapı. Geniş saçaklı, camekânlı bir girişi var; minaresi sağ tarafında. İçerideki süslemeler ilginç: kalem işleri, uzaktan çini gibi görünecek biçimde yapılmış.\n\n'
        'Yani 17. yüzyılda bir denizcinin yaptırdığı mütevazı bir cami, yaklaşık iki buçuk yüzyıl sonra Vallaury\'nin elinde yeni bir yüz kazandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Osman Reis Camii',
        'https://tr.wikipedia.org/wiki/Osman_Reis_Camii',
      ),
    ],
  ),
  'osm-w330938448': UzunHikaye(
    metin:
        'Kumkapı\'da bir Ermeni kilisesi var: Surp Harutyun Kilisesi. Hikâyesi, bir ibadethanenin kiliseye dönüşmesi ve zanaatkârların kendi paralarıyla onu yeniden yapmasıyla şekilleniyor.\n\n'
        '1832\'de padişah fermanıyla yapılan bir ibadethane, Harutyun Amira Bezciyan\'ın çabalarıyla kiliseye dönüştürüldü. Daha sonra, darphane ustaları kendi aralarında para topladı ve 1855\'te Surp Harutyun yeniden yapıldı. Kilise, İstanbul Ermeni Patriği III. Hagopos Seropyan tarafından ibadete açıldı. Yani bu kilise, darphanede çalışan zanaatkârların emeği ve birikimiyle ayakta duruyor.\n\n'
        'Sonra, İstanbul Ermeni Patriği Madteos İzmirliyan döneminde, Hovhannes ve Mıgırdiç Esayan kardeşler kiliseyi kâgir olarak yeniden yaptı.\n\n'
        'Kaynak, 1915\'ten sonra kilisenin cemaatinin küçüldüğünü ve ziyaretçilerin azaldığını yazıyor. Kilise bugün hâlâ ibadete açık.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Harutyun Ermeni Kilisesi (Fatih)',
        'https://tr.wikipedia.org/wiki/Surp_Harutyun_Ermeni_Kilisesi_%28Fatih%29',
      ),
    ],
  ),
  'osm-w235498056': UzunHikaye(
    metin:
        'Kadıköy\'de bir Ermeni Apostolik kilisesi var: Surp Takavor Kilisesi. Geçmişi, bilinen ilk kaydından da eskiye uzanıyor olabilir.\n\n'
        'İngilizce kaynağa göre kilisenin ilk kez 17. yüzyılda yapıldığı düşünülüyor; ama onun hakkındaki en eski kayıt 1722 tarihli. O zaman Surp Asdvadzadzin adıyla biliniyordu. Daha sonra yeniden yapıldı ve 4 Temmuz 1814\'te yeniden açıldı; İngilizce kaynağa göre bu yeniden yapımı Harutyun Amira Nordukyan finanse etti.\n\n'
        'Kilise zorluklarla dolu bir yüzyıl geçirdi. 1840 depreminde hasar gördü. Kaynaklar sonrasını biraz farklı anlatıyor: Türkçe kaynağa göre kilise onarıldıktan sonra yandı ve 1855\'te kâgir olarak yeniden yapıldı; İngilizce kaynağa göre ise Erzurumlu Hacı Garabet Ağa Muradyan tarafından onarıldı. Her iki kaynak da kilisenin 1858\'de yeniden açıldığını söylüyor. Bugünkü adı Surp Takavor da o zaman verildi.\n\n'
        'Yakın tarihte kilise yeniden yenilendi. 2006\'da onarılıp İstanbul Ermeni Patriği II. Mesrob tarafından ibadete açıldı. 2007\'de çan kulesi yeniden yapıldı ve son onarımını 2011\'de gördü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Takavor Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Takavor_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Surp Takavor Church',
        'https://en.wikipedia.org/wiki/Surp_Takavor_Church',
      ),
    ],
  ),
  'osm-w733808427': UzunHikaye(
    metin:
        'Üsküdar\'ın Aziz Mahmud Hüdayi Mahallesi\'nde, apartmanların arasında kalmış bir cami var: Ahmed Çelebi Camii. Onu, dönemin hayırseverlerinden Ahmed Çelebi yaptırdı. Yapımına 1566\'da başlandı ve bir yıl sonra, 1567\'de ibadete açıldı. Ahmed Çelebi mihrabın önünde gömülü.\n\n'
        'Caminin hikâyesinde yangınlar önemli bir yer tutuyor. Cami 1771\'de ve yalnızca 25 yıl sonra, 1796\'da yine yandı; her seferinde yeniden yapıldı. Yani bugün gördüğün yapı, iki kez küllerinden doğmuş bir cami.\n\n'
        'Bu caminin bir de mahalleyle güçlü bir bağı var. Bulunduğu bölge, 2008\'deki düzenlemeye kadar Ahmed Çelebi Mahallesi diye anılıyordu; yani bir hayırseverin adı, yüzyıllar boyunca bir mahallenin adı olarak yaşadı.\n\n'
        'Cami, Aziz Mahmud Hüdayi Camii\'ne çok yakın; ikisini aynı kısa yürüyüşte görmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ahmed Çelebi Camii',
        'https://tr.wikipedia.org/wiki/Ahmed_%C3%87elebi_Camii',
      ),
    ],
  ),
  'osm-w330653600': UzunHikaye(
    metin:
        'Topkapı Meydanı\'nda, fetih yılından kalma bir cami var: Bayezid Ağa Camii, öbür adıyla Arabacı Bayezid Ağa Camii. Onu, İstanbul\'un fethinden hemen sonra, 1453\'te Fatih Sultan Mehmed\'in sekbanbaşısı Bayezid Ağa yaptırdı. Yani bu cami, Osmanlı\'nın şehre girdiği yılın hatırasını taşıyor.\n\n'
        'Bayezid Ağa\'nın mezarı caminin kıble tarafında bulunuyor.\n\n'
        'Cami zamanla harap oldu ve kullanılamaz hâle geldi. 1954-1957 arasında cemaatin yardımlarıyla yeniden yapıldı. Bu yeniden yapımda duvarlar taş ve tuğladan, tavan betondan, çatı kiremitten yapıldı. Kadınlar bölümü ve müezzin mahfili var; kürsü ve minber ahşap, mihrap ise sarkıtlı, yani mukarnaslı süslemeli.\n\n'
        'Avludaki şadırvanda, tarihî değeri olan bir abdest teknesi bulunuyor; yani yeniden yapılan caminin yanında eski dönemden kalan bir parça hâlâ duruyor.\n\n'
        'Caminin tam karşısında Gazi Ahmed Paşa Camii\'nin külliyesi var. Topkapı\'da yapılacak kısa bir yürüyüşte bu iki camiyi birlikte görmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bayezid Ağa Camii',
        'https://tr.wikipedia.org/wiki/Bayezid_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1463718222': UzunHikaye(
    metin:
        'Şişli\'de, Abide-i Hürriyet Meydanı\'nda, anıtın yaklaşık 40 metre kuzeybatısında bir türbe duruyor: Mahmud Şevket Paşa Türbesi.\n\n'
        'Mahmud Şevket Paşa, Osmanlı\'nın son dönem sadrazamlarındandı. İkinci Meşrutiyet\'in ilanından sonra İstanbul\'da yönetime karşı çıkan ve 31 Mart Vakası diye bilinen ayaklanmayı, 3. Ordu Komutanı olarak bastırdı. Bu yüzden halk arasında "Hürriyet Kahramanı" diye tanındı.\n\n'
        'Sadrazamlığı yalnızca dört ay sürdü. 11 Haziran 1913\'te bir suikastle öldürüldü. Hükümet, türbesinin, 31 Mart ayaklanmasında ölenlerin anısına yapılan Abide-i Hürriyet Anıtı\'nın hemen yanına yapılmasına karar verdi. Yani paşa, bastırdığı ayaklanmada ölenler için dikilen anıtın yanında yatıyor.\n\n'
        'Türbeyi, Evkaf Nezareti\'nin başmimarı Mimar Kemalettin Bey yaptı ve 1913\'ün sonlarına doğru tamamlandı. Abide-i Hürriyet\'i ziyaret edenler, birkaç adım ötede bu türbeyi de görebilir.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mahmud Şevket Paşa Türbesi',
        'https://tr.wikipedia.org/wiki/Mahmud_%C5%9Eevket_Pa%C5%9Fa_T%C3%BCrbesi',
      ),
    ],
  ),
  'osm-w1364722191': UzunHikaye(
    metin:
        'Sultanahmet Mahallesi\'nde, yakın zamana kadar yalnız bir minaresi ve birkaç duvarı ayakta kalan tarihî bir mescit var: Güngörmez Mescidi. Adı bile gizemli; "gün görmez", yani güneş görmeyen.\n\n'
        'Mescit, Fatih Sultan Mehmed dönemine kadar uzanıyor. Vakıf Tahrir Defteri\'nde "Mahalle-i mescid-i Mehmed Hanu\'ş-şehir bi-Güngörmez" diye kayıtlı olması, onun II. Mehmed döneminden kaldığını gösteriyor.\n\n'
        'Ama mescidin kökü daha da eskiye gidiyor. Osmanlı döneminde bir Bizans yapısından dönüştürüldüğü biliniyor. Ancak bu Bizans yapısının ne olduğu, bir kilise mi, başka bir bina mı olduğu kesin olarak belirlenemedi. Yani bu küçük mescidin temelleri, adı bilinmeyen bir Bizans yapısının hatırasını taşıyor.\n\n'
        'Uzun yıllar boyunca mescitten yalnız minare ve bazı duvar kalıntıları ayakta kaldı. Fatih Belediyesi\'nin başlattığı onarımla mescidin ana yapısı ve minaresi yeniden yapıldı. Mescit, 11 Temmuz 2025\'te kılınan cuma namazıyla yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Güngörmez Mescidi',
        'https://tr.wikipedia.org/wiki/G%C3%BCng%C3%B6rmez_Mescidi',
      ),
    ],
  ),
  'osm-w330787973': UzunHikaye(
    metin:
        'Karagümrük\'te, Sofalı Çeşme Caddesi üzerinde, birkaç adı olan küçük bir cami var: Keçeci Piri Camii. Sarmaşık Mescidi ve Kazasker Abdülkadir Efendi Mescidi diye de biliniyor.\n\n'
        'Caminin kökeni biraz belirsiz. 17. yüzyılda yapıldığı biliniyor, ama kesin yapım tarihi bilinmiyor. Genel olarak onu Keçeci Piri\'nin yaptırdığı biliniyor; ama bazı kaynaklar yaptıranın Kazasker Abdülkadir Efendi olduğunu söylüyor. Caminin ikinci adı da bu yüzden. "Sarmaşık Mescidi" adının nereden geldiği ise kaynakta açıklanmıyor.\n\n'
        'Tamir kitabesine göre cami, II. Abdülhamid döneminde onarıldı.\n\n'
        'Bugünkü cami kâgir ve kiremitle örtülü; tavanı ahşap. Son cemaat yeriyle birlikte yaklaşık 120 metrekarelik bir ibadet alanı var. Minberi, kürsüsü ve mihrabı ahşap. Tek şerefeli bir minaresi var; şadırvan yanındaki binada bulunuyor. Karagümrük\'ün sokaklarında, adının hikâyesini merak ettiren küçük bir mahalle camisi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Keçeci Piri Camii (Fatih)',
        'https://tr.wikipedia.org/wiki/Ke%C3%A7eci_Piri_Camii_%28Fatih%29',
      ),
    ],
  ),
  'osm-w1377881422': UzunHikaye(
    metin:
        'Cankurtaran\'da, Topkapı Sarayı surlarının dışında, bugünkü Kennedy Caddesi üzerinde, bir zamanlar küçük bir mescit vardı: Yedekçiler Mescidi. Bugün burası, kaybolmuş bir yapının yeniden doğmaya çalıştığı bir yer.\n\n'
        'Mescit, Sultan II. Süleyman döneminde, Bostancılar Hastanesi\'nin bir parçası olarak yapıldı.\n\n'
        'Kâgir olarak yapılan mescidin üstü kiremit çatıyla örtülüydü ve tek minaresi vardı.\n\n'
        'Ama mescidin 20. yüzyılı zor geçti. 1930\'larda terk edildi. 1940\'larda minaresiyle birlikte büyük ölçüde yıkıldı. Geriye kalan harap bölümler de Kennedy Caddesi yapılırken tamamen ortadan kaldırıldı.\n\n'
        'Hikâye burada bitmiyor. 2026\'da başlayan inşaatla, mescit tarihî haritalar ve fotoğraflar temel alınarak yeniden yapılıyor. Yani yok olmuş bir yapı, eski fotoğraflardan yola çıkılarak yeniden ayağa kaldırılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yedekçiler Mescidi',
        'https://tr.wikipedia.org/wiki/Yedek%C3%A7iler_Mescidi',
      ),
    ],
  ),
  'osm-w421026097': UzunHikaye(
    metin:
        'Kadıköy\'ün Yeldeğirmeni semtinde, eski Yeldeğirmeni Polis Karakolu\'nun yanında bir cami var: Rasim Paşa Camii. Hikâyesi bir eşin yaptırdığı hayırla başlıyor.\n\n'
        'Camiyi 1902\'de, II. Abdülhamid\'in Bahriye Nazırı Rasim Paşa adına, eşi İkbal Hanım yaptırdı. Cami, II. Mahmud döneminde, 1835-1836\'da Yeldeğirmeni\'ne yapılmış ama harap olmuş bir mescidin yerine kuruldu.\n\n'
        'Semtin adının da bir hikâyesi var ve bu cami o hikâyenin içinde duruyor. Caminin bulunduğu yer, I. Abdülhamid döneminde, semte adını veren yel değirmenlerinin bulunduğu yerlerden biriydi. Yani bugün caminin durduğu yerde, bir zamanlar rüzgârla dönen değirmenler vardı.\n\n'
        'Cami kâgir duvarlı, ahşap çatılı; minaresi de kâgir. Bugün Kadıköy\'ün Kentsel ve Tarihi Sit Alanı içinde kalıyor ve 2012\'de onarıldı. Yeldeğirmeni\'nin eski sokaklarında yürürken, semtin adını veren değirmenlerin hatırasını taşıyan bir durak.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rasim Paşa Camii',
        'https://tr.wikipedia.org/wiki/Rasim_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w1202927901': UzunHikaye(
    metin:
        'Ayvansaray\'da, Ayvansaray Kuyusu Sokağı\'nda, dört yüz elli yılı aşkın bir çeşme duruyor: İskender Bey Çeşmesi, öbür adıyla İskender Paşa Çeşmesi. Onu, Kanlıca Camii\'nde türbesi bulunan İskender Bey yaptırdı.\n\n'
        'Çeşme 1567 ya da 1568\'de yapıldı. Daha sonra yanına Korucu, yani Ayvansaray Mescidi de yapıldı; ama mescit bugüne ulaşmadı. Yani çeşme, yanındaki mescitten daha uzun yaşadı.\n\n'
        'Klasik üsluptaki çeşme kesme küfeki taşından yapılmış; ayna taşı düz mermer. Eski fotoğraflarda üzerinde görülen kitabe bugün yerinde değil.\n\n'
        'Bu çeşmenin güzel bir yeniden doğuş hikâyesi var. 2023\'te yapılan onarımdan sonra teknesi yerine kondu ve suyu yeniden akmaya başladı. Yani yüzyıllar sonra, Ayvansaray\'ın bu sokağında yeniden su akıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İskender Bey Çeşmesi',
        'https://tr.wikipedia.org/wiki/%C4%B0skender_Bey_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-n6271794608': UzunHikaye(
    metin:
        'Beyoğlu\'nda, Haliç\'in kuzeyinde, Şair Ziya Paşa Caddesi üzerinde bir sinagog var: İtalyan Sinagogu. "Kal de los Frankos" adıyla da biliniyor.\n\n'
        'Sinagogu, İstanbul\'un İtalyan Yahudi cemaati, resmî adıyla Comunità Israelitico-Italiana di Istanbul, 19. yüzyılda kurdu. Sinagogun adı da bu cemaatten geliyor.\n\n'
        'Bugün gördüğün bina ise ilk sinagog değil. 1931\'de özgün bina yıkıldı ve yerine Neogotik üslupta yeni bir sinagog yapıldı. Yani bugünkü yapı yaklaşık yüz yıllık; arkasında ise bir önceki yüzyılda başlayan bir cemaat geçmişi var.\n\n'
        'İngilizce kaynağa göre sinagog bugün de bir cemaatin ibadet yeri olarak yaşıyor. Şair Ziya Paşa Caddesi\'nden geçerken, Neogotik üslubuyla bu yapı, İstanbul\'daki İtalyan Yahudi cemaatinin hatırasını taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Italian Synagogue (Istanbul)',
        'https://en.wikipedia.org/wiki/Italian_Synagogue_%28Istanbul%29',
      ),
    ],
  ),
  'osm-w526163616': UzunHikaye(
    metin:
        'Fatih\'te, Cibali\'de, adını taşıyan Üsküplü Caddesi üzerinde küçük bir cami duruyor: Üsküplü Çakır Ağa Camii. Kaynak onu Mimar Sinan\'a ait bir yapı olarak anıyor.\n\n'
        'Caminin birden fazla adı var. Süleyman Çelebi Camii diye de, kısaca Üsküplü Camii diye de biliniyor. Yerini tarif etmenin en kolay yolu ise çevresindeki yapılar: Kadir Has Üniversitesi\'nin hemen arkasında, Unkapanı\'na yakın.\n\n'
        'Bir uyarı da gerekiyor. Aynı Vikipedi maddesi, sözü Eyüpsultan\'ın Defterdar semtindeki başka bir Sinan camisine, Defterdar Camii\'ne getirip onun ayrıntılarını anlatıyor. O yüzden maddedeki 1541 tarihi, minaredeki hokka ve divit, açık türbe gibi ayrıntılar bu caminin değil, Eyüp\'teki yapının bilgileri. Üsküplü Çakır Ağa Camii hakkında kaynağın söyledikleri ise adı, yeri ve Sinan\'la bağıyla sınırlı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Üsküplü Çakır Ağa Camii',
        'https://tr.wikipedia.org/wiki/%C3%9Csk%C3%BCpl%C3%BC_%C3%87ak%C4%B1r_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w307332872': UzunHikaye(
    metin:
        'Ayasofya\'dan Yerebatan Sarnıcı\'na uzanan yolda, adını taşıyan Yerebatan Caddesi üzerinde küçük bir cami var. Üskübiye Mescidi ya da Yerebatan Camii diye biliniyor; Fatih\'in Alemdar Mahallesi\'nde.\n\n'
        'Cami, İstanbul\'un fethinden sonra, II. Mehmed döneminde Mehmet Ağa adında biri tarafından yaptırıldı. Banisi Mehmet Ağa\'nın kabri hâlâ caminin yanında.\n\n'
        'Yapının bitişiğinde bir de sebil bulunuyor: Tavşan Ağa Sebili.\n\n'
        'Caminin geniş gövdeli tek bir minaresi var, üstü kiremit çatıyla örtülü. Yüzyıllar içinde iki onarım kayda geçmiş. Birincisini 1735\'te hattat Şekerzâde Seyyid Mehmed yaptırdı; yani bir yazı ustası, bu küçük mescidin bakımını üstlendi. İkinci onarım 1953\'te yapıldı. Cami bugün de ibadete açık.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Üskübiye Mescidi',
        'https://tr.wikipedia.org/wiki/%C3%9Csk%C3%BCbiye_Mescidi',
      ),
    ],
  ),
  'osm-w51774213': UzunHikaye(
    metin:
        'Kadıköy\'ün Kalamış semtinde, Münir Nurettin Selçuk Caddesi üzerinde, Marmara Denizi\'nin kıyısında uzanan bir park var: Kalamış Atatürk Parkı.\n\n'
        'Parkın içinde futbol, basketbol ve tenis sahaları, çocuk bahçesi ve köpek gezdirme alanı bulunuyor. Çeşitli spor karşılaşmaları da parka kurulan dev ekranlardan izleniyor.\n\n'
        'Parkın yakın geçmişi ise tartışmalarla dolu. Fenerbahçe-Kalamış Yat Limanı\'nın özelleştirilmesiyle birlikte, parkın da yapılaşmaya açılacağı ve yapılacak mendireğin deniz manzarasını kapatacağı endişesi doğdu. Mimarlar Odası ve 32 vatandaş dava açtı; kaynağa göre dava 2024 itibarıyla sürüyordu.\n\n'
        'Kadıköy Belediyesi\'nin park zeminini betonlaştıran bazı uygulamaları da yerel halkın tepkisini çekti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kalamış Atatürk Parkı',
        'https://tr.wikipedia.org/wiki/Kalam%C4%B1%C5%9F_Atat%C3%BCrk_Park%C4%B1',
      ),
    ],
  ),
  'osm-w330646707': UzunHikaye(
    metin:
        'Ayvansaray\'da, Kürkçü Çeşmesi Sokağı\'nda küçük bir cami var: Hacı İsa Camii. Kürkçü Mescidi diye de biliniyor.\n\n'
        'Hikâyesi İstanbul\'un fethinin hemen sonrasına uzanıyor. Yapıyı, II. Mehmed\'in sancaktarı Hacı İsa, 1465-66\'da bir mescit olarak yaptırdı.\n\n'
        'Mescit yaklaşık üç yüz yıl sonra camiye dönüştü. 1742\'de, dönemin sadrazamı Hekimoğlu Ali Paşa onu camiye çevirdi. Ama yapı 1894 İstanbul depreminde yıkıldı ve yeniden inşa edildi; bugün gördüğün bina bu yeniden yapımın ürünü.\n\n'
        'Mihrabı çiniyle kaplı; minber ve kürsü cilalı ahşaptan. Çatısı kiremitle örtülü, tek şerefeli minaresi çimento sıvalı. Banisi Hacı İsa\'nın sade mezarı avluda duruyor. Caminin dış duvarında da adını taşıyan bir çeşme var: Hacı İsa Camii Çeşmesi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hacı İsa Camii',
        'https://tr.wikipedia.org/wiki/Hac%C4%B1_%C4%B0sa_Camii',
      ),
    ],
  ),
  'osm-w312748721': UzunHikaye(
    metin:
        'Fatih\'te, bir zamanlar Sarıgüzel Caddesi denen yolun üzerinde beş yüz yılı aşkın bir cami duruyor: İskenderpaşa Camii.\n\n'
        'Caminin banisi, II. Bayezid\'in vezirlerinden İskender Paşa. Cami 1505\'te yapıldı. Yüzyıllar boyunca çeşitli onarımlar gördü; en sonuncusu 1999 depreminden sonra geldi, çünkü deprem kubbede ve minarede hasar bıraktı.\n\n'
        'Caminin bulunduğu caddenin adı da sonradan değişti. Bu camide ve çevresinde verdiği hizmetler nedeniyle cadde, Mehmed Zahid Kotku\'nun adını aldı ve Mehmed Zahid Kotku Caddesi oldu.\n\n'
        'Yapı kare planlı, tek kubbeli ve tek minareli, kesme taştan. İçi yaklaşık 11 metreye 11 metre. Kıble pencereleri renkli, kürsüsü mermerden; kubbede Nur suresinin 35. ayeti yazılı. Camide derslikler ve bir aşevi de var. Kaynağa göre burada her sabah namazından önce mukabele okunuyor. 360 metrekarelik geniş avlu ise yeni yapılmış.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İskenderpaşa Camii (Fatih)',
        'https://tr.wikipedia.org/wiki/%C4%B0skenderpa%C5%9Fa_Camii_%28Fatih%29',
      ),
    ],
  ),
  'osm-w884689846': UzunHikaye(
    metin:
        'Kadıköy\'de, Acıbadem Caddesi üzerinde, adı başlı başına bir hikâye olan küçük bir çeşme var: Baba-Oğul Çeşmesi.\n\n'
        'Adı, onu yaptıran iki kişiden geliyor. Çeşmeyi Harem Ağası Tayfur Ağa ile onun manevi oğlu Besim Ağa, 1844 ya da 1845\'te birlikte yaptırdı.\n\n'
        'Çeşme bugün ilk yapıldığı yerde değil. 1980\'lerin sonlarında, durduğu yerden alınıp caddenin karşı tarafına taşındı. 2007\'de ise Kadıköy Belediyesi bir restorasyon yaptı.\n\n'
        'Tek yüzlü bir köşe çeşmesi. Küfeki taşından yapılmış; ayna taşı, kitabesi ve alınlığı mermer. Ön cephenin iki yanında birer pilaster, onların hizasında da alınlıkta güneş motifli birer kabartma var. Alınlığın ortasındaki madalyonda bir zamanlar bir tuğra vardı; o tuğra sonradan silinmiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Baba-Oğul Çeşmesi',
        'https://tr.wikipedia.org/wiki/Baba-O%C4%9Ful_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-r20611567': UzunHikaye(
    metin:
        'İstanbul\'un Levent semtinde, yeni bir cami külliyesi var: Barbaros Hayrettin Paşa Camii.\n\n'
        'Adı, Osmanlı denizcisi Barbaros Hayreddin Paşa\'dan geliyor. Barbaros\'un düzensiz denizcilerine "levent" deniyordu; semtin adı da onlardan geliyor. Bu yüzden caminin tasarımında denizcilik ve gemicilik motifleri kullanıldı.\n\n'
        'Tasarımın ilham kaynağı ise Mimar Sinan\'ın Süleymaniye Camii.\n\n'
        'Külliye yalnız bir camiden ibaret değil. Yaklaşık 1000 araçlık yer altı otoparkı, bir atölye, kütüphane, çok amaçlı salon ve yemekhane de içinde. Cami, 20.000 kişiye kadar cemaat alabiliyor.\n\n'
        'Temeli 3 Temmuz 2020\'de atıldı. 35 ay sonra, 12 Mayıs 2023\'te, cuma namazının ardından Cumhurbaşkanı Erdoğan\'ın katıldığı bir törenle açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Barbaros Hayrettin Pasha Mosque',
        'https://en.wikipedia.org/wiki/Barbaros_Hayrettin_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w566346994': UzunHikaye(
    metin:
        'Zeytinburnu\'nun Kazlıçeşme Mahallesi\'nde, İstanbul kara surlarının kapılarından Belgradkapı\'nın tam karşısında bir cami var: Belgradkapı Camii.\n\n'
        'Caminin mimarı Ayfer Mertler. İç ve dış cephelerde turkuaz ve mavi çiniler kullanılmış.\n\n'
        'Cami üç kattan oluşuyor: bodrum, zemin kat ve mahfil. Bodrumda depo ve lavabolar var. Zemin kattaki 42 metrekarelik son cemaat yerinde dört sütun, sütunların arasında da Bursa kemerleri bulunuyor.\n\n'
        'Asıl ibadet alanı olan harim sekizgen planlı ve 166 metrekare; yaklaşık 230 kişi burada namaz kılabiliyor. Harimde altı pencere, üstlerinde de altı yuvarlak mahfil penceresi var. Mihrap, minber ve kürsü mermerden. 35 metrekarelik mahfil ise yaklaşık 48 kişi alıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Belgradkapı Camii',
        'https://tr.wikipedia.org/wiki/Belgradkap%C4%B1_Camii',
      ),
    ],
  ),
  'osm-w355941429': UzunHikaye(
    metin:
        'Büyükçekmece\'de, tepeler ve yeşilliklerle çevrili bir yamaçta, alışılmış cami görüntüsüne hiç benzemeyen bir yapı duruyor. Ne klasik bir kubbe arayın ne de süslü bir cephe. Sancaklar Camii, son yılların dünyada en çok konuşulan camilerinden biri.\n\n'
        'Hikâyesi bir aile isteğiyle başlıyor. Sancaklar ailesi, Büyükçekmece Gölü\'nü gören bir yerde, site evlerinin arasında bir cami yaptırmak istedi. Tasarımı mimar Emre Arolat üstlendi. Cami 1300 metrekarelik bir arsada yaklaşık 700 metrekare yer kaplıyor ve 2012-2013\'te ibadete açıldı.\n\n'
        'Arolat klasik Osmanlı camisinin biçimlerini tekrar etmek yerine, bir ibadet yerinin "özüne" inmeyi denedi. Malzeme, doğa ve ışık yapının asıl dili oldu. Dış cephe ham betondan; yapı çevresindeki tepelerle kaynaşmak üzere düşünüldü.\n\n'
        'İçeri girince bir mağaraya girmiş gibi olursunuz. İbadet alanı basamaklarla aşağı iniyor ve tek süs ışık: kıble duvarı boyunca açılan ince yarıklardan gün ışığı içeri süzülüyor. Kadınlar için ayrı bir giriş ve ayrı bir bölüm de var.\n\n'
        'Bu sade yapı büyük ödüller aldı. 2015\'te ArchDaily\'nin Yılın Dini Yapısı ödülünü, 2018\'de RIBA Uluslararası Mükemmellik Ödülü\'nü kazandı. Tarihçi Mary Beard, BBC\'nin Civilisations belgeselinde onu "modern zamanların en çarpıcı dinî yaratımlarından biri" diye anlattı.\n\n'
        'Orada durduğunuzda basamaklardan inip kıble duvarındaki ışık çizgisine bakın. Tasarımın amacı ibadet için sakin bir ortam yaratmaktı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sancaklar Camii',
        'https://tr.wikipedia.org/wiki/Sancaklar_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Sancaklar Mosque',
        'https://en.wikipedia.org/wiki/Sancaklar_Mosque',
      ),
    ],
  ),
  'osm-r7321116': UzunHikaye(
    metin:
        'Üsküdar iskelesinin hemen güneyinde, deniz kıyısına yakın, iki minareli büyük bir cami duruyor. Halk arasında Yeni Valide Camii, eski adıyla Valide-i Cedid Camii; yani "yeni anne camisi".\n\n'
        'Adını kimin için yapıldığından alıyor. Sultan III. Ahmed bu külliyeyi annesi Emetullah Rabia Gülnuş Sultan\'ın onuruna yaptırdı. Gülnuş Sultan sarayın en güçlü isimlerinden biriydi; oğlundan sonra ikinci sırada geldiği, saray kadınlarını seçebildiği ve devlet işlerine karıştığı anlatılır. Cami, Osmanlı\'da hanedan kadınlarının büyük güç kazandığı "Kadınlar Saltanatı" döneminin sonuna doğru yapıldı ve Üsküdar\'da hanedan kadınlarının yaptırdığı camilerin sonuncusu oldu.\n\n'
        'İnşaat 1708\'de başladı, 1710\'da bitti. Baş mimar Kayserili Mehmed Ağa\'nın yönetiminde yapıldı, ama işteki payının ne kadar olduğu kesin bilinmiyor. Klasik dönemin, "Sinan okulu" denen üslubun bir örneği: kare bir gövde, basık bir ana kubbe, dört yarım kubbe ve ikişer şerefeli iki minare. Şehzade Camii\'nden esinlendiği söylenir.\n\n'
        'Yeni Valide bir camiden fazlası, bir külliye. Hünkâr kasrı, imaret, arasta, sıbyan mektebi, şadırvan, muvakkithane, sokak çeşmesi ve yönetim binaları bir aradaydı. Lale Devri\'nde saray kadınlarının siyasi gücünü ve hayırseverliğini gösteren bir yapı olarak görülür.\n\n'
        'Külliyede Gülnuş Sultan\'ın türbesi de var. Cami uzun süre Üsküdar\'ın simgelerinden biri oldu; şehrin başka yerlerinden gelenler için hem ibadet hem dinlenme yeriydi.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Yeni Valide Mosque',
        'https://en.wikipedia.org/wiki/Yeni_Valide_Mosque',
      ),
    ],
  ),
  'osm-w664978669': UzunHikaye(
    metin:
        'Harbiye\'de, Cumhuriyet Caddesi\'nde yürürken onu fark etmeyebilirsiniz; cephesinin önünü Notre Dame de Sion Fransız Lisesi kapatıyor. Ama avluya girince karşınıza İstanbul\'un ikinci büyük Katolik kilisesi çıkar: Saint Esprit, yani Kutsal Ruh Katedrali. Şehirden büyüğü yalnızca İstiklal Caddesi\'ndeki Sent Antuan.\n\n'
        'Katedrali, 1835-1855 arasında Papa\'nın İstanbul\'daki temsilcisi olan Fransız başpiskopos Julien Hillereau yaptırdı. Mimarı, Ayasofya\'yı da onaran Fossati kardeşlerden Gaspare Fossati. İnşaat 1845\'te başladı, 1846\'da kilise ibadete açıldı. Depremlerde zarar görünce 1865\'te onarıldı. Yapıldıktan sonra Hristiyan halk, o zamana kadar yaşadığı Pera ve Galata\'dan çıkıp kilisenin çevresine yerleşmeye başladı.\n\n'
        'Kilisenin altında bir yeraltı mezarlığı var. Hillereau onu rahibeler ve cemaat için hazırlattı; definler 1920\'lere kadar sürdü. Burada kilisenin kurucusu Hillereau\'nun yanında, Osmanlı sarayının bandosu Mızıka-yı Hümayun\'u kuran İtalyan müzisyen Giuseppe Donizetti de yatıyor.\n\n'
        'Kilisenin bir de sessiz bir iyilik hikâyesi var: 1939-1945 arasında Nazi Almanyası\'ndan kaçıp İstanbul\'a sığınan Yahudilere barınak oldu.\n\n'
        'Avludaki bronz heykel Papa XV. Benedictus\'u gösteriyor. Ati gazetesinin başlattığı bir kampanyayla İtalyan heykeltıraş Quattrini\'ye yaptırıldı ve 11 Aralık 1921\'de açıldı. Heykelin 1980 liralık bedeline son Osmanlı padişahı VI. Mehmed\'in 500 lira bağışladığı iddia edilir.\n\n'
        'Kilisenin çanının baktığı sokağın adı Papa Roncalli Sokağı. 1934-1944 arasında Türkiye\'de görev yapan ve sonradan Papa XXIII. Ioannes olan Angelo Roncalli\'nin anısına konmuş; yerel çevrelerde ona "Türk Papa" denirdi. Katedral, Türkiye\'yi ziyaret eden VI. Paulus, II. Ioannes Paulus, XVI. Benedictus ve Franciscus gibi papaları ağırladı. Son olarak Papa XIV. Leo 28 Kasım 2025\'te buraya geldi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Saint Esprit Katedrali',
        'https://tr.wikipedia.org/wiki/Saint_Esprit_Katedrali',
      ),
      HikayeKaynagi(
        'Wikipedia: Cathedral of the Holy Spirit, Istanbul',
        'https://en.wikipedia.org/wiki/Cathedral_of_the_Holy_Spirit%2C_Istanbul',
      ),
    ],
  ),
  'osm-w526875901': UzunHikaye(
    metin:
        'Fener\'de, Haliç\'e bakan yokuşların arasında, dünyadaki yaklaşık 300 milyon Ortodoks Hristiyanın manevi merkezi sayılan küçük bir kilise var: Aya Yorgi Patrikhane Kilisesi. Ortodoks dünyasında "Fener" kelimesi, doğrudan bu patrikhane anlamına gelecek kadar onunla özdeşleşmiş.\n\n'
        'Patrikhane yaklaşık 1600\'den beri burada. 1453\'ten önce patrikhane kilisesi Ayasofya\'ydı. Kilisenin yerinde önceden Burç Kilisesi adıyla başka bir kilise vardı. Bugünkü yapı 1614\'te inşa edildi, 1720\'de elden geçirildi.\n\n'
        'Bu kadar önemli bir kilisenin neden bu kadar küçük olduğunu merak edebilirsiniz. Osmanlı döneminde gayrimüslimlerin yapılarının camilerden daha küçük ve gösterişsiz olması gerekiyordu. Kilise dışarıdan sade, ama içi zengin bir biçimde süslenmiş.\n\n'
        'İçeride değerli emanetler korunuyor. Bunların en bilineni, İsa\'nın Kudüs\'te bağlanıp kırbaçlandığına inanılan taş. Kilise, Hristiyan şehit Aziz Yorgi\'ye adanmış. Patrik, gerektiğinde Kutsal Perşembe günü burada kutsal yağı (mür) kutsuyor; bu yüzden kiliseye "Büyük Mür\'ün Patrikhane Kilisesi" de deniyor.\n\n'
        'Avluda patrikhane binası, kütüphane ve Aya Haralambos Ayazması var. Kilise Yunanistan\'dan ve başka Ortodoks ülkelerinden gelen hacılar ile turistler tarafından ziyaret ediliyor; girişte sıkı bir güvenlik kontrolü yapılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Aya Yorgi Patrikhane Kilisesi',
        'https://tr.wikipedia.org/wiki/Aya_Yorgi_Patrikhane_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: St. George\'s Cathedral, Istanbul',
        'https://en.wikipedia.org/wiki/St._George%27s_Cathedral%2C_Istanbul',
      ),
    ],
  ),
  'osm-n5081442512': UzunHikaye(
    metin:
        'Haliç\'in güney kıyısında, Cibali\'de, eski bir tütün fabrikası bugün üniversite olarak kullanılıyor. Rezan Has Müzesi bu binanın altında, bin yıllık bir Bizans sarnıcının içinde.\n\n'
        'Müzenin hikâyesi tesadüfle başladı. 2002\'de Kadir Has Vakfı, 19. yüzyılda kurulan ve döneminin en büyük tütün işleme merkezlerinden biri olan Cibali Tütün ve Sigara Fabrikası\'nı üniversite binasına dönüştürmek için onarmaya başladı. Çalışmalar sırasında fabrikanın tütün deposunun temelinde bir Osmanlı hamamı ve bir Bizans sarnıcı bulundu.\n\n'
        'Seferikos Sarnıcı adı verilen bu yapı, Haliç kıyısında surların dışında kalan birkaç Bizans yapısından biri. 11. yüzyılın sonlarına tarihleniyor. 540 metrekarelik alanı, kırk sekiz sütunun taşıdığı yirmi dört kubbeyle örtülü. "Karanlık Çeşme" adıyla da anılıyor. Sarnıç işlevini yitirince fabrikanın tütün deposu oldu, savaş yıllarında erzak ambarı olarak kullanıldı.\n\n'
        'Sarnıcın bulunması bir müze fikrini doğurdu. Kadir Has\'ın isteğiyle, gelini Ahu Has\'ın öncülüğünde müze kuruldu ve Kadir Has\'ın eşi Rezan Has\'ın adını aldı. Mayıs 2007\'de açıldı. Fabrikanın dönüşümü Avrupa Birliği Kültürel Miras Ödülü aldı. Müze, Türkiye\'de arkeolojik bir zemin üzerine kurulmuş az sayıdaki müzeden biri.\n\n'
        'Koleksiyonun yıldızı Urartu takıları. Van çevresinde yaklaşık 250 yıl hüküm süren Urartulara ait yaklaşık 1100 parçalık koleksiyon, Türkiye\'nin bu alandaki en kapsamlılarından biri; 74 parçası kemer. En dikkat çekeni, MÖ 7. yüzyıldan av sahneli geniş bir kemer. Restorasyon sırasında çok ince iki bronz levhanın birlikte işlendiği sıra dışı bir yapım tekniği ortaya çıktı. Koleksiyonda MÖ 7000\'e kadar giden arkeolojik eserler ve tütün fabrikasından kalan belge ve objeler de var.\n\n'
        'Aşağı indiğinizde başınızı kaldırıp kubbelere bakın: üstünüzde bir üniversite, ayaklarınızın altında bin yıllık bir su deposu var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rezan Has Müzesi',
        'https://tr.wikipedia.org/wiki/Rezan_Has_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Rezan Has Museum',
        'https://en.wikipedia.org/wiki/Rezan_Has_Museum',
      ),
    ],
  ),
  'osm-w333931123': UzunHikaye(
    metin:
        'Üsküdar Meydanı\'nda, bir babanın kızı için yaptırdığı bir cami var: Mihrimah Sultan Camii.\n\n'
        'Camiyi Kanuni Sultan Süleyman, Hürrem Sultan\'dan olan kızı Mihrimah Sultan için yaptırdı. Mimarı Mimar Sinan; kaynak onu Sinan\'ın erken dönem eserleri arasında sayıyor.\n\n'
        'Caminin adı, onu yaptıran babadan değil kızından geliyor. Sultanın adı da bir anlam taşıyor: "Mihr-î Mah", Güneş ve Ay demek.\n\n'
        'Yapının en dikkat çekici yanı kubbesinin taşınma biçimi. Ana kubbe, ön cephe dışındaki üç cephede yarım kubbelerle destekleniyor. Yani ana kubbenin yükünü üç yandan yarım kubbeler paylaşıyor; yalnız ön cephede böyle bir destek yok.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mihrimah Sultan Camii (Üsküdar)',
        'https://tr.wikipedia.org/wiki/Mihrimah_Sultan_Camii_%28%C3%9Csk%C3%BCdar%29',
      ),
    ],
  ),
  'osm-n9217099231': UzunHikaye(
    metin:
        'İstanbul Üniversitesi\'nin Vezneciler Kampüsü\'nde, Edebiyat Fakültesi Arkeoloji Bölümü\'nün içinde bir müze var: İstanbul Üniversitesi Rıdvan Çelikel Arkeoloji Müzesi. Kapılarını 1 Temmuz 2019\'da açtı. Müze, adını Rıdvan Çelikel\'den alıyor; kaynak onun kim olduğunu ayrıca anlatmıyor.\n\n'
        'Bu bir üniversite müzesi: üniversitenin öğrencileri müzede etkinlikler düzenliyor ve sergiler hazırlıyor.\n\n'
        'Koleksiyon, Türkiye\'nin farklı bölgelerinden gelen arkeolojik eserlerden oluşuyor ve Neolitik Çağ\'dan Bizans dönemine uzanıyor. Hitit, Frig, Urartu, Lidya, Pers, Helenistik, Roma ve Bizans dönemlerine ait eserler aynı çatı altında.\n\n'
        'Vitrinlerde mücevherler, sikkeler, heykeller ve Anadolu\'nun farklı kültürlerinden başka eserler bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Üniversitesi Rıdvan Çelikel Arkeoloji Müzesi',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_%C3%9Cniversitesi_R%C4%B1dvan_%C3%87elikel_Arkeoloji_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w1377155301': UzunHikaye(
    metin:
        'Küçükçekmece Meydanı\'nda, Fatih Mahallesi\'nde tarihî bir cami duruyor: Fatih Camii.\n\n'
        'Yapının II. Mehmed döneminde inşa ettirildiği biliniyor. Evliya Çelebi de camiyi Seyahatnâme\'sine yazdı. Onun anlatımına göre burası kalabalık bir cemaati olan, tek minareli, kurşun kaplı ve dört kubbeyle örtülü bir çarşı camisiydi.\n\n'
        '1894 İstanbul depremi camiye ciddi hasar verdi. II. Abdülhamid döneminde, Sadrazam Yusuf Ziyaeddin Paşa\'nın emriyle onarıldı.\n\n'
        '1967\'de ise yapı genişletildi. Bu çalışmalarda camiye çeşitli eklemeler yapıldı; ama aynı süreçte özgün minaresi yıkıldı ve yerine betonarme bir minare dikildi. Yani bugünkü cami, Fatih döneminden kalan bir yapının deprem, onarım ve genişletmelerden geçmiş hâli.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fatih Camii, Küçükçekmece',
        'https://tr.wikipedia.org/wiki/Fatih_Camii%2C_K%C3%BC%C3%A7%C3%BCk%C3%A7ekmece',
      ),
    ],
  ),
  'osm-w740107550': UzunHikaye(
    metin:
        'Arnavutköy\'ün Boğazköy İstiklal Mahallesi\'nde, bugün cami olan ama hayatına kilise olarak başlamış bir yapı var: Arnavutköy Boğazköy Camii.\n\n'
        'Yapı, 1924\'teki Türkiye-Yunanistan nüfus mübadelesine kadar bölgenin Rum Ortodoks cemaatinin kilisesiydi. Mübadeleyle Rumlar bölgeden ayrılınca bina işlevsiz kaldı.\n\n'
        'Cumhuriyet döneminde yapı camiye dönüştürüldü. Bu dönüşümde kilisenin çan kulesi kaldırıldı, yerine bir minare yapıldı. Binanın kendisi aynı kaldı; değişen, silüetin en belirgin parçasıydı. Böylece tek bir yapı, iki ayrı cemaatin ibadet yeri oldu. Kaynak, kilisenin adını ve ilk yapım tarihini vermiyor.\n\n'
        'Tarihî cami, 2019\'da kapsamlı bir restorasyondan geçti ve yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arnavutköy Boğazköy Camii',
        'https://tr.wikipedia.org/wiki/Arnavutk%C3%B6y_Bo%C4%9Fazk%C3%B6y_Camii',
      ),
    ],
  ),
  'osm-w498861672': UzunHikaye(
    metin:
        'Arnavutköy\'de, sahil yolunun kenarında, bir babanın oğlunun adını verdiği bir cami var: Tevfikiye Camii. Arnavutköy Camii ve Akıntı Burnu Camii diye de biliniyor.\n\n'
        'Camiyi Sultan II. Mahmud, oğlu Şehzade Tevfik adına yaptırdı. Caminin adı da bu şehzadeden geliyor. Mimarının kim olduğu ise bilinmiyor.\n\n'
        'Yapımı 1832\'de başladı ve cami 1838\'de ibadete açıldı. Yani inşaatı yaklaşık altı yıl sürdü.\n\n'
        'Cami geniş bir avlunun içinde duruyor. Dikdörtgen planlı, kâgir duvarlı ve ahşap çatılı; tek minaresi ve dört giriş kapısı var. Tek şerefeli minaresi kesme taştan. Avlusuyla birlikte toplam alanı 3499 metrekare, ibadet edilen iç alanı ise 287 metrekare.\n\n'
        'Yapının mülkiyeti bugün Vakıflar İdaresi\'ne ait.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tevfikiye Camii',
        'https://tr.wikipedia.org/wiki/Tevfikiye_Camii',
      ),
    ],
  ),
  'osm-w1317515398': UzunHikaye(
    metin:
        'Üsküdar\'ın Valide-i Atik Mahallesi\'nde, bir denizcinin adını taşıyan bir cami var: Murad Reis Camii.\n\n'
        'Camiyi yaptıran, dönemin deniz komutanlarından Koca Murad Reis. Yapımına 1608\'de başlandı ve bir yıllık inşaatın ardından 1609\'da ibadete açıldı.\n\n'
        'Caminin adı zamanla çevresine de yayıldı. Bulunduğu bölge bugün Murad Reis Mahallesi olarak anılıyor. Yani bir denizcinin yaptırdığı cami, bir mahalleye ad verdi.\n\n'
        'Caminin banisi ise İstanbul\'da değil, Rodos\'taki türbesinde gömülü. Yani İstanbul\'da adını bir cami ve bir mahalle taşıyor, mezarı ise Rodos\'ta.\n\n'
        'Cami zamanla harap oldu ve 1973\'te yeniden yapıldı. Bugünkü yapı o yeniden yapımın ürünü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Murad Reis Camii',
        'https://tr.wikipedia.org/wiki/Murad_Reis_Camii',
      ),
    ],
  ),
  'osm-w440300607': UzunHikaye(
    metin:
        'Yenikapı\'da, denize doldurulmuş geniş bir alanın içinde bir park var. Bu park, Yenikapı Meydanı diye bilinen büyük dolgu alanında yer alıyor.\n\n'
        'Meydanın resmî adı İstanbul Metropolü Miting ve Gösteri Alanı. Samatya\'dan Yenikapı\'daki feribot iskelesine kadar uzanan, 673 bin metrekarelik bir alanda denize dolgu yapılarak inşa edildi. Yani bu topraklar birkaç yıl öncesine kadar denizdi.\n\n'
        'Yapımına 2012\'de başlandı, alan 2014\'te kullanıma hazır hâle geldi. Kaynak, meydanın ortalama 1,5 milyon, en fazla 2,5 milyon kişi alabildiğini söylüyor.\n\n'
        'Meydandaki ilk miting 23 Mart 2014\'te, 2014 yerel seçimleri öncesinde Recep Tayyip Erdoğan tarafından düzenlendi. Erdoğan\'ın miting sırasında verdiği bilgiye göre mitinge 2 milyon kişi katıldı; bu sayı onun kendi açıklaması.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yenikapı Meydanı',
        'https://tr.wikipedia.org/wiki/Yenikap%C4%B1_Meydan%C4%B1',
      ),
    ],
  ),
  'osm-w550086138': UzunHikaye(
    metin:
        'Erenköy\'de, Kurtuluş Savaşı komutanlarından birinin evi bugün bir müze: Kâzım Karabekir Paşa Müzesi.\n\n'
        'Bu ev, Musa Kâzım Karabekir\'in İstanbul\'daki evi. Kâzım Karabekir Vakfı evi müzeye dönüştürdü ve müze 2005\'ten beri ziyaretçilere açık.\n\n'
        'Dört katlı müzede 3500 eser sergileniyor ve bunların çoğu kitap. Kitapların yanında paşanın kişisel eşyaları da sergileniyor. Kemanı, madalyaları, üniforması, silahları ve hatıra fotoğrafları burada. Cephede giydiği kar ayakkabıları da var. Çadırına düşen bir şarapnel parçası da sergilenenler arasında.\n\n'
        'Müzede bir de portre var. Bu Kâzım Karabekir portresi, Trabzon\'daki Ermeni yetimler tarafından ona hediye edildi.\n\n'
        'Kaynağa göre müze Salı ve Perşembe günleri 09.30–16.30 arasında, ücretsiz ziyaret edilebiliyor. Gitmeden önce güncel saatleri kontrol etmek iyi olur.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kâzım Karabekir Paşa Müzesi',
        'https://tr.wikipedia.org/wiki/K%C3%A2z%C4%B1m_Karabekir_Pa%C5%9Fa_M%C3%BCzesi',
      ),
    ],
  ),
  'osm-w523880279': UzunHikaye(
    metin:
        'Fatih\'te, Fevzipaşa Caddesi\'nin geçtiği hat üzerinde beş yüz yılı aşkın bir cami var: Dülgerzade Camii. Dülgeroğlu Camii diye de biliniyor.\n\n'
        'Camiyi 1482\'de Dülgerzade Ahmet Şemseddin Efendi yaptırdı. Caminin adı da ondan geliyor.\n\n'
        'Yapının en ilginç özelliği medresenin caminin altında olması.\n\n'
        'Kesme taştan yapılan cami yüzyıllar içinde onarılırken değişti; duvarların yalnız bir kısmı eski hâlini koruyor. 1846-1847\'de yapıya bir son cemaat yeri eklendi, çatıya da modern kiremitler kondu.\n\n'
        'İçeride iki kadınlar mahfili var. Ana kapıdan girince sağdaki merdivenle üst kata çıkılıyor. Üstü kapalı küçük bir avlusu var; avludan aşağı inince abdesthane ve küçük bir mescit daha bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Dülgerzade Camii',
        'https://tr.wikipedia.org/wiki/D%C3%BClgerzade_Camii',
      ),
    ],
  ),
  'osm-w111148008': UzunHikaye(
    metin:
        'Süleymaniye semtinde, Demirtaş Mahallesi\'ndeki Mehmetpaşa Yokuşu\'nda küçük bir cami var: Katip Şemseddin Camii. Cankurtaran Mescidi diye de biliniyor.\n\n'
        'Caminin kesin yapım tarihi bilinmiyor. Kim yaptırdığı konusunda da kaynaklar tam anlaşmıyor. Bir görüşe göre camiyi II. Bayezid döneminde Kâtip Şemsüddin yaptırdı; caminin bugünkü adı da bu görüşten geliyor. Bazı kaynaklar ise yapıyı II. Bayezid\'in sır kâtibi Kâtip Kasım\'a bağlıyor.\n\n'
        'Cami uzun süre harap kaldı. 1982\'de onarılıp yeniden ibadete açıldı.\n\n'
        'Yapı kâgir ve kiremit kaplı düz bir çatıyla örtülü. Tek şerefeli minaresi tuğladan. İç ve dış duvarları çimento sıvalı, tavanı ahşap. Minberi ve kürsüsü ahşap, mihrabı mermer. Açık son cemaat yerinin çatısı ise dört ahşap sütunun üzerinde duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Katip Şemseddin Camii',
        'https://tr.wikipedia.org/wiki/Katip_%C5%9Eemseddin_Camii',
      ),
    ],
  ),
  'osm-w249032274': UzunHikaye(
    metin:
        'Taksim\'de tarihî bir Ermeni kilisesi var: Taksim Surp Harutyun Ermeni Kilisesi.\n\n'
        'Kilisenin ilk ne zaman yapıldığı tam olarak bilinmiyor. Kayıtlara geçen ilk tarih 1846: o yıl kilise yenilendi. 1890\'da ise yıkılma tehlikesi nedeniyle kapatıldı.\n\n'
        'Bugünkü yapı 1895\'ten kalıyor. İstanbul Ermeni Patriği III. Madteos İzmirliyan döneminde, Hovhannes ve Mıgırdiç Esayan kardeşler kiliseyi kâgir olarak yeniden yaptırdı. Yani bugün gördüğün kâgir yapı yaklaşık 130 yıllık. Aynı yeniden yapım sırasında Esayan Ermeni Lisesi de inşa edildi.\n\n'
        'Kaynak, 1915\'ten sonra, kendi ifadesiyle Ermeni Soykırımı\'nın ardından, kilisenin cemaati küçüldü ve ziyaretçi sayısının azaldığını yazıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Harutyun Ermeni Kilisesi (Beyoğlu)',
        'https://tr.wikipedia.org/wiki/Surp_Harutyun_Ermeni_Kilisesi_%28Beyo%C4%9Flu%29',
      ),
    ],
  ),
  'osm-w87522379': UzunHikaye(
    metin:
        'Fatih\'in Muhsine Hatun Mahallesi\'nde tarihî bir mahalle camisi var: Tavaşi Süleyman Ağa Camii.\n\n'
        'Caminin banisi Tavaşi Süleyman Ağa. Kaynak, caminin ne zaman yapıldığını ve Süleyman Ağa\'nın hayatını ayrıca anlatmıyor. Kendisi de caminin hazîresine, yani yanındaki küçük mezarlığa gömüldü. Ancak Süleyman Ağa\'nın kabri günümüze ulaşmadı. Cami onun adını taşımaya devam ediyor, mezarının yeri ise kaybolmuş.\n\n'
        'Yapı kâgir olarak inşa edildi. Tek şerefeli minaresi ahşaptan. Kürsüsü ve mihrabı da ahşap; çatısı kiremitle örtülü.\n\n'
        'Cami, Vakıflar Genel Müdürlüğü tarafından restorasyona alındı. Çalışmalar tamamlandı ve cami 28 Aralık 2018\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tavaşi Süleyman Ağa Camii',
        'https://tr.wikipedia.org/wiki/Tava%C5%9Fi_S%C3%BCleyman_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w588282831': UzunHikaye(
    metin:
        'Üsküdar\'da, üç yüz yılı aşkın geçmişi olan bir Ermeni kilisesi var: Surp Haç Kilisesi.\n\n'
        'Semtteki ilk kilise 1689\'da yapıldı. 1727\'de Ermeni Patriği IX. Hovhannes Golod\'un emriyle yeniden inşa edildi. Sonra 1779, 1781, 1782, 1785, 1790 ve 1808\'de tekrar tekrar onarıldı. Yani otuz yıl içinde altı onarım.\n\n'
        'Asıl büyük değişim Patrik Balatlı III. Garabed zamanında geldi. Kilise bu dönemde daha geniş bir alanda, kâgir olarak yeniden yapıldı. Bu yapımda dönemin önde gelen Ermeni amiraları destek verdi: hassa mimarı Krikor Amira Balyan, Kazaz Harutyun Amira Bezciyan, Harutyun Amira Noradungyan ve Mikayel Amira Pişmişyan.\n\n'
        'Kilise 1892\'de yenilendi, en son 1998\'de onarıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Haç Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Ha%C3%A7_Kilisesi',
      ),
    ],
  ),
  'osm-n5600096372': UzunHikaye(
    metin:
        'Sarıyer\'in Boyacıköy semtinde bir Ermeni kilisesi var: Surp Yerits Mangants Kilisesi.\n\n'
        'Kilise 1840\'ta ahşap olarak yapılıp ibadete açıldı. Yani kilisenin ilk hâli ahşaptı. 1885\'te ise kâgir olarak yeniden inşa edildi; bugün gördüğün yapı o yeniden yapımdan kalıyor.\n\n'
        'Kilisenin avlusunda, onu kuran ve destekleyen hayırseverin mermer mezarı var: Misak Amira Misakyan.\n\n'
        'Kilise vakfının sorumluluğunda bir de mezarlık bulunuyor. Emirgan ile Boyacıköy arasındaki hatta, 18. yüzyıla tarihlenen tarihî Boyacıköy Ermeni Mezarlığı da bu vakfa bağlı. Mezarlık bugün yeni defnlere kapalı.\n\n'
        'Kilise 2005\'te restore edildi ve İstanbul Ermeni Patriği II. Mesrob tarafından yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Yerits Mangants Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Yerits_Mangants_Kilisesi',
      ),
    ],
  ),
  'osm-w551917593': UzunHikaye(
    metin:
        'Kâğıthane Deresi\'nin kenarında bir cami var: Sadabad Camii. Kâğıthane Camii diye de biliniyor.\n\n'
        'Buradaki ilk cami III. Ahmed zamanında yapıldı. III. Selim ve I. Mahmud dönemlerinde onarım gördü. Ama Sultan Abdülaziz eski camiyi yıktırdı ve 1863\'te yenisini yaptırdı.\n\n'
        'Yeni caminin mimarı saray başmimarı Sarkis Balyan. Duvarları kâgir, çatısı ahşap, tek minaresi var. Kaynak, caminin Ortaköy Camii\'ne benzediğini söylüyor.\n\n'
        'Cümle kapısının üstünde Sultan Abdülaziz\'in tuğrası ve inşa kitabesi var. Kitabenin hattı, Ser-sikke-künân Abdülfettah Efendi\'ye ait.\n\n'
        'Minarenin iki merdiveni ve iki ayrı kapısı var: biri içeriden, biri bahçeden giriliyor. İki merdivenden aynı anda çıkan iki kişi, şerefeye varana kadar birbirini göremiyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kâğıthane Camii',
        'https://tr.wikipedia.org/wiki/K%C3%A2%C4%9F%C4%B1thane_Camii',
      ),
    ],
  ),
  'osm-w132270015': UzunHikaye(
    metin:
        'Tarlabaşı\'nda, bir padişahın süt annesi için yaptırdığı bir cami var: Kamer Hatun Camii.\n\n'
        'Camiyi ilk olarak 1514\'te Yavuz Sultan Selim, süt annesi Kamer Hatun için yaptırdı. Cami bugün de onun adını taşıyor.\n\n'
        '19. yüzyıla gelindiğinde cami harap bir hâldeydi. Sonra Vakıflar Genel Müdürlüğü, camiyi Mimar Kemalettin Bey\'e yeniden yaptırdı. Bugün gördüğün bina onun eseri. Kaynak, yeniden yapımın tarihini vermiyor; ama adı 16. yüzyıldan, binası ise Mimar Kemalettin\'in elinden çıkan bir cami bu.\n\n'
        'Cami 565 metrekarelik bir arsanın 223 metrekaresini kaplıyor. Duvarları kâgir; çatısı ahşap bir taşıyıcı sistemin üstünde, saç kurşunla örtülü. Tek minaresi mihrabın solunda yükseliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kamer Hatun Camii',
        'https://tr.wikipedia.org/wiki/Kamer_Hatun_Camii',
      ),
    ],
  ),
  'osm-w1212123798': UzunHikaye(
    metin:
        'Rumelihisarı\'nda, sahil yolunun kenarında, Ali Pertek Camii\'nin kıble duvarına yaslanmış bir çeşme var: Rakım Paşa Çeşmesi. İbrahim Efendi Çeşmesi diye de biliniyor.\n\n'
        'İki adının ikisi de aynı aileden geliyor. Çeşmeyi Rakım Mehmed Paşa, babası Defterdar İbrahim Efendi\'nin ruhu için yaptırdı. Rakım Mehmed Paşa, Osmanlı\'da defterdarlık yapmış, Habeş ve Mısır valiliklerinde bulunmuş bir devlet adamıydı.\n\n'
        'Baba da aynı kıyıda bir iz bırakmıştı. Defterdar İbrahim Efendi\'nin yaptırdığı cami, aynı sahil hattında, Kuruçeşme\'deki Defterdar İbrahim Paşa Camii. Yani baba ile oğlun hayırları, Boğaz kıyısında aynı yolun üzerinde duruyor.\n\n'
        'Çeşme kesme küfeki taşından yapılmış ve suyu hâlâ akıyor. Ancak bir tadilatta üstü betonla kaplanmış, teknesi de değiştirilmiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rakım Paşa Çeşmesi',
        'https://tr.wikipedia.org/wiki/Rak%C4%B1m_Pa%C5%9Fa_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-w111861690': UzunHikaye(
    metin:
        'Kadırga Meydanı\'na bakan, camiyle aynı adı taşıyan çıkmaz bir sokakta küçük bir cami var: Aynul Hayat Hatun Camii. Fatih\'in Şehsuvar Bey Mahallesi\'nde.\n\n'
        'Cami 18. yüzyılın ikinci yarısında yapıldı. Yani yaklaşık iki yüz elli yıllık bir yapı. Banisi, Sultan III. Mustafa\'nın hasekisi Aynülhayat Hatun. Caminin ve sokağın adı da ondan geliyor.\n\n'
        'Aynülhayat Hatun\'un kabri ise burada değil. O, Laleli Camii\'ndeki Hasekiler Türbesi\'nde yatıyor.\n\n'
        'Cami 1992\'de restorasyondan geçti. Kaynak, yapının sade mimarisiyle dikkat çektiğini söylüyor. Kare planlı; çatısı kiremit kaplı. Tavanı aslında beton ama üzeri ahşapla kaplanmış. Toplam alanı yaklaşık 120 metrekare.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Aynul Hayat Hatun Camii',
        'https://tr.wikipedia.org/wiki/Aynul_Hayat_Hatun_Camii',
      ),
    ],
  ),
  'osm-n11345051694': UzunHikaye(
    metin:
        'Bahçelievler\'in Çobançeşme Mahallesi\'nde, Ayamama Deresi\'nin üzerinde Osmanlı döneminden kalan bir çeşme var: Çoban Çeşmesi. Yeşilköy Çeşmesi diye de biliniyor.\n\n'
        'Çeşme bugün D-100 (E-5) karayolu ile Basın Ekspres Yolu\'nun kesiştiği noktada, kavşağın beton duvarına bitişik duruyor. Hemen yanında da tarihî Çobançeşme Köprüsü var; ikisi yan yana.\n\n'
        'Çeşme, köprü ve mahalle aynı adı paylaşıyor: Çobançeşme. Kaynak, mahallenin adının çeşmeden gelip gelmediğini ayrıca söylemiyor.\n\n'
        'Bugün çeşmenin su veren bir işlevi kalmamış. Kaynak, çeşmenin ne zaman ve kim tarafından yapıldığını da söylemiyor. Bugün otoyolların arasında, köprüyle birlikte Ayamama Deresi\'nin üzerinde duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çoban Çeşmesi',
        'https://tr.wikipedia.org/wiki/%C3%87oban_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-n13201576549': UzunHikaye(
    metin:
        'Mersin kent merkezinin yaklaşık 18 kilometre kuzeydoğusunda, Hebilli köyünün içinde küçük bir kale kalıntısı var: Hebilli Kalesi. Köy bugün Mersin\'in bir banliyösü sayılıyor.\n\n'
        'Kalenin hikâyesi 7. yüzyıla, Emeviler dönemine uzanıyor. O yıllarda Mersin ve çevresi Arap orduları tarafından ele geçirilmişti. Kaleyi, kaynaklara göre Kaleh Habellieh adında bir Arap komutan yaptırdı. İngilizce kaynak adı Kalah Habellieh diye yazıyor.\n\n'
        'Hem kalenin hem de köyün adı bu komutandan geliyor. Köy ise kaleden çok sonra, 1902\'de Girit\'ten gelen göçmenler için kuruldu. Yani 20. yüzyılda kurulan bir köy, 7. yüzyıldan kalan bir adı taşıyor.\n\n'
        'Kale küçük bir yapı; büyük olasılıkla gözetleme amacıyla yapıldı. İki katlı ve dış ölçüleri 14 metreye 20 metre. Dış duvarları kesme taştan, iç duvarları moloz taştan örülü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hebilli Kalesi',
        'https://tr.wikipedia.org/wiki/Hebilli_Kalesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Hebilli Castle',
        'https://en.wikipedia.org/wiki/Hebilli_Castle',
      ),
    ],
  ),
  'osm-w549595422': UzunHikaye(
    metin:
        'Kadıköy\'ün Suadiye semtine adını veren bir cami var: Suadiye Camii.\n\n'
        'Camiyi Ahmed Reşad Paşa, genç yaşta ölen kızı Suad Hanım\'ın anısına yaptırdı. Cami 1909\'da inşa edildi. Caminin yapılmasından sonra çevreye "Suadiye" denmeye başlandı. Yani semtin adı, genç yaşta ölen bir kızın adından geliyor.\n\n'
        'Ahmed Reşad Paşa\'nın Kozyatağı civarında bir de yazlık konağı vardı. Kaynağa göre bu konak bir süre restoran olarak da kullanıldı.\n\n'
        'Cami kare plan üzerine tek kubbeli olarak yapıldı. Dış cephesi ve minaresi Malta taşından. İçeride duvarlar çiniyle kaplı; mihrap, minber ve kürsü mermerden. Tek minareli ve tek şerefeli caminin bahçesinde bir şadırvan ve bir çeşme var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Suadiye Camii',
        'https://tr.wikipedia.org/wiki/Suadiye_Camii',
      ),
    ],
  ),
  'osm-w1336466506': UzunHikaye(
    metin:
        'Halkalı\'da, Ayamama Deresi\'nin üzerinde tarihî bir taş köprü var: Papaz Köprüsü. Halkalı Köprüsü ve Kanadilli Köprüsü diye de biliniyor.\n\n'
        'Köprü, Küçükçekmece ile Bağcılar ilçelerini birbirinden ayıran Ayamama Deresi\'nin üstünde. Bugün çevresi tamamen değişmiş durumda; köprü, Basın Ekspres Yolu ile Halkalı Kavşağı arasında kalmış.\n\n'
        '2009\'da Marmara\'yı etkileyen sel felaketinde Ayamama Deresi taştı ve köprü zarar gördü. Ardından bir restorasyon çalışması başladı ve 2021\'de tamamlandı.\n\n'
        'Kaynak, köprünün ne zaman ve kim tarafından yapıldığını, "Papaz" adının nereden geldiğini söylemiyor. Bildiğimiz, üç ayrı adla anılan bu taş köprünün selden sonra onarılıp bugün yeniden ayakta olduğu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Papaz Köprüsü',
        'https://tr.wikipedia.org/wiki/Papaz_K%C3%B6pr%C3%BCs%C3%BC',
      ),
    ],
  ),
  'osm-w330779839': UzunHikaye(
    metin:
        'Fatih\'te, Mevlanakapı semtinde, Kalburcu Mehmed Çeşmesi Sokağı\'nda küçük bir mahalle camisi var: Çivizade Camii.\n\n'
        'Sokağın adı ile caminin içindeki bir mezar birbirine bağlı. Caminin sağında Kalburcu Mehmed Efendi\'nin kabri var; sokağa adını veren çeşme de onun adını taşıyor.\n\n'
        'Cami dikdörtgen planlı, kâgir bir yapı; minaresi tuğladan. Avluya iki kapıdan giriliyor. Kıble tarafındaki kapıdan girince bir sundurma ve ona bitişik bir çeşme karşılıyor.\n\n'
        'İçeride son cemaat yeri kapalı ve camekânlı. İç kapıdan girince kürsü, klasik düzende sol köşede duruyor. Sağda ve solda müezzin mahfili, parmaklıklı bir setle ayrılmış.\n\n'
        'Kaynağa göre burası kurban kesim yerlerinden biri; son cemaat yerinin kapısının karşısında da bir Kur\'an kursu binası var. Caminin duvarı alçak, üstü parmaklıklı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çivizade Camii',
        'https://tr.wikipedia.org/wiki/%C3%87ivizade_Camii',
      ),
    ],
  ),
  'osm-w309924610': UzunHikaye(
    metin:
        'Mersin\'de, Atatürk Parkı\'nın kuzeydoğu köşesinde, havuzun ortasında bir yapı var: Mersin Kongre ve Sergi Merkezi. Mersin Kongre ve Sergi Sarayı diye de anılıyor.\n\n'
        'Merkez, bir havuzun içinde yapay bir ada gibi tasarlandı. Binanın oturduğu alan 3160 metrekare; ama havuz, otopark ve diğer açık alanlarla birlikte çok daha geniş bir alanı kaplıyor.\n\n'
        'Merkez 2005 ile 2008 arasında yapıldı ve Mersin Belediyesi\'ne ait. Baş mimarı Celal Abdi Güzer.\n\n'
        'İçeride üç konferans salonu var. En büyüğü 1000 kişilik. Yani 2008\'den beri, yaklaşık on sekiz yıldır şehrin kongre ve sergi binası. Kaynak, burada hangi etkinliklerin yapıldığını ayrıca anlatmıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Mersin Congress and Exhibition Center',
        'https://en.wikipedia.org/wiki/Mersin_Congress_and_Exhibition_Center',
      ),
    ],
  ),
  'osm-w314676669': UzunHikaye(
    metin:
        'Fatih\'te, Atatürk Bulvarı\'nın kenarında, yolun seviyesinin altında kalmış bir cami var: Şepsefa Hatun Camii.\n\n'
        'Cami 1787\'de yapıldı. Banisi, Sultan I. Abdülhamid\'in eşi Fatma Şepsefa Hatun. Şepsefa Hatun camiyi, oğlu Şehzade Mehmed\'in hatırası için yaptırdı.\n\n'
        'Şepsefa Hatun da kendi yaptırdığı caminin bahçesinde, parmaklıkla çevrili bir mezarda yatıyor.\n\n'
        'Cami tek başına düşünülmemişti. Yanındaki sıbyan mektebiyle ve çeşmeleriyle birlikte bir külliye olarak tasarlandı. Ama çeşmeler, yol çalışmaları sırasında eski yerlerinden kaldırıldı.\n\n'
        'Yol çalışmalarının bıraktığı bir iz daha var. Cami aslında yüksek bir set üzerine oturtulmuştu. Yol çalışmalarından sonra ise cadde seviyesinin altında kaldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şepsefa Hatun Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Eepsefa_Hatun_Camii',
      ),
    ],
  ),
  'osm-w111861701': UzunHikaye(
    metin:
        'Fatih\'in Şehsuvar Bey Mahallesi\'nde, bir başçavuşun adını taşıyan bir cami var: Behram Çavuş Camii.\n\n'
        'Camiyi 1595-96\'da Başçavuş Behram Ağa yaptırdı. Behram Çavuş\'un kabri hâlâ caminin hazîresinde, yani yanındaki küçük mezarlıkta.\n\n'
        'Ama bugün gördüğün yapı ilk cami değil. Hocapaşa Yangını\'nda cami tamamen yandı. Onu yeniden yaptıran Mısır Hidivi Mustafa Tevfik Paşa, camiyi 1881\'de yeniden inşa ettirdi. Yani 16. yüzyılda bir başçavuşun yaptırdığı cami, yaklaşık üç yüz yıl sonra bir Mısır hidivinin desteğiyle yeniden yapıldı.\n\n'
        'Cami son olarak 1957\'de onarıldı.\n\n'
        'İçerideki hat levhalarının bir bölümü, Hattat Sami Efendi\'nin elinden çıkma. Yapı taş ve tuğladan; tavanı ahşap kaplı, çatısı kiremitle örtülü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Behram Çavuş Camii',
        'https://tr.wikipedia.org/wiki/Behram_%C3%87avu%C5%9F_Camii',
      ),
    ],
  ),
  'osm-w330650365': UzunHikaye(
    metin:
        'Fatih\'te, adını bu caminin banisinden alan Katip Kasım Mahallesi\'nde bir cami var: Katip Kasım Camii.\n\n'
        'Caminin banisi Kasım Bey bin Abdullahü\'l-Kâtib. Yani mahallenin adı bir kâtipten geliyor.\n\n'
        'Caminin kesin yapım tarihi bilinmiyor. Caminin hazîresindeki mezar taşlarından, yapının 15. yüzyılın sonu ile 16. yüzyılın sonu arasında inşa edildiği anlaşılıyor. Yani yapının tarihini, yanındaki mezar taşları anlatıyor.\n\n'
        'Cami 1691\'de yenilendi. Banisi Kasım Bey ve ailesi de bu hazîreye gömüldü.\n\n'
        'Yapı kâgir ve tek şerefeli bir minaresi var. Mihrabı, minberi, kürsüsü ve tavanı ahşap; iç duvarları sıvalı, çatısı kiremitle örtülü. Caminin bir de bahçesi var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Katip Kasım Camii',
        'https://tr.wikipedia.org/wiki/Katip_Kas%C4%B1m_Camii',
      ),
    ],
  ),
  'osm-n5600011543': UzunHikaye(
    metin:
        'Fatih\'in Altımermer semtinde bir Ermeni kilisesi var: Surp Hagop Kilisesi.\n\n'
        'Kilisenin ne zaman yapıldığı bilinmiyor. Kayıtlara geçen ilk tarih 1839: o yıl onarıldı. Sonra İstanbul Ermeni Patriği III. Hagopos Seropyan döneminde restore edildi ve 1858\'de yeniden ibadete açıldı.\n\n'
        'Ama kilise ahşaptı ve zamanla eskidi. 1891\'de yeni bir inşaat izni alındı. Kilise, Kayserili sarraf Parseğ İstanbulluyan\'ın desteğiyle yeniden yapıldı ve 1892\'de, Patrik I. Horen Aşıkyan zamanında açıldı. Yani bugünkü yapı yaklaşık 130 yıllık ve eskiyen ahşap kilisenin yerini aldı.\n\n'
        'Kilise 2012\'de bir kez daha restore edildi ve Aram Ateşyan tarafından yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Hagop Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Hagop_Kilisesi',
      ),
    ],
  ),
  'osm-w523880524': UzunHikaye(
    metin:
        'Fatih\'te, Sofular Caddesi\'nde, Fatih Sultan Mehmed\'in hocasının yaptırdığı bir cami var: Molla Hüsrev Camii. Bulunduğu caddeden dolayı Sofular Camii diye de biliniyor.\n\n'
        'Caminin banisi Molla Hüsrev, şeyhülislam ve Fatih Sultan Mehmed\'in hocası. Padişahın ona "zamanımızın İmam-ı Azam\'ı" dediği aktarılıyor.\n\n'
        'Molla Hüsrev\'in İstanbul\'da kendi adını taşıyan iki camisi daha var: biri Eminönü\'nde Vefa Yokuşu\'nda, diğeri Küçükmustafapaşa\'da. Yani bu cami, aynı âlimin şehre bıraktığı üç camiden biri.\n\n'
        'Kaynak, ahşap caminin ilk yapılış tarihini 1460 olarak veriyor; yani fetihten yedi yıl sonra.\n\n'
        'Girişi doğrudan caddeye açılıyor. Dar caddenin yukarısında bir hamam, onun karşısında da Sofular Kız Kur\'an Kursu var. İçeride basamaklarla tek saflı bir son cemaat yerine çıkılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Molla Hüsrev Camii',
        'https://tr.wikipedia.org/wiki/Molla_H%C3%BCsrev_Camii',
      ),
    ],
  ),
  'osm-w1395835665': UzunHikaye(
    metin:
        'Yavuz Selim Camii\'nin avlusunda bir türbe var: Ayşe Hafsa Valide Sultan Türbesi.\n\n'
        'Kaynak, türbenin 1538\'de yapıldığını yazıyor. Burada Ayşe Hafsa Valide Sultan yatıyor.\n\n'
        'Yapı 1894\'te yıkıldı ve 1969\'da restore edildi. Yani bugünkü türbe, yıkıldıktan sonra yeniden ayağa kaldırılmış bir yapı. 2013\'te yeniden restorasyon yapılırken ise türbede Şah Sultan\'ın kabrinin de bulunduğu keşfedildi. Yani 2013 restorasyonu, türbede ikinci bir sultanın da yattığını ortaya çıkardı.\n\n'
        'Bugün türbede hem Hafsa Valide Sultan\'ın hem de Şah Sultan\'ın kabri var.\n\n'
        'Türbe sekiz kenarlı ve kesme küfeki taşından. Aynı avludaki Yavuz Sultan Selim Türbesi ile aynı biçimde yapılmış.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ayşe Hafsa Valide Sultan Türbesi',
        'https://tr.wikipedia.org/wiki/Ay%C5%9Fe_Hafsa_Valide_Sultan_T%C3%BCrbesi',
      ),
    ],
  ),
  'osm-w522063062': UzunHikaye(
    metin:
        'Fatih\'te, Ordu Caddesi ile Gedikpaşa Yokuşu\'nun kesiştiği köşede bir cami var: Kaliçeci Hasan Ağa Camii. Mimar Hayrettin Mahallesi\'nde.\n\n'
        'Caminin banisi Kaliçeci Hasan Ağa. "Kaliçeci", halıcı demek; yani caminin adı, onu yaptıranın mesleğini de taşıyor. Hasan Ağa 1519\'da öldü. Caminin kesin yapım tarihi ise bilinmiyor.\n\n'
        'Cami yüzyıllar içinde iki kez yeniden ayağa kalktı. Önce zamanla harap oldu ve Gedikpaşa Yangını\'nda zarar gördü. Bunun üzerine 1751\'de Sadrazam Mustafa Paşa camiyi yeniden yaptırdı. Yaklaşık yüz yıl sonra, 1868\'de ise Mustafa Rıfat Efendi yapıyı bir kez daha yeniledi.\n\n'
        'Yani cami, 16. yüzyılın başında ölen bir halıcının adını taşıyor; binası ise 1751 ve 1868\'de yenilenmiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kaliçeci Hasan Ağa Camii',
        'https://tr.wikipedia.org/wiki/Kali%C3%A7eci_Hasan_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w908038645': UzunHikaye(
    metin:
        'Beşiktaş\'ta, bugünkü İnönü Stadyumu\'nun yerinde bir zamanlar bir tesis vardı: Dolmabahçe Gazhanesi.\n\n'
        'Gazhane, Dolmabahçe Sarayı\'nın aydınlatılması ve ısıtılması için kullanılıyordu.\n\n'
        'Ama havagazıyla aydınlatma yalnız sarayla sınırlı kalmadı. İstanbul\'un bazı semtleri de gazhaneden yararlandı.\n\n'
        'Tesisin yönetimi de zaman içinde el değiştirdi. 1873\'e kadar sarayın hazinesi, yani Hazine-i Hassa tarafından yönetildi. Sonra Fransız Havagazı Şirketi\'ne devredildi. Bir süre sonra da şirketin yönetimi belediyeye geçti. Kaynak, gazhanenin ne zaman kurulduğunu ve ne zaman kapandığını ayrıca söylemiyor.\n\n'
        'Yani tesis önce sarayın, sonra bir Fransız şirketinin, en son da belediyenin elinde kaldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Dolmabahçe Gazhanesi',
        'https://tr.wikipedia.org/wiki/Dolmabah%C3%A7e_Gazhanesi',
      ),
    ],
  ),
  'osm-n5088190882': UzunHikaye(
    metin:
        'Samatya\'da bir Rum Ortodoks kilisesi var: Aya Analipsiz Kilisesi.\n\n'
        'Kilisenin ilk ne zaman yapıldığı bilinmiyor. Ama bulunduğu yerde, Doğu Roma döneminde de bir kilise olduğu biliniyor.\n\n'
        'Stephan Gerlach, 1578\'de yazdığı seyahatnamesinde burada bir kiliseyi ziyaret ettiğini anlatıyor. Trifon Karabeynikov ise kilisenin adını Panagia Psomatia Mahaletha olarak kaydediyor. Yani 16. yüzyılda da burada ziyaret edilen bir kilise vardı.\n\n'
        'Ama eski kilise 1782\'de yandı. Bugün gördüğün yapı, yanan kilisenin yerine yapıldı; kaynak, yeni kilisenin hangi yıl bittiğini söylemiyor. Üç nefli bir bazilika.\n\n'
        'Kilise bugün Samatya Aya Analipsiz Rum Ortodoks Kilisesi Vakfı tarafından yönetiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Samatya Aya Analipsiz Kilisesi',
        'https://tr.wikipedia.org/wiki/Samatya_Aya_Analipsiz_Kilisesi',
      ),
    ],
  ),
  'osm-w1202955220': UzunHikaye(
    metin:
        'Ayvansaray\'da, İvaz Efendi Camii\'nin önündeki meydanda, İstanbul\'da başka bir eşi olmayan bir çeşme var: İvaz Efendi Çeşmesi. Mimar Mustafa Ağa Çeşmesi diye de biliniyor.\n\n'
        'Çeşmeyi benzersiz yapan şekli. Altıgen biçimiyle, kaynağa göre İstanbul çeşmeleri arasında tek.\n\n'
        'Çeşme kesme küfeki taşından yapılmış ve üzerinde kitabe yok; bu yüzden ne zaman yapıldığı yazılı değil. Suyu da artık akmıyor.\n\n'
        'Çeşme aslında daha büyük bir bütünün parçasıydı. İvaz Efendi, caminin yanında bir medrese, bir sıbyan mektebi ve bu çeşmeyi de yaptırmıştı. Ama bunlardan günümüze yalnızca iki yapı ulaştı: cami ve çeşme. Medrese ve mektep kayboldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İvaz Efendi Çeşmesi',
        'https://tr.wikipedia.org/wiki/%C4%B0vaz_Efendi_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-w707608848': UzunHikaye(
    metin:
        'Kadıköy\'de, dört yüz yılı aşkın bir geçmişi olan bir cami var: İbrahim Ağa Camii.\n\n'
        'Yapı 1588\'de bir mescit olarak inşa edildi. Yaptıran, Sultan III. Murad\'ın Babüssaade Ağası İbrahim Ağa.\n\n'
        'Bina hayatının uzun bir döneminde cami değil, tekke olarak kullanıldı. Kaynağa göre yapı uzun süre Kadiri Tekkesi olarak işlev gördü. Sonra Sultan I. Mahmud döneminde yeniden camiye dönüştürüldü.\n\n'
        'Mimar Levent Ersun\'un araştırmalarına göre çatı ahşap, duvarlar kâgir, minare de tuğladan.\n\n'
        'Caminin bugün iki minaresi var, ama ikincisi yeni. 2001\'de camiye ek bir mescit alanı yapılırken bir minare daha eklendi. Yani bugün yan yana duran iki minareden biri 16. yüzyıl yapısının parçası, diğeri ise 21. yüzyılda eklenmiş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İbrahim Ağa Camii',
        'https://tr.wikipedia.org/wiki/%C4%B0brahim_A%C4%9Fa_Camii',
      ),
    ],
  ),
  'osm-w878610649': UzunHikaye(
    metin:
        'Çengelköy\'de, yüzyıllık ağaçların gölgesinde bir park var: Havuzbaşı Parkı. Havuzbaşı Mesiresi diye de biliniyor.\n\n'
        'Parkta yedi anıt ağaç bulunuyor; en genci 107, en yaşlısı 314 yaşında. Kaynak, parkın anıt çınar ve servi ağaçlarıyla tanındığını söylüyor. Yani en yaşlı ağaç üç yüz yılı aşkın süredir burada.\n\n'
        'Parka adını veren havuzlar ise Sultan Abdülaziz dönemine uzanıyor. O dönemde burada havuzlar yapıldı ve alan bir mesire alanına dönüştü. Yani parkın gezinti yeri olarak geçmişi en az Abdülaziz dönemine kadar uzanıyor. Parkın bugünkü adı da bu havuzlardan geliyor.\n\n'
        'Kurtlar Vadisi dizisinin bazı sahneleri burada çekildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Havuzbaşı Parkı',
        'https://tr.wikipedia.org/wiki/Havuzba%C5%9F%C4%B1_Park%C4%B1',
      ),
    ],
  ),
  'osm-w112676117': UzunHikaye(
    metin:
        'Tepebaşı\'nda, Meşrutiyet Caddesi\'nde, İstiklal Caddesi\'ne birkaç adım mesafede neoklasik bir cephe göreceksiniz. Bugün Pera Müzesi olan bu bina, bir zamanlar İstanbul\'un ünlü otellerinden biriydi.\n\n'
        'Bina 1893\'te Rum mimar Achilleas Manussos\'un elinden çıktı ve Bristol Oteli olarak açıldı. Tuğladan, kâgir olarak yapılan otel 1980\'lerin başına kadar üst düzey yabancı konukları ağırladı. Son sahibi Ömer Lütfi Bengü\'nün 1983\'teki ölümünden sonra mirasçılar binayı sattı. Önce bir lastik şirketi, sonra Esbank aldı. Mimar Doğan Hasol, oteli ve yanındaki beş katlı konutu birleştirip bankanın genel müdürlüğüne dönüştürdü; iki binanın caddeye bakan cepheleri korundu. Bina 2002\'ye kadar banka olarak kullanıldı.\n\n'
        'Sonra Suna ve İnan Kıraç Vakfı binayı bir müzeye dönüştürmeye karar verdi. 2003-2005 arasında restoratör mimar Sinan Genim, Manussos\'un cephesini koruyup içini modern bir müzeye çevirdi. Pera Müzesi 8 Haziran 2005\'te açıldı.\n\n'
        'Müzenin en ünlü eseri, Osman Hamdi Bey\'in en tanınmış tablosu olan "Kaplumbağa Terbiyecisi". Tablo, 17. ve 20. yüzyıllar arasında Osmanlı dünyasından esinlenen Avrupalı ve Osmanlı ressamların eserlerinden oluşan Oryantalist Resim Koleksiyonu\'nda yer alıyor.\n\n'
        'Müzenin iki koleksiyonu daha var. Anadolu Ağırlık ve Ölçüleri Koleksiyonu, MÖ 2000\'den günümüze kullanılan terazi, tartı ve ölçü aletlerinden oluşan 10.000\'e yakın parça barındırıyor. Kütahya Çini ve Seramikleri Koleksiyonu ise 18. ve 20. yüzyıllar arasına ait yaklaşık 1000 parçayla bu sanatın gelişimini izlemeye imkân veriyor.\n\n'
        'Pera Müzesi aynı zamanda büyük sergilerin adresi. Tate Britain ve Victoria ve Albert Müzesi gibi kurumlarla ortak projeler yaptı; Rembrandt, Picasso, Frida Kahlo, Chagall, Botero ve Kurosawa gibi isimlerin eserleri burada sergilendi. Müzede sergilerin yanında film gösterimleri de yapılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Pera Müzesi',
        'https://tr.wikipedia.org/wiki/Pera_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Pera Museum',
        'https://en.wikipedia.org/wiki/Pera_Museum',
      ),
    ],
  ),
  'osm-n5599994986': UzunHikaye(
    metin:
        'Samatya\'da, Marmara Caddesi\'nde yüksek bir duvarın ardında bir Ermeni kilisesi duruyor: Surp Kevork, yani Aziz Yorgi. Türkçe adı Sulu Manastır. Bu ad, yakındaki kutsal su kaynağından, ayazmadan geliyor. Bu kaynağın yakınında 5. yüzyılda bir kilise vardı ve kaynak bugün de duruyor.\n\n'
        'Kilisenin altında çok daha eski bir hikâye yatıyor. 11. yüzyılda Bizans imparatoru III. Romanos Argyros, başarısız bir Suriye seferinden sonra burada Meryem Ana\'ya adanmış büyük bir manastır kurdurdu: Theotokos Peribleptos. Peribleptos "kolayca görülen" demek; manastır yedinci tepenin yamacında, tek başına, çevreye hâkim bir yerdeydi. İmparator inşaata o kadar çok para harcadı ki ağır biçimde eleştirildi. 1034\'te kendisi de buraya gömüldü.\n\n'
        'Manastırın en ilginç sakinlerinden biri gönülsüz bir keşişti. Tahttan indirilen İmparator III. Nikephoros, yerine geçen I. Aleksios tarafından burada keşiş olmaya zorlandı ve kilisede gömüldü.\n\n'
        '13. yüzyılın sonunda manastırın genç keşişi Hylarion, Bithynia\'daki manastır mülklerine bakmak için gönderildi. Bölgeyi akınlarla harap olmuş bulunca halkı örgütledi ve akıncıları püskürttü. Ama keşişlerin savaşması yasak olduğu için başkentte büyük bir skandal çıktı ve geri çağrıldı. O gidince akınlar yeniden başladı; halk onun dönmesi için başkente dilekçe gönderdi ve sonunda manastır başı razı olmak zorunda kaldı.\n\n'
        '1422\'de II. Manuel, salgın ve Sultan II. Murad\'ın kuşatması sırasında bu manastırda yaşadı.\n\n'
        'Fetihten sonra yapı Ermeni toplumuna verildi ve bir süre İstanbul Ermeni Patrikhanesi oldu. Ne zaman verildiği konusunda kaynaklar ayrılıyor: bir anlatıya göre 1461-1480 arasında Fatih Sultan Mehmed verdi; başka kaynaklara göre 1643\'te, Sultan İbrahim\'in gözdesi Ermeni bir kadın olan Şivekâr\'ın aracılığıyla verildi.\n\n'
        '1782\'deki büyük Samatya yangınında her şey yandı. Bugünkü kilise, 1877\'deki bir başka yangından sonra 1866-1887 arasında Michael Hagopian\'ın bağışıyla yeniden yapıldı. Bizans kilisesinden yalnızca temeller ve ayazma kalıntıları korundu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Kevork Kilisesi',
        'https://tr.wikipedia.org/wiki/Surp_Kevork_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Church of St. George of Samatya',
        'https://en.wikipedia.org/wiki/Church_of_St._George_of_Samatya',
      ),
    ],
  ),
  'osm-w230687140': UzunHikaye(
    metin:
        'Anadolu yakasında, Göksu ile Küçüksu derelerinin arasında, Boğaz\'ın kıyısında süslü küçük bir saray duruyor. Küçüksu Kasrı, eski adıyla Göksu Kasrı. Kasırlar, sarayların dışında yapılan, köşkten büyük binalardı. Padişahlar burada sürekli oturmaz, gezi ve av sırasında kısa süre dinlenirdi.\n\n'
        'Bu kıyının padişahları çekmesi çok eskiye gidiyor. Bugünkü Küçüksu Çayırı, 17. yüzyıldan beri kaynaklarda Bağçe-i Göksu adıyla anılan bir saray bahçesiydi; güzelliğiyle ilk olarak IV. Murad\'ın ilgisini çektiği biliniyor.\n\n'
        'Lale Devri kanlı bir isyanla bitip Kâğıthane\'deki köşkler yağmalanınca, tahta çıkan I. Mahmud dinlenmek için Boğaz kıyılarını seçti. Küçüksu en sevdiği yerlerden biri oldu. Sadrazam Divittar Mehmed Paşa buraya iki katlı ahşap bir saray yaptırdı. Kandilli yamaçlarında kuyular kazıldı, su terazileriyle kasra su getirildi. Kasrın döşeme masrafları devletin büyük memurları arasında paylaştırıldı. III. Selim kasrı onarttı ve önüne annesi Mihrişah Sultan adına büyük bir çeşme yaptırdı.\n\n'
        'Sultan Abdülmecid ahşap sarayı yıktırıp yerine bugünkü kâgir yapıyı yaptırdı. Kasır 1857\'de hizmete girdi. Mimarı Nigoğos Balyan; bazı kaynaklar babası Garabet Balyan\'ı da sayıyor.\n\n'
        'Kasrı öbür saraylardan ayıran bir şey var: bahçesi yüksek duvarlarla değil, dört yanında birer kapı olan zarif dökme demir parmaklıklarla çevrili. İçerisi geleneksel Türk evinin planını izliyor: ortada bir sofa, köşelerde dört oda. Odalardaki şömineler renkli İtalyan mermerinden; avizeler Bohemya kristali, perdeler, döşemeler ve halılar Hereke dokuması. Odaların döşenmesi için Viyana Operası\'nın dekoratörü Sechan görevlendirildi.\n\n'
        'Deniz cephesine bakın: at nalı biçiminde iki kollu mermer merdiven ve kollarının arasında fıskiyeli bir havuz var. Kabartmalarla süslü bu cephe, kasrın en hareketli yüzü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Küçüksu Kasrı',
        'https://tr.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCksu_Kasr%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Küçüksu Pavilion',
        'https://en.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCksu_Pavilion',
      ),
    ],
  ),
  'osm-w32396432': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın Bab-ı Hümayun kapısı ile Ayasofya arasındaki meydanda, geniş saçaklı, süslü bir yapı duruyor. Bu yapı bir çeşme: III. Ahmed Çeşmesi.\n\n'
        'Çeşme 1728\'de, Lale Devri\'nde, Sultan III. Ahmed\'in emri ve sadrazam Nevşehirli Damat İbrahim Paşa\'nın teşvikiyle yapıldı. Mimarı sarayın baş mimarlarından Ahmet Ağa. Eski bir Bizans çeşmesinin yerine kuruldu. Lale Devri\'nde tek başına duran büyük meydan çeşmeleri modası başladı; bu çeşme o yeni türün en eski ve en etkileyici örneği. Aynı yıl III. Ahmed Üsküdar\'da daha sade bir benzerini de yaptırdı.\n\n'
        'Burası yalnızca su içilen bir yer değildi. Padişah saraydan çıkarken bu meydandan geçiyordu. Ayasofya\'ya gelen cemaat, seyyahlar, elçiler ve saray görevlileri burada karşılaşıyordu. Çeşme zamanla meydanın kimliği oldu.\n\n'
        'Yapının her köşesinde parmaklıklı bir sebil var. Sebillerin arkasındaki görevliler, gelip geçenlere parmaklığın ardından bedava su ya da şerbet dağıtırdı. Dört cephenin her birinde de mihrap biçiminde nişler ve musluklu çeşmeler var. Su, içerideki sekizgen bir havuzdan geliyordu.\n\n'
        'Çeşmenin üzerindeki yazılara bakın. Kayseri ve Halep kadılığı yapmış şair Seyyid Hüseyin Vehbi\'nin suya ve çeşmenin sahibine yazdığı on dört beyitlik şiiri, mavi ve kırmızı çinilerle çerçevelenmiş levhalara ta\'lik hatla yazılmış. Üstteki küçük kubbeler yalnızca görünüş için yapılmış.\n\n'
        'Çeşme, Batı\'dan gelen rokoko etkisinin Osmanlı süsleme sanatıyla birleştiği Türk rokokosunun en güzel örneklerinden biri sayılır. 1947-1952 arasında basılan 10 liralık banknotların arka yüzünde bu çeşme vardı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: III. Ahmed Çeşmesi',
        'https://tr.wikipedia.org/wiki/III._Ahmed_%C3%87e%C5%9Fmesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Fountain of Ahmed III',
        'https://en.wikipedia.org/wiki/Fountain_of_Ahmed_III',
      ),
    ],
  ),
  'osm-w111002436': UzunHikaye(
    metin:
        'Vefa\'da, Süleymaniye Camii\'nin birkaç yüz metre güneyinde eski bir Bizans yapısı duruyor. Vefa Kilise Camii adını, bir zamanlar kilise olmasından alıyor. Diğer adı Molla Gürani Camii.\n\n'
        'Yapının ilk hali hakkında kesin bilgi yok. Duvar işçiliğine bakan uzmanlar onu 10.-11. yüzyıla ya da 11. yüzyılın sonu ile 12. yüzyılın başına tarihliyor; kaynaklar bu konuda ayrılıyor. Aziz Theodoros\'a adanmış olabileceği düşünülüyor, ama bu da kesin değil. Bu tahmin, çevrenin Bizans döneminde "Karbounaria", yani kömür pazarı denen semt olduğu varsayımına dayanıyor. Alanda 5. yüzyıldan kalma yapı kalıntıları da bulundu.\n\n'
        'Kilise, Dördüncü Haçlı Seferi\'nden sonra Latinlerin İstanbul\'u yönettiği yıllarda Katolik kilisesi olarak kullanıldı. 14. yüzyılın ilk yarısında yanına bir yan şapel eklendi.\n\n'
        'Fetihten kısa süre sonra yapıyı, Fatih Sultan Mehmed\'in hocası, âlim Molla Gürani camiye çevirdi. Molla Gürani kısa süre sonra İstanbul\'un ilk müftüsü oldu. Cami de onun adıyla anılmaya başladı.\n\n'
        'Yapı 19. yüzyılda yangınlardan zarar gördü. 1937\'de kısmi bir restorasyon geçirdi; bu sırada mozaikleri yeniden ortaya çıkarılıp temizlendi.\n\n'
        'Vefa Kilise Camii, İstanbul\'daki Komnenos ve Paleologos dönemi Bizans mimarisinin en önemli örneklerinden biri sayılıyor. Vefa\'daki diğer büyük Bizans yapısı Kalenderhane Camii bir kilometreden daha yakında; ikisini aynı yürüyüşte görebilirsiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Vefa Kilise Camii',
        'https://tr.wikipedia.org/wiki/Vefa_Kilise_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Church-Mosque of Vefa',
        'https://en.wikipedia.org/wiki/Church-Mosque_of_Vefa',
      ),
    ],
  ),
  'osm-w1197813748': UzunHikaye(
    metin:
        'Fatih\'in Ayakapı semtinde, Aya Kapısı\'na bitişik bir çeşme var. Adı Cumhuriyet Çeşmesi.\n\n'
        'Kitabesinde "Cumhuriyet Çeşmesi" yazıyor. Alınlığında ise hicrî takvimle 1341 tarihi var; bu, miladi takvimde 1923\'e denk geliyor. Yani çeşme hâlâ eski hicrî takvimle tarihlenmiş. Yani çeşme, Cumhuriyet\'in ilan edildiği yılın tarihini ve adını taşıyor.\n\n'
        'Kaynak, çeşmeyi kimin yaptırdığını söylemiyor. Süslemeler yalnızca teknesinde görülüyor. Önündeki sekinin mermerleri ise kırık.\n\n'
        'Çeşmenin karşısında Ayakapı Karakolu ile Sekbanbaşı Abdurrahman Ağa Türbesi duruyor. Yani bir kapı, bir karakol, bir türbe ve bir çeşme aynı küçük alanı paylaşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cumhuriyet Çeşmesi',
        'https://tr.wikipedia.org/wiki/Cumhuriyet_%C3%87e%C5%9Fmesi',
      ),
    ],
  ),
  'osm-w846897431': UzunHikaye(
    metin:
        'Esenler\'de, bir zamanlar askerî bir kışlanın durduğu geniş alanda bugün bir park var: 15 Temmuz Millet Bahçesi.\n\n'
        'Alanın geçmişi 1912\'ye uzanıyor. O yıl burada Metris Kışlası faaliyete başladı.\n\n'
        'Değişim 2016\'daki 15 Temmuz darbe girişiminden sonra geldi. Darbe girişiminin ardından kışlaların şehir dışına taşınmasına karar verildi. Bu karar üzerine kışlanın yerine 2017\'de bir park yapıldı ve adı 15 Temmuz Şehitler Parkı oldu.\n\n'
        'Park bir yıl sonra bir kez daha dönüştü. Recep Tayyip Erdoğan\'ın 2018 cumhurbaşkanlığı seçiminde verdiği millet bahçesi sözünün ardından, park 2018\'de millet bahçesine çevrildi ve yeniden açıldı.\n\n'
        'Nisan 2019\'da parkta mangal yapılıp yapılmaması oylamaya sunuldu ve sonuç büyük oranda "evet" çıktı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: 15 Temmuz Millet Bahçesi',
        'https://tr.wikipedia.org/wiki/15_Temmuz_Millet_Bah%C3%A7esi',
      ),
    ],
  ),
  'osm-n278101742': UzunHikaye(
    metin:
        'Üsküdar\'da, dört yüz yılı aşkın geçmişi olan bir Ermeni kilisesi var: Surp Garabet Kilisesi.\n\n'
        'Kilisenin tam yapım tarihi bilinmiyor, ama 1593\'ten önce yapıldığı biliniyor. Kaynak, kiliseyi kimin yaptırdığını söylemiyor. Sonra 1617\'de ve 1727\'de yenilendi. 1844\'te bir kez daha onarıldı.\n\n'
        '1887\'de çıkan bir yangında kilise kül oldu. Bir yıl sonra, 1888\'de kilise bu kez kâgir olarak yeniden inşa edildi. Yani bugünkü kâgir yapı yaklaşık 140 yıllık.\n\n'
        'Kilise 2006\'da yeniden onarıldı ve İstanbul Ermeni Patriği II. Mesrob tarafından ibadete açıldı.\n\n'
        'Yapı 4 Ağustos 1983\'te birinci derece kentsel sit alanı olarak tescil edildi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Surp Garabet Kilisesi (Üsküdar)',
        'https://tr.wikipedia.org/wiki/Surp_Garabet_Kilisesi_%28%C3%9Csk%C3%BCdar%29',
      ),
    ],
  ),
  'osm-w1178529513': UzunHikaye(
    metin:
        'Mersin\'in Mezitli ilçesinde, Toros Dağları\'nın güney yamaçlarında, bir doğa parkı var: Kuyuluk Tabiat Parkı.\n\n'
        'Park, Fındıkpınarı yolunun üzerinde; Mersin\'e uzaklığı yalnızca 25 kilometre.\n\n'
        'Alan önce, 1984\'te piknik alanı ilan edildi. 2011\'de ise tabiat parkı statüsüne yükseltildi.\n\n'
        'Parkın büyüklüğü konusunda kaynaklar birbirini tutmuyor. Türkçe kaynak alanı 1983 hektar olarak verirken, İngilizce kaynak 19,83 hektar diyor. Aradaki fark yüz kat; bu yüzden kesin büyüklüğü resmî kaynaktan doğrulamak gerekiyor.\n\n'
        'Bitki örtüsü konusunda ise iki kaynak da aynı şeyi söylüyor. Parkın çevresi kızılçam ormanları (Pinus brutia) ve Akdeniz\'e özgü maki bitkileriyle kaplı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kuyuluk Tabiat Parkı',
        'https://tr.wikipedia.org/wiki/Kuyuluk_Tabiat_Park%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Kuyuluk Nature Park',
        'https://en.wikipedia.org/wiki/Kuyuluk_Nature_Park',
      ),
    ],
  ),
  'osm-w237833983': UzunHikaye(
    metin:
        'Üsküdar sahilinde, denizin hemen kıyısında, Mimar Sinan\'ın İstanbul\'daki en küçük eserlerinden biri duruyor: Şemsi Paşa Camii. Halk ona Kuşkonmaz Camii der.\n\n'
        'Bu adın arkasında bir hikâye var. Anlatılana göre Şemsi Ahmed Paşa çok titiz bir adamdı ve Mimar Sinan\'dan, üzerine kuşların pislemeyeceği bir cami istedi. Sinan araştırdı ve camiyi kuzey ve güney rüzgârlarının kesiştiği noktaya kurdu. Rüzgârdan etkilenen kuşlar bu yüzden caminin üzerine konamaz oldu. Bu bir rivayet; ama caminin adı oradan geliyor.\n\n'
        'Cami 1580\'de tamamlandı. Kapısındaki kitabe bu tarihi veriyor. Küçük boyutu ve deniz kıyısındaki konumu onu şehrin en çekici camilerinden biri yapıyor. Sinan\'ın mimariyi doğal çevreyle kaynaştırma ustalığının ünlü bir örneği sayılır.\n\n'
        'Yapının sıra dışı bir özelliği var: Şemsi Paşa\'nın türbesi doğrudan camiye bitişik ve iç mekândan yalnızca bir parmaklıkla ayrılıyor. Şemsi Ahmed Paşa külliyenin inşaatı sırasında öldü.\n\n'
        'Avluya girince denizi görün. Avlunun iki yanını L biçimli medrese, bir yanını cami, dördüncü yanını pencereli bir deniz duvarı çeviriyor. Bu pencerelerden bakınca, bir resim galerisinde çerçeveli Boğaz manzaralarına bakıyormuşsunuz gibi gelir.\n\n'
        'Caminin talihi her zaman bu kadar iyi değildi. 1894 depreminde büyük hasar gördü, ertesi yıl onarıldı. Cumhuriyet\'e harap halde ulaştı, uzun süre yıkık durdu ve bir süre hayvan barınağı olarak bile kullanıldı. 1940\'ta mimar Süreyya Yücel\'in yönetiminde kapsamlı bir restorasyon gördü.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şemsi Paşa Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Eemsi_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Şemsi Pasha Mosque',
        'https://en.wikipedia.org/wiki/%C5%9Eemsi_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w329350072': UzunHikaye(
    metin:
        'Samatya\'da, Teberdar Sokağı\'nda, zanaatkâr dükkânlarının arasına sıkışmış küçük, sekizgen bir yapı var. Sancaktar Hayrettin Mescidi, bir zamanlar bir Bizans manastırının parçasıydı. Genellikle "Vazolar Manastırı" anlamına gelen Gastria Manastırı\'na ait olduğu düşünülüyor, ama bu herkesçe kabul edilmiş değil.\n\n'
        'Adının hikâyesi bir efsaneye dayanıyor. Anlatılana göre 325 yılında İmparator I. Konstantin\'in annesi Helena, Kudüs\'ten Gerçek Haç\'la dönerken Samatya limanından şehre girdi. Yanında, İsa\'nın çarmıha gerildiği Golgota tepesinden toplanmış hoş kokulu bitkilerle dolu vazolar vardı. Vazoları burada bıraktı ve yerinde bir kadınlar manastırı kurdu. Ama İstanbul\'da 4. yüzyılın son çeyreğinden önce manastır olmadığı biliniyor; bu yüzden hikâye büyük olasılıkla bir şehir efsanesi.\n\n'
        'Belgelerde manastırdan ilk kez 9. yüzyılın başında söz ediliyor. İmparator Theophilos\'un karısı Theodora\'nın annesi Theoktisti, Samatya\'da bir ev alıp burada manastır kurdu. Theodora tahttan indirilince kardeşi Bardas onu üç kızıyla birlikte bu manastıra kapattı. Burası Theodora\'nın aile mezarlığı gibi kullanıldı: kendisi, kardeşi Petronas, annesi ve üç kızı burada gömüldü.\n\n'
        'Bugün ayakta kalan küçük yapının, manastırın kilisesinden çok önemli kişilerin gömüldüğü bir şapel olduğu düşünülüyor. 14. yüzyıl Paleologos dönemiyle ilişkilendiriliyor.\n\n'
        'Fetihten kısa süre sonra, terk edilmiş yapıları şenlendirme politikasıyla, Fatih Sultan Mehmed\'in sancaktarı Hayrettin Efendi yapıyı mescide çevirdi. Öldükten sonra da buraya gömüldü. 1894 depreminde yapının bir kısmı çöktü; bunda doğu duvarındaki derin çatlağın payı olduğu düşünülüyor. Kapsamlı onarımı ancak 1973-1976 arasında yapıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sancaktar Hayreddin Camii',
        'https://tr.wikipedia.org/wiki/Sancaktar_Hayreddin_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Sancaktar Hayrettin Mosque',
        'https://en.wikipedia.org/wiki/Sancaktar_Hayrettin_Mosque',
      ),
    ],
  ),
  'osm-w198768798': UzunHikaye(
    metin:
        'Laleli\'de, üç yanını apartmanların sardığı bir köşede tuğladan güzel bir Bizans yapısı duruyor. Bodrum Camii, eski adıyla Myrelaion Kilisesi. Myrelaion, Yunanca "mür yağı yeri" demek.\n\n'
        'Hikâyesi bir donanma komutanının aldığı evle başlıyor. 922\'den birkaç yıl önce droungarios, yani donanma komutanı Romanos Lekapenos, Marmara Denizi\'ne yakın bu yerde bir ev satın aldı. Tahta çıkınca bu ev, yakındaki Büyük Saray\'a rakip olacak yeni bir sarayın çekirdeği oldu.\n\n'
        'Saray, çok daha eski ve dev bir yapının üstüne kuruldu: 5. yüzyıldan kalma, dış çapı 41,8 metre olan bir rotunda. Bu yuvarlak yapı, antik dünyada Roma\'daki Pantheon\'dan sonra ikinci büyüktü. 10. yüzyılda artık kullanılmayan rotunda, içine en az 70 sütunun taşıdığı tonozlar yapılarak sarnıca çevrildi.\n\n'
        'Romanos sarayın yanına, baştan beri ailesinin mezar yeri olarak düşündüğü bu kiliseyi yaptırdı. Buraya ilk gömülen, Aralık 922\'de karısı Theodora oldu; ardından 931\'de oğlu Hristophoros. Romanos böylece altı yüzyıllık bir geleneği bozdu: Konstantin\'den beri neredeyse bütün imparatorlar Havariyun Kilisesi\'ne gömülüyordu. Romanos tahttan indirildi ve 948\'de Kınalıada\'da keşiş olarak sürgünde öldü. O da bu kiliseye gömüldü.\n\n'
        'Fetihten sonra, 1500 yılı civarında, II. Bayezid döneminde Sadrazam Mesih Paşa yapıyı camiye çevirdi. Cami, altındaki yapıdan dolayı "Bodrum" adını aldı. 1930\'da yuvarlak sarnıç kazılarla ortaya çıktı. Yapı 1986\'da onarılıp yeniden cami olarak açıldı. Sarnıç 1990\'da restore edildi, bir süre alışveriş merkezi olarak kullanıldı; bugün kadınların namaz kıldığı bölüm.\n\n'
        'Kubbesine bakın: kaynaklara göre kubbenin özgün hali korunmuş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bodrum Camii',
        'https://tr.wikipedia.org/wiki/Bodrum_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Bodrum Mosque',
        'https://en.wikipedia.org/wiki/Bodrum_Mosque',
      ),
    ],
  ),
  'osm-w569310851': UzunHikaye(
    metin:
        'Boğaz\'ın Avrupa yakasında, Emirgan\'da, yüksek duvarlarla çevrili, sırtlara ve yamaçlara yayılmış 47 hektarlık bir koru var. Emirgan Korusu, İstanbul\'un en büyük parklarından biri ve her nisan lalelerle dolan bir bahçe.\n\n'
        'Bu yamaçların hikâyesi Bizans\'a kadar gidiyor. O dönemde bütün alan servi ağaçlarıyla kaplıydı ve "Servi Ormanı" anlamına gelen Kyparades adıyla anılıyordu. 16. yüzyılın ortasında arazi Osmanlı nişancısı Feridun Bey\'e verildi ve "Feridun Bey Bahçesi" oldu.\n\n'
        'Bugünkü adın arkasında bir teslim hikâyesi var. 17. yüzyılda Sultan IV. Murad bu araziyi Emir Güne Han\'a armağan etti. İngilizce kaynaklara göre Emir Güne Han, kuşatılan kalesini direnmeden teslim edip padişahla birlikte İstanbul\'a gelen bir Safevi komutanıydı. Türkçe kaynaklar onu Emirgûneoğlu Yusuf Paşa olarak anıyor. Bahçenin adı "Emirgûne" oldu ve zamanla "Emirgan"a dönüştü.\n\n'
        'Koru yüzyıllar boyunca birçok kez el değiştirdi. 1860\'ların sonunda Mısır Hıdivi İsmail Paşa\'nın oldu. İsmail Paşa tahttan indirilince önce Napoli\'de yaşadı, sonra Emirgan\'a yerleşti ve ölümüne kadar burada sürgünde kaldı. Koru, kıyıdaki büyük ahşap yalısının arka bahçesiydi. Korunun içindeki üç köşk de onun döneminden kalma.\n\n'
        '1930\'larda mirasçıları araziyi Satvet Lütfi Tozan\'a sattı. 1940\'larda, Vali ve Belediye Başkanı Lütfi Kırdar döneminde koru şehre geçti ve 1943\'te halka açıldı.\n\n'
        'Köşklere renklerine göre ad verilmiş: Sarı Köşk, Pembe Köşk ve Beyaz Köşk. 1979-1983 arasında Çelik Gülersoy yönetimindeki Turing ve Otomobil Kurumu onları onarıp kafe ve lokanta olarak açtı.\n\n'
        'Yürürken ağaçlara bakın. Koruda 120\'den fazla türden bitki var: fıstık çamı, Lübnan sediri, Himalaya sediri, sekoya, mabet ağacı ve kâfur ağacı bunlardan birkaçı. Lale Devri\'ne adını veren lale de korunun simgesi; her nisan burada Lale Festivali düzenleniyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Emirgân Korusu',
        'https://tr.wikipedia.org/wiki/Emirg%C3%A2n_Korusu',
      ),
      HikayeKaynagi(
        'Wikipedia: Emirgan Park',
        'https://en.wikipedia.org/wiki/Emirgan_Park',
      ),
    ],
  ),
  'osm-w61736367': UzunHikaye(
    metin:
        'Üsküdar\'da, Boğaziçi Köprüsü\'nün hemen yanında, denizin kıyısında bir saray duruyor: Beylerbeyi Sarayı. Sultan Abdülaziz onu yazlık saray ve yabancı devlet konuklarını ağırlamak için yaptırdı.\n\n'
        'Bu kıyıda önce başka bir saray vardı. II. Mahmud 1832\'de burada ahşap bir yazlık saray yaptırmıştı. 1851\'de Sultan Abdülmecid buradayken yangın çıktı. O günden sonra saray "uğursuz" sayılıp kullanılmadı ve 1861\'de Abdülaziz\'in emriyle yıkıldı.\n\n'
        'Yeni sarayın inşaatı 6 Ağustos 1863\'te başladı. Mimarı Sarkis Balyan; bazı kaynaklar kardeşi Agop Balyan\'ı da sayıyor. Eşyalarının seçilip yerleştirilmesinden sonra resmî açılış 21 Nisan 1865\'te yapıldı.\n\n'
        'Abdülaziz denizi çok severdi. Bu yüzden saray tavanlarındaki bazı çerçeve ve kartuşlara deniz ve gemi resimleri işlettirdi. Zemin katta suyu denizden gelen, üstü camla örtülü bir havuz var. Üst kattaki büyük salona Kabul Salonu deniyor. Odalarda Hereke halıları, Fransız Baccarat avizeleri ve Mısır hasırları bulunuyor.\n\n'
        'Saray ünlü konuklar ağırladı. Fransa İmparatoriçesi Eugénie, 1869\'da Süveyş Kanalı\'nın açılışına giderken buraya uğradı. Anlatılana göre sarayı o kadar beğendi ki konuk odasının penceresinin bir kopyasını Paris\'teki Tuileries Sarayı\'ndaki yatak odasına yaptırdı. Avusturya-Macaristan İmparatoru Franz Joseph, Karadağ Kralı Nikola ve Alman İmparatoru II. Wilhelm de burada kaldı. 1934\'te Atatürk\'ün davetlisi olarak gelen İran Şahı Rıza Pehlevi de bu sarayda ağırlandı.\n\n'
        'Sarayın hüzünlü bir hikâyesi de var. Tahttan indirilen II. Abdülhamid, hayatının son altı yılını burada ev hapsinde geçirdi ve 10 Şubat 1918\'de bu sarayda öldü.\n\n'
        'Sarayı en iyi denizden görürsünüz. Kıyıda iki ayrı deniz köşkü var: biri harem, biri selamlık için. Saray bugün müze olarak gezilebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Beylerbeyi Sarayı',
        'https://tr.wikipedia.org/wiki/Beylerbeyi_Saray%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Beylerbeyi Palace',
        'https://en.wikipedia.org/wiki/Beylerbeyi_Palace',
      ),
    ],
  ),
  'osm-w685291099': UzunHikaye(
    metin:
        'Haliç\'in en üst ucunda, Alibeyköy ve Kağıthane derelerinin birleştiği yerde, tuğla duvarlı büyük bir yapı duruyor. Bugün bir üniversite kampüsünün içindeki bu bina, İstanbul\'un ilk ışıklarının yandığı yer: Silahtarağa Elektrik Santrali.\n\n'
        'Hikâye 1910\'da başlar. Budapeşteli Ganz şirketi, bir Belçika ve bir Macar bankasıyla birlikte Osmanlı Anonim Elektrik Şirketi\'ni kurar ve elli yıllık bir imtiyaz alır. Santral 11 Şubat 1914\'te çalışmaya başlar. Osmanlı topraklarındaki ilk şehir ölçeğinde elektrik santralidir; ondan önce yalnız Tarsus yakınında 1902\'de kurulmuş küçük bir hidroelektrik santrali vardı. Ürettiği elektrik önce İstanbul\'un tramvaylarını yürüttü, sonra Dolmabahçe Sarayı\'nı aydınlattı; ardından şehrin varlıklı semtlerine yayıldı. 1950\'lere kadar İstanbul\'un elektriğini üreten tek yer burasıydı.\n\n'
        'Santral başta altışar megavatlık üç jeneratörle çalışıyordu, gücü zamanla 80 megavata çıktı. 1937\'de devletleştirildi, 1938\'de İstanbul Belediyesi\'ne ve İETT\'ye geçti, sonra Etibank\'ın ve Türkiye Elektrik Kurumu\'nun oldu. 13 Mart 1983\'te artık kârlı olmadığı için kapatıldı ve yaklaşık yirmi yıl kaderine terk edildi. 1991\'de korunması gereken kültür varlığı olarak tescil edildi.\n\n'
        '2002\'de İstanbul Bilgi Üniversitesi\'nin kurucularından Oğuz Özerden, alanı iki müzesi olan bir kampüse dönüştürmeyi önerdi. Proje üç yılda tamamlandı; adı "santral" kelimesinden gelen santralistanbul, 8 Eylül 2007\'de açıldı.\n\n'
        'Enerji Müzesi\'nde mimar Han Tümertekin eski türbinleri, jeneratörleri ve makineleri neredeyse ilk hâlleriyle türbin salonunda bıraktı. Eskiden kömürü taşıyan bantların yerine cam yürüyen merdivenler kondu. On iki metre yükseklikte asılı bir platform salona tepeden bakmayı sağlıyor ve sizi kontrol odasına götürüyor. Kontrol odası ise yalnız temizlenerek bırakıldı: kadranlar, düğmeler ve kollar yerli yerinde.\n\n'
        'Kontrol odasına girince bir an durun ve panolara bakın: 1914\'te İstanbul\'un tramvaylarını yürüten ve sarayın lambalarını yakan elektrik, tam bu odadan yönetiliyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Silahtarağa Power Station',
        'https://en.wikipedia.org/wiki/Silahtara%C4%9Fa_Power_Station',
      ),
      HikayeKaynagi(
        'Wikipedia: SantralIstanbul',
        'https://en.wikipedia.org/wiki/SantralIstanbul',
      ),
    ],
  ),
  'osm-n6180706492': UzunHikaye(
    metin:
        'Dolmabahçe Sarayı\'nın yanındaki Saray Koleksiyonları Müzesi, sarayların vitrinlerine sığmayan bir dünyayı saklıyor: padişahların ve saray halkının günlük hayatında kullandığı eşyalar. Müze, Cumhurbaşkanlığı Milli Saraylar İdaresi\'ne bağlı.\n\n'
        'Buradaki eşyalar Dolmabahçe ve Beylerbeyi saraylarından, Küçüksu, Maslak, Ihlamur ve Aynalıkavak kasırlarından geliyor; sarayların kendi odalarında sergilenemeyen parçalar burada toplanıyor. Müze küratörü Güller Karahüseyin\'in 2019\'da anlattığına göre koleksiyonda 60 bine yakın obje var. Depolar 18 ile 22 derece arasında tutuluyor. Koleksiyon, gündelik araçların yaklaşık iki yüz yıllık değişimini gösteriyor.\n\n'
        'Vitrinlerdeki her parçanın bir hikâyesi var. Sultan Abdülhamid\'e ilk telefon 1880\'de Yıldız Şale\'de geldi; İstanbul\'a 1881\'de telefon hattı döşendi. Sultan Reşad döneminden kalma santral, aynı anda yirmi aboneyi bağlayabiliyordu. Fotoğrafa meraklı olan Abdülhamid\'in her yeri fotoğraflattığı bilinir; müzedeki panoramik makine çift mercekle çekim yapıyor ve iki görüntü birlikte bakılınca üç boyutlu görünüyor.\n\n'
        'Sultan Abdülaziz\'in 1870\'te sarayları yangından korumak için aldığı yangın tulumbası hâlâ çalışıyor. İstanbul\'un yangınlarla geçen yüzyıllarında tulumbacı teşkilatının III. Ahmed döneminde kurulduğunu da hatırlatıyor. Abdülhamid\'in Cuma namazından sonra bindiği, iki beyaz atın çektiği fayton da burada sergileniyor. Kâğıt kırpma makinesi gibi bugün sıradan görünen eşyaların erken örneklerini görmek de ayrı bir şaşkınlık.\n\n'
        'Telefon santralinin önünde durun ve kabloların takıldığı küçük deliklere bakın: aynı anda yalnız yirmi kişinin konuşabildiği bir saray, bugünkü telefonlarımızdan çok uzak değil.',
    kaynaklar: [
      HikayeKaynagi(
        'NTV: Saray Koleksiyonları Müzesi ziyaretçilerini bekliyor (24 Eylül 2019)',
        'https://www.ntv.com.tr/sanat/saray-koleksiyonlari-muzesi-ziyaretcilerini-bekliyor,nLmxcYTBU0a78ihavyvU9Q',
      ),
    ],
  ),
  'osm-w25512785': UzunHikaye(
    metin:
        'Sultanahmet Camii\'nin güneydoğusunda, iki yanı dükkânlarla dolu uzun ve dar bir sokak uzanıyor. Halılar, kilimler, çiniler arasında yürürken çoğu kişi bu sokağın camiyle birlikte doğduğunu bilmez. Burası Arasta Çarşısı.\n\n'
        '"Arasta", bir caminin yanında ya da içinde sıralanan dükkânlara verilen ad. Dükkânların kirası camiye gelir olarak bağlanır; bu para caminin bakımı ve onarımı için kullanılır. Sultan Ahmed Külliyesi\'nin arastası da bu amaçla, dış avlunun güney tarafında, sokağın iki yanında dükkânlar dizilerek yapıldı ve 1617\'de tamamlandı. Külliyenin yapımı mimarbaşı Sedefkâr Mehmed Ağa\'ya verilmişti.\n\n'
        'Bir zamanlar arastada 200 kadar dükkân bulunduğu biliniyor. Çarşı 1912\'deki bir yangında harap oldu ve uzun süre yarı terk edilmiş hâlde kaldı. Vakıflar İdaresi 1982-1985 arasında arastayı onarıp bir turistik çarşı olarak düzenledi. Bugün yaklaşık seksen dükkân ayakta; Atmeydanı\'na bakan duvarda da yedi dükkândan beşi duruyor.\n\n'
        'Çarşının bir sürprizi daha var: hemen altında, Bizans\'ın Büyük Saray\'ından kalma zemin mozaiklerinin sergilendiği Büyük Saray Mozaikleri Müzesi bulunuyor. Yani dört yüz yıllık bir Osmanlı çarşısında yürürken ayaklarınızın altında çok daha eski bir sarayın döşemesi uzanıyor.\n\n'
        'Bugün arasta Türkiye\'nin dört bir yanından gelen el dokuması halılar, kilimler, çiniler ve hediyelik eşyalarla dolu. Pazarlık da hâlâ alışverişin bir parçası.\n\n'
        'Sokağın ortasında durun ve dükkânların üstündeki kubbeli ve kemerli sıraya bakın; sonra camiye doğru dönün: bu dükkânların kirası dört yüz yıldır o kubbelerin bakımına gidiyor.',
    kaynaklar: [
      HikayeKaynagi(
        'TDV İslâm Ansiklopedisi: Sultan Ahmed Camii ve Külliyesi',
        'https://islamansiklopedisi.org.tr/sultan-ahmed-camii-ve-kulliyesi',
      ),
      HikayeKaynagi(
        'istanbul.com: Arasta Çarşısı',
        'https://istanbul.com/tr/blog/historical-bazaars-markets/arasta-bazaar',
      ),
    ],
  ),
  'osm-w314202173': UzunHikaye(
    metin:
        'Kadıköy\'de, 60. Yıl Göztepe Parkı\'nın içindeki iki katlı bir bina, Türk sinemasının en sevilen yüzlerinden birine ayrıldı: Kemal Sunal Müzesi.\n\n'
        'Bina eskiden İstanbul Büyükşehir Belediyesi\'nin Anadolu Parklar ve Bahçeler Şube Müdürlüğü\'ydü. Belediye onu bir müzeye dönüştürdü ve müze Mart 2024\'te, Sunal\'ın ailesi, dostları ve sanat dünyasından isimlerin katıldığı bir törenle açıldı. Haberlere göre müzenin hayata geçmesinde şair ve yazar Sunay Akın\'ın da emeği var.\n\n'
        'Kemal Sunal, kökleri Yeşilçam\'a uzanan bir oyuncuydu. Hababam Sınıfı, Kapıcılar Kralı ve Davaro gibi filmlerle milyonların sevgisini kazandı; birçok filminde canlandırdığı "Şaban" karakteri neredeyse kendi adı kadar tanındı. 2000 yılında hayatını kaybetti.\n\n'
        'Müzede film afişleri, filmlerde giydiği kostümler, kişisel eşyaları ve bir balmumu heykeli sergileniyor. Geçici sergiler için ayrılmış alanlar ve sinema tarihine ayrılmış bir kütüphane de var. Eşi Gül Sunal\'ın açılışta anlattığına göre sergilenenler, onun biriktirdiklerinin yalnızca küçük bir kısmı. Kemal Sunal oyunculuğa başladığı günden beri kullandığı takma sakalını, bıyığını ve kaş kalemini saklamış. Gül Sunal, eşinin bir gün "Belki bir gün bir müze olur" dediğini de hatırlatıyor; müze, onun bu dileğinin gerçekleşmesi.\n\n'
        'Kostümlerin önünde bir an durun ve takma bıyığa, kaş kalemine yakından bakın: perdede bir yüzü "Şaban" yapan şeylerin ne kadar küçük olduğunu görmek insanı şaşırtıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Hürriyet Daily News: Museum honoring Turkish comedy legend opens in Istanbul (19 Mart 2024)',
        'https://hurriyetdailynews.com/museum-honoring-turkish-comedy-legend-opens-in-istanbul-191725',
      ),
      HikayeKaynagi(
        'İBB Atatürk Kitaplığı: Kemal Sunal Müzesi',
        'https://ataturkkitapligi.ibb.gov.tr/en/Kitaplik/Muzelerimiz/Kemal-Sunal-Muzesi/33',
      ),
    ],
  ),
  'osm-w177970926': UzunHikaye(
    metin:
        'Avcılar\'da, Küçükçekmece Gölü\'nün kıyısında yüzyıllardır görünen kalıntılar var. Bugün çoğu yerde "Bathonea" adıyla, hatta "kayıp şehir" diye anılıyorlar; ama hikâyesi bu kadar kesin değil.\n\n'
        'Kalıntılar hiçbir zaman gözden kaybolmadı. 1930\'da İsviçreli arkeolog Ernest Mamboury burayı ayrıntılı olarak inceledi ve bazı antik kaynaklara dayanarak Rhegion kasabası olarak tanımladı. 2009\'da ise yeni bir öneri geldi: burası Helenistik ve Roma dönemine ait Bathonea olabilirdi. Bu öneri kısa sürede kesin bilgi gibi yayıldı ve büyük ilgi gördü. Kazılar Kocaeli Üniversitesi\'nden Doç. Dr. Şengül Aydıngün yönetiminde sürüyor.\n\n'
        'Peki "Bathonea" adı nereden geliyor? Klasik ya da Bizans döneminden hiçbir kaynak burada bir şehirden söz etmiyor. Ad, iki eski kayda dayanılarak konmuş bir isim: Yaşlı Plinius\'un Doğa Tarihi\'nde göle dökülen bir dere "Bathynias" diye geçiyor, keşiş Theophanes de bölgeyi "Bathyasos" diye anıyor. Bunların, Byzantion ya da Rhegion\'a bağlı küçük bir yerleşim biriminin adının farklı söylenişleri olduğu düşünülüyor.\n\n'
        'Anlatılana göre burası bir dönem Bizans imparatorlarının seçkin İskandinav muhafızları Varegler\'in de yurduydu; ama bu iddia bilimsel yayınlardan çok popüler kaynaklarda geçiyor. Arkeologlar da, hiçbir tarihî kaynak burayı anlatmadığı için kesin sonuç çıkarmakta temkinli.\n\n'
        'Gölün kıyısında yürürken kalıntılara bakın ve bir soruyu aklınızda tutun: adı bile tam bilinmeyen bir yer, kim bilir daha neler saklıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Bathonea',
        'https://en.wikipedia.org/wiki/Bathonea',
      ),
    ],
  ),
  'osm-w401282988': UzunHikaye(
    metin:
        'Beylerbeyi Sarayı\'nın bahçelerinde, kuzeydoğu köşede, taş bir köşk Boğaz\'a ve Çamlıca\'ya bakıyor. Adı Sarı Köşk; ama bu adı kendisinden önceki bir yapıdan miras aldı.\n\n'
        'Bugünkü sarayın yerinde daha önce ahşap bir saray vardı. O sarayın köşklerinden biri, dış cephesi sarıya boyandığı için Sarı Köşk diye anılıyordu. Eski saray kısmen ya da tamamen yıkılınca, bugünkü köşk yeni sarayla birlikte 1863-1864 yıllarında yapıldı ve eski adı yaşattı. Sanat tarihçisi Hakan Gülsün, köşkün haremle aynı doğrultuda olmasından yola çıkarak sultanın özel hayatı için yapılmış olabileceğini düşünür. Tavanlardaki gemi resimleri, Sultan Abdülaziz\'in isteğiyle 1868\'de Mason Bey tarafından yapıldı.\n\n'
        'Köşk, sarayın ardından bahçedeki en büyük yapı. Yukarıdan bakıldığında haç biçiminde bir planı var: doğu-batı uzanan bir kütleyi ortadan dik bir kütle kesiyor. Kesme taştan, bodrumun üstünde iki katlı. Cephelerde Neoklasik ve Neobarok üslupları bir arada; tavanlarda çıtalarla çizilmiş geometrik çerçevelerin içinde Moresk ve Barok kalem işleri var.\n\n'
        'Cumhuriyetle birlikte saray 1924\'te millîleştirildi, ertesi yıl Millî Saraylar\'a bağlandı. Saray 1964\'te ziyarete açıldı, 1971\'de "sabotaj ihtimali" gerekçesiyle kapatıldı, 1985\'te müze oldu. Sarı Köşk 1986\'da restore edilerek birinci katı müze, ikinci katı kültür merkezi olarak kullanılmaya başladı. 2013\'ten beri ise Başbakanlık, ardından Cumhurbaşkanlığı çalışma ofisi olarak kullanılıyor; bu yüzden içi ziyarete açık değil.\n\n'
        'Beylerbeyi Sarayı\'nı gezerken bahçenin yukarı setlerine doğru bakın: adını yüz elli yıl önce yıkılan sarı boyalı bir köşkten alan bu taş yapı, sarayın en sessiz komşusu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sarı Köşk (Üsküdar)',
        'https://tr.wikipedia.org/wiki/Sar%C4%B1_K%C3%B6%C5%9Fk_(%C3%9Csk%C3%BCdar)',
      ),
    ],
  ),
  'osm-w23261420': UzunHikaye(
    metin:
        'Yedikule\'nin yanında, Marmara kıyısından kuzeye doğru tepe tepe tırmanan kalın taş ve tuğla duvarlar başlıyor. Bunlar Konstantinopolis\'in kara surları; şehri bin yıl boyunca koruyan savunma hattının en güçlü parçası.\n\n'
        'Şehri çeviren surların toplam uzunluğu 22 kilometre: 5,5 kilometresi Haliç kıyısında, 9 kilometresi Marmara kıyısında, 7,5 kilometresi de karada. Kara surları adını İmparator II. Theodosius\'tan alıyor. İlk aşama, imparator henüz çocukken Doğu\'nun valisi Anthemius\'un yönetiminde yapıldı ve bir yasaya göre 413\'te tamamlandı. 1993\'te bulunan bir yazıt ise işin dokuz yıl sürdüğünü söylüyor; yani yapım 404-405 civarında, Arcadius döneminde başlamış olmalı.\n\n'
        '447\'de büyük bir deprem duvarın büyük kısmını, 57 kulesiyle birlikte yıktı. Tam o sırada Attila Balkanlar\'daydı ve şehir tehdit altındaydı. Bizans vakanüvislerine ve yerinde bulunan üç yazıta göre, onarımda şehrin araba yarışı takımlarının taraftarları çalıştırıldı ve surlar 60 günde yeniden ayağa kaldırıldı.\n\n'
        'Kara surları üç kattan oluşur. En dışta 20 metreden geniş, 10 metreye yakın derinlikte bir hendek vardı. Onun ardında 8,5-9 metrelik dış duvar, en içte ise 12 metre yüksekliğinde, 4,5-6 metre kalınlığında ana duvar yükselir. Ana duvarda 96 kule var. Kireçtaşı blokların arasına düzenli aralıklarla tuğla şeritler örülmüş; bu şeritler hem süs hem de taş cepheyi harç çekirdeğe bağlayıp duvarı depreme karşı güçlendirmek için. Hendekle birlikte bütün savunma hattının eni 70 metreyi buluyor.\n\n'
        'Surlar yüzyıllar boyunca depremlerden ve Lykos deresinin taşkınlarından zarar gördü ve defalarca onarıldı; onarımı yaptıran imparatorların adları yazıtlarda duruyor. 1204\'teki Latin işgalinden sonra bakımsız kaldılar. 1422 ve 1453 kuşatmalarında Bizanslılar iki duvarı birden tutacak kadar kalabalık olmadığından savunmayı dış duvarda topladı. Osmanlı döneminde de ayakta kalan surlar, şehre gelen yabancıların seyahatnamelerine girdi. 16. yüzyıldan bir Çin coğrafya kitabı bile "Şehrin iki duvarı vardır" diye yazıyor.\n\n'
        'Bugün hendeklerin bir kısmı bostana dönüşmüş. Duvarın dibinde yürürken kulelerin arasındaki mesafeye bakın: çoğu 40 ile 60 metre arasında. Her kulenin üst odasında gözetleme ve atış pencereleri vardı; nöbetçiler şehri buradan bekliyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Konstantinopolis Surları',
        'https://tr.wikipedia.org/wiki/Konstantinopolis_Surlar%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Walls of Constantinople',
        'https://en.wikipedia.org/wiki/Walls_of_Constantinople',
      ),
    ],
  ),
  'osm-w32396296': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın içinde, revaklarla çevrili sekizgen, kubbeli küçük bir köşk duruyor: Bağdat Köşkü.\n\n'
        'Köşkün yapımına IV. Murad Bağdat seferine giderken başlandı ve 1639\'da bitti. Tarihçi Naima\'nın yazdıklarına göre içerideki süslemelere padişahın ölümünden sonra da bir süre devam edildi. Planı, yine IV. Murad\'ın yaptırdığı Revan Köşkü\'ne benziyor: kubbeli bir orta mekân, dört yana açılan dört eyvanla genişliyor. Eyvanlar hem yer kazandırıyor hem de manzarayı dört yöne çoğaltıyor.\n\n'
        'İçerisi kapı ve pencere söveleri ile dolap kapakları dışında yerden kubbe kasnağına kadar çiniyle kaplı. Duvarlar boyunca uzanan çini yazı kuşağında Besmele ile başlayan Ayetü\'l-Kürsi var. Kapılar, pencereler ve dolap kapakları abanozdan; ana kapı dışındakiler fildişi, sedef ve bağa kakmalı. Dış cephede Türkiye\'den Mısır\'a, İtalya\'dan İspanya\'ya pek çok antik taş ocağından gelmiş renkli mermerler yan yana duruyor.\n\n'
        'Köşk, padişahın sabah namazından sonra kahvesini içtiği dinlenme yeriydi. I. Abdülhamid ve III. Selim dönemlerinde has odanın kütüphanesi olarak kullanıldı. Revakların arası zaman zaman camekânla kapatıldı, 1972\'de bu camlar kaldırılarak köşk bugünkü açık görünümüne kavuştu. Revaktan içeri bakın: çinilerin, abanoz kapakların ve sedef kakmaların hepsi bu küçük odanın içine sığdırılmış.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bağdat Köşkü',
        'https://tr.wikipedia.org/wiki/Ba%C4%9Fdat_K%C3%B6%C5%9Fk%C3%BC',
      ),
    ],
  ),
  'osm-w103907818': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın üçüncü avlusuna Bâbüssaâde\'den geçer geçmez tam karşınızda bir köşk çıkar: Arz Odası. Osmanlı padişahları devlet işlerini burada yürütür, resmî kabulleri burada yapardı.\n\n'
        'Divan toplantısı bittikten sonra, ikindi vakti sadrazam buraya gelir ve gündemi padişaha arz ederdi; bu görüşmeye Arz Divanı ya da İkindi Divanı denirdi. Yabancı elçiler burada kabul edilir, sefere çıkan komutanlara Sancak-ı Şerif burada törenle teslim edilirdi.\n\n'
        'Yapının kökü II. Mehmed dönemine uzanıyor, bugünkü düzeni ise büyük ölçüde I. Süleyman\'ın 1526-1528 yılları arasında yaptırdığı yeniden inşadan geliyor. Taht kubbesindeki manzum tarihlere göre sedir biçimindeki taht 1597-1598\'de, III. Mehmed döneminde yenilendi. Ahşap iç kubbe lacivert zemin üzerine altın yıldızlarla süslüydü; mavi ve altın, elçilere hanedanın gücünü ve zenginliğini göstermek için seçilmiş renklerdi.\n\n'
        'Önde iki, arkada bir kapı var. Padişah arka kapıyı kullanırdı, devlet adamları ve elçiler öndeki kapılardan girerdi. Soldaki kapı ile demir parmaklıklı pencerenin olduğu bölümde elçilerin getirdiği hediyeler sunulduğu için buraya "pişkeş kapısı" da dendi. 1856 yangınında çinilerin, sedef ve bağa kakmalı kanatların önemli bir kısmı zarar gördü; Abdülmecid döneminde ampir üslupta yeniden düzenlenen yapı bugüne o hâliyle geldi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Arz Odası',
        'https://tr.wikipedia.org/wiki/Arz_Odas%C4%B1',
      ),
    ],
  ),
  'osm-w103907772': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın ikinci avlusunda, arkasında yükselen yüksek kulesiyle sarayın her yerinden görülen kubbeli bir yapı var: Kubbealtı, yani Divan-ı Hümayun\'un toplandığı yer. Osmanlı devletinin işleri burada konuşulur, burada karara bağlanırdı.\n\n'
        'İlk yapı II. Mehmed döneminde ahşaptan yapıldı. I. Süleyman döneminde Mimarbaşı Alaeddin onu 1527-1529 yıllarında yeniden inşa etti ve Kubbealtı bugünkü görünümünü kazandı. 1792\'de III. Selim döneminde, 1819\'da da II. Mahmud döneminde onarıldı; cephedeki iki kitabe bu iki padişahın dönemine ait. Yapı kubbelerden oluştuğu için altındaki odalara kubbealtı, burada görevli vezirlere de kubbealtı veziri denirdi.\n\n'
        'Divan haftada dört gün, cumartesi, pazar, pazartesi ve salı toplanırdı. Ortada sadrazam, çevredeki sedirlerde kubbealtı vezirleri ile Anadolu ve Rumeli kazaskerleri otururdu. Padişah ise sadrazamın yerinin üstündeki Kasr-ı Adil adlı kafesli pencereden toplantıyı izlerdi. 16. yüzyıldan itibaren padişahın toplantılara doğrudan katılması azaldı; görünmeden izlemek saray teşrifatının bir parçası oldu. Toplantıdan sonra üç sofra kurulur, yemekten sonra sadrazam padişaha arza giderdi. Padişah kızlarının nikâhları da burada kıyılırdı.\n\n'
        'Yan salon Divan-ı Hümayun Kalemi\'ydi; üçüncü kubbenin altındaki salonda devletin defterleri sandıklarda saklanır, her divan günü mühr-i hümayunla mühürlenirdi. Devlet işleri Bâbıâli\'de görülmeye başlayınca Kubbealtı işlevini kısmen yitirdi. Kafesli pencereye bakın: padişah divanı oradan, görünmeden dinlerdi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kubbealtı',
        'https://tr.wikipedia.org/wiki/Kubbealt%C4%B1',
      ),
    ],
  ),
  'osm-w32396111': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nda Divan Avlusu\'nun sonunda gösterişli bir kapı açılıyor: Bâbüssaâde, yani Saadet Kapısı. İkinci avludan üçüncü avluya geçilen bu kapı, sarayın en önemli kapısı sayılırdı.\n\n'
        'Kapı, devlet işlerinin yürüdüğü dış saray, yani Birun ile padişahın daireleri ve Enderun okulunun bulunduğu iç sarayın buluştuğu yerdi. Bu yüzden bir geçitten çok bir eşikti: ötesine yalnız belirli görevliler ve özel izinle kabul edilenler geçebilirdi. Akağalar Kapısı ya da Arz Kapısı diye de anılırdı.\n\n'
        'Kapı ve önündeki revak Fatih Sultan Mehmed döneminde yapıldı. Tahta çıkış ve bayram törenlerinde padişah bu kapının önünde otururdu ve törenler yüzyıllar boyunca hep aynı yerde yapıldı. Savaşa çıkacak sadrazama Sancak-ı Hümayun da burada törenle teslim edilirdi.\n\n'
        'Kapının önünde durun ve arkanıza bakın: Divan meydanı arkada kalıyor, önünüzde ise yalnız seçilmişlerin girebildiği iç dünya başlıyor. Yüzyıllarca bu adımı atabilen pek az insan vardı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bâbüssaâde',
        'https://tr.wikipedia.org/wiki/B%C3%A2b%C3%BCssa%C3%A2de',
      ),
    ],
  ),
  'osm-w329233909': UzunHikaye(
    metin:
        'Ayvansaray\'da, surların hemen içinde, Haliç\'e yakın Çember Sokak\'ta küçük, kubbeli bir cami var. Mahallede Hazreti Cabir Camii diye bilinen bu yapının resmî adı Atik Mustafa Paşa Camii; aslında bir Bizans kilisesi.\n\n'
        'Kilisenin kime adandığı uzun süre belirsiz kaldı. Bugün en olası görüş, buranın Blakhernai Sarayı\'nın Aziz Thekla Kilisesi olduğu. 9. yüzyılın ortasında İmparator Theophilos\'un büyük kızı Prenses Thekla, adını taşıdığı azize adanmış küçük bir dua yerini genişletti. 1059\'da İmparator I. İsaakios Komnenos bir av kazasından sağ kurtulduğu için şükran olarak burada daha büyük bir kilise yaptırdı. Kilise güzelliğiyle ünlüydü; Anna Komnena, büyükannesi Anna Dalassena\'nın burada sık sık dua ettiğini yazar.\n\n'
        '1509 depreminde kubbe yıkıldı. Kapıcıbaşı, sonra sadrazam olan Koca Mustafa Paşa hasarı onartıp yapıyı camiye çevirdi. 1729\'daki büyük Balat yangınında, ardından 1894 depreminde yeniden zarar gördü; deprem minareyi yıktı ve cami ancak 1906\'da yeniden ibadete açıldı. 1957\'de güney cephedeki badananın altında Aziz Kosmas, Aziz Damianos ve Başmelek Mikail\'i gösteren freskler bulundu.\n\n'
        'Caminin apsisinde Hazreti Cabir\'e atfedilen bir türbe var. Anlatılana göre Cabir, Eyüp Sultan\'ın arkadaşlarından biriydi ve 678\'deki ilk Arap kuşatmasında burada şehit düştü; cami adını ondan alıyor. Kemerlere ve onları taşıyan ayaklara bakın: kubbe Osmanlı, ama altındaki taşıyıcılar Bizans\'tan kalma.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Atik Mustafa Paşa Camii',
        'https://tr.wikipedia.org/wiki/Atik_Mustafa_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Atik Mustafa Pasha Mosque',
        'https://en.wikipedia.org/wiki/Atik_Mustafa_Pasha_Mosque',
      ),
    ],
  ),
  'osm-w165717590': UzunHikaye(
    metin:
        'Beyoğlu\'nda İstanbul\'a pek benzemeyen sivri pencereli, Viktorya dönemi Gotik üslubunda bir kilise yükseliyor: Kırım Anıt Kilisesi, resmî adıyla Galata Christ Church.\n\n'
        'Kilise, Sultan Abdülmecid\'in bağışladığı arazi üzerine, Kırım Savaşı\'nda ölen İngiliz askerlerinin anısına yapıldı. Fikir 1856\'da ortaya atıldı ve bir yarışma açıldı; kazanan mimar William Burges\'ti. Ama onay komitesindeki çekişmeler ve tasarımın "İngiliz olmadığı" kaygısı yüzünden Burges 1863\'te görevden alındı, yerine George Edmund Street getirildi. Kilise 1864-1868 yılları arasında inşa edildi.\n\n'
        'Cemaat azalınca kilise 1978\'de kapandı. Restorasyonun büyük kısmını, Irak\'ın Kuveyt\'i işgali sırasında İstanbul\'a kaçan bir grup Sri Lankalı mülteci yaptı ve kilise Eylül 1991\'de yeniden açıldı. Bodrum katı o günden beri İstanbul\'a sığınan mültecilere ve göçmenlere yardımın merkezi; kilise son yıllarda 2000\'den fazla evsize kapısını açtı.\n\n'
        'İçeride 1911\'de İngiltere\'de yapılmış bir org, Londra\'dan getirilmiş ferforje bir merdiven ve org odasında son padişah VI. Mehmed\'i sürgüne götüren savaş gemisinin bayrağı var. 1923\'te Gelibolu\'da ölenlerin anısına dikilen ahşap paravanı İskoç ressam Mungo McCosh 1995-2005 arasında İstanbul silueti önünde azizlerle süsledi. Paravana yakından bakın: bir resimde çocuk İsa\'nın elinde simit var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kırım Kilisesi',
        'https://tr.wikipedia.org/wiki/K%C4%B1r%C4%B1m_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Crimea Memorial Church',
        'https://en.wikipedia.org/wiki/Crimea_Memorial_Church',
      ),
    ],
  ),
  'osm-w61671158': UzunHikaye(
    metin:
        'Sirkeci\'de, Hamidiye Caddesi boyunca uzanan, iki köşesinde kuleleri olan taş cepheli büyük bir bina var: 4. Vakıf Han. Yüz yıl önce İstanbul\'un en modern iş hanlarından biriydi.\n\n'
        'Bina, I. Abdülhamid\'in Hamidiye Külliyesi\'nin yerine yapıldı. Tasarlayan, Evkaf Nezareti\'nde inşaat ve onarım dairesinin başında bulunan Mimar Kemaleddin Bey\'di ve bina Birinci Ulusal Mimarlık Akımı\'nın, yani Osmanlı mimarisini yeniden yorumlayan üslubun önemli örneklerinden. 20. yüzyılın başında bölgede büro ihtiyacı çok büyüktü; han bu ihtiyaca cevap vermek için yapıldı.\n\n'
        'Balkan Savaşları ve Birinci Dünya Savaşı inşaatı uzattı; han ancak 1925-1926\'da tamamlanabildi. İşgal yıllarında, 1920\'den 1923\'e kadar, henüz bitmemiş binayı Fransız askerleri "Caserne Victor" adıyla kışla olarak kullandı. Çelik iskeletli binanın yukarıdaki dört katında her katta 37 olmak üzere eşit büyüklükte 148 kiralık büro vardı. İki merdiven arasındaki 30 metrelik mesafe dönemin yangın kurallarına göre belirlenmişti.\n\n'
        '20. yüzyılın son on yıllarında han İstanbul Menkul Kıymetler Borsası\'na ve bankerlerin bürolarına ev sahipliği yaptı. Borsa 1995\'te taşındı, bina bir süre boş kaldı ve 2006\'da otel olarak açıldı. Cepheye bakın: taş ve mermer kaplama ile iki köşe kulesi, Kemaleddin Bey\'in eski mimariyi çelik iskeletli bir iş hanına nasıl giydirdiğini gösteriyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: 4. Vakıf Hanı',
        'https://tr.wikipedia.org/wiki/4._Vak%C4%B1f_Han%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Istanbul 4th Vakıf Han',
        'https://en.wikipedia.org/wiki/Istanbul_4th_Vak%C4%B1f_Han',
      ),
    ],
  ),
  'osm-w235392139': UzunHikaye(
    metin:
        'Caddebostan\'da, Cemil Topuzlu Caddesi\'nde, Marmara kıyısında yüksek ferforje kapısının ardında ahşap kaplı, saat kuleli büyük bir köşk duruyor: Ragıp Paşa Köşkü. Halk arasında "Küçük Dolmabahçe" ya da "Perili Köşk" diye anıldı.\n\n'
        'Ragıp Paşa (1857-1920) Eğriboz\'da doğdu, Mülkiye\'yi bitirip devlet hizmetine girdi ve Yıldız Sarayı\'nda II. Abdülhamid\'in mabeyincisi oldu. Aynı zamanda tüccardı: Tekirdağ\'da rakı fabrikası kurdu, İstiklal Caddesi\'ndeki Afrika, Anadolu ve Rumeli hanlarını yaptırdı. 1908\'de Jön Türk Devrimi\'nin ardından Rodos\'a sürüldü; dönüşünden sonra bu köşkte yaşadı.\n\n'
        'Köşk 1906\'da yapıldı. Mimarı, Sirkeci Garı\'nı da tasarlayan Prusyalı August Jasmund\'du. Üç yapıdan oluşuyordu: paşa için gösterişli bir köşk, kızı Tevhide için daha sade bir köşk ve cadde tarafında tek katlı bir kabul köşkü. Duvarlar kâgir ama dışı ahşap kaplı, bu yüzden ahşap ev gibi görünüyor. İçerideki ahşap tavanlar Rum ustaların varak altın işçiliğiyle süslendi; mermerler İtalya\'dan, parkeler Viyana\'dan getirildi.\n\n'
        'Paşanın ölümünden sonra köşk satıldı; yelken kulübü, askerî cezaevi oldu, kiracıları arasında Vehbi Koç ve Abidin Dino vardı. Sonra uzun süre bakımsız kaldı. Sahil yolundan bakın: saat kulesi ve tahta panjurlu balkonlar, yüz yılı aşkın süredir bu kıyının en tanınan siluetlerinden.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ragıp Paşa Köşkü',
        'https://tr.wikipedia.org/wiki/Rag%C4%B1p_Pa%C5%9Fa_K%C3%B6%C5%9Fk%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Ragıp Pasha Mansion',
        'https://en.wikipedia.org/wiki/Rag%C4%B1p_Pasha_Mansion',
      ),
    ],
  ),
  'osm-w46332545': UzunHikaye(
    metin:
        'Beyoğlu\'nun Aynalıçeşme semtinde, Kamer Hatun Mahallesi\'nde, aşı boyası rengindeki cephesiyle dikkat çeken iki katlı bir bina var: Alman Protestan Kilisesi, Almanca adıyla Kreuzkirche, yani Haç Kilisesi.\n\n'
        'İstanbul\'daki Almanca konuşan Protestan cemaat 14 Temmuz 1843\'te Prusya Krallığı\'nın himayesinde kuruldu. İlk üyeleri şehirde yaşayan Alman zanaatkârlar, tüccarlar, Osmanlı hizmetindeki Prusyalı subaylar ve elçilik mensuplarıydı. Cemaat 1856\'da bu arsayı aldı; 1857\'de alt katı okul ve lojman olacak bina yapıldı, üst kata eklenen ibadet salonu 17 Kasım 1861\'de açıldı. Ocak 1884\'te Alman org yapımcısı Carl Eduard Gesell\'in yaptığı org, 1887\'de de çan geldi. 1889\'da İstanbul\'a gelen Alman İmparatoru II. Wilhelm kiliseyi de ziyaret etti.\n\n'
        'Kilisenin hayatı savaşlarla sarsıldı. 1920\'de Fransız elçiliği binaya el koydu, 1925\'te cemaate geri verildi. 1944\'te ikinci kez el konuldu, 1954\'te iade edildi. Ardından iç mekân yenilendi ve 1958\'te cam sanatçısı Hermann Oetken\'in, haçı on farklı Hristiyan sembolüyle anlatan vitrayları takıldı.\n\n'
        'Bugün yaklaşık 200 üyeli cemaat çoğunlukla İstanbul\'daki Alman şirketlerinde ve okullarında çalışanlardan oluşuyor. İçeri girebilirseniz orga bakın: 1884\'te yapılan Gesell orgu, sütun başlıkları ve oymalı ahşap sıralarla birlikte ilk dönemden bugüne kalanlardan.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Alman Protestan Kilisesi',
        'https://tr.wikipedia.org/wiki/Alman_Protestan_Kilisesi',
      ),
    ],
  ),
  'osm-w316903989': UzunHikaye(
    metin:
        'Aksaray\'da, İstanbul\'un yedi tepesinden birinin üzerinde, tek minareli klasik bir Osmanlı camisi yükseliyor: Cerrah Mehmed Paşa Camii, kısaca Cerrahpaşa Camii.\n\n'
        'Camiyi 1594\'te Cerrah Mehmed Paşa yaptırdı, mimarı Davud Ağa\'ydı. Cami aslında bir külliyenin parçasıydı; diğer yapılar zamanla yok olunca geriye cami ve müştemilatı kaldı. Kare planlı caminin büyük kubbesi altı fil ayağına oturuyor, kuzeyde ve güneyde iki yarım kubbe onu destekliyor. Dört yarım kubbedeki pencereler içeriye bol ışık alıyor.\n\n'
        'Mermer taçkapının üstü mukarnaslı, iki yanında kum saatine benzeyen ince somaki sütunlar var. Mihrapta yeşil renkte, çok değerli özgün bir İznik çinisi, mihrap cephesinin altında da benekli mavi-beyaz İznik bordürü duruyor. Üst sıradaki yuvarlak vitray pencereler özgün; alttakiler 1979\'da yenilendi.\n\n'
        '1820\'de minareye yıldırım düştü; minare yeniden yapıldı ve külahı taştan örüldü, bugün de taş. Minare ve kubbe alemleri ise ilk yapımdan kalma. Son cemaat yerinin kubbeleri ve kemerleri 1979 onarımında yeniden yapıldı. İçeri girince mihraba yaklaşın: yeşil İznik çinisi caminin en değerli parçası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cerrah Mehmed Paşa Camii',
        'https://tr.wikipedia.org/wiki/Cerrah_Mehmed_Pa%C5%9Fa_Camii',
      ),
    ],
  ),
  'osm-w695627910': UzunHikaye(
    metin:
        'Kadıköy\'ün Yeldeğirmeni semtinde, İzzettin Sokak\'ta, Haydarpaşa\'nın eski Yahudi mahallesinde bir sinagog var: Hemdat İsrael Sinagogu. 2017\'de Condé Nast Traveler dergisinin "dünyanın en güzel sinagogları" listesine girdi.\n\n'
        'Hikâyesi bir yangınla başlar. 1872\'de Kuzguncuk\'taki büyük yangından sonra Haydarpaşa tarafına göçen Yahudiler burada sinagog yapmak için arsa aldı. Bölgede yaşayan Rumlar ve Ermeniler buna karşı çıktı; çatışmalar, II. Abdülhamid\'in Selimiye Kışlası\'ndan asker göndermesiyle sona erdi. Sinagogun adındaki "Hemdat" kelimesinin Abdülhamid\'e bir teşekkür olduğu söylenir. 1894 tarihli fermanla izin resmen verildi.\n\n'
        'Sinagogu Avusturyalı mimar Boris Lekav tasarladı, Belçikalı iş insanı Clara de Hirsch bağışta bulundu. İnşaat 1898\'de bitti, içerideki eksikler bir yıl sürdü ve resmî açılış 3 Eylül 1899\'da yapıldı. Ortadaki büyük avize, açılış töreni için Yıldız Sarayı\'nın baş mücevhercisi Aronaci Efendi\'nin Moda\'daki evinden getirildi. Kadınlar bölümü üst katta, ahşaptan.\n\n'
        'Ana kapının üstünde İbranice bir yazı var: "Benim evim dua evidir, bütün milletlere açıktır." Sinagog, Hahambaşılık\'tan izin alınarak ziyaret edilebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Hemdat İsrael Sinagogu',
        'https://tr.wikipedia.org/wiki/Hemdat_%C4%B0srael_Sinagogu',
      ),
      HikayeKaynagi(
        'Wikipedia: Hemdat Israel Synagogue',
        'https://en.wikipedia.org/wiki/Hemdat_Israel_Synagogue',
      ),
    ],
  ),
  'osm-w498861770': UzunHikaye(
    metin:
        'Beşiktaş\'ta, Çırağan Sarayı\'nın karşısında, Çırağan Caddesi ile Yıldız Parkı\'nı bağlayan kısa yolun üstünde küçük, tek minareli, barok bir cami duruyor: Küçük Mecidiye Camii, öbür adıyla Teşrifiye Camii.\n\n'
        'Camiyi 1848\'de Sultan Abdülmecid, saray mimarları Garabet Amira Balyan ve Nigoğos Balyan\'a yaptırdı. Minaresi de dahil olmak üzere geleneksel Osmanlı camilerinden farklı, Avrupa etkisinde bir yapı. Kayıtlara göre temeline Kâbe\'den getirilen toprak karıştırıldı.\n\n'
        'Avlu kapısının üstünde 1848 tarihli bir dörtlük var; dörtlük, camiyi Abdülmecid Han\'ın sarayın yanında yaptırdığını anlatıyor. Cami yaklaşık 400 metrekarelik bir alana oturuyor, avlusuyla birlikte 1600 metrekare tutuyor.\n\n'
        'Çırağan\'da yerleşik bir mahalle olmadığı için caminin sabit bir cemaati yok; gelenler hep yoldan geçenler. Bu yüzden halk arasında "Misafir Camii" diye anılıyor. Yıldız Parkı\'na çıkarken kapının üstündeki yazıya bir bakın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Küçük Mecidiye Camii',
        'https://tr.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCk_Mecidiye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Küçük Mecidiye Mosque',
        'https://en.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCk_Mecidiye_Mosque',
      ),
    ],
  ),
  'osm-w457941709': UzunHikaye(
    metin:
        'Eyüp Sultan\'dan Pierre Loti Kahvesi\'ne çıkan İdrisköşkü Caddesi\'nde, iki sokağa birden açılan avlusuyla ahşap bir cami var: Kaşgari Murtaza Efendi Camii.\n\n'
        'Mescit ve tekkenin yapımına Türkistan kökenli Yekçeşm Ahmed Murteza Efendi 1744\'te başladı ve bir yılda bitirdi. Murteza Efendi 1747\'de öldü; eşiyle birlikte caminin önündeki hazirede yatıyor. Cami ve müştemilatı ahşap, minaresi kesme taştan. Yanında kitabesiz, mermer, çıkrıklı bir kuyu, iki cephede de birer çeşme var.\n\n'
        'Caminin bir adı banisinden, öbür adı tekkeden geliyor: burada bulunan tekkenin ilk şeyhi Kaşgarlı Abdullah Nidayi\'ydi ve oğlu Ubeydullah ile birlikte hazirede yatıyor. Tekkenin son şeyhi, Necip Fazıl Kısakürek\'in de şeyhi olan Abdülhakim Arvasi\'ydi. Hazirede Cemal Paşa ve Ahmet Bican Paşa gibi dönemin devlet adamlarının mezarları da var.\n\n'
        'Cami 2014\'te restorasyona alındı ve 2018\'de yeniden ibadete açıldı. Pierre Loti\'ye yürürken avlu kapısından içeri bir bakın: ahşap cami, taş minare ve kuyu, 18. yüzyıl tekke düzenini bugüne taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kaşgari Murtaza Efendi Cami',
        'https://tr.wikipedia.org/wiki/Ka%C5%9Fgari_Murtaza_Efendi_Cami',
      ),
    ],
  ),
  'osm-w331196574': UzunHikaye(
    metin:
        'Saraçhane Parkı\'nda, Şehzade Camii\'nin avlu duvarının önünde, ağaçların arasında tek başına kalmış küçük bir cami var. Minaresi burgu gibi yivli olduğu için adı Burmalı Mescid.\n\n'
        'Girişteki kitabeye göre camiyi 1540\'ta Mısır kadısı Emin Nureddin Osman yaptırdı; mezarı caminin sol yanında. Tuğladan burmalı minare bir Selçuklu tasarımının kopyası ve İstanbul\'da başka örneği yok. Caminin kubbesi yok; dört devşirme Bizans sütununa oturan çatılı bir revağı var. Giriş, alışılmadık biçimde, ortada değil bir sütunun arkasında.\n\n'
        'Cumhuriyetten önce cami aynı zamanda zikir ve sohbetlerin yapıldığı bir Nakşi dergâhıydı. Zamanla bakımsız kaldı, bir dönem marangoz atölyesi olarak kullanıldı, 1930\'larda harap olduğu için kapalı kaldı. 1955\'te onarılıp yeniden ibadete açıldı.\n\n'
        '1940\'larda Atatürk Bulvarı açılırken çevresindeki pek çok tarihî yapı yıkıldı, Burmalı Mescid ise ayakta kaldı. Bu yüzden bugün parkın ortasında yalnız duruyor. Minareye yakından bakın: tuğlaların oluşturduğu spiral, İstanbul\'da yalnızca burada.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Burmalı Mescid Camii',
        'https://tr.wikipedia.org/wiki/Burmal%C4%B1_Mescid_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Burmalı Mosque',
        'https://en.wikipedia.org/wiki/Burmal%C4%B1_Mosque',
      ),
    ],
  ),
  'osm-w1111181701': UzunHikaye(
    metin:
        'Üsküdar\'ın Aziz Mahmud Hüdayi Mahallesi\'nde küçük, ahşap bir türbe var: Cennet Efendi Türbesi. Burada Aziz Mahmud Hüdayi\'nin müridi Cennet Muhammed Efendi yatıyor.\n\n'
        'Cennet Muhammed Efendi (1574-1665) burayı zaviye olarak yaptırdı ve 1665\'ten beri burada gömülü. Türbe 1800\'lerde yandı. 1870\'te Rabia Adviye Hanım onu ahşap olarak yeniden yaptırdı ve girişine Şeyh Osman Şems Efendi\'nin yazdığı dört beyitlik kitabeyi koydurdu; kitabe Mehmed Mısri tarafından ta\'lik hatla kazındı.\n\n'
        'Türbe 1961\'de bir yangınla bir kez daha yandı. 2012\'de İstanbul Ticaret Odası ile Vakıflar Genel Müdürlüğü\'nün ortak çalışmasıyla aslına uygun olarak yeniden yapıldı.\n\n'
        'İçeride Cennet Muhammed Efendi\'nin yanında eşi ve halifesi, türbeyi yeniden yaptıran Rabia Adviye Hanım ve iki oğlu da yatıyor: Üsküdar Başkomiseri Vehbi Bey ve Miralay Tevfik Bey. İki yangın geçirmiş bu küçük yapı, bir aileyle bir dervişin hikâyesini yan yana saklıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cennet Efendi Türbesi',
        'https://tr.wikipedia.org/wiki/Cennet_Efendi_T%C3%BCrbesi',
      ),
    ],
  ),
  'osm-n2454972018': UzunHikaye(
    metin:
        'Haydarpaşa Garı\'nın karşısında, denize uzanan dalgakıranın üstünde beyaz mermerden bir anıt duruyor: II. Abdülhamid Anıtı.\n\n'
        'Anıt, II. Abdülhamid\'in tahta çıkışının 25. yılı için yapıldı. Mimarı Alexandre Vallaury\'ydi. Tamamı mermer olan anıt 1902\'de bitti ve padişahın doğum günü olan 21 Eylül\'de açıldı. Üzerindeki kitabeye göre anıtı Anadolu Demiryolu Şirketi diktirdi; yani bir demiryolu şirketinin, garın tam karşısına diktiği bir hatıra.\n\n'
        'Anıtın kara tarafında tuğra ile kitabe, deniz tarafında bir arma var. Bugün gördüğünüz tuğra, arma ve kitabe ise özgün değil, sonradan yapılmış.\n\n'
        'Kadıköy\'den gara yürürken dalgakırana bakın: anıtın kara tarafındaki tuğra gara, deniz tarafındaki arma açık denize dönük.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: II. Abdülhamid Anıtı',
        'https://tr.wikipedia.org/wiki/II._Abd%C3%BClhamid_An%C4%B1t%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Abdul Hamid II Monument',
        'https://en.wikipedia.org/wiki/Abdul_Hamid_II_Monument',
      ),
    ],
  ),
  'osm-w973029770': UzunHikaye(
    metin:
        'Kemerburgaz\'ın ormanlık vadilerinde, 35 metre yükseklikte ve 408 metre boyunca uzanan taş bir kemer. Adı "eğri", çünkü İstanbul\'un su kemerleri arasında yolunun ortasında 90 derece dönen tek kemer bu.\n\n'
        'Eğri Kemer, Kırkçeşme suyolunun doğu kolundadır. Kemer 1563\'te bitti; Mimar Sinan\'ın yaptığı su kemerlerinden biridir. Aynı yıl gelen bir sel yapıya zarar verdi ve kemer onarıldı.\n\n'
        'Araştırmalar kemerin hikâyesinin Sinan\'dan da eskiye uzandığını gösteriyor. En alt katında daha önceki bir Roma ya da Bizans su kemerinin parçaları, ikinci katında ise Orta Bizans döneminden kalıntılar olabileceği görüldü. Yani Sinan eski bir kemerin üstüne yeni bir yol kurmuş olabilir.\n\n'
        'Kemerin altından geçerken dönüşü görmek için bir ucundan öbürüne bakın: Taş kemerler vadiyi bir köşeden dönerek aşar.',
    kaynaklar: [
      HikayeKaynagi(
        'The Byzantine Legacy: Eğrikemer Aqueduct',
        'https://www.thebyzantinelegacy.com/egri',
      ),
    ],
  ),
  'osm-w969480621': UzunHikaye(
    metin:
        'Uzuncaova Deresi\'nin üstünden geçen iki katlı bir taş kemer: üstte 13, altta 7 kemer, yaklaşık 110 metre boyunca. Mazul Kemer, Halkalı suyolunun ilk kemeridir.\n\n'
        'Adı "görevden alınmış" demek; neden böyle anıldığı bilinmiyor. Kemer uzun süre Roma ve Bizans dönemine tarihlendi. Son araştırmalar ise daha geç, büyük olasılıkla Fatih Sultan Mehmed döneminde yapıldığını gösteriyor.\n\n'
        'Bu yüzden Mazul Kemer, bir yapının tarihinin yeni araştırmalarla nasıl değişebileceğinin de güzel bir örneği: uzun süre Bizans\'tan kaldığı düşünülen kemerin, büyük olasılıkla Fatih Sultan Mehmed döneminden kalma bir Osmanlı eseri olduğu düşünülüyor. Bugün çevresi yapılarla sarılı olsa da kemer derenin vadisinde hâlâ ayakta. Halkalı suyolunun izini sürmek isteyen biri için yolun başladığı yer burası; suyun şehre doğru yolculuğundaki ilk taş köprü.',
    kaynaklar: [
      HikayeKaynagi(
        'The Byzantine Legacy: Mazulkemer Aqueduct',
        'https://www.thebyzantinelegacy.com/mazul',
      ),
    ],
  ),
  'osm-w499944929': UzunHikaye(
    metin:
        'Ordu Caddesi\'nin kalabalığında, Laleli Camii\'nin köşesinde sekizgen, kubbeli bir türbe duruyor. İçinde iki padişah yatıyor: III. Mustafa ve oğlu III. Selim.\n\n'
        'III. Mustafa, Laleli Külliyesi\'ni yaptıran padişahtır. Padişah 1774\'te ölünce külliyenin içindeki bu türbeye gömüldü. Oğlu ve sonraki padişah III. Selim de babasının yanına defnedildi. Türbede ayrıca III. Mustafa\'nın kızlarının mezarları olduğu anlatılır.\n\n'
        'İçeride duvarları 16. yüzyıldan kalma İznik çinileri kaplar; bu çiniler başka bir yapıdan getirilip yeniden kullanılmıştır. Duvarların üst kısmını bir yazı kuşağı dolaşır. Cephedeki mermer pencere çerçeveleri 19. yüzyılın başında eklendi.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Laleli Mosque',
        'https://en.wikipedia.org/wiki/Laleli_Mosque',
      ),
    ],
  ),
  'osm-w709381141': UzunHikaye(
    metin:
        'Ayasofya\'nın bahçesindeki türbelerden biri Sultan II. Selim\'in türbesidir. Dışarıdan köşeleri pahlanmış bir kare, içeride ise sekizgen bir galeri; üstünde biri yüksek bir kasnağa oturan, öbürü sivri kemerlerle taşınan iki kubbe var.\n\n'
        'Yapımı 1573-74\'te, padişahın emriyle Ayasofya\'ya eklenen yapılarla birlikte başladı ve 1576-77\'de bitti; mimarı Mimar Sinan\'dır. II. Selim türbe bitmeden öldü. Önce aynı alanda kurulan bir otağa gömüldü, türbe tamamlanınca buraya taşındı.\n\n'
        'İçeride duvarlar ikinci sıra pencerelere kadar 16. yüzyılın sır altı çinileriyle kaplı. Kubbede Ra\'d suresinden bir ayet, pandantiflerde Allah, Muhammed, dört halife, Hasan ve Hüseyin\'in adlarını taşıyan madalyonlar var. Sedef kakmalı kapı ve girişteki mukarnas başlıklı breş sütunlar da göze çarpar.\n\n'
        'Girişin iki yanındaki çini panolardan soldakinin ilginç bir hikâyesi var: Dorigny adlı bir Fransız, eksiklerini tamamlama bahanesiyle panoyu söktü, yerine bir taklidini koydu; aslı bugün Louvre Müzesi\'nde. Yani kapıda gördüğünüz sol pano bir kopya.\n\n'
        'Türbede II. Selim\'in yanında hasekisi Nurbanu Sultan, kızları Gevherhan, İsmihan ve Fatma sultanlar, şehzadeleri ve oğlu III. Murad\'ın çocukları yatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'TDV İslâm Ansiklopedisi: Selim II Türbesi',
        'https://islamansiklopedisi.org.tr/selim-ii-turbesi',
      ),
    ],
  ),
  'osm-w534077493': UzunHikaye(
    metin:
        'Ayvansaray\'da, Haliç kıyısındaki deniz surlarının hemen ardında, Prodromos Kapısı\'na yaklaşık 200 metre uzaklıkta sade bir kilise duruyor: Selanikli Aziz Dimitrios\'a adanmış Aya Dimitri Kilisesi.\n\n'
        'Geleneğe göre kuruluşu 1204\'e uzanır; ama kayıtlarda ilk kez 1334\'te geçer. Kilise birçok felakete uğradı: 1640\'ta bir yangın zarar verdi; kubbesi ve mozaikleri, büyük olasılıkla 1719 civarındaki bir depremden ve 1729 Balat yangınından sonra çöktü. 1730\'da Patrik II. Paisios zamanında yeniden yapıldı, 1933 ve 1960\'ta onarıldı.\n\n'
        'Kilisenin en ilginç dönemi 16. yüzyılın sonudur. 1597\'de Patrik I. Meletios Pegas kiliseyi satın aldı ve 1597-1601 arasında burası Ekümenik Patrikhane\'nin merkezi olmuş olabilir. Yani bir süre Ortodoks dünyasının yönetimi bu küçük kiliseden yürütüldü.\n\n'
        'Bugünkü yapı dikdörtgen planlı; ahşap sütunlarla üç bölüme ayrılan içini ahşap bir tonoz örter. Balat ve Ayvansaray\'ın tarihî sokaklarında yürürken surların dibindeki bu sakin yapıya uğramak, mahallenin Rum geçmişine küçük bir pencere açar.',
    kaynaklar: [
      HikayeKaynagi(
        'Ancient History Sites: Aya Dimitri Kilisesi',
        'https://www.ancient-history-sites.com/sites/aya-dimitri-kilisesi/',
      ),
    ],
  ),
  'osm-w528265635': UzunHikaye(
    metin:
        'Balat\'ın yokuşlarında, yıkık duvarları ve boş pencereleriyle bir kilise kalıntısı duruyor. Burası Panagia Paramythia, yani "Teselli eden Meryem" Kilisesi; halk arasındaki adı Vlah Sarayı.\n\n'
        'Kilise 1578 dolaylarında yapıldı: kiremit kaplı beşik çatılı, mermer döşemeli, tek pencereli taş bir bazilika. Sonradan üç nefe genişletildi. Yangınlar onu birçok kez yaktı; 1640\'ta ve 1729\'da yeniden yapıldı.\n\n'
        'Kilisenin en önemli yılları 16. yüzyılın sonudur. 1587\'de III. Murad, Patrikhane\'nin bulunduğu Pammakaristos Kilisesi\'ni Fethiye Camii\'ne çevirince, Fener\'deki Eflak beyleri kendi kiliseleri olan Panagia Paramythia\'yı Patrikhane\'ye verdi. Patrikhane on bir yıl, 1587\'den 1597\'ye kadar burada kaldı. 1593\'te burada toplanan büyük sinod, Rus Ortodoks Kilisesi\'ne bağımsızlık tanıdı ve Moskova metropoliti Job\'u patrik yaptı; aynı sinod Papa XIII. Gregorius\'un yeni takvimini de reddetti.\n\n'
        '1974\'te bir yangın kiliseyi son kez yaktı; 1833\'te dikilen demir çan kulesi hurda diye söküldü. Bugün kalıntı olarak duruyor. Aralık 2022\'de Özyeğin Üniversitesi kilisenin onarımına başladı.',
    kaynaklar: [
      HikayeKaynagi(
        'Panagia Paramythia: Church History',
        'https://grey-cornet-wlbe.squarespace.com/about',
      ),
      HikayeKaynagi(
        'Özyeğin Üniversitesi: Panagia Paramythia',
        'https://paramythia.ozyegin.edu.tr/press',
      ),
    ],
  ),
  'osm-w528553751': UzunHikaye(
    metin:
        'Edirnekapı\'da, eski şehir surlarının dibinde ve Mihrimah Sultan Camii\'nin hemen yanında küçük bir Rum Ortodoks kilisesi var: Aya Yorgi.\n\n'
        'Bugünkü yapı 19. yüzyıldandır. Eski kilise 1726\'da bir yangında yandı ve 1836\'da aynı yere yeniden yapıldı. Kilise onlarca yıl ibadete açık kaldı; son onarımı 1980\'lerde görmüştü.\n\n'
        'Vakıflar Genel Müdürlüğü yakın zamanda yaklaşık 4 milyon liralık bir onarım yaptı ve kilise Kasım 2017\'de yeniden açıldı. Açılıştaki ayini Patrik Bartholomeos yönetti; Rum cemaati ve vakıf yetkilileri oradaydı. Kilise aynı zamanda bir dinî müzik okulu olarak da kullanılıyor; okulu Rum cemaatinin 1953\'te kurduğu Beyoğlu Müzik Severler Derneği yürütüyor.\n\n'
        'Surlar, Mihrimah Sultan Camii ve bu küçük kilise yan yana; Edirnekapı\'da birkaç adımda şehrin farklı yüzyıllarını görmek mümkün.',
    kaynaklar: [
      HikayeKaynagi(
        'Daily Sabah: Restored by state, historic Istanbul church reopens (20 Kasım 2017)',
        'https://www.dailysabah.com/istanbul/2017/11/20/restored-by-state-historic-istanbul-church-reopens',
      ),
    ],
  ),
};
