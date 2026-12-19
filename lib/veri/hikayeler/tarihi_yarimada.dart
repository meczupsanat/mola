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
      HikayeKaynagi(
        'Wikipedia: Hippodrome of Constantinople',
        'https://en.wikipedia.org/wiki/Hippodrome_of_Constantinople',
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
};
