# Kaynaklı pilot verisini Dart dosyasına çevirir.
W='Wanderlog (wanderlog.com)'
K='Kültür Envanteri (kulturenvanteri.com)'
G=[  # Gaziantep Kültür Yolu, kriterden geçen (8-10)
 ('bakircilar-carsisi','Bakırcılar Çarşısı','tarihiAlan',37.061522429892165,37.38696723883309,
  'Adını bakır ustalarından alan, 19. yüzyıldan kalma üstü örtülü çarşı sokağı.',
  'Bakırcılar Çarşısı, Osmanlı döneminde açılan arasta tipi bir çarşı sokağıdır ve 19. yüzyıla tarihlenir. '
  'Adı, burada çalışan bakır ustalarından gelir. Çarşı, kalenin güneyinde, hanların ve bedestenlerin arasında uzanır.',
  (2,1,2,2,1),None),
 ('alauddevle-camii','Alaüddevle Camii','tarihiAlan',37.0633736,37.384903,
  'Dulkadiroğlu beyi Alaüddevle Bozkurt Bey\'in yaptırdığı, 1901\'de yeniden kurulan cami.',
  'Caminin ilk yapısını Dulkadiroğulları\'nın son beyi Alaüddevle Bozkurt Bey, 1515\'ten önce yaptırdı. '
  'Zamanla yalnız minaresi ayakta kaldı ve cami 1901\'de mimar Armenek ile usta Kirkor\'un elinden yeniden yapıldı. '
  'Siyah beyaz taş cephesi, üçgen alınlıklı mihrabı ve yuvarlak pencereleriyle kilise mimarisinden izler taşır.',
  (3,1,2,2,1),'6 Şubat 2023 depreminden etkilendi, restorasyonda.'),
 ('omeriye-camii','Ömeriye Camii','tarihiAlan',37.0637283,37.3800926,
  'Kitabesine göre Selçuklu dönemine uzanan, şehrin en eski camilerinden biri.',
  'Ömeriye Camii, kitabesine göre Büyük Selçuklu dönemine, 12. yüzyıla tarihlenir. '
  'Halk arasında Ömereyn, Cami-i Atik ve Cami-i Köhne gibi adlarla da anılır; "eski cami" anlamındaki bu adlar yaşını anlatır.',
  (3,1,1,2,1),'Restorasyondaki yapılar arasında.'),
 ('kendirli-kilisesi','Kendirli Kilisesi','tarihiAlan',37.0627899,37.3756828,
  'Vatikan\'dan gelen plana göre 1898-1902 arasında yapılan Katolik kilisesi.',
  'Kilisenin yapımı 1898\'de başladı, 1902\'de açıldı. Plan Vatikan\'dan geldi, Sarkis Usta Karayan projeyi yeniden düzenledi. '
  'Adını, Katolik rahiplerin bellerine bağladığı kendir ipten aldığı anlatılır. '
  'Yapı 1932\'de Halkevi, sonra okul oldu; 2019\'daki restorasyondan beri bir arkeoloji ve kültürel miras enstitüsü kullanıyor.',
  (2,2,2,2,1),None),
 ('mevlevihane-vakif-muzesi','Mevlevihane Vakıf Müzesi','muze',37.0612,37.388011,
  'Dört yüzyıllık Mevlevi dergâhında, vakıf eserleri ve halıların sergilendiği müze.',
  'Müze, Tekke Camii külliyesindeki 17. yüzyıldan kalma Mevlevi dergâhındadır. '
  'Bir bölümünde Mevlevi kültürüne ait eşyalar, el yazması Kuranlar ve hat örnekleri, diğer bölümünde kilim ve halılar sergilenir.',
  (3,2,2,1,1),'Restorasyonda; ziyaret durumu doğrulanacak.'),
 ('ulu-camii','Gaziantep Ulu Camii','tarihiAlan',37.0618782,37.3884850,
  'Memlük dönemine, 14. yüzyıla uzanan, birçok adla anılan cami.',
  'Ulu Cami, Memlük dönemine, 14. yüzyıla tarihlenir. '
  'Boyacı Camii, Kadı Camii ve Kadı Kemalettin Camii adlarıyla da bilinir; bu adlar yapının farklı dönemlerde farklı kişilerle anıldığını gösterir.',
  (3,1,2,1,1),'Restorasyonda.'),
 ('sirvani-camii','Şirvani Camii','tarihiAlan',37.0659218,37.3817863,
  'Kalenin dibindeki, iki şerefeli minaresiyle bilinen eski cami.',
  'Şirvani Camii\'nin geçmişi Memlük, Dulkadiroğlu ve Osmanlı dönemlerine uzanır; İki Şerefeli Camii diye de anılır. '
  '6 Şubat 2023 depreminde minaresi ve doğu duvarı yıkıldı, ikinci depremde de ağır hasar gördü.',
  (3,1,2,1,1),'Depremde ağır hasar gördü; içeri girilemeyebilir.'),
 ('panorama-muzesi','Gaziantep Savunması ve Kahramanlık Panorama Müzesi','muze',37.066383,37.383267,
  'Kurtuluş Savaşı\'ndaki Antep savunmasını resim, heykel ve maketlerle anlatan müze.',
  'Müze, Kurtuluş Savaşı sırasında Antep halkının şehri savunmasını anlatır. '
  'Resimler, heykeller ve maketlerle kurulan sergi, şehre "Gazi" unvanının verilmesine giden direnişi canlandırır. '
  'Müzeyi Gaziantep Büyükşehir Belediyesi yaptırdı.',
  (2,1,2,2,1),None),
 ('tahmis-kahvesi','Tahmis Kahvesi','molaNoktasi',37.061435728,37.387646401,
  '17. yüzyıldan kalma, bugün de kahve içilen tarihî kahvehane.',
  'Tahmis Kahvesi, Osmanlı döneminde 17. yüzyılda açılmış bir kahvehanedir. '
  'Kültür Envanteri onu yaşayan kültürel miras olarak kaydeder: yüzyıllardır aynı yerde kahve pişirilip içilir.',
  (3,1,2,2,1),None),
 ('millet-hani','Millet Hanı','tarihiAlan',37.0648133,37.3844388,
  'Lala Mustafa Paşa\'nın 1571-72\'de yaptırdığı, bugün zanaat atölyeleri ve Baklava Müzesi\'nin bulunduğu han.',
  'Han, sadrazam Lala Mustafa Paşa\'nın 1571-1572\'de yaptırdığı bir karanlık bedesten olarak başladı, sonra bugünkü hâline genişletildi. '
  'Yıkımlar ve savaş yıllarında hasar gördü; 1996\'da satın alan Mustafa Geylani onu 2001\'de onardı. '
  'Bugün atölyelerinde Antep\'in geleneksel zanaatlerini sürdüren ustalar çalışır ve kurs verir. '
  'Göz doktoru Doç. Dr. Oğuzhan Saygılı\'nın kurduğu Baklava Müzesi de 2018\'den beri bu handadır; baklavanın her aşaması ziyaretçinin gözü önünde yapılır.',
  (3,1,2,2,1),None,'Kültür Envanteri; Daily Sabah ve TRT Haber (2018)'),
 ('gumruk-hani','Gümrük Hanı (Yaşayan Müze)','tarihiAlan',37.06379526531997,37.384461186045826,
  '1873-78\'de yolcular için yapılan, bugün zanaat ustalarının çalıştığı Yaşayan Müze.',
  'Hanı Hacı Ömer Efendi 1873-1878 arasında yolcu hanı olarak yaptırdı: alt katta depolar ve ahırlar, üst katta konuk odaları vardı. '
  'Şahinbey Belediyesi\'nin onarımından sonra 2012\'de Yaşayan Müze olarak açıldı. '
  'Bugün gümüş işçiliği, tesbih, halı dokuma, mozaik, cam üfleme ve sedef kakma ustaları burada üretip satar.',
  (2,1,2,2,1),None,'Kültür Envanteri; Okul Dışı Öğrenme (EBA)'),
 ('kemikli-bedesten','Kemikli Bedesten','tarihiAlan',37.060845864,37.387083399,
  '1865\'te yapılan, adını temel kazısında çıkan kemiklerden alan 72 dükkânlı bedesten.',
  'Resmî adı Mecidiye Bedesteni olan yapıyı Müftü Hacı Osman Efendi 1865\'te yaptırdı. '
  'Kesme taştan dikdörtgen yapı iki bölümde 72 dükkân barındırır. '
  'Halkın verdiği Kemikli adı, temel kazılırken çıkan kemiklerden gelir.',
  (2,1,2,2,1),None,None),
 ('hamam-muzesi','Hamam Müzesi (Lala Mustafa Paşa Hamamı)','muze',37.0649583,37.3825554,
  'Lala Mustafa Paşa külliyesinin 16. yüzyıldan kalma hamamı, bugün hamam kültürünü anlatan müze.',
  'Hamam, Lala Mustafa Paşa\'nın 1577\'de kurduğu külliyenin parçasıdır. '
  'Dokuz basamakla inilen sivri kemerli girişten kubbeli soğukluğa, ılıklığa ve ortasında sekizgen göbek taşı olan sıcaklığa geçilir. '
  'Büyükşehir Belediyesi\'nin onarımından sonra 2015\'te Hamam Müzesi olarak açıldı.',
  (3,1,2,2,1),None,'Kültür Envanteri; Okul Dışı Öğrenme (EBA)'),
 ('oyun-oyuncak-muzesi','Gaziantep Oyun ve Oyuncak Müzesi','muze',37.061317,37.377131,
  'Bey Mahallesi\'nde, 1700\'lerden 1990\'lara oyuncakları sergileyen müze.',
  'Müze 6 Nisan 2013\'te Bey Mahallesi\'ndeki tarihî bir yapıda açıldı; küratörü yazar Sunay Akın\'dır. '
  '1700\'lerden 1990\'lara uzanan oyuncaklar sekiz galeride sergilenir; yapının altındaki mağara da müzenin parçasıdır.',
  (2,1,2,2,1),None,'OpenStreetMap (Mapcarta); turkeyora.com; Wanderlog'),
 ('ataturk-ani-muzesi','Atatürk Anı Müzesi','muze',37.061493,37.377186,
  'Bey Mahallesi\'nde, Atatürk\'ün 1933\'te kaldığı anılan tarihî konak.',
  'Bey Mahallesi\'ndeki bu taş konak, Atatürk\'ün 1933\'te Gaziantep\'e geldiğinde kaldığı ev olarak anılır. '
  'Bugün Atatürk Anı Müzesi\'dir; evin eşyaları ve Atatürk\'ün kullandığı karyola sergilenir.',
  (2,1,2,2,1),None,'Kültür Envanteri; OpenStreetMap (Mapcarta); Wanderlog'),
 ('arkeoloji-muzesi','Gaziantep Arkeoloji Müzesi','muze',37.06889,37.37833,
  'Paleolitik çağdan Osmanlı\'ya uzanan koleksiyonuyla şehrin ilk müzesi.',
  'Müzenin kuruluş çalışmaları 1944\'te Sabahat Göğüş\'ün öncülüğünde başladı, binası 1969\'da açıldı. '
  'Koleksiyon Paleolitik çağdan Osmanlı dönemine uzanır; bir mamut iskeleti de sergilenir. '
  'Müze yenilendikten sonra 18 Mayıs 2017\'de yeniden açıldı.',
  (3,2,2,1,1),None,'turkeyora.com; Wanderlog'),
 ('kayna-sabun-pekmez-muzesi','Kayna Sabun ve Pekmez Müzesi','muze',37.0661242,37.3858263,
  'Pekmezci ailesinin eski sabun ve pekmez imalathanesinde kurulan müze.',
  'Müze, Pekmezci ailesinin eski sabun ve pekmez imalathanesindedir. '
  'KUDEB 2021\'de onarıma başladı, restorasyon 2023\'ün sonunda tamamlandı. '
  'Antep\'te sabunun ve pekmezin nasıl yapıldığı burada anlatılır.',
  (2,1,2,2,1),None,'Okul Dışı Öğrenme (EBA); turkeyora.com'),
 ('udma-peynir-muzesi','Udma Peynir Müzesi','muze',37.0613922,37.3886033,
  'Şehrin en eski çifte hamamlarından birinde kurulan peynir müzesi ve lokantası.',
  'Müze ve lokanta, Gaziantep\'in en eski çifte hamamlarından birinde kuruldu. '
  'Vakıflar\'ın onardığı yapı 15 Eylül 2022\'de GastroAntep sırasında açıldı; Antep\'in peynir kültürü burada anlatılır.',
  (2,1,2,2,1),None,'Okul Dışı Öğrenme (EBA); turkeyora.com'),
 ('milli-mucadele-muzesi','Şahinbey Milli Mücadele Müzesi','muze',37.0579206,37.3909795,
  'Antep\'in Kurtuluş Savaşı\'ndaki direnişini on iki odalı tarihî bir yapıda anlatan müze.',
  'Müze, Antep halkının Kurtuluş Savaşı\'ndaki direnişini birçok yönüyle anlatır. '
  'On iki odalı tarihî bir yapıda ve altındaki mağarada kuruludur.',
  (2,1,2,2,1),None,'Okul Dışı Öğrenme (EBA)'),
 ('bayazhan-kent-muzesi','Bayazhan (Kent Müzesi ve lokanta)','muze',37.061746,37.370799,
  '1909\'da han olarak yapılan, 2009\'dan beri şehrin hikâyesini anlatan kent müzesi.',
  'Bayaz Ahmet Efendi bu yapıyı 1909\'da han olarak yaptırdı; Halep mimarisinden esinlendiği anlatılır. '
  'Bir dönem tütün deposu olarak kullanıldı. '
  '2009\'dan beri Gaziantep Kent Müzesi\'dir ve Cumhuriyet\'ten bu yana şehrin kültürel ve toplumsal yaşamını anlatır. '
  'Hanın içinde Antep mutfağı sunan bir lokanta ve otel de var.',
  (2,1,2,2,1),'Kent müzesi bölümü haritalarda geçici kapalı görünüyor; handaki lokanta açık.','turkeyora.com; Wanderlog'),
 ('seyh-fethullah-camii','Şeyh Fethullah Camii','tarihiAlan',37.0593758,37.3911896,
  '1564\'te tamamlanan, yelpaze gibi açılan tonozlarıyla eşsiz bir külliye camisi.',
  'Cami, Hz. Ebubekir soyundan gelen Şeyh Fethullah\'ın adını taşır ve 1564\'te tamamlandı; Kültür Envanteri onu Mimar Sinan\'ın yapıları arasında sayar. '
  'Harimin örtüsü, ortadaki sekizgen taş ayaktan yelpaze gibi açılan tonozlarla kurulmuştur; taş işçiliğinde Memlük etkisi görülür. '
  'Zaviye, medrese ve hamamla birlikte bir külliyeydi.',
  (3,1,2,2,1),'6 Şubat 2023 depreminde hasar gördü.',None),
 ('tahtani-camii','Tahtani Camii','tarihiAlan',37.0650558,37.3847351,
  'İlk hâlinde ahşap olduğu için Tahtalı diye anılan, 1557 belgesinde geçen cami.',
  'Caminin yapılış tarihi bilinmiyor; 1557 tarihli bir belgede geçer ve 1563\'te Maraş valisi Osman Paşa tarafından onarıldı. '
  'İlk hâlinde ahşap olduğu, Tahtani ya da Tahtalı adının buradan geldiği anlatılır. '
  '1804\'te büyük onarım gördü, 2011\'de Vakıflar restore etti.',
  (3,1,2,2,1),None,None),
 ('haci-veli-camii','Hacı Veli Camii','tarihiAlan',37.060657805,37.386035734,
  'Adı 1645 kaydında geçen, cemaate dar geldikçe iki kez büyütülen cami.',
  'Kitabesine göre camiyi Hacı Veli yaptırdı; adı 1645 tarihli bir mahkeme kaydında geçer. '
  '1746\'da genişletildi; 1913\'te cemaate dar geldiği için yeniden büyütüldüğünü pembe mermer mihraptaki yazı anlatır. '
  'Belediye ve Tuzhanı sokaklarının köşesindedir.',
  (3,1,2,1,1),None,None),
 ('karanazar-nezaretyan-konagi','Karanazar Nezaretyan Konağı','tarihiAlan',37.0625305,37.3776245,
  'Bey Mahallesi\'nde 1856\'da yapılan, bir dönem İran ticaret konsolosluğu olan konak.',
  'Konağı Ermeni sarraf Karanazar Nezaretyan 1856\'da Bey Mahallesi\'nde yaptırdı. '
  'Bir dönem İran ticaret konsolosluğu oldu, kubbeli odası kilise olarak kullanıldı. '
  '1965\'te Kimya ailesi satın aldı; bugün avlusu kafe olarak çalışır.',
  (2,1,2,2,1),None,None),
 ('kozluca-kasteli','Kozluca Kasteli','tarihiAlan',37.060653198,37.389153034,
  '16. yüzyıldan kalma, Antep\'e özgü yeraltı su yapısı.',
  'Kastel, Antep\'e özgü bir su yapısıdır: suyu yeraltından, buharlaşmadan halka ulaştırmak için yapılır. '
  'Kozluca Kasteli 16. yüzyıldan kalmadır; Kültür Envanteri onu UNESCO Dünya Mirası Geçici Listesi temasıyla kaydeder.',
  (3,1,2,1,1),None,'Kültür Envanteri; Wanderlog'),
 ('pisirici-mescidi','Pişirici Mescidi ve Kasteli','tarihiAlan',37.059444165,37.389187834,
  'Kayaya oyulmuş yeraltı mescidi ve yanındaki kastel.',
  'Müftüoğlu ve Bişirici sokaklarının köşesindeki mescit, kayaya oyulmuş bir yeraltı mescididir: kare ayaklar ve beşik tonozla örtülüdür, mihrabında Kelime-i Tevhid yazılıdır. '
  'Yanındaki kastel muhtemelen 16. yüzyılın sonu ile 17. yüzyılın başından, mescit ise 19. yüzyıldandır.',
  (2,1,2,2,1),'Restorasyonda; 6 Şubat 2023 depreminden etkilendi.',None),
 ('imam-cagdas','İmam Çağdaş','molaNoktasi',37.063467,37.385224,
  '1887\'den beri kebap ve baklava yapan, Uzun Çarşı\'daki lokanta.',
  'İmam Çağdaş 1887\'de Hacı Hüseyin Efendi\'nin dükkânıyla açıldı, 1898\'de Uzun Çarşı\'ya taşındı; kurucusunun kökeninin Halep\'e uzandığı anlatılır. '
  'Alinazik, patlıcan kebabı ve baklavasıyla bilinir.',
  (3,0,2,2,1),None,'Table Journey; Wanderlog'),
 ('elmacipazari-gulluoglu','Elmacıpazarı Güllüoğlu','molaNoktasi',37.061264431,37.386743964,
  '1871\'de Güllü Çelebi\'nin açtığı, bugün altıncı kuşağın işlettiği baklavacı.',
  'Güllü Çelebi 1871\'de Gaziantep\'te baklava yapmaya başladı; Şam\'dan dönüşte Uzun Çarşı\'da dükkân açtığı anlatılır. '
  'Dükkânı bugün altıncı kuşak işletiyor. Kültür Envanteri onu yaşayan kültürel miras olarak kaydeder.',
  (3,1,2,2,1),None,'Kültür Envanteri; Table Journey'),

 ('hasan-suzer-etnografya-muzesi','Hasan Süzer Etnografya Müzesi','muze',37.06144,37.37754,
  'Bey Mahallesi\'nde, geçen yüzyılın başında yapılmış bir Antep evinde kurulmuş etnografya müzesi.',
  'Ev, Bey Mahallesi\'nde Hanifioğlu Sokağı\'ndadır; sahibi onu Kültür ve Turizm Bakanlığı\'na bağışladı. '
  'Kayaya oyulmuş bir mahzenin üstünde üç katı, hayat denen avlusu ve selamlığı var. '
  'İçinde gündelik ev yaşamı, tandır odası, çıkrık başındaki figürler ve geleneksel hamam eşyaları sergilenir.',
  (2,2,2,2,1),None,'Gaziantep İl Kültür ve Turizm Müdürlüğü; turkeyora.com'),
 ('medusa-cam-eserler-muzesi','Medusa Cam Eserler Müzesi','muze',37.066909,37.381824,
  'Türkiye\'nin ilk cam müzesi olarak açılan, antik cam eserleri sergileyen özel müze.',
  'Özel bir koleksiyondan doğan müze, antik çağlardan kalma cam eserleri sergilemek için açıldı ve Türkiye\'nin ilk cam müzesi olarak tanıtıldı.',
  (2,1,1,1,1),None,'Hürriyet Daily News; Wanderlog'),
 ('huseyin-pasa-hamami','Hüseyin Paşa Hamamı','tarihiAlan',37.061012,37.384399,
  '1727\'den kalma hamam; bugün büyük kısmı dükkânlara dönüşmüş.',
  '1727\'de yapılan bir çarşı hamamı. Zamanla büyük kısmı dükkânlara dönüştü; yapının izleri çarşının içinde okunur.',
  (2,1,1,0,1),None),
 ('guven-han','Güven Han (Basmacı Hanı)','tarihiAlan',37.059498,37.384758,
  '20. yüzyıldan kalma bir han.',
  'Basmacı Hanı adıyla da bilinen 20. yüzyıl hanı. Kaynaklarda başka bilgi yok.',
  (1,1,2,0,1),None),

 ('amerikan-hastanesi','Amerikan Hastanesi','tarihiAlan',37.0599653,37.3738973,
  '1879\'da kurulan, bugün de hastane olarak çalışan şehrin ilk modern hastanelerinden biri.',
  '1848\'de Antep\'e yerleşen Dr. Azariah Smith\'in Yale\'deki sınıf arkadaşlarının bağışlarıyla 1879\'da kuruldu; ilk adı Dr. Azariah Smith Anma Hastanesi\'ydi. '
  'Bugün acil servisin ve yönetimin bulunduğu bina 1905\'te yapıldı. Hastane tarihî dokusu korunarak bugün de hizmet veriyor.',
  (3,1,2,2,1),'Çalışan bir hastane; tarihî binaya dışarıdan bakılır.','doktorsitesi.com; DergiPark'),

 ('ali-ihsan-gogus-muzesi','Ali İhsan Göğüş Müzesi','muze',37.061005,37.376589,
  'Türkiye\'nin ilk Turizm Bakanı Ali İhsan Göğüş\'ün adını taşıyan, Bey Mahallesi\'nde onarılmış bir evde müze.',
  'Müze, Türkiye\'nin ilk Turizm Bakanı Ali İhsan Göğüş\'ün eşyalarını, belgelerini ve fotoğraflarını sergiler; Gaziantep Araştırmaları Merkezi de buradadır. '
  'Bey Mahallesi\'nin onarılmış evlerinden birindedir ve üst kattaki kafeden şehir görünür.',
  (2,1,2,2,1),None,W),
 ('bey-mahallesi','Bey Mahallesi','tarihiAlan',37.0614,37.3770,
  'Taş konakları, dar sokakları ve müzeleriyle Antep\'in tarihî mahallelerinden biri.',
  'Kalenin batısındaki Bey Mahallesi, onarılmış taş evleri ve sokaklarıyla şehrin tarihî dokusunun korunduğu yerlerden biridir. '
  'Atatürk Anı Müzesi, Hasan Süzer Etnografya Müzesi, Ali İhsan Göğüş Müzesi ve Karanazar Nezaretyan Konağı bu mahallede ya da hemen yanındadır.',
  (2,1,2,1,1),None,'Gaziantep İl Kültür ve Turizm Müdürlüğü; Wanderlog'),
 ('tutlu-hamami','Tutlu Hamamı','tarihiAlan',37.062794,37.385169,
  'Eski Saray Caddesi\'nde, sıcaklık bölümünden küçük bir kısmı ayakta kalan Osmanlı hamamı.',
  'Yapım tarihi bilinmiyor; halk arasında Yavuz Sultan Selim dönemine, Mercidabık Savaşı\'na giden askerler yıkansın diye yapıldığı anlatılır. '
  'Evliya Çelebi Seyahatnamesi\'nde Hengâme Hamamı adıyla geçer. Bugün yalnız sıcaklığının bir bölümü duruyor.',
  (2,2,2,2,1),None),
 ('sehitler-abidesi','Şehitler Abidesi','tarihiAlan',37.063209,37.376437,
  'Antep savunmasında hayatını kaybedenler için dikilmiş anıt.',
  'Anıt, 1920-1921 Antep savunmasında şehit düşenlerin anısına yapılmıştır. '
  'Bulunduğu yerde bir zamanlar Nikoğosyan Ermeni Okulu vardı; meydan bugün şehrin anma törenlerinin yapıldığı yerlerden biridir.',
  (2,2,2,2,1),None),
 ('merkez-bankasi-binasi','Eski Merkez Bankası Binası','tarihiAlan',37.061918,37.379333,
  'Antep\'in 20. yüzyıl başı kesme taş mimarisinin örneklerinden tescilli bir banka binası.',
  'Yirminci yüzyılda yapılan bina, şehrin geleneksel taş işçiliğini yeni bir işlevle, bankacılıkla buluşturur. '
  'Cephesindeki taş süslemeler o dönemin kamu yapılarının Antep\'e nasıl uyarlandığını gösterir.',
  (1,2,1,1,1),'Dışarıdan bakılır.'),
 ('vartanyan-okulu','Vartanyan Okulu kalıntısı','tarihiAlan',37.059959,37.375833,
  '1880\'de açılan Ermeni okulundan duvar kalıntıları kalmış.',
  'Vartanyan Okulu 1880\'de açıldı, 1899\'da anaokulu eklendi. Bugün yalnız duvar kalıntıları duruyor; '
  'okulun kitabesi Gaziantep Arkeoloji Müzesi\'nde korunuyor.',
  (2,1,2,2,1),'Yalnız duvar kalıntıları var.'),
 ('elektrik-fabrikasi','Eski Elektrik Fabrikası','tarihiAlan',37.063638,37.375530,
  'Şehre ilk elektriği veren 1932 yapımı fabrika binası.',
  '1932\'de Kendirli Kilisesi\'nin bahçesinin bir kısmına kurulan fabrika, Antep\'e elektriği getiren yapıdır. '
  'Erken Cumhuriyet döneminin sanayi mirasından biri olarak bugün de ayaktadır.',
  (2,1,2,2,1),None),
 ('tekke-cesmesi','Tekke Çeşmesi','tarihiAlan',37.060968,37.387907,
  'Şeyh İsmail\'in 1906\'da yaptırdığı, kitabesi tarih düşürmeli çeşme.',
  '1906\'da Şeyh İsmail tarafından yaptırılan çeşmenin kitabesindeki Zemzem sözcüğü ebcedle yapım yılını verir. '
  '2014\'te yeniden yapılarak bugünkü hâlini aldı.',
  (1,2,2,2,1),None),
 ('bekir-bey-mektebi','Bekir Bey Mektebi','tarihiAlan',37.063590,37.391404,
  'Bekir Bey Camii\'nin yanında, 19. yüzyıl sonundan kalma bir sıbyan mektebi.',
  'Mahalle çocuklarının ilk okuma yazmayı öğrendiği sıbyan mekteplerinden biridir. '
  'Caminin hemen yanında durması, Osmanlı mahallesinde ibadet ve eğitimin nasıl iç içe olduğunu gösterir.',
  (1,2,2,1,1),None),
 ('ahmet-celebi-medresesi','Ahmet Çelebi Medresesi','tarihiAlan',37.056147,37.392780,
  '1713 yapımı medrese; 1950\'lerden beri öğrenci yurdu olarak kullanılıyor.',
  'Ahmet Çelebi Camii\'nin yanındaki medrese 1713\'te yapıldı. Üç yüz yıl sonra hâlâ öğrencilere ev sahipliği yapıyor; '
  '1950\'lerden beri yurt olarak kullanıldığı için içi değişmiş olsa da avlu düzeni okunur.',
  (2,2,2,2,0),'Öğrenci yurdu; içeri girmek için izin gerekebilir.'),
 ('balikli-mescidi-kutuphanesi','Balıklı Mescidi Kütüphanesi','tarihiAlan',37.061006,37.380560,
  '18. yüzyıl mescidinin yanındaki tarihî kütüphane.',
  'On sekizinci yüzyıldan kalan yapı, Antep\'in vakıf kütüphanesi geleneğinin izini taşır. '
  '2023 depremlerinden etkilendi ve onarım görüyor.',
  (2,2,2,1,1),None),
 ('oksuzler-mescidi','Öksüzler Mescidi','tarihiAlan',37.055822,37.391053,
  'Hacı Hamza Mescidi adıyla da bilinen 16. yüzyıl mescidi.',
  'On altıncı yüzyıldan kalan küçük mahalle mescidi, Antep\'in en eski ibadet yerlerinden biridir. '
  'Bugün de ibadete açıktır.',
  (2,2,2,1,1),None),
 ('hisvahan','Hışvahan','tarihiAlan',37.065129,37.383094,
  'Kalenin karşısında, yaklaşık 500 yıllık bir han; bugün lokanta ve küçük otel.',
  'Han, Lala Mustafa Paşa\'nın yaptırdığı anlatılan yapılardandır ve bir dönem koza toplama yeri olarak kullanıldı. '
  '2015\'te belediye tarafından onarıldı; taş odaları ve avlusuyla bugün lokanta ve butik otel olarak yaşıyor.',
  (2,1,2,2,1),None,'bizevdeyokuz.com; Wanderlog'),
 ('kebapci-halil-usta','Kebapçı Halil Usta','molaNoktasi',37.077388,37.385435,
  '1972\'den beri küşlemesiyle bilinen, Zeugma Müzesi\'nin arkasındaki kebapçı.',
  'Antep\'in kuzuya özgü küşleme ustalarından biri. 1972\'den beri aynı işi yapan dükkân, simit kebabı ve geldiğinizde masaya konan sumaklı salatasıyla tanınır. '
  'Öğleden sonra erken kapanır.',
  (2,1,2,2,1),'Pazar kapalı; akşamüstü erken kapanır.','bizevdeyokuz.com; Wanderlog'),
 ('gaziantep-sinagogu','Gaziantep Sinagogu (Havra)','tarihiAlan',37.064166,37.381645,
  'Antep Yahudi cemaatinin yüzyıllar boyu ibadet ettiği, 2012\'de onarılan sinagog.',
  'Kalenin ve Alaüddevle Camii\'nin birkaç dakika yakınındaki sinagogun yapım tarihi bilinmiyor. '
  'Şehrin son Yahudi aileleri 1970\'lerde ayrılınca kapandı ve uzun yıllar boş kaldı. '
  '2012\'de Türkiye Yahudi toplumu ile devletin ortak çalışmasıyla onarıldı, 2014\'te ziyarete açıldı; 2019 Aralık\'ında kırk yıl sonra ilk kez Hanuka burada kutlandı.',
  (2,2,2,2,1),'Ziyaret saatleri düzensiz; gitmeden önce sormak iyi olur.','Şalom; duvarenglish.com; tatli4you.turkish.club'),
 ('yesemek-gaziantep-mutfagi','Yesemek Gaziantep Mutfağı','molaNoktasi',37.0633,37.385399,
  'Hamdi Kutlar Caddesi\'nde her gün 15-20 çeşit Antep yemeği pişiren esnaf lokantası.',
  'Yeni kuşak bir Antep esnaf lokantası. Beyran, soğan kebabı ve sebzeli Antep yemekleri her gün değişir; '
  'dört kişilik karışık tepsiyle birçok yemeği bir arada tatmak mümkün.',
  (2,1,2,1,1),None,'bizevdeyokuz.com; TasteAtlas; Wanderlog',True),
 ('havara-gogus-mutfagi','Havara (Göğüş Mutfağı)','molaNoktasi',37.066250,37.383100,
  'Panorama Müzesi\'nin karşısında, Göğüş ailesinin mevsimlik Antep mutfağı.',
  'Göğüş ailesinin yemekleri yüzyıllardır Antep düğünlerinde, ev sahiplerinin avlularında pişirildi. '
  'Havara bu geleneği ilk kez bir lokantaya taşıma denemesi: menü mevsime göre değişir, mevsimi biten yemek menüden kalkar. '
  'Kadınların işlettiği lokantanın çatısında kendi otlarını yetiştirdiği bir bahçe var.',
  (2,1,2,2,1),'Rezervasyon yalnız telefonla.','gogusmutfagi.com'),
 ('culcuoglu-et-lokantasi','Çulcuoğlu Et Lokantası','molaNoktasi',37.058789,37.387578,
  'Suyabatmaz\'da kıyma ve patlıcan kebabıyla bilinen et lokantası.',
  'Tahmis Kahvesi\'ne yakın Kalender Sokak\'taki lokanta, kıyma kebabı, patlıcan kebabı ve simit kebabıyla tanınır; '
  'yemeğin yanında mezeler ve çorba ikram edilir.',
  (2,0,2,1,1),'Pazar kapalı.','bizevdeyokuz.com; Wanderlog',True),
 ('kadir-usta','Kadir Usta Kebap ve Lahmacun','molaNoktasi',37.061168,37.375704,
  'Eyüpoğlu\'nda sabahın erken saatinden lahmacun ve kebap pişiren esnaf lokantası.',
  'Eblehan Caddesi\'ndeki lokanta sabah altıda açılır; lahmacunu, küşlemesi ve alinaziğiyle mahallenin sevdiği yerlerden biridir.',
  (2,0,2,1,1),None,W,True),
 ('citir-lahmacun','Çıtır Lahmacun Salonu','molaNoktasi',37.063901,37.377825,
  'Bey Mahallesi\'nde yalnız lahmacun yapan küçük salon.',
  'Menüde tek şey var: Antep usulü ince lahmacun. Yanında yoğurt ve közlenmiş patlıcanla yenir.',
  (2,0,2,1,1),None,W,True),
 ('yener-usta','Yener Usta\'nın Yeri','molaNoktasi',37.067059,37.381477,
  'Kale eteğinde, Derekenarı\'nda kelle paça ve kuzu kulbastısıyla bilinen lokanta.',
  'Eski şehrin içindeki Derekenarı Caddesi\'nde gece gündüz açık olan lokanta, kelle paça çorbası ve bol porsiyon kuzu kulbastısıyla tanınır.',
  (2,0,2,1,1),None,W,True),
 ('lokus-ciger','Löküs Ciğer','molaNoktasi',37.066841,37.380699,
  'Derekenarı\'nda Antep usulü ciğer kebabı yapan ciğerci.',
  'Kalenin dibindeki ciğerciler sırasının durağı. Antep\'in sabahtan yenen ciğer kebabı geleneğini sürdürür.',
  (2,0,2,1,1),'Pazartesi kapalı.',W,True),
 ('cigerci-mustafa-kalealti','Ciğerci Mustafa Kalealtı','molaNoktasi',37.067381,37.382012,
  'Kalenin altında, Eminoğlu Konağı\'nda ciğer ve kebap yapan lokanta.',
  'Seferpaşa\'daki tarihî Eminoğlu Konağı\'nda hizmet veren lokanta, ciğer kebabıyla bilinir; katmer ve lahmacun da yapar.',
  (2,0,2,2,1),None,W,True),
 ('mutfak-sanatlari-merkezi','Mutfak Sanatları Merkezi (MSM)','molaNoktasi',37.064121,37.35125,
  'Büyükşehir Belediyesi\'nin unutulmaya yüz tutmuş Antep yemeklerini yaşattığı mutfak merkezi.',
  'Gaziantep Büyükşehir Belediyesi\'ne bağlı merkez 2017\'den beri Antep mutfağını, kaybolmaya yüz tutmuş eski tarifleriyle birlikte sofraya getiriyor. '
  'Menü her hafta değişir; aynı çatı altında yerel yemek kültürü üzerine atölyeler ve mutfak eğitimi de verilir. '
  'Kültür Yolu\'nun yaklaşık 3 km batısında, Zübeyde Hanım Bulvarı üzerinde.',
  (2,2,2,1,1),'Salı kapalı; öğlen 12\'den akşam 9\'a açık.','Wanderlog (wanderlog.com); Yeni Akit; Culinary Heritage'),
]
G6=[  ('seker-hani','Şeker Hanı',37.06154897434371,37.38643620108317,'1850 yolcu hanı; 2024\'te Büyükşehir onardı, altında dükkânlar; hikâyesi az.'),
 ('huseyin-pasa-camii','Hüseyin Paşa Camii',37.0606575,37.3849258,'18. yüzyıl camisi; kaynakta başka bilgi yok.'),
 ('seyh-fethullah-hamami','Şeyh Fethullah Hamamı',37.0593224,37.3914452,'16. yüzyıl, külliyenin hamamı; bugünkü kullanımı yazmıyor.'),
 ('tabak-hamami','Tabak Hamamı',37.0668983,37.3853264,'16. yüzyıl hamamı; kullanım durumu yazmıyor.'),
 ('lala-mustafa-pasa-imareti','Lala Mustafa Paşa İmareti',37.065109,37.382758,'Külliyenin tek kubbeli yapısı; işlevi kesin değil.'),
 ('ahmet-celebi-camii','Ahmet Çelebi Camii',37.0563583,37.3927612,'17. yüzyıl camisi; kaynakta başka bilgi yok.'),
 ('anadolu-hani','Anadolu Hanı',37.063260473,37.384405211,'19. yüzyıl sonu, çift avlulu han; cephesi 1985\'te yeniden yapıldı.'),
 ('aziz-bedros-kilisesi','Aziz Bedros Kilisesi (Ömer Ersoy Kültür Merkezi)',37.0587845,37.3763962,'18. yüzyıl Ermeni kilisesi, bugün kültür merkezi; ayrıntı az.'),
 ('devr-i-alem-para-muzesi','Devr-i Alem Para Müzesi',37.064562,37.382085,'Roma döneminden paralar da olan özel koleksiyon; yeni bir müze.'),
 ('sehrekustu-konaklari','Şehreküstü Konakları',37.059012,37.391038,'Arnavut kaldırımlı sokakta geleneksel evler; tarihçe yok.'),
 ('metanet-lokantasi','Metanet Lokantası',37.060901,37.388433,'1975\'ten beri; beyranı ülkeye tanıtan yerlerden.'),
 ('katmerci-zekeriya-usta','Katmerci Zekeriya Usta',37.062232,37.382734,'Katmeriyle ünlü; kuruluş yılı kaynaklarda belirsiz.'),
 # 6-7: Müslüm'e sorulacak
 ('emir-ali-hani','Emir Ali Hanı',37.062477341,37.385862147,'Yapanı ve tarihi bilinmiyor, 1741 onarım, 1822 yeniden yapım; büyük kısmı kullanılamaz.'),
 ('tuz-hani','Tuz Hanı',37.0603523,37.3864975,'17. yüzyıl hanı; sayfada başka bilgi yok.'),
 ('yuzukcu-hani','Yüzükçü Hanı',37.0636902,37.3851051,'18. yüzyıl hanı; kitabeli taç kapısı var, başka bilgi yok.'),
 ('naib-hamami','Naib Hamamı',37.0676498,37.3834,'16. yüzyılın başı; kullanım durumu yazmıyor.'),
 ('mecidiye-han','Mecidiye Han',37.0606041,37.3873215,'1756 kayıtlarında Nakip Hanı; iki cephesi dükkânlı; restorasyon bekliyor.'),
 ('budeyri-hani','Büdeyri Hanı',37.0655174,37.3846359,'1900\'lerin başı, 2004 restorasyonu; bugünkü kullanımı yazmıyor.'),
]
Y=[
 ('ayasofya','Ayasofya','tarihiAlan',41.00858,28.980171,
  'Justinianos\'un 532\'de yaptırdığı, yaklaşık bin beş yüz yıllık kubbe.',
  'Ayasofya\'yı 532\'de İmparator Justinianos yaptırdı, mimarı Miletoslu İsidoros\'tu. '
  'Osmanlı döneminde camiye çevrildi ve Mimar Sinan yapıyı onardı. '
  '19. yüzyılda Sultan Abdülmecid\'in yaptırdığı Fossati onarımı sırasında usta N. Lanzoni mermer üzerine altın yaldızlı bir tuğra yaptı.',
  (3,2,2,2,1),None),
 ('sultanahmet-camii','Sultanahmet Camii','tarihiAlan',41.005304859,28.976924513,
  'Altı minaresi ve yirmi bir binden fazla çinisiyle I. Ahmed\'in camii.',
  'Camii I. Ahmed yaptırdı, mimarı Sedefkâr Mehmed Ağa\'ydı. Yapım 1609\'da başladı, 1616\'da ibadete açıldı, 1617\'de tamamlandı. '
  'Altı minare, o dönemde hiç denenmemiş bir düzendi; içinde yirmi bir binden fazla çini bulunur.',
  (3,2,2,2,1),'Restorasyon sürüyor.'),
 ('yerebatan-sarnici','Yerebatan Sarnıcı','tarihiAlan',41.00839,28.977898,
  '6. yüzyıldan kalma, Medusa başlarıyla bilinen yeraltı sarnıcı.',
  'Yerebatan Sarnıcı, Bizans döneminde 6. yüzyılda yapılan bir su yapısıdır. '
  'Sütunlardan ikisinin altındaki Medusa başları en çok merak edilen köşesidir. '
  'İstanbul Büyükşehir Belediyesi restorasyonu 21 Temmuz 2022\'de tamamladı.',
  (3,2,1,2,1),None),
 ('topkapi-sarayi','Topkapı Sarayı','muze',41.011898,28.9838867,
  'Fatih Sultan Mehmed\'in 1460-1478 arasında yaptırdığı, 1924\'ten beri müze olan saray.',
  'Sarayı Fatih Sultan Mehmed 1460-1478 arasında yaptırdı ve Saray-ı Cedid, yani Yeni Saray adını verdi. '
  'Osmanlı padişahları 19. yüzyılın ortasına kadar burada yaşadı. '
  'Bugünkü adı, I. Mahmud döneminde yapılıp yanan ahşap Topkapusu Sahil Sarayı\'ndan geçti. 3 Nisan 1924\'te Atatürk\'ün emriyle müze oldu.',
  (3,2,2,2,1),None),
 ('suleymaniye-camii','Süleymaniye Camii','tarihiAlan',41.016097699,28.963975194,
  'Kanuni\'nin Mimar Sinan\'a yaptırdığı, 16. yüzyılın en büyük külliyesi.',
  'Süleymaniye\'yi Kanuni Sultan Süleyman yaptırdı, Mimar Sinan 1550-1557 arasında denize bakan tepeye kurdu. '
  'Evliya Çelebi\'ye göre Sinan, İran Şahı Tahmasb\'ın gönderdiği mücevherleri bir minarenin süslemesine yerleştirdi; o minare bu yüzden Cevahir Minaresi diye anılır.',
  (3,2,2,2,1),None),
 ('rustem-pasa-camii','Rüstem Paşa Camii','tarihiAlan',41.017644,28.96875,
  'Dükkânların üstüne kurulmuş, İznik çinileriyle bilinen Sinan camii.',
  'Camii Sadrazam Rüstem Paşa, Mimar Sinan\'a yaptırdı; büyük kısmı 1563\'te bitti. '
  'Tahtakale\'nin kalabalık ticaret dokusunda, tonozlu depo ve dükkânların üstündeki yüksek bir sekiye oturur. '
  'En ünlü yanı duvarlarını kaplayan İznik çinileridir.',
  (3,2,1,2,1),None),
 ('kariye-camii','Kariye Camii','tarihiAlan',41.0312042,28.9390717,
  '14. yüzyıl mozaik ve freskleriyle bilinen, bin beş yüz yıllık yapı.',
  'Yapının ilki 5. ya da 6. yüzyılda kuruldu. 11. yüzyılda neredeyse yıkılınca Komnenos ailesi yeniden yaptırdı. '
  'Yan şapeli 1316-1321 arasında eklendi; ünlü mozaik ve freskleri 14. yüzyıldandır. '
  '2020\'de camiye çevrildi, 6 Mayıs 2024\'ten beri ibadete ve ziyarete açık.',
  (3,2,1,2,1),None),
 ('fethiye-camii','Fethiye Camii','tarihiAlan',41.029147605,28.946457919,
  'Balat\'ta, III. Murad döneminde kiliseden camiye çevrilen yapı.',
  'Fethiye Camii, Balat\'ta bir Bizans kilisesi olarak yükseldi ve III. Murad döneminde camiye çevrildi. '
  'Evliya Çelebi, Rum kayserlerinden birinin bu caminin yakınına bir kilise yaptırdığını yazar.',
  (3,1,1,2,1),None),
 ('yeni-cami','Yeni Cami','tarihiAlan',41.0168787,28.9722347,
  'Eminönü\'nde, yapımı 1597\'de başlayan Valide Sultan Camii.',
  'Yeni Cami\'nin yapımı 1597\'de mimar Davud Ağa ile başladı; Valide Sultan Camii diye de anılır. '
  'Külliyede bir güneş saati, bir kuş evi ve Hünkâr Kasrı da bulunur. '
  'Restorasyondan sonra 6 Ocak 2023\'te yeniden ibadete açıldı.',
  (3,2,2,1,1),None),
 ('misir-carsisi','Mısır Çarşısı','tarihiAlan',41.0163879,28.9705563,
  'Yeni Cami külliyesinin 17. yüzyıl çarşısı, bilinen adıyla Valide Çarşısı.',
  'Mısır Çarşısı, 17. yüzyılda Yeni Cami külliyesinin bir parçası olarak kuruldu ve Valide Çarşısı diye de bilinir. '
  'Beş anıtsal kapısı vardır; kapılardan birinin yanında ahşap bir ezan köşkü durur.',
  (3,2,2,1,1),None),
 ('kurukahveci-mehmet-efendi','Kurukahveci Mehmet Efendi','molaNoktasi',41.0165291,28.9702396,
  'Tahmis Sokağı\'nda 1870\'lerden beri kahve kavrulan dükkân.',
  'Kahve dükkânının geçmişi 1870\'lere uzanır. Bugünkü art deko binayı ikinci kuşaktan Hulusi Bey, eski dükkânın yerine mimar Zühtü Başar\'a yaptırdı. '
  '1932\'de grafiker İhap Hulusi\'nin çizdiği amblem bugün de kullanılıyor.',
  (3,1,2,2,1),None),
 ('beyazit-camii','Beyazıt Camii','tarihiAlan',41.010161298284316,28.96543027646544,
  'II. Bayezid\'in 1497-1506 arasında yaptırdığı, minareleri yapıdan ayrı duran cami.',
  'Camii II. Bayezid yaptırdı; yapımı 1497-1498\'de başladı, 1505-1506\'da bitti. '
  'İki minaresi caminin gövdesine bitişik değil, yanında durur; aralarındaki misafirhaneler sonradan camiye katıldı.',
  (3,2,1,2,1),None),
 ('kapalicarsi','Kapalıçarşı','tarihiAlan',41.010696,28.968396,
  'Fatih döneminde Ayasofya\'ya gelir getirsin diye kurulan, 4.000 dükkânlı çarşı.',
  'Kapalıçarşı, Fatih Sultan Mehmed döneminde Ayasofya ve vakıflarına gelir sağlamak için kuruldu. '
  'Bugün yaklaşık 4.000 dükkânı vardır. Nuruosmaniye Kapısı\'nın üstünde II. Abdülhamid\'in 1896 onarımını anlatan tuğrası durur.',
  (3,2,2,2,1),None),
 ('sehzade-camii','Şehzade Mehmet Camii','tarihiAlan',41.0138206,28.9572086,
  'Kanuni\'nin, genç yaşta ölen oğlu Şehzade Mehmed için Sinan\'a yaptırdığı cami.',
  'Kanuni Sultan Süleyman, Manisa\'da ölen oğlu Şehzade Mehmed\'in anısına bu camii yaptırdı. '
  'Mimar Sinan yapımına 14 Haziran 1543\'te başladı ve 1548\'de bitirdi. '
  'Evliya Çelebi\'ye göre içinde her gece sekiz bine yakın kandil yanardı.',
  (3,2,1,2,1),None),
 ('kucuk-ayasofya','Küçük Ayasofya Camii','tarihiAlan',41.002753,28.972225,
  'Azizler Sergios ve Bakkhos\'a adanan 6. yüzyıl kilisesi, bugün cami.',
  'Yapı 6. yüzyılda azizler Sergios ve Bakkhos adına kilise olarak kuruldu, Osmanlı döneminde camiye çevrildi. '
  'Evliya Çelebi, çok sütunlu kurşun kubbesini Ayasofya\'ya benzettiği için halkın ona Küçük Ayasofya dediğini yazar.',
  (3,2,1,2,1),None),
 ('sultanahmet-meydani','Sultanahmet Meydanı (Hipodrom)','tarihiAlan',41.005770238,28.97527364,
  'Konstantinopolis Hipodromu\'nun yeri; Dikilitaş, Örme Sütun ve Yılanlı Sütun burada.',
  'Meydan, Roma ve Bizans döneminde araba yarışlarının yapıldığı Konstantinopolis Hipodromu\'nun yeridir. '
  'Üzerinde Dikilitaş, Örme Sütun ve Yılanlı Sütun durur. '
  '1204\'te Latinler şehri işgal ettiğinde hipodromdaki dört atlı Quadriga heykeli Venedik\'teki San Marco Bazilikası\'na götürüldü.',
  (3,2,2,2,1),None),
 ('arkeoloji-muzeleri','İstanbul Arkeoloji Müzeleri','muze',41.011684,28.981331,
  'Müze-i Hümayun adıyla kurulan, Ağlayan Kadınlar Lahdi\'nin bulunduğu müze.',
  'Müze, Osmanlı döneminde Müze-i Hümayun adıyla kuruldu; binası mimar Alexandre Vallaury\'nin eserlerindendir. '
  'Koleksiyonunda Büyük İskender heykeli ve Ağlayan Kadınlar Lahdi gibi eserler bulunur.',
  (3,2,1,2,1),None),
 ('turk-islam-eserleri-muzesi','Türk ve İslam Eserleri Müzesi','muze',41.0063,28.9745611,
  'Pargalı İbrahim Paşa\'nın 1524 tarihli sarayında, 40.000\'den fazla eserin bulunduğu müze.',
  'Müze, Kanuni\'nin sadrazamı Pargalı İbrahim Paşa\'nın 1524 tarihli sarayındadır. '
  '1914\'te Evkaf-ı İslamiye Müzesi adıyla açıldı. '
  'Hat, çini ve halılarla birlikte 40.000\'den fazla eseri vardır; göçebe çadırlarını canlandıran bölümleriyle de bilinir.',
  (3,2,1,2,1),None),
 ('bozdogan-kemeri','Bozdoğan Su Kemeri','tarihiAlan',41.0159683,28.9555073,
  'Şehrin ortasından geçen 4. yüzyıldan kalma Roma su kemeri.',
  'Bozdoğan Kemeri, Roma döneminde 4. yüzyılda yapılan bir su kemeridir; Valens Kemeri ve Kırkçeşme Kemeri diye de bilinir. '
  'Atatürk Bulvarı bugün kemerin altından geçer.',
  (3,2,1,2,1),'Restorasyon sürüyor.'),
 ('zeyrek-camii','Molla Zeyrek Camii','tarihiAlan',41.019747,28.957188,
  '12. yüzyıl Pantokrator Manastırı\'nın kilisesi, bugün cami.',
  'Yapı 12. yüzyılda Bizans\'ın Pantokrator Manastırı\'nın kilisesiydi, Osmanlı döneminde camiye çevrildi. '
  'UNESCO Dünya Mirası alanının içindedir ve altında bir sarnıç bulunur.',
  (3,2,1,2,1),None),
 ('fatih-camii','Fatih Camii','tarihiAlan',41.0195694,28.9499035,
  'Fatih Sultan Mehmed\'in camii; III. Mustafa döneminde yeniden yapıldı.',
  'Camii Fatih Sultan Mehmed yaptırdı, mimarı Sinan-ı Atik\'ti; yapı III. Mustafa döneminde yeniden kuruldu. '
  'Evliya Çelebi, kıble kapısının yanındaki beyaz mermere altın ve lacivertle yazılmış İstanbul\'un fethine dair hadisi anlatır.',
  (3,2,1,2,1),None),
 ('sokullu-camii','Kadırga Sokullu Mehmed Paşa Camii','tarihiAlan',41.0047836,28.9722691,
  'Sadrazam Sokullu Mehmed Paşa\'nın Mimar Sinan\'a yaptırdığı 16. yüzyıl camii.',
  'Camii 16. yüzyılda Sokullu Mehmed Paşa yaptırdı, mimarı Sinan\'dır. '
  'Medrese, tekke, çeşme ve sarnıçla birlikte bir külliye oluşturur.',
  (3,2,1,1,1),None),
 ('binbirdirek-sarnici','Binbirdirek Sarnıcı','tarihiAlan',41.007404,28.973646,
  'Philoxenos Sarnıcı diye de bilinen 5. yüzyıl Bizans sarnıcı.',
  'Binbirdirek, Bizans döneminde 5. yüzyılda yapılan bir sarnıçtır ve Philoxenos Sarnıcı adıyla da anılır.',
  (3,1,1,2,1),None),
 ('sirkeci-gari','Sirkeci Garı','tarihiAlan',41.015026,28.976431,
  '3 Kasım 1890\'da açılan, saat kuleli tarihî tren garı.',
  'Garın yapımı 11 Şubat 1888\'de başladı; mimarı August Jachmund\'du. '
  '3 Kasım 1890\'da II. Abdülhamid adına Ahmet Muhtar Paşa açtı. '
  'Yan cephesinde açılış tarihi hem Rumi hem Miladi takvimle yazılıdır; içinde İstanbul Demiryolu Müzesi bulunur.',
  (2,2,1,2,1),None),
 ('cemberlitas','Çemberlitaş Sütunu','tarihiAlan',41.00857,28.971248,
  'Konstantin döneminden kalan, demir çemberlerle sarılı sütun.',
  'Çemberlitaş, Roma imparatoru Konstantin döneminde 4. yüzyılda dikildi. '
  'Evliya Çelebi, ustaların sütunu kırk yerinden adam baldırı kalınlığında demir çemberlerle sardığını yazar; adı da buradan gelir.',
  (3,2,1,1,1),None),
 ('vefa-bozacisi','Vefa Bozacısı','molaNoktasi',41.015247,28.958351,
  '1876\'dan beri dördüncü kuşağın işlettiği boza dükkânı.',
  'Prizrenli Hacı Sadık Bey 1870\'te İstanbul\'a geldi ve 1876\'da Vefa\'da bu dükkânı açtı. '
  'İstanbul\'da gördüğü koyu, ekşi, sulu bozayı değiştirip daha kıvamlı, açık renkli ve tatlı bir boza yaptı. '
  'Dükkânı bugün dördüncü kuşak işletiyor.',
  (3,1,2,2,1),None),
]
Y6=[
 ('kurkcu-han','Kürkçü Han',41.013295,28.970067,'15. yüzyıl hanı; sayfada başka bilgi yok.'),
 ('serefiye-sarnici','Şerefiye Sarnıcı',41.007392458,28.972399525,'Binbirdirek\'te sarnıç; tarih ve yapan yazmıyor; ışık gösterisi var.'),
]
EK={'seker-hani': ('tarihiAlan', (2, 1, 2, 0, 1), None, "1850'de yolcu hanı olarak yapıldı. 2024'te Büyükşehir Belediyesi onardı; altındaki dükkânlar bugün de çalışıyor."), 'huseyin-pasa-camii': ('tarihiAlan', (2, 1, 2, 0, 1), None, '18. yüzyıldan kalma bir mahalle camisi. Kaynaklar yapanı ve hikâyesi hakkında bilgi vermiyor.'), 'seyh-fethullah-hamami': ('tarihiAlan', (3, 1, 2, 0, 1), None, "16. yüzyılda Şeyh Fethullah Külliyesi'nin parçası olarak yapılan hamam. Bugün nasıl kullanıldığı kaynakta yazmıyor."), 'tabak-hamami': ('tarihiAlan', (3, 1, 2, 0, 1), None, '16. yüzyıldan kalma bir hamam. Bugünkü kullanım durumu kaynakta yazmıyor.'), 'lala-mustafa-pasa-imareti': ('tarihiAlan', (2, 1, 2, 1, 1), None, "1577'de kurulan Lala Mustafa Paşa Külliyesi'nin tek kubbeli yapısı. Hangi iş için kullanıldığı kesin bilinmiyor."), 'ahmet-celebi-camii': ('tarihiAlan', (2, 1, 2, 0, 1), None, '17. yüzyıldan kalma bir cami. Kaynaklar başka bilgi vermiyor.'), 'anadolu-hani': ('tarihiAlan', (2, 1, 2, 1, 0), None, "19. yüzyılın sonunda yapılan, iki avlulu bir han. Cephesi 1985'te yeniden yapıldı."), 'aziz-bedros-kilisesi': ('tarihiAlan', (2, 1, 2, 1, 1), None, '18. yüzyıldan kalma bir Ermeni kilisesi. Bugün Ömer Ersoy Kültür Merkezi olarak kullanılıyor.'), 'devr-i-alem-para-muzesi': ('muze', (1, 1, 1, 2, 1), 'Wanderlog (wanderlog.com)', 'Roma döneminden paraların da bulunduğu özel bir koleksiyon. Yakın zamanda açılmış bir müze.'), 'sehrekustu-konaklari': ('tarihiAlan', (2, 0, 2, 1, 1), 'Wanderlog (wanderlog.com)', 'Arnavut kaldırımlı bir sokakta sıralanan geleneksel Antep evleri. Kaynaklarda ayrıntılı bir tarihçe yok.'), 'metanet-lokantasi': ('molaNoktasi', (2, 0, 2, 2, 1), 'Wanderlog (wanderlog.com)', "1975'ten beri açık bir lokanta. Beyranı ülke çapında tanıtan yerlerden biri olarak anılıyor."), 'katmerci-zekeriya-usta': ('molaNoktasi', (2, 0, 2, 1, 1), 'Wanderlog (wanderlog.com)', 'Katmeriyle tanınan bir dükkân. Kuruluş yılı kaynaklarda belirsiz.'), 'emir-ali-hani': ('tarihiAlan', (2, 1, 2, 1, 0), None, "Yapanı ve yapım tarihi bilinmiyor. 1741'de onarıldığı, 1822'de yeniden yapıldığı kayıtlı.", 'Büyük kısmı kullanılamaz durumda.'), 'tuz-hani': ('tarihiAlan', (2, 1, 2, 0, 1), None, '17. yüzyıldan kalma bir han. Kaynakta başka bilgi yok.'), 'yuzukcu-hani': ('tarihiAlan', (2, 1, 2, 1, 0), None, '18. yüzyıldan kalma bir han. Kitabeli bir taç kapısı var.'), 'naib-hamami': ('tarihiAlan', (3, 1, 2, 0, 1), None, '16. yüzyılın başında yapılan bir hamam. Bugünkü kullanım durumu kaynakta yazmıyor.'), 'mecidiye-han': ('tarihiAlan', (2, 1, 2, 1, 0), None, '1756 kayıtlarında Nakip Hanı adıyla geçiyor. İki cephesi dükkânlarla çevrili.', 'Restorasyon bekliyor.'), 'budeyri-hani': ('tarihiAlan', (2, 1, 2, 0, 1), None, "1900'lerin başında yapılan bir han. 2004'te restore edildi."), 'kurkcu-han': ('tarihiAlan', (3, 1, 2, 0, 1), None, "15. yüzyıldan kalma, İstanbul'un en eski hanlarından biri. Kaynakta başka bilgi yok."), 'serefiye-sarnici': ('tarihiAlan', (2, 1, 2, 1, 1), None, "Binbirdirek'te bir Bizans sarnıcı. Bugün içinde ışık gösterisi yapılıyor.")}
ek=EK
def build(t):
    id_,ad,lat,lon,ozet=t
    e=ek[id_]
    tur,p,kay,hik=e[:4]; not_=e[4] if len(e)>4 else None
    return (id_,ad,tur,lat,lon,ozet,hik,p,not_,kay,True)
# Kapalı yerler haritada kalır; dokununca kapalı olduğu ve nedeni görünür.
KAPALI={
 'balikli-mescidi-kutuphanesi':'2023 depremlerinden etkilendi ve onarım görüyor.',
 'kendirli-kilisesi':'Haritalarda geçici olarak kapalı görünüyor; nedeni açıklanmamış.',
 'hasan-suzer-etnografya-muzesi':'Haritalarda kalıcı olarak kapalı görünüyor; nedeni açıklanmamış.',
 'medusa-cam-eserler-muzesi':'Haritalarda kalıcı olarak kapalı görünüyor; nedeni açıklanmamış.',
}
def esc(s): return s.replace("\\","\\\\").replace("'","\\'")
def wrap(s, ind='        '):
    # 70 karakterlik parçalar
    words=s.split(' '); lines=[]; cur=''
    for w in words:
        if len(cur)+len(w)+1>66 and cur:
            lines.append(cur+' '); cur=w
        else:
            cur = (cur+' '+w) if cur else w
    lines.append(cur)
    return '\n'.join(ind+"'"+esc(l)+"'" for l in lines)
def mekan(t, bolge):
    id_,ad,tur,lat,lon,ozet,hik,p,not_=t[:9]
    kaynak = t[9] if len(t) > 9 and t[9] else K
    onay = len(t) > 10 and t[10]
    out=f"""  Mekan(
    id: '{id_}',
    ad: '{esc(ad)}',
    tur: MekanTuru.{tur},
    konum: LatLng({lat}, {lon}),
    ozet:
{wrap(ozet)},
    hikaye:
{wrap(hik)},
    kaynak: '{esc(kaynak)}',
    puan: KulturPuani(
      derinlik: {p[0]},
      resmiTaninirlik: {p[1]},
      yerelKimlik: {p[2]},
      hikayeGucu: {p[3]},
      ozgunluk: {p[4]},
    ),
"""
    if not_: out+=f"    not: '{esc(not_)}',\n"
    if onay: out+="    elleOnayli: true,\n"
    if id_ in KAPALI: out+=f"    kapali: true,\n    kapaliNedeni: '{esc(KAPALI[id_])}',\n"
    out+="  ),\n"
    return out
def aday(t):
    id_,ad,lat,lon,neden=t
    return f"  ElleBakilacak(id: '{id_}', ad: '{esc(ad)}', konum: LatLng({lat}, {lon}), neden: '{esc(neden)}'),\n"
dart=f"""import 'package:latlong2/latlong.dart';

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
{''.join(mekan(t,'g') for t in G+[build(x) for x in G6])}];

/// Tarihi Yarımada'nın yerleri.
final List<Mekan> tarihiYarimadaMekanlari = [
{''.join(mekan(t,'y') for t in Y+[build(x) for x in Y6])}];

/// Haritada görünen bütün pilot yerleri.
final List<Mekan> pilotMekanlar = [
  ...ornekMekanlar,
  ...gaziantepEkleri,
  ...tarihiYarimadaMekanlari,
];

/// Kriterden 6-7 alıp henüz karar verilmemiş yerler; haritaya girmez.
class ElleBakilacak {{
  const ElleBakilacak({{
    required this.id,
    required this.ad,
    required this.konum,
    required this.neden,
  }});

  final String id;
  final String ad;
  final LatLng konum;
  final String neden;
}}

const List<ElleBakilacak> elleBakilacaklar = [
];
"""
import sys
open(sys.argv[1],'w').write(dart)
