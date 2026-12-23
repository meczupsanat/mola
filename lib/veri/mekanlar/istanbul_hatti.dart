import 'package:latlong2/latlong.dart';

import '../../model/kultur_puani.dart';
import '../../model/mekan.dart';

// Elle tutulan veri: yerler bu dosyada elle eklenir ve düzeltilir.
// Hikâyeler kaynakların söylediğiyle sınırlı; koordinatlar kaynak alanındaki
// sayfalardan.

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
    tur: MekanTuru.sanatSahne,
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
  Mekan(
    id: 'baris-manco-evi',
    ad: 'Barış Manço Evi',
    tur: MekanTuru.muze,
    konum: LatLng(40.981739, 29.0251217),
    adres: 'Caferağa Mah., Moda, Kadıköy',
    ozet: 'Barış Manço\'nun 1984\'ten ölümüne dek yaşadığı Moda\'daki ev, bugün müze.',
    hikaye: 'Ev 19. yüzyılın sonunda İngiliz Dowson için mimar Constantine Pappa tarafından ikiz ev olarak yapıldı; ikizi 1967\'de yıkıldı. Barış Manço evi 1984\'te aldı ve ölümüne dek burada yaşadı. Kadıköy Belediyesi 2010\'da evi müzeye dönüştürdü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Açılış saatleri ve ücret doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'osman-aga-camii-kadikoy',
    ad: 'Osmanağa Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.990824, 29.02613),
    adres: 'Osmanağa Mah., Kadıköy',
    ozet: 'Kadıköy çarşısının ortasında, ilk yapısı 1612\'ye uzanan cami.',
    hikaye: 'İlk camiyi I. Ahmed döneminde Bâbüssaâde ağası Mısırlı Osman Ağa 1612\'de yaptırdı. II. Mahmud 1811\'de onarttı. 1878 Kadıköy yangınında yanınca bugünkü yapı aynı yıl yeniden yapıldı.',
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
    id: 'selimpasa-eski-camii',
    ad: 'Selimpaşa Tarihi Eski Cami',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0537173, 28.3671998),
    adres: 'Selimpaşa, Silivri',
    ozet: 'Eskiden Aziz Georgios Rum kilisesiydi; bugün cami.',
    hikaye: 'Yapı en geç 1796\'dan beri bu yerde. 1817 Ağustos\'undaki büyük yangından sonra Boğdan prensinin desteğiyle 1818\'de onarıldı. 1820\'de İstanbul ve Epivates Rum cemaatlerinin bağışlarıyla aynı yerde yeniden yapıldı. Sonradan camiye çevrildi.',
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
    id: 'kamiloba-havuzlu-cesme',
    ad: 'Kamiloba Havuzlu Çeşme',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0462189, 28.4322834),
    adres: 'Kamiloba, Büyükçekmece',
    ozet: '1895\'ten kalma, havuzlu bir Osmanlı köy çeşmesi.',
    hikaye: '1895\'te yapılmış havuzlu bir Osmanlı çeşmesi. Trakya köylerinde yolcunun ve hayvanların su içtiği bu tür çeşmeler köy hayatının merkeziydi. Silivri ile Büyükçekmece arasındaki eski yol boyunca kalan küçük izlerden biri.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'dunya-kostumleri-muzesi',
    ad: 'Dünya Kostümleri Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(41.014637, 28.5618687),
    adres: 'Mimarsinan, Büyükçekmece',
    ozet: 'Büyükçekmece\'de bir köşkte açılmış kostüm müzesi.',
    hikaye: 'Kültür Envanteri\'nde köşk türünde bir yapıda sergi alanı olarak kayıtlı. Mimarsinan\'da, Büyükçekmece Köprüsü\'ne yürüme mesafesinde.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Büyükçekmece Belediyesi',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Google Haritalar\'da geçici olarak kapalı görünüyor; nedeni '
        'açıklanmamış (23 Aralık 2026).',
  ),
  Mekan(
    id: 'buyukcekmece-kervansarayi',
    ad: 'Büyükçekmece Kervansarayı (Kurşunlu Han)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.022088, 28.575716),
    adres: 'Dizdariye, Büyükçekmece',
    ozet:
        'Rumeli yolunda, büyük olasılıkla Mimar Sinan\'ın yaptığı menzil hanı.',
    hikaye: '16. yüzyılda, büyük olasılıkla Kanuni döneminde yapıldı. Mimar Sinan\'ın eser listelerinde geçtiği için onun işi sayılıyor. İstanbul\'dan Rumeli\'ye giden kervan ve ordu yolunun konak yerlerinden biriydi; ahşap çatılı bir menzil hanı, yaklaşık 1.174 metrekare. İkinci Dünya Savaşı\'nda askerî depo oldu, sonra bir süre samanlık olarak kullanıldı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Bugünkü kullanımı ve ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'beylikduzu-antik-liman',
    ad: 'Beylikdüzü Antik Liman Kalıntısı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9628143, 28.6490498),
    adres: 'Sahil Mah., Beylikdüzü',
    ozet: 'Kıyının hemen açığında, Roma ve Bizans dönemlerinden bir liman kalıntısı.',
    hikaye: 'İstanbul Tarihöncesi Araştırmaları projesi bu kıyı kalıntılarını MÖ 4. yüzyıl ile MS 9. yüzyıl arasına tarihledi. Kıyıdan yaklaşık 80-100 metre açıkta bir dalgakıranın başlangıcı, denizde kesme taş blokları ve kıyıya paralel harçlı bir duvar var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Kalıntılar denizde; kıyıdan seçmek zor olabilir.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'bathonea',
    ad: 'Bathonea Antik Kenti',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0333862, 28.7338581),
    adres: 'Firuzköy, Avcılar',
    ozet: 'Küçükçekmece Gölü kıyısında Antik Yunan ve Bizans dönemlerinden antik kent.',
    hikaye: 'Küçükçekmece Gölü\'nün kıyısında, Antik Yunan ve Bizans dönemlerinden kalma bir antik kent ve arkeolojik alan. İstanbul\'un batısındaki göl kıyısı yerleşimlerinden biri.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Kazı alanı; ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'agios-stefanos-yesilkoy',
    ad: 'Agios Stefanos Rum Ortodoks Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9570503, 28.8214302),
    adres: 'Yeşilköy, Bakırköy',
    ozet: 'Yeşilköy\'e eski adını veren azizin 1845 tarihli kilisesi.',
    hikaye: '1845\'te yapılmış, üç nefli bazilikal planlı bir kilise. Dış ölçüleri yaklaşık 22,3 x 13,8 metre, yüksekliği 10,5 metre; çan kulesi sonradan eklendi. Yeşilköy\'ün eski adı Ayastefanos, bu azizin adından gelir.',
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
    id: 'gulhane-parki',
    ad: 'Gülhane Parkı',
    tur: MekanTuru.dogaAlani,
    konum: LatLng(41.0127, 28.9805),
    adres: 'Cankurtaran, Fatih',
    ozet: 'Topkapı Sarayı\'nın dış bahçesinden açılmış, İstanbul\'un en eski halk parkı.',
    hikaye: 'Sarayın dış bahçesinin bir bölümü 1912\'de halka açıldı. Adını, 1839\'da Tanzimat Fermanı\'nın okunduğu Gülhane\'den alır. Yaklaşık 9,7 hektar. Batı kenarındaki eski saray ahırlarında İslam Bilim ve Teknoloji Tarihi Müzesi, tramvaya bakan Alay Köşkü\'nde Ahmet Hamdi Tanpınar Edebiyat Müze Kütüphanesi var.',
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
    id: 'pierre-loti-tepesi',
    ad: 'Pierre Loti Tepesi',
    tur: MekanTuru.seyirNoktasi,
    konum: LatLng(41.0536957, 28.9334278),
    adres: 'Merkez Mah., Eyüpsultan',
    ozet: 'Haliç\'e tepeden bakan, Pierre Loti\'nin sevdiği kahvenin tepesi.',
    hikaye: 'Osmanlı döneminde sevilen bir mesire yeriydi; Evliya Çelebi burayı İdris Köşkü Mesiresi diye anar. 19. yüzyılda buradaki Rabia Kadın Kahvesi\'ne Fransız yazar Pierre Loti sık gelir, Aziyade romanını Haliç\'e bakarak burada yazdığı anlatılır. Tepe yaklaşık 70 metre; Haliç\'in en güzel manzaralarından biri buradan görünür.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'fenerbahce-feneri',
    ad: 'Fenerbahçe Feneri ve Burnu',
    tur: MekanTuru.seyirNoktasi,
    konum: LatLng(40.9681445, 29.0320507),
    adres: 'Fenerbahçe, Kadıköy',
    ozet: '1837\'den beri her gece yanan fenerin olduğu, Marmara\'ya bakan burun.',
    hikaye: 'Fener 1837-1838\'den beri her gece ışık veriyor; üzerinde tarih yazan bir kitabe yok. Kadıköy kıyısının denize uzanan ucunda; Adalar\'a ve Marmara\'ya açık bir yer. Moda\'dan sahil boyunca yürüyerek ulaşılabilir.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sahaflar-carsisi',
    ad: 'Sahaflar Çarşısı',
    tur: MekanTuru.carsiPazar,
    konum: LatLng(41.0102272, 28.9661446),
    adres: 'Beyazıt, Fatih',
    ozet: 'Kapalıçarşı ile Beyazıt Camii arasında, sahafların kitap arastası.',
    hikaye: 'Beyazıt Camii ile Kapalıçarşı arasında, kitapçıların ve sahafların dükkânlarının sıralandığı küçük bir arasta. Avlusunda Sahaflar Çarşısı Çeşmesi, hemen yanında Veliyüddin Efendi Kütüphanesi var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'ataturk-kultur-merkezi',
    ad: 'Atatürk Kültür Merkezi (AKM)',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(41.0366669, 28.9877777),
    adres: 'Gümüşsuyu, Beyoğlu',
    ozet:
        'Taksim\'de opera, tiyatro ve konser sahnesi; 2021\'de yeniden açıldı.',
    hikaye: 'İlk binayı Hayati Tabanlıoğlu tasarladı; Devlet Tiyatroları ile Devlet Opera ve Balesi yıllarca burada sahne aldı. Bina 1970\'te Cadı Kazanı oynanırken yandı. Eski yapı yıkıldı, oğlu Murat Tabanlıoğlu\'nun tasarladığı yeni kompleks 29 Ekim 2021\'de açıldı. İçinde tiyatro, sinema, konser salonları, sergi alanı, kütüphane ve sanat galerisi var.',
    kaynak: 'Vikipedi (wikipedia.org); Kültür Envanteri (kulturenvanteri.com)',
    not: 'Program ve bilet bilgisi doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'istanbul-modern',
    ad: 'İstanbul Modern',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(41.0266, 28.98436),
    adres: 'Galataport, Karaköy, Beyoğlu',
    ozet: 'Türkiye\'nin ilk modern ve çağdaş sanat müzesi; binası Renzo Piano\'nun.',
    hikaye: '11 Aralık 2004\'te Türkiye\'nin ilk modern ve çağdaş sanat müzesi olarak açıldı. 4 Mayıs 2023\'te Karaköy\'deki eski yerinin yakınında, Galataport içinde Renzo Piano\'nun tasarladığı yeni binasına taşındı.',
    kaynak: 'Vikipedi (wikipedia.org)',
    not: 'Açılış saatleri ve ücret doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'haldun-taner-sahnesi',
    ad: 'Kadıköy Haldun Taner Sahnesi (Hal Binası)',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(40.991898, 29.023426),
    adres: 'Caferağa, Kadıköy',
    ozet: '1927\'de sebze hali olarak tasarlanmış, bugün Şehir Tiyatroları sahnesi.',
    hikaye: 'Mimar Umberto Ferrari 1927\'de Kadıköy\'ün meyve-sebze hali olarak tasarladı. Bugün İstanbul Şehir Tiyatroları\'nın, oyun yazarı Haldun Taner\'in adını taşıyan sahnesi. 2021\'deki onarımda hem Osmanlıca hem Latin harfli bir kitabe ortaya çıktı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Onarım sürüyor; program doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'surp-nigogayos-beykoz',
    ad: 'Surp Nigoğayos Ermeni Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.1344739, 29.0961724),
    adres: 'Beykoz',
    ozet: 'Beykoz\'da 1776\'dan beri ayakta duran, hâlâ ibadete açık Ermeni kilisesi.',
    hikaye: 'Beykoz\'daki Surp Nigoğayos, yani Aziz Nikolaos Kilisesi 1776\'da yapıldı. Patrik Isdepanos Ağavni döneminde onarıldı ve 16 Eylül 1834\'te yeniden ibadete açıldı. 1946\'da bir onarım daha geçirdi. Yapı 1974\'te kültür varlığı olarak tescil edildi ve bugün de Beykoz Ermeni cemaatinin kilisesi olarak kullanılıyor.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'etz-ahayim-sinagogu',
    ad: 'Ortaköy Etz Ahayim Sinagogu',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0481724, 29.0255909),
    adres: 'Ortaköy, Beşiktaş',
    ozet: 'Ortaköy\'de Bizans dönemine uzandığı düşünülen, 1941 yangınından yalnız ahit dolabı kurtulan sinagog.',
    hikaye: 'Etz Ahayim, "Hayat Ağacı" demek. Adından ötürü Romanyot Yahudilerin Bizans döneminde kurduğu düşünülüyor. 1703 ve 1813 yangınlarından sonra fermanla onarıldı, 1903\'te büyük bir onarım gördü. 1941\'de Kipur gecesi çıkan yangında bina yandı; geriye yalnız 1825\'te yapılan Ehal, yani Tevrat\'ın saklandığı ahit dolabı kaldı. Bugünkü sinagog, bahçedeki iki midraşın birleştirilmesiyle kuruldu ve 20 Mart 1994\'te açıldı. Yangından kurtulan Ehal\'in çevresi de 1996\'da bir midraş ve ağırlama salonu olarak düzenlendi.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'surp-santukht-rumelihisari',
    ad: 'Surp Santukht Ermeni Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0895927, 29.0556337),
    adres: 'Rumelihisarı, Sarıyer',
    ozet: 'Rumelihisarı\'nda defalarca yanıp yeniden kurulan 18. yüzyıl Ermeni kilisesi.',
    hikaye: 'Surp Santukht 18. yüzyılda Rumelihisarı\'nda kuruldu. 1816\'da onarıldı, ama izinsiz yapıldığı için aynı yıl yıktırıldı. Yeniden yapılan kilise 29 Temmuz 1856\'da açıldı; sonra birkaç kez yandı. Çan kulesi için izin 1939\'da alındı. Temmuz 1972\'deki yangında harap oldu ve geçici bir onarımla 1973\'te yeniden ibadete açıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aya-yorgi-bakirkoy',
    ad: 'Bakırköy Aya Yorgi Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9773061, 28.8749701),
    adres: 'Bakırköy',
    ozet: 'Bakırköy\'ün 1832\'de açılan, 1955 olaylarından sonra onarılan Rum Ortodoks kilisesi.',
    hikaye: 'Ayios Yeoryios, yani Aya Yorgi Kilisesi Bakırköy\'de, eski adıyla Makriköy\'de 1812\'de yapıldı ve 1832\'de ibadete açıldı. 6-7 Eylül 1955 olaylarında saldırıya uğrayıp ağır hasar gördü, sonra onarıldı. Son restorasyonun ardından 1998\'de yeniden açıldı. Hemen yanında Ermeni kilisesi Surp Asdvadzadzin var.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'genethlia-theotoku-besiktas',
    ad: 'Cihannüma Genethlia Theotoku Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0426293, 29.0094183),
    adres: 'Cihannüma, Beşiktaş',
    ozet: 'Beşiktaş Cihannüma\'da 1830\'da yapılan, Meryem\'in doğumuna adanmış Rum kilisesi.',
    hikaye: 'Genethlia Theotoku, "Meryem\'in Doğumu" demek. Kilise Beşiktaş\'ın Cihannüma semtinde 1830\'da yapıldı ve 1864\'te restore edildi. Beşiktaş\'ın Rum cemaatinden bugüne kalan ibadet yerlerinden biri.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aya-nikola-buyukada',
    ad: 'Büyükada Aya Nikola Manastırı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.8547936, 29.1235603),
    adres: 'Büyükada, Adalar',
    ozet: 'Büyükada\'da 1852 yangınından sonra yeniden kurulan Aya Nikola manastırı.',
    hikaye: 'Büyükada\'nın Aya Nikola kıyısına adını veren Ayios Nikolaos Manastırı\'nın kilisesi 1852\'de çıkan bir yangında yandı. Kilise 1860\'ta yeniden onarıldı. Yakınında adanın Rum Ortodoks mezarlığı bulunuyor.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aya-paraskevi-buyukdere',
    ad: 'Büyükdere Aya Paraskevi Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.161903, 29.0452909),
    adres: 'Büyükdere, Sarıyer',
    ozet: 'Büyükdere\'de 1831\'de yapılan, ayazması ve okul binası olan Rum kilisesi.',
    hikaye: 'Büyükdere\'deki Ayia Paraskevi Kilisesi 1831\'de yapıldı. Bahçesinde bir ayazma, yani kutsal sayılan bir su kaynağı, yanında da bir okul binası var. 6-7 Eylül 1955 olaylarında büyük hasar gördü ve kısa süre sonra onarıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'balino-panayia-balat',
    ad: 'Balat Balino Panayia Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0358358, 28.9452555),
    adres: 'Balat, Fatih',
    ozet:
        'Balat\'ta tarihi 16. yüzyıla uzanan Meryem\'in Göğe Alınışı kilisesi.',
    hikaye: 'Halk arasında Valinos ya da Balino Panayia diye bilinen Kimisis Theotoku, yani Meryem\'in Göğe Alınışı Kilisesi\'nin bilinen tarihi 16. yüzyıla uzanıyor. 1730\'da yapılan bina 1833\'te yeniden inşa edildi ve 1992\'de restore edildi. Balat\'ın Rum mahallelerinden bugüne kalan kiliselerden biri.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hrisostomos-kalamis',
    ad: 'Kalamış Ayios İoannis Hrisostomos Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9766373, 29.0417243),
    adres: 'Kalamış, Kadıköy',
    ozet: 'Kalamış\'ta, yerinde bir Bizans kilisesi olduğu bilinen 19. yüzyıl Rum kilisesi.',
    hikaye: 'Kadıköy Kalamış\'taki kilise Aziz İoannis Hrisostomos\'a, yani "Altın Ağızlı" Yuhanna\'ya adanmış. Yerinde 1555\'e kadar ayakta kalan bir Bizans kilisesi olduğu anlatılıyor. Bugünkü yapının kitabesi yok; 19. yüzyılın ortasında temelden yenilendi, tarihi 1876 olarak veriliyor.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hristos-manastiri-kinaliada',
    ad: 'Kınalıada Hristos Manastırı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(40.9057062, 29.0502405),
    adres: 'Kınalıada, Adalar',
    ozet: 'Kınalıada\'nın tepesinde, geçmişi Bizans\'a uzanan ve 1807\'de İngiliz bombardımanından nasibini alan manastır.',
    hikaye: 'Kınalıada\'daki Hristos Manastırı\'nın geçmişi Bizans dönemine uzanıyor. Latin istilası sırasında zarar gördü; 1720, 1722 ve 1785\'te temelden onarıldı. 1807\'de adanın önüne demirleyen bir İngiliz filosunun açtığı ateşte hasar gördüğü anlatılıyor. Patrik IV. Germanos 1844\'te manastırı Heybeliada\'daki Ruhban Okulu\'na bağışladı. Son büyük onarımı 1906\'da yapıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aya-dimitrios-kurucesme',
    ad: 'Kuruçeşme Aya Dimitrios Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0611024, 29.0352725),
    adres: 'Kuruçeşme, Beşiktaş',
    ozet: 'Kuruçeşme\'de 1718 tarihli kitabesi olan, 1798\'de yeniden yapılan Rum kilisesi.',
    hikaye: 'Kuruçeşme\'deki Ayios Dimitrios Kilisesi\'nin en eski kitabesi 1718 tarihli. Kilise 1798\'de yeniden yapıldı, ayazması 1878\'de yenilendi. 1919\'da yandı ve 1940-1943 arasında onarıldı. Patrik Bartholomeos döneminde restore edilerek 1998\'de yeniden ibadete açıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'ayios-yani-kurucesme',
    ad: 'Kuruçeşme Ayios İoannis Prodromos Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0632963, 29.040409),
    adres: 'Kuruçeşme, Beşiktaş',
    ozet: 'Evliya Çelebi\'nin de andığı, bir dönem patrikliğe hizmet eden Vaftizci Yahya kilisesi.',
    hikaye: 'Vaftizci Yahya\'ya adanan bu kiliseden Evliya Çelebi 17. yüzyılda adını vermeden söz eder. Kitabesi yok. Patriğin yazlık konutuna yakın olduğu için bir dönem patrikliğin işlerini görmek için de kullanıldığı, 19. yüzyılın ilk yarısında bu önemini yitirdiği anlatılıyor. Patrik Bartholomeos döneminde restore edildi ve 2004\'te yeniden ibadete açıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aya-yorgi-yenikoy',
    ad: 'Yeniköy Aya Yorgi Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.1221094, 29.0694986),
    adres: 'Yeniköy, Sarıyer',
    ozet: '1604 tarihli kilise listesinde adı geçen, 1851\'de temelden yenilenen Yeniköy kilisesi.',
    hikaye: 'Yeniköy\'deki Ayios Yeoryios, yani Aya Yorgi Kilisesi\'nin adı 1604 tarihli Paterakis listesinde geçiyor; yani en az dört yüz yıldır burada bir kilise var. Bugünkü yapı 1851\'de temelden yenilendi. Kilise, Kudüs Rum Patrikhanesi\'ne bağlı bir vakfa ait.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gedikpasa-ermeni-protestan',
    ad: 'Gedikpaşa Ermeni Protestan Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0068963, 28.9667349),
    adres: 'Gedikpaşa, Fatih',
    ozet: 'İzin için yıllarca beklenen, 1921\'de açılan Ermeni Protestan kilisesi.',
    hikaye: 'Cemaatin ilk ahşap şapeli 1846\'da açıldı. 1880\'de bugünkü arsa alındı, ama kilise için 15 yıl izin çıkmadı. Cemaat ruhsatsız bir ahşap şapel yaptı; izin daha da gecikince orayı da bırakıp Eminönü\'ndeki Bible House binasında 1908\'de açılan şapelde toplandı. Ruhsat sonunda 6 Mayıs 1911\'de geldi. Birinci Dünya Savaşı yüzünden kilise ancak 1921\'de açılabildi. Bugün hâlâ kullanılıyor ve 2005\'te kültür varlığı olarak tescil edildi.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'panayia-uranon-edirnekapi',
    ad: 'Edirnekapı Panayia Rum Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0300931, 28.9395839),
    adres: 'Salmatomruk, Fatih',
    ozet: 'Edirnekapı\'da bir Bizans kilisesinin yerinde duran, 1583 listesinde adı geçen Meryem Ana kilisesi.',
    hikaye: 'Salmatomruk\'taki Panayia, yani Meryem Ana Kilisesi bir Bizans kilisesinin yerinde duruyor. Adı 1583 tarihli Tryphon listesinde geçiyor. Bugünkü bina 1834\'te yeniden yapıldı ve Patrik Bartholomeos döneminde restore edildi. Kariye\'ye birkaç dakikalık yürüme mesafesinde.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'alemdag-vakif-camii',
    ad: 'Alemdağ Vakıf Camii (eski Surp Nişan Kilisesi)',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0497361, 29.2363467),
    adres: 'Alemdağ, Çekmeköy',
    ozet: '1835\'te Ermeni kilisesi olarak açılan, sonra camiye dönüştürülen Alemdağ yapısı.',
    hikaye: 'Alemdağ\'daki yapı 15 Haziran 1835\'te Surp Nişan Ermeni Kilisesi olarak açıldı ve 1838\'de onarıldı. Köy halkının çoğu Ermeniydi; 1915\'te köy boşaltıldı ve buraya Balkanlardan gelen göçmenler yerleştirildi. Kilise daha sonra camiye çevrildi. Bakımsız kalınca halk arasında "Hayırsız Cami" diye anıldı ve kullanılmadı. 2000\'li yıllarda onarılıp Vakıf Camii adıyla yeniden ibadete açıldı.',
    kaynak: 'Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası; konum OpenStreetMap',
    not: 'Faal ibadet yeri; ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
];
