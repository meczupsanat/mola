import 'package:latlong2/latlong.dart';

import '../model/kultur_puani.dart';
import '../model/mekan.dart';
import 'ornek_mekanlar.dart';

// Bu dosyayı tool/veri/veri.py üretir; elle değiştirmeyin.
//
// İki pilot bölgenin, Kültür Kriteri'nden 8 ve üzeri alan yerleri.
// Koordinatlar ve bilgiler Kültür Envanteri sayfalarından (15 Aralık 2026).
// Hikâyeler kaynakların söylediğiyle sınırlı tutuldu; sesli metinler
// yazılırken genişletilecek.

/// Gaziantep Kale civarına eklenen yerler (örnek beş yerin üstüne).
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
    not: 'Restorasyonda; ziyaret durumu doğrulanacak.',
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
    ad: 'Gaziantep Savunması ve Kahramanlık Panorama Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.066383, 37.383267),
    ozet:
        'Kurtuluş Savaşı\'ndaki Antep savunmasını resim, heykel ve '
        'maketlerle anlatan müze.',
    hikaye:
        'Müze, Kurtuluş Savaşı sırasında Antep halkının şehri savunmasını '
        'anlatır. Resimler, heykeller ve maketlerle kurulan sergi, şehre '
        '"Gazi" unvanının verilmesine giden direnişi canlandırır. Müzeyi '
        'Gaziantep Büyükşehir Belediyesi yaptırdı.',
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
];

/// Haritada görünen bütün pilot yerleri.
final List<Mekan> pilotMekanlar = [
  ...ornekMekanlar,
  ...gaziantepEkleri,
  ...tarihiYarimadaMekanlari,
];

/// Kriterden 6-7 alıp elle bakılacak yerler; haritaya henüz girmez.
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

const List<ElleBakilacak> elleBakilacaklar = [
  ElleBakilacak(
    id: 'emir-ali-hani',
    ad: 'Emir Ali Hanı',
    konum: LatLng(37.062477341, 37.385862147),
    neden: 'Yapanı ve tarihi bilinmiyor, 1741 onarım, 1822 yeniden yapım; büyük kısmı kullanılamaz.',
  ),
  ElleBakilacak(
    id: 'tuz-hani',
    ad: 'Tuz Hanı',
    konum: LatLng(37.0603523, 37.3864975),
    neden: '17. yüzyıl hanı; sayfada başka bilgi yok.',
  ),
  ElleBakilacak(
    id: 'yuzukcu-hani',
    ad: 'Yüzükçü Hanı',
    konum: LatLng(37.0636902, 37.3851051),
    neden: '18. yüzyıl hanı; kitabeli taç kapısı var, başka bilgi yok.',
  ),
  ElleBakilacak(
    id: 'naib-hamami',
    ad: 'Naib Hamamı',
    konum: LatLng(37.0676498, 37.3834),
    neden: '16. yüzyılın başı; kullanım durumu yazmıyor.',
  ),
  ElleBakilacak(
    id: 'mecidiye-han',
    ad: 'Mecidiye Han',
    konum: LatLng(37.0606041, 37.3873215),
    neden: '1756 kayıtlarında Nakip Hanı; iki cephesi dükkânlı; restorasyon bekliyor.',
  ),
  ElleBakilacak(
    id: 'budeyri-hani',
    ad: 'Büdeyri Hanı',
    konum: LatLng(37.0655174, 37.3846359),
    neden: '1900\'lerin başı, 2004 restorasyonu; bugünkü kullanımı yazmıyor.',
  ),
  ElleBakilacak(
    id: 'kurkcu-han',
    ad: 'Kürkçü Han',
    konum: LatLng(41.013295, 28.970067),
    neden: '15. yüzyıl hanı; sayfada başka bilgi yok.',
  ),
  ElleBakilacak(
    id: 'serefiye-sarnici',
    ad: 'Şerefiye Sarnıcı',
    konum: LatLng(41.007392458, 28.972399525),
    neden:
        'Binbirdirek\'te sarnıç; tarih ve yapan yazmıyor; ışık gösterisi var.',
  ),
];
