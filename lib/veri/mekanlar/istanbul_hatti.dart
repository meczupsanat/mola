import 'package:latlong2/latlong.dart';

import '../../model/kultur_puani.dart';
import '../../model/mekan.dart';

// Elle tutulan veri: tool/veri/veri.py ile yeniden üretmeyin, eklemeler silinir.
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
    tur: MekanTuru.tarihiAlan,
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
];
