import 'package:latlong2/latlong.dart';

import '../../model/kultur_puani.dart';
import '../../model/mekan.dart';

// Elle tutulan veri: yerler bu dosyada elle eklenir ve düzeltilir.
// Hikâyeler kaynakların söylediğiyle sınırlı; koordinatlar kaynak alanındaki
// sayfalardan.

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
    not:
        'Ziyaret genelde 09.00 gibi başlar. Cuma namazından yarım saat önce '
        'kapanır, bir buçuk saat sonra yeniden açılır.',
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
    tur: MekanTuru.carsiPazar,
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
    tur: MekanTuru.carsiPazar,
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
    ucret:
        'T.C. vatandaşına 200 TL, yabancıya 15 €; 8-18 yaş ve 65 yaş üstü '
        'vatandaşa ücretsiz. (turkishmuseums.com, Aralık 2026)',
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
  Mekan(
    id: 'aya-irini',
    ad: 'Aya İrini',
    tur: MekanTuru.muze,
    konum: LatLng(41.00972, 28.98111),
    adres: 'Topkapı Sarayı Birinci Avlu, Cankurtaran, Fatih',
    ozet: 'Topkapı Sarayı\'nın dış avlusunda, hiç camiye çevrilmemiş Bizans kilisesi.',
    hikaye: '532\'deki Nika ayaklanmasında yandı, Justinianus döneminde yeniden yapılıp 548\'de bitirildi. İstanbul\'da camiye çevrilmeden ayakta kalan iki Bizans kilisesinden biri. Fetihten sonra Topkapı Sarayı\'nın içinde kaldı ve 1826\'ya kadar cephanelik olarak kullanıldı. Bugün müze ve konser salonu.',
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
    id: 'nuruosmaniye-camii',
    ad: 'Nuruosmaniye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.010234, 28.97054),
    adres: 'Çemberlitaş, Fatih',
    ozet: 'Osmanlı barokunun ilk anıtsal örneği; Kapalıçarşı\'nın kapısında.',
    hikaye: 'Yapımına 1748\'de I. Mahmud başladı, 1755\'te kardeşi III. Osman bitirdi ve cami onun adını aldı. Mimarı Simeon Kalfa, büyük bir sultan yapısının başına getirilen ilk gayrimüslim mimar. Kubbesi yaklaşık 25,4 metre çapında; İstanbul\'un en büyük üçüncü tarihî kubbesi.',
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
    id: 'buyuk-valide-han',
    ad: 'Büyük Valide Han',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.013806, 28.968417),
    adres: 'Mercan Cd., Kapalıçarşı ile Eminönü arası, Fatih',
    ozet: 'İstanbul\'un en büyük tarihî hanı; damından kent manzarası.',
    hikaye: 'Kösem Valide Sultan 1651\'de yaptırdı; gelirleri Üsküdar\'daki Çinili Camii\'ne gidiyordu. İstanbul\'un en büyük tarihî hanı. Kuzeydoğu köşesinde Bizans\'tan kalan İrene Kulesi\'nin kalıntısı var. Bugün yıpranmış durumda ama dükkânlar ve atölyeler hâlâ çalışıyor.',
    kaynak: 'Vikipedi (wikipedia.org)',
    not: 'Bina yıpranmış; dama çıkış ve ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'cagaloglu-hamami',
    ad: 'Cağaloğlu Hamamı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.01064, 28.975603),
    adres: 'Alemdar Mah., Fatih',
    ozet: 'I. Mahmud\'un 1741\'de Ayasofya\'ya gelir için yaptırdığı çifte hamam.',
    hikaye: 'Kapısındaki kitabeye göre I. Mahmud 1741\'de Ayasofya Camii\'ndeki kütüphanesine gelir sağlamak için yaptırdı. Kadınlar ve erkekler için ayrı bölümleri olan bir çifte hamam. Osmanlı İstanbul\'unda yapılan son büyük hamamlardan biri; bugün hâlâ hamam olarak çalışıyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (wikipedia.org)',
    not: 'Çalışan bir hamam; fiyatlar doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kalenderhane-camii',
    ad: 'Kalenderhane Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.013132, 28.960304),
    adres: 'Vefa, Fatih',
    ozet: 'Bozdoğan Kemeri\'nin dibinde, Bizans kilisesinden dönme cami.',
    hikaye: 'Yerinde önce bir Roma hamamı, sonra art arda üç kilise yapıldı; bugünkü yapı 12. yüzyılın sonundan. Büyük olasılıkla Theotokos Kyriotissa\'ya adanmıştı. Burada bulunan Assisili Francesco freskleri azizin bilinen en eski tasviri; şimdi Arkeoloji Müzeleri\'nde. 1746\'da camiye dönüştürüldü.',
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
    id: 'laleli-camii',
    ad: 'Laleli Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.01, 28.95667),
    adres: 'Laleli, Fatih',
    ozet: 'III. Mustafa\'nın 1760-1764\'te yaptırdığı barok sultan camii.',
    hikaye: 'III. Mustafa 1760\'ta başlattı, 1764\'te bitti; 1766 depreminden sonra onarıldı. Bir zaferin ardından değil, zafer öncesi yaptırılan bir sultan camii. Türbesinde III. Mustafa ve III. Selim yatıyor.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'tekfur-sarayi-muzesi',
    ad: 'Tekfur Sarayı Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(41.0337029, 28.940485),
    adres: 'Ayvansaray, Fatih',
    ozet: 'Kara surlarının köşesinde Bizans sarayı; sonradan çini atölyesi, bugün müze.',
    hikaye: '13. yüzyıl sonu ya da 14. yüzyıl başında Blahernai saray yapılarının parçası olarak yapıldı. 1719\'dan sonra yaklaşık yüz yıl burada İznik çinilerine benzeyen çiniler üreten bir atölye çalıştı. Onarımdan sonra müze olarak açıldı.',
    kaynak: 'Vikipedi (wikipedia.org); Kültür Envanteri (kulturenvanteri.com)',
    not: 'Açılış saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'edirnekapi-mihrimah-sultan-camii',
    ad: 'Edirnekapı Mihrimah Sultan Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(41.0292969, 28.9357281),
    adres: 'Karagümrük, Fatih',
    ozet: 'Mimar Sinan\'ın Mihrimah Sultan için surların dibinde yaptığı külliye.',
    hikaye: 'Kanuni\'nin kızı Mihrimah Sultan için Mimar Sinan\'ın 16. yüzyılda yaptığı külliye. Kentin en yüksek tepelerinden birinde, Edirnekapı\'da surların hemen içinde. Külliyede hamam, sıbyan mektebi, şadırvan, türbe ve hazire de var.',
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
    id: 'caferaga-medresesi',
    ad: 'Caferağa Medresesi',
    tur: MekanTuru.zanaatAtolyesi,
    konum: LatLng(41.0096169, 28.9789429),
    adres: 'Cankurtaran, Fatih',
    ozet: 'Mimar Sinan\'ın 1559 medresesi; 1989\'dan beri geleneksel el sanatları merkezi.',
    hikaye: 'Kanuni Sultan Süleyman döneminde Cafer Ağa\'nın isteğiyle Mimar Sinan 1559\'da yaptı. 1989\'da Türk Kültürüne Hizmet Vakfı medreseyi bir el sanatları merkezine dönüştürdü. Eski medrese odalarında ve bahçesinde hat, çini ve takı gibi sanatlar öğretiliyor, yapılıyor ve satılıyor. Avlusunda Türk yemekleri sunan bir lokanta da var.',
    kaynak: 'Vikipedi (wikipedia.org); OpenStreetMap katkıcıları (openstreetmap.org)',
    not: 'Açılış saatleri doğrulanmadı. Ustaları izlemenin serbest olup olmadığı kaynakta yazmıyor.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'istanbul-el-sanatlari-carsisi',
    ad: 'İstanbul El Sanatları Çarşısı',
    tur: MekanTuru.zanaatAtolyesi,
    konum: LatLng(41.0061586, 28.9804693),
    adres: 'Kabasakal Cad. No:7, Cankurtaran, Fatih',
    ozet: 'Cedid Mehmed Efendi Medresesi\'nde, her odasında başka bir geleneksel sanatın yapıldığı çarşı.',
    hikaye: 'Sultanahmet\'teki Cedid Mehmed Efendi Medresesi\'ni Türkiye Turing ve Otomobil Kurumu onardı; medrese 1987\'den beri bölgenin kültür ve sanat merkezi olarak ziyaretçilere açık. Her odada başka bir sanat yapılıyor: hat, tezhip, ebru, çini, kâğıt telkari, kumaş boyama, Türk sanat bebekleri ve porselen boyama bunlardan bazıları.',
    kaynak: 'Türkiye Turing ve Otomobil Kurumu (turing.tr); OpenStreetMap katkıcıları (openstreetmap.org)',
    not: 'Açılış saatleri doğrulanmadı. Ustaları izlemenin serbest olup olmadığı kaynakta yazmıyor.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
];
