import '../../model/uzun_hikaye.dart';

/// Mersin'in uzun hikâyeleri. Her hikâye yalnız altındaki kaynaklara
/// dayanır; efsane ve rivayetler metinde açıkça ayrılır.
const Map<String, UzunHikaye> mersinHikayeleri = {
  'mersin-arkeoloji-muzesi': UzunHikaye(
    metin:
        'Yenişehir sahilinde, Deniz Müzesi\'nin hemen yanında, Mersin\'in en büyük müzesi duruyor. Mersin Arkeoloji Müzesi, dokuz bin yıllık bir hikâyeyi tek bir binada anlatıyor.\n\n'
        'Mersin, Bakır Çağı\'ndan beri insanların yaşadığı bir toprak; ilde birçok antik yerleşim var ve bunların dördü UNESCO Dünya Mirası aday listesinde. Yine de bu toprakların eserleri uzun süre başka şehirlerin müzelerinde sergilendi. Müze 1978\'de kuruldu, eski Halkevi binasının doğu kanadına taşındı, 1991\'de ilk kez ve yenilendikten sonra 2001\'de yeniden ziyarete açıldı. Salonlar yetmeyince bugünkü bina yapıldı ve 18 Mayıs 2017\'de açıldı.\n\n'
        'Müzeye girince sizi uzun bir zaman tüneli karşılıyor. Tünel; Bakır, Tunç ve Demir çağlarından Roma ve Bizans\'a, Selçuklu ve Osmanlı\'dan Cumhuriyet\'e kadar Mersin\'in tarihini sırayla anlatıyor. Alt katta Cilalı Taş devrinden bir ev maketi, antik bir zeytin atölyesi ve bir amfora havuzu var. Üst katta Mersin\'in antik kentlerinden gelen eserler sergileniyor: şehrin içindeki Yumuktepe Höyüğü\'nden MÖ 7000\'lere uzanan buluntular, Soli\'den ve Elaiussa Sebaste kazısından çıkan eserler.\n\n'
        'Müzenin en ilginç eserlerinden biri Bozyazı\'dan getirilmiş Helenistik dönem Nagidos yazıtı. Bu taşın üstündeki eski Yunanca metnin Türkçesini, yanındaki ekrandan okuyabiliyorsunuz. Etnografya bölümünde ise Yörük hayatından eşyalar var; Yumuktepe çevresinden getirilmiş, "hug" denen bir kulübe de burada sergileniyor.\n\n'
        'Müzenin envanterinde toplam 32.464 eser kayıtlı: 6.095 arkeolojik eser, 24.904 sikke, 890 etnografik eser ve 440 mühür. Sergilenenler bunların küçük bir bölümü. Zaman tünelinden yavaşça yürüyün: birkaç dakikada dokuz bin yılı geçeceksiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Arkeoloji Müzesi',
        'https://tr.wikipedia.org/wiki/Mersin_Arkeoloji_M%C3%BCzesi',
      ),
    ],
  ),
  'mersin-deniz-muzesi': UzunHikaye(
    metin:
        'Mersin sahilinde, Arkeoloji Müzesi\'nin yanında, bahçesinde torpidolar, mayınlar ve radar antenleri duran bir müze var. Mersin Deniz Müzesi, Türk denizcilik tarihini liman şehrinin kıyısında anlatıyor.\n\n'
        'Mersin Türkiye\'nin önemli limanlarından biri; Deniz Kuvvetleri de buraya bir deniz müzesi kurmaya karar verdi. Yapım 16 Eylül 2009\'da başladı. Müze 15 Ekim 2010\'da ziyaretçilere açıldı, resmî açılışı 14 Temmuz 2011\'de yapıldı. İstanbul, Çanakkale ve İskenderun\'dan sonra Türkiye\'nin dördüncü deniz müzesi oldu.\n\n'
        'Ana salonun adı Barbaros Hayreddin Paşa\'dan geliyor. Burada farklı dönemlerden denizci kıyafetleri, gemi modelleri, silahlar, sancaklar, seyir aletleri, amforalar ve büyük deniz savaşlarını anlatan yağlı boya tablolar sergileniyor. Çaka Bey, Umur Bey, Piri Reis ve Cezayirli Gazi Hasan Paşa gibi denizcilerin portreleri de bu salonda. Atatürk\'e ait eşyalar, bir gemi köprüsü canlandırması ve Kayıtbay\'ın zırhı da burada.\n\n'
        'Nusret adını taşıyan etkileşimli salonda Preveze Deniz Savaşı\'nı, Hamidiye kruvazörünü, Mahmudiye\'yi ve Çanakkale\'nin ünlü mayın gemisi Nusret\'i anlatan ekranlar var. Salonun duvarında, Piri Reis\'in ünlü haritasının Akdeniz bölümünün büyük bir kopyası duruyor.\n\n'
        'Müzenin en sürprizli eseri belki de bir taş tekne. 2013\'te İstanbul Deniz Müzesi\'nden getirilen bu tekne, çeşmelerin tarih içindeki gelişimini, malzemesini ve biçimini anlatıyor.\n\n'
        'Bahçeye çıkınca savaş gemilerinden sökülmüş toplar, pervaneler, torpidolar ve bir helikopter göreceksiniz. Pervanelerden birinin yanında durun ve boyunu kendinizle karşılaştırın: bu dev kanatlar bir zamanlar koca bir gemiyi denizde yürütüyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Deniz Müzesi',
        'https://tr.wikipedia.org/wiki/Mersin_Deniz_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Naval Museum',
        'https://en.wikipedia.org/wiki/Mersin_Naval_Museum',
      ),
    ],
  ),
  'yumuktepe-hoyugu': UzunHikaye(
    metin:
        'Mersin\'in Toroslar ilçesinde, apartmanların arasında yükselen bir tepe var. Uzaktan sıradan bir tepe gibi görünür, ama içinde dokuz bin yıllık bir şehir katman katman saklı. Burası Yumuktepe Höyüğü.\n\n'
        'Höyük, insanların aynı yerde binlerce yıl üst üste yaşamasıyla oluşan yapay bir tepedir. Her kuşak, öncekinin yıkıntılarının üstüne yeni evler kurar ve tepe yavaş yavaş yükselir. 1936\'da Yumuktepe, Mersin\'in dışında bir tarlaydı; şehir büyüdükçe höyük şehrin içinde kaldı.\n\n'
        'İlk kazıyı 1936-1938\'de İngiliz arkeolog John Garstang yaptı. Garstang tepede 33 yerleşim katmanı saptadı. İkinci Dünya Savaşı kazıları durdurdu; dahası, kazıya ait bazı belgeler Liverpool Üniversitesi\'nin arşivi bombalanınca yok oldu. Savaştan sonra Garstang çalışmalarına devam etti. 1993\'te İstanbul Üniversitesi\'nden Veli Sevin ve Roma Üniversitesi\'nden Isabella Caneva kazıları yeniden başlattı.\n\n'
        'Bulunanlar şaşırtıcı. Araştırmalar Yumuktepe\'de MÖ 7000\'lerden itibaren ticaret yolları olduğunu gösteriyor. MÖ 5000\'lerden sonra tepenin üstünde surlarla çevrili bir iç kale, eteklerinde ise teraslara yerleştirilmiş evler vardı. Kaynaklara göre MÖ 4500 dolaylarına ait katmanda, dünya tarihinde kaleye benzeyen ilk yapılardan biri ortaya çıktı. Bir görüşe göre dünyanın ilk bakır eritme ocaklarından bazıları da burada kullanıldı. Bitki kalıntıları üzerine yapılan incelemeler, zeytinin ve incirin Akdeniz\'deki ana yurdunun bu bölge olabileceğini düşündürüyor. Buranın insanları tarım yapıyor; koyun, keçi, domuz ve sığır besliyordu.\n\n'
        'Yumuktepe\'nin eski adı bir bilmece. Kimi araştırmacılar onu Hitit belgelerinde geçen Pitura kenti, kimileri yeri bulunamamış Ura limanı sanıyor; yakın tarihli bir araştırma ise asıl adının Elipru olduğunu öne sürüyor. Bugün denizden 2,5 kilometre içeride olsa da, yanındaki dere toprak taşıdığı için höyüğün birkaç bin yıl önce deniz kıyısında olduğu düşünülüyor. Höyük Orta Çağ\'a kadar kale olarak kullanıldı.\n\n'
        'Tepenin üstüne çıkın ve ayağınızın altını düşünün: altınızda 33 kat yerleşim, dokuz bin yıllık bir insanlık hikâyesi yatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yumuktepe',
        'https://tr.wikipedia.org/wiki/Yumuktepe',
      ),
      HikayeKaynagi(
        'Wikipedia: Yumuktepe',
        'https://en.wikipedia.org/wiki/Yumuktepe',
      ),
    ],
  ),
  'mersin-ataturk-evi': UzunHikaye(
    metin:
        'Mersin\'in çarşısında, Atatürk Caddesi üzerinde, iki katlı büyük taş bir konak var. Atatürk 1925\'in ocak ayında bu evde on bir gün kaldı.\n\n'
        'Konağın hikâyesi bir aşkla başlar. Almanya\'nın Mersin konsolosu H. Christman, Mersinli Mavromati ailesinin kızıyla evlendiğinde bu konağı yaptırdı. Yapım tarihi kaynaklarda 1887 ya da 1897 olarak geçiyor. Konak o zamanlar, konsolosun adının yerel söylenişiyle, Krizman Konağı diye anılırdı.\n\n'
        '20 Ocak 1925\'te Cumhurbaşkanı Mustafa Kemal Paşa, eşi Latife Hanım\'la birlikte Mersin\'e geldi. Konak ona ayrıldı ve çift burada on bir gün kaldı. Bu, Atatürk\'ün Mersin\'e yaptığı ziyaretlerden biriydi.\n\n'
        'Konağın sonraki hayatı şehrin hikâyesine karışır. Bina Tahinci ailesine geçti ve bir süre Tahinci Konağı diye anıldı. 1972\'de özel bir okul olan Toros Koleji\'ne verildi. Devlet binayı 1980\'lerin başında satın aldı ve restorasyondan sonra 12 Ekim 1992\'de Atatürk ve Kurtuluş Savaşı müzesi olarak açtı.\n\n'
        'Alt katta, Atatürk\'ün Mersin gezilerinde ve cephelerde çekilmiş fotoğraflar ve belgeler sergileniyor. Anıtkabir Müzesi\'nden getirilen 22 kişisel eşyası da burada. Üst katta salona açılan yedi oda var: iki yatak odası, bir çalışma odası ve dört oturma odası. Odalarda dönemin eşyaları duruyor. Müzeyi gezmek ücretsiz.\n\n'
        'Üst kattaki çalışma odasının kapısında durun. 1925\'in kış günlerinde Atatürk, Cumhuriyet\'in ikinci yılında, belki de bu odada çalışıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Atatürk Evi',
        'https://tr.wikipedia.org/wiki/Mersin_Atat%C3%BCrk_Evi',
      ),
      HikayeKaynagi(
        'Wikipedia: Atatürk Museum, Mersin',
        'https://en.wikipedia.org/wiki/Atat%C3%BCrk_Museum%2C_Mersin',
      ),
    ],
  ),
  'mersin-kent-tarihi-muzesi': UzunHikaye(
    metin:
        'Mersin\'in eski mahallelerinden Camişerif\'te, 150 yıllık cumbalı bir evde küçük bir müze var. Mersin Kent Tarihi Müzesi\'ni devlet değil, şehrini seven bir Mersinli kurdu.\n\n'
        'Müzenin kurucusu, Akdeniz Kent Konseyi Başkanı Mustafa Erim. Eski bir Mersin evini onardı, "özel müze" izni aldı ve müzeyi 4 Eylül 2010\'da açtı. Bu yüzden müzenin tam adı Mustafa Erim Mersin Kent Tarihi Müzesi.\n\n'
        'Evin her odası Mersin\'in hikâyesinin bir bölümünü anlatıyor. Bir odada Atatürk\'ün Mersin ziyaretlerinde çekilmiş fotoğraflar var. Bir başkasında şehrin içindeki dokuz bin yıllık Yumuktepe Höyüğü\'nün fotoğrafları ve belgeleri. Bir bölüm, Mersin\'deki 70 okuldan toplanmış, 1940 öncesine ait eğitim belgelerine ayrılmış; şehrin okullarının geçmişi bu belgelerde saklı.\n\n'
        'Müzenin önemli bölümlerinden biri, Birinci Dünya Savaşı\'ndan sonra 1919-1921 arasında Mersin\'i işgal eden Fransız kuvvetlerine karşı verilen mücadeleyi anlatıyor. Ayrıca Mersin\'in kaleleri, camileri ve kiliseleri ile şehrin tarihine iz bırakmış insanların hayatları ve fotoğrafları da sergileniyor. Mersin üzerine yazılmış kitaplardan oluşan bir kütüphane ve öğrencilerin çalışabileceği bir alan da var.\n\n'
        'Müzeden çıkarken evin cumbasına dışarıdan bakın. Bu cumba, Mersin\'in eski sokaklarında komşuların birbirini selamladığı günlerden kalma.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Kent Tarihi Müzesi',
        'https://tr.wikipedia.org/wiki/Mersin_Kent_Tarihi_M%C3%BCzesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Urban History Museum',
        'https://en.wikipedia.org/wiki/Mersin_Urban_History_Museum',
      ),
    ],
  ),
  'mersin-ulu-camii': UzunHikaye(
    metin:
        'Mersin\'in tam ortasında, ana caddelerin kesiştiği yerde, iki minaresiyle büyük bir cami yükseliyor. Mersin Ulu Camii, şehrin en büyük ibadethanelerinden biri.\n\n'
        'Bu meydanın eski adı Gümrük Meydanı\'ydı; Mersin\'in liman şehri olarak büyüdüğü yılların hatırası. 1898\'de, Sultan II. Abdülhamid döneminde, Abdülkadir Seydavi\'nin öncülüğünde Mersin\'in ileri gelenleri bu meydana bir cami yaptırdı ve ona Yeni Cami adını verdi. O yıllarda Mersin, Çukurova\'nın limanı olarak hızla büyüyen genç bir şehirdi.\n\n'
        'Şehir büyüdükçe cami yetmedi. 1970\'lerin sonunda eski cami yıkıldı ve yerine bugünkü Ulu Cami yapıldı. Yeni cami üç katlı. Zemin katta 3.000 kişilik ibadet alanı ve son cemaat yeri var. Bodrumda 400 kişilik bir konferans salonu ve bir gençlik merkezi, onun da altında otopark bulunuyor. Doğuda ve batıda birer minare yükseliyor; her birinin iki şerefesi var.\n\n'
        'Caminin oturduğu alan yaklaşık 6.400 metrekare. Cami bu alanı Ulu Çarşı adlı küçük bir çarşıyla paylaşıyor. Güneyinde Atatürk Parkı ve deniz, kuzeyinde ve batısında şehrin iş merkezi uzanıyor.\n\n'
        'Avluda durup çevrenize bakın. Bir yüzyıldan uzun süre önce adını gümrükten alan meydan burasıydı; bugün aynı yerde şehrin kalbi atıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Ulu Camii',
        'https://tr.wikipedia.org/wiki/Mersin_Ulu_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Grand Mosque',
        'https://en.wikipedia.org/wiki/Mersin_Grand_Mosque',
      ),
    ],
  ),
  'sen-antuan-kilisesi': UzunHikaye(
    metin:
        'Mersin\'in iş merkezinin ortasında, kalabalık sokakların arasında, Padovalı Aziz Antuan\'a adanmış bir Katolik kilisesi duruyor. Sen Antuan Kilisesi, Mersin\'in küçük bir köyden büyük bir liman şehrine dönüşmesinin tanığı.\n\n'
        '19. yüzyılın başında Mersin küçük bir köydü. Bölgenin Hristiyanları daha çok yakındaki Tarsus\'ta yaşıyordu. Ama Mersin Çukurova\'nın limanı olarak büyüdükçe her şey değişti. Lübnan\'da yaşanan Dürzi-Hristiyan çatışmaları birçok Hristiyan aileyi Mersin\'e getirdi. Fransız konsolosluğu da Tarsus\'tan Mersin\'e taşındı ve Tarsus\'taki Katoliklerin çoğu onunla birlikte geldi.\n\n'
        '1853\'te Mersin\'e bir kilise yapılmasına karar verildi. Mayıs 1854\'te Peder Antonio Tarsus\'tan Mersin\'e taşındı. 18 Eylül 1855\'te Sultan Abdülmecid kilisenin yapımı için ferman verdi.\n\n'
        'Kilise ve yanındaki okul, Birinci Dünya Savaşı\'na kadar Kapuçin rahiplerinin yönetimindeydi. Okul savaştan sonra yeniden açıldı, ama 1923\'te kapandı ve binaları devlete geçti.\n\n'
        'Kilise bugün de açık ve Anadolu Apostolik Vikaryası\'nın eş katedrali. Yani Türkiye\'deki Katolik yapılanmasında önemli bir yeri var.\n\n'
        'Kilisenin önünde durun ve etrafınızdaki işlek caddeye bakın. Bu kilise yapıldığında Mersin yeni büyüyen bir liman kasabasıydı; çevresindeki şehir, kilisenin gözü önünde büyüdü.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Co-Cathedral of St. Anthony of Padua (Mersin)',
        'https://en.wikipedia.org/wiki/Co-Cathedral_of_St._Anthony_of_Padua_%28Mersin%29',
      ),
    ],
  ),
  'mersin-ortodoks-kilisesi': UzunHikaye(
    metin:
        'Mersin\'in sahiline yakın, Halkevi binasının batısında, bir Ortodoks kilisesi var. Halk arasında Arap Kilisesi diye bilinir. Adının bir hikâyesi var.\n\n'
        '19. yüzyılın ikinci yarısında Suriye\'den ve Lübnan\'dan birçok Arap asıllı Ortodoks aile Mersin\'e yerleşti. Yüzyılın sonunda bunlar 195 aileydi ve çoğu deniz ticaretiyle uğraşıyordu. Bu kilise, onların ibadet etmesi için yapıldı.\n\n'
        'Kilisenin arsasını 1849\'da Dimitri ve Tannus Nadir bağışladı. Osmanlı hükümetinden izin alındıktan sonra kilise yapıldı ve 1870\'te hizmete girdi. Bir kitabeye göre kilise Başmelek Mikail\'e adanmış; başka kaynaklar onu Başmelek Cebrail\'e de adanmış olarak anar. Bu yüzden adı Aziz Mihail ve Aziz Cebrail Kilisesi diye geçer. İlk çan kulesi yıkıldı; bugünkü kule sonradan yapıldı.\n\n'
        'Kilise hâlâ açık ve Antakya Ortodoks Kilisesi\'ne bağlı. Vakıflar denetiminde, kurucu ailenin adını taşıyan bir kilise vakfı tarafından yönetiliyor.\n\n'
        'Kilisenin önünde durup sahile doğru bakın. 150 yılı aşkın süre önce denizden gelen tüccar aileler, yeni yurtlarında ilk işlerden biri olarak bu kiliseyi kurmuştu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Ortodoks Kilisesi',
        'https://tr.wikipedia.org/wiki/Mersin_Ortodoks_Kilisesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Orthodox Church',
        'https://en.wikipedia.org/wiki/Mersin_Orthodox_Church',
      ),
    ],
  ),
  'mersin-opera': UzunHikaye(
    metin:
        'Mersin sahilinde, Atatürk Anıtı\'nın yanında, geniş cepheli büyük bir bina var. Mersinliler ona bugün bile Halkevi der. Resmî adı Kültür Merkezi olsa da, burası Mersin\'in sanatla tanıştığı yer.\n\n'
        'Halkevleri, Cumhuriyet\'in ilk yıllarında halkı eğitmek ve kültürle buluşturmak için kurulan büyük bir projeydi. Mersin Halkevi 24 Şubat 1933\'te açıldı ama bir binası yoktu. Tiyatro, konser salonu, derslikler ve atölyeleri olan bir bina için mimar Ertuğrul Menteşe\'ye proje çizdirildi. Yapım Şubat 1944\'te başladı ve bina, Cumhuriyet\'in 23. yıldönümünde, 29 Ekim 1946\'da açıldı. 4.800 metrekarelik taban alanıyla, bütün halkevleri arasında en büyük bina buydu.\n\n'
        'Açılıştan sadece birkaç ay sonra, 1947\'nin Mart ayında, Mersinliler bu salonda Puccini\'nin Madama Butterfly operasını izledi. Ankara\'dan gelen konuk sanatçılar sahnelemişti. O yıllarda binada 1.300 kişilik tiyatro ve sinema salonu, bir kütüphane ve kaynaklara göre Türkiye\'nin en büyük ve en modern spor salonlarından biri vardı.\n\n'
        '1951\'de halkevleri kapatıldı. Bina bir süre sinema, kütüphane ve kız sanat okulu olarak kullanıldı; Mersin Müzesi de bir dönem burada barındı. 1977\'de Kültür Bakanlığı\'na devredildi, 1991\'de onarıldı ve Kültür Merkezi olarak yeniden açıldı. 1990\'da kurulan Mersin Devlet Opera ve Balesi o günden beri burada sahne alıyor.\n\n'
        'Bugün 444\'ü parterde, 194\'ü balkonda olmak üzere 638 kişilik büyük salonunda opera, bale, konser ve tiyatro gösterileri yapılıyor. Mersin Uluslararası Müzik Festivali\'nin gösterilerinin çoğu da bu salonda. Bir gösteriye girerseniz düşünün: 1947\'de Mersinliler aynı salonda ilk kez bir operayı izlemişti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Kültür Merkezi',
        'https://tr.wikipedia.org/wiki/Mersin_K%C3%BClt%C3%BCr_Merkezi',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Halkevi',
        'https://en.wikipedia.org/wiki/Mersin_Halkevi',
      ),
    ],
  ),
  'nusratiye-camii': UzunHikaye(
    metin:
        'Mersin\'de bugün cami olarak kullanılan bu uzun yapı, aslında bir kilise olarak doğdu. Nusratiye Camii\'nin hikâyesi, bir topluluğun gelişi ve sessizce ayrılışının hikâyesi.\n\n'
        '1860\'ta Lübnan Dağı\'nda ve Şam\'da büyük bir iç çatışma yaşandı. Bu çatışmadan kaçan Maruni Hristiyanlar, yani Lübnan\'a özgü bir Katolik topluluğun üyeleri, Mersin\'e yerleşti. 1876\'da kendileri için bu kiliseyi yaptılar. Kilise, iki girişli, dikdörtgen planlı, uzun bir mahalle kilisesiydi.\n\n'
        'Hikâyenin dönüm noktası 1950\'lerde geldi. Anlatılana göre kilisenin rahibi bir yıldırım çarpması sonucu öldü. Topluluk yeni bir rahip bulmak için Lübnan\'a gitti. Araştırmacı Şinasi Develi\'ye göre Lübnan\'daki din adamları, 300 kişilik topluluğun bir rahibi geçindiremeyecek kadar küçük olduğunu söyledi ve topluluk rahipsiz döndü.\n\n'
        'Bunun üzerine kilise, dinî amaçlarla kullanılması şartıyla devlete bağışlandı. Kilisenin çanı ise Mersin\'deki Sen Antuan Katolik Kilisesi\'ne takıldı; Maruniler ibadetlerini bundan sonra orada yaptı. 1971\'e gelindiğinde şehirde yalnızca 150 Maruni kalmıştı.\n\n'
        '1985\'te bina camiye dönüştürüldü. 1986\'da üst kata imam için bir daire eklendi, kuzey cephesine bir giriş bölümü yapıldı ve kapılardan biri mihraba çevrildi.\n\n'
        'Caminin önünden geçerken iki kapılı eski düzenini aramaya çalışın. Bir kapı bugün mihrap olmuş; ama binanın uzun gövdesi, bir zamanlar Maruni ilahilerinin yankılandığı kiliseyi hâlâ hatırlatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Nusratiye Mosque',
        'https://en.wikipedia.org/wiki/Nusratiye_Mosque',
      ),
    ],
  ),
  'mersin-deniz-feneri': UzunHikaye(
    metin:
        'Mersin sahilinde, Efrenk Çayı\'nın denize döküldüğü yerin hemen batısında, sekizgen bir taş kule duruyor. Mersin Deniz Feneri, bir buçuk asırdır limana gelen gemilere yol gösteriyor.\n\n'
        'Fenerin yeri rastgele seçilmedi. Mersin\'de hâkim rüzgâr lodos, yani güneybatı rüzgârı. Bu yüzden limana yaklaşan gemiler genellikle batıdan gelir. Fener de limanın girişinin yaklaşık 2 kilometre batısına, gemilerin yolunun üstüne kuruldu.\n\n'
        'Burada ilk fener 1865\'te basit bir demir iskele olarak yapıldı. Türkçe kaynaklara göre bugünkü taş bina 1880\'de, Fransız asıllı Mişel Paşa\'nın şirketi tarafından inşa edildi. Fener 1955\'te esaslı bir onarımdan geçti ve bugün Kıyı Emniyeti tarafından işletiliyor.\n\n'
        'Kule sekizgen planlı; bekçinin lojmanı kuleye bitişik. Işık 16 metre yükseklikte yanıyor ve on saniyede üç kez çakıyor. Geçmişte gazyağı ve asetilenle yanan fener bugün halojen lambayla çalışıyor. Işığı denizde yaklaşık 15 deniz mili, yani 28 kilometre uzaktan görülebiliyor.\n\n'
        'Fenerin çevresi bugün yürüyüş yolları ve lokantalarla çevrili. Akşam karanlığında fenerin yakınında durun ve ışığı sayın: bir, iki, üç, sonra karanlık. Bu ritim, Mersin\'e yaklaşan her geminin kaptanına "liman burada" diyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mersin Deniz Feneri',
        'https://tr.wikipedia.org/wiki/Mersin_Deniz_Feneri',
      ),
      HikayeKaynagi(
        'Wikipedia: Mersin Lighthouse',
        'https://en.wikipedia.org/wiki/Mersin_Lighthouse',
      ),
    ],
  ),
  'soli-pompeiopolis': UzunHikaye(
    metin:
        'Mersin\'in batısında, Mezitli\'de, uzun bir sütun dizisi denize doğru iniyor. Halk bu yere Viranşehir, yani "yıkık şehir" der. Burası Soli, sonraki adıyla Pompeiopolis.\n\n'
        'Burada insanlar çok eskiden beri yaşıyordu; Luvi yerleşimleri MÖ 15. yüzyıla uzanıyor. Ama kentin asıl hikâyesi MÖ 700 dolaylarında başlar: Rodoslu Yunan göçmenler burada bir koloni kurdu. Soli zamanla bölgenin önemli bir limanı oldu ve Pers egemenliği altındayken bile kendi parasını bastı.\n\n'
        'Kentin adı dünya dillerine bir kelime bıraktı. Eski bir söylentiye göre buraya yerleşen Atinalılar, zamanla Yunancayı bozarak konuşmaya başladı. Bu yüzden dilbilgisi hatası anlamına gelen "solecism" kelimesinin Soli\'den geldiği anlatılır. Yani bugün İngilizcede bir dil yanlışına verilen ad, bu kıyıdaki kentin adını taşıyor olabilir.\n\n'
        'Soli büyük adamlar da yetiştirdi. Stoacı filozof Khrysippos, komedi şairi Philemon ve gökyüzünü şiirle anlatan Aratos bu kentten çıktı.\n\n'
        'MÖ 333\'te Büyük İskender Persleri Kilikya\'dan çıkardığında Soli\'ye Perslerden yana olduğu için 200 talent ceza kesti. MÖ 83\'te Ermeni Kralı Tigran kenti yağmaladı ve halkını yeni başkentine sürdü. Boşalan kentin yeni hayatı Romalı komutan Pompeius\'la başladı. Pompeius, Akdeniz\'i kasıp kavuran Kilikya korsanlarına karşı kenti bir deniz üssü yaptı. Korsanları yendikten sonra teslim olanların bir bölümünü bu boş kente yerleştirdi ve kente kendi adını verdi: Pompeiopolis. Yani kentin yeni halkının bir kısmı eski korsanlardı.\n\n'
        'Kuzey kapısından limana inen sütunlu caddede bugün 41 sütun ayakta ve bunların 33\'ü başlığını koruyor. Güney taraftaki sütunların kaidelerinde bir zamanlar Roma imparatorlarının ve kentin ileri gelenlerinin heykelleri dururdu. Liman, MS 130 dolaylarında Roma betonuyla genişletildi. Ama 525\'teki büyük deprem kenti yerle bir etti ve Soli bir daha eski günlerine dönemedi.\n\n'
        'Sütunların arasında durup denize doğru bakın. İki bin yıl önce bu caddede yürüyenler, sonunda limana yanaşmış gemileri görüyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Soli, Cilicia',
        'https://en.wikipedia.org/wiki/Soli%2C_Cilicia',
      ),
      HikayeKaynagi(
        'Turkish Archaeological News: Soli (Pompeiopolis)',
        'https://turkisharchaeonews.net/site/solipompeiopolis',
      ),
    ],
  ),
  'aratos-anit-mezari': UzunHikaye(
    metin:
        'Soli Pompeiopolis\'in sütunlu caddesinin yakınında, çukur gibi görünen anıtsal bir yapı ve üzerinde süslemeler olan bir lahit var. Gelenek bu mezarı, gökyüzünü şiirle anlatan Solili şair Aratos\'a bağlar.\n\n'
        'Aratos MÖ 315-310 dolaylarında Soli\'de doğdu ve MÖ 240\'tan biraz önce Makedonya\'daki Pella\'da öldü. Gençliğinde Efes\'te, Kos\'ta ve Atina\'da okudu; tıp, dilbilgisi ve felsefeyle uğraştı. Sonra Makedonya kralı II. Antigonos Gonatas\'ın sarayına davet edildi. Anlatılana göre kral, gökbilimci Eudoksos\'un düzyazıyla anlattığı yıldızları şiire dökmesini istedi.\n\n'
        'Bu istekten "Phainomena" doğdu: 732 dizelik, takımyıldızlarını, doğuşlarını ve batışlarını anlatan bir şiir. Şiir antik dünyada çok sevildi. Cicero onu Latinceye çevirdi; Ovidius ve Germanicus da çevirdi. 9. yüzyılda Halife Me\'mun Arapçaya çevirtti. Aratos\'un şiirinin beşinci dizesi İncil\'e bile girdi: Pavlus, Elçilerin İşleri\'nde Atinalılara seslenirken bu dizeyi alıntılar. Ay\'daki bir krater ve bir küçük gezegen bugün onun adını taşıyor.\n\n'
        'Aratos uzakta ölmüştü, ama doğduğu kentin insanları onun anısına burada bir anıt mezar yaptı. Mezarı 19. yüzyılda gezginler buldu; "Aratos\'un Mezarı" adını paleograf Victor Langlois verdi. Yapı sonra uzun yıllar toprağın altında kaldı. Kazılar 2020\'de başladı. 2021\'de düşmüş taş bloklar kaldırılınca doğu-batı yönünde uzanan bir giriş koridoru ortaya çıktı. Kazı ekibi mezarı onarmayı amaçlıyor.\n\n'
        'Gece burada olursanız başınızı kaldırıp yıldızlara bakın. Yirmi üç yüzyıl önce bu kentte doğan bir şair, o yıldızları ilk kez şiirle sıralamıştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Aratus',
        'https://en.wikipedia.org/wiki/Aratus',
      ),
      HikayeKaynagi(
        'Daily Sabah: Excavations to reveal Aratus\' tomb',
        'https://www.dailysabah.com/arts/excavations-to-reveal-aratus-tomb-in-turkeys-solipompeiopolis/news',
      ),
    ],
  ),
  'karaduvar-su-kemeri': UzunHikaye(
    metin:
        'Mersin\'in doğusunda, Karaduvar\'da, tarlaların ve evlerin arasında eski bir su kemerinin kalıntıları duruyor. Bu kemer, adı efsanelerle anılan antik Ankhiale kentinden kalan izlerden biri.\n\n'
        'Ankhiale Kilikya\'nın eski kentlerinden biriydi; Helenistik, Roma ve Bizans dönemlerinde yerleşim gördü. Kentin kuruluşu bir efsaneye bağlanır. Antik coğrafyacı Strabon, kenti son Asur kralı Sardanapal\'ın kurduğunu ve Sardanapal\'ın mezarının da burada olduğunu yazar.\n\n'
        'Kentin tam yeri bugün bile tartışmalı. 19. yüzyılda Francis Beaufort, Ankhiale\'yi Karaduvar\'la eşleştirdi. Ama Beaufort da, önemli bir antik kent için buradaki kalıntıların çok az olduğunu not etti. Bugün kalanlar bir tümülüs, birkaç ev kalıntısı ve bu su kemeri. Roma dönemine tarihlenen bir hamam mozaiği de burada bulundu. Kaynaklara göre kent, İssos Savaşı\'ndan hemen önce Büyük İskender tarafından ele geçirildi.\n\n'
        'Kemerin önünde durup bir zamanlar içinden akan suyu düşünün. Bu taşlar, bir efsanenin kurduğu söylenen kente su taşıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Anchiale',
        'https://en.wikipedia.org/wiki/Anchiale',
      ),
    ],
  ),
  'muftu-camii-mersin': UzunHikaye(
    metin:
        'Mersin\'de Efrenk Çayı\'nın doğu kıyısında, kesme taştan, ahşap çatılı sade bir cami duruyor. Bu çayın bir adı da Müftü Çayı; o adı da bu camiden alıyor.\n\n'
        'Camiyi 1884\'te Mersin müftüsü Emin Efendi yaptırdı. Müftü, caminin yanına bir de medrese kurdu. Medrese caminin kuzeydoğusundaydı; ama bugün ayakta değil.\n\n'
        'Cami kare planlı. Ana kapısı doğuya bakıyor, kuzey tarafta iki yan kapısı var. Şadırvan kuzeyde, tek minare kuzeybatı köşesinde. Kültür Envanteri kaydına göre mihrabı 19. yüzyıl sonunun süslü üslubunda ve üzerinde bir tuğra var.\n\n'
        'Caminin doğusundaki küçük mezarlıkta üç mezar bulunuyor: Müftü Emin Efendi\'nin, eşinin ve oğlunun. Yani camiyi yaptıran aile, yaptırdıkları caminin yanında yatıyor.\n\n'
        'Vakıflar Genel Müdürlüğü 2007\'de camiyi ve yanındaki Kur\'an kursu binasını onardı; o bina bugün müftülük olarak kullanılıyor. Camiye girince mihraba yakından bakın ve tuğrayı arayın; padişahın imzası olan bu işaret, caminin yapıldığı dönemin izini taşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Müftü Mosque',
        'https://en.wikipedia.org/wiki/M%C3%BCft%C3%BC_Mosque',
      ),
    ],
  ),
  'mersin-dikilitas': UzunHikaye(
    metin:
        'Mersin\'in Dikilitaş mahallesinde, portakal bahçelerinin arasında, tek başına yükselen kaba yontma bir taş anıt var. Mahalle de adını bu taştan alıyor.\n\n'
        'Taşın boyu kaynaklarda farklı veriliyor. Kültür Envanteri yaklaşık 15 metre yüksekliğinde, 4 metre genişliğinde ve 2 metre kalınlığında olduğunu yazıyor; bir haberde ise yüksekliği 9 metre olarak geçiyor. Üzerinde hiç kabartma yok. Arkeolog Prof. Dr. Murat Durukan\'a göre taş başka bir yerden getirilmedi; oradaki ana kaya oyularak şekillendirildi.\n\n'
        'Anıtın kim tarafından ve ne zaman dikildiği bilinmiyor. En yaygın görüş, onun MÖ 7. yüzyılda Asur kralı Sanherib\'in bir zafer anıtı olduğu. Ama bu bir varsayım: Durukan\'a göre anıtın tarihi hakkında net bir arkeolojik veri yok. Habere göre antik coğrafyacı Strabon anıtın üzerinde bir kitabe olduğunu yazmış; o kitabe zamanla kaybolmuş.\n\n'
        'Halkın da kendi hikâyesi var. Anlatılana göre Tarsuslu bir ailenin kızı, Silifkeli bir ailenin oğluyla evlenir. Gelinin ağabeyi ölünce kızın babası bu acı haberi vermek için yola çıkar. Yolda dünürüyle karşılaşır ve buluştukları yere bu dikilitaşı diker.\n\n'
        'Anıt, Pompeiopolis\'ten Tarsus\'a uzanan eski Roma yolunun üzerinde duruyor. Taşın dibine gidip başınızı kaldırın: Asur kralının zaferi mi, iki babanın buluşması mı, kimse kesin bilmiyor; ama taş yüzyıllardır aynı yerde duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Haber7: Portakal ağaçları arasında yükselen 2 bin 700 yıllık tarih',
        'https://www.haber7.com/seyahat/haber/3063833-portakal-agaclari-arasinda-yukselen-2-bin-700-yillik-tarih',
      ),
    ],
  ),
};
