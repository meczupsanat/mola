import '../../model/uzun_hikaye.dart';

/// Tarihi Yarımada'nın uzun hikâyeleri. Her hikâye yalnız altındaki kaynaklara
/// dayanır; efsane ve rivayetler metinde açıkça ayrılır.
const Map<String, UzunHikaye> tarihiYarimadaHikayeleri = {
  'yerebatan-sarnici': UzunHikaye(
    metin:
        'Ayasofya\'nın güneybatısında, Soğukçeşme Sokağı\'nın başında, elli iki taş basamak sizi yerin altına indirir. Aşağıda loş ışıkta, sudan yükselen yüzlerce mermer sütun karşınıza çıkar. Halkın bu yere "Yerebatan Sarayı" demesi boşuna değil.\n\n'
        'Sarnıcı Bizans İmparatoru I. Justinianus, 6. yüzyılda yaptırdı. Yaz aylarında şehri besleyen kaynakların suyu azalıyordu ve büyüyen başkentin suya ihtiyacı vardı. Sarnıç, daha önce burada duran ve Basilike Stoa adı verilen anıtsal bir sütunlu avlunun altına kazıldı. Bu yüzden Bazilika Sarnıcı diye de anılır. Bazı tarihî metinlere göre yapımında 7.000 köle çalıştı.\n\n'
        'Ölçüleri insanı şaşırtır. Sarnıç yaklaşık 138 metre uzunluğunda ve 65 metre genişliğinde. Tuğla tonozlarını her biri 9 metre boyunda 336 mermer sütun taşıyor; sütunlar 28\'erli 12 sıra hâlinde dizilmiş. Yaklaşık 80 bin metreküp su alabiliyor. Suyu şehrin 19 kilometre kuzeyindeki Belgrad Ormanı\'ndan geliyor, Bozdoğan Kemeri\'nden geçerek buraya ulaşıyordu. Sütunların çoğu eski yapıların kalıntılarından toplanıp yeniden kullanıldı; başlıkları İyon, Korint ve süssüz Dor üslubunda, birbirine hiç benzemiyor.\n\n'
        'Sütunlardan biri ayrıca dikkat çeker. Üzerinde tavuk gözüne benzeyen kabartmalar, eğik dallar ve gözyaşını andıran oymalar var. Bu sütun, Beyazıt Meydanı\'ndaki 4. yüzyıldan kalma I. Theodosius Zafer Takı\'nın sütunlarına benziyor.\n\n'
        'Sarnıcın en çok merak edilen köşesi kuzeybatıdaki iki sütun. Bu sütunların kaidelerinde Medusa başları var; biri baş aşağı, öteki yan yatırılmış. Başların nereden geldiği bilinmiyor. Geç Roma döneminden bir yapıdan sökülüp buraya getirildikleri düşünülüyor. Neden ters ve yan konduklarına dair farklı görüşler var. Bazılarına göre Medusa\'nın taşa çeviren bakışının gücünü yok etmek için böyle yerleştirildiler. Bazılarına göre ise taşlar başka bir yapıdan sökülüp yeniden kullanıldı ve ters ya da yan durmaları bir tesadüf. Kesin olan bir şey yok.\n\n'
        'Osmanlılar şehri aldıktan sonra sarnıç Sarayburnu ve Bahçekapı çevresine su dağıtan bir merkez oldu. Yine de varlığı pek bilinmiyordu: 1540\'larda İstanbul\'a gelen Fransız gezgin Petrus Gyllius, mahalle sakinlerinin evlerinin içinden kova sarkıtıp su çektiğini duydu. Merakla sarnıcın girişini buldu, bir kayıkla sütunların arasında dolaştı ve suyun içinde yüzen balıkları gördü.\n\n'
        'Sonraki yüzyıllarda sarnıç birçok kez onarıldı. 1985-1987\'deki büyük temizlikte 50 bin tonu aşkın çamur çıkarıldı, Medusa başları gün ışığına çıktı ve sarnıç 1987\'de müze olarak açıldı. 2020-2022 restorasyonunda depreme karşı güçlendirildi, sonradan dökülen beton kaldırılarak 6. yüzyıldan kalma özgün tuğla zemin ortaya çıktı.\n\n'
        'Sarnıç sinemaya da girdi. 1963\'te James Bond filmi Rusya\'dan Sevgilerle\'nin bir sahnesi burada çekildi. Dan Brown\'ın 2013 tarihli Cehennem romanında da ters Medusa\'lı sütun hikâyenin önemli bir mekânıdır.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yerebatan Sarnıcı',
        'https://tr.wikipedia.org/wiki/Yerebatan_Sarn%C4%B1c%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Basilica Cistern',
        'https://en.wikipedia.org/wiki/Basilica_Cistern',
      ),
    ],
  ),
  'serefiye-sarnici': UzunHikaye(
    metin:
        'Şerefiye Sarnıcı yüz yılı aşkın bir süre bir binanın altında saklı kaldı. 19. yüzyılın sonunda ya da 20. yüzyılın başında sarnıcın tam üstüne Arif Paşa Konağı yapıldı. Konak 1912\'den itibaren Şehremaneti binası, 1930 ile 1984 arasında İstanbul Belediyesi\'nin hizmet binası, sonra da Eminönü Belediyesi\'nin binası oldu. 2010\'da belediye binasının ek yapıları yıkılınca sarnıç yeniden görünür hâle geldi.\n\n'
        'Sarnıcın Bizans dönemindeki adı Theodosius Sarnıcı. İnşa tekniğine bakılarak 5. yüzyılın ikinci çeyreğine tarihleniyor; bu da onu İmparator II. Theodosius\'un dönemine yerleştiriyor. O yıllarda İstanbul\'un surları batıya doğru genişletilmiş, 406 ile 459 arasında şehirde beş sarnıç yapılmıştı. Su depolama kapasitesindeki bu büyük artış, nüfusun büyümesiyle ve şehre yapılan saldırılarla ilişkilendiriliyor. Bugünkü adını ise Osmanlı döneminde bulunduğu Şerefiye Mahallesi\'nden alıyor.\n\n'
        'Sarnıç Yerebatan\'dan küçük ama daha düzenli. Yaklaşık 24 metreye 40 metre büyüklüğünde ve 32 sütunu var. Sütunlar 5,1 metre yüksekliğinde, tavan ise yaklaşık 11 metre. İşte Yerebatan\'dan önemli bir farkı: Yerebatan\'da eski yapılardan toplanmış birbirinden farklı başlıklar kullanılmışken, burada bütün başlıklar aynı, 5. yüzyıl Korint üslubunda ve Marmara Adası\'ndan çıkarılan Prokonnessos mermerinden. Uzmanlar, başlıkların bu sarnıç için özel olarak yapıldığını düşünüyor. Duvarlar 2,5 metre kalınlığında; içleri suyun basıncına dayansın diye köşelerde kavisli bir su geçirmez sıvayla kaplı.\n\n'
        'Sarnıçta 2004\'te başlayan onarım ve 2013-2018 arasındaki giriş ve çevre düzenlemesi projesinden sonra Şerefiye 2018\'de müze olarak açıldı. Bugün içinde ışık gösterileri yapılıyor. Kalın duvarların üst kısmında, kemer hizasında eşit aralıklarla açılmış on altı pencere var; bunlar bir zamanlar suyun bozulmaması için havalandırma ve fazla suyu boşaltma işini görüyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şerefiye Sarnıcı',
        'https://tr.wikipedia.org/wiki/%C5%9Eerefiye_Sarn%C4%B1c%C4%B1',
      ),
    ],
  ),
  'binbirdirek-sarnici': UzunHikaye(
    metin:
        'Binbirdirek Sarnıcı, İstanbul\'un Yerebatan\'dan sonra ikinci büyük sarnıcı. Halkın verdiği ad abartılı ama yerinde: içinde bin bir değil, 224 sütun vardı ve bunların 212\'si bugüne ulaştı.\n\n'
        'Bizans kaynaklarına göre sarnıcı, I. Konstantin döneminde Roma kökenli senatör Philoksenos yaptırdı. Bu yüzden Filoksenos Sarnıcı diye de anılıyor. Vikipedi yapımı 4. yüzyıla, Kültür Envanteri ise 5. yüzyıla tarihliyor. Hipodromun, bugünkü Sultanahmet Meydanı\'nın batısında duruyor.\n\n'
        'Sütunlar sarnıcın en ilginç yanı. Her biri üst üste bindirilmiş iki gövdeden oluşuyor; iki gövde arasında bir ara bölme var. Üstlerindeki başlıklar süssüz, kesik piramit biçiminde. Sütun gövdelerinde Yunan harfleri görülüyor. Bunların, sütunları yontan taşçıların kendi işaretleri olduğu biliniyor; bir tür usta imzası.\n\n'
        'Sarnıcın kaderi zamanla değişti. Su kesilince kurudu ve 16. yüzyıldan itibaren atölye olarak kullanıldı. Yakın yıllarda temizlenip yanındaki yola bir galeriyle bağlandı. Ortadaki çukur bölüm, onarım sırasında sütunların özgün boyu görülebilsin diye açıldı.\n\n'
        'Sarnıç 64 metreye 56 metre büyüklüğünde, yaklaşık 3.584 metrekare. Bugün içinde sergi alanları, küçük dükkânlar ve bir kafe var. Ortadaki çukura bakınca, sütunların ne kadar derine indiğini ve bir zamanlar bu mekânın ne kadar suyla dolu olduğunu hayal etmek kolaylaşıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Binbirdirek Sarnıcı',
        'https://tr.wikipedia.org/wiki/Binbirdirek_Sarn%C4%B1c%C4%B1',
      ),
    ],
  ),
  'cemberlitas': UzunHikaye(
    metin:
        'Divanyolu\'nda tramvay durağının hemen yanında, isten kararmış, demir çemberlerle sarılı bir sütun yükselir. İstanbul\'da ayakta kalan en eski Konstantin dönemi anıtı bu: Konstantin Sütunu, bugünkü adıyla Çemberlitaş.\n\n'
        'Sütun, Roma İmparatoru I. Konstantin\'in şehri yeni başkenti ilan ettiği 11 Mayıs 330\'da, Hristiyan ve pagan törenlerinin karışık yapıldığı bir günde açıldı. O zamanlar burası Konstantin Forumu adı verilen oval bir meydanın ortasıydı. Şehrin ana caddesi Mese buradan geçiyordu; Bizans Senatosu\'nun ilk binası da bu meydandaydı.\n\n'
        'Gövde, mor renkli porfir taşından büyük silindirlerin üst üste konmasıyla yapıldı. Ekleme yerleri bir zamanlar bronz defne çelenkleriyle gizlenmişti. Bugün tepesi yerden 34,8 metre yüksekte, ama başlangıçta üstündeki heykelle birlikte 50 metreye yaklaşıyordu. Roma\'daki Trajan Sütunu\'ndan bile yüksekti.\n\n'
        'Tepesinde bronz bir Konstantin heykeli duruyordu: başında yedi ışınlı bir taç, elinde mızrak ve küre. Görünüşü güneş tanrısı Helios\'u ya da Apollon\'u andırıyordu. Anlatılana göre kürenin içinde İsa\'nın çarmıhından bir parça vardı. Sütunun dibindeki küçük kutsal alanda ise rivayete göre İsa\'yla birlikte çarmıha gerilen iki hırsızın haçlarından parçalar, ekmek ve balık mucizesinin sepetleri, Mecdelli Meryem\'in kaymak taşından yağ kabı ve Truva\'dan Roma\'ya geldiğine inanılan tahta Athena heykeli Palladyum gömülüydü. Bunların hiçbiri kanıtlanmış değil.\n\n'
        '1106\'da şiddetli bir fırtına heykeli ve sütunun üstteki üç silindirini yıktı. İmparator I. Manuel Komnenos heykelin yerine bir haç koydurdu ve "Sadık Manuel, zamanın yıprattığı bu kutsal sanat eserini yeniden canlandırdı" diye bir yazıt ekletti. 1204\'te İstanbul\'u yağmalayan Haçlılar, silindirlerin arasındaki bronz çelenkleri söküp götürdü. 1453\'ten sonra haç da indirildi.\n\n'
        'Sütunun Türkçe adı, onu ayakta tutan demir çemberlerden geliyor. İngilizce Vikipedi bu çemberlerin 1515 civarında takıldığını, Türkçe Vikipedi ise yangında zarar gören sütunun Sultan II. Mustafa döneminde çemberlerle sağlamlaştırıldığını yazıyor. 1779\'daki yangın çevredeki mahalleyi yaktı ve sütunun üzerinde bugün hâlâ görülen kara is izlerini bıraktı. Sütunun öteki adı da Yanık Sütun.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Çemberlitaş Sütunu',
        'https://tr.wikipedia.org/wiki/%C3%87emberlita%C5%9F_S%C3%BCtunu',
      ),
      HikayeKaynagi(
        'Wikipedia: Column of Constantine',
        'https://en.wikipedia.org/wiki/Column_of_Constantine',
      ),
    ],
  ),
  'bozdogan-kemeri': UzunHikaye(
    metin:
        'Atatürk Bulvarı\'ndan arabayla geçenler, farkında olmadan 1.600 yıllık bir su yolunun ayakları arasından geçer. Bozdoğan Kemeri, ya da Valens Su Kemeri, bugün İstanbul Üniversitesi\'nin bulunduğu tepe ile Fatih Camii\'nin bulunduğu tepe arasındaki vadiyi aşıyor.\n\n'
        'Kemerin yapımına I. Konstantin döneminde başlandı ve 378\'de İmparator Valens tamamladı; adı da ondan geliyor. Söylentiye göre yapımında, Prokopios isyanı sırasında yıkılan Kadıköy, yani Kalkedon surlarının taşları kullanıldı. Kemer, 373\'te şehrin valisi Klearkhos tarafından Theodosius Forumu\'nda, Yunan mitolojisindeki su perileri Nemflere adanarak törenle hizmete açıldı.\n\n'
        'Bozdoğan aslında devasa bir sistemin son halkasıydı. Trakya\'nın tepelerinden başlayan su kemerleri ve kanalları 250 kilometreye kadar uzanıyordu; antik dünyanın bu türdeki en büyük sistemiydi. Şehre gelen su, Yerebatan gibi yüzü aşkın yer altı sarnıcında ve üç açık sarnıçta depolanıyordu.\n\n'
        'Bizans imparatorları kemeri yüzyıllar boyunca onardı. 626\'daki Avar kuşatmasında bir bölümü yıkıldı ve şehir suyu ancak 758\'deki büyük kuraklıkta, V. Konstantinos\'un Anadolu\'dan ve Yunanistan\'dan getirttiği işçilerle yapılan onarımdan sonra yeniden aldı. 1403\'te İstanbul\'dan geçen Kastilyalı elçi Clavijo, kemerin hâlâ çalıştığını yazmıştı.\n\n'
        'Fetihten sonra Fatih Sultan Mehmet sistemi onarttı; su artık Eski Saray\'a, sonra Topkapı Sarayı\'na da gidiyordu. 1509\'daki büyük depremde, halkın Kıyamet-i Suğra yani küçük kıyamet dediği sarsıntıda, kemerin bir bölümü yıkıldı ve kısa sürede yeniden yapıldı. "Bozdoğan" adının bu dönemden geldiği söylenir. Kanuni döneminde Mimar Sinan Belgrad Ormanı\'ndan gelen suyu da kemere bağladı ve su Haliç kıyısındaki Kırkçeşme\'ye kadar ulaştı. II. Mustafa döneminde yapılan onarımı 1696-1697 tarihli bir kitabe anlatıyor.\n\n'
        'Kemerin bugün ayakta kalan bölümü 921 metre, özgün uzunluğundan 50 metre kısa; en yüksek noktası yerden 29 metre. Dikkatle bakarsanız, kemerin dümdüz değil hafif kıvrık uzandığını görürsünüz. Bu kıvrımın Fatih Camii\'nin yapımı sırasında, nedeni bilinmeyen bir sebeple oluştuğu düşünülüyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bozdoğan Kemeri',
        'https://tr.wikipedia.org/wiki/Bozdo%C4%9Fan_Kemeri',
      ),
    ],
  ),
  'kurkcu-han': UzunHikaye(
    metin:
        'Mahmutpaşa Yokuşu\'nda, Çakmakçılar ve Çarkçılar sokaklarının arasında, İstanbul\'un en eski hanlarından biri duruyor. Kürkçü Han\'ı 15. yüzyılda Fatih Sultan Mehmet\'in veziri Mahmut Paşa, mimar Atik Sinan\'a yaptırdı. Bu yüzden Mahmut Paşa Hanı ya da Kurşunlu Han diye de anılıyor.\n\n'
        'Han tek başına bir bina değil, bir külliyenin parçasıydı. Çevresinde Mahmut Paşa Camii, Mahmut Paşa\'nın türbesi, bugün yıkılmış olan medresesi ve hamamı vardı.\n\n'
        'Kürkçü Han büyük bir yapı: 128 metre uzunluğunda, 68 metre genişliğinde ve iki avlulu. Büyük avlu neredeyse kare planlı, kuzeydeki küçük avlu ise yokuşun ve sokakların biçimine uyduğu için düzensiz. Büyük avlunun ortasında Hacı Küçük Ahmed Ağa\'nın yaptırdığı küçük bir mescit var. Merdivenle inilen bodrum kat bir zamanlar ahır olarak kullanılıyordu. Duvarlarda taş ve tuğla sıralar birbirini izliyor.\n\n'
        'Hanın ilk yıllarında alt katlar depo, üst katlar konaklama yeriydi. Zamanla iki kat da atölyelerle, depolarla ve dükkânlarla doldu. Adını veren kürkçülerin yanında hırdavatçılar, tuhafiyeciler, kitapçılar, mobilyacılar, dökümcüler, marangozlar, terziler ve manifaturacılar burada çalıştı. 1977\'de handa 127 oda vardı. Bugün odaların çoğunda yün satıcıları ve tuhafiyeciler var.\n\n'
        'Beş yüz yılı aşkın ömründe han birçok yangın gördü. 1675, 1723 ve 1864\'teki Mahmutpaşa yangınları hanın çevresini derinden etkiledi. 1900\'de kuzey avludaki kubbenin çökmesi avludaki yapılara zarar verdi. Yine de han ayakta ve hâlâ ilk günkü gibi bir ticaret yeri. Bugün bir kısmı Vakıflar Genel Müdürlüğü\'ne bağlı, bir kısmı ise özel mülk.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kürkçü Hanı',
        'https://tr.wikipedia.org/wiki/K%C3%BCrk%C3%A7%C3%BC_Han%C4%B1',
      ),
    ],
  ),
  'sultanahmet-meydani': UzunHikaye(
    metin:
        'Sultanahmet Meydanı\'nda yürürken ayağınızın 4-5 metre altında başka bir dünya yatıyor. Burası Bizans\'ın Hipodromu, Osmanlı\'nın Atmeydanı. Bugünkü zemin, yüzyıllar içinde biriken toprakla o kadar yükseldi ki, meydandaki eski anıtların kaideleri bir çukurun dibinde kaldı.\n\n'
        'Hipodrom dev bir U harfi biçimindeydi. Ortasında, arabaların etrafında yarıştığı alçak bir duvar uzanıyordu. Bu duvarın üstüne imparatorluğun dört bir yanından getirilen anıtlar ve ünlü yarışçıların, atlarının heykelleri dizilmişti. Doğu kenarında imparator locası vardı; damında dört bronz at duruyordu. Araba yarışlarının yanında müzisyenler, dansçılar, akrobatlar ve vahşi hayvan gösterileri de burada izlenirdi. Hipodrom 10. yüzyıla kadar şehrin toplanma, eğlence ve spor merkezi olarak kaldı.\n\n'
        'Yarışçılar yeşil, mavi, beyaz ve kırmızı takımlara ayrılmıştı ve bu takımların siyasi güçleri de vardı. Ünlü bir yarışçı akla gelebilecek her türlü zenginlik içinde yaşardı. Ama yarışlara zaman zaman siyaset karışırdı. İmparator Justinianus döneminde patlak veren Nika Ayaklanması burada başladı ve burada bitti: Komutan Belisarios ayaklanmacıları hipodromda kıstırdı ve kaynaklara göre 30 bin kadar kişi öldürüldü. 1185\'te İmparator I. Andronikos da bu meydanda linç edildi.\n\n'
        'Hipodromdan bugüne üç anıt kaldı. Mısır\'dan getirilen Theodosius Dikilitaşı, Delfi\'deki Apollon tapınağından getirilen Yılanlı Sütun ve Örme Dikilitaş. Meydanın güney ucunda hipodromun yuvarlak duvarı hâlâ duruyor; taşlarının ve sütunlarının geri kalanı sonraki yüzyıllarda başka binalarda kullanıldı. Hipodromun yanında bir zamanlar Bizans\'ın Büyük Sarayı uzanıyordu; bugün Sultanahmet Camii\'nin bulunduğu yerden denize kadar iniyordu.\n\n'
        'Osmanlı döneminde de meydan şehrin sahnesi olmaya devam etti. Kırk gün kırk gece süren şehzade sünnet düğünleri ve şenlikler burada yapılırdı; yeniçeri isyanları da burada yaşandı. Meydanın batısındaki İbrahim Paşa Sarayı, Kanuni\'nin sadrazamının sarayı; 16. yüzyılın zengin özel saraylarından günümüze kalan tek örnek ve bugün Türk ve İslam Eserleri Müzesi.\n\n'
        'Meydanın ortasındaki Alman Çeşmesi, Alman İmparatoru II. Wilhelm\'in İstanbul ziyaretinin hatırası. 1920\'de Halide Edib işgale karşı ünlü konuşmasını burada, Sultanahmet Mitingi\'nde yaptı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sultanahmet Meydanı',
        'https://tr.wikipedia.org/wiki/Sultanahmet_Meydan%C4%B1',
      ),
    ],
  ),
  'buyuk-valide-han': UzunHikaye(
    metin:
        'Çakmakçılar Yokuşu\'ndan büyük bir kapıdan girdiğinizde İstanbul\'un en büyük hanlarından birine adım atarsınız. Büyük Valide Han\'ı, Evliya Çelebi\'nin yazdığına göre IV. Murad\'ın annesi Kösem Sultan, Cerrahbaşı Mehmet Paşa\'nın sarayının yerine yaptırdı. Kösem Sultan 1640\'ta Üsküdar\'daki Çinili Külliyesi\'ni yaptırmıştı; yaklaşık on yıl sonra da gelirini bu külliyeye vakfetmek için bu hanı inşa ettirdi.\n\n'
        'Han üç avlulu ve toplam 210 odalı. İlk avlu küçük ve üçgen; ikinci avlu 63 metreye 66 metrelik geniş bir açıklık. Üçüncü avlu ince uzun, rampayla inilen bodrumu ahırlar için ayrılmış. Bu bölüm halk arasında Sağır Han ya da Küçük Han diye biliniyor.\n\n'
        'Hanın en gizemli köşesi üçüncü avlunun kuzeyindeki İrene Kulesi. Kule Orta Bizans döneminden kalma; yani handan çok daha eski. Evliya Çelebi onu, han yapılmadan önce burada duran sarayın şehre bakan seyir köşkü, cihannüma, olarak anlatır. Kuleye İrene adını veren ise 16. yüzyılda İstanbul\'a gelen gezgin Petrus Gyllius; adı bölgede yaşayanlardan duyduğunu yazmış. Hiçbir tarihî kaynakta bu adla anılmıyor.\n\n'
        'Hanın içinde bir de İran mescidi var. Şii İranlıların büyük matem töreni, bu tür törenlerin yasaklandığı 1927\'ye kadar hanın birinci avlusunda yapılıyordu. İstanbul\'da Kuran\'ın ilk kez gizlice basıldığı yerlerden biri de bu handaki İranlıların matbaalarıydı. Kaynaklar Kösem Sultan\'ın servetinin bir bölümünü bu handa sakladığını da yazar.\n\n'
        'Yüzyıllar boyunca hanın avlularında bakkallar, kahvehaneler, köfteciler, kumaş dokuma atölyeleri, terziler, şapkacılar, dökümhaneler ve boyahaneler çalıştı. Han iki kez çöktü; 1906\'da bazı odalar mühürlendi, 1926\'da Sağır Han çöktü. Bugün dokuma atölyelerinin çoğu kapandı; avlularda toptancıların depoları ve birkaç kalıpçı ile dökümcü atölyesi kaldı.\n\n'
        'Büyük Valide Han sanatın ve sinemanın da ilgisini çekti. Sanatçı Mike Nelson 2003\'teki 8. İstanbul Bienali için ikinci avludaki 51 numaralı odada bir yerleştirme yaptı; 2011\'deki Venedik Bienali\'nde İngiltere pavyonunun içine hanın bir kopyasını kurdu. Han, James Bond filmi Skyfall\'da ve Taken 2\'de de görünüyor. Bir dönem fotoğraf çekmek isteyenler hanın kubbelerine çıkmaya başladı; kubbelerin bir kısmı zarar görünce 2016\'da kubbeye çıkmak yasaklandı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Büyük Valide Han',
        'https://tr.wikipedia.org/wiki/B%C3%BCy%C3%BCk_Valide_Han',
      ),
    ],
  ),
  'rustem-pasa-camii': UzunHikaye(
    metin:
        'Mısır Çarşısı\'nın arkasındaki Hasırcılar Çarşısı\'nın kalabalığında, dükkânların arasındaki dar bir merdiven sizi yukarı çıkarır. Merdivenin sonunda İstanbul\'un en çinili camilerinden birine varırsınız. Rüstem Paşa Camii\'nin sokaktan pek görünmemesi, ziyaretçiye içeride bir sürpriz hazırlıyor.\n\n'
        'Cami, Kanuni Sultan Süleyman\'ın sadrazamı ve kızı Mihrimah Sultan\'ın eşi Rüstem Paşa adına, Mimar Sinan tarafından yapıldı. Rüstem Paşa 1561\'de öldü. Kendi adına İstanbul\'da son bir cami yaptırmak istediği, bunu biraz da tartışmalı mirasını düzeltmek için istediği anlatılır. Kanuni projeye 1562\'de izin verdi. Kitabesi olmadığı için yapım tarihi tartışmalı; kaynaklara göre cami büyük olasılıkla 1561 ile 1563 arasında tamamlandı.\n\n'
        'Caminin yerinde daha önce Halil Efendi Mescidi ya da Kenise Mescidi denen küçük bir mescit vardı. Yer çukurda kaldığı için Sinan alttan kubbeli dükkânlar yapıp camiyi bunların üstündeki yüksek bir terasa oturttu. Dükkânların kirası caminin giderlerini karşılayacaktı. Terasta abdest alacak yer kalmadığı için şadırvan sokak seviyesinde.\n\n'
        'Caminin asıl ünü çinilerinden geliyor. Sinan\'ın camileri genellikle süslemeden çok yapının kendisini öne çıkarır; Rüstem Paşa ise bu çizginin dışında. İçeride neredeyse her dikey yüzey, mihrap, minber ve son cemaat yerinin cephesi İznik çinileriyle kaplı. Yaklaşık 80 farklı desende 2.300 kadar çini var. Bu çinilerde, sonradan İznik çiniciliğinin simgesi olacak domates kırmızısı rengin ilk kullanımlarından biri görülüyor. Özellikle lale motifli çiniler, Osmanlı çini sanatının en başarılı örnekleri arasında sayılıyor.\n\n'
        'Çinilerin neden bu kadar bol kullanıldığına dair farklı görüşler var. Bazılarına göre Rüstem Paşa, çiçek desenleriyle tanınan saray nakkaşı Kara Memi\'yi desteklemek istedi. Bazılarına göre ise bu tercihte Mihrimah Sultan\'ın etkisi vardı.\n\n'
        'Cami bir dönem film deposu olarak kullanıldı. Uzun bir restorasyondan sonra 2021\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Rüstem Paşa Camii',
        'https://tr.wikipedia.org/wiki/R%C3%BCstem_Pa%C5%9Fa_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Rüstem Pasha Mosque',
        'https://en.wikipedia.org/wiki/R%C3%BCstem_Pasha_Mosque',
      ),
    ],
  ),
  'kucuk-ayasofya': UzunHikaye(
    metin:
        'Kumkapı\'da, Marmara kıyısına yakın, Sultanahmet\'in biraz aşağısında 1.500 yıllık bir yapı duruyor. Küçük Ayasofya, Bizans döneminde Aziz Sergios ve Bakkhos Kilisesi\'ydi. Bizans tarihçisi Prokopios onu bütün şehrin süsü olarak anmıştı.\n\n'
        'Kilisenin yapılış hikâyesi bir rüyaya dayanıyor. Rivayete göre Justinianus henüz tahta çıkmadan önce imparatora karşı bir komploya karıştığı suçlamasıyla ölüme mahkûm edildi. İnfazdan önceki gece Aziz Sergios ve Aziz Bakkhos imparatorun rüyasına girip Justinianus\'un masum olduğuna tanıklık ettiler. İmparator kararından vazgeçti. Justinianus da tahta çıkınca, hayatını kurtaran azizlere şükran borcunu ödemek için bu kiliseyi yaptırdı. Rivayetin bir anlatımında imparator I. Anastasios, bir başkasında I. Justinus.\n\n'
        'Kilise 527 ile 536 arasında, Justinianus\'un saltanatının ilk işlerinden biri olarak yapıldı. Bu yüzden uzun süre Ayasofya\'nın küçük bir provası olduğu, aynı mimarların elinden çıktığı düşünüldü ve "Küçük Ayasofya" adı da buradan geldi. Bugünkü araştırmacılar bu görüşe katılmıyor; iki yapı ayrıntılarda birbirinden çok farklı. Yine de kilise, mimarisinin özgünlüğü ve oymalarının zenginliğiyle Ayasofya\'dan sonra şehrin ikinci önemli Bizans yapısı sayılıyor.\n\n'
        'Kilisenin tarihinde ilginç bölümler var. İmparatoriçe Theodora, doğudaki zulümden kaçan Monofizitlere yan taraftaki Hormisdas Sarayı\'nda sığınak sağladı. 551\'de, Justinianus\'un İstanbul\'a çağırdığı Papa Vigilius, onu yakalamaya çalışan askerlerden kaçıp bu kiliseye sığındı ve olay şehirde karışıklığa yol açtı.\n\n'
        'Kilise, II. Bayezid döneminde Topkapı Sarayı\'nın Babüssaade ağası Hüseyin Ağa tarafından camiye çevrildi. Türkçe Vikipedi bunu 1497, İngilizce Vikipedi 1506-1513 olarak veriyor. Avlunun güneyinde Hüseyin Ağa\'nın yaptırdığı 24 odalı medrese var; bugün el sanatlarına ayrılmış. Yakınında da Hüseyin Ağa\'nın türbesi duruyor.\n\n'
        'Demiryolunun yapılması, nem ve depremler yapıyı yıprattı. Balkan Savaşları sırasında göçmenlere konut olarak kullanılması da zarar verdi. Dünya Anıtlar Fonu, Küçük Ayasofya\'yı 2002, 2004 ve 2006\'da en çok tehlike altındaki 100 anıt listesine aldı. Kapsamlı bir restorasyondan sonra yapı bugün yeniden ayakta.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Küçük Ayasofya Camii',
        'https://tr.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCk_Ayasofya_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Little Hagia Sophia',
        'https://en.wikipedia.org/wiki/Little_Hagia_Sophia',
      ),
    ],
  ),
  'sehzade-camii': UzunHikaye(
    metin:
        'Şehzade Camii bir babanın yasından doğdu. Kanuni Sultan Süleyman\'ın oğlu Şehzade Mehmed, Manisa\'da Saruhan sancakbeyiyken 1543\'te, henüz 22 yaşında öldü. Kanuni oğlunun anısına bu camiyi Mimar Sinan\'a yaptırdı. Yapım 1543 ile 1548 arasında sürdü.\n\n'
        'Sinan bu camiye kendi "çıraklık eserim" der. Bu söz, onun ustalık yolculuğunda Şehzade\'nin nerede durduğunu anlatıyor: önce Şehzade, sonra kalfalık eseri Süleymaniye, en son ustalık eseri Edirne\'deki Selimiye. Şehzade\'de denediği plan, sonraki büyük camilerinde geliştireceği fikirlerin erken bir hâli.\n\n'
        'Caminin ortasındaki yaklaşık 18,4 metrelik kubbe, dört yanından dört büyük yarım kubbeye yaslanıyor. Bu dört yöne simetrik düzen, Sinan\'ın merkezî plan arayışının ilk büyük denemesi sayılıyor. İçeride kırmızı, mavi ve yeşilin öne çıktığı kalem işleri, 16. yüzyılın erken klasik dönemine özgü. Avlu revaklarla çevrili, ortasında mermer bir şadırvan var.\n\n'
        'Cami tek başına bir yapı değildi. Çevresinde imaret, medrese, tabhane ve derviş hücrelerinden oluşan bir külliye kuruldu. İmaret, vakfiyelerde yazılı olduğu gibi her gün şehrin farklı kesimlerinden gelenlere yemek dağıtıyordu.\n\n'
        'Caminin avlusunun güneydoğusunda Şehzade Mehmed\'in türbesi var. İçi rengârenk çinilerle dolu. Ortadaki sandukada Şehzade Mehmed yatıyor; sağında kardeşi Şehzade Cihangir, solunda kızı Hümaşah Sultan. Kanuni\'nin sadrazamı Rüstem Paşa\'nın türbesi de bu külliyenin içinde. Caminin dış duvarında Emine Hanım Çeşmesi\'ni görebilirsiniz.\n\n'
        'Cami halk arasında Şehzadebaşı Camii diye de anılıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Şehzade Camii',
        'https://tr.wikipedia.org/wiki/%C5%9Eehzade_Camii',
      ),
    ],
  ),
  'nuruosmaniye-camii': UzunHikaye(
    metin:
        'Kapalıçarşı\'nın Nuruosmaniye Kapısı\'ndan çıktığınızda karşınıza bambaşka bir cami çıkar. Kıvrımlı çizgileri, dalgalı saçakları ve at nalı biçimli avlusuyla Nuruosmaniye, İstanbul\'un ilk barok camisi. Osmanlı mimarisinde bir dönüm noktası sayılıyor.\n\n'
        'Caminin yerinde daha önce Şeyhülislam Hoca Sâdeddin Efendi\'nin eşi Fatma Hatun\'un yaptırdığı küçük bir mescit vardı. 18. yüzyılda mescit yıkılmaya yüz tuttu, vakfı da artık gelir getirmiyordu. Mahalleli onarım için önce III. Ahmed\'e, sonra I. Mahmud\'a dilekçe verdi. I. Mahmud mescidi onarmak yerine yerine büyük bir cami yapmaya karar verdi. İnşaata 1748\'de başlandı. Mahmud cami bitmeden öldü; yapı 1755\'te kardeşi III. Osman döneminde tamamlandı ve onun adıyla "Nur-u Osmani", yani Osman\'ın nuru diye anıldı. Adın caminin pencerelerinden içeri dolan ışıkla da ilgili olduğu söylenir. Gerçekten de cami beş sıra hâlinde 174 pencereyle aydınlanıyor.\n\n'
        'İnşaatta çalışan Osmanlı kâtibi Ahmed Efendi küçük bir hikâye anlatır. I. Mahmud inşaatı gezerken "mübarek" bir ihtiyarla karşılaşmış. İhtiyar, mahalleye sevinç getiren bu cami için sultanı övmüş ve Allah\'ın onu ödüllendirmesi için dua etmiş; bu da sultanı işi sürdürmeye yüreklendirmiş.\n\n'
        'Caminin mimarı Simeon Kalfa adında Rum bir ustaydı. Büyük bir sultan yapısının başına ilk kez gayrimüslim bir mimar getiriliyordu. Yardımcısı Kozma ve taşçıların çoğu da Hristiyandı. Açılış töreninde sadrazam Simeon\'a ve Kozma\'ya hilat giydirdi. Araştırmacı Ünver Rüstem\'e göre bu, bir caminin açılışında Hristiyan mimarların resmen onurlandırıldığı ilk an olabilir.\n\n'
        'Ana kubbe yaklaşık 26 metre çapında ve yerden 43,5 metre yüksekte; İstanbul\'un en büyük tarihî kubbelerinden biri. Kubbenin içinde Nur Suresi\'nin "Allah, göklerin ve yerin nurudur" diye başlayan 35. ayeti yazılı; caminin adıyla güzel bir uyum. Kurşun yerine taş alemler ilk kez bu camide kullanıldı. Çok köşeli, revaklı avlusu Osmanlı mimarisinde türünün tek örneği. Padişah, doğu tarafındaki rampadan atıyla doğrudan hünkâr mahfiline çıkabiliyordu.\n\n'
        'Külliyede medrese, imaret, kütüphane, türbe, çeşme ve sebil var. Medrese, Osmanlı\'da sultanların yaptırdığı medreselerin sonuncusu. Barok kütüphanede 5.000\'den fazla yazma ve basma eser bulunuyor; okuyuculara ve padişaha ayrılmış iki ayrı kapısı var. Türbe I. Mahmud için yapılmaya başlanmıştı, ama ne Mahmud ne de III. Osman buraya gömüldü; ikisi de Yeni Cami\'deki Valide Sultan Türbesi\'nde yatıyor. Türbede III. Osman\'ın annesi Şehsuvar Sultan\'ın ve bazı şehzadelerin sandukaları var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Nuruosmaniye Camii',
        'https://tr.wikipedia.org/wiki/Nuruosmaniye_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Nuruosmaniye Mosque',
        'https://en.wikipedia.org/wiki/Nuruosmaniye_Mosque',
      ),
    ],
  ),
  'yeni-cami': UzunHikaye(
    metin:
        'Eminönü\'nde, Galata Köprüsü\'nün ucunda güvercinlerle dolu meydana bakan Yeni Cami\'nin adı bir şaka gibi: cami 360 yıllık. Üstelik Osmanlı mimarisinde yapımı en uzun süren cami.\n\n'
        'Hikâye 1597\'de başladı. Sultan III. Murad\'ın eşi ve oğlu III. Mehmed\'in tahta çıkmasıyla güçlenen Safiye Sultan, bu gücü Eminönü\'nde büyük bir camiyle göstermek istedi. Liman ve gümrüğe yakın bu bölge o zamanlar önemli bir ticaret yeriydi; caminin yerinde bir kilise, bir sinagog, dükkânlar ve çok sayıda ev vardı. Burada yaşayan Karay Yahudilerinin mülkleri istimlak edildi ve halk Hasköy\'e gönderildi.\n\n'
        'Temel 1598\'de büyük törenle atıldı; Tophane\'den atılan toplarla İstanbul\'a haber verildi. Ama tören, sadrazamın tam o sırada görevden alınmasıyla yarım kaldı. Molla Futûhi Efendi\'nin hesapladığı uğurlu saatte ikinci bir tören yapıldı. Kazı başlayınca bu kez yerden çok su çıktı. Su tulumbalarla boşaltıldı, uçları kurşun kuşaklarla bağlanan kazıklar çakıldı, üzerlerine Rodos\'tan getirilen taşlar kondu.\n\n'
        'Sonra talihsizlikler peş peşe geldi. Mimar Davud Ağa vebadan öldü; yerine Dalgıç Ahmed Ağa geçti. 1603\'te duvarlar ilk pencere hizasına varmışken III. Mehmed öldü, Safiye Sultan Eski Saray\'a gönderildi ve 1604\'te öldü. Yapı yarım kaldı. IV. Murad 1637\'de işi sürdürmeyi denedi ama masraf yüzünden vazgeçti. Ek vergilere yol açan ve yıllarca harabe duran bu yapıya İstanbullular "Zulmiye", yani zulüm camisi adını taktı.\n\n'
        '1660\'taki büyük İstanbul yangını yarım yapıyı da yaktı. Bunun üzerine IV. Mehmed\'in annesi Turhan Hatice Sultan, Köprülü Mehmed Paşa\'nın tavsiyesiyle camiyi tamamlamaya karar verdi. Mimarbaşı Mustafa Ağa yönetiminde inşaat yeniden başladı ve 1665\'te bir cuma günü sarayın ve devlet erkânının katıldığı bir törenle bitti. Halkın "Zulmiye" dediği cami bu kez "Adliye", yani adalet camisi adını aldı.\n\n'
        'Ana kubbe 16,2 metre çapında ve dört yanda yarım kubbelerle genişliyor. Dışarıdan bakınca kubbelerin piramit gibi yükselişi caminin en belirgin özelliği. İçeride duvarlar mavi, turkuaz ve yeşil çinilerle kaplı. Hünkâr mahfilinin altındaki kırmızımsı iki somaki mermer sütun, Girit\'in fethinden ganimet olarak getirildi. Avlu duvarının güneybatı köşesinde üç güneş saati var.\n\n'
        'Külliyeyle birlikte Valide Sultan Türbesi, Hünkâr Kasrı, sebil, çeşme, sıbyan mektebi ve Mısır Çarşısı da yapıldı. Cami 2016\'da başlayan restorasyonun ardından 2023\'te yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yeni Cami',
        'https://tr.wikipedia.org/wiki/Yeni_Cami',
      ),
    ],
  ),
  'laleli-camii': UzunHikaye(
    metin:
        'Laleli Camii, bulunduğu semte adını veren cami. Sultan III. Mustafa onu 1760 ile 1763 arasında yaptırdı. Padişahların yaptırdığı son külliye olan Laleli Külliyesi\'nin merkezinde duruyor.\n\n'
        'Caminin adı bir derviş türbesinden geliyor. Yakınında, III. Mustafa\'nın veli saydığı Laleli Baba\'nın türbesi vardı ve sultan camiye onun adını verdi. Türbe 1950\'lerde yıkıldı, ama adı hem caminin hem de semtin adında yaşıyor.\n\n'
        'Caminin mimarı Mehmed Tahir Ağa. Dönemin baş mimarı Hacı Ahmed Ağa\'nın da inşaata katkısı olabileceği düşünülüyor. Barok üslupta yapılan cami kare planlı ve mihrap çıkıntılı; ana kubbe sekiz sütuna oturuyor, çevresini altı yarım kubbe sarıyor. Bütün cami bir bodrum katın üstüne yükseltilmiş; caminin girişine merdivenle çıkılıyor. Sebili bronzdan.\n\n'
        'Külliye zor günler gördü. 1783\'teki yangın yapıyı tahrip etti ve cami kısa sürede yeniden yapıldı. 1911\'deki yangın medreseyi yaktı. Sonraki yol yapım çalışmalarında caminin hamamı ve öbür ek yapılarının çoğu yıkıldı. 1950\'lerde yol genişletilirken caddedeki kapı da geri çekildi.\n\n'
        'Caminin yanındaki türbede III. Mustafa ile oğlu III. Selim yatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Laleli Camii',
        'https://tr.wikipedia.org/wiki/Laleli_Camii',
      ),
    ],
  ),
  'fatih-camii': UzunHikaye(
    metin:
        'Fatih Camii, İstanbul\'un yedi tepesinden birinin üstünde duruyor ve tarihinin her katmanı bir başka İstanbul\'u anlatıyor. Bizans döneminde bu tepede I. Konstantin döneminde yapılan Havariyun Kilisesi\'nin, yani Kutsal Havariler Kilisesi\'nin bulunduğu düşünülüyor. Bizans imparatorlarının burada gömüldüğüne inanılır; Konstantin\'in kendisinin de o zamanlar şehrin dışında kalan bu tepeye gömüldüğü biliniyor.\n\n'
        'Fetihten sonra kilise bir süre Rum Patrikhanesi\'nin kilisesi oldu. Fatih Sultan Mehmed burada cami ve külliye yapmak isteyince patrikhane Pammakaristos Manastırı\'na, bugünkü Fethiye Camii\'ne taşındı. Bazı araştırmacılar ise caminin kilisenin tam üstüne yapılmadığını belirtiyor.\n\n'
        'Cami 1462 ile 1470 arasında mimar Atik Sinan tarafından yapıldı. Külliyesi bir şehir kadar büyüktü: 16 medrese, darüşşifa, tabhane, imaret, kütüphane ve hamam. İlk caminin 26 metre çapındaki kubbesi, bir yüzyıl boyunca Osmanlı\'nın en büyük kubbesi olarak kaldı.\n\n'
        'Ama bugün gördüğünüz cami o ilk cami değil. 1509\'daki büyük depremde zarar gördü ve onarıldı. 1766\'daki deprem ise yapıyı harabeye çevirdi. Sultan III. Mustafa camiyi 1767 ile 1771 arasında Mimar Mehmed Tahir Ağa\'ya yeniden yaptırdı. Tahir Ağa eski camiden kalan klasik parçalarla yeni barok parçaları ustalıkla birleştirdi. İlk yapıdan bugüne yalnızca şadırvan avlusunun üç duvarı, şadırvan, taç kapı, mihrap, minarelerin birinci şerefeye kadar olan kısmı ve çevre duvarının bir bölümü kaldı. Avludaki revak sütunlarının sekizi yeşil Eğriboz mermerinden.\n\n'
        'Caminin tarihinde ilginç bir gün daha var: 30 Ocak 1932\'de ilk Türkçe ezan bu camide okundu.\n\n'
        'Caminin arkasındaki hazire, Osmanlı tarihinin bir açık hava kitabı gibi. Fatih Sultan Mehmed\'in türbesi burada. Yanında II. Bayezid\'in annesi Gülbahar Hatun\'un türbesi, Plevne kahramanı Gazi Osman Paşa\'nın türbesi ve sadrazamların, şeyhülislamların, âlimlerin mezarları var. Ahmet Cevdet Paşa, yazar Ahmed Midhat Efendi ve tarihçi Halil İnalcık da burada yatıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fatih Camii',
        'https://tr.wikipedia.org/wiki/Fatih_Camii',
      ),
    ],
  ),
  'suleymaniye-camii': UzunHikaye(
    metin:
        'Haliç\'e bakan üçüncü tepenin üstünde, dört minaresiyle İstanbul\'un siluetine hâkim olan Süleymaniye, Mimar Sinan\'ın en önemli eserlerinden biri ve şehrin en büyük Osmanlı camisi. Bir yazıta göre temeli 1550\'de atıldı ve 1557\'de açıldı; külliyenin inşaatı muhtemelen birkaç yıl daha sürdü.\n\n'
        'Evliya Çelebi caminin yapılışını coşkuyla anlatır. Ona göre Osmanlı ülkesindeki bütün usta mimarlar, taşçılar ve mermer işçileri toplandı. Temel üç yılda yerin altına indirildi, üç yılda yeryüzüne çıktı. Duvarlar üç yılda kubbe hizasına yükseldi. Evliya, caminin iki yanındaki dört kırmızı somaki sütunun her birinin on Mısır hazinesi değerinde olduğunu, dünyanın dört köşesinde benzerinin bulunmadığını yazar. Mihrap ve minberin üstündeki renkli camları Sarhoş İbrahim adlı bir ustanın yaptığını da anlatır.\n\n'
        'Ana kubbe yerden 53 metre yüksekte ve 27,5 metre çapında. Ayasofya\'daki gibi iki yarım kubbeyle destekleniyor. Sinan, ana kubbenin kemerine "kemer-i kübra", yani kudret kemeri adını verdi. Kubbenin ortasında Fatır Suresi\'nin göklerin ve yerin düzenini anlatan 41. ayeti yazılı; caminin hattatı Hasan Çelebi.\n\n'
        'Süleymaniye hakkında anlatılan güzel hikâyeler var. Anlatılana göre cami, içindeki kandillerin isi tek bir noktada toplanacak biçimde, hava akımı hesaplanarak yapıldı. İsler ana kapının üstündeki bir odada birikiyor ve mürekkep yapımında kullanılıyordu. Dört minarenin, Kanuni\'nin İstanbul\'u alan padişahlardan dördüncüsü olduğunu, minarelerdeki on şerefenin de onun Osmanlı\'nın onuncu padişahı olduğunu simgelediği de anlatılır.\n\n'
        'Süleymaniye Külliyesi, Fatih\'ten sonra Osmanlı\'nın ikinci büyük külliyesi. Medreseler, darüşşifa, darülhadis, imaret, hamam, kütüphane ve dükkânlar caminin çevresini sarıyor. Kıble duvarının arkasındaki hazirede Kanuni Sultan Süleyman\'ın ve eşi Hürrem Sultan\'ın sekizgen türbeleri var. Dış avlu duvarının karşısında ise küçük, mütevazı bir türbe duruyor: Mimar Sinan\'ın kendi türbesi.\n\n'
        'Süleymaniye ve çevresi, UNESCO Dünya Mirası Listesi\'ndeki "İstanbul\'un Tarihî Alanları"nın dört bileşeninden biri.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Süleymaniye Camii',
        'https://tr.wikipedia.org/wiki/S%C3%BCleymaniye_Camii',
      ),
    ],
  ),
  'fethiye-camii': UzunHikaye(
    metin:
        'Çarşamba semtinin sakin sokaklarında, bir yanı cami, bir yanı müze olan bir yapı var. Fethiye Camii, Bizans döneminde Theotokos Pammakaristos, yani "Tanrı\'nın Kutsal Annesi" Kilisesi\'ydi.\n\n'
        'Kayıp bir kitabeye göre manastırı Komnenos döneminde İoannes Komnenos ve eşi Anna Dukaina kurdu. 1261\'de Bizanslılar şehri Latinlerden geri aldıktan sonra yapı, protostrator Mihail Glabas Tarkaniotes\'in eline geçti ve onun tarafından kapsamlı biçimde onarıldı. Glabas 1305 civarında öldü. Eşi Maria rahibe olup Martha adını aldı ve kocasının mezarı için kilisenin güneyine iki katlı küçük bir şapel, bir parekklesion yaptırdı. Bu şapel geç Bizans sanatının en güzel örneklerinden sayılıyor.\n\n'
        'Fetihten sonra kilisenin kaderi beklenmedik bir yöne döndü. Fatih Sultan Mehmed, Havariyun Kilisesi\'nin yerine kendi camisini yapmak isteyince Rum Patrikhanesi buraya taşındı. Pammakaristos, 1455 civarından 1587\'ye kadar, yaklaşık 130 yıl Rum Ortodoks Patrikhanesi\'nin merkezi oldu.\n\n'
        '1587 civarında III. Murad döneminde yapı camiye çevrildi. Osmanlıların İran savaşlarında Gürcistan ve Azerbaycan\'ı fethetmesinin anısına "Fethiye", yani fetih camisi adını aldı. Dönüşüm sırasında apsis yıkılarak yerine kıbleye bakan bir mihrap bölümü yapıldı, bir minare eklendi. Sadrazam Sinan Paşa burada bir medrese kurdu.\n\n'
        'Şapelin mozaikleri yüzyıllarca sıva altında kaldı. 1950\'lerde Amerikan Bizans Enstitüsü bu mozaikleri gün ışığına çıkardı. İsa\'nın hayatından sahneler, aziz tasvirleri ve apsisteki Deisis kompozisyonu bugün yeniden görülebiliyor. Şapelin kornişlerinde Mihail Glabas\'ı öven şiirler ve şahlanmış aslan motifleri var.\n\n'
        'Bugün yapının ana bölümü cami olarak kullanılıyor, mozaikli şapel ise müze. Kilisenin altında, yapıdan daha eski olduğu düşünülen, on iki Korint başlıklı sütunla taşınan küçük bir sarnıç da bulunuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Fethiye Camii',
        'https://tr.wikipedia.org/wiki/Fethiye_Camii',
      ),
    ],
  ),
  'kariye-camii': UzunHikaye(
    metin:
        'Edirnekapı\'da, Theodosius Surları\'na yaklaşık yüz metre uzaklıkta, dışarıdan sade tuğla duvarlarıyla pek dikkat çekmeyen bir yapı var. İçine girenler ise İstanbul\'un en güzel Bizans mozaikleri ve freskleriyle karşılaşır. Burası Bizans döneminde Hora Manastırı\'nın kilisesiydi; bugünkü adıyla Kariye Camii.\n\n'
        'Manastırın kökü 6. yüzyıla uzanıyor. Kurulduğunda şehir surlarının dışında kaldığı için Yunanca "kırsal alan, kent dışı" anlamına gelen Hora adını aldı. Yüzyıllar içinde birçok kez yıkılıp yeniden yapıldı. Komnenos hanedanı imparatorluk sarayını yakındaki Blakherna Sarayı\'na taşıyınca manastırın önemi arttı. 1204\'te Haçlıların İstanbul\'u işgal etmesiyle yeniden harap oldu.\n\n'
        'Kiliseye bugünkü ünlü hâlini veren kişi, 14. yüzyılın başında imparatordan sonra devletin en yüksek memuru olan Theodoros Metokhites. Büyük bir bilgin olan Metokhites servetini manastırın onarımına harcadı. Dış narteksi ve yan şapeli ekletti; bu bölümlerin içi 1310 ile 1317 arasında dönemin en güzel mozaikleri ve freskleriyle süslendi. Ünlü kütüphanesini de manastıra bağışladı. Hikâyenin sonu hüzünlü: Metokhites 1328 civarında gözden düşüp sürgüne gönderildi. 1330\'da rahip olarak, Theoleptos adıyla manastıra dönmesine izin verildi ve 1332\'de öldüğünde kendi yaptırdığı mezar şapeline gömüldü.\n\n'
        'Bizans kaynaklarında Kariye\'nin anıldığı son olay, 1453 kuşatması sırasında şehri koruduğuna inanılan Meryem ikonasının buraya getirilmesi. Fetihte yapı zarar görmedi ve 58 yıl daha kilise olarak kullanıldı. 1511\'de II. Bayezid\'in sadrazamı Atik Ali Paşa onu camiye çevirdi. Çan kulesinin yerine minare yapıldı, mozaikler ve freskler ince bir boya ve kireç badanasıyla örtüldü. Yapıya zarar vermeden yapılan bu örtme, resimlerin bugüne ulaşmasını sağladı.\n\n'
        '1945\'te müzeye çevrilen yapıda, Amerikan Bizans Enstitüsü ve Dumbarton Oaks adına Thomas Whittemore ile Paul A. Underwood\'un yönettiği çalışmalarla 1948-1958 arasında bütün mozaikler ve freskler gün ışığına çıkarıldı. Kariye uzun yıllar İstanbul\'un en çok ziyaret edilen müzelerinden biri oldu. 2019\'da Danıştay müze kararını iptal etti; yapı 2020\'de Diyanet\'e devredildi, uzun bir restorasyondan sonra 6 Mayıs 2024\'te ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kariye Camii',
        'https://tr.wikipedia.org/wiki/Kariye_Camii',
      ),
    ],
  ),
  'zeyrek-camii': UzunHikaye(
    metin:
        'Haliç\'e bakan bir yamaçta, Fazilet Sokağı\'nda, Ayasofya\'dan sonra İstanbul\'da ayakta kalan en büyük Bizans dinî yapısı duruyor. Zeyrek Camii, Bizans döneminde Pantokrator Manastırı\'ydı; Pantokrator, "Evrenin Hâkimi İsa" demek.\n\n'
        'Manastırın hikâyesi bir imparatoriçeyle başlıyor. İmparator II. İoannes Komnenos\'un eşi Macar asıllı İrini, 1124 civarında kilise, kütüphane ve hastaneden oluşan büyük bir manastır yaptırmaya başladı. Mimarının adı Nikeforos olarak biliniyor. İrini 1134\'te öldü. II. İoannes, ilk kilisenin kuzeyine "Şefkatli Meryem"e adanan ikinci bir kilise yaptırdı. Sonra iki kilisenin arasına Başmelek Mikail\'e adanan bir mezar şapeli ekleyip ikisini tek yapıda birleştirdi.\n\n'
        'Bu şapel zamanla imparatorların mezar yeri oldu. Havariyun Kilisesi\'nden sonra en çok Bizans imparatorunun gömüldüğü yer burası. Manastırın kurucuları II. İoannes ve İrini, oğulları İmparator I. Manuel ve eşi Bertha, Palaiologos hanedanından II. Manuel ve VIII. İoannes burada yatıyordu.\n\n'
        '1204\'teki Latin işgalinde manastır Venedikli din adamlarının eline geçti. Manastırdaki kutsal eşyaların çoğu Avrupa\'ya götürüldü. Venedik\'teki San Marco Bazilikası\'nın ünlü altın sunak panosu Pala d\'Oro\'daki yedi mine ikonanın buradan götürüldüğü düşünülüyor.\n\n'
        'Fetihten sonra manastırın hücreleri medreseye çevrildi; burası İstanbul\'da Osmanlıların ilk eğitim kurumu oldu. Kiliseler de cami ve derslik olarak kullanıldı. Medresenin ilk müderrislerinden Molla Zeyrek Efendi, camiye bugünkü adını verdi. 1470\'te Fatih Külliyesi tamamlanınca medrese oraya taşındı. Pantokrator\'dan çıkan bir isim de tarihe geçti: fetihten sonra İstanbul\'un ilk patriği olan II. Gennadios, bu manastırın rahiplerindendi.\n\n'
        'Yapı 1756 yangını ve 1766 depremiyle büyük zarar gördü. 20. yüzyılın ortasında bakımsız kalan cami, 2009\'da başlayıp dokuz yıl süren büyük bir restorasyondan sonra 29 Mayıs 2019\'da yeniden açıldı. Bugün yalnızca güney bölümü cami olarak kullanılıyor. Caminin doğusundaki onarılmış Osmanlı konağı Zeyrekhane, Haliç manzaralı bir çay bahçesi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Zeyrek Camii',
        'https://tr.wikipedia.org/wiki/Zeyrek_Camii',
      ),
    ],
  ),
  'kalenderhane-camii': UzunHikaye(
    metin:
        'Bozdoğan Kemeri\'nin doğu ucunun hemen güneyinde, Vefa\'da, dışarıdan sıradan bir mahalle camisi gibi görünen bir yapı var. Ama Kalenderhane Camii, İstanbul\'un en şaşırtıcı keşiflerinden birine sahne oldu.\n\n'
        'Bu yerde ilk önce bir Roma hamamı vardı. Sonra 6. yüzyılda Bozdoğan Kemeri\'ne yaslanan bir kilise, 7. yüzyılda onun güneyine daha büyük bir kilise yapıldı. Bugünkü yapı, 12. yüzyılın sonunda, Komnenos döneminde yapılan üçüncü kilise; Theotokos Kyriotissa\'ya, yani Meryem\'e adanmıştı. Kubbeli Yunan haçı planlı Orta Bizans kiliselerinin İstanbul\'da kalan birkaç örneğinden biri.\n\n'
        '1204\'te Haçlılar İstanbul\'u alınca kilise Katolik kilisesi oldu ve kısmen Fransisken rahiplerce yönetildi. İşte bu dönemden kalan bir buluş, yapıyı dünya çapında önemli kılıyor. 1966-1975 arasında Harvard Üniversitesi ve İstanbul Teknik Üniversitesi\'nin ortak çalışmasında, Cecil L. Striker ve Doğan Kuban\'ın yönettiği kazıda, güneydoğu köşedeki bir şapelde Assisili Aziz Francesco\'nun hayatını anlatan 13. yüzyıl freskleri bulundu. Bu, azizin bilinen en eski tasviri. Freskler, azizin 1226\'daki ölümünden yalnızca birkaç yıl sonra yapılmış olabilir.\n\n'
        'Bir başka buluş daha var: İsa\'nın tapınağa takdimini gösteren bir metrekarelik bir mozaik. Bu, İstanbul\'da ikona kırıcılık döneminden önce yapılıp dinî konu işleyen tek mozaik. Fresklerle birlikte bu mozaik de duvardan alınıp kısmen onarıldı; bugün İstanbul Arkeoloji Müzeleri\'nde sergileniyor.\n\n'
        'Fetihten sonra Fatih Sultan Mehmed kiliseyi kalender dervişlerine verdi. Dervişler burayı zaviye ve imaret olarak kullandı; yapının adı da o zamandan beri Kalenderhane, yani kalenderlerin evi. 1746\'da Topkapı Sarayı\'nın Kızlarağası Hacı Beşir Ağa mihrap, minber ve mahfil yaptırarak yapıyı camiye dönüştürdü. 1930\'larda minaresine yıldırım düşüp yıkılınca terk edildi; 1970\'lerdeki restorasyondan sonra yeniden ibadete açıldı. İçerideki renkli mermer kaplamalar ve oymalı ikona çerçeveleri büyük ölçüde korunmuş.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kalenderhane Camii',
        'https://tr.wikipedia.org/wiki/Kalenderhane_Camii',
      ),
      HikayeKaynagi(
        'Wikipedia: Kalenderhane Mosque',
        'https://en.wikipedia.org/wiki/Kalenderhane_Mosque',
      ),
    ],
  ),
  'edirnekapi-mihrimah-sultan-camii': UzunHikaye(
    metin:
        'Edirnekapı\'da, kara surlarının dibinde, şehrin en yüksek noktalarından birinde, altıncı tepenin zirvesinde bir cami yükseliyor. Kanuni Sultan Süleyman\'ın ve Hürrem Sultan\'ın çok sevilen tek kızı Mihrimah Sultan\'ın yaptırdığı iki camiden ikincisi ve büyüğü bu.\n\n'
        'Camiyi Mimar Sinan tasarladı. Kitabesi yok, ama elyazmalarından anlaşıldığına göre yapımına 1563\'te başlandı ve 1570\'e kadar tamamlandı.\n\n'
        'Cami, dört yanında pencerelerle delinmiş kemerler bulunan bir küp ve üstünde yarım küre bir kubbeden oluşuyor. Kubbe 20 metre çapında ve 37 metre yüksekliğinde; dört köşedeki kulelere dayanıyor. Duvarların büyük bölümü pencerelerden oluşuyor, bazıları renkli camlı. Bu yüzden içerisi gün boyu ışıkla dolu. Caminin iç mekânı, Sinan\'ın yapıları arasında en aydınlık olanlardan biri sayılıyor. İngilizce Vikipedi\'deki Nuruosmaniye maddesi de klasik dönemde Nuruosmaniye\'nin kubbe düzenine en yakın örnek olarak bu camiyi gösteriyor.\n\n'
        'Cami bir terasın üzerine yapıldı; terasın altındaki dükkânların kirası külliyenin giderlerini karşılıyordu. Geniş avlusu, odaları medrese olarak kullanılan revaklarla çevrili. Külliyede bir çifte hamam da var ve bugün hâlâ çalışıyor. Beyaz mermerden oyulmuş minber, caminin ilk yapımından kalma.\n\n'
        'Depremler camiye çok zarar verdi. 1766 depreminde minare ve ana kubbe çöktü. 1894\'teki büyük depremde minare caminin kuzeybatı köşesinin üstüne yıkıldı. 1999 İzmit depreminde kubbe yeniden zarar gördü. 2007-2010 restorasyonunda cami ve minare onarıldı; avlu döşendi, şadırvan yenilendi ve zamanla yıkılan dış revak yeniden yapıldı.\n\n'
        'Mihrimah Sultan kendisi Süleymaniye\'de yatıyor. Ama caminin arkasındaki harap türbede damadı Sadrazam Semiz Ali Paşa, kızı Ayşe Hümaşah Sultan, torunları ve ailesinden birçok kişi gömülü.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Mihrimah Sultan Mosque, Edirnekapı',
        'https://en.wikipedia.org/wiki/Mihrimah_Sultan_Mosque%2C_Edirnekap%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Nuruosmaniye Mosque',
        'https://en.wikipedia.org/wiki/Nuruosmaniye_Mosque',
      ),
    ],
  ),
  'kapalicarsi': UzunHikaye(
    metin:
        'Kapalıçarşı\'ya girdiğinizde bir labirente adım atarsınız: 30.700 metrekarelik alanda 60\'ı aşkın sokak, 4.000\'den fazla dükkân. Sık sık dünyanın ilk alışveriş merkezi diye anılan çarşı, 2014\'te yılda 91 milyonu aşkın ziyaretçiyle dünyanın en çok ziyaret edilen turistik yeri olarak gösterildi.\n\n'
        'Hikâye fetihten hemen sonra başladı. Fatih Sultan Mehmed, 1455-1456 kışında İstanbul\'un ekonomisini canlandırmak için kumaş ve mücevher ticaretine ayrılmış bir bedesten yaptırdı. Bedesten sözcüğü Farsçada "bez satıcılarının çarşısı" anlamına geliyor. Cevahir Bedesteni, ya da İç Bedesten denen bu yapı, gelirleri Ayasofya Camii\'nin vakfına bağlanarak 1460-1461 kışında tamamlandı. Doğu kapısının üstünde bir Komnenos kartalı kabartması var; bazı araştırmacılar bunu yapının aslında Bizans\'tan kaldığına kanıt sayıyor, ama duvar işçiliği yapının büyük bölümünün 15. yüzyıldan olduğunu gösteriyor.\n\n'
        'Sonra ikinci bir bedesten yapıldı: Sandal Bedesteni. Adını, Bursa\'da dokunan ve sandal ağacı renginde olan bir kumaştan alıyor. Kumaş ticareti oraya taşınınca Cevahir Bedesteni değerli mallara ayrıldı. Başlangıçta iki yapı ayrı duruyordu. Zamanla esnaf aralarına ve çevrelerine dükkân açtı ve tamamen ticarete adanmış bir semt doğdu.\n\n'
        '17. yüzyılın başında çarşı son biçimini almıştı. Evliya Çelebi 1638 civarında çarşıyı ayrıntılı anlatır: 3.000 dükkân, çevredeki hanlarda 300 dükkân daha. Her sokak belli bir mesleğe aitti; yorgancılar, terlikçiler, fesçiler kendi sokaklarında çalışırdı. Esnaf arasında rekabet yasaktı; bir usta tezgâhını dükkânın önüne çıkarıp kalabalığa göstererek iş yapamaz, devletin belirlediğinden yüksek fiyat koyamazdı. Esnafa duyulan güven o kadar büyüktü ki halk birikmiş parasını onlara bir bankaya verir gibi emanet ederdi.\n\n'
        'Çarşı yüzyıllar boyunca yangınlar ve depremlerle sınandı. İlk büyük yangın 1515\'te çıktı; ardından onlarcası geldi. 1696\'da çıkarılan yangın yasasından sonra iki bedesten arasındaki birçok bölümün üstü tonozlarla örtüldü. 1894 depreminde bazı duvarlar ve bir kubbe çöktü; Sahaflar Çarşısı da bu depremden sonra bugünkü yerine, Beyazıt Camii\'nin yanına taşındı.\n\n'
        'Bugün yorgancılar, terlikçiler ve fesçiler yalnızca sokak adlarında yaşıyor. Ana caddede mücevherciler, yan sokakta altıncılar var. Halılar, gümüş işleri, bakır ve seramikler, Kapalıçarşı\'yı hâlâ geleneksel el sanatlarının vitrini yapıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kapalıçarşı',
        'https://tr.wikipedia.org/wiki/Kapal%C4%B1%C3%A7ar%C5%9F%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Grand Bazaar, Istanbul',
        'https://en.wikipedia.org/wiki/Grand_Bazaar%2C_Istanbul',
      ),
    ],
  ),
  'misir-carsisi': UzunHikaye(
    metin:
        'Eminönü\'nde Yeni Cami\'nin arkasında, Çiçek Pazarı\'nın yanında, içeri adım atar atmaz baharat kokularının sizi karşıladığı bir çarşı var. Mısır Çarşısı, Kapalıçarşı\'dan sonra İstanbul\'un en ünlü kapalı çarşısı.\n\n'
        'Çarşı, Yeni Cami Külliyesi\'nin bir parçası olarak yapıldı. 24 Temmuz 1660\'ta çıkan ve iki günü aşkın süren büyük İstanbul yangını şehrin birçok mahallesini yaktı. Yangından sonra başlayan yeniden yapım seferberliğinde, IV. Mehmed\'in annesi Turhan Hatice Sultan hem yarım kalmış Yeni Cami\'nin tamamlanmasını hem de yanına bu çarşının yapılmasını emretti. Çarşıdaki dükkânların kira geliri caminin bakımına ayrıldı.\n\n'
        'Çarşının ilk adı Yeni Çarşı ya da Valide Çarşısı\'ydı. Mısır Çarşısı adını 18. yüzyıldan sonra almaya başladı. Rivayete göre çarşı, Osmanlı\'nın Mısır eyaletinden alınan vergilerle yapıldı ve adı da buradan geliyor. Türkçede "mısır" hem ülke hem de tahıl anlamına geldiği için adı bazen yanlışlıkla "Corn Bazaar", yani mısır tanesi çarşısı diye çevriliyor. Rivayete göre aynı yerde Bizans döneminde Makros Embolos adında bir çarşı vardı.\n\n'
        'L biçimindeki yapının altı kapısı var. Bunlardan biri olan Haseki Kapısı\'nın üstündeki iki katlı bölümün üst katı, bir zamanlar mahkemeydi. Esnafın kendi arasındaki ve halkla olan anlaşmazlıkları burada çözülürdü.\n\n'
        'Çarşı 1691\'de ve 1940\'ta iki büyük yangın atlattı; 1940-1943 arasında İstanbul Belediyesi tarafından onarıldı. Burası yüzyıllardır İstanbul\'un baharat ticaretinin merkezi. Aktarlarda hâlâ şifalı otlar, baharatlar, çiçek tohumları, nadir bitki kökleri ve kabukları satılıyor; yanlarında kuruyemişçiler, lokumcular ve şarküteriler var.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Mısır Çarşısı',
        'https://tr.wikipedia.org/wiki/M%C4%B1s%C4%B1r_%C3%87ar%C5%9F%C4%B1s%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Spice Bazaar',
        'https://en.wikipedia.org/wiki/Spice_Bazaar',
      ),
    ],
  ),
  'cagaloglu-hamami': UzunHikaye(
    metin:
        'Cağaloğlu Hamamı, Yerebatan\'ın yakınında, İstanbul\'un en büyük çifte hamamlarından biri. 1741\'de tamamlandı ve Osmanlı döneminde İstanbul\'da yapılan son büyük hamamlardan biri oldu. Bunun bir nedeni var: Sultan III. Mustafa, şehrin artan su ve odun ihtiyacı yüzünden 1768\'de büyük hamam yapılmasını yasakladı.\n\n'
        'Hamam bir kütüphane için yapıldı. Sultan I. Mahmud, Ayasofya Camii\'nin içinde bir kütüphane kurmuştu ve bu hamamın geliri o kütüphanenin giderlerini karşılayacaktı. Yapıya dönemin baş mimarlarından Süleyman Ağa başladı, Abdullah Ağa tamamladı.\n\n'
        'Hamam, kadınlar ve erkekler için ayrı bölümleri olan bir çifte hamam. Plan klasik Osmanlı hamamlarını izliyor, ama süslemeleri 18. yüzyılın Osmanlı barokunu yansıtıyor. Erkekler bölümünde büyük bir kubbeyle örtülü soyunmalıktan, küçük bir kubbe ve yedi tonozla örtülü soğukluğa geçiliyor. Sıcaklık bölümünü, sekiz mermer sütunu birbirine bağlayan kemerlere oturan büyük bir kubbe örtüyor. Ortada büyük bir göbek taşı, köşelerde kubbeli halvet hücreleri var.\n\n'
        'Cağaloğlu Hamamı, ünlü konuklarıyla da tanınır. Hemşireliğin öncüsü Florence Nightingale, Mustafa Kemal Atatürk, İngiltere Kralı VIII. Edward, Alman İmparatoru II. Wilhelm, Barış Manço, Harrison Ford, John Travolta, Kate Moss ve bale yıldızı Rudolf Nureyev burada yıkananlar arasında sayılıyor.\n\n'
        'Hamam bugün de çalışıyor. Konuklarının çoğunu artık turistler oluşturuyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Cağaloğlu Hamamı',
        'https://tr.wikipedia.org/wiki/Ca%C4%9Falo%C4%9Flu_Hamam%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Cağaloğlu Hamam',
        'https://en.wikipedia.org/wiki/Ca%C4%9Falo%C4%9Flu_Hamam',
      ),
    ],
  ),
  'sirkeci-gari': UzunHikaye(
    metin:
        'Sirkeci Garı, bir zamanlar Avrupa\'dan gelen trenlerin son durağıydı. Paris\'ten kalkan ünlü Şark Ekspresi uzun yıllar yolcularını buraya indirdi, buradan yolcu aldı. Gar bu yüzden İstanbul\'un Avrupa\'ya açılan kapısı olarak anılır.\n\n'
        'Bu yerdeki ilk gar binası 22 Temmuz 1872\'de Rumeli Demiryolları Şirketi tarafından hizmete açıldı. Artan trafiğe yetmeyince yerine bugünkü bina yapıldı. Planını Alman mimar August Jasmund çizdi. Temeli 11 Şubat 1888\'de atılan gar 1890\'da tamamlandı ve 3 Kasım 1890\'da Sultan II. Abdülhamid adına Ahmed Muhtar Paşa tarafından açıldı. Binanın yan cephesinde açılış tarihi hem Rumi hem de miladi takvimle yazılı. Yapımda granit, mermer ve Marsilya\'dan getirilen taşlar kullanıldı.\n\n'
        'Bina dönemin Avrupa\'sındaki eğilimleri, özellikle yapım sürecinde egemen olan Alman etkisini yansıtıyor. Ön cephedeki anıtsal girişin iki yanında saat kuleleri var; kulelerin üç yüzündeki kare kadranlı saatler Paris\'ten getirildi. İnşa edildiği yıllarda gar denize çok yakındı; çevresi zamanla tamamen değişti.\n\n'
        'Garın lokantası 1950\'lerde ve 1960\'larda tanınmış yazarların ve gazetecilerin buluşma yeri oldu. Gar, Türkiye\'den Avrupa\'ya göç eden işçilerin yolculuğa başladığı yer olarak da toplumsal hafızada yer tuttu. Bu yüzden burada bir Göç Müzesi kurulacağı açıklandı.\n\n'
        '2013\'te Marmaray açılınca gar kapandı. Sirkeci ile Kazlıçeşme arasındaki eski demiryolu hattı tek hatta indirildi, yanı yürüyüş ve bisiklet yoluna dönüştürüldü. 26 Şubat 2024\'te, on bir yıl aradan sonra gara yeniden trenler gelmeye başladı; tarihî Şark Ekspresi de yeniden buraya ulaşabildi. Gar 2024\'te 29 yıllığına Kültür ve Turizm Bakanlığı\'na devredildi ve tarihî salonları 2025\'te restorasyon için yeniden kapatıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sirkeci Garı',
        'https://tr.wikipedia.org/wiki/Sirkeci_Gar%C4%B1',
      ),
    ],
  ),
  'sokullu-camii': UzunHikaye(
    metin:
        'Sultanahmet\'teki At Meydanı\'ndan Kadırga\'ya doğru inen dik Şehit Mehmet Paşa Yokuşu\'nda, Mimar Sinan\'ın en güzel eserlerinden biri sayılan küçük bir cami saklı duruyor.\n\n'
        'Camiyi, üç padişaha sadrazamlık yapan Sokollu Mehmed Paşa ile eşi İsmihan Sultan birlikte yaptırdı. İsmihan Sultan, Sultan II. Selim\'in kızı ve Kanuni\'nin torunuydu. Kuzey avlu kapısının üstündeki kitabeye göre cami hicri 979\'da, yani 1571-1572\'de tamamlandı. İlginç bir ayrıntı: cami ikisinin ortak vakfı olduğu hâlde kitabede yalnızca Sokollu\'nun adı yazıyor.\n\n'
        'Sinan\'ın önünde zor bir arazi vardı: dik bir yamaç. Bu güçlüğü bir avantaja çevirdi. Camiyi iki katlı bir avlunun arkasına yerleştirdi. Alt katta dükkânlar var; kiraları caminin bakımına ayrılmıştı. Üst kattaki sütunlu avlunun üç yanında sütunların arası duvarla örülüp medrese odaları yapıldı; her odanın küçük bir penceresi, ocağı ve yatakların konacağı bir nişi var. Avluya üç ayrı sokaktan, üç farklı seviyeden merdivenlerle giriliyor.\n\n'
        'Caminin iç mekânı İznik çinileriyle ünlü. Duvarlar mavi, kırmızı ve yeşil çiçek desenleriyle, mavi zemin üzerine beyaz sülüs yazılı panolarla kaplı. Beyaz mermer minberin konik külahı da çiniyle örtülü. Mihrabın üstündeki pencereler renkli camlı.\n\n'
        'Caminin en şaşırtıcı ayrıntısı ise kutsal bir taş. Ana girişin üstünde, yaldızlı pirinç bir çerçeve içinde Mekke\'deki Kâbe\'nin Hacerülesved taşından bir parça var. Taşın öbür parçaları minberin ve mihrabın üstünde. Kubbe 13 metre çapında ve 22,8 metre yüksekliğinde; altıgen bir planın üstüne oturuyor. Sokollu Mehmed Paşa\'nın İstanbul\'da adını taşıyan iki camisinden biri bu; öteki Azapkapı\'da.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sokollu Mehmed Paşa Külliyesi',
        'https://tr.wikipedia.org/wiki/Sokollu_Mehmed_Pa%C5%9Fa_K%C3%BClliyesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Sokollu Mehmed Pasha Mosque, Kadırga',
        'https://en.wikipedia.org/wiki/Sokollu_Mehmed_Pasha_Mosque%2C_Kad%C4%B1rga',
      ),
    ],
  ),
  'tekfur-sarayi-muzesi': UzunHikaye(
    metin:
        'Edirnekapı\'da, Theodosius Surları\'nın kuzey ucunda, üç katlı tuğla ve taş cepheleriyle yükselen bir saray kalıntısı var. Tekfur Sarayı, Bizans imparatorlarının 11. ile 15. yüzyıllar arasında kullandığı Blakherna Sarayı kompleksinden bugüne sağlam ulaşan tek bölüm. Bütün dünyada geç Bizans saray mimarisinin görece bozulmadan kalmış örneklerinden biri.\n\n'
        'Sarayın bir başka adı Porfirogennetos Sarayı. "Mor doğmuş" anlamına gelen bu söz, hüküm süren bir imparatorun çocuğu olarak doğanlar için kullanılırdı. Anlatıldığına göre İmparator VIII. Mihail Palaiologos\'un oğlu Konstantinos bu sarayda doğdu ve yapı adını bundan aldı. 14. yüzyılda şehre gelen gezginlere göre imparatorluğun son yıllarında, taht kavgaları sırasında Blakherna Sarayı harabeye dönmüştü ve imparatorlar artık burada oturuyordu.\n\n'
        '1453 kuşatmasında surlara yakınlığı yüzünden saray büyük zarar gördü. Osmanlılar yapıyı saray olarak kullanmadı, ama Bizans\'ın son imparatorlarının evi olduğu için ona Tekfur Sarayı dendi. "Tekfur", Bizanslı yerel yöneticiler için kullanılan bir sözcük. Fetihten sonra çevresine Selanik\'ten gelen Yahudi aileler yerleşti. 17. yüzyılda saray yeniden harabeye döndü; bir dönem sultanın hayvanları burada barındırıldı.\n\n'
        'Sarayın en ilginç dönemi 18. yüzyılda başladı. İznik ve Kütahya\'daki çini üretimi neredeyse durmuştu. 1719\'da Sadrazam Damat İbrahim Paşa, eski İznik çinilerini yeniden üretmek için sarayın avlusunda İznikli ustaların çalıştığı bir çini atölyesi kurdurdu. Burada üretilen çiniler III. Ahmed Çeşmesi\'nde, Kasım Paşa Camii\'nde ve Hekimoğlu Ali Paşa Camii\'nde kullanıldı. Atölye yaklaşık 15 yıl çalıştı ve 1735\'te kapandı. 19. yüzyılda sarayın kuzey kısmı cam fabrikası oldu; çevredeki Şişehane Mescidi\'nin ve Şişehane Sokağı\'nın adlarının bu fabrikadan geldiği düşünülüyor.\n\n'
        '1864\'te çevredeki evlerde çıkan yangın saraya büyük zarar verdi. 20. yüzyılın başında yapı dört duvardan ibaret bir harabeydi. 1955\'te avlu molozlardan temizlendi; 1990\'larda çini fırınlarını bulmak için kazılar yapıldı. 2005-2014 arasındaki restorasyondan sonra Tekfur Sarayı, İstanbul Büyükşehir Belediyesi\'nin Osmanlı Çini Müzesi olarak açıldı. Müzede kazılarda bulunan çiniler, camlar ve çömlekler sergileniyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Tekfur Sarayı',
        'https://tr.wikipedia.org/wiki/Tekfur_Saray%C4%B1',
      ),
    ],
  ),
  'beyazit-camii': UzunHikaye(
    metin:
        'Beyazıt Meydanı\'nda, antik Theodosius Forumu\'nun kalıntılarının yanında duran Beyazıt Camii, İstanbul\'un özgün hâliyle bugüne ulaşan en eski sultan külliyesi. Fetihten sonra yapılan ilk büyük sultan camisi Fatih Camii\'ydi, ama o depremlerde yıkılıp farklı bir üslupla yeniden yapıldı. Bu yüzden Beyazıt, erken Osmanlı mimarisini görmek için eşsiz bir yer.\n\n'
        'Camiyi Sultan II. Bayezid yaptırdı; 1500 ile 1505 arasında inşa edildi. Hemen ardından külliye eklendi: 1507\'de tamamlanan medrese, büyük bir hamam, imaret, kervansaray ve II. Bayezid\'in kendi türbesi de dahil birkaç türbe.\n\n'
        'Caminin mimarının kim olduğu doğrudan bilinmiyor. Araştırmacı Rıfkı Melül Meriç, Osmanlı belgelerine dayanarak mimarın büyük olasılıkla Yakubşah bin İslamşah olduğunu ileri sürdü. Bir belgeye göre bu mimar, Fatih Camii\'nin Rum mimarı Atik Sinan\'ın, yani Hristodulos\'un yeğeniydi. Aynı belge, Fatih Sultan Mehmed\'in Hristodulos\'un annesine, iki mimarın emeğine karşılık Moğolların Meryemi Kilisesi\'ni bağışladığını doğruluyor. Bu kilise, İstanbul\'da hiç camiye çevrilmeyen tek kilise.\n\n'
        'İçeride cami, Ayasofya\'nın küçük bir hâlini andırıyor. Yaklaşık 17 metre çapındaki ana kubbe, ana eksende iki yarım kubbeyle destekleniyor. Avlu neredeyse caminin kendisi kadar büyük; yirmi sütunlu revaklarla çevrili ve renkli mermerle döşeli. Sütunların ikisi porfir, onu yeşil somaki, altısı pembe granit.\n\n'
        '19. ve 20. yüzyılda yazılan anlatılarda cami sık sık "Güvercinli Cami" diye anılırdı; çünkü cemaatin yem verdiği çok sayıda güvercin avluda toplanırdı. Kubbe 1509 depreminden sonra kısmen yeniden yapıldı, 1573-1574\'te Mimar Sinan da onarım yaptı. Son büyük restorasyon 2012\'de başladı, sekiz yıl sürdü ve cami 2020\'de yeniden ibadete açıldı.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Bayezid II Mosque, Istanbul',
        'https://en.wikipedia.org/wiki/Bayezid_II_Mosque%2C_Istanbul',
      ),
    ],
  ),
  'ayasofya': UzunHikaye(
    metin:
        'Ayasofya\'nın adı "Kutsal Bilgelik" demek. Yunanca "aya" kutsal, "sofya" ise bilgelik anlamına geliyor. Bugün gördüğünüz yapı, aynı yere yapılan üçüncü kilise; bu yüzden "Üçüncü Ayasofya" diye de anılır. İlk ikisi isyanlarda yandı.\n\n'
        'İlk Ayasofya, I. Konstantin\'in başlattığı ve oğlu II. Constantius\'un 15 Şubat 360\'ta açtığı ahşap çatılı bir bazilikaydı; "Büyük Kilise" diye anılıyordu. 404\'te Patrik İoannes Khrysostomos\'un sürgüne gönderilmesi üzerine çıkan isyanda yakıldı. II. Theodosius\'un yaptırdığı ikinci kilise 10 Ekim 415\'te açıldı ve 532\'deki Nika Ayaklanması\'nda yandı. Bu ikinci kilisenin, 12 havariyi simgeleyen kuzu kabartmalı mermer blokları, bugün ana girişin yanında ve bahçede görülebiliyor.\n\n'
        'Nika Ayaklanması\'ndan birkaç gün sonra İmparator I. Justinianus, öncekilerden çok daha görkemli bir kilise yaptırmaya karar verdi. İşi fizikçi Miletli İsidoros ile matematikçi Trallesli Anthemios\'a verdi. Bir efsaneye göre Justinianus kendisine sunulan hiçbir planı beğenmedi. İsidoros bir gece plan çizmeye çalışırken uyuyakaldı; sabah uyandığında önünde hazır bir plan buldu. Başka bir anlatıma göre planı rüyasında gördü ve uyanınca çizdi.\n\n'
        'Yapım 23 Aralık 532\'de başladı ve beş yıl sonra, 27 Aralık 537\'de bitti. On binden fazla işçi çalıştı. Malzeme üretmek yerine imparatorluğun dört bir yanındaki tapınaklardan hazır sütunlar getirildi: Efes\'teki Artemis Tapınağı\'ndan, Mısır\'daki Heliopolis\'ten, Lübnan\'daki Baalbek\'ten. Kırmızı porfir Mısır\'dan, yeşil porfir Yunanistan\'dan, beyaz mermer Marmara Adası\'ndan geldi. Rivayete göre Justinianus açılışta "Ey Süleyman, seni yendim!" diye bağırdı. Bizanslılar Ayasofya\'yı "dünyada tek" diye anlattı.\n\n'
        'Kubbenin hikâyesi kolay olmadı. 553 ve 557 depremlerinde çatlayan kubbe 7 Mayıs 558\'de tamamen çöktü. Miletli İsidoros\'un yeğeni Genç İsidoros, kubbeyi daha hafif malzemeyle ve 6,25 metre daha yüksek yeniden yaptı. 989 depreminden sonra kubbeyi Ermeni mimar Trdat onardı.\n\n'
        'Ayasofya bin yıl boyunca Doğu Ortodoks Kilisesi\'nin merkezi oldu. 1054\'te Doğu ve Batı kiliselerinin ayrılığının başlangıcı sayılan aforoz da burada yaşandı. 1204\'te Haçlılar kiliseyi yağmaladı ve onu bir Katolik katedraline çevirdi. Üst galeride Venedik doçu Enrico Dandolo adına bir mezar taşı var; 1847-1849 restorasyonunda bunun gerçek bir mezar değil, onun anısına konmuş bir levha olduğu anlaşıldı.\n\n'
        '1453\'te Fatih Sultan Mehmed Ayasofya\'yı camiye çevirdi ama adını değiştirmedi. İnsan figürlü mozaikler yok edilmedi, ince bir sıvayla örtüldü; böylece yüzyıllarca korunabildiler. Mimar Sinan, II. Selim döneminde yapıyı dışarıdan payandalarla güçlendirdi ve batı tarafındaki iki minareyi ekledi. III. Murad, Bergama\'da bulunan ve Helenistik dönemden kalan iki kaymaktaşı küpü ana salona yerleştirdi. Kanuni\'nin Macaristan\'dan getirttiği iki dev kandil bugün mihrabın iki yanında duruyor. Sütunlardaki dev yuvarlak levhalar ise 1847-1849\'da Fossati kardeşlerin yaptığı restorasyonda asıldı; hattat Kazasker Mustafa İzzed Efendi\'nin eseri.\n\n'
        'Ayasofya 1935\'te müzeye çevrildi; mozaikler yeniden gün ışığına çıkarıldı. 2020\'de yeniden cami oldu. 2024\'ten beri caminin üst katı müze olarak ziyaret edilebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Ayasofya',
        'https://tr.wikipedia.org/wiki/Ayasofya',
      ),
    ],
  ),
  'topkapi-sarayi': UzunHikaye(
    metin:
        'Topkapı Sarayı, Marmara Denizi, Boğaz ve Haliç\'in buluştuğu Sarayburnu\'nda, Bizans\'ın akropolünün üstünde kurulu. Osmanlı padişahları burada yaklaşık 380 yıl yaşadı ve devleti buradan yönetti. Bir zamanlar içinde 4.000\'e yakın insan yaşıyordu.\n\n'
        'Sarayı Fatih Sultan Mehmed yaptırdı. İlk adı Saray-ı Cedid, yani Yeni Saray\'dı. Bugünkü adını, sahilde bulunan ve 19. yüzyılda bir yangında yok olan Top Kapısı Sahil Sarayı\'ndan aldı. Kuruluşunda yaklaşık 700 bin metrekarelik bir alana yayılan sarayın bugünkü alanı 80 bin metrekare.\n\n'
        'Saraya, Ayasofya\'nın arkasındaki anıtsal Bab-ı Hümayun, yani Saltanat Kapısı\'ndan girilir. Kapının üstündeki kitabe, yapının hicri 883 yılının Ramazan ayında, yani Kasım-Aralık 1478\'de, "Konstantiniyye\'nin fatihi" Sultan Mehmed Han\'ın emriyle yapıldığını anlatır. Kapının üstünde bir zamanlar Fatih\'in kendisi için yaptırdığı küçük bir köşk vardı; 1866\'da yandı. Bu üst kat, varissiz ölenlerin mallarının yedi yıl emanet tutulduğu bir hazine olarak da kullanılıyordu.\n\n'
        'Saray iki ana bölümden oluşur. Birinci ve ikinci avlulardaki hizmet ve yönetim yapılarına Birun, padişahın ve sarayın iç hayatına ayrılan bölüme Enderun denir. Birinci avlu, devlet erkânının atla girebildiği tek yerdi. Buradan Babüsselam\'a uzanan 300 metrelik ağaçlı yolda padişahların tahta çıkış, sefer ve cuma alayları geçerdi. Avludaki Kağıt Emini Kulesi\'ne her gün bir vezir gelir, halkın dilekçelerini toplayıp Divan\'a sunardı.\n\n'
        'İkinci avluda, Osmanlı döneminde tavus kuşları ve ceylanlar dolaşırdı. Kuzeyde Divan-ı Hümayun\'un toplandığı Kubbealtı, güneyde saray mutfakları var. Mutfaklar Osmanlı İmparatorluğu\'nun en büyük mutfaklarıydı: 800\'e varan aşçı ve çalışan, yaklaşık 4.000 kişiye yemek yetiştirirdi. 1574 yangınından sonra mutfakları Mimar Sinan yeniden tasarladı. Bugün burada sarayın ünlü porselen koleksiyonu sergileniyor. Yanındaki dış hazinede, yeniçerilerin üç ayda bir aldıkları ulufe denen maaş saklanırdı; bugün silah ve zırh koleksiyonu burada.\n\n'
        'Saray Dolmabahçe\'nin yapılmasıyla boşaldı, ama önemini hiç yitirmedi. Peygamber\'in hırkasının ve kutsal emanetlerin saklandığı Hırka-i Saadet Dairesi\'ni padişah ve ailesi her Ramazan ziyaret ederdi. Sarayın müze gibi ilk kez kapılarını açması Abdülmecid dönemine denk gelir; hazinedeki eserler İngiliz elçisine gösterildi. Abdülaziz döneminde hazine eşyaları yabancılara camlı vitrinlerde sergilenmeye başlandı.\n\n'
        'Topkapı Sarayı, Atatürk\'ün emriyle 9 Ekim 1924\'te müze olarak açıldı. Bugün Türkiye\'nin en çok ziyaret edilen müzelerinden biri: 2024 yılında 4 milyon 683 bin kişi gezdi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Topkapı Sarayı',
        'https://tr.wikipedia.org/wiki/Topkap%C4%B1_Saray%C4%B1',
      ),
    ],
  ),
  'sultanahmet-camii': UzunHikaye(
    metin:
        'Avrupalılar ona "Mavi Cami" der. Bunun nedeni, iç duvarlarını kaplayan 20 binden fazla mavi, yeşil ve beyaz İznik çinisi ve kubbelerin içini süsleyen mavi ağırlıklı kalem işleri. Sultanahmet Camii, Ayasofya\'nın tam karşısında, eski Hipodromun kenarında duruyor.\n\n'
        'Camiyi Sultan I. Ahmed yaptırdı; 1609 ile 1617 arasında, Mimar Sedefkâr Mehmed Ağa tarafından inşa edildi. Klasik dönemin son büyük camisi sayılıyor. Mimar, Osmanlı cami geleneğini komşusu Ayasofya\'dan alınan Bizans esintileriyle birleştirdi ve "boyutta büyüklük, heybet ve ihtişam" fikrini yansıtmayı başardı. Ana kubbe 23,5 metre çapında ve 43 metre yüksekliğinde; dört dev fil ayağına oturuyor ve dört yanından yarım kubbelerle destekleniyor.\n\n'
        'Çinilerin hikâyesi ilginç. 50 farklı lale deseninde üretilen bu çiniler, İznik\'te çini ustası Kasap Hacı\'nın ve Barış Efendi\'nin yönetiminde yapıldı. Her çininin fiyatını padişahın fermanı belirlemişti; ama zamanla çini fiyatları arttı ve kullanılan çinilerin kalitesi zamanla düştü. Bu yüzden bazı çinilerin renkleri solgun, sırları mattır. Arka balkon duvarındaki çinilerin bir kısmı ise 1574 yangınında zarar gören Topkapı Sarayı\'nın hareminden getirilip yeniden kullanıldı.\n\n'
        'Caminin içi 200\'den fazla pencereden süzülen ışıkla aydınlanıyor. Pencerelerin renkli camları Venedik\'ten sultana hediye edilmişti; bugün çoğunun yerini modern kopyalar aldı. Yazıların çoğu 17. yüzyılın büyük hattatı Diyarbakırlı Seyyid Kasım Gubari\'nin eseri. Anlatıldığına göre camiyi aydınlatan avizelere devekuşu yumurtaları asılırdı; bu yumurtaların örümcekleri uzak tuttuğu ve ağ kurulmasını önlediği söylenir.\n\n'
        'Sultanahmet, Türkiye\'nin altı minareli ilk camisi. Anlatılan bir hikâyeye göre minare sayısı ortaya çıkınca sultan kibirle suçlandı; çünkü o sırada yalnızca Mekke\'deki Mescid-i Haram\'ın altı minaresi vardı. I. Ahmed bu sorunu, Mescid-i Haram\'a yedinci minareyi yaptırarak çözdü. Köşelerdeki dört minare üçer, avludaki iki minare ikişer şerefeli.\n\n'
        'Cami büyük bir külliyenin merkeziydi: medreseler, hünkâr kasrı, arasta, hamam, sebiller, türbe, darüşşifa, sıbyan mektebi ve imaret. Caminin güneydoğu köşesindeki hünkâr mahfili, 1826\'da Yeniçeri Ocağı\'nın kaldırıldığı günlerde sadrazamın yönetim merkezi oldu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Sultanahmet Camii',
        'https://tr.wikipedia.org/wiki/Sultanahmet_Camii',
      ),
    ],
  ),
  'arkeoloji-muzeleri': UzunHikaye(
    metin:
        'Gülhane Parkı\'nın yokuşunda, Topkapı Sarayı\'nın dış avlusunda, bir milyonu aşkın eseriyle dünyanın en büyük müzelerinden biri duruyor. İstanbul Arkeoloji Müzeleri, Türkiye\'de müze olarak inşa edilen en eski bina. Adı çoğul, çünkü üç müzeden oluşuyor: ana Arkeoloji Müzesi, Eski Şark Eserleri Müzesi ve Çinili Köşk.\n\n'
        'Osmanlılarda tarihî eser toplama merakı Fatih Sultan Mehmed dönemine kadar uzanıyor. Ama müzecilik 1869\'da Maarif Nazırı Mehmed Esad Safvet Paşa\'nın Müze-i Hümayun\'u kurmasıyla resmîleşti. İlk koleksiyon Aya İrini Kilisesi\'nde toplanmıştı. Zamanla yer yetmedi; yeni bina yapacak para da yoktu. Bunun üzerine Fatih döneminden kalan Çinili Köşk müzeye çevrildi. Kapısındaki çini kitabeye göre 1472\'de yapılan köşk, II. Mehmed\'in İstanbul\'da yaptırdığı sivil yapıların en eskisi; bugün Türk çini ve seramikleri burada sergileniyor.\n\n'
        'Müzenin asıl kaderi 1881\'de, ressam ve arkeolog Osman Hamdi Bey\'in müdür olmasıyla değişti. Osman Hamdi Bey Nemrut Dağı\'nda, Lagina Hekate Tapınağı\'nda ve Aiolis nekropollerinde kazılar yaptı. 1887-1888\'de Lübnan\'daki Sayda\'da yaptığı kazıda Krallar Nekropolü\'ne ulaştı ve dünyaca ünlü İskender Lahdi dahil birçok muhteşem lahitle İstanbul\'a döndü.\n\n'
        'Bu lahitler için yeni bir bina gerekiyordu. Osman Hamdi Bey\'in isteğiyle mimar Alexandre Vallaury, Çinili Köşk\'ün karşısına ana müze binasını tasarladı. Bina 13 Haziran 1891\'de ziyarete açıldı; bu tarih bugün hâlâ Türkiye\'de Müzeciler Günü olarak kutlanıyor. Kuzey kanadı 1903\'te, güney kanadı 1907\'de eklendi.\n\n'
        'Eski Şark Eserleri Müzesi\'nin binasının da kendi hikâyesi var. Osman Hamdi Bey onu 1883\'te Sanayi-i Nefise Mektebi olarak yaptırdı. Burası Osmanlı İmparatorluğu\'nda açılan ilk güzel sanatlar okuluydu ve bugünkü Mimar Sinan Güzel Sanatlar Üniversitesi\'nin temeli oldu. Okul 1917\'de taşınınca bina müzeye verildi ve Yakın Doğu\'nun antik kültürlerine ayrıldı.\n\n'
        'Müzenin koleksiyonu Balkanlar\'dan Afrika\'ya, Mezopotamya\'dan Arap Yarımadası\'na ve Afganistan\'a kadar Osmanlı topraklarındaki uygarlıkların eserlerini kapsıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: İstanbul Arkeoloji Müzeleri',
        'https://tr.wikipedia.org/wiki/%C4%B0stanbul_Arkeoloji_M%C3%BCzeleri',
      ),
    ],
  ),
  'aya-irini': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın birinci avlusunda, Bab-ı Hümayun\'dan girer girmez solda, kırmızı tuğlalı sade bir kilise var. Aya İrini, "Kutsal Barış" demek. İstanbul\'da bilinen en eski kilise yapısı ve hiç camiye çevrilmeden bugüne ulaşan iki Bizans kilisesinden biri. Öteki, Fener\'deki Moğolların Meryemi Kilisesi.\n\n'
        'Aya İrini, Bizans imparatorlarının Tanrı\'nın niteliklerine adadığı üç kiliseden biriydi. Öteki ikisi Ayasofya, yani Kutsal Bilgelik, ve Aya Dynamis, yani Kutsal Güç. Rivayete göre yapı, Hristiyanlık öncesi bir tapınağın yerinde duruyor. Geç dönem bir geleneğe göre ilk kiliseyi 4. yüzyılda I. Konstantin yaptırdı. Ayasofya 360\'ta tamamlanana kadar patrikhanenin kilisesi buydu. Konstantin\'in, avluda duran porfir lahitte yattığına inanılır.\n\n'
        'Kilise 532\'deki Nika Ayaklanması\'nda yandı. Ayaklanmada neredeyse tahtını kaybeden Justinianus, onu 548\'de yeniden yaptırdı ve yanına yoksullar ve hastalar için bakımevleri ekletti. 740\'taki depremde yeniden zarar gördü; V. Konstantinos kiliseyi onarttı. Bu, ikona kırıcılık döneminin ortasıydı. Bu yüzden apsisin yarım kubbesinde insan figürü yerine altın zemin üzerine siyahla çizilmiş büyük bir haç mozaiği var; ikona kırıcılık döneminin sanatından bugüne kalan ender örneklerden biri.\n\n'
        'Kilisenin içinde başka bir yerde göremeyeceğiniz bir şey daha var: apsiste yarım daire biçiminde, altı sıralı taş oturma basamakları. Synthronon denen bu sıralarda ayin sırasında din adamları otururdu. İstanbul\'da Bizans döneminden kalan tek synthronon bu.\n\n'
        'Fetihten sonra kilise Topkapı Sarayı\'nın surları içinde kaldı ve camiye çevrilmedi; yeniçeriler onu silah deposu, Cebehane olarak kullandı. Burada savaşlarda alınan ganimet silahlar da saklanırdı. 1846\'da yapı askerî eski eserler müzesi oldu; 1908\'den 1978\'e kadar Askerî Müze olarak kullanıldı.\n\n'
        'Bugün Aya İrini en çok akustiğiyle tanınıyor. 1980\'den beri her yaz İstanbul Uluslararası Müzik Festivali\'nin konserlerinin birçoğu burada veriliyor. Yapı Ocak 2014\'ten beri müze olarak her gün ziyarete açık.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Hagia Irene',
        'https://en.wikipedia.org/wiki/Hagia_Irene',
      ),
    ],
  ),
  'turk-islam-eserleri-muzesi': UzunHikaye(
    metin:
        'Sultanahmet Meydanı\'nın batısında, Sultanahmet Camii\'nin tam karşısında duran taş saray, Kanuni Sultan Süleyman\'ın sadrazamı Pargalı İbrahim Paşa\'nındı. 1524\'te yapılan bu saray, 16. yüzyılın zengin özel saraylarından bugüne kalan tek örnek. Bugün Türk ve İslam Eserleri Müzesi.\n\n'
        'Sarayın kaderi, sahibininki kadar çalkantılı. Binada yüzyıllar boyunca sadrazamlar oturdu; sonra sırasıyla kışla, elçilik sarayı, nüfus dairesi, mehterhane, dikimevi ve cezaevi olarak kullanıldı. Müzenin bulunduğu salon bir zamanlar sarayın tören salonuydu.\n\n'
        'Müzenin kendisi daha önce kuruldu. 1914\'te Süleymaniye Külliyesi\'nde Evkaf-ı İslamiye Müzesi, yani İslami Vakıflar Müzesi olarak açıldı. Cumhuriyet\'in ilanından sonra adı Türk ve İslam Eserleri Müzesi oldu. Türkiye\'deki bütün İslam sanatlarını bir araya getiren ilk müze buydu. İbrahim Paşa Sarayı 1966-1983 arasında onarıldı ve müze 1983\'te buraya taşındı.\n\n'
        'Bugün müzede 40 binden fazla eser var. Dünyanın en güzel halılarından bazıları, 17 binden fazla el yazması, 3 bin Kuran ve Şam\'daki Emevi Camii\'nden gelen 250 bin erken dönem Kuran parçası burada korunuyor. Hat, çini, ahşap ve taş eserlerinin yanında, Anadolu\'nun farklı kültürlerini, özellikle göçebe toplulukların hayatını anlatan etnografya bölümleri de var; farklı dönemlerden ve bölgelerden odalar ve konutlar yeniden kurulmuş. Birinci kat geleneksel Türk hayatına, ikinci kat İslam sanatına ayrılmış.\n\n'
        'Müze 1984\'te Avrupa Konseyi\'nin Yılın Müzesi Yarışması\'nda Jüri Özel Ödülü\'nü aldı. Çocuklara kültürel mirası sevdirmek için yaptığı çalışmalar için ayrıca Avrupa Konseyi ve UNESCO\'nun bir ödülüne layık görüldü.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Turkish and Islamic Arts Museum',
        'https://en.wikipedia.org/wiki/Turkish_and_Islamic_Arts_Museum',
      ),
      HikayeKaynagi(
        'Vikipedi: Sultanahmet Meydanı',
        'https://tr.wikipedia.org/wiki/Sultanahmet_Meydan%C4%B1',
      ),
    ],
  ),
  'kurukahveci-mehmet-efendi': UzunHikaye(
    metin:
        'Eminönü\'nde Tahmis Sokağı\'ndaki bu dükkân, 150 yılı aşkın bir kahve hikâyesinin başladığı yer.\n\n'
        '19. yüzyılda İstanbul\'da kahve çiğ, yeşil çekirdek olarak satılırdı. Herkes kahvesini evde kavurur, el değirmeninde öğütürdü. Mehmet Efendi 1857\'de Fatih\'te doğdu. Süleymaniye Medresesi\'nde okuduktan sonra babası Hacı Hasan Efendi\'nin küçük baharat ve çiğ kahve dükkânında çalışmaya başladı. 1871\'de dükkânı devraldı ve o güne kadar kimsenin yapmadığı bir şey yaptı: kahveyi dükkânda kavurup öğüttü, müşterinin gözü önünde küçük kâğıt paketlere doldurup sattı.\n\n'
        'Bu yenilik onu kısa sürede ünlü yaptı. İstanbullular ona "Kurukahveci Mehmet Efendi", yani kavrulmuş kahve satan Mehmet Efendi demeye başladı. Mehmet Efendi 1931\'de öldü. 1934\'te aile, babalarının lakabını soyadı olarak aldı: Kurukahveci.\n\n'
        'İşi Mehmet Efendi\'nin üç oğlu sürdürdü. En büyükleri Hasan Bey şirketi babasının ölümünden sonra yönetti. Ortanca kardeş Hulusi Bey üretimde ve tanıtımda yenilikler yaptı. Tahmis Sokağı\'ndaki eski dükkânın yerine, mimar Zühtü Başar\'a bugün hâlâ duran art deco binayı yaptırdı. 1933\'te grafik sanatçısı İhap Hulusi Görey\'e "Kahve İçen İnsan" logosunu çizdirdi; bu logo bugün de markanın yüzü. Hulusi Bey 1934\'te genç yaşta öldü. Yurt dışında eğitim gören en küçük kardeş Ahmet Bey ise şirketi modernleştirdi.\n\n'
        'Bugün dört kuşak boyunca aktarılan bilgiyle çalışan şirket, kahvesini dünyanın 60 ülkesine gönderiyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Kurukahveci Mehmet Efendi: Tarihçe',
        'https://www.mehmetefendi.com/eng/about-us/history/mehmet-efendi',
      ),
      HikayeKaynagi(
        'Cumhuriyet: 154 yıldır Türkiye\'nin kahvecisi (2025)',
        'https://www.cumhuriyet.com.tr/is-dunyasi/154-yildir-turkiye-nin-kahvecisi-kurukahveci-mehmet-efendi-2409730',
      ),
    ],
  ),
  'vefa-bozacisi': UzunHikaye(
    metin:
        'Süleymaniye\'nin eteğinde, Vefa semtinde, cephesi onlarca yıldır pek değişmemiş bir dükkân var. Vefa Bozacısı 1876\'dan beri yalnızca bir şey için açık: boza.\n\n'
        'Dükkânı Hacı Sadık Bey kurdu. Kosova\'nın Prizren kentinden birkaç yıl önce İstanbul\'a gelmişti; Daily Sabah onu tanınmış bir Arnavut seyyar boza satıcısı olarak anlatıyor. 1876\'da Vefa\'da yalnızca boza satan bir dükkân açtı ve kısa sürede hem sarayda hem de mahallede sevildi.\n\n'
        'Hacı Sadık Bey\'in bir yeniliği vardı. Bozayı fıçı yerine mermer kaplarda saklayan ilk bozacı oldu. Ona göre mermer, bozayı mikroplardan ve kötü kokulardan koruyordu. Dükkânın tarifi de sokakta satılan bozadan farklı: daha koyu ve daha az ekşi. Boza kepçeyle ölçülüp bardağa konuyor, üstüne bir tutam tarçın serpiliyor. Ziyaretçilere bozanın yanında leblebi almaları öneriliyor.\n\n'
        'Boza kışın içeceği. Eski İstanbul\'da soğuk kış gecelerinde sokaklardan "Bozaaa!" diye bağıran satıcıların sesi duyulurdu. Kökü Orta Asya\'ya uzanan bu buğday malt içeceği için Evliya Çelebi, vücudu güçlendirdiğini ve emziren annelerin sütünü artırdığını yazmıştı.\n\n'
        'Dükkânın içi kırmızı, turkuaz ve mavi İznik çinileri, eski şişeler ve aynalarla süslü. Vitrinde, yanında tarihli bir levhayla bir bardak sergileniyor. Söylendiğine göre Atatürk 1937\'deki ziyaretinde bozasını bu bardaktan içti. Bugün tezgâhın başında dördüncü kuşak çalışıyor ve tarifte ya da dükkânın işleyişinde büyük bir değişiklik yapılmamış.',
    kaynaklar: [
      HikayeKaynagi(
        'Daily Sabah: Vefa, a forgotten Ottoman neighborhood (2015)',
        'https://www.dailysabah.com/feature/2015/11/30/vefa-a-forgotten-ottoman-neighborhood-in-istanbul',
      ),
      HikayeKaynagi(
        'Le Petit Journal: Vefa Bozacısı (2025)',
        'https://lepetitjournal.com/istanbul/comprendre-turquie/vefa-bozacisi-istanbul-adresse-historique',
      ),
    ],
  ),
  'caferaga-medresesi': UzunHikaye(
    metin:
        'Ayasofya\'nın hemen arkasında, küçük bir sokaktan birkaç basamakla inilen sessiz bir avlu var. Etrafını eski medrese odaları çeviriyor; odalardan birinde biri hat yazıyor, ötekinde biri çini boyuyor. Burası Caferağa Medresesi.\n\n'
        'Medrese 1559\'da, Kanuni Sultan Süleyman\'ın saltanatında, Mimar Sinan tarafından yapıldı. Yaptıran Cafer Ağa\'dır; kaynaklarda adı ve ağalık unvanı dışında hayatı hakkında fazla bilgi yok. Plan, Sinan\'ın medreselerindeki klasik düzeni izler: ana kapıdan bir iç avluya girilir, avlunun çevresinde öğrencilerin ders gördüğü ve kaldığı odalar sıralanır.\n\n'
        'Medresenin yüzyıllar sonra yeni bir hayatı oldu. Türk Kültürüne Hizmet Vakfı 1989\'da yapıyı bir kültür merkezine dönüştürdü. Bugün on beş ders ve sergi odası, büyük bir salon ve bir bahçesi var. Odalarda hat, çini, mücevher gibi geleneksel sanatlar öğretiliyor, yapılıyor ve satılıyor. Her yıl öğrenciler, hocalarının seçtiği eserlerle bir sergi açıyor. Avluda Türk yemekleri sunan bir lokanta da var. Medrese, Sultanahmet\'i kapsayan UNESCO Dünya Mirası koruma alanının içinde.\n\n'
        'Dört yüz altmış yılı aşkın bir süre önce bu odalarda öğrenciler ders çalışıyordu; bugün aynı odalarda ustalar çırak yetiştiriyor. Bir binanın eski işine bu kadar yakın bir işle yaşamaya devam etmesi az rastlanan bir şey.\n\n'
        'Avluya inince bir odanın kapısında durun ve içeride çalışan ustanın elini izleyin: fırçanın ya da kalemin hareketi, bu odalarda yüzyıllardır süren öğrenme geleneğinin bugünkü hâli.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Caferağa Medrese',
        'https://en.wikipedia.org/wiki/Cafera%C4%9Fa_Medrese',
      ),
    ],
  ),
  'istanbul-el-sanatlari-carsisi': UzunHikaye(
    metin:
        'Sultanahmet Meydanı\'nın kıyısında, Yeşil Ev\'in yanında, dokuz sütunlu revakların çevirdiği küçük bir avlu var. Önünde yedi dükkân, revakların ardında on iki oda sıralanıyor. Bugün her odada başka bir sanat yaşıyor: İstanbul El Sanatları Çarşısı.\n\n'
        'Yapı aslında Cedid Mehmed Efendi Medresesi. Kapısında kitabe olmadığı için ne zaman yapıldığı kesin bilinmiyor; yapım tekniği 18. yüzyılı gösteriyor. Yaptıran Cedid Mehmed Efendi\'nin adı Osmanlı\'nın ünlü kişilerini kaydeden Sicil-i Osmani\'de geçmiyor; bu yüzden hakkında çok az şey biliniyor, büyük olasılıkla tanınmış bir devlet adamı değil, bir hayırseverdi. Eski kayıtlar medresenin ileri düzeyde eğitim veren bir okul olduğunu gösteriyor.\n\n'
        'Medrese 1924\'te Tevhid-i Tedrisat Kanunu ile kapandı. Vakıflar İdaresi\'ne geçti, odaları kiraya verildi; zamanla harap oldu ve evsizlerin sığındığı bir yere dönüştü. Türkiye Turing ve Otomobil Kurumu yapıyı onarıp bir çarşıya çevirdi; çarşı 1987\'den beri çalışıyor.\n\n'
        'Bugün odalarda hat, tezhip, ebru, çini, kâğıt kesme, kumaş boyama, Türk sanat bebekleri ve porselen boyama gibi sanatlar icra ediliyor. Yaşlı ustalar klasik üsluba bağlı kalırken yeni kuşak ustalar da aralarına katıldı. Ustalar eserlerini öndeki iki dükkânda satıyor; avluda ve iki dükkânda bir kahvehane çalışıyor. Onarım yapıldığında bu sanatların bir kısmının unutulmak üzere olduğu anlatılır.\n\n'
        'Revakların altında yürüyün ve bir ebru ustasının teknesinin başında durun: suyun üstünde açılan boyaların bir kâğıda geçtiği o anı izleyin.',
    kaynaklar: [
      HikayeKaynagi(
        'Türkiye Turing ve Otomobil Kurumu: İstanbul El Sanatları Çarşısı',
        'https://turing.tr/en/istanbul-handicrafts-center/',
      ),
    ],
  ),
};
