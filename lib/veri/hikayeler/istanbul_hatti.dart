import '../../model/uzun_hikaye.dart';

/// İstanbul hattının uzun hikâyeleri. Her hikâye yalnız altındaki kaynaklara
/// dayanır; efsane ve rivayetler metinde açıkça ayrılır.
const Map<String, UzunHikaye> istanbulHattiHikayeleri = {
  'yedikule-hisari': UzunHikaye(
    metin:
        'Surların Marmara\'ya indiği köşede, yedi kulesiyle bir hisar duruyor. Halk ona Yedikule Zindanları der, ama bu yapı aslında bir zindan olarak değil, bir zafer kapısı olarak doğdu.\n\n'
        'Hikâye Roma\'da başlar. 4. yüzyılın sonunda İmparator I. Theodosius burada bir zafer takı yaptırdı: Altınkapı. Konstantinopolis\'e gelen imparatorlar ve yabancı hükümdarlar şehre bu kapıdan, törenle girerdi. Kapıya uzanan tören yoluna Triumphalis yolu deniyordu. Sonra şehrin büyük surları yapılınca Altınkapı\'nın iki kulesi surun bir parçası oldu.\n\n'
        'İstanbul\'un fethinden sonra Fatih Sultan Mehmed bu köşeye yeni bir rol verdi. 1458 civarında Altınkapı\'nın kulelerine üç yuvarlak kule daha ekletti, aralarını surlarla bağlattı ve neredeyse beşgen bir hisar ortaya çıktı. Yedi kule, yedi isim: Hazine Kulesi, Bayrak Kulesi, Top Kulesi, Kitabeler Kulesi, Cephanelik Kulesi, III. Ahmed Kulesi ve Genç Osman Kulesi. Hisarın ilk görevi devletin hazinesini korumaktı. Kulelerde altın ve gümüş külçeler, sikkeler, belgeler ve silahlar saklanırdı. Avlunun ortasına küçük kubbeli bir mescit yapıldı; bugün de hisarın tam simetri ekseninde durur.\n\n'
        '16. yüzyılda hazine Topkapı Sarayı\'na taşınınca kuleler başka bir işe yaradı: önemli tutsakların zindanı oldular. Savaş ilan edilen devletlerin elçileri genellikle burada tutulurdu. 1768\'de Rus elçisi Obreskov ve bütün elçilik çalışanlarının buraya kapatılması, Osmanlı\'nın Rusya\'ya savaş ilanı anlamına geliyordu. Son Trabzon İmparatoru David Komnenos, sonradan Venedik doçu olacak tüccar Andrea Gritti ve Kartli Kralı I. Simon da Yedikule\'nin tutsakları arasındaydı. Fransız diplomat ve yazar François Pouqueville burada iki yıldan fazla kaldı ve hisarı kitabında uzun uzun anlattı.\n\n'
        'Yedikule\'nin en karanlık günü 1622\'dir. Yeniçeriler genç padişah II. Osman\'ı tahttan indirip buraya getirdiler ve burada öldürdüler. Kulelerden biri bu yüzden onun adını taşır. Anlatılana göre kesilen başlar bu kuledeki Kanlı Kuyu\'ya atılırdı.\n\n'
        'Hisarın sonraki hayatı da şaşırtıcıdır. 19. yüzyılda kuleler bir süre barut deposu oldu; anlatılana göre bir dönem hayvanat bahçesi gibi kullanıldı, avludaki asker evlerinin yerine bir kız okulu yapıldı. Hisar 1895\'te müzeye dönüştürüldü. Nobel ödüllü yazar İvo Andriç\'in "Lanetli Avlu" romanı da neredeyse baştan sona bu zindanda geçer.\n\n'
        'Bugün kulelerin bazılarına çıkabilir, surların üstünden Marmara\'ya ve Altınkapı\'nın önündeki mezarlığa bakabilirsiniz. Altınkapı\'nın iki büyük mermer kulesine dikkatle bakın: bin altı yüz yıl önce imparatorlar bu kapıdan geçiyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Yedikule Zindanları',
        'https://tr.wikipedia.org/wiki/Yedikule_Zindanlar%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Yedikule Fortress',
        'https://en.wikipedia.org/wiki/Yedikule_Fortress',
      ),
    ],
  ),
  'haydarpasa-gari': UzunHikaye(
    metin:
        'Kadıköy\'ün kuzeyinde, denizden kazanılmış bir toprağın üstünde, iki kuleli büyük taş bir bina duruyor. Haydarpaşa Garı onlarca yıl boyunca Anadolu\'ya giden yolun ilk kapısıydı. Vapurla gelen yolcu iskeleye iner, birkaç adım atar ve Ankara\'ya, Kars\'a, hatta Bağdat\'a gidecek trene binerdi.\n\n'
        'İlk gar binası 1872\'de açıldı ve Gebze\'ye kadar uzanan hattın başıydı. Ama demiryolu büyüdükçe bina yetmedi. Haydarpaşa, Bağdat ve Hicaz demiryollarının başlangıç noktası seçilince yeni ve büyük bir gar gerekti. Alman mimarlar neoklasik bir bina tasarladı; kaynaklar mimarlardan birini Helmuth Cuno diye anar, ötekinin adını Otto Ritter ya da Otto von Kühlmann olarak farklı verir. Yapım 1906\'da başladı.\n\n'
        'Bu binanın temelinde bir sır saklı. Gar, denizden kazanılmış yumuşak bir zemine oturuyor. Bu yüzden her biri 21 metre uzunluğunda 1.100 ahşap kazık buharlı şahmerdanlarla toprağa çakıldı ve bina bu kazıkların üstüne kuruldu. Cephedeki taş süslemeleri Alman ve İtalyan taş ustaları işledi; Türk ustalar da onlarla birlikte çalıştı. Gar 1908\'de hizmete girdi, resmî açılışı ise 4 Kasım 1909\'da, Sultan V. Mehmed\'in doğum gününde yapıldı. Yapım sürerken Alman mühendis ve ustalar yakındaki Yeldeğirmeni\'nde kendi okulu olan küçük bir Alman mahallesi kurmuştu.\n\n'
        'Garın tarihi her zaman parlak değil. 25 Nisan 1915\'te, bir gün önce İstanbul\'da tutuklanan Ermeni aydınlar ve toplum önderleri bu gardan trenlerle Anadolu\'ya sürgün edildi. 1917\'de gar deposundaki cephanede çıkan sabotaj yangını binanın büyük bölümünü yaktı ve bina onarılarak bugünkü hâlini aldı. 1979\'da Boğaz\'da yanan Independenta tankerinin patlaması garın kurşunlu vitraylarını kırdı. 2010\'da çatıda çıkan bir yangın çatıyı çökertti.\n\n'
        'Cumhuriyet döneminde buradan efsane trenler kalktı. 1927\'de yataklı Anadolu Ekspresi Ankara\'ya gitmeye başladı. 1938\'de Doğu Ekspresi Kars\'a, 1940\'ta Toros Ekspresi Bağdat\'a sefer yapıyordu. Garın önündeki çinili vapur iskelesini de mimar Vedat Tek tasarladı.\n\n'
        'Trenler 2013\'te Marmaray çalışmaları için durdu. Restorasyon sırasında peronların altında antik Kalkedon kentinden kalıntılar çıktı ve bunların yerinde sergilenmesine karar verildi. Garın yeniden trenlere açılması planlanıyor. İskelenin önünden gara bakın: iki kulenin arasındaki o büyük cephe, yüzyıllık bir yolculuğun başlangıç çizgisi.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Haydarpaşa Garı',
        'https://tr.wikipedia.org/wiki/Haydarpa%C5%9Fa_Gar%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Haydarpaşa railway station',
        'https://en.wikipedia.org/wiki/Haydarpa%C5%9Fa_railway_station',
      ),
    ],
  ),
  'sureyya-operasi': UzunHikaye(
    metin:
        'Kadıköy\'de Bahariye Caddesi\'nde yürürken cephesindeki kabartmalarla diğer binalardan ayrılan bir yapı görürsünüz. Süreyya Operası, adında "opera" olmasına rağmen, seksen yıl boyunca neredeyse hiç opera görmedi.\n\n'
        'Hikâye bir kırgınlıkla başlar. 1922\'de, İstanbul işgal altındayken, Darüşşafaka Derneği Kadıköy\'de parasızlık yüzünden kapanmak üzere olan okullar yararına büyük bir gösteri düzenlemek istedi. Ama Apollon Tiyatrosu\'nun sahibi bu izni vermedi. İstanbul mebusu Süreyya Paşa, yani sonradan soyadı İlmen olacak Süreyya Bey, bunun üzerine Kadıköylülere modern bir tiyatro yaptırmaya karar verdi.\n\n'
        'Süreyya Paşa Avrupa gezilerinde gördüğü tiyatrolardan çok etkilenmişti. Binanın giriş ve fuayesi Paris\'teki Champs-Élysées Tiyatrosu\'ndan, salonu ise klasik Alman tiyatrolarından esinlendi. Mimar Kegham Kavafyan\'dı. Tavan fresklerini ressam Naci Kalmukoğlu yaptı, cephedeki ve salondaki heykeller İhsan Özsoy\'un elinden çıktı. Bina 6 Mart 1927\'de büyük bir törenle açıldı.\n\n'
        'Ama bir sorun vardı: sahne bölümü tamamlanamamış, sanatçı odaları yapılmamıştı. Bu yüzden operet hiç sahnelenemedi. Bina bir süre haftada birkaç gün tiyatro oyunlarına ev sahipliği yaptı, 1930\'da ses sistemi kuruldu ve Süreyya Sineması oldu. Sinemanın ilk müdürü, şair Nazım Hikmet\'in babası Hikmet Nazım Bey\'di. Burada gösterilen ilk sesli film "Broadway Melodisi"ydi. Üst kattaki balo salonu da uzun yıllar düğün ve nişanlara ev sahipliği yaptı.\n\n'
        'Süreyya İlmen 1950\'de binanın gelirini, kendisinin ve eşinin ölümünden sonra kullanılmak ve binanın kültüre ayrılması şartıyla Darüşşafaka\'ya bağışladı. Yıllar geçti, sinema seyirci kaybetti. 2005\'te Kadıköy Belediyesi binayı kiraladı ve Süreyya Paşa\'nın asıl hayalini gerçekleştirmek için işe koyuldu. Tavandaki freskler ve cephedeki heykeller onarıldı; kulis ve teknik odalar zeminin altına yerleştirildi ki tarihî iç mekân bozulmasın.\n\n'
        'Bina 2007\'nin sonunda opera binası olarak yeniden açıldı; açılışta Ahmed Adnan Saygun\'un Yunus Emre Oratoryosu seslendirildi. Atatürk Kültür Merkezi kapalıyken bir süre İstanbul\'un tek opera binası oldu. İçeri girerseniz başınızı kaldırıp tavana bakın: seksen yıl bekleyen bir hayal orada boyanmış.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Süreyya Operası',
        'https://tr.wikipedia.org/wiki/S%C3%BCreyya_Operas%C4%B1',
      ),
      HikayeKaynagi(
        'Wikipedia: Süreyya Opera House',
        'https://en.wikipedia.org/wiki/S%C3%BCreyya_Opera_House',
      ),
    ],
  ),
  'florya-ataturk-deniz-kosku': UzunHikaye(
    metin:
        'Florya kıyısında, karadan 70 metre açıkta, denizin üstünde duran tek katlı beyaz bir köşk var. Ona ahşap bir iskeleden yürüyerek ulaşılır. Florya Atatürk Deniz Köşkü, Atatürk\'ün son yazlarını geçirdiği yer.\n\n'
        'Atatürk Florya kıyılarını çok severdi; zaman zaman buraya gelir, denize girerdi. Bunun üzerine İstanbul Belediyesi 1935\'te mimar Seyfi Arkan\'a bir köşk tasarlattı. Köşk aynı yıl, 14 Ağustos\'ta tamamlanıp Atatürk\'e armağan edildi. Deniz tabanına çakılan çelik kazıkların üstüne kurulan L biçimli yapıda bir kabul salonu, kütüphane, yatak odaları ve banyo vardı. Köşk, erken Cumhuriyet mimarisinin simge eserlerinden biri sayılır.\n\n'
        'Atatürk, Dolmabahçe Sarayı\'nda kaldığı dönemlerde motorla köşke gelir, burada halkla birlikte denize girerdi. Köşkü üç yıl boyunca yazlık çalışma yeri olarak kullandı. 1936\'da 6 Haziran\'dan 28 Temmuz\'a kadar burada kaldı. Son ziyareti 28 Mayıs 1938\'deydi, ölümünden altı ay kadar önce.\n\n'
        'Köşk ünlü konuklar da ağırladı. Köşkte ağırlananlar arasında İngiltere Kralı VIII. Edward ve Wallis Simpson da vardı. Atatürk\'ün köşke bahçe olsun diye yakındaki metruk Ayastefanos Manastırı\'nın yıkıntılarının bulunduğu çayırda bir koru oluşturttuğu anlatılır; o koru bugün Florya Atatürk Kent Ormanı olarak halka açık.\n\n'
        'Atatürk\'ten sonra İsmet İnönü, Celal Bayar, Cemal Gürsel, Cevdet Sunay, Fahri Korutürk ve Kenan Evren de köşkü yazlık olarak kullandı. Zamanla çevre kalabalıklaşıp deniz kirlenince köşk az kullanılır oldu. 1988\'de TBMM Millî Saraylar\'a devredildi, onarıldı ve müze oldu.\n\n'
        'Bugün içeride Atatürk\'ün eşyalarını, sofra takımlarını, mayosunu ve köşkte çekilmiş fotoğraflarını görebilirsiniz. İskelenin üstünde durup kıyıya dönün: Atatürk\'ün halkla birlikte denize girdiği kumsal tam karşınızda.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Florya Atatürk Deniz Köşkü',
        'https://tr.wikipedia.org/wiki/Florya_Atat%C3%BCrk_Deniz_K%C3%B6%C5%9Fk%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Florya Atatürk Marine Mansion',
        'https://en.wikipedia.org/wiki/Florya_Atat%C3%BCrk_Marine_Mansion',
      ),
    ],
  ),
  'bathonea': UzunHikaye(
    metin:
        'Küçükçekmece Gölü\'nün kuzeybatı kıyısında, Avcılar\'da, toprağın altından yavaş yavaş bir yerleşim çıkıyor. Kazıcılar ona Bathonea diyor, ama bu adın kendisi de bir bilmece.\n\n'
        'Kalıntılar aslında hep görünür durumdaydı. 1930\'larda İsviçreli arkeolog Ernest Mamboury burayı inceledi ve antik kaynaklara dayanarak burasının Rhegion kasabası olduğunu düşündü. 2007\'de yüzey araştırması başladı, 2009\'da kazılar Kocaeli Üniversitesi\'nden Prof. Dr. Şengül Aydıngün başkanlığında sürdü ve yerleşim için yeni bir kimlik önerildi.\n\n'
        '"Bathonea" adı geçici bir isimdir. Antik çağın hiçbir kaynağı bu yerden bu adla söz etmez. Ad iki ipucundan türetildi: Plinius "Doğa Tarihi" adlı eserinde göle dökülen bir nehri "Bathynias" diye anar; keşiş Theophanes de bölgeyi "Bathyasos" olarak adlandırır. Bazı araştırmacılar burayı kayıp bir kentten çok, Byzantion\'a bağlı küçük bir yerel topluluk olarak görür ve "kayıp kent" tanıtımını abartılı bulur. Kısacası burada bir bilim tartışması da sürüyor.\n\n'
        'Ama bulunanlar gerçekten ilginç. Jeofizik araştırmalarda Büyük ve Küçük Liman denen iki antik liman ile göl içinde kalmış bir antik deniz fenerinin izleri bulundu. Türkiye\'de Patara\'dan sonra kayda geçen ikinci antik deniz feneri buydu. 2009\'da bazı yabancı yayınlar kazıyı yılın en önemli arkeolojik keşifleri listesine aldı.\n\n'
        'Sonraki kazılarda 100\'e 20 metre boyutunda, 7.000 metreküp su alan dev bir açık sarnıç ortaya çıktı; kazıcılar onu Büyük Konstantin dönemine tarihliyor. Bir kale kalıntısı, tabanı mozaiklerle kaplı büyük bir yapı topluluğu, yer altı su kanalları ve antik yollar da bulundu. 2011\'e kadar yaklaşık 70 mezar açıldı. Mezarlardaki iskeletler bu insanların hayatını anlatıyor: erkekler ortalama 1,65, kadınlar 1,50-1,55 boyundaydı; çoğu artrit ve raşitizm gibi hastalıklar çekmiş, ağır işlerde çalışmıştı. Bir kafatasında yapılan ameliyattan sonra hastanın uzun süre yaşadığı anlaşılıyor.\n\n'
        'Burada dururken göle bakın. Bugün sakin bir göl olan bu su, bir zamanlar denize açılan limanlara ve geceleri yanan bir fenere ev sahipliği yapıyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Bathonea',
        'https://tr.wikipedia.org/wiki/Bathonea',
      ),
      HikayeKaynagi(
        'Wikipedia: Bathonea',
        'https://en.wikipedia.org/wiki/Bathonea',
      ),
    ],
  ),
  'buyukcekmece-koprusu': UzunHikaye(
    metin:
        'Büyükçekmece Gölü\'nün denize kavuştuğu yerde, 28 kemeriyle suyun üstünde uzanan taş bir köprü var. Anlatılana göre Mimar Sinan bu köprü için "eserlerimin içinde şaheserimdir" demiş.\n\n'
        'Köprünün hikâyesi bir sefer hazırlığıyla başlar. Kanuni Sultan Süleyman, son seferi olan Zigetvar Seferi\'ne çıkarken ordusu bu noktada gölü denizle birleştiren ağızdan sallarla karşıya geçmekte çok zorlandı. Bunun üzerine padişah buraya bir köprü yapılmasını emretti. Yapım 1566\'da başladı. Ama Kanuni Zigetvar Kuşatması sırasında öldü ve köprü, oğlu II. Selim zamanında, 1567\'de tamamlandı.\n\n'
        'Köprünün yapımı bir mühendislik mücadelesiydi. Anlatılana göre gölün suları büyük tulumbalarla boşaltıldı ve köprüde 40.000 metreküp taş kullanıldı. Köprü gölün ağzındaki üç küçük adacığa basarak dört bölüme ayrılıyor. Uzunluğu 636 metre, genişliği 7 metreyi biraz geçiyor.\n\n'
        'Köprünün ortasındaki beyaz mermer kitabeyi devrin ünlü hattatı Karahisarî Hasan Çelebi yazdı. Kitabe Sultan Selim adına, ama bir tarih düşürme beytiyle köprünün babasının işini tamamladığını da söyler: "Eyledi kâmil Süleyman köprüsün Sultan Selim." Yani Süleyman\'ın köprüsünü Selim tamamladı.\n\n'
        'Köprünün başında, aynı yıllarda yapılmış bir küçük topluluk var: Kanuni\'nin yaptırdığı üç yüzlü çeşme, Sokullu Mehmed Paşa\'nın camisi ve yolcuların konakladığı Kurşunlu Han. Bu üçü birlikte, İstanbul\'dan Rumeli\'ye giden büyük yolun ilk konak yerlerinden birini oluşturuyordu.\n\n'
        'Köprünün başına gelen en ilginç olaylardan biri 1915\'tedir. Çanakkale Savaşı sürerken Marmara\'ya giren İngiliz denizaltısı E2, Osmanlı\'nın ikmal yolunu kesmek için köprüyü havaya uçurmak üzere karaya adam çıkardı. Ama İngiliz askerleri Osmanlı devriyelerine yakalandı ve köprü kurtuldu.\n\n'
        'Bugün araçlar denize yakın taraftaki modern köprüden geçiyor; tarihî köprü 1986-1989 onarımından beri yayalara kaldı. Kemerlerin üstünden yürürken bir yanınızda göl, bir yanınızda deniz olacak. Ortadaki kitabeyi bulmaya çalışın.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Kanunî Sultan Süleyman Köprüsü',
        'https://tr.wikipedia.org/wiki/Kanun%C3%AE_Sultan_S%C3%BCleyman_K%C3%B6pr%C3%BCs%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Kanuni Sultan Suleiman bridge (Istanbul)',
        'https://en.wikipedia.org/wiki/Kanuni_Sultan_Suleiman_bridge_%28Istanbul%29',
      ),
    ],
  ),
  'kucukcekmece-koprusu': UzunHikaye(
    metin:
        'Küçükçekmece Gölü\'nün Marmara\'ya döküldüğü yerde, balıkçı teknelerinin bağlı olduğu sakin bir dere ağzının üstünde taş bir köprü var. Büyükçekmece\'deki kardeşine göre küçük olduğu için eski kaynaklarda ona "Ponte Piccolo", yani Küçük Köprü dendiği anlatılır.\n\n'
        'Bu nokta çok eskiden beri bir geçit. İstanbul\'dan batıya giden yol burada gölün ağzını aşmak zorundaydı. Kaynaklara göre Bizans İmparatoru I. Justinianus 558\'de burada taş bir köprü yaptırdı. 9. yüzyılda İmparator I. Basileios aynı yere yeni bir kâgir köprü kurdurdu. Fatih Sultan Mehmed de İstanbul\'un fethi sırasında bu köprünün stratejik önemini bildiği için onu onarttı.\n\n'
        'Bugün gördüğümüz köprü Osmanlı döneminden. Kaynakların çoğu onu Kanuni döneminde Mimar Sinan\'a bağlar ve 1560\'ta tamamlandığını söyler. Türkçe kaynaklardan biri ise yapıma Kanuni zamanında başlandığını, II. Selim zamanında bitirildiğini ve mimarının belki Acem Ali olduğunu yazar. Yani köprünün kimin elinden çıktığı tam olarak kesin değil.\n\n'
        'Köprü asimetrik bir yapı. Ortasında küçük bir adacığa basıyor; bu adacık bugün park olarak kullanılıyor. En büyük kemeri kuzey ucunda. Köprü yaklaşık 227 metre uzunluğunda.\n\n'
        'Köprünün en sevimli hikâyesi 2008\'de bitirilen onarımdan gelir. Herkes köprünün 12 gözlü olduğunu biliyordu. Onarımda toprağın ve dolgunun altından bir kemer daha çıktı: köprü aslında 13 gözlüydü. Köprü 1735 ve 1861\'de de onarılmış, İkinci Dünya Savaşı yıllarında genişletilip eğimi düzleştirilmişti; bu yüzden özgün biçiminden bir şeyler kaybetti.\n\n'
        'Köprünün kuzey başında tarihî bir çeşme ve eski karakol binası, güney ucunda ise balıkçılar çarşısı var. Köprünün üstünde durup dere ağzına bakın: Bizans imparatorlarından bu yana yolcular aynı suyun üstünden geçti.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Küçükçekmece Köprüsü',
        'https://tr.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCk%C3%A7ekmece_K%C3%B6pr%C3%BCs%C3%BC',
      ),
      HikayeKaynagi(
        'Wikipedia: Küçükçekmece Bridge',
        'https://en.wikipedia.org/wiki/K%C3%BC%C3%A7%C3%BCk%C3%A7ekmece_Bridge',
      ),
    ],
  ),
  'silivri-kalepark': UzunHikaye(
    metin:
        'Silivri\'de denizin üstünde 47 metre yükselen bir yarın tepesinde eski bir kale duruyor. Bugün içinde bir park, bir kafe ve taş eserlerle dolu bir açık hava müzesi var.\n\n'
        'Kale 3. yüzyıla tarihleniyor, ama bugün ayakta kalan kalıntıların çoğu 9. ve 12. yüzyıllardan, yani Bizans döneminden. Kentin en yüksek yerine kurulan kale, denize bakan bu yarın üstünde yüzyıllar boyunca nöbet tuttu.\n\n'
        'Yıllarca bakımsız kalan kale, Silivri Belediyesi\'nin restorasyonundan sonra 30 Ağustos 2020\'de Kalepark olarak açıldı. Parkın en ilginç bölümü açık hava müzesi. Burada Silivri\'de ve çevresinde bulunmuş, Roma, Bizans ve Osmanlı dönemlerinden yaklaşık 150 taş eser sergileniyor. Üç ayrı çağın taşları, aynı bahçede yan yana duruyor.\n\n'
        'Taşların arasında dolaşırken üzerlerindeki yazılara ve kabartmalara yakından bakın. Her biri, bu kıyıda yaşamış insanlardan ya da yıkılıp gitmiş yapılardan kalan küçük bir parça.\n\n'
        'Sonra parkın deniz tarafına yürüyün. Yarın kenarından Marmara\'ya baktığınızda, Bizans nöbetçilerinin bin yıl önce gördüğü manzaranın neredeyse aynısını göreceksiniz.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Silivri Kalepark',
        'https://tr.wikipedia.org/wiki/Silivri_Kalepark',
      ),
      HikayeKaynagi(
        'Wikipedia: Silivri Kalepark',
        'https://en.wikipedia.org/wiki/Silivri_Kalepark',
      ),
    ],
  ),
  'osman-aga-camii-kadikoy': UzunHikaye(
    metin:
        'Kadıköy çarşısının kalabalığının ortasında, bahçesinde ulu bir çınarın gölgelediği bir cami var. Osmanağa Camii, Kadıköy\'ün en eski ibadet yerlerinden birinin yerinde duruyor.\n\n'
        'Burada önce Kadı Mehmed Efendi Mescidi vardı. Mescit harap olunca, Sultan I. Ahmed\'in Bâbüssaâde ağası Osman Ağa 1612\'de yerine bir cami yaptırdı. Bâbüssaâde, Topkapı Sarayı\'nın iç avluya açılan kapısının adıdır; bu kapının ağası sarayın önde gelen görevlilerindendi.\n\n'
        'Cami zamanla eskidi ve 1811\'de Sultan II. Mahmud onu yeniletti. Ama 1878\'de Kadıköy\'de çıkan büyük yangın camiyi de yaktı. Bugünkü cami aynı yıl yeniden yapıldı. Yani gördüğünüz bina 19. yüzyıldan, ama adı ve yeri 17. yüzyılın başına uzanıyor.\n\n'
        'Caminin bahçesine girince o büyük çınar ağacına bakın. Ağacı 1880\'de, yangından iki yıl sonra, caminin imamı Mehmed Âsım Efendi dikti. Yani çınar, yeniden doğan caminin neredeyse yaşıtı. Kadıköy\'ün kalabalık çarşısı etrafında akarken bu ağacın altı, şehrin ortasında küçük bir sessizlik adası.',
    kaynaklar: [
      HikayeKaynagi(
        'Vikipedi: Osmanağa Camii',
        'https://tr.wikipedia.org/wiki/Osmana%C4%9Fa_Camii',
      ),
    ],
  ),
  'silivri-piri-mehmed-pasa-camii': UzunHikaye(
    metin:
        'Silivri\'nin ortasında, avlunun ortasındaki bir setin üstünde, beş kubbeli son cemaat yeriyle zarif bir cami duruyor. Piri Mehmed Paşa Camii, Mimar Sinan başmimar olmadan önceki yıllardan kalma bir cami.\n\n'
        'Camiyi yaptıran Piri Mehmed Paşa, Yavuz Sultan Selim ve Kanuni dönemlerinde, 1518-1523 arasında sadrazamlık yaptı. Silivri\'de büyük bir külliye kurdu. 1521 tarihli vakfiyesine göre külliyede cami, medrese, misafirhane, imaret, yemekhane, sıbyan mektebi, mutfak, kiler, fırın ve bir han vardı. Misafirhanede yolcular üç güne kadar ağırlanırdı. Paşa ayrıca kasabada on dükkân, tarlalar ve bir değirmen vakfederek bu hizmetlerin masrafını karşıladı. Medresede talebe sayısının ondan fazla olmaması şart koşulmuştu.\n\n'
        'Caminin kapısındaki kitabe, yapımını 1530-31 yılına tarihler. Mimarı kesin bilinmiyor. O yıllarda saray başmimarı Acem Ali\'ydi; adının bir anlamı da "esir"dir, çünkü kendisi tutsak olarak gelmiş bir İranlıydı.\n\n'
        'Caminin orta mekânı 11,90 metre çapında bir kubbeyle örtülü. Kubbenin tam ortasında Âyetü\'l-Kürsî yazılı. İki yanda küçük kubbeli birer oda var; bu plana "zaviyeli" ya da "tabhaneli" plan denir. Minarenin kaidesi ilk yapıdan; üst kısmı 1765-66\'da vakfın mütevellisi Sâdeddin Bey tarafından yenilendi.\n\n'
        'Caminin kıble tarafında duvarla çevrili küçük bir hazire var. Kuzey köşesinde Piri Mehmed Paşa\'nın sandukası, yanında da oğlu Muhyiddin Mehmed Râşid Efendi\'nin sandukası bulunuyor. Sadrazam, kendi kurduğu külliyenin yanında yatıyor.\n\n'
        'Külliyenin pek çok yapısı bugün yok, ama cami, avlunun doğusunda uzanan uzun han yapısı ve iki katlı taş sıbyan mektebi ayakta. Cami 2013\'te başlayan onarımdan sonra 3 Haziran 2016\'da yeniden ibadete açıldı. Avlunun ortasındaki şadırvana gidin ve oradan camiye bakın: beş kubbeli son cemaat yerinin mukarnaslı başlıklı dört sütunu sizi karşılayacak.',
    kaynaklar: [
      HikayeKaynagi(
        'TDV İslâm Ansiklopedisi: Pîrî Mehmed Paşa Külliyesi',
        'https://islamansiklopedisi.org.tr/piri-mehmed-pasa-kulliyesi',
      ),
      HikayeKaynagi(
        'Wikipedia: Piri Mehmed Pasha Mosque',
        'https://en.wikipedia.org/wiki/Piri_Mehmed_Pasha_Mosque',
      ),
    ],
  ),
  'buyukcekmece-sokullu-camii': UzunHikaye(
    metin:
        'Büyükçekmece Köprüsü\'nün doğu ucunda, bir duvarın ve bir kapının yanında tek başına yükselen ince bir minare göreceksiniz. Yanından geçenlerin çoğu fark etmez, ama bu minare Türkiye\'de eşi olmayan bir eser.\n\n'
        'Bu küçük camiyi sadrazam Sokullu Mehmed Paşa, Mimar Sinan\'a yaptırdı ve cami 1567\'de, köprüyle aynı yıl tamamlandı. Sinan\'ın İstanbul\'da Sokullu adına yaptığı üç camiden biri. Köprübaşında olduğu için Köprübaşı Camii diye de anılır. O yıllarda burası kır ortasında, İstanbul\'dan Rumeli\'ye giden yol üstünde bir konak yeriydi.\n\n'
        'Minarenin özelliği şu: tek bir taştan oyulmuş. Gövdesi parça parça taşların üst üste örülmesiyle değil, tek parça bir taşın oyulmasıyla yapılmış. Kaynaklar bu tasarımın Türkiye\'de tek olduğunu, benzerinin yalnızca Mısır\'da bulunduğunu yazar.\n\n'
        'Bugün camiden geriye pek bir şey kalmadı. Ayakta olan yalnızca minare, bir kapı ve alçak bir duvar. Ama bu harabe, köprü, Kurşunlu Han ve Kanuni\'nin üç yüzlü çeşmesiyle birlikte Sinan\'ın bu köprübaşına kurduğu küçük yolcu durağının bir parçası.\n\n'
        'Minarenin dibine gidip başınızı kaldırın. Dört yüzyıldır ayakta duran bu ince taşın tek parçadan oyulduğunu düşünün.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Sokollu Mehmed Pasha Mosque, Büyükçekmece',
        'https://en.wikipedia.org/wiki/Sokollu_Mehmed_Pasha_Mosque%2C_B%C3%BCy%C3%BCk%C3%A7ekmece',
      ),
      HikayeKaynagi(
        'Kültür Envanteri: Sokullu Mehmet Paşa Camii',
        'https://kulturenvanteri.com/en/yer/sokullu-mehmet-pasa-mescidi/',
      ),
    ],
  ),
  'buyukcekmece-kervansarayi': UzunHikaye(
    metin:
        'Büyükçekmece Köprüsü\'nün yakınında, uzun ve alçak, kırma çatılı taş bir yapı var. Kurşunlu Han diye bilinen bu kervansaray, İstanbul\'dan Rumeli\'ye giden büyük kervan ve ordu yolunun konak yerlerinden biriydi.\n\n'
        'Bu noktada daha eski bir kervansaray da vardı. Bizanslı tarihçi Kritovulos, Fatih Sultan Mehmed\'in burada bir kervansaray yaptırdığını yazar; ama ondan bugün iz kalmadı. Bugünkü yapının kim tarafından ve tam olarak ne zaman yapıldığı kesin değil. Ancak adı Mimar Sinan\'ın eser listelerinde geçtiği için, 16. yüzyılda, büyük olasılıkla Kanuni döneminde Sinan tarafından yapıldığı kabul ediliyor. Köprünün, köprübaşındaki çeşmenin ve Sokullu\'nun minareli mescidinin aynı yıllarda yapılması da bunu destekliyor.\n\n'
        'Adını çatısından alır: çatı başlangıçta kurşun levhalarla kaplıydı. Bugün alaturka kiremit örtülü. Yapı 41\'e 18,5 metre ölçüsünde, aralarına tuğla hatıllar konmuş kesme taştan. Tek kapısı kuzeyde. İç mekân yalnız güney cephesindeki pencerelerden ışık alıyor.\n\n'
        'İçeriyi bir an gözünüzün önüne getirin. Ortada sıralanan on destek, mekânı ikiye bölüyor ve ahşap çatıyı taşıyor. İki yan duvar boyunca on birer ocak ve aralarında dolap nişleri var. Duvar diplerinde yüksek sekiler uzanıyor; yolcular yataklarını bu sekilere serer, ocakların başında ısınırdı. Kapının iki yanındaki iki odanın hancıya mı yoksa ordunun ileri gelenlerine, yani "paşa odalarına" mı ait olduğu bilinmiyor.\n\n'
        'Gezgin Evliya Çelebi de bu handa konakladı. Mart 1659\'da Melek Ahmed Paşa ile Bosna\'ya giderken burada geceledikleri ve "tatsız bir olay" yaşadıkları kayıtlarda geçer.\n\n'
        'Kervansarayın sonraki hayatı daha az görkemli. İkinci Dünya Savaşı\'nda askerî depo ve konaklama yeri oldu, sonra bir kişi tarafından samanlığa çevrildi. Vakıflar 1965-66\'da onu onardı. Yapının uzun duvarı boyunca yürüyün ve pencereleri sayın: alt sırada sekiz mazgal, üst sırada sekiz pencere, yuvarlak ve sivri kemerler sırayla diziliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'TDV İslâm Ansiklopedisi: Büyükçekmece Kervansarayı',
        'https://islamansiklopedisi.org.tr/buyukcekmece-kervansarayi',
      ),
    ],
  ),
  'baris-manco-evi': UzunHikaye(
    metin:
        'Moda\'da Yusuf Kâmil Paşa Sokağı\'nda, kapısında Barış Manço\'nun heykeli sizi karşılayan tuğla bir köşk var. Kapının yanındaki mermer pervazlarda, hayranlarının onun ölümünden sonra yazdığı sözler hâlâ duruyor.\n\n'
        'Evin hikâyesi Barış Manço\'dan çok önce başlar. Köşk 1895-1900 arasında İngiliz tüccar Dawson için Viktorya üslubunda yapıldı. Dawson oğlu için hemen yanına aynısını yaptırdı; ikiz evlerden biri 1967\'de yıkıldı ve yerine apartman dikildi. Dawson 1930\'larda evi bir Alman aileye satıp İngiltere\'ye döndü. 1965\'te İngiliz James Whittall evi aldı ve köşk uzun yıllar Whittall Köşkü diye bilindi.\n\n'
        'Barış Manço evi 1984\'te Whittall ailesinin son üyelerinden satın aldı ve özgün hâline uygun olarak onardı. Ölümüne kadar burada yaşadı ve eserlerini burada üretti. 31 Ocak 1999 gecesi uykusunda, bu evde hayata veda etti. Kadıköy Belediyesi ve Manço ailesi, eşi Lale Manço ile oğulları Doğukan ve Batıkan, birlikte çalışarak evi müzeye dönüştürdü.\n\n'
        'Bahçede Barış Manço\'nun dünyasından tanıdık şeyler göreceksiniz: şarkı sözlerinden esinlenen domates, biber ve patlıcan heykelleri ve "Adam Olacak Çocuk Heykeli". Arabası da bahçede duruyor.\n\n'
        'İçeride, beste yaptığı piyanosu, yüzükleri, sahne kıyafetleri ve kimonoları sergileniyor. Kimonolar, onun Japonya ile Türkiye arasında kurduğu kültür köprüsünü hatırlatıyor. Merdivenlere dikkat edin: yukarıdan bakınca piyano tuşlarına benziyorlar; basamakları çıkarken piyano çalıyormuş gibi olursunuz. İkinci kat çocuklara ayrılmış; burada resimleri, diploması ve "Adam Olacak Çocuk" programının oynadığı bir oda var. Yaz bahçesindeki kafede masalar plak, sandalyeler nota biçiminde.\n\n'
        '"Anadolu rock\'ının babası" diye anılan Barış Manço, dünyayı dolaşıp çocuklara anlattığı programıyla da kuşaklar boyu hatırlandı. Bu evin her köşesi, onun hem rock yıldızı hem de çocukların sevgilisi olan iki yüzünü bir arada gösteriyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Visit Istanbul: Barış Manço Müzesi',
        'https://visit.istanbul/baris-manco-museum',
      ),
      HikayeKaynagi(
        'Atlas Obscura: Barış Manço House and Museum',
        'https://atlasobscura.com/places/baris-manco-house-and-museum',
      ),
    ],
  ),
  'fenerbahce-feneri': UzunHikaye(
    metin:
        'Kadıköy\'ün Marmara\'ya uzanan ucunda, Fenerbahçe Burnu\'nda, beyaz bir fener kulesi duruyor. Semte ve dünyaca tanınan spor kulübüne adını veren fener bu.\n\n'
        '"Fenerbahçe" adı tam olarak buradan gelir: fener ve bahçe. Burnun eski adı Kalamış Burnu\'ydu. Bu kayalık burun, gemiciler için tehlikeli bir yerdi; tarihî belgeler burnun konumunun sık sık deniz kazalarına yol açtığını yazar. 1562\'de Kanuni Sultan Süleyman, o zamanki adıyla Kalamış Burnu\'ndaki kayalıklara bir ışık konmasını emreden bir ferman çıkardı.\n\n'
        'Bugünkü fener kulesinin yapım tarihi kaynaklarda farklı veriliyor. Kültür Envanteri fenerin 1837-1838\'den beri ışık verdiğini yazar; bazı kaynaklar ise yapımını 1856 ya da 1857 olarak verir. Kulenin üzerinde tarih yazan bir kitabe de yok. Kesin olan şu: Fener yaklaşık 20 metre yüksekliğinde ve ışığı denizde yaklaşık 15 deniz mili, yani 28 kilometre uzağa ulaşıyor.\n\n'
        'Fener başlangıçta gazyağıyla yanıyordu. Sonra karbür gazıyla çalışan bir düzene geçildi, bugün ise elektrikle çalışıyor. Her 12 saniyede iki kez parlıyor; sisli havalarda dakikada bir sis düdüğü çalıyor. Fener hâlâ Kıyı Emniyeti tarafından işletiliyor ve gemilere yol göstermeye devam ediyor. Fener ve bekçi evi koruma altında; çevresi halka açık, ama kuleye çıkılamıyor.\n\n'
        'Burnun ucuna yürüyün. Önünüzde Adalar ve açık Marmara uzanıyor. Akşam olunca fenerin iki kısa parıltısını sayın: bu ışık, kayalıklara çarpmaması için yüzyıllardır gemilere "buradayım" diyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Fenerbahçe Lighthouse',
        'https://en.wikipedia.org/wiki/Fenerbah%C3%A7e_Lighthouse',
      ),
    ],
  ),
  'gulhane-parki': UzunHikaye(
    metin:
        'Topkapı Sarayı\'nın surlarının dibinde, ulu ağaçların gölgelediği yeşil bir park uzanıyor. Gülhane Parkı, bir zamanlar padişahların dış bahçesiydi; bugün İstanbul\'un en eski halk parklarından biri.\n\n'
        'Bu yeşil alan yüzyıllar boyunca Topkapı Sarayı\'nın dış bahçesinin bir parçasıydı; çoğunlukla bir koruluktu. Halk buraya giremezdi. 1912\'de belediye bahçenin bir bölümünü park olarak düzenledi ve halka açtı. Parkın içinde zamanla kahvehaneler, oyun alanları ve küçük bir hayvanat bahçesi kuruldu. 1918\'de, Birinci Dünya Savaşı sırasında İstanbul bombalanırken parka da İngiliz bombaları düştü.\n\n'
        'Parkın adı Osmanlı tarihinin önemli bir gününe bağlı. 1839\'da sarayın Gülhane, yani Gül Evi denen bölümünde, Sadrazam Mustafa Reşid Paşa bir ferman okudu. Gülhane Hatt-ı Hümayunu ya da Tanzimat Fermanı denen bu belge, Osmanlı\'da reformlar dönemini başlattı. Fermanın getirdiği yeniliklerden biri, bütün Osmanlı vatandaşlarının dinleri ne olursa olsun kanun önünde eşit olmasıydı.\n\n'
        'Parkta dolaşırken iki yapıya dikkat edin. Batı kenarındaki eski saray ahırlarında, 2008\'de açılan İslam Bilim ve Teknoloji Tarihi Müzesi var; 8. ile 16. yüzyıllar arasındaki 140 icadın kopyası sergileniyor. Tramvay yoluna bakan dış surun üstünde ise Alay Köşkü duruyor; adı "tören köşkü" anlamına geliyor ve köşk bugün Ahmet Hamdi Tanpınar Edebiyat Müze Kütüphanesi.\n\n'
        'Son büyük düzenlemede hayvanat bahçesi ve lunapark kaldırıldı, parka 1950\'lerdeki doğal görünümü geri verildi. Bazı ağaçları 1800\'lerden kalma. Park yaklaşık 9,7 hektarlık bir alanı kaplıyor ve yılda 33 ton oksijen üretiyor. Ağaçların altında bir bankta oturun: başınızın üstündeki dallardan bazıları, Tanzimat Fermanı\'nın okunduğu yıllarda filiz veriyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Gülhane Park',
        'https://en.wikipedia.org/wiki/G%C3%BClhane_Park',
      ),
    ],
  ),
  'pierre-loti-tepesi': UzunHikaye(
    metin:
        'Eyüp\'te, mezarlıkların arasından tırmanan yolun sonunda, Haliç\'e tepeden bakan bir kahvehane var. Bu tepeye adını bir Fransız yazar verdi: Pierre Loti.\n\n'
        'Tepe yaklaşık 70 metre yüksekliğinde ve Osmanlı döneminde sevilen bir mesire yeriydi. 17. yüzyılın büyük gezgini Evliya Çelebi bu tepeyi ve çevresini "İdris Köşkü Mesiresi" diye anar. 19. yüzyılda tepede Rabia Kadın Kahvesi adlı bir kahvehane çalışıyordu.\n\n'
        'Pierre Loti, 1850-1923 yılları arasında yaşamış bir Fransız romancıydı ve hayatının bir bölümünü İstanbul\'da geçirdi. 1876\'da İstanbul\'a geldi. Bu kahvehaneye sık sık gelir, Haliç\'i seyrederdi. Anlatılana göre "Aziyade" adlı romanını da burada tamamladı. Tepenin ve kahvehanenin bugün onun adını taşıması, şehrin bu yabancı yazara duyduğu sevginin bir işareti.\n\n'
        'Rabia Kadın Kahvesi bugün Pierre Loti Kahvesi adıyla yaşıyor. Kahvehanenin bir bölümü ücretsiz küçük bir müze. Burada Loti\'nin fotoğrafları, romanlarından örnekler, bir gramofon ve ona ait bir daktilo sergileniyor.\n\n'
        'Kahvehane Eyüp merkezine birkaç yüz metre uzaklıkta; tepeye yürüyerek çıkabilir ya da belediyenin teleferiğini kullanabilirsiniz.\n\n'
        'Kahvehanenin terasında bir çay ya da kahve alın ve Haliç\'e bakın. Kıvrılarak uzanan suyu, karşı kıyının kubbelerini ve minarelerini Loti de buradan görüyordu.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Piyer Loti Museum',
        'https://en.wikipedia.org/wiki/Piyer_Loti_Museum',
      ),
    ],
  ),
  'sahaflar-carsisi': UzunHikaye(
    metin:
        'Kapalıçarşı\'nın Fesçiler Kapısı ile Beyazıt Camii arasında, çınar gölgesinde küçük bir avlu var. Etrafı tavana kadar kitapla dolu dükkânlarla çevrili. Sahaflar Çarşısı, İstanbul\'un en eski kitap pazarlarından biri.\n\n'
        'Sahaflık, yani eski ve el yazması kitap ticareti, Osmanlı\'da çok eski bir meslek. Kaynaklara göre Orhan Bey zamanında Bursa\'da büyük camilerin çevresinde başladı, başkent Edirne\'ye taşınınca orada sürdü. İstanbul\'da sahaflar önce medreselerin çevresine yerleşti, çünkü en büyük müşterileri medrese öğrencileriydi. Kapalıçarşı yapılınca sahaflara çarşının içinde bir sokak verildi. 17. yüzyılda Evliya Çelebi, Kapalıçarşı\'da yaklaşık elli sahaf dükkânı ve bunlarda çalışan yaklaşık 300 kişi saydı. Dükkânlarda din, felsefe ve mantık kitaplarının yanında minyatürlü nadir el yazmaları satılırdı.\n\n'
        'Sahafların bugünkü yere gelişi bir depremle hızlandı. Bu avlu eskiden Hakkâklar Çarşısı\'ydı, yani mühür kazıyanların çarşısı. Sahaflar buraya 1894 depreminden önce geçmeye başlamıştı. Deprem Kapalıçarşı\'yı ağır hasara uğratınca ve onarım uzayınca çoğu buraya yerleşti. Bu yerleşme 1910\'lara kadar sürdü ve dükkânlar çoğaldıkça avlunun adı Sahaflar Çarşısı oldu. Mühürcülerin sayısı azaldı, fes tüccarları da Kapalıçarşı\'ya geçti.\n\n'
        '1950\'de çarşıda büyük bir yangın çıktı. Belediye çarşıyı yıktırıp yeniden yaptırdı ve 1952\'de açılan yeni çarşıda yalnızca kitap satılmasını şart koştu. Yangından önce burada sahafların yanında saatçi, kolonyacı, tesbihçi ve berber dükkânları da vardı.\n\n'
        'Avlunun ortasındaki büste bakın: İlk Türk matbaasını kuran İbrahim Müteferrika\'nın büstü 1981\'de buraya dikildi. Kitapların el yazmasından basma kitaba geçişini simgeleyen bu adam, sahafların ortasında duruyor. Yakınındaki çiçeklikte de bir sahafın, Kırımlı Hasan Efendi\'nin mezar taşı var; yıkılan bir caminin haziresinden buraya getirildi.\n\n'
        'Dükkânların arasında dolaşın, raflardaki eski kitapların sırtlarına bakın. Belki burada, aradığınızı bilmediğiniz bir kitap sizi bekliyordur.',
    kaynaklar: [
      HikayeKaynagi(
        'TDV İslâm Ansiklopedisi: Sahaflar Çarşısı',
        'https://islamansiklopedisi.org.tr/sahaflar-carsisi',
      ),
    ],
  ),
  'ataturk-kultur-merkezi': UzunHikaye(
    metin:
        'Taksim Meydanı\'nın bir kenarını boydan boya kaplayan cam cepheli büyük bir bina var: Atatürk Kültür Merkezi, kısaca AKM. Bu binanın hikâyesi, bir şehrin sanat sahnesine kavuşmak için verdiği uzun bir uğraşın hikâyesi.\n\n'
        'Taksim\'de büyük bir opera ve kültür binası fikri 1946\'da ortaya atıldı. Yapım başladı, ama para bitince 1953\'te durdu. 1956\'da mimar Hayati Tabanlıoğlu işi devraldı. Bina, ilk adıyla İstanbul Kültür Sarayı, 13 yılda tamamlandı ve 12 Nisan 1969\'da, ilk önerisinden 23 yıl sonra açıldı.\n\n'
        'Açılıştan sadece bir buçuk yıl sonra, 27 Kasım 1970\'te, korkunç bir olay yaşandı. Sahnede Arthur Miller\'ın "Cadı Kazanı" oynanırken bina alev aldı. Kimse ölmedi, ama başka bir oyun için Topkapı Sarayı\'ndan ödünç alınmış bir kaftan, Sultan IV. Murad\'ın bir portresi ve tarihî bir Kur\'an yandı. Yangının nedeni hiçbir zaman bulunamadı. Bina onarılarak yeniden sahnelerini açtı.\n\n'
        'Uzun yıllar AKM, İstanbul\'un sanat kalbiydi. Büyük salonunda 1.317 kişilik koltukta Devlet Tiyatroları ile Devlet Opera ve Balesi sahne aldı. İstanbul Devlet Senfoni Orkestrası burada çalardı; her yaz İstanbul Sanat ve Kültür Festivali burada yapılırdı.\n\n'
        'Bina 2008\'de onarım için kapandı. Proje uzun süre ilerleyemedi, bina yıllarca boş kaldı ve sonunda 2018\'de yıkıldı. Yerine, Hayati Tabanlıoğlu\'nun oğlu Murat Tabanlıoğlu yeni bir bina tasarladı. Baba yapmış, oğul yeniden yapmıştı. Yeni AKM, 13 yıllık bir aradan sonra 29 Ekim 2021\'de açıldı. 95.000 metrekarelik binada tiyatro ve konser salonları, sinema, sergi alanları, bir kütüphane, müze ve sanat galerisi var.\n\n'
        'Meydandan binanın cam cephesine bakın. Bu saydam cephe, binayı Taksim Meydanı\'na açmak için tasarlandı; akşamları içerideki hayat meydandan görülebiliyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Atatürk Cultural Center',
        'https://en.wikipedia.org/wiki/Atat%C3%BCrk_Cultural_Center',
      ),
      HikayeKaynagi(
        'Vikipedi: Atatürk Kültür Merkezi',
        'https://tr.wikipedia.org/wiki/Atat%C3%BCrk_K%C3%BClt%C3%BCr_Merkezi',
      ),
    ],
  ),
  'haldun-taner-sahnesi': UzunHikaye(
    metin:
        'Kadıköy\'de vapur iskelesinin karşısında, meydanda yüzyıllık taş bir bina duruyor. Bugün İstanbul Şehir Tiyatroları\'nın sahnelerinden biri; ama ilk yapıldığında içinde oyuncular değil, meyve ve sebze sandıkları olacaktı.\n\n'
        'Bina 1925-1927 arasında İstanbul\'un ilk modern hal binası olarak yapıldı. Kültür Envanteri\'ne göre mimarı İtalyan Umberto Ferrari\'ydi. Ama hikâye beklendiği gibi gitmedi: tüccarlar burayı kiralamak istemedi ve bina yaklaşık on yıl boş kaldı. Sonra bir bölümünü itfaiye kullandı, başka bir bölümü hurda araç deposu oldu. Hal binası olarak asıl işini ancak 1940\'lardan 1970\'lerin ortasına kadar görebildi.\n\n'
        '1984\'teki büyük onarımdan sonra bina 1986\'da İstanbul Üniversitesi\'ne konservatuvar olarak verildi. 1989\'da zemin katı tiyatroya dönüştürüldü ve sahne açıldı. Sahne adını Türk tiyatrosunun büyük oyun yazarlarından Haldun Taner\'den (1915-1986) alıyor.\n\n'
        'Sahne, birbirinden çok farklı yazarları aynı çatı altında buluşturdu. 2013\'te aynı mevsimde burada Nazım Hikmet\'in "Yolcu" oyunu ile Necip Fazıl Kısakürek\'in "Para" oyunu sahnelendi. Gazeteler bu iki şairin aynı sahneyi paylaşmasını haber yaptı; Necip Fazıl\'ın oyunu yazılışından 72 yıl sonra sahneye çıkıyordu.\n\n'
        '2021\'de başlayan restorasyonda bir sürpriz ortaya çıktı: duvardaki çimento harçlı sıva kazınırken altından Osmanlıca bir mimar kitabesi çıktı. Kitabe temizlenip koruma altına alındı.\n\n'
        'Salonda 286 koltuk var. İskeleden çıkınca meydanda durup binanın cephesine bakın: bir zamanlar sebze sandıklarının taşınacağı kapılardan bugün seyirciler giriyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Kadıköy Haldun Taner Stage',
        'https://en.wikipedia.org/wiki/Kad%C4%B1k%C3%B6y_Haldun_Taner_Stage',
      ),
      HikayeKaynagi(
        'Birgün: Haldun Taner Sahnesi\'nde mimar kitabesi bulundu',
        'https://www.birgun.net/haber/haldun-taner-sahnesi-nin-restorasyonu-sirasinda-mimar-kitabesi-bulundu-362214',
      ),
    ],
  ),
  'moda-iskelesi': UzunHikaye(
    metin:
        'Moda\'nın kıyısında, denize uzanan küçük ve zarif bir iskele binası var. Tarihî Moda İskelesi bugün vapur beklemekten çok kitap okumak için gidilen bir yer.\n\n'
        'İskeleyi 1916-1917\'de, Birinci Dünya Savaşı\'nın ortasında, mimar Vedat Tek tasarladı. Vedat Tek, Birinci Ulusal Mimarlık akımının mimarlarındandı; Haydarpaşa Garı\'nın önündeki çinili vapur iskelesi de onun eseri. Moda İskelesi bu akımın küçük ama sevimli bir örneği.\n\n'
        'İskele ilk yıllarında bir süre İngilizlerin yat kulübü olarak da kullanıldı. Sonra yıllar geçti, vapur yolcusu azaldı ve 1986\'da seferler durunca iskele kullanılmaz oldu. 2000\'de bir kurtarma projesi başladı ve iskele 2001\'de, Kabotaj Bayramı\'nda, geçici olarak yeniden hizmete girdi. Sonraki yıllarda kafe olarak çalıştı.\n\n'
        'İstanbul Büyükşehir Belediyesi iskeleyi onardı ve 19 Ağustos 2022\'de hem iskele hem kütüphane olarak yeniden açtı. Bugün içeride kitap raflarının arasında, denize bakan pencerelerin önünde oturup okuyabilirsiniz.\n\n'
        'İskelenin ucuna yürüyün ve kıyıya dönün: yüz yılı aşkın süredir bu küçük bina, Moda\'yı denizden gelenlere ilk gösteren yer.',
    kaynaklar: [
      HikayeKaynagi(
        'Kültür Envanteri: Moda İskelesi',
        'https://kulturenvanteri.com/en/yer/moda-iskelesi/',
      ),
      HikayeKaynagi(
        'İBB Atatürk Kitaplığı: Moda İskele Kütüphanesi',
        'https://ataturkkitapligi.ibb.gov.tr/en/Kitaplik/Kutuphanelerimiz/IMM-Moda-Iskele-Library/29',
      ),
    ],
  ),
  'agios-stefanos-yesilkoy': UzunHikaye(
    metin:
        'Yeşilköy\'de, deniz kıyısına yakın, çan kulesiyle göze çarpan bir kilise var. Aya Stefanos Rum Ortodoks Kilisesi, Yeşilköy\'e eski adını veren azizin kilisesi.\n\n'
        'Yeşilköy\'ün eski adı San Stefano, Rumca Ayios Stefanos\'tu. Adın bir efsanesi var. Anlatılana göre 1204\'te Haçlılar Konstantinopolis\'i yağmaladıktan sonra, ilk Hristiyan şehit sayılan Aziz Stefanos\'un kutsal emanetlerini taşıyan bir gemi Roma\'ya giderken fırtınaya yakalandı ve bu kıyıya sığınmak zorunda kaldı. Denizciler emanetleri, ileride kilisenin yapılacağı yerde bir çadırın altında 10-12 gün sakladı. Köylüler de sürülerinden koyun keserek denizcileri doyurdu. Deniz durulunca gemi yoluna devam etti, ama yerin adı Ayios Stefanos olarak kaldı.\n\n'
        'Bu efsane bugün de yaşıyor. Kilisede her yıl 26 Aralık\'ta, azizin yortu gününde, Thysia denen bir tören yapılır: önceden alınmış koyunlar kilisenin bahçesinde kesilir ve eti yoksullara dağıtılır. Bu gelenek, yüzyıllar önce denizcileri doyuran köylülerin anısını taşıyor.\n\n'
        'Kültür Envanteri\'ne göre bugünkü kilise 1845\'te yapıldı. Üç nefli, bazilika planlı bir yapı; çan kulesi sonradan eklendi. Yakınında Bizans döneminden kalma, Ayia Fotini\'ye adanmış kutsal bir ayazma da var; sokaktan girilebiliyor.\n\n'
        'San Stefano adı tarihe başka bir yoldan da geçti. 1878\'de Osmanlı-Rus Savaşı\'nın sonunda Rus orduları burada durdu ve iki imparatorluk arasındaki Ayastefanos Antlaşması burada imzalandı. Ruslar 1898\'de burada askerleri için bir anıt yaptırdı. Bu anıt 14 Kasım 1914\'te Osmanlı ordusu tarafından havaya uçuruldu; bu yıkımın Fuat Uzkınay tarafından filme alındığı ve bunun ilk Türk filmi sayıldığı kabul edilir. Semtin adı 1926\'da Yeşilköy oldu; adı yazar Halit Ziya Uşaklıgil\'in önerdiği anlatılır.\n\n'
        'Kilisenin önünde durup denize doğru bakın. Efsaneye göre fırtınadan kaçan o gemi tam bu kıyıya yanaşmıştı.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Yeşilköy',
        'https://en.wikipedia.org/wiki/Ye%C5%9Filk%C3%B6y',
      ),
      HikayeKaynagi(
        'A.PAN arşivi: St Stephen in Yeşilköy',
        'https://archive.apan.gr/en/data/Archived-Item/265',
      ),
    ],
  ),
  'istanbul-modern': UzunHikaye(
    metin:
        'Karaköy\'de, Galataport\'un kıyısında, cephesi gümüş renkli pullarla kaplı bir bina suyun hemen kenarında duruyor. Mimarı Renzo Piano onu "suyun üstünde uçan bir gemi"ye benzetiyor. Burası İstanbul Modern, Türkiye\'nin ilk modern ve çağdaş sanat müzesi.\n\n'
        'Müzenin hikâyesi bir çiftin hayaliyle başlar. Dr. Nejat Eczacıbaşı ve eşi Oya Eczacıbaşı, 1987\'de düzenlenen ve sonradan İstanbul Bienali\'ne dönüşen ilk uluslararası çağdaş sanat sergisine gösterilen ilgiyi görünce şehre kalıcı bir modern sanat müzesi kazandırmak istedi. İlk deneme Haliç\'teki eski Feshane fabrikasında yapıldı, ama müze orada kurulamadı. Nejat Eczacıbaşı 1993\'te öldü; Oya Eczacıbaşı hayali sürdürdü.\n\n'
        'Dönüm noktası 2003\'te geldi. 8. İstanbul Bienali, Karaköy rıhtımındaki eski bir gümrük antreposunda yapıldı. Ardından 1950\'lerde liman için yapılmış 4 numaralı antrepo müzeye ayrıldı. Bu 8.000 metrekarelik depo sade bir sanat mekânına dönüştürüldü; içinde sergi salonları, bir kütüphane ve bir sinema vardı. Müze 11 Aralık 2004\'te açıldı. İlk haftasında 17.500, ilk yılında yaklaşık yarım milyon kişi geldi.\n\n'
        'Antrepo, Galataport projesi için yıkılınca müze 2018\'den 2022\'ye kadar Beyoğlu\'nda, Alexandre Vallaury\'nin 1896\'da tasarladığı tarihî bir binada misafir kaldı. Sonra eski yerinin yakınına, Renzo Piano\'nun tasarladığı yeni binaya taşındı ve 4 Mayıs 2023\'te açıldı. Renzo Piano, Paris\'teki Pompidou Merkezi\'nin mimarlarından biri; İstanbul Modern\'in Pompidou ile 2007\'den beri bir iş birliği de var.\n\n'
        'Binanın cephesine dikkatle bakın. Cephede iç bükey ve dış bükey 300 alüminyum modül var; Piano bunu "sudan sıçrayan bir balığa" benzetiyor. Galvaniz çelik merdivenler ve yürüme yolları, bu kıyının liman ve sanayi geçmişini hatırlatıyor. Çatı terasında 5 santim derinliğinde bir yansıma havuzu var; gökyüzünü ve Tarihi Yarımada\'yı yansıtıyor.\n\n'
        'Koleksiyon, 1950\'den bugüne Türk modern ve çağdaş sanatına odaklanıyor: resim, heykel, fotoğraf, video ve yerleştirme. Fahrelnissa Zeid, Bedri Rahmi Eyüboğlu, Nuri İyem, Erol Akyavaş, Semiha Berksoy ve Yıldız Moran gibi sanatçıların eserleri burada. Girişte sizi Tony Cragg\'in beyaz heykeli "Koşucu" karşılıyor. Terasa çıkmayı unutmayın: Galata Kulesi ve Tarihi Yarımada tam karşınızda.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Istanbul Modern',
        'https://en.wikipedia.org/wiki/Istanbul_Modern',
      ),
    ],
  ),
  'selimpasa-eski-camii': UzunHikaye(
    metin:
        'Selimpaşa Tarihi Eski Cami, aslında Aziz Georgios\'a adanmış bir Rum kilisesiydi.\n\n'
        'Selimpaşa, Bizans döneminde Epibates ya da Epivates adıyla bilinen bir kıyı kasabasıydı. 10. yüzyılda yaşamış Ortodoks azize Paraskevi\'nin memleketi olarak anılır. Kasaba 1920\'lerdeki nüfus mübadelesine kadar çoğunlukla Rumların yaşadığı bir yerdi. Mübadeleyle buradan ayrılan Rumların çoğu, Selanik yakınlarında yeni bir kasaba kurdu ve ona eski yurtlarının adını verdi: Nea Epivates, yani Yeni Epivates.\n\n'
        'Kilisenin ne zaman yapıldığı tam olarak bilinmiyor. Kayıtlara göre en geç 1796\'dan beri bu yerde duruyordu. 1817 Ağustos\'unda çıkan büyük bir yangın yapıya zarar verdi. Ertesi yıl, 1818\'de, Boğdan prensinin, yani bugünkü Moldova topraklarındaki prensliğin yöneticisinin desteğiyle onarıldı. 1820\'de ise İstanbul\'daki ve Epivates\'teki Rum cemaatinin bağışlarıyla aynı yerde yeniden yapıldı. Uzak bir prensin ve iki şehrin insanlarının birlikte ayağa kaldırdığı bir yapı bu.\n\n'
        'Yapı sonradan camiye çevrildi; ne zaman çevrildiği kaynaklarda yazmıyor. Bugün içinde namaz kılınıyor, ama tavandaki göbek süslemesi gibi ayrıntılar onun eski kimliğini hâlâ taşıyor.\n\n'
        'İçeri girdiğinizde başınızı kaldırıp tavana bakın. İki yüzyıl önce yangından sonra yeniden yapılan bu tavanın altında, önce ilahiler, şimdi ezan yankılanıyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Kültür Envanteri: Selimpaşa Tarihi Eski Cami',
        'https://kulturenvanteri.com/en/yer/selimpasa-tarihi-eski-cami/',
      ),
      HikayeKaynagi(
        'Wikipedia: Selimpaşa',
        'https://en.wikipedia.org/wiki/Selimpa%C5%9Fa',
      ),
    ],
  ),
  'dunya-kostumleri-muzesi': UzunHikaye(
    metin:
        'Büyükçekmece\'de Mimarsinan\'da, Çarşı Sokağı\'nda, onarılmış tarihî bir binada dünyanın dört bir yanından gelen kıyafetler sergileniyor. Dünya Kostümleri Müzesi, küçük bir binada koca bir dünyayı topluyor.\n\n'
        'Müzenin hikâyesi bir festivalle başlar. Büyükçekmece\'de 2000\'den beri her yıl Uluslararası Kültür ve Sanat Festivali düzenleniyor. Bu festivale dünyanın birçok ülkesinden halk dansı toplulukları geliyor. Topluluklar ayrılırken pek çok kostümü armağan olarak bıraktı. Festival, UNESCO ile bağlantılı Uluslararası Folklor Festivalleri Konseyi\'nin üyesi ve bu konseyden dört kez "En İyi Festival" ödülü aldı.\n\n'
        'Biriken kostümler için Büyükçekmece Belediyesi Temmuz 2011\'de bu müzeyi açtı. Müzede 44 ülkeden 2.000\'den fazla eser var; eserler zaman zaman değiştirilerek sergileniyor. İspanya\'dan Özbekistan\'a, Meksika\'dan Etiyopya\'ya, Malezya\'dan Ukrayna\'ya kadar birçok ülkenin geleneksel kıyafetleri burada yan yana duruyor.\n\n'
        'Zemin kat dünya kostümlerine, birinci kat ise Türkiye\'nin yöresel kıyafetlerine ayrılmış. Müzenin en eski eseri, yüz yılı aşkın bir gelinlik.\n\n'
        'Vitrinler arasında dolaşırken o gelinliği bulmaya çalışın. Bir asır önce bir gelinin sevinçle giydiği bu kıyafet, bugün dünyanın dört bir yanından gelen kostümlerin arasında duruyor.',
    kaynaklar: [
      HikayeKaynagi(
        'Wikipedia: Museum of World Costumes',
        'https://en.wikipedia.org/wiki/Museum_of_World_Costumes',
      ),
    ],
  ),
};
