# MOLA: kararlaştırılan ve bekleyen işler

Tek liste. Her yeni sohbet buradan devam eder; bir iş bitince ✓, başlayınca ✱ olur.
Son güncelleme: 31 Aralık 2026.

30 Aralık incelemesinin bulguları, çözümleri ve açık işleri:
[INCELEME_30_ARALIK.md](INCELEME_30_ARALIK.md). Gemini ya da Claude, önce onu oku.

31 Aralık: ✓ Rota ekranı yenilendi (inceleme belgesi, 19. madde).
✓ Telefonda görüldü: rota iki kutunun arasında (Müslüm'ün ekran görüntüsü).
✓ "Yolda" sırası yalnız çizgiye 200 metreden yakın yerler (20 ve 21. madde).
✓ Yürüyüş yolu denizin üstünden geçmiyor; başka yol yoksa vapur olduğu yazıyor (21. madde).
✓ Uzun yolda tırmanış doğru, süreler seçim yapmadan geliyor, "5 sa 52 dk" (22. madde).
✱ Haritada kasma: asıl şüphe haritanın ekrana bağlanma biçimi; düzeltildi, hız ölçerle telefonda bakılacak (24. madde).
✓ 1 Ocak sorunları: uzun rotada donma, durak ekleme, varış günü, sade rota ekranı, Yavuzeli kümesi, puanlama düğmesi, 27 yeni yeme içme yeri (24. madde).

✓ 1 Ocak akşamı: altın bina boyaması kalktı, bisiklet yolu, rota sığdırma, menü, değerlendirme bilgisi (25. madde).
- ○ Yayına çıkarken Ayarlar'daki "Haritanın hızını göster" kaldırılacak.

## İleri sürüm: "En yeşil" yürüyüş yolu (Müslüm, 1 Ocak 2027)

○ Müslüm: "ileri sürüme kalsın bununla 3 fikir oluyor sanırım" (öbürleri: konum işareti
ve Sürüklen). OpenRouteService'in yeşil ve sakin yol verisi Türkiye'de yok
(INCELEME_30_ARALIK.md, 28. madde). Fikir: OpenStreetMap'in park ve koru alanlarından
aydınlatma ızgarası gibi bir yeşil ızgarası; çıkan yollardan en yeşiline "En yeşil"
etiketi ("En kısa", "En düz", "En aydınlık" yanında). Yolu parka doğru uzatmaz.

## İleri sürüm: konum işareti (Müslüm, 1 Ocak 2027)

○ Müslüm: "Konum ikonumuz bende daha güzel ve değiştirilebilir yapabiliriz ya da bunuda
fikir olarak ileriye bırakabiliriz". Sürüklen gibi ileri sürüme bırakıldı; önce sorunlar
bitecek. Fikir: birkaç işaret arasından seçim, MOLA'nın kendi çizimi. Selçuklu yıldızı
istenmiyor (çok yer tutuyor). Çizmeden önce ön izleme gösterilecek.

## İleri sürüm: Sürüklen (Müslüm, 31 Aralık 2026)

○ Şimdi yapılmayacak. Müslüm: "Süreklen özelliğini ise güzelce kurgulayalım ileri bir
sürümde güncelleme olarak sunmak üzere hazır tutarız." Kodlamadan önce kurgusu bitecek
ve ön izlemesi Müslüm'e gösterilecek. Esin: Guy Debord'un "dérive" fikri.

Müslüm'ün kararları:
- Ayrı bir özellik olur, adı "Sürüklen".
- Gidilecek her yer sürpriz kalır, varınca açılır.
- Başlarken kişi sayısı ve süre seçtirilir.
- Oturunca gelen uyarı olduğu gibi kalır; ikinci haberdeki yön önerisi de
  (`lib/servis/suruklen.dart`) durur. Yeni özellik onun yerine geçmez.

Claude'un önerileri (kurgu bitince Müslüm'le netleşecek):
- Menüden başlar; ekrana düğme konmaz.
- Süre 30 dakika, 1 saat ya da 2 saat; kaç sürpriz çıkacağını belirler, sonunda
  başlanan yere yakın bitirmeye çalışır.
- Kişi yalnız, 2 ya da 3 ve üstü. Kalabalıkta oturulacak yerler, gece yalnızken aydınlık
  yollar öne geçer. Kaç kişilik yer olduğu bilinmez, vaat edilmez.
- Yolda yalnız yön, uzaklık ve dönüşler görünür; yerin adı ve pinler gizlidir.
- Varınca yer açılır, hikâyesi ve puanı gelir; "Devam" denirse sıradaki sürpriz.
- Her adım 200 metre ile 1 km arası, yalnız açık yerler, gece aydınlık yol; istenirse
  atlanır ya da bitirilir.
- Açık soru: Pinler gizliyken "Yolda" ve "Hemen yanında" satırları sürprizi bozmasın.

## Kalan işler, sıralı (24 Aralık kontrolü)

Bütün listeler (19 Aralık listesi, 22 Aralık listesi, bu dosya, kanal notları)
24 Aralık'ta yeniden karşılaştırıldı. 19 Aralık listesinin 1-9. maddeleri
kodda yapılmış (öneri güvenliği, harita ekranının bölünmesi, bekleme modu,
hareketsizlik puanı, susma, davet dili, üç mola, gün sonu ve seri, kişiye ve
güne göre öneri; Vikipedi atfı ve eski veri betiğinin silinmesi de). Rahatsız
Etme modunda bildirimleri telefonun kendisi susturuyor. Telefon yeniden
açılınca kurulacak zamanlanmış bildirim yok (hepsi o an gönderiliyor): madde
kapandı.

A. Şu an:
1. ✓ Wanderlog yerine resmî kaynak (24 Aralık): 31 yerin hepsinde Wanderlog
   kaynaktan çıktı. Vikipedi, Bakanlık, İl Kültür ve Turizm, Fodor's, Lonely
   Planet ve haberlerle doğrulanmayan cümleler silindi ya da düzeltildi
   (Mersin Ortodoks Kilisesi 1949 değil 1870; Devr-i Alem'de Roma parası yok,
   koleksiyoner Esat Kaplan'ın evi; Metanet'in 1975'i kaynaksız). Kaynağı
   bulunamayan 5 küçük lokanta (Kadir Usta, Çıtır, Yener Usta, Lokus,
   Ciğerci Mustafa) ve Şehreküstü Konakları yalnız Google Haritalar kaydındaki
   bilgiyle kaldı. Google üzerinden okunan saatler 20 Aralık'ta resmî
   sitelerde yeniden aranmıştı; resmî saati olmayanlarda Google kaynağı duruyor.
2. ✓ "Bu mola nasıl geldi?" (24 Aralık; Müslüm: "bu şekilde mantıklı"):
   uğranan yerden 150 m uzaklaşınca, uygulama öndeyken, günde en çok bir kez
   şerit (Daha iyi / Aynı / Daha yorgun; bildirim değil). Cevaplar yalnız
   telefonda (KVKK metnine eklendi; Verilerimi sil sıfırlar). Puanlarım'da
   haftalık cümle, gün sonu özetinde bugünkü iyi molalar. Öneri: iyi gelen
   türler öne; "Daha yorgun"dan sonra 3 saat 600 m içi ve oturulacak yerler.

B. Benim yapabileceklerim (veri işleri):
3. ✓ Tahmini saatte kalan yeme-içme yerleri (24 Aralık): 37 yer (çay bahçeleri,
   Beltur kafeleri, sosyal tesisler); OpenStreetMap kayıtlarında da saat yok,
   Google bu tarayıcıyı engelliyor. Tahmini saatle kalıyor; saat bulundukça eklenir.
4. ◐ Kalan müze saat ve ücretleri (29 Aralık: Zeugma'nın çelişen saatleri Bakanlık sayfasına göre düzeldi, yaz 1 nisan-1 ekim; Gaziantep Arkeoloji Müzesi'nin ücreti eklendi, yaz saati sayfada eksik. Gaziantep belediye müzelerinin ücretleri için resmî kaynak bulunamadı. 24 Aralık: Eski Şark Eserleri Müzesi Temmuz
   2026'da yeniden açılmış; hikâyesi ve Arkeoloji Müzeleri saatleri eklendi): köşkler, üniversite müzeleri, Gaziantep
   belediye müzelerinin ücretleri; Zeugma'nın çelişen saatleri
5. ◐ Hikâyesi kısa kalan yerler (24 Aralık gece: Vikiveri bağı olmayan 75 yerin 36'sının maddesi bulundu, 22'si uzatıldı (Taşkışla, Ayrılık Çeşmesi, Fildamı, Aspar, Kazlı Çeşme, Fenerbahçe Müzesi, Yıldız Porselen, Cendere, Anastasios Suru, Coba ve Kırışkal höyükleri, Mersin Su Müzesi, Emirler ve ötekiler); 14'ünde madde mevcut hikâyeden fazlasını vermiyor. Kalan 39 yer zaten Kültür Envanteri ya da Hrant Dink haritasından yazılmıştı, yeni kaynak çıkmadı. Mersin Atatürk Evi'nin yapım yılı 1897 değil 1887 olarak düzeltildi. 24 Aralık akşam: uzun hikâyesi olmayan 162 yerin 82'sinin Türkçe Vikipedi maddesi vardı; 72'si Vikipedi'den kendi cümlelerimizle yazıldı. Maddesi başka yapıyı anlatan 8 yer atlandı: Aziz Yahya Kilisesi, Kemankeş Karamustafa Paşa, Khalkedon Kilisesi, Hz. Kab, Aya Nikola Ayazması, Fenai Ali Efendi, Ertuğrul Tekke, Üçler Mescidi; ayrıca Yakup Kethüda ve Cezayirli Gazi Hasan Paşa çeşmeleri. Kalan ~80 yerin maddesi yok; Kültür Envanteri ve vakıf kayıtlarıyla sürecek.) Önceki not: ~500 yer (24 Aralık: Eğri Kemer, Mazul Kemer, III. Mustafa
   Türbesi, II. Selim Türbesi, Ayvansaray Aya Dimitri, Balat Panagia Paramythia,
   Edirnekapı Aya Yorgi yazıldı; Galata Kulesi'nin özetindeki yanlış "Mimarı: Köksal Anadol"
   düzeltildi; kalan 490'ın 92'sinin Vikipedi maddesi var) (çoğu çay bahçesi, park, sosyal tesis) ve
   Gaziantep'te ~10 yer
6. ◐ Kahve Tabela'dan kalan ~1.050 aday (24 Aralık akşam: MOLA'da olmayan 59 müze ve kale tarandı. Vikipedi maddesi olan 7'si eklendi: Sait Faik Abasıyanık Müzesi, Hüseyin Rahmi Gürpınar Müzesi (restorasyonda, kapalı), Aydos Kalesi, Şile Kalesi, Beşiktaş Kedi Müzesi, Kartal Masal Müzesi, Çağlar Boyu Aydınlatma ve Isıtma Araçları Müzesi. İS.CaM yalnız internette olduğu için girmedi. Resmî sayfasından doğrulanıp eklenenler: Okçular Tekkesi Müzesi (saatiyle), Pera Palas Atatürk Müze Odası (saatiyle), Turhan Müzesi. Kalan ~42 müze ve 7 kalenin yalnız Vikiveri'de adı var; açık olup olmadıkları resmî sayfalarından doğrulandıkça eklenecek (Darüşşafaka'nın sitesi açılmadı): Şale Köşkü, Cihannüma Köşkü, Akaretler, Demokrasi Adası, Kont Szechenyi İtfaiye, Darüşşafaka, Turhan, TÜRVAK, Haldun Taner, Bedri Rahmi, Kilyos, Poyrazköy, Maltepe Ceneviz kaleleri, Gaziantep Kültür Tarihi Müzesi ve ötekiler.)
7. ○ Konumu doğrulanamayan 5 Hrant Dink yapısı; kaynağı bulunamayan Gaziantep
   yerleri (Karagöz Camii, zeytin değirmenleri, İhsan Bey Camii, Pürsefa ve
   Yemiş hanları)
8. ○ Fotoğrafı olmayan 24 Gaziantep yeri; Kapalıçarşı ve Mısır Çarşısı için
   eski fotoğraf
9. ✓ İstanbul'da konumu bulunamayan 24 şarj noktası (Müslüm, 24 Aralık: adrese göre
   yaklaşık yerleştir ya da haritalardan kontrol et; uygun olmayanı ekleme).
   13'ü eklendi: adres kısa bir sokağa ya da meydan, park, durağa düşüyordu
   (Gümüşsuyu, Tepecik, Esenler 15 Temmuz Millet Bahçesi, Silivri Kalepark,
   Semerkant, Ayazağa Meydanı, Silivri Kültür Salonları ve sahil, Sultanbeyli
   Engelsiz Yaşam, Aydıntepe, Beyoğlu ÖZGEM, Esenyurt Nazım Hikmet, Yakacık).
   11'i eklenmedi: adres 1-4 km'lik bir caddede (Samandıra, Çorlu ve Kiptaş 2
   durakları, Feyzullah Kıyıklar, Büyükçekmece sahil zabıtası) ya da
   OpenStreetMap'te hiç yok (Dilek Sabancı Parkı, Değirmen durağı, Gümüşyaka,
   Selimpaşa, Seykom, Asude). İstanbul'da şimdi 61 nokta.
10. ○ Yer şarkıları (kaynak bulundukça)
11. ○ 1 Ocak (Ayasofya) ve 1 Nisan 2027 (Bakanlık) ücret değişiklikleri

C. Müslüm'ün kararını bekleyenler:
12. ✓ Engelsiz Şarj derneğine e-posta: gerek yok (Müslüm, 24 Aralık)
12b. ✓ Yeni camiler (Müslüm, 24 Aralık: "çamlıca dışında kalanları çıkaralım"):
    Taksim, Marmara İlahiyat ve Şahinbey Millet camileri çıkarıldı; OSM içe
    aktarımı da onları bir daha almaz (tool/osm/isle.py CIKARILAN). Büyük
    Çamlıca Camii kalıyor.
13. ✓ Kuruluş yılı bulunamayan 4 yemek yeri (Kahveci Seddar Bey, Kare Baklava
    Kale Altı, Şerif Usta, Çavuşoğlu Kebap): eklenmeyecek (Müslüm, 24 Aralık)
14. ✓ Konuşulacak: şehir rahatlık puanı (yapıldı); ortak isteyen fikirler (belediye
    içerik ortaklığı, menzil ağı, askıda puan, yerel anlatıcı sesleri)
15. ○ Şarkı önerileri

D. Müslüm'ün adımını bekleyenler:
16. ○ İmza anahtarı; Mapbox anahtarını uygulamaya kısıtlamak
17. ○ E-posta girişi (posta servisi)
18. ○ Gerçek ses kayıtları
19. ○ iPhone (Apple geliştirici hesabı)
20. ○ KVKK hukukçu okuması (adres ya da KEP, yurt dışına aktarım)
21. ○ Test kullanıcıları; Arapça çevirileri kontrol edecek biri
22. ○ Logo

E. Sunucuya, anlaşmalara ya da büyümeye bağlı:
23. ◐ Puan harcama (test ödülleri hazır), işletme teklifleri, kasada QR, kültür ödülleri
24. ✓ Bağlantıyla rota paylaşımı (web sürümünün sabit adresi gerekiyor)
25. ✓ Yer verisinin uzaktan güncellenmesi (25 Aralık): uygulama açılışta depodaki veri/yer_guncellemeleri.json dosyasını indirir, bir sonraki açılışta uygular (açılış beklemez, internetsiz de çalışır). Yer alanları, yeni yer, kaldırma, saat ve ücret düzeltilebilir. Yeni APK çıkınca dosyadakiler kaynağa işlenip dosyadan silinir.
26. ✓ Onaylı bildirim fotoğraflarını yer sayfasına koymak
27. ○ ~20 bin aylık kullanıcıda MapLibre'ye geçiş; Supabase ve
    OpenRouteService kotası; 3B dışarıdan
28. ✓ Yalnız yerel anlatımla bilinen yerler (Kuştam vb.)

F. Telefonda denenecekler: bölüm 6.

## Müslüm'ün 24 Aralık cevapları (13.50)

- 3 ve 4: Saatler Google'da aranır; bulunamayan yere saat verilmez (tahmini
  09.30-17.30 kalkar), "gidersen bize bildir" notu düşülür. Müzeler de aynı.
- 5: Her yerin hikâyesi olmak zorunda değil: kullanışlı bilgi ya da bulunduğu
  semtin hikâyesi yeter. Kültür Kriteri'ne uymayan, yeni açılmış, hikâyesiz
  kahve ve çay bahçeleri çıkar.
- 6: Kahve Tabela verisi değerli; doğru elenerek kullanılır.
- 7: Kaynağı ya da konumu eksik yerler için Google'a bakılır.
- 8: Bulunamayan fotoğraflar saha testine ve kullanıcılara kalır; bu tür
  bildirimlere ödül verilir.
- 14: Şehir rahatlık puanı yapılacak. Ortaklıklar zamanla. Askıda puan yok.
  Yerel anlatıcı sesleri: insanlar kaydedip gönderir, kabul edilenler eklenir.
  Menzil ağı açıklanacak.
- 15: Şehrin şarkısı kullanıcı oylarıyla seçilir, zaman zaman değişebilir.
- 23: Test aşamasında ödüller verilsin (şimdilik karşılığı yok).
- 24: Uygulama içinde rota paylaşımı ve oylama (en çok oy alan ödüllenir) ve
  bağlantıyla dışarıya paylaşım: yapılacak.
- 26: Onaylı bildirim fotoğrafları yer sayfasına: yapılacak. Onay, uygulamada
  yalnız Müslüm'ün hesabında görünen "Onay" ekranından (Müslüm: "dediğin gibi
  olabilir").
- 14 ek: rahatlık puanının ölçütleri genişlesin: şehir suyunun içilebilirliği,
  çeşme sayısı vb.
- 15 ek: kişi kendi özgün şarkısını ya da seslendirdiği anonim bir eseri
  oylamaya sunar; kabul görürse bir süre o kullanılır. Telif sorunu olacaksa
  kabul edilmez. Yükleme ekranında beyan ve izin kutusu; şikâyette kaldırma;
  yayından önce hukukçu okuması.
- 27: Vakti gelince; şimdiden geçişe uygun yapılıyor.
- 28: Yerel anlatımla bilinen yerleri insanlar paylaşır, yeterli teyitten
  sonra son kontrolle eklenir; biz de paylaşıp teyit isteyebiliriz.

## 0. 23 Aralık sırası (Müslüm onayladı)

- ✓ Ziyaretçi puanı (Müslüm: "evet yapalım"): MOLA'nın kültür puanı
  başlangıç puanıdır; son 7 gün içinde yere uğrayanlar Kültür ve tarih,
  Deneyim, Erişilebilirlik, Fiyatına değer (yeme-içmede Lezzet de) için
  Kötü / İdare eder / İyi / Çok iyi der. Puan = (5 × başlangıç + n ×
  ziyaretçi) / (5 + n). Özet en az 3 kişiyle görünür. Google puanı yalnız
  işletme seçerken bakılır, uygulamaya yazılmaz.
  - ✓ Askıya alma (23 Aralık): 10 kişiden fazla değerlendirmeyle puanı 5'in
    altındaki işletme askıya alınır (sayfasında not); son 30 gün ve önceki 60
    gün ikisi de 5'in altındaysa haritadan çıkar. Eşikler telefonda bakılınca
    değişebilir.
  - ✓ Harita sıralamasında birleşik puan (askıdaki işletme geriye düşer)
- ✓ Müze ücret ve saatleri, ilk tur (23 Aralık): özel müzelerin ücretleri
  (Sadberk, Rezan Has, ARTER, Oyuncak vb.), Gaziantep belediye müzeleri,
  Zooloji, Fıstık, Hat Sanatları, Kemal Sunal, Musevi saatleri. Gaziantep
  Kalesi, Panorama ve Mevlevihane geçici, Mersin Kent Tarihi kalıcı kapalı.
  - ✓ İkinci tur: Basın, Robot (saat ve ücret), Sinematek, Havacılık,
    Mickiewicz, II. Bayezid Hamam (ücretsiz). Dünya Kostümleri geçici kapalı.
  - ○ Kalan saatler: düzenli ziyarete açık olup olmadığı belirsiz yerler.
    Sepetçiler Kasrı, Alay Köşkü, Sarı Köşk, Mermer ve Ahır Köşkü (çoğu
    yalnız etkinlikte açılıyor), Abdülmecid Efendi Köşkü (sergi dönemleri),
    Rıdvan Çelikel ve Eczacılık (üniversite müzeleri), Doğançay, Eski Şark
  - ✓ Mersin Deniz Müzesi: yetişkin 90 TL (turkishmuseums.com, 23 Aralık)
  - ○ Kalan ücretler: Gaziantep belediye müzeleri (resmî tarife hâlâ yok).
    Doğançay ve Rıdvan Çelikel'in resmî saati bulunamadı.
- ✓ Gaziantep kontrolü (Müslüm: "Başlasın"), 23 Aralık: OpenStreetMap
  görüntülerindeki yerlerden Millet Hanı, Gümrük Hanı, Devr-i Alem, Sinagog,
  Şirvani, Alaüddevle, İmam Çağdaş, Ciğerci Mustafa, Yesemek zaten vardı.
  Kaleoğlu Mağarası eklendi (500 yıllık taş ocağı, bugün kafe).
  - ○ Kaynağı bulunamayanlar: Karagöz Camii (tarih yok), kale altındaki
    "Zeytin değirmenleri" (ne olduğu belirsiz)
  - ○ Yemek yerleri ölçüt bekliyor (50 yıl, kuruluş yılı bulunamadı):
    Kahveci Seddar Bey, Kare Baklava Kale Altı, Şerif Usta, Çavuşoğlu Kebap
  - Oteller (Rahmibey Konağı, Anadolu Evleri) MOLA'ya girmiyor
- ✓ Refik ve Pirenk: Müslüm, 23 Aralık: "kapalı dersin"; kalıcı kapalı etiketiyle kalıyor

## 1. Şu an sırada: Herkes için MOLA (Müslüm: "hepsini yapalım")

Kurallar: kimseye durumu sorulmaz; uygulama baştan herkese göre çalışır; insan
hakkında değil yer ve yol hakkında bilgi verilir; tercihler deneyimle ilgilidir.

- ✓ Herkese açık temel (23 Aralık, 80f941d): ekran okuyucu listesi, kontrast,
  büyük yazı, hareket azaltma, dönüşte titreşim
- ✓ Yolun gerçekleri (ORS anahtarı ve akülü şarj kaynağı bekliyor)
  - ◐ akülü sandalye ve scooter şarj noktaları: Gaziantep'te 6 nokta eklendi
    (Müslüm'ün derlediği belediye duyuruları, 23 Aralık). Konum tarif edilen
    yerin OSM konumu, pencerede "yaklaşık" notu var; "Şarj" çipi açıldı.
    Karataş Vakıfbank önü ve Karşıyaka Emniyet önü OSM'de bulunamadı.
    İstanbul: 48 nokta eklendi (23 Aralık). Liste, Müslüm'ün "Engelsiz Şarj"
    uygulamasından (İstanbul Valiliği, Açık Veri ve Teknoloji Derneği) aldığı
    ekran görüntüleri; 76 istasyon, 72 nokta. Konumu OSM'de bulunan 48'i
    girdi, yalnız sokak adı verenler (24) girmedi. Pencerede kaynak yerine
    listedeki sorumlu kurum yazar (Müslüm'ün tercihi).
    KURAL (uygulamanın kullanım koşulları, madde 1): bu verilerle yapılan
    şeye erişim ücretli olamaz; şarj noktaları MOLA'da hep ücretsiz kalır.
    Uygulamadaki toplam ~175; açık ve kapalı listeleri eksik olabilir
  - ✓ umumi tuvaletler: yalnız "Tuvalet" seçilince ve rota yakınında
  - ✓ rota kartında oturacak yer ve tuvalet sayısı
  - ✓ rota kartında basamak, Arnavut kaldırımı ve bozuk zemin (OpenRouteService; anahtar gelince çalışır)
  - ✓ yer penceresinde tekerlekli sandalye girişi (68 yer, OSM)
  - ✓ OpenRouteService ile "basamaksız yol" kodu (Müslüm: "kesin kullanalım");
    ✓ ORS_KEY GitHub'a eklendi (Müslüm, 23 Aralık). Ücretsiz anahtarın günlük
      ve dakikalık sınırı var; dolarsa yürüyüş yolu Mapbox'tan gelir. Büyüyünce:
      HeiGIT'ten yüksek kota ya da kendi ORS sunucumuz (harita geçişiyle birlikte)
  - ✓ Ulaşım türü: otogarlar, havalimanları, minibüs ve dolmuş durakları
    (puan yok, yakında ya da "Ulaşım" çipiyle görünür)
  - ✓ Ulaşım noktaları aramada (Mapbox Search Box otogar ve havalimanını buluyor)
- ✓ Göster kartı (23 Aralık): menüde; hazır cümleler (yemek, erişim, iletişim,
  yol, yardım), Hassasiyetlerim'den alerji ve beslenme cümlesi, kendi cümlesi;
  kart her zaman Türkçe büyük, altta kullanıcının dili
- ✓ Güvenlik (23 Aralık): akşam ve gece rota kartında aydınlatma satırı ve en
  aydınlık yol (OSM lit; İstanbul ve Mersin, Gaziantep'te kayıt yok),
  "Rotamı gönder" (tek mesaj, varış saati), menüde "Acil durum: 112".
  Mahalle suç puanı yok. Açık dükkân bilgisi için kaynak yok.

## 2. 12 nottan kalan

- ✓ Müzik: MOLA için üretilmiş 3 şehir müziği (İstanbul Hicaz, Gaziantep Kürdi,
  Mersin Rast; telifsiz, tool/ses/muzik_uret.py). Yalnız "Dinle"ye basılınca,
  anlatımın altında çok kısık çalar; dinleme penceresinde "Arkada müzik"
  düğmesi. "Bu yerin şarkısı" notu: şimdilik Üsküdar için Kâtibim (kaynaklı).
  Başka şarkılar kaynak bulundukça eklenecek; Müslüm'den öneri bekleniyor.
- Logo: dışarıda yapılıyor; gelince eklenecek

## 3. Süren veri işleri

- ◐ Yeme-içme saatleri: 23 Aralık'ta Müslüm'ün isteğiyle Google Haritalar'dan
  30 yerin saati eklendi. Refik ve Pertev Paşa Sk.'taki Pirenk kalıcı, Kurtkemeri
  geçici kapalı görünüyor; kapalı işaretlendi. Zeytinburnu ve Hıdiv Kasrı
  Beltur'da Google'da saat yok. Kalan ~30 yer (çoğu küçük çay bahçesi ve adsız
  Beltur noktası) Google'da bulunamadı ya da eşleşmesi kesin değil; tahmini
  saat duruyor.
- ◐ Ücret bilgileri: Sakıp Sabancı, Pera, Masumiyet, Miniatürk, Panorama 1453
  (müzelerin kendi siteleri) ve 23 Aralık'ta Millî Saraylar'a bağlı 8 yer
  (Topkapı, Aya İrini, Beylerbeyi, Küçüksu, Ihlamur, Maslak, Resim Müzesi,
  Saray Koleksiyonları; millisaraylar.gov.tr) ile Adam Mickiewicz (ücretsiz)
  eklendi. Bakanlık müzelerinin T.C. vatandaşı ücreti listede boş (Müzekart);
  yabancı ücretleri 1 Nisan 2027'de değişiyor, eklenmedi. 23 Aralık'ta
  Müslüm'ün yöntemiyle (Google'da ara, resmî siteden doğrula): Sadberk Hanım,
  Rezan Has, ARTER, İstanbul Oyuncak Müzesi ücretleri; Ara Güler, İş Bankası,
  Enerji Müzesi ücretsiz; ARTER, Ara Güler, Enerji, Kazım Karabekir saatleri.
  Aşiyan Google'da geçici kapalı, kapalı işaretlendi. Aya İrini'nin Müzekart
  satırı düzeltildi (Topkapı'da "Harem ve Aya İrini hariç"). Kalan ~35 müze
  (Gaziantep ve Mersin belediye müzeleri, Basın, Musevi, Eczacılık, Hat
  Sanatları, Robot, Havacılık, Sinematek vb.) sırada: Google aramaları kısa
  sürede robot doğrulamasına takılıyor, Haritalar'dan tek tek bakılıyor.
- ◐ Eski fotoğraflar: Topkapı (Abdullah Frères, 1880) ve Gaziantep Kalesi
  (Chesney'in kitabından 1850 gravür) eklendi. Kapalıçarşı ve Mısır Çarşısı için
  Commons'ta telifsiz ve tarihli aday çıkmadı.
- ✓ Fotoğrafı olmayan Gaziantep yerleri (23 Aralık, Müslüm: "Başla"): 34 yere
  Vikiveri kaydı bağlandı, 17'sinde fotoğraf var (Kendirli Kilisesi, Şeyh
  Fethullah, Tahtani, Hüseyin Paşa, Nuri Mehmet Paşa, Ali Nacar, Hacı Veli
  camileri; Güven, Tuz, Büdeyri, Hışva hanları; Naib Hamamı, Hamam Müzesi,
  iki Panorama müzesi, Kayna Sabun ve Pekmez, Pişirici Kasteli). Kalan 24
  yerin Vikiveri'de kaydı ya da fotoğrafı yok. Tarama: tool/vikiveri/ara.py.
  - ✓ Vikiveri'de bulunan tarihî yerler (Müslüm: "ekle tabi"): kaynağıyla
    9 yer eklendi (Ağa, Alaybey, Hacı Nasır, Handan Bey, Karatarla, Kozluca
    camileri; Kürkçü, Yeni, Şire hanları). Boyacı Camii zaten "Ulu Camii"
    adıyla vardı, fotoğrafı bağlandı.
  - ✓ Tütün Hanı ve Kumandan Çeşmesi kaynağıyla eklendi (23 Aralık).
  - ○ Kaynağı bulunamayan 4 yer: İhsan Bey Camii, Pürsefa ve Yemiş hanları,
    Hz. Yuşa Türbesi
  - ◐ Gaziantep'te kısa hikâyeler: 7'si uzatıldı (Yüzükçü, Büdeyri, Emir Ali,
    Anadolu hanları; Naib, Tabak, Hüseyin Paşa hamamları); 23 Aralık akşamı
    Gaziantep Garı ve Amerikan Hastanesi; Şirvani (raylı minber), Alaüddevle,
    Ömeriye, Ulu, Ahmet Çelebi, Ali Nacar, Şeyh Fethullah camileri, Şeyh
    Fethullah Hamamı, Mevlevihane (TDV İslâm Ansiklopedisi, Vakıflar Dergisi).
    Hışvahan, Medusa Cam, Atatürk Anı ve Arkeoloji müzeleri de uzatıldı.
    Sonra: Dülük Baba Tepesi, Mithras tapınağı, Onat Kutlar sahnesi, Hamam,
    Panorama, Milli Mücadele, Oyun ve Oyuncak müzeleri, Tekke Çeşmesi, Şeker
    Hanı, Hüseyin Paşa Camii, Şehitler Abidesi, Elektrik Fabrikası, Karanazar
    Nezaretyan Konağı, Ahmet Çelebi Medresesi.
    Sonra İl Kültür ve Turizm Müdürlüğü'nün "Hanlar" ve "Tarihi Gaziantep
    Camileri" sayfalarından: Tuz Hanı, Güven Han, Ağa, Alaybey, Handan Bey,
    Karatarla, Hacı Nasır, Nuri Mehmet Paşa camileri. Toplam 38 yer.
    Yaklaşık 10 yer kaldı (küçük mescit, kastel ve okul binaları; kaydı boş).
    Google bu tarayıcıyı engelliyor; Müslüm'ün kendisi geçse de açılmadı.
  - ✓ Hz. Yuşa Türbesi eklendi (23 Aralık; konum ve saat Müslüm'den). Kaynak: (İl Kültür ve Turizm Müdürlüğü,
    "Gaziantep Evliyaları ve Türbeleri": Boyacı Mahallesi, Pir Sefa; Yuşa ve
    Pirsefa türbeleri); konumu OpenStreetMap'ten alınınca eklenecek.
  - ○ Yemiş Hanı: İl Kültür ve Turizm Müdürlüğü'ne göre Büdeyri Hanı'yla aynı
    yapı olabilir; ayrı eklenmedi.
  - ○ 1 Nisan 2027: Bakanlık müze ücretleri değişiyor (yabancı tarifesi avro);
    Ayasofya Tarih ve Deneyim Müzesi 1 Ocak 2027. Müzekart+ 1 Aralık 2026'dan
    beri 300 TL.
  - ○ Küçük çay bahçeleri ve Beltur kafelerinin çoğunda Google'da saat yok;
    tahmini saatle kalıyor.
- ✓ Gaziantep sahneleri: Onat Kutlar Şehir Tiyatrosu, Şehitkamil Sanat Merkezi,
  Şahinbey Kongre ve Sanat Merkezi (OSM). Park zaten 18 tane; OSM'de Gaziantep
  için kayıtlı seyir noktası yok.
- ◐ Hikâyesi kısa kalan yerler: 23 Aralık'ta Bathonea ve Sarı Köşk yazıldı.
  Kaynak metinleri (kaynak-metin dalı) çoğu yer için yalnız arama sonucu;
  kaynağı olan yerler bitti. 23 Aralık: önceki taramada Vikipedi metinlerinin
  çoğu boş gelmişti; hikâyesi yazılmamış 517 yer için tarama yeniden yapıldı
  (kaynak-metin-2 dalı). Yalnız 23 yerde kullanılabilir metin çıktı; 17'sinin
  hikâyesi yazıldı (İstanbul Surları, Topkapı'nın Bağdat Köşkü, Arz Odası,
  Kubbealtı, Bâbüssaâde; Hz. Cabir Camii, Kırım Kilisesi, 4. Vakıf Han, Ragıp Paşa
  Köşkü, Alman Protestan Kilisesi, Cerrahpaşa Camii, Hemdat İsrael Sinagogu,
  Küçük Mecidiye, Kaşgari Murtaza Efendi, Burmalı Mescid, Cennet Efendi Türbesi,
  II. Abdülhamid Anıtı). Kalan ~500 yerin çoğu (çay bahçesi, park, sosyal tesis,
  küçük mescit) Vikipedi'de yok; başka kaynak gerekiyor.
- ✓ OSM inceleme listesi bitti (21 Aralık). 23 Aralık: Vikiveri bağlantısı
  yanlış görünen 3 yer listeye eklendi (Sinan Paşa Türbesi vb.).

- ◐ Eksik yer taraması (23 Aralık, Müslüm: "Başlasın"). Hrant Dink Vakfı
  haritası bu oturumdan açılmadı; onun yerine Anadolu Kültür'ün 2025
  "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi"
  raporu (123 yapı, GPS'li) kullanıldı. 10 yer eklendi: Amerikan Kız Koleji,
  Fevkani Kilisesi, Sayınlar Sabunhanesi, Karasu Köprüsü, Elif/Hisar/
  Hasanoğlu anıt mezarları, Akdeğirmen Köprüsü, Saraymağara gözetleme
  kulesi, Kesik Köprü. Gaziantep bölgesi 65 km'ye genişledi.
  Girmeyenler: özel konutlar, Öztürkler ve Fayat Ağa konakları (özel mülk),
  Belören kilise kalıntısı (yerinde görünür bir şey yok).
  ✓ Rumkale eklendi (Vikipedi)
  ✓ Zeugma Antik Kenti eklendi (Müslüm hatırlattı; Vikipedi)
  ○ İstanbul için aynı tarama (Hrant Dink Vakfı haritası, Atlas Anatolia)

- ✓ (23 Aralık) Hrant Dink Vakfı Türkiye Kültür Varlıkları Haritası taraması: 9.727 kayıttan MOLA'da karşılığı olmayan İstanbul 413, Gaziantep 34 yer çıktı. Kayıtların çoğu 1915 öncesi envanterden ve bugünkü durumu yazmıyor; yalnız bugün ayakta/faal olduğu yazan ve OpenStreetMap'te bugünkü yapısı bulunan 16 İstanbul yeri eklendi (Beykoz Surp Nigoğayos, Ortaköy Etz Ahayim, Rumelihisarı Surp Santukht, Kınalıada Hristos Manastırı, Gedikpaşa Ermeni Protestan, Alemdağ Vakıf Camii vb.). Metinler kendi cümlelerimizle; kaynak satırında vakfın haritası.
    ○ Konumu OSM'de doğrulanamayan faal yapılar: Yeniköy Surp Asdvadzadzin, Balat İştipol Sinagogu, Yeniköy Aya Paraskevi ve Aya Nikola, Silivri Ayios Spiridon (başka kaynakla konum bulununca).
- ✓ (23 Aralık) Zeugma Kaya Mezarları (nekropol) eklendi (Archaeology Magazine; konum OSM). Tümülüsler için kaynak ve konum bulunamadı.
- ○ Sonraya (Müslüm, 23 Aralık: "hiç bir haritada bulunmaz böyle yerler ama şimdilik bunlara vakit harcamak eksenden kaymak gibi olur"): yalnız yerel anlatımla bilinen yerler. Hiçbir haritada yok; MOLA için çok değerli. Yazılı kaynak yoksa "yerel anlatım" diye işaretlenip girer, konum Müslüm'den ya da yerelden alınır.
    - İlk örnek: Kuştam (Nizip, Güder Mahallesi) ırmağı. Köylülere göre kutsal sayılıyor. Müslüm'ün gönderdiği bir yapay zekâ aramasına göre köyde eskiden Ezidi ve Hristiyan/Ermeni nüfus yaşamış; Ezidilik halk arasında sık sık Zerdüştlükle karıştırılıyor. Metin yazılırken bu ayrım dikkate alınmalı; bu not kaynak değil, ipucu.

- ✓ (23 Aralık) Kahve Tabela taraması: 15.824 noktalık açık dökümde MOLA'da olmayan İstanbul 1.161, Gaziantep 105, Mersin 32 yer çıktı. Müslüm'ün elemesi: özel konut ve yeni ibadethane yok; hikâyesi olan doğal noktalar girer. Vikipedi maddesi olan 101 adaydan 49 yer eklendi (müzeler, kaleler, sarnıçlar, çeşmeler, Feriye Sarayları, Zincirli, Karkamış, Tilmen vb.).
    ○ Kalan ~1.050 aday: çoğu Vikipedi maddesi olmayan tescilli çeşme ve anıt (İstanbul'da 692). Hikâye kaynağı (Kültür Envanteri, vakıf kayıtları) bulundukça eklenecek.

## 4. Konuşulacaklar

23 Aralık kararları (Müslüm):
- ✓ Zanaat atölyesi ölçüsü: en az 50 yıllık ya da Bakanlığın tanıdığı usta;
  Google'ın 4,5 puanına yalnız seçerken bakılır, sonra MOLA değerlendirmesi.
- ✓ Anlaşmalı işletmelerin adı: "MOLA dostu" (tanıtım ve Puanlarım ekranı).
- ✓ Sahne sayfasında o akşamki gösteri: İBB Şehir Tiyatroları'nın resmî
  sahne sayfaları her sabah çekiliyor (gosteriler dalı); Harbiye, Açıkhava,
  Reşat Nuri ve Gazhane'de "Bugün: oyun, saat" ya da "Sıradaki gösteri".
  - ✓ Devlet Tiyatroları ve Gaziantep Şehir Tiyatrosu (23 Aralık gece): ikisi
    de resmî kaynaklarından her sabah çekiliyor (aşağıya bakın).
- ✓ Değişen logo: Müslüm logoyu yapınca gönderecek, acelesi yok.
- ✓ Gerçekçi 3B görünüm: şimdilik yapılmayacak, ileri plan.
- ✓ Harita altyapısı (Müslüm, 23 Aralık): "masraflı olmaya başlayana kadar
  mapbox ile devam edelim"; belirli bir kitleye ulaşınca önceden hazırlanan
  açık sisteme (MapLibre + OpenStreetMap karoları) geçilir, 3B önemli yerler
  için dışarıdan satın alınır. Kural: yeni işlerde yalnız Mapbox'a özgü
  özellik kullanılmaz; aylık kullanıcı 20 bine yaklaşınca geçiş hazırlanır.
- ✓ Kendi harita stilimiz (23 Aralık): açık standartta, OpenFreeMap'in
  OpenStreetMap karolarıyla; menüde "MOLA harita görünümü (deneme)". Bugünkü
  Mapbox Standard görünümü varsayılan kalır. Önizleme resimleri GitHub
  Actions'ta (harita-onizleme dalı). Sonra: ışık geçişleri telefonda
  denenecek, dil değişince yazılar, kendi 3B modeller (ileride).
- ✓ "Genelde sakin saatler" (23 Aralık): yer türüne göre "tahmini" kurallar;
  camide o günün namaz vakitleri hesaplanıp vakte yakınken uyarı. Zamanla
  kendi ziyaret verimizle değişecek.
- Şehir rahatlık puanı (yeşil alan, engelli park yeri); suç verisi kullanılmaz
- Ortak isteyen fikirler: belediye içerik ortaklığı, menzil ağı, askıda puan,
  yerel anlatıcı sesleri

- ✓ Devlet Tiyatroları programı (23 Aralık): günlük çekim sitenin kendi program
  verisinden; İstanbul'da 8 sahne. AKM, Cennet KSM, Mustafa Saffet KM, İnal
  Aydınoğlu KM, Akşemsettin KM, Nurettin Topçu KM bağlandı; BKM eklendi.
  - ✓ Mecidiyeköy Büyük Sahne ve Stüdyo Sahne: Torun Center A Blok (adres
    Müslüm'den, konum OpenStreetMap); ikisi de bağlandı.
  - ✓ Gaziantep Şehir Tiyatrosu (Büyükşehir) programı: belediyenin etkinlik
    sayfasından (gaziantep.bel.tr), Onat Kutlar sahnesine bağlı. Bir kaynak o
    sabah cevap vermezse dünkü programı korunur.

- ✓ Bildirimlere fotoğraf (24 Aralık, Müslüm "Yap"): en çok 3 fotoğraf,
  telefonda küçültülür, konum/cihaz bilgisi silinir; kapalı depoda
  (bildirim-fotograflari), yalnız ekip görür; gönderen kullanım iznini işaretler.
  - ✓ KVKK aydınlatma metni yazıldı (Gizlilik > KVKK aydınlatma metni),
    fotoğraf maddesi dahil. Veri sorumlusu Müslüm KESİCİ, başvuru
    destek@meczup.org; ikamet adresi yok (hukukçuya sorulacak: adres ya da KEP
    gerekli mi). Yayından önce hukukçu
    okuması (özellikle yurt dışına aktarım, KVKK m.9).
  - ✓ "Verilerimi sil" düğmesi (24 Aralık, Müslüm onayladı): Gizlilik
    ekranında; sunucudaki kaydı, bildirim fotoğraflarını ve adsız hesabı
    siler, telefondaki puanları sıfırlar.
  - ✓ Onaylanan fotoğrafı yerin sayfasına koyma işi: onay ekranından (24 Aralık).

- ○ 19 Aralık listesinden kalanlar (24 Aralık kontrolünde görüldü):
  - ✓ (24 Aralık, şerit olarak) Mola bitince tek dokunuşla "nasıl hissediyorsun?" sorusu (Claude'un
    önerisiydi; yapılmadı, Müslüm'e soruldu)
  - ✓ Kaynaklarda Wanderlog yerine resmî kaynak (24 Aralık)
  - ✓ Telefon yeniden açılınca: zamanlanmış bildirim yok, madde kapandı

## 5. Müslüm'ün adımını bekleyenler

- İmza anahtarı (yeni APK eskisinin üstüne kurulsun, veriler silinmesin)
- E-posta girişi (posta servisi gerekiyor)
- Gerçek ses kayıtları
- iPhone (Apple geliştirici hesabı)
- KVKK metni: yazıldı (Müslüm KESİCİ, destek@meczup.org); yayından önce
  hukukçu okuması (adres/KEP, yurt dışına aktarım)
- Test kullanıcıları

## 6. Telefonda denenecekler (sonraki APK)

- MOLA harita görünümü (menüden aç): renkler, 3B binalar, altın binalar,
  gün ışığı geçişi, yazılar

Altın işaret, konum kutusu, puslu harita, kasma, arka planda dinleme,
fotoğraflı pinler ve gruplar, küçük pencere, ızgara, renkler, tanıtım,
yemek türleri, Hassasiyetlerim, yokuş bilgisi, titreşim, ekran okuyucu listesi.

## 1. adım bitti (24 Aralık 14.20)
- ✓ Tahmini 09.30–17.30 saati kalktı. Saati kaynağında bulunamayan kapılı yerde
  (müze, sahne, çarşı, işletme, atölye) panelde "Saat bilgisi henüz yok. Gidersen
  kapıdaki saatleri bize bildir." yazar; bu yerler "şimdi açık" önerilerine girmez
  (haritada durur). Şu an yaklaşık 74 yer: 28 müze, 26 sahne, 10 işletme, 8 çarşı,
  2 atölye. Saatleri Google ve resmî kaynaklardan aranacak (2. adım).
- ✓ Hikâyesi olmayan 29 çay bahçesi haritadan çıktı; OSM aktarımı çay bahçesini
  artık kendiliğinden almıyor. Belediye sosyal tesisleri, Beltur, Tahmis Kahvesi ve
  Kurukahveci Mehmet Efendi kaldı.

## Paylaşım kararları (24 Aralık 14.22, Müslüm: "başlangıç için bunlar iyi")
- Önizleme: https://claude.ai/artifact/D28TF5pTtUkeNhdAnp5AKt (Paylaş, Onay bekleyenler,
  Şehrin paylaşımları).
- Önce onay: şarkı, ses kaydı, fotoğraf, yerel anlatım yeri. Doğrudan yayın: rota,
  yazılı not, oy (hakaret süzgeci; şikâyette gizlenip onaya düşer).
- Yerel anlatım yeri 3 "Burayı biliyorum" doğrulamasından sonra Müslüm'ün onayına düşer.
- Puan: onaylanan katkı 100, yürünen rota başına paylaşana 10, doğrulama 20.
- Katkının yanında paylaşanın adı yazar; ilk bildiren "keşfeden" diye anılır.
- Anlatım: Paylaş'ın ilk açılışında tek ekranlık tanıtım; türe göre bir satır açıklama;
  Puanlarım'da "Katkılarım" bölümü.

## 2. adım (24 Aralık)
- ✓ Saat bulunanlar: Mısır Çarşısı, Karikatür ve Mizah Müzesi, Elgiz, Hafıza 15 Temmuz.
  Cendere Sanat Müzesi geçici kapalı (İBB). Sahnelerde "programına bak" notu.
- ✓ Kahve Tabela'dan 11 yer eklendi: Yoğurtçu, Hazinedar Usta, Bağlar, Hasköy (Yasef),
  Mahmud Efendi ve Abdi Kaptan çeşmeleri; Huber Köşkü (Cumhurbaşkanlığı köşkü, kapalı);
  MSM (Müjdat Gezen Sanat Merkezi); Theodosius Limanı; Anastasios Suru; Kırışkal Höyüğü.
  Yıkılmış (Seyyid Paşa Çeşmesi, Ayastefanos Rus Abidesi), yeni yapı (Sinan Erdem, TÜYAP,
  Tercüman), bölge adı (Haliç, yarımadalar) ve konumu belirsiz antik yerleşimler alınmadı.
- ◐ Hrant Dink haritasındaki 5 yapının konumu yine doğrulanamadı (Yeniköy Surp Asdvadzadzin:
  1868, 1998 onarımı; Balat İştipol Sinagogu: Salma Tomruk Sk. 64, bianet'e göre depo olarak
  kullanılmış; Yeniköy Aya Paraskevi ve Aya Nikola; Silivri Ayios Spiridon). Kaynaksız Gaziantep
  yerleri (Karagöz Camii, İhsan Bey Camii, Pürsefa ve Yemiş hanları, zeytin değirmenleri) için de
  kaynak çıkmadı. Bunlar saha testine ve kullanıcı bildirimlerine kaldı.

## 3-5. adımlar (24 Aralık)
- ✓ Şehir rahatlık puanı: şehir sayfasında "Rahatlık" kartı. Şebeke suyu: İstanbul İSKİ
  (Kasım 2023), Gaziantep Sağlık Bakanı (Şubat 2023), Mersin için açıklama yok. 46 ilçe:
  OSM'de bank, tuvalet, engelli tuvaleti, içme suyu, çeşme, park, engelli otoparkı; TÜİK
  nüfusuna göre yüzdelik, 0-100. Sokak lambası OSM'de az olduğu için yok. Veri:
  tool/rahatlik/ (rahatlik.json, uret.py). Not: OSM kaydı az olan ilçe düşük çıkar.
- ✓ Gezgin rotaları (24): sunucu (paylasilan_rotalar, oy, yürüyüş, şikâyet; 3 şikâyette gizlenir;
  yürüyen başına paylaşana 10 puan) ve şehir sayfası. Bağlantı şimdilik yazı.
  ✓ Tıklanabilir bağlantı için GitHub Pages: Müslüm açtı (24 Aralık).
- ✓ Test ödülleri (23): puan_bakiye, 3 deneme ödülü (500/1500/3000), 6 haneli kod; Puanlarım.

- ○ Bağlantı uygulamada açılsın (Müslüm, 24 Aralık: "nihai hedefimiz açısından"): Play Store'a çıkınca Android App Links (site/.well-known/assetlinks.json); uygulaması olmayana rota sayfasında "MOLA'yı indir" düğmesi. Şimdilik sayfa rotayı yalnız okunur gösteriyor (meczupsanat.github.io/mola/r/).

## 6. adım bitti (24 Aralık 2026)
- ✓ Yönetici kodu (GitHub sırrı YONETICI_KODU; sunucuda yalnız şifreli özeti) ve Gizlilik ekranında "Yönetici kodu" girişi; 5 yanlışta bir saat kilit.
- ✓ Onay ekranı (yalnız yöneticide): fotoğraflar, sesler, şarkılar, yerel anlatım yerleri; her biri için kontrol listesi.
- ✓ 26: onaylı bildirim fotoğrafları yer sayfasında ("Gezginlerin fotoğrafları"), gönderene 100 puan.
- ✓ 14 (sesler): yer sayfasında "Bu yeri kendi sesinle anlat", en çok 2 dk, izin beyanı; onaylı sesler yer sayfasında dinlenir; 100 puan. Mikrofon izni eklendi; kayıt yalnız düğmeyle başlar.
- ✓ 28: şehir sayfasında "Yerel anlatımlar": yalnız o yerdeyken anlatılır, 3 "Burayı biliyorum" sonrası onaya düşer, 3 şikâyette gizlenir; onayda anlatana 100, doğrulayana 20 puan.
- ✓ 15: şehir sayfasında "Şehrin şarkısı": mp3/m4a (≤8 MB), özgün ya da anonim eserin kendi seslendirmesi; telif beyanı ve ücretsiz süresiz yayın izni; onayla oylamaya açılır; en çok oy alan şehrin şarkısı; 2 telif bildiriminde gizlenip yeniden onaya düşer; 100 puan. Kendiliğinden çalmaz.
- ✓ Katkılarım (Puanlarım) ve ilk katkıdan önce bir kez tanıtım.
- ✓ KVKK metni paylaşımlar, yerel anlatım konumu, ses ve şarkılarla güncellendi; "Verilerimi sil" ses ve şarkı dosyalarını da siler.
- ○ Avukata okutulacak: şarkı/ses yükleme beyanı ve izin metni, KVKK metni (yayından önce).


## Sıra (Müslüm, 24 Aralık 19.09)
Müslüm'ün sözleriyle: "Eksikler bitince kullanım kolaylığına bakalım ve ayrıca mola yı sosyal bir uygulama haline getirelim".
1. Eksikler (veri işleri: kısa hikâyeler, saatler, ücretler).
2. Kullanım kolaylığı.
3. Sosyal uygulama: rota paylaşma, ses kaydı, yer paylaşımı üstüne fotoğraf oylaması.

### Fotoğraf oylaması (Müslüm'ün fikri, öneriler onay bekliyor)
Müslüm: "en beğenilen ayasıfya fotoğrafı 1 ay boyunca ayasofya için kullanılır ve ardından gelen her yeni fotoğraf onunla yarışır".
- Yarışa yalnız onay ekranından geçmiş gezgin fotoğrafları girer; Commons fotoğrafı, bir gezgin fotoğrafı kazanana kadar kapak kalır.
- Kazanan en az 1 ay yerin kapağı (pin ve yer sayfası) olur; sonraki ay daha çok oy alan yeni fotoğraf onun yerini alır, eşitlikte eski kalır.
- Oy: hesap başına yer başına bir oy, kendi fotoğrafına oy yok; yalnız o yere uğramış ya da belli puanı geçmiş hesaplar oy verir (adsız hesaplarla oy şişirilmesin).
- Kazanan fotoğrafın sahibine puan; fotoğrafın altında gönderenin takma adı ve "Gezgin fotoğrafı" yazar.

## Rozet ve menü (25 Aralık, Müslüm: "sen karar ver")
- ✓ Grup pinlerinin altında ilçe ya da mahalle adı ("Fatih · 24 yer"); haritanın semt adları yalnız pin altında kalınca gizlenir.
- ✓ Menü: en üstte 112 ve KADES (Emniyet'in uygulamasının mağaza sayfası), sonra Keşif, Benim, Ayarlar; logonun yanında ≡ ve "Menü".
- ✓ "Onay bekleyenler" menüde yalnız yönetici kodlu hesapta.
- ✓ "Deneme notlarım" deneme döneminde herkese açık; yayına çıkarken yalnız yöneticiye.

## Sosyal özellikler (25 Aralık, Müslüm: "hepsine katılıyorum")
Önizleme: https://claude.ai/artifact/LwqeCjn7ZCgcUz8fCyaY88
- ✓ 1. Teşekkür: rotalara, onaylı fotoğraflara ve yerel anlatıcı seslerine; paylaşana uygulama açılınca tek haber. Sıralama yok.
- ✓ 2. Ayın kapağı: geçen ayın en çok teşekkür alan fotoğrafı yerin üst fotoğrafı olur, sahibine 100 puan; fotoğraflara yalnız uğrayanlar teşekkür eder.
- ✓ 3. Şehir damga defteri: şehir sayfasında, konulara göre setler (hanlar, camiler, müzeler...), kalabalık set 10 damgayla biter, paylaşılabilir. Set ödülü MOLA dostu işletmeler gelince açılacak.
- ✓ 4. Şehir bilgeleri: onaylı katkıyla unvan (Gezgin, 5 Kâşif, 20 Şehir bilgesi), reddedilen düşer; bilgenin yerel anlatım doğrulaması iki kişi sayılır. Unvan Katkılarım kutusunda.
- ✓ 5. Birlikte yürüyüş: paylaşımlar sayfasında; buluşma yeri yalnız MOLA yeri, gün ve saat, kısa not; katılımcı sayısı görünür, kim olduğu görünmez; 3 şikâyette gizlenir. (Paylaşılan rotadan yürüyüş açmak ve hatırlatma sonra.)
- ✓ 6. Yılın MOLA'sı: Puanlarım'da; bu yıl yürünen km, keşfedilen yerler, en çok dolaşılan semt, en sevilen tür, yılın ilk durağı; paylaşılabilir.
- ✓ Paylaşılan rotalarda başı ve sonu 200 m kırpılsın: gerek kalmadı, paylaşılan rota yalnız MOLA yerlerinin listesi, kimsenin yürüdüğü iz ya da konumu gitmiyor.
- ✓ 7. Öneri kutusu (menüde ve paylaşımlarda; geçenlere karar onay ekranında): kullanıcı kendi önerisini oylamaya açar, oylama 30 gün; geçmesi için oy verenlerin üçte ikisi evet ve en az 50 oy ya da son 30 günün aktif kullanıcılarının %10'u (hangisi büyükse). Geçen öneri MOLA ekibinin değerlendirmesine gelir. Ad ve logo da önerilebilir ama bu ayrıca duyurulmaz.

## Sonraya kalanlardan yapılanlar (25 Aralık 18.00, Müslüm: "yap yap")
- ✓ Damga seti ödülü: tamamlanan her set bir kez 200 puan (sunucuda set başına bir, günde en çok 5, en az 3 uğrama şartı). MOLA dostu yerler gelince puan orada indirime dönüşür.
- ✓ Paylaşılan rota kartında "Birlikte yürü": buluşma yeri rotanın ilk açık durağı olarak hazır gelir.
- ✓ Yürüyüş hatırlatması: katıldığın ya da açtığın yürüyüşten 1 saat önce telefon bildirimi; telefon yeniden açılınca geri kurulur.
- ○ Teşekkür haberinin uygulama kapalıyken gelmesi: bildirim sunucusu (Firebase) gerekiyor; Müslüm isteyince kurulum adımları yazılacak.

## Kullanıcı yolculuğu testleri ve tablet notları (25 Aralık 19.30)
- ✓ test/yolculuk/: 4 yolculuk (Kale'den Bayazhan'a yürüyüş; yer, Sevdiklerim, Gideceklerim, Rotam; rota paylaşma ve rotadan birlikte yürüyüş; öneri kutusu ve üç dilde ana ekranlar). Sahte konum, sahte sunucu.
- ✓ Bulunan hatalar: Puanlarım toplam satırı ve Ödüller kutusu dar telefonda taşıyordu.
- ✓ Müslüm'ün tablet notları: yer sayfasına "Fotoğraf paylaş" (fotoğraf oylaması beslensin diye), şarj seçilince şehrin bütün şarj noktaları, mahalle yazıları açık renk (pin katmanı yazı rengini siliyordu), menüde Keşif/Benim/Ayarlar açılır düğme, üst kısım ince ("Menü" yazısı yok), rota kartında ulaşım seçenekleri tek sırada.
- Müslüm'ün kuralı (25 Aralık): "Küçük yap demiyorum ... daha doğru boyutlandırılabilir diyorum" — yazılar okunur, düğmeler en az 44 yükseklikte; değişen şey yerleşim.
- Tablet kontrol listesi: https://claude.ai/artifact/FTHDx4Hc2yfVQQWWiCRfPp


## Sıradaki işler (Müslüm, 26 Aralık 17.00: "bunu sıraya al")
- ✓ (26 Aralık gece) Rotalarım: menünün "Benim" bölümünde sayfa. Üstte şu anki rota, altında ad
  verilip kaydedilen rotalar; her birinde Başla, Paylaş, Sil. "Rotayı al"
  kullanıcının rotasını silmez, listeye yeni rota ekler. "Rotam" penceresine
  "Kaydet" ve "Paylaş" gelir (paylaşmak için şehir sayfasına gitmek gerekmez).

## Şehir sayfası ve sosyal pencere (Müslüm, 26 Aralık 17.19-17.28)
- ✓ Şehir sayfası tek ekrana insin: Keşfin tek satır simge ve sayı; damga
  defteri simge şeridi (doluluk halkası, dokununca set açılır); MOLA'nın
  rotaları sağa sola kayan kartlar (sonraki kartın kenarı görünür); Rahatlık
  tek satır, dokununca ayrıntı; çevrimdışı harita en altta ince satır.
  Şehir defterim "Benim" menüsüne (bulunduğun şehir önce).
- ✓ Sosyal pencere: ana ekranda tek düğme, sekmeler: Şimdi, Rotalar,
  Yürüyüşler, Anlatımlar, Şarkı ve fotoğraf; bulunduğun şehre göre dolar.
  Menüdeki "Gezginlerin paylaşımları" buraya katılır.
- ✓ Anlık paylaşım (Müslüm'ün kararları): karakter sınırı; tam konum yok, yer
  ya da çevre adı gösterilir ("Sultanahmet Meydanı"); anlık yayınlanır;
  belli sayıdan sonra en eskiden başlayarak silinir; yorum zinciri yok,
  Teşekkür ve "Doğru değil" (3 kişi derse not solar). 140 karakter, çevrede son 50 not ya da 3 gün. Günlük sınır yok (Müslüm), iki not arası 1 dakika. Şehrin nabzı: altta ortada daire; üstünde yazı yok (Müslüm, 17.49: "yazı olmasın madem"), adı ekran okuyucuda ve uzun basınca; Siri'nin eski küresi gibi: koyu kürenin içinde geniş, yarı saydam, birbirine dolanıp kıvrılan renkli şeritler (Müslüm, 17.55: "evet işte bu"); alt çubuk yok, küre altta ortada tek başına, menü ve arama üstte kalır; ikonlar renkli kalır, her tür kendi rengiyle (Müslüm, 17.57) ve kabartmalı, kenarları içe kıvrılan küçük düğme üstünde, ortası öne çıkar (Müslüm, 18.12); balon şekli konuşma balonu kalır, ucundaki altın nokta fener gibi parlar, yeni notta yere ışık halkası yayılır (Müslüm: "dediğin gibi yapalım"); hareket kalp atışı gibi, derine çekilip öne gelir; renkler bakır, gül, mor, mavi. Yalnız yakında yeni not varken atar, sessizken durgun (Müslüm: "Hala evet"); Ekranlar daha sıcak (Müslüm: "soğuk olmasın"). Önizleme: https://claude.ai/artifact/ASinDbEX9eWUHM1HSVFje2
- ✓ Balon küçük: üstte yalnız yerin adı ("Sultanahmet Meydanı"), altında mesaj (Müslüm, 18.05).
- ✓ Balona dokununca büyür ve harita o yere yakınlaşır; tam not, Teşekkür, Doğru değil görünür (Müslüm, 18.07). Balon tasarımı: lacivertten mora ısınan zemin, bakır kenar, altın yer adı, altında yeri gösteren parlak nokta.
- ✓ Anlık paylaşımlar haritada balon olarak (Müslüm'ün fikri, 26 Aralık 17.31):
  önerim paylaşılan çevrenin üstünde küçük balon, birkaç saniyede solar, en
  fazla 3 balon, ses ve titreşim yok, rotada yürürken çıkmaz, dokununca
  sosyal pencerenin "Şimdi" sekmesi açılır, ayarlardan kapatılır. Onay bekliyor.

### 26 Aralık akşam: yapılanlar
- ✓ Şehir sayfası sadeleşti (Keşfin tek satır, damga halkaları, yana kayan rotalar, tek satır Rahatlık ve çevrimdışı); Şehir defterim menüde "Benim" altında.
- ✓ Şehrin nabzı penceresi: Şimdi (anlık notlar), Rotalar, Yürüyüşler, Anlatımlar, Şarkı. Not 140 harf, yer adıyla görünür, 1 dk ara, yer başına son 50 not ve en fazla 3 gün, 3 "Doğru değil" ile solar.
- ✓ Şehrin nabzı küresi altta ortada; yakında yeni not varken kalp gibi atar. Haritada en yeni 3 not balon, 10 sn sonra solar, yürürken çıkmaz; dokununca büyür, Teşekkür ve Doğru değil.
- ✓ Menüde renkli, kabartmalı ikonlar; lacivert morla ısındı, kartlarda bakır kenar; şehir sayfasında karşılama cümlesi.
- ✓ Rotalarım yapıldı (aşağıda).

### Veri turu (26 Aralık 21.45)
- ✓ Giriş ücreti eklendi (Bakanlık müze sitesi, Aralık 2026): Zeugma Mozaik Müzesi, Galata Kulesi, Galata Mevlevihanesi, Rumeli Hisarı, İslam Bilim ve Teknoloji Tarihi Müzesi, Mersin Müzesi. Uzaktan güncelleme dosyasına da yazıldı, kurulu APK'da da görünür.
- ✓ Rumkale: Bakanlık sitesi 18 Nisan 2018'den beri ziyarete kapalı diyor, DÖSİM listesi ise ücretsiz gösteriyor; kapalı işaretlenmedi, nota yazıldı.
- ✓ 27 Aralık veri turu: İstanbul Arkeoloji Müzeleri ücreti eklendi (turkishmuseums.com: vatandaşa 200 TL, yabancıya 15 €). Uzaktan güncelleme dosyasına da yazıldı.
- ○ Sıradaki ücret adayları: Hasan Süzer Etnografya (il müdürlüğü sayfası ücret ve saat vermiyor), Eski Şark Eserleri (✓ 30 Aralık: kendi sayfasından 200 TL / 15 €; ortak bilet sayfada yazmıyor), Büyük Saray Mozaikleri (30 Aralık: yalnız istanbul.com restorasyonda kapalı diyor, resmî duyuru bulunamadı; dokunulmadı), Hafıza 15 Temmuz (✓ 30 Aralık: ücretsiz, turkishmuseums.com), Gaziantep Mevlevihane Vakıf Müzesi (Bakanlık sayfası ücret vermiyor, saatleri çelişkili).

### 26 Aralık gece: Rotalarım ve genel deneme
- ✓ Rotalarım (menü > Benim): şu anki rota ve kayıtlı rotalar; Başla, Paylaş (mesajla ya da gezginlerle), Sil (geri alınabilir). "Rotayı al" artık Rotam'ı silmiyor; önceki rota "Önceki rotam" olarak kalıyor. Rotam penceresinde Kaydet ve Paylaş.
- ✓ Genel deneme testi (test/yolculuk/her_sayfa_test.dart): 15 menü sayfası, 8 yer, 3 dil, küçük telefon, büyük yazı; rota, arama, filtre, Şehrin nabzı. İki taşma düzeltildi.
- ✓ Gaziantep Kalesi (29 Aralık veri turu): kapalılık nedeni kaynağıyla yazıldı. Anadolu Ajansı (3 Aralık 2025): 2023 depremlerinde hasar gördü, restorasyon bitti, "kısa süre içinde" açılacak. Açıldığını gösteren resmî duyuru bulunamadı; Google 23 Aralık 2026'da hâlâ geçici kapalı gösteriyordu. Kapalı işareti kalıyor, açıldıysa kullanıcı bildirsin.
- ✓ "Yanındasın" bildirimi artık konum düğmesinin ve alt bandın üstünde duruyor.

### Yeme içme (27 Aralık 00.30, Müslüm: "biraz yeme içme yeri bulmaya çalış")
- ✓ 27 Aralık: OpenStreetMap lokantaları geri alındı (Müslüm: "Sadece sosyal tesisleri direkt alıyorduk"; kent lokantaları ve benzerleri dışarıda, "düşük imkanlı insanların hakkını girmeyelim"). Yalnız 9 belediye sosyal tesisi kaldı; diğer her yeme içme yeri Kültür Kriteri'nden geçmeli.
- ○ Gaziantep: Müslüm'ün saydığı Köşk ve Selçuk Usta (eski yer) hangi yer, ona soruldu; köklü kebapçı, beyrancı, katmerci, baklavacı ve lahmacuncular kaynaklarıyla tek tek puanlanacak.
- ○ Gaziantep ve Mersin'de OpenStreetMap kaydı az; bu iki şehir için başka kaynak (belediye listeleri, esnaf odaları, haberler) aranacak. Mersin'de 1966'dan beri açık bir esnaf lokantası Mut'ta ama pilot bölgenin dışında.

## Gemini raporu ve yeni tasarım: sıra (Müslüm, 28 Aralık 16.01: "tamam başla başka işler varsa onlarıda koy sıraya")
Müslüm sırayı tek seferde onayladı; her maddeye ayrıca sorulmaz. APK yalnız onun sözüyle.
- ✓ 1. Alerjen: "bazen" içerilen alerjen de hesaba katılıyor. Yalnız "bazen" içeren yemekte "uyar" yerine "içerebilir, mutlaka sor" deniyor; Hassasiyetlerim'de genelde ve bazen uyarıları ayrı satırda; seçilenleri her yemeğinde içeren yer önerilmiyor; menüsü değişen yerde "uyar" denmiyor.
- ✓ 2. Basamaksız yol: bulunamazsa yedek yol kullanılıyor ama rota kartında "Basamaksız yol şu an bulunamadı; bu yolda basamak olabilir" yazıyor.
- ✓ 3. Puan kayıpları: gönderim yoldayken yürünen metre kaybolmuyor; 5 km üstü yürüyüş paketlere bölünüyor; çevrimdışı biriken kalkışlar 20 dakika arayla gidiyor; aktarım yoldayken kazanılan puan da gidiyor; iki konum arası 2 dakikadan uzunsa ya da araçtaysan yürüyüş sayılmıyor.
- ✓ 4. Bildirimler: yaklaşma haberi gece (22.00-08.00), "Bugün sus" açıkken ve araçtayken gelmiyor; şehre geliş haberi gece ve susmada bekleyip sonra veriliyor (araçla gelmek engel değil).
- ✓ 5. Sunucu kuralları güncellendi (28 Aralık): puan, değerlendirme, ziyaret, oy ve bildirim fotoğrafı kuralları sıkılaştı; değerlendirme özetinde her kişinin oyu eşit sayılıyor. Askıya alma şartı Müslüm'ün kararını bekliyor.
- ✓ 6. Sahadaki yanlışlar: kapalı yerde saat durumu gösterilmiyor; Mersin hazır rotalarından kalıcı kapalı Kent Tarihi Müzesi çıktı (Höyükten sahile rotasına Atatürk Parkı eklendi); aramada "Istanbul", "kiz", şapkasız yazım bulunuyor; 118 dk "2 sa"; telefon yedeklemesi kapalı. (İmza anahtarı Müslüm'ün 21 Aralık kararıyla bekliyor.)
- ✓ 7. Yeni tasarım (kararlar 28 Aralık, önizleme https://claude.ai/artifact/BGN97TQLfupEMViak6sC97): renkler ve Gündüz/Gece/Güneşe göre; üst bölüm (MOLA yazan arama çubuğu, 5 km/Kategori/Açık/hava hapları); yer penceresi (küçük, tam ekran, kaydırılmış; Detay yok; düğmeler altta sabit; kalp ve yer imi fotoğrafın sağ altında; ⋯ içinde Uğradım ve Gitmek istemiyorum); alt bant (Rotam, Listelerim, küre, Şehir defterim, Konumum; kaydırırken saklanır); küre (Sıvı cam, Fener, İnci; her biri Gündüz tonları, Gece tonları, Gün batımı; Fener'de "Selçuklu yıldızı"); menü (112 ve KADES, Keşif, Topluluk, Benim, Ayarlar'da Görünüm ve Küre, Deneme); rota kartında Düz/Basamaksız/bank etiketleri.
- ✓ 8. Raporun kalanları, tek tek (yapılanlar: altın düğme silme düğmelerinde ✓; Günün hatırası kartına menüden ulaşma ✓, büyük yazıda kartın taşması ✓; keşif sisi araçta açılmıyor ✓; hizmet pinleri uzaktan seyreliyor ✓; akşam özeti boşken günü harcamıyor ✓; İskele martı sesi ✓; adında Cami geçen işletme ✓; yokuş hesabı (hafif yokuş, boş yükseklik) ✓; gece aydınlatma ızgarası ✓; hava bakılan şehre göre, boş sıcaklık 0 sayılmıyor ✓; oturum yenileme aynı anda bir kez ✓; oturup kalkan dinlenmiş sayılıyor ✓; yol tarifi hikâyeyi durdurup konuşuyor, ses dili her cümlede seçiliyor, Arapça ses ✓; ses imzası durdurulabiliyor ✓; yokuşsuz yolda da gece en aydınlık yol ✓; hazır rotada kapalı durak yazılıyor ✓; konum yokken başka şehirden rota çizilmiyor ✓; hedefin dibinde "uzun yol için" çıkmıyor ✓; 12 Beltur tesisine semt adı ✓; Balino Panayia çift kaydı birleşti ✓; İstanbul şarj noktalarının İngilizce tarifleri ✓; çevrimdışı harita indirmesinden vazgeçilebiliyor, yarım kalan silinir ✓; Verilerimi sil kodda denetlendi ✓; en büyük yazıda (2 kat) taşmalar: nabız sekmeleri, haftalık seri, nabız başlığı ✓; panellerde klavye yazı kutusunu örtmüyor ✓; dokunma alanları en az 48 piksel (arama çubuğu 4 piksel yükseldi, fotoğraftaki düğmelerin dokunma payı), kontrast Android ölçütüyle gece ve gündüz sınanıyor ✓; Arapçada İngilizce kalan 158 metin ve şablon çevrildi (yönetici onay ekranı ve KVKK metni İngilizce kalıyor; Arapça bilen biri kontrol etmeli) ✓; 3B görünümde altın binalar için yerlerin ekran konumu tek istekle soruluyor ✓; web'de fotoğraflar izin başlığı olmayan sunucudan da görünüyor; ekran ölçeği etiketini Flutter kendisi ekliyor ✓; fotoğraf yüklemede 403'te oturum yenileme kalıyor, Supabase deposu süresi dolan anahtara 403 verebiliyor ✓). Telefonda denenecekler: çevrimdışı harita karo sınırı, keşif sisi çokgeni, seyir noktası keşif puanı, arka planda Bugün sus. çevrimdışı harita indirme sınırı; harita pin belleği ve kasma; keşif sisi araçta açılmasın; başka şehirde aramada şehir değişsin; GPS yokken uzak rota; hizmet pinleri kümelensin; "0 m'de uzun yol için"; yol tarifi bitişi; yokuş hesabı; gece aydınlatma ızgarası; sesli okuma çakışmaları ve Arapça ses; ses imzasının iptali; hareketsizlik ve dinlenme sırası; akşam özeti; çevrimdışıyken puanların boşalması; altın düğme silme düğmelerinde; büyük yazıda taşmalar; klavye çakışması; kontrast ve dokunma boyutları; Günün hatırası kartına ulaşma; web'de fotoğraflar; Arapça şablonlar ve büyük-küçük harf.

## Raporda kalanlar (Müslüm, 29 Aralık 15.55: "yapılması gereken her şeyi")
- ✓ 1. Yol tarifi anahtarı uygulamadan çıktı; tarif MOLA'nın sunucusu üzerinden istenir (hesap başına günde 300 tarif). Sunucu yoksa yedek yürüyüş yolu kullanılır.
- ✓ 2. Saati bilinmeyen çarşı ve atölye 10.00-18.00 arası öneriye girer, satırda "saati bilinmiyor, gidersen bize yaz" yazar; saat yazılmaz, gece önerilmez.
- ✓ 3. Askıya almada yalnız yerde 7 gün içinde bulunmuş ve hesabı değerlendirdiği gün en az 7 günlük olanlar sayılır; son 30 gün ve önceki dönem de bunlardan hesaplanır.
- ✓ 4. KVKK aydınlatma metninin Arapçası (Türkçe metin esas); Türkçe ve İngilizce metin yol tarifi akışına göre düzeltildi. Yayından önce bir hukukçu gözden geçirmeli.
- ✓ 5. Okuma hızı (Yavaş, Normal, Hızlı; Ayarlar'da); yakındaki yer bildiriminde kilit ekranında da görünen "Dinle" düğmesi; "Kaç dakikam var?" (Keşif'te; süreye sığan yerler sırayla Rotam olur); "O zaman ve şimdi" sürgüsü (eski fotoğrafı ve bugünkü fotoğrafı olan yerlerde).
- ✓ 6. Harita ekranı dosyası 4.836 satırdan 2.579 satıra indi (hava, listeler, yer panelleri, çevre, rota, yolculuk ayrı dosyalarda; davranış aynı). Dil: Flutter'ın kendi yazıları seçilen dilde; Arapçası olmayan yeni yazı testte yakalanıyor. 29 Aralık'ta Müslüm'ün sözüyle ("baştan doğru yapacaksın") sabit yazılar Flutter'ın standart dil dosyalarına (lib/l10n/metin_tr/en/ar.arb) taşındı; değişken cümleler ve Arapça şablonlar dil() ile kalıyor.
- Telefonda denenecekler: yol tarifinin sunucudan gelmesi, kilit ekranındaki Dinle düğmesi, okuma hızı, Kaç dakikam var, O zaman ve şimdi sürgüsü, Arapça Flutter yazıları.

## Gemini raporunun tam denetimi (Müslüm, 29 Aralık 16.58: "Geminin raporunu detaylı incele bak bakalım eksik bir şey kalmış mı")
Raporun 19 başlığı ve öneriler, her iddia tek tek bugünkü koda karşı yeniden denetlendi; tutanlar düzeltildi.
- ✓ Harita: çevrimdışı ayrıntı yakınlığı karo sınırına göre (Gaziantep 14, İstanbul 13, Mersin 15); pin fotoğrafı belleği sınırlı; harita yazıları büyük harfe zorlanmıyor, dil değişince harita yazıları da değişiyor; sanal çit ve keşif sisi çokgenleri doğru yönde, sisteki adalar ayrı; yer seçilince başka şehre geçiliyor; seçili pin ve hizmet simgeleri ortalı.
- ✓ Yol: 40 m içinde geçilen dönüşler atlanıyor, ilk dönüş yutulmuyor; yokuş 30 m pencereyle ölçülüyor; rota kartında kapalı durak ve sebebi; mesafe bilinmezse başka yol önerisi.
- ✓ Ses: uzun hikâye cihaz sesinde parça parça okunuyor; müzik yalnız durum değişince ayarlanıyor; yeniden dinleyince bitiş yeniden sayılıyor; cihaz sesinde geri/ileri düğmeleri önceki/sonraki cümle; elle kaydırınca otomatik kaydırma 4 sn bekliyor.
- ✓ Puan ve dinlenme: seyir noktasından uzaklaşmak sayacı sıfırlamıyor; 2 dakikadan uzun konum boşluğu içeride sayılıyor; 15 dakika yürümeyince dinlenme sayacı sıfırlanıyor.
- ✓ Değerlendirme: yalnız elle "uğradım" denen yerde son 7 gün şartı yazılıyor; değerlendirme silinebiliyor; rozet hemen yenileniyor.
- ✓ Arayüz: menüden açılan panelde dışarı dokunmak haritaya, geri tuşu menüye götürüyor; tanıtımın son sayfasında Geç yok; kilo kutusu ondalık klavye ve aralık uyarısı; Göster kartında yazılan cümle silinebiliyor; Gitmek istemiyorum'dan sonra Geri al; çevrimdışı harita silinmeden önce soruluyor; fotoğraf seçimi 2400 piksele küçültülüyor; web'de 3B düğmesi ve kamera yok.
- ✓ Dil: mühürde Türkçe büyük İ, Arapça yazı sağdan sola; Arapçada mesafe م ve كم, ondalık ٫; cümle bölmede kısaltma ve sıra sayıları; aynı gün birden çok oyun ayrı saatleriyle; 40 kadar sağdan sola yerleşim düzeltmesi.
- ✓ Veri: gece yarısını geçen kapanış saatleri; yaz saati bilinmeyen yerde saat uydurulmuyor; cami tanıma adın sonuna bakıyor; Ayşe Hafsa Sultan Türbesi çift kaydı birleşti; Galata Kulesi'nde yanlış mimar bilgisi çıktı; semti eksik 140 yerin mahalle ve ilçesi OpenStreetMap'ten eklendi (artık her yerin semti var).
- Bekleyen (Müslüm'ün kararı): imza anahtarı; yayın ayarları (küçültme ve kod denetimi) imza anahtarıyla birlikte.
- Yapılmayan: yer verisini sıkıştırılmış dosyalara taşımak (büyük değişiklik, uygulamanın açılışında fark edilir bir yavaşlık şimdilik yok); harita stilinde Arapça yazı biçimi ve gece ışıltısı kendi harita stiline geçişte.
- Telefonda denenecekler: yol tarifinin sunucudan gelmesi, kilit ekranında Dinle, arka planda Bugün sus, çevrimdışı karolar, keşif sisi.

## 29–30 Aralık 2026 — Derin denetim, görsel tasarım, canlı sunucu, yayın ve GitHub düzenlemesi
- ✓ **Dalga 1 (`4e69ee8`):** Kritik istemci, harita, puan, yol geçidi (`yol` Edge Function CORS/sınır/timeout), `PinFotolari` bellek/dispose, kategori filtresi, ses/bildirim ve oturum yenileme düzeltmeleri.
- ✓ **Dalga 2 (`ed05ad7`):** Supabase Storage RLS ve yükleme kotaları (`supabase/migrations/20261229200000_guvenlik_ve_storage_rls.sql`), `iceriklerimi_kaldir()` (KVKK m.11), topluluk anti-abuse kuralları, `Basamaksız yol` KVKK m.6 açık rıza onayı ve güncel TR/EN/AR KVKK aydınlatma metni.
- ✓ **Dalga 3 (`bc20849`):** 15 hatalı Wikimedia/Vikiveri eşleşmesinin temizlenmesi, `ResizeImage` koruması, polis evi kaydının çıkarılması, Mersin Atatürk Evi saat/mahalle düzeltmesi, çok dilli uzak ücretler, gündüz modu kontrastları ve Arapça RTL düzeltmeleri.
- ✓ **Dalga 4 (`0b6dca6`):** Müslüm'ün görsel ön izleme onaylarıyla kompakt alt bant, pil dostu Nabız küresi, çerçeveli `28×28` şarj/hizmet rozeti, yumuşatılmış UV/SnackBar, `"Kaç dakikam var?"` hapı, kapalı yerlerde de birincil `"Beni oraya götür"`, kategori renkli mühürlü 9:16 `HatiraKarti`, fotoğraflı/hız düğmeli `SesliKapsulEkrani`, tutamaca kadar kesintisiz Girih panel süslemesi ve 112/KADES kartı.
- ✓ **Dalga 5 (`8939886`) & Şehrin Nabzı Akış/Anlatım (`39ed995`):** Konum kapalıyken İstanbul (Tarihî Yarımada) varsayılan açılışı, `"Uzaktan bakıyorsun"` bandının kaldırılması (X ile kapanan şehir bandı korundu), yer panelinde tek sabit `⚡ Anlık notlar` özet kartı + ayrı kaydırılabilir pencere, Şehrin Nabzı'nda birleşik **Akış** sekmesi (açılır anlık not kutusuyla) ve **Anlatım** sekmesinin kendi özgün yapısına dönmesi (625/625 test yeşil).
- ✓ **Canlı Supabase yayını (`a6a5254`):** `supabase/setup-cli@v1` için `github-token` eklendi; `20261229200000_guvenlik_ve_storage_rls.sql`, misafir giriş, yönetici kodu ve `yol` Edge Function canlı sunucuya uygulandı (`Sunucu (Supabase)` yeşil).
- ✓ **Play Store yayın hazırlığı (`82c0c20`):** Canlı TR/EN/AR Gizlilik Politikası ve Veri Silme sayfası (`site/gizlilik/index.html` → `https://meczupsanat.github.io/mola/gizlilik/` ve `#veri-silme`, GitHub Pages yayında), `"Deneme notlarım"` yayın (`release`) kilidi + widget testi, Android release imzalama (`android/app/build.gradle.kts`, `.gitignore`) + CI `.aab` (`mola-play-aab`) üretimi ve `docs/YAYINLAMA.md` kontrol listesi.
- ✓ **GitHub düzenlemesi (`acb9bbb`):** 14 eski tek seferlik dal ve 16 tek seferlik workflow temizlendi (yalnız `main` + canlı `gosteriler` dalı ve 4 ana workflow kaldı: `CI`, `Gösteriler`, `Sunucu (Supabase)`, `Web sayfası`), `README.md` ve `CLAUDE.md` güncellendi, `.github/SECURITY.md` + Türkçe Issue/PR şablonları + 9 Türkçe etiket eklendi, Secret Scanning + Push Protection + Dependabot güvenlik güncellemeleri açıldı.

### Yayına çıkarken kalan adımlar (proje sahibi tarafı — ayrıntı: `docs/YAYINLAMA.md`)
- ○ Upload keystore (`upload-keystore.jks`) oluşturup yedeklemek ve 4 GitHub Secret'ı (`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`) eklemek; ardından CI'dan `mola-play-aab` indirmek.
- ○ Gerçek Android cihazda 1–2 gün saha testi (Mapbox harita, GPS/yürüyüş takibi, ön plan bildirimi, ekran kapalı sesli hikâye, fotoğraf yükleme, `Verilerimi sil`, TR/EN/AR) ve Play Console `FOREGROUND_SERVICE_LOCATION` incelemesi için kısa ekran videosu.
- ○ `lib/ekran/kvkk.dart` ve `site/gizlilik/index.html` metinlerinin hukukçu gözden geçirmesi; Play Console Gizlilik/Veri Silme URL'lerinin ve Data Safety/izin beyanlarının girilmesi; Kapalı test kanalından başlanması.
- ○ İleri sürümler (V1.1+): Hesap bağlama / yedekleme (e-posta veya Google ile giriş), misafir hesap açılışında CAPTCHA (topluluk koruması 30 Aralık'ta yapıldı), iOS sürümü ve açık kaynak lisansı kararı (şu an tüm hakları saklı).

### Veri turu (30 Aralık 2026 — Tur 1: Mersin)
- ✓ **Mersin'e 9 doğrulanmış yeni yer eklendi:** Dondurmacı Halil (1960, 9/10), Gülnar Oteli Gastronomi Konağı (belediye konağı, Aralık 2026 Michelin Bib Gourmand), Denizden Restoran ve Yöreden Kafe (Denizkızı sosyal tesisleri), Memoş Tantuni Merkez (1964, 7/10, zincirleşen markaların yalnız ilk/merkez yeri kuralıyla elle onaylı), Mersin Garı (1886/1955, Vikiveri `Q6820602` + Commons fotoğrafı), Yoğurt Pazarı (1829–1830), Taş Bina (`kapali: true`, Kent Müzesi restorasyonu + Commons fotoğrafı) ve Karamancılar Konağı (`kapali: true`, Mutfak Kültürü Evi restorasyonu).
- ✓ **Mersin Eski Camii (`osm-w396129316`) zenginleştirildi:** 1865 Bezmialem Valide Sultan Vakfı çeşmesi ve 1870 Sultan Abdülaziz cami tarihçesi (TR/EN/AR).
- ✓ **Tamamlayıcı veriler:** Semt (`semtler.dart`), saat (`calisma_saatleri.dart`), yemek türü (`yemek_turleri.dart`), alerjen/yemek (`yemekler.dart`: tantuni, cezerye, kerebiç), Vikiveri/Commons fotoğrafları ve EN/AR çevirileri eklendi.
- ○ **Sonraya kalanlar (Mersin):** Göksel Tantuni (Pozcu Sahil Merkez — OSM'de kesin bina koordinatı bulunamadığından koordinat uydurulmadı); Hz. Miktad (Muğdat) Camii mevcut yeni cami kuralı gereği eklenmedi.
- ○ **Yeni şehir sırası:** Önce mevcut 3 şehir (Mersin ✓ → Gaziantep → İstanbul) derinleştirilecek; ardından **4. şehir olarak Antalya** eklenecek (proje sahibi kararı, 30 Aralık 2026).

### Veri turu (30 Aralık 2026 — Tur 1b: Mersin İl Geneli)
- ✓ **Mersin kapsamı tüm ile açıldı:** `lib/model/pilot_bolge.dart` içine isteğe bağlı `kapsamMerkezi` alanı eklendi; `mersin` bölgesi `merkez: LatLng(36.7955, 34.6200)` korunarak `kapsamMerkezi: LatLng(36.60, 33.92)`, `kapsamMetre: 145000` olarak genişletildi (Tarsus'tan Anamur'a 13 ilçe eksiksiz kapsamda; Gaziantep ile çakışma yok).
- ✓ **123 doğrulanmış yeni yer eklendi** (`lib/veri/mekanlar/mersin_il.dart`; toplam yer sayısı 1.144 → **1.267**, Mersin: 59 → **182**): Silifke (35: `alaeddin-camii-silifke` ve `afrodisias-tisan` dâhil), Tarsus (27: `aziz-pavlus-su-kuyusu`, `kervan-humus-tarsus` 1950 9/10 dâhil), Erdemli (22), Mut (10), Anamur (7; `anamur-muzesi` `kapali: true`), Mezitli (4), Toroslar (4), Aydıncık (4), Yenişehir (3), Akdeniz (2), Çamlıyayla (2), Bozyazı (2), Gülnar (1).
- ✓ **Tamamlayıcı veriler:** 123 semt (`semtler.dart`), 123 EN çeviri (`pilot_mekanlar_en.dart`), 123 AR özet + `Humusçu` (`arapca.dart`), 110 Vikiveri kimliği (`mekan_vikiveri.dart`), **88 doğrulanmış Commons fotoğrafı** (`mekan_fotograflari.dart`, toplam 569), 12 açılış saati (`calisma_saatleri.dart`), 14 Müzekart kaydı (`muzekart.dart`), 2 ücret kaydı (`ucret_ekleri.dart`), `kervan-humus-tarsus` yemek türü ve `humus` bağlantısı eklendi.
- ✓ **Hatalı veri koruması:** `nusret-mayin-gemisi-kultur-parki` ve `akkale-erdemli` için hatalı Vikiveri eşleşmeleri dışlandı; Vikipedi'deki yazım/içerik hataları (Kleoptra, Donultaş, Uzuncaburç'taki Anazarba karıştırması vb.) düzeltilerek özgün özetler yazıldı.
- ✓ **Geniş il çevrimdışı harita uyarlaması:** `lib/harita/cevrimdisi_harita.dart` içine `cevrimdisiGenelSiniri` eklendi; geniş illerde (Mersin, ileride Antalya) boş deniz/dağ karolarını 12. seviyede indirmek yerine genel çerçeve `8–11` (veya `8–10`) seviyesinde bırakılır, yer çevreleri hemen sonraki seviyeden devam eder (Mersin 932 → 475 karo ≤ 700; İstanbul `8..12` 374, Gaziantep `8..12` 502).

### İnceleme düzeltmeleri (30 Aralık 2026, Müslüm'ün onayıyla)
- ✓ **Alerjen:** Dondurmacı Halil'e dondurma (süt), Kervan Humus'a tereyağlı sıcak humus (susam, süt; bazen et) işlendi. Süt seçene ve vegana artık "uyar" denmiyor. Kural: bir yerin metninde geçen her yemek `yemekler.dart` içinde de olur.
- ✓ **Tehlikeli yerler:** Peynirlikönü (1.429 m) ve Çukurpınar mağaraları Müslüm'ün sözüyle (30 Aralık) tehlike uyarısı ve 2001 kazasının anlatımıyla haritada; uygulama oraya yol tarifi, öneri ve puanla çağırmaz (`Mekan.tehlikeli`). Adamkayalar'ın iniş uyarısı üç dilde.
- ✓ **Mersin saat ve ücretleri:** 14 müze ve ören yerinin yaz ve kış saati Bakanlığın müze sayfalarından (turkishmuseums.com) yazıldı; 12 yerin giriş ücreti, 2 yerin ücretsiz olduğu eklendi. Mersin Atatürk Evi'nin saati kaldırıldı (iki resmî kaynak çelişiyor). Belediye kafelerinin saat kaynağı "Google Haritalar" olarak düzeltildi.
- ✓ **Mersin konumları:** 9 yerin yuvarlatılmış konumu Kültür Envanteri ve Vici.org ile düzeltildi (Olba 2,8 km, Üçayaklı 3,4 km kaymıştı). Çift Cemilli Kalesi birleştirildi (Mersin 180 → 179 yer). Olba'da duran Uzuncaburç fotoğrafı yerine taşındı, Tarsus Müzesi'nin eski bina fotoğrafı kaldırıldı.
- ✓ **Mersin sınırı:** Bütün il kalıyor (Müslüm, 30 Aralık 2026). 145 km'lik çember yerine il sınırı kullanılıyor (`lib/veri/sehir_sinirlari.dart`, Natural Earth, kamu malı; 2 km pay). Adana, Karaman, Ereğli, Ermenek ve Pozantı artık "Mersin" sayılmıyor; 179 yerin hepsi içeride.
- ✓ **Gaziantep ve İstanbul sınırı:** Onlar da il sınırına geçti; Kilis, Birecik, Halfeti, Gebze ve Yalova artık dışarıda (`lib/veri/sehir_sinirlari.dart`).
- ✓ **Akış:** İnternet yokken "paylaşım yok" yerine "yüklenemedi, yeniden dene" yazıyor (Anlatım, Foto ve Ses sekmelerinde de). Sıralama bütün kartlara uygulanıyor.
- ✓ Yürüyüş ve yerel anlatım kartları da "En yeni"de paylaşıldıkları ana göre diziliyor (`20261230190000_akis_paylasma_ani.sql`).
- ✓ **Şarj noktaları:** Şimdiki hali kalıyor (Müslüm, 30 Aralık 2026).
- ✓ **Gizlilik metni:** Uygulamanın yaptığına göre düzeltildi (Mapbox'a giden konum, saklama süreleri, hesap numarası olmadan silme); web sayfası uygulamayla aynı metni taşıyor. Adres aramasında konum 1 km'ye yuvarlanıyor. Süresi dolan notlar, uğrama kayıtları ve yol tarifi sayaçları sunucuda her gün siliniyor (`gunluk_temizlik`).
- ○ Yurt dışına aktarımın hukuki dayanağı ve uzun süre kullanılmayan misafir hesapların silinmesi: hukukçu ve Müslüm'ün kararı.

### Veri turu (30 Aralık 15.45, yalnız İstanbul)
- ✓ Deniz Müzesi giriş ücreti (turkishmuseums.com: yetişkin 60 TL, öğrenci 30 TL).
- ○ Tekfur Sarayı Müzesi: İBB sayfasında yabancıya 50 TL ve 300 TL diye iki ayrı ücret yazıyor, tarih yok; eklenmedi.
- ✓ 30 Aralık akşam: Kandilli Rasathanesi Müzesi ücretsiz, randevuyla (Boğaziçi Üniversitesi sayfası). Müze Gazhane ve Adalar Müzesi için resmî ücret sayfası bulunamadı.
- ✓ 31 Aralık: Yıldız Sarayı (Büyük Mabeyn Köşkü) ücreti ve son girişi, Yıldız Çini ve Porselen Fabrikası ücreti (millisaraylar.gov.tr). Doğançay ve Galatasaray müzeleri için resmî sayfa bulunamadı.
- ✓ 31 Aralık akşam: Adalar Müzesi ve Sepetçiler Kasrı saatleri, Fikret Otyam Müzesi kalıcı kapalı (Google Haritalar). Ayrıntı INCELEME_30_ARALIK.md madde 18.
- ○ 1 Ocak durumu: İstanbul'da saati bilinmeyen müze ve yeme içme yeri kalmadı denecek kadar az (randevulu Kandilli ve Florence Nightingale, Google'da saatsiz Beltur ve İBB tesisleri). Ücreti bilinmeyen 40 müzenin çoğu belediye ya da özel müze; resmî ücret sayfası olmayanlar her turda yeniden aranmıyor, kullanıcı bildirimiyle tamamlanacak.
- ○ İstanbul'da ücreti bilinmeyen 40 müze daha var (Galatasaray, Doğançay, Gazhane, Kandilli, Adalar Müzesi gibi); her turda birkaçına bakılıyor.

### Veri turu (30 Aralık 2026 — Tur 2: Gaziantep)
- ✓ **6 doğrulanmış yeni yer eklendi** (`lib/veri/mekanlar/gaziantep.dart`; toplam yer sayısı 1.266 → **1.272**): Yesemek Taş Ocağı ve Heykel Atölyesi (UNESCO Geçici Listesi, `muze.gov.tr`: ücretsiz), Gaziantep İslam Bilim Tarihi Müzesi (Şahinbey Belediyesi, ücretsiz), Araban Kalesi, Mekki Kutnu Atölyesi (Yaşayan İnsan Hazinesi Abdülkadir Mekki, Yeni Han Z/20), Yemenici Hayri Usta (2021 KTB Yaşayan İnsan Hazinesi 02.0051 Mehmet Orhan Çakıroğlu) ve Orkide Pastanesi (Gazi Muhtar Paşa merkez, zincirleşen markaların ilk/merkez yeri kuralı; 8/10).
- ✓ **5 doğrulanmış Commons fotoğrafı eklendi** (`mekan_fotograflari.dart`): `zeugma-mozaik-muzesi`, `yesemek-tas-ocagi`, `rumkale`, `osm-n11813667091` (Şelale Park), `osm-w255538601` (Akkent Parkı).
- ✓ **7 çalışma saati, 2 ücret, 4 alerjen bağlantısı:** `islam-bilim-tarihi-muzesi-gaziantep`, `mekki-kutnu`, `yemenici-hayri-usta`, `orkide-pastanesi`, `boztoprak-baklava`, `zeki-inal-baklava`, `kasap-selcuk-usta` (yaz ve kış saatleriyle); `yesemek-tas-ocagi` ve `islam-bilim-tarihi-muzesi-gaziantep` ücretleri; `orkide-pastanesi` (`katmer`, `dondurma`), `boztoprak-baklava` (`baklava`), `zeki-inal-baklava` (`baklava`), `kasap-selcuk-usta` (`kulbasti`, `kiyma-kebabi`) alerjen eşleşmeleri; `semtler.dart`, `pilot_mekanlar_en.dart`, `arapca.dart`, `mekan_vikiveri.dart` ve `yemek_turleri.dart` eksiksiz güncellendi.
- ○ **Sonraki Gaziantep adayları:** Mehmet Bülent Fıstıkçı Sedef Kakma Atölyesi (2025 KTB Yaşayan İnsan Hazinesi 02.0099; kesin bina koordinatı doğrulaması bekliyor), GBB Erikçe Mutfak Sanatları Merkezi, Koçak Baklava (merkez), Ciğerci Ali Haydar Usta, Dürümcü Recep Usta (1977 merkez), Rumkale Cam Teras, Alleben Göleti, Emine Göğüş / Oyun ve Oyuncak / Hasan Süzer fotoğraf ve resmî tarife eksikleri. (`Haydi Sofraya` sosyal yardım noktası kuralı gereği eklenmez.)

### Veri turu (30 Aralık 2026 — Tur 2b: Gaziantep Kalite Düzeltmesi)
- ✓ `omeriye-camii` hatalı Vikiveri eşleşmesi (`Q20896012` — Kıbrıs Lefkoşa Ömeriye Camii) kaldırıldı; `imam-cagdas` (`lahmacun`) ve `kosk-kebap` (`kiyma-kebabi`, `simit-kebabi`) alerjen eşleşmeleri eklendi.
- ○ `gaziantep-zooloji-muzesi` yuvarlak koordinatı `(37.033, 37.3)` müze binasının kesin konumu doğrulanınca ve Gaziantep 800 m çevrimdışı harita hücre kotasıyla (52 < 53) uyumlu biçimde güncellenecek (hayvanat bahçesi genel koordinatı `37.039678, 37.295269` yeni hücre açıp `cevrimdisi_harita_test.dart`'ı kırdığı için bu turda geri alındı).

### Topluluk koruması (30 Aralık 2026)
- ✓ Şikâyet, oy, paylaşım, yükleme, yol tarifi ve yönetici girişi sınırları yazıldı (`20261230180000_topluluk_korumasi.sql`); Onay ekranında "Şikâyetler" ve "Yayın koruması". Ayrıntı: `INCELEME_30_ARALIK.md`, 9. madde.
- ○ Yayına çıkarken "Yayın koruması" açılacak; yönetici kodu en az 16 karakter olacak (`YAYINLAMA.md`).
- ○ Gerçek ödülden önce uğramayı yerinde doğrulama; CAPTCHA (Müslüm'ün kararı).

### Müslüm'ün telefon denemesi (31 Aralık 2026)
- ✓ Aylık şehrin şarkısı, kâşif adı, kazanınca ne olacağı, Akış'taki +, yeme ve havalimanı simgeleri, kümeye dokununca kayma, tek küre, haritada kasma. Ayrıntı: `INCELEME_30_ARALIK.md`, 14. madde.
- ✓ İstanbul'un doğusu, kuzeyi ve Adalar (147 yer, 28 belediye tesisi) ile 23 köklü lokanta, şekerci, pastane ve kahve. Ayrıntı: `INCELEME_30_ARALIK.md`, 15. madde.
- ✓ Müslüm'ün gönderdiği yedi kaynakla eksikler: 46 simge yer ve Ebristan, 5 yüzyıllık marka, 18 değerli lezzet yeri, Dağpazarı Kilisesi. Sonra 17 yer daha: İstanbul'un dünya mutfakları (11), Gaziantep (3), Mersin (3). Kaledeki müzenin fotoğrafı ile Panorama 25 Aralık ve Havara'nın giriş pinleri düzeltildi. Ayrıntı ve açık adaylar: `INCELEME_30_ARALIK.md`, 16. madde.
- ✓ Yerin sayfasında kaç kişinin sevdiği; 21 yerin ve 28 açık alanın saati, 12 yerin ücreti, 24 simge yerin uzun hikâyesi. Ayrıntı: `INCELEME_30_ARALIK.md`, 17. madde.
- ✓ 98 yerin saati Google Haritalar'dan; 13 yer kapalı işaretlendi. Ayrıntı: `INCELEME_30_ARALIK.md`, 18. madde.
- ○ Google'da da saati olmayanlar: Florence Nightingale, Adalar Müzesi, Kandilli Rasathanesi Müzesi, Mersin Su Müzesi, Taşucu ve Silifke Atatürk Evleri, Yassıada müzeleri, X Media, birkaç Beltur ve sosyal tesis.
- ○ Mağazadan önce: Google'dan alınan saatlerin kaynağı işletmelerin kendi bilgisiyle değiştirilecek.
- ○ Küçükyalı Arkeopark: kesin konumu bulununca eklenecek.
