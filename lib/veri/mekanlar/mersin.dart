import 'package:latlong2/latlong.dart';

import '../../model/kultur_puani.dart';
import '../../model/mekan.dart';

// Elle tutulan veri: yerler bu dosyada elle eklenir ve düzeltilir.
// Hikâyeler kaynakların söylediğiyle sınırlı; koordinatlar kaynak alanındaki
// sayfalardan.

/// Mersin şehir merkezinin yerleri (18 Aralık 2026).
final List<Mekan> mersinMekanlari = [
  Mekan(
    id: 'mersin-arkeoloji-muzesi',
    ad: 'Mersin Arkeoloji Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.781478, 34.601335),
    ozet:
        'Yumuktepe\'den Soli\'ye, Mersin\'in binlerce yıllık buluntuları tek '
        'çatı altında.',
    hikaye:
        'Müze 1978\'de kuruldu ve ilk olarak Halkevi binasında açıldı. '
        'Bugünkü binası 18 Mayıs 2017\'de açıldı. Bir zaman tünelinde '
        'Paleolitik dönemden başlayan eserler sergileniyor; Yumuktepe, Soli '
        've Elaiussa Sebaste buluntuları bunların arasında.',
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
    id: 'mersin-deniz-muzesi',
    ad: 'Mersin Deniz Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.781041, 34.600065),
    ozet:
        'Türkiye\'nin dördüncü deniz müzesi, Arkeoloji Müzesi\'nin hemen '
        'yanında.',
    hikaye:
        'Yapımı 16 Eylül 2009\'da başladı, müze 14 Temmuz 2011\'de açıldı. '
        'Türkiye\'nin dördüncü deniz müzesidir. Ana salonda Çaka Bey, Umur '
        'Bey, Piri Reis ve Cezayirli Gazi Hasan Paşa\'nın portreleri var; '
        'etkileşimli salonda Hamidiye, Yavuz ve Nusret gemileri üzerine '
        'filmler izlenebilir.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yumuktepe-hoyugu',
    ad: 'Yumuktepe Höyüğü',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.80077, 34.604941),
    ozet:
        'Şehrin içinde, Neolitik çağdan Bizans\'a kadar yerleşim görmüş '
        'höyük.',
    hikaye:
        'Yumuktepe, Neolitik dönemden Bizans ve Orta Çağ\'a kadar katman '
        'katman yerleşim görmüş bir höyüktür. İlk kazıları 1936-1938 '
        'yıllarında John Garstang yaptı; daha sonra Veli Sevin ve Isabella '
        'Caneva kazıları sürdürdü. 1936\'da şehrin dışında kalan höyük bugün '
        'Toroslar\'ın yapıları arasında kalıyor.',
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
    id: 'mersin-ataturk-evi',
    ad: 'Atatürk Evi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.794948, 34.626615),
    ozet: 'Atatürk\'ün 1925\'te Latife Hanım\'la on bir gün kaldığı konak.',
    hikaye: 'Konağı 1887\'de Almanya\'nın Mersin konsolosu H. Christman, Mersinli Mavromatı ailesine damat olduğu sırada 1.270 metrekarelik bir arsaya yaptırdı; o yıllarda Krizman Konağı diye anılırdı. 20 Ocak 1925\'te Mersin\'e gelen Mustafa Kemal Paşa ve eşi Latife Hanım\'a tahsis edildi; ikisi burada on bir gün kaldı. Sonra Tahinci ailesi satın aldı ve bir süre Tahinci Konağı diye anıldı; 1972\'de Toros Koleji adlı özel okul oldu. 1983\'te devlet satın aldı ve restorasyondan sonra 12 Ekim 1992\'de Atatürk ve Millî Mücadele müzesi olarak açıldı. Alt katta Atatürk\'ün Mersin gezilerinde çekilmiş fotoğraflar, belgeler ve Anıtkabir\'den getirilen 22 kişisel eşyası, üst katta salona açılan yedi odada etnografik eserler sergileniyor.',
    kaynak: 'Vikipedi (wikipedia.org); Kültür ve Turizm Bakanlığı',
    ucret: 'Ücretsiz (muze.gov.tr).',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-kent-tarihi-muzesi',
    ad: 'Mersin Kent Tarihi Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.8, 34.62833),
    ozet: 'Yaklaşık 150 yıllık cumbalı bir evde Mersin\'in şehir hafızası.',
    hikaye:
        'Mustafa Erim\'in onarıp açtığı özel bir müzedir; 4 Eylül 2010\'da '
        'açıldı. Atatürk\'ün Mersin ziyaretlerinin fotoğrafları, Yumuktepe '
        'belgeleri, 70 okulun tarihî belgeleri ve Kurtuluş Savaşı\'nda '
        'Fransız işgaline karşı direnişe dair belgeler sergileniyor.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    kapali: true,
    kapaliNedeni:
        'Google Haritalar\'da kalıcı olarak kapalı görünüyor; yeniden '
        'açılıp açılmayacağı bilinmiyor (23 Aralık 2026).',
  ),
  Mekan(
    id: 'mersin-ulu-camii',
    ad: 'Mersin Ulu Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.796838, 34.629618),
    ozet: 'Atatürk Parkı\'nın kuzeyinde, iki minareli büyük cami.',
    hikaye:
        'İlk cami 1898\'de Abdülkadir Seydavi\'nin de aralarında bulunduğu '
        'Mersin ileri gelenlerince Yeni Cami adıyla yapıldı. 1970\'lerde '
        'yeniden yapılıp Ulu Cami adını aldı; yeni yapı 1979\'da tamamlandı. '
        'Üç bin kişilik bir harimi var.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'sen-antuan-kilisesi',
    ad: 'Sen Antuan Katolik Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.80114, 34.634251),
    ozet:
        'Uray Caddesi\'nde, Abdülmecid\'in fermanıyla yapılan 19. yüzyıl '
        'kilisesi.',
    hikaye:
        'Kilisenin yapımına 1853\'te karar verildi; Sultan Abdülmecid\'in '
        'fermanı 18 Eylül 1855 tarihlidir. Kiliseyi Kapuçin rahipleri '
        'işletiyor. Bugün Anadolu Apostolik Vikaryası\'nın eş katedrali.',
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
    id: 'mersin-ortodoks-kilisesi',
    ad: 'Mersin Ortodoks Kilisesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.793159, 34.624674),
    ozet:
        'Suriye ve Lübnan\'dan gelen Hristiyanların 1870\'te yaptırdığı '
        'Ortodoks kilisesi.',
    hikaye:
        'Kilise 1870\'te, Osmanlı döneminde, Suriye ve Lübnan\'dan Mersin\'e '
        'göç eden Hristiyanlar tarafından yaptırıldı. Bugün Antakya Rum '
        'Ortodoks Patrikliği\'ne bağlıdır. Yapıdaki yazıt kiliseyi Başmelek '
        'Mikail\'e adar; bazı kaynaklar Cebrail\'i de anar.',
    kaynak: 'Vikipedi (Mersin Ortodoks Kilisesi)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-opera',
    ad: 'Mersin Devlet Opera ve Balesi',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(36.793747, 34.62493),
    ozet: '1946\'da Halkevi olarak açılan binada opera ve bale sahnesi.',
    hikaye:
        'Mersin Halkevi 1933\'te kuruldu; bugünkü binası 29 Ekim 1946\'da '
        'açıldı. Tiyatrosu, konser salonu, derslikleri ve atölyeleriyle '
        'düşünülmüştü. Halkevleri 1951\'de kapanınca bir kanadı sinema, '
        'kalanı kütüphane ve kız meslek okulu oldu; bir süre Mersin '
        'Arkeoloji Müzesi\'ne de ev sahipliği yaptı. 1977\'de Kültür '
        'Bakanlığı\'na devredildi. Bugün büyük salonunda Mersin opera ve '
        'balesi sahneleniyor; Mersin Uluslararası Müzik Festivali\'nin '
        'gösterilerinin çoğu da burada yapılıyor.',
    kaynak: 'Vikipedi (Mersin Halkevi)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'nusratiye-camii',
    ad: 'Nusratiye Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8003311, 34.6330414),
    adres: 'Cami Şerif Mah., Akdeniz',
    ozet:
        'Maruni Hristiyanların kilise olarak yaptığı, sonra camiye dönen yapı.',
    hikaye: 'Yapı 1876\'da Maruni Hristiyanlar tarafından kilise olarak yapıldı ve 1952\'ye kadar kilise olarak kullanıldı. 1985\'te camiye dönüştürüldü.',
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
    id: 'muftu-camii-mersin',
    ad: 'Müftü Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7886238, 34.6159248),
    adres: 'Turgut Reis Mah., Akdeniz',
    ozet: 'Müftü Emin Efendi\'nin 1884\'te cami ve medrese olarak yaptırdığı yapı.',
    hikaye: 'Cami ve medreseyi 1884\'te Müftü Emin Efendi yaptırdı. Mihrabı 19. yüzyıl sonu üslubunda süslü ve üzerinde bir tuğra var. Vakıflar Genel Müdürlüğü 2007\'de onardı.',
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
    id: 'tutuncuzade-konagi',
    ad: 'Tütüncüzade Konağı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7995262, 34.6307297),
    adres: 'Cami Şerif Mah., Akdeniz',
    ozet: 'Ligor Usta\'nın 1900-1905\'te yaptığı konak; restorasyonda.',
    hikaye: 'Konağı Ligor Usta 1900-1905 yıllarında Kayserili İskitoğlu ailesi için yaptı. Mübadeleden sonra Giritli mübadil Tütüner ailesinin evi oldu. Restorasyondan sonra kültür etkinliklerine açılması bekleniyor.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Restorasyonda; ziyarete açık olup olmadığı doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-deniz-feneri',
    ad: 'Mersin Deniz Feneri',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.78464, 34.6186501),
    adres: 'Piri Reis Mah., Yenişehir',
    ozet: 'Fransızların 1880\'de yaptığı, 1955\'te onarılan deniz feneri.',
    hikaye: 'Bugünkü feneri 1880\'de Fransızlar yaptı; 1955\'te onarıldı. Kültür Envanteri erişilebilir olarak listeliyor; içine girilip girilmediği doğrulanmadı.',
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
    id: 'soli-pompeiopolis',
    ad: 'Soli Pompeiopolis Antik Kenti',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.743087, 34.539277),
    adres: 'Viranşehir Mah., Mezitli',
    ozet: 'Sütunlu caddesi ve antik limanıyla Kilikya\'nın liman kenti.',
    hikaye: 'Soli\'yi MÖ 700 dolaylarında Rodoslu Yunanlar kurdu. Pompeius MÖ 68\'den sonra kenti korsanlara karşı deniz üssü yaptı ve kent onun adıyla Pompeiopolis oldu. Kuzey kapısından limana inen sütunlu caddede 41 sütun ayakta, 33\'ünün başlığı duruyor. Liman Hadrianus döneminde genişletildi.',
    kaynak: 'Turkish Archaeological News (turkisharchaeonews.net); Kültür Envanteri (kulturenvanteri.com)',
    not:
        'Alan çitle çevrili olabilir; ziyaret durumu ve saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'aratos-anit-mezari',
    ad: 'Aratos\'un Anıt Mezarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.745626, 34.539969),
    adres: 'Viranşehir Mah., Mezitli',
    ozet: 'Solili şair ve gökbilimci Aratos\'a atfedilen Helenistik mezar.',
    hikaye: 'Mezar, Phaenomena\'nın yazarı Solili şair ve gökbilimci Aratos\'a (MÖ 315-240 dolayları) atfediliyor. 19. yüzyıl gezginleri onu \'Aratos\'un Mezarı\' diye kaydetti. 2020\'de kazı başladı; 2021\'de düşmüş bloklar kaldırılınca doğu-batı yönlü bir giriş koridoru ortaya çıktı.',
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
    id: 'mersin-dikilitas',
    ad: 'Dikilitaş',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8512077, 34.6573982),
    adres: 'Eski Pompeiopolis-Tarsus Roma yolu, Akdeniz',
    ozet: 'Eski Roma yolunun kenarında 15 metrelik kabaca yontulmuş taş anıt.',
    hikaye: 'Yaklaşık 15 metre yüksek, 4 metre geniş ve 2 metre kalın, üzerinde kabartma olmayan kaba yontma bir taş. Asur kralı Sanherib\'in zafer anıtı olduğu düşünülüyor; bu bir varsayım, kesin değil.',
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
    id: 'hanri-atat-evi',
    ad: 'Hanri Atat Evi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7928581, 34.6218338),
    adres: 'Kültür Mah., Akdeniz',
    ozet: 'Mersin\'in köklü Atat ailesinin evi; onarılıp restoran oldu.',
    hikaye: 'Ev, Mersin\'in eski ailelerinden Atat ailesine aitti. Onarıldıktan sonra restorana dönüştürüldü. Levanten Mersin\'in sivil mimarisinden bir örnek.',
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
    id: 'karaduvar-su-kemeri',
    ad: 'Karaduvar Su Kemeri',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8106117, 34.6961098),
    adres: 'Karaduvar, Akdeniz',
    ozet: 'Antik Anchiale kentinden bugüne kalan tek yapı.',
    hikaye: 'Kilikya\'daki antik Anchiale kentinin su kemeri. Kentten bugüne ayakta kalan tek yapı bu. Mersin\'in doğusunda, Karaduvar\'da.',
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
    id: 'ingiliz-yag-fabrikasi',
    ad: 'İngiliz Yağ Fabrikası',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.810706, 34.647005),
    adres: 'Üçocak, Akdeniz',
    ozet: '1853\'te kurulan, Mersin\'in pamuk ve yağ çağının fabrikası.',
    hikaye: 'İngiliz kökenli Levanten Bay Gold 1853\'te kurdu; Amerikan İç Savaşı sırasında üretime başladı. 1910\'da Whittal şirketinin başında olduğu bir İngiliz şirketi yeniledi. 28 Temmuz 1916\'da bir savaş gemisi tarafından bombalandı. Cumhuriyet\'ten sonra Turyağ, ardından Ziraat Bankası işletti; İkinci Dünya Savaşı\'nda Deniz Astsubay Okulu buraya taşındı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Bugünkü kullanımı ve içinin gezilip gezilemediği doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'hz-hidir-turbesi-mersin',
    ad: 'Hz. Hıdır Türbesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8054733, 34.6084404),
    adres: 'Turunçlu, Toroslar',
    ozet: 'Toroslar\'da, Hızır\'a adanmış bir türbe.',
    hikaye: 'Kültür Envanteri\'nde Toroslar\'ın Turunçlu bölgesinde kayıtlı bir türbe. Hızır\'a adanan yerler Anadolu\'da bolluk ve yardım dileklerinin uğrak noktasıdır.',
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
    id: 'mugdat-dede-turbesi',
    ad: 'Muğdat Dede Türbesi',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7827873, 34.6008186),
    adres: 'Gazi Mah., Yenişehir',
    ozet: 'Mikdad el-Esved adıyla da bilinen, Yenişehir\'de bir türbe.',
    hikaye: 'Mikdad el-Esved Türbesi adıyla da kayıtlı. Yanında hazire, mezar taşları ve kitabeler bulunan Osmanlı dönemi bir türbe; Yenişehir\'in Gazi Mahallesi\'nde.',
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
    id: 'ciftlikkoy-eski-camii',
    ad: 'Çiftlikköy Eski Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7781219, 34.5398064),
    adres: 'Çiftlikköy, Yenişehir',
    ozet: 'Çiftlikköy\'de, haziresi ve kitabeleriyle Osmanlı dönemi bir cami.',
    hikaye: 'Kültür Envanteri\'nde Osmanlı dönemine ait, haziresi, mezar taşları ve kitabeleri olan bir cami olarak kayıtlı. Şehir büyümeden önceki Çiftlikköy\'ün izlerinden biri.',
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
    id: 'emirler-oren-yeri',
    ad: 'Emirler Ören Yeri',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8330154, 34.5056419),
    adres: 'Yenişehir',
    ozet: 'Helenistik, Roma ve Bizans dönemlerinden bir yerleşim kalıntısı.',
    hikaye: 'Mersin\'in 13 kilometre kuzeyinde, Toros Dağları\'nın güney yamacında, Emirler köyünün yakınındadır; kente yukarıdan bakan bir seyir yeri gibidir. Orman Bölge Müdürlüğü burada piknik alanı yaparken bulunan eski eserler, o güne kadar bilinmeyen bir antik yerleşimi ortaya çıkardı. Kurtarma kazısında temel izleri, işlikler, iki yanında kanal olan antik bir yol, toplu mezar alanı, lahitler ve bir sarnıç bulundu; yerleşim Helenistik, Roma ve erken Bizans dönemlerinden. Orman Genel Müdürlüğü\'nün ahşap bir binadaki küçük müzesinde böcek, kelebek ve kuş türleri sergileniyor; 5 kilometrelik bir yürüyüş parkuru da var.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); Vikipedi (wikipedia.org)',
    not: 'Alanın durumu ve ziyaret koşulları doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-ataturk-parki',
    ad: 'Atatürk Parkı (Mersin)',
    tur: MekanTuru.dogaAlani,
    konum: LatLng(36.79447, 34.62865),
    adres: 'Camiişerif, Akdeniz',
    ozet: 'Limanla eski marina arasında, 1,2 km boyunca denize uzanan sahil parkı.',
    hikaye: '1950\'lerde liman için yapılan taramada doldurulan arazinin üzerinde. Yaklaşık 16 hektar; denize paralel 1.200 metreden uzun. Girişte, II. Dünya Savaşı\'nda batan Refah gemisi ile Ertuğrul Fırkateyni için yapılmış Refah Şehitleri Anıtı var. Sahil parkı buradan güneybatıya yaklaşık 7 km daha sürer.',
    kaynak: 'Vikipedi (wikipedia.org)',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-balik-pazari',
    ad: 'Tarihî Mersin Balık Pazarı',
    tur: MekanTuru.carsiPazar,
    konum: LatLng(36.7967529, 34.6279831),
    adres: 'Çankaya, Akdeniz',
    ozet:
        'Mersin\'in tarihî çarşı dokusunda Osmanlı döneminden bir pazar yeri.',
    hikaye: 'Kültür Envanteri\'nde Osmanlı dönemine ait bir pazar yeri olarak kayıtlı. Mersin\'in eski çarşı bölgesinde, Atatürk Parkı\'na yürüme mesafesinde.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    not: 'Pazar günleri ve saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'yenisehir-akm-mersin',
    ad: 'Yenişehir Atatürk Kültür Merkezi',
    tur: MekanTuru.sanatSahne,
    konum: LatLng(36.80444, 34.5875),
    adres: '13. Cadde, Yenişehir',
    ozet: '1.500 kişilik büyük salonu ve bale salonuyla Mersin\'in sahne merkezi.',
    hikaye: 'Ekim 2014\'te açıldı. 1.500 kişilik büyük salonu orkestra çukuru ve 29 metrelik sahne kulesiyle, 500 kişilik bale salonu ve 500 kişilik konferans salonu var. Mersin Halkevi ve Kongre ve Sergi Sarayı ile birlikte kentin kültür etkinliklerinin yapıldığı yerlerden.',
    kaynak: 'Vikipedi (wikipedia.org)',
    not: 'Program doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-su-muzesi',
    ad: 'Mersin Su Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(36.8141, 34.6045),
    adres: 'Toroslar',
    ozet: 'Kentin eski su dağıtım merkezinde kurulan müze.',
    hikaye: 'Müze, kentin eski su süzme ve dağıtım binasında. O yıllarda Mersin\'in suyu Müftü (Efrenk) Çayı\'ndan geliyordu. Tesis Belediye Başkanı Mithat Toroğlu döneminde 1936-1938\'de kuruldu ve Mersin\'in kurtuluş gününün ertesi günü, 5 Ocak 1939\'da açıldı; 80 bin kişiye yetecek biçimde planlanmıştı. Kent hızla büyüdü, 1984\'te Berdan Irmağı\'ndan su getirilince eski tesis yaklaşık 30 yıl boş kaldı. İki yıllık onarımdan sonra 21 Nisan 2016\'da müze olarak açıldı ve aynı yıl Tarihi Kentler Birliği ödülünü aldı. Zemin kattaki filtre havuzlarını, klorlama odasını, bodrumdaki semtlere giden ana boruları ve vanaları görebilirsiniz; sistem hâlâ çalışır durumda. Ziyaret ücretsiz.',
    kaynak: 'Vikipedi; konum Kahve Tabela · Türkiye Kültürel Miras Atlası',
    not: 'Ziyaret saatleri doğrulanmadı.',
    puan: KulturPuani(
      derinlik: 1,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 1,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'dondurmaci-halil',
    ad: 'Dondurmacı Halil',
    tur: MekanTuru.molaNoktasi,
    konum: LatLng(36.7945217, 34.6244982),
    adres: 'Silifke Caddesi, Kiremithane Mah., Akdeniz, Mersin',
    ozet:
        '1960\'tan beri Silifke Caddesi\'nde cezerye, kerebiç ve dondurma yapan köklü Mersin dükkânı.',
    hikaye:
        'Halil Kürek\'in sokaklarda limonata, dondurma ve cezerye satarak başladığı yolculuk 1960\'ta Silifke Caddesi\'ndeki dükkânıyla kalıcı hâle geldi. Cezeryesi, kerebiçi ve dondurmasıyla Mersin\'in kent belleğinde yer eden Halil Usta, Kıbrıs Harekâtı sırasında çıkarma gemilerine binen askerlere yaptığı destekle de anılır. Dükkân bugün de Kiremithane Mahallesi\'nde aynı geleneği sürdürüyor.',
    kaynak:
        'Kültür Envanteri / MuseConnect (museconnect.art); Sabah (sabah.com.tr); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'gulnar-oteli-gastronomi-konagi',
    ad: 'Gülnar Oteli Gastronomi Konağı',
    tur: MekanTuru.molaNoktasi,
    kamuTesisi: true,
    konum: LatLng(36.7989563, 34.6298560),
    adres: 'Cami Şerif Mah., 5226. Sok. No: 6, Akdeniz, Mersin',
    ozet:
        'Mersin Büyükşehir Belediyesi\'nin tarihî taş konakta işlettiği, Michelin Bib Gourmand ödüllü yöresel mutfak konağı.',
    hikaye:
        'Mersin Büyükşehir Belediyesi tarafından restore edilerek Denizkızı Turizm A.Ş. bünyesinde açılan tarihî Gülnar Oteli, bugün Mersin ve Hatay mutfağının yöresel yemeklerini sunan bir gastronomi konağı. Taş duvarlı ve yüksek tavanlı yapıda mutfak bölümünün yanı sıra sergi, atölye ve yerel tohum bankası da yer alıyor. Konak, Aralık 2026\'da Michelin Rehberi tarafından uygun fiyatlı nitelikli mutfaklara verilen Bib Gourmand ödülüne layık görüldü.',
    kaynak:
        'Mersin Büyükşehir Belediyesi (mersin.bel.tr); Denizkızı Turizm A.Ş. (denizkizi.com.tr); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'denizden-restoran-mersin',
    ad: 'Denizden Restoran',
    tur: MekanTuru.molaNoktasi,
    kamuTesisi: true,
    konum: LatLng(36.7795287, 34.5951260),
    adres: 'İnönü Mah., Adnan Menderes Blv. No: 25, Yenişehir, Mersin',
    ozet:
        'Mersin Büyükşehir Belediyesi\'nin Yenişehir sahilindeki sosyal tesis restoranı.',
    hikaye:
        'Mersin Büyükşehir Belediyesi iştiraki Denizkızı Turizm A.Ş. tarafından Adnan Menderes Bulvarı üzerinde, deniz kıyısında işletilen belediye sosyal tesisi. Uygun fiyatlı ve denetlenen menüsüyle sahil yürüyüşünde dinlenme ve yemek molası için kamuya açık bir durak.',
    kaynak:
        'Denizkızı Turizm A.Ş. (denizkizi.com.tr); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 0,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
  ),
  Mekan(
    id: 'yoreden-kafe-mersin',
    ad: 'Yöreden Kafe',
    tur: MekanTuru.molaNoktasi,
    kamuTesisi: true,
    konum: LatLng(36.7757791, 34.5795176),
    adres: 'Dumlupınar Mah., Adnan Menderes Blv. No: 31, Yenişehir, Mersin',
    ozet:
        'Kültür Parkı sahil hattında Mersin Büyükşehir Belediyesi\'nin işlettiği sosyal tesis kafesi.',
    hikaye:
        'Mersin Büyükşehir Belediyesi iştiraki Denizkızı Turizm A.Ş. tarafından Yenişehir Kültür Parkı kıyısında işletilen belediye kafesi. Sahil yürüyüş yolu üzerinde dinlenmek ve yerel ürünlerle mola vermek için kamuya açık bir durak.',
    kaynak:
        'Mersin Büyükşehir Belediyesi (mersin.bel.tr); Denizkızı Turizm A.Ş. (denizkizi.com.tr); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 0,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 1,
      ozgunluk: 0,
    ),
  ),
  Mekan(
    id: 'memos-tantuni-mersin',
    ad: 'Memoş Tantuni (Merkez)',
    tur: MekanTuru.molaNoktasi,
    elleOnayli: true,
    konum: LatLng(36.7891295, 34.6164215),
    adres: 'Turgutreis Mah., Silifke Cad. No: 154/A, Akdeniz, Mersin',
    ozet:
        '1964\'te Büyük Hamam Sokağı\'nda kurulan köklü Mersin tantunicisinin Akdeniz merkez dükkânı.',
    hikaye:
        'Hasan Tahsin Yelkenaç 1964 yılında Mersin\'in tarihî Büyük Hamam Sokağı\'ndaki küçük bir dükkânda işe başladı. 1979\'da oğulları Cengiz ve Mehmet Can\'ın katılmasıyla dükkân, müşterilerin Mehmet Can\'a taktığı "Memoş" lakabıyla anılır oldu. Zamanla farklı illere yayılan markanın MOLA haritasında yalnızca Mersin merkezdeki köklü Silifke Caddesi dükkânı yer alır.',
    kaynak:
        'Memoş Tantuni resmî sitesi (memostantuni.com); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 1,
      hikayeGucu: 2,
      ozgunluk: 0,
    ),
  ),
  Mekan(
    id: 'mersin-gari',
    ad: 'Mersin Garı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8031917, 34.6338388),
    adres: 'Yeni Mah., İstiklal Caddesi, Akdeniz, Mersin',
    ozet:
        'Adana–Mersin demiryolunun 1886\'da açılan son istasyonu; bugünkü binası 1955 yapımı.',
    hikaye:
        'Adana–Mersin demiryolunun bitiş noktası olan ilk gar binası Mersin–Tarsus–Adana Demiryolu Şirketi (MTA) tarafından yaptırılıp 2 Ağustos 1886\'da hizmete girdi. Hat 1906\'da Bağdat Demiryolları Şirketi\'ne geçti; 27 Nisan 1933\'te TCDD tarafından satın alındı. Bugün ayakta olan modern gar binası TCDD tarafından inşa edilip 1955 yılında açıldı.',
    kaynak:
        'Vikipedi (wikipedia.org); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    not:
        'Hızlı tren çalışmaları nedeniyle tren seferleri dönemsel olarak durduruldu; gar binası dışarıdan görülebilir.',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-yogurt-pazari',
    ad: 'Yoğurt Pazarı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7987720, 34.6291870),
    adres: 'Cami Şerif Mah., Akdeniz, Mersin',
    ozet:
        '1829–1830\'da kurulan, Mersin\'in bilinen en eski meydanı ve ilk ticaret noktası.',
    hikaye:
        'Yerel tarih araştırmalarına göre 1829–1830 yıllarında Tarsus Alaybeyi Derviş Mehmet Ağa\'nın çalılıkları temizletip düzleterek oluşturduğu Yoğurt Pazarı, Mersin\'in bilinen en eski meydanı ve ilk ticaret alanıdır. Doğu yönü Eski Cami\'nin bulunduğu Bezmialem Valide Sultan Vakfı arazisine komşuydu. Bugün hâlâ eski çarşı dokusunun ortasında kent belleğini taşır.',
    kaynak:
        'Yumuktepe Mersin Tarih Arşivi (H. Şinasi Develi, yumuktepe.com); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'mersin-tas-bina',
    ad: 'Taş Bina',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.7953024, 34.6274566),
    adres: 'Çankaya Mah., Atatürk Caddesi, Akdeniz, Mersin',
    ozet:
        '1900\'lerin başından kalma eski Büyükşehir Belediye binası; Kent Müzesi\'ne dönüştürülüyor.',
    hikaye:
        'Atatürk Caddesi üzerinde yükselen tarihî Taş Bina, 1900\'lü yılların başından bu yana Mersin\'in simge yapılarından biridir ve uzun yıllar Mersin Büyükşehir Belediyesi hizmet binası olarak kullanıldı. Mersin Büyükşehir Belediyesi yapının özgün taş dokusunu koruyarak restorasyonunu başlattı ve yapıyı sergi salonları ile Mersin Kent Müzesi\'ne dönüştürüyor.',
    kaynak:
        'Mersin Büyükşehir Belediyesi (mersin.bel.tr); DHA; konum OpenStreetMap katkıcıları (openstreetmap.org)',
    kapali: true,
    kapaliNedeni:
        'Mersin Büyükşehir Belediyesi tarafından Kent Müzesi\'ne dönüştürülmek üzere restore ediliyor; ziyarete açıldığına dair resmî duyuru henüz doğrulanmadı (30 Aralık 2026).',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'karamancilar-konagi',
    ad: 'Karamancılar Konağı',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(36.8006838, 34.6340086),
    adres: 'Cami Şerif Mah., Uray Cad. No: 16, Akdeniz, Mersin',
    ozet:
        'Uray Caddesi\'nde 19. yüzyıl sivil mimari örneği; Mersin Mutfak Kültürü Evi olarak restore ediliyor.',
    hikaye:
        'Eski Mersin\'in tarihî çekirdeği Uray Caddesi üzerinde bulunan Karamancılar Konağı, 19. yüzyıldan kalma yaklaşık 2.300 metrekarelik bir sivil mimari örneğidir. 2017\'de kamulaştırılan iki bloklu konak, Mersin Büyükşehir Belediyesi tarafından "Karamancılar Konağı Mersin Mutfak Kültürü Evi" olarak restore ediliyor; tamamlandığında Kuvayi Milliye ve Mutfak Kültürü sergileriyle atölyelere ev sahipliği yapması planlanıyor.',
    kaynak:
        'Mersin Büyükşehir Belediyesi (mersin.bel.tr); Arkitera (arkitera.com); konum OpenStreetMap katkıcıları (openstreetmap.org)',
    kapali: true,
    kapaliNedeni:
        'Mersin Büyükşehir Belediyesi tarafından Mersin Mutfak Kültürü Evi olarak restore ediliyor; ziyarete açıldığına dair resmî duyuru henüz doğrulanmadı (30 Aralık 2026).',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
];
