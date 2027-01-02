# 30 Aralık 2026 incelemesi: bulgular ve yapılanlar

Bu dosya, depoda çalışmaya devam edecek herkes (Gemini, Claude) için yazıldı.
Müslüm, 29-30 Aralık'taki değişikliklerin baştan sona incelenmesini istedi.
İnceleme Claude tarafından yapıldı, düzeltmeler Müslüm'ün tek tek onayıyla
`main` dalına gönderildi.

- **Karşılaştırılan:** `ee4dce0` (önceki son sürüm) ile `6774261` (30 Aralık 13.03).
- **Bugünkü durum:** `fca6460` ve sonrası.
- **İncelenen sürümde sonuç:** `flutter analyze` temiz, 627 testin hepsi geçti, eski
  testler silinmemiş ya da gevşetilmemiş, geçmişte sızmış anahtar bulunmadı.

## Başlamadan önce

1. `git pull` yap; aşağıdaki işler senin son gördüğün sürümden sonra yapıldı.
2. Aşağıdaki "Müslüm'ün kararları" bölümünü geri alma; değişecekse önce ona sor.
3. Bir işe aynı anda yalnız bir kişi baksın; aynı dosyalar çakışır.
4. `flutter analyze` ve `flutter test` temiz olmadan gönderme.
5. `supabase/` klasörü `main`'e girince canlı sunucuya, `site/` klasörü girince
   herkese açık web sayfasına kendiliğinden kurulur. İş düzeni gereği bunlarda da önce
   Müslüm'ün onayı alınır.

## Yapılan düzeltmeler

### 1. Alerjisi olana eksik bilgi (`ee328f3`)

- **Bulgu:** Süt alerjisi seçen birine Dondurmacı Halil için "Cezerye genelde sana
  uyar" deniyordu; dükkânın asıl ürünü olan dondurma listede yoktu. Kervan Humus'ta
  süt seçene ve vegana "Humus genelde sana uyar" çıkıyordu; oysa kendi metnimiz
  humusun tereyağlı ve pastırmalı olduğunu söylüyor.
- **Çözüm:** `lib/veri/yemekler.dart` içine `dondurma` (genelde süt; gluten, kuruyemiş,
  yumurta olabilir) ve `tereyagli-humus` (genelde susam ve süt; et olabilir) eklendi,
  iki yere bağlandı.
- **Kural:** Bir yerin metninde geçen her yemek `yemekler.dart` içinde de olur.
- **Test:** `test/servis/alerjen_test.dart`.

### 2. Tehlikeli yerler gezi yeri gibi duruyordu (`ee328f3`)

- **Bulgu:** Peynirlikönü (1.429 m, Türkiye'nin bilinen en derin mağarası) ve
  Çukurpınar mağaraları uyarısız doğa pini olarak çıkıyordu. Buralara yalnız donanımlı
  mağaracılar girebilir; Peynirlikönü'nde 2001'de bir mağaracı öldü. Adamkayalar'ın
  tehlikeli inişi de yazmıyordu.
- **Çözüm:** İki mağara önce çıkarıldı, sonra Müslüm'ün sözüyle uyarısıyla geri kondu:
  "1 ve 2 yi geri koy ama tehlikesini bildir. Ölen mağaracıdan da bahsedersin insanlar
  tehlikesini daha net anlar." Özet, sayfanın başındaki kırmızı uyarı ve hikâye tehlikeyi ve
  Ağustos 2001'deki sel kazasını anlatıyor (üç dilde; kişinin adı yazılmaz).
  `Mekan.tehlikeli` işaretli yerde "Tehlikeli" rozeti çıkar; yer önerilmez, damga setine
  ve semt sayfasına girmez, "Beni oraya götür" ve "Rotama ekle" düğmeleri ile uğrama puanı
  yoktur, yanına gelene davet yerine uyarı bildirimi gider. Adamkayalar'a "Kabartmalara
  dik ve tehlikeli bir kaya inişiyle ulaşılıyor. Tek başına gitme." notu üç dilde eklendi.
- **Kural:** Uzmanlık ya da donanım isteyen yer ancak `tehlikeli: true` ve `kapaliNedeni`
  ile eklenir. Bu iki mağaranın uyarısını kaldırma.
- **Test:** `test/veri/tehlikeli_yerler_test.dart`.

### 3. Mersin müze saatleri ve ücretleri (`8db4d11`)

- **Bulgu:** Yeni eklenen saatlerden Bakanlığın müze sitesinde (turkishmuseums.com)
  karşılığı bulunanların hiçbiri tam tutmuyordu. Yaz saatleri hiç girilmemişti; uygulama
  yazın açık müzeye "kapalı" diyecekti. Yetişkin ücretleri eksikti. Belediye kafelerinin
  saat kaynağı "Denizkızı" yazılmıştı, ama incelenen Denizkızı sayfalarında saat yok.
- **Çözüm:** `lib/veri/calisma_saatleri.dart`, kaynak turkishmuseums.com, 30 Aralık 2026:

| Yer | Kış | Yaz | Yaz ayları |
| --- | --- | --- | --- |
| Cennet ve Cehennem | 08.15-16.45 | 08.15-20.45 | Mayıs-Eylül |
| Astım Mağarası | 08.15-16.45 | 08.00-18.45 | Nisan-Eylül |
| Narlıkuyu Mozaik Müzesi | 08.15-16.45 | 08.15-18.45 | Nisan-Eylül |
| Silifke Müzesi | 08.15-16.45 | 08.45-17.15 | Nisan-Eylül |
| Uzuncaburç | 08.15-16.45 | 08.15-18.45 | Nisan-Eylül |
| Alahan Manastırı | 08.15-16.45 | 08.15-18.45 | Nisan-Eylül |
| Aya Tekla | 08.15-16.45 | 08.15-18.45 | Nisan-Eylül |
| Aziz Pavlus Kilisesi | 08.15-17.00 | 08.15-19.00 | Nisan-Eylül |
| Aziz Pavlus Kuyusu | 08.15-17.00 | 08.15-19.00 | Nisan-Eylül |
| Tarsus Müzesi | 08.30-17.00 | 08.30-19.00 | Nisan-Eylül |
| Kızkalesi | 09.00-17.00 | 10.00-19.00 | Nisan-Ekim |
| Kanlıdivane | 09.00-17.00 | 10.00-19.00 | Nisan-Ekim |
| Mamure Kalesi | 08.00-17.00 | 09.00-20.00 | Temmuz-Eylül |
| Anemurium | 08.00-17.00 | 09.00-20.00 | Temmuz-Eylül |

- Mersin Atatürk Evi'nin saati kaldırıldı: muze.gov.tr ile turkishmuseums.com çelişiyor.
  `veri/yer_guncellemeleri.json` da eski sürümlerde bu saati kapatıyor.
- Belediye kafelerinin ve Kervan Humus'un saat kaynağı "Google Haritalar" oldu.
- `lib/veri/ucret_ekleri.dart`: 12 yerde yetişkin 200 TL (yabancı ziyaretçi Cennet ve
  Cehennem ile Astım'da 12 €, öbürlerinde 3 €). Alahan ve Aya Tekla ücretsiz.
  Alahan ve Elaiussa Sebaste Müzekart listesinden çıktı.
- **Kural:** Doğrulanamayan ya da iki resmî kaynağın çeliştiği saat yazılmaz (Müslüm,
  24 Aralık). Müzelerde yaz ve kış saati birlikte girilir.
- **Test:** `test/veri/mersin_verisi_test.dart`.

### 4. Mersin konumları, çift kayıt ve fotoğraflar (`8db4d11`)

- **Bulgu:** 10 yerin konumu dakikaya yuvarlanmıştı; yol tarifi kişiyi araziye
  götürebilirdi (Olba yaklaşık 2,8 km, Üçayaklı 3,4 km kaymıştı). Cemilli Kalesi iki kez vardı.
  Olba'nın fotoğrafı aslında Uzuncaburç'taki Zeus Tapınağı'ydı. Tarsus Müzesi'nin
  fotoğrafı eski binayı gösteriyordu. Kırkkaşık Bedesteni'nin özeti ile hikâyesi
  çelişiyordu. Uzuncaburç'ta tiyatronun kapalı olduğu yazmıyordu.
- **Çözüm:** 9 konum Kültür Envanteri ve Vici.org ile düzeltildi (Tece, Yanıkhan,
  Öküzlü, Tapureli, Üçayaklı, Olba, Mezgitkale, Mancınık Kalesi, Hançerkale).
  `kaleburnu-kalesi` silindi. Fotoğraf Uzuncaburç'a taşındı, Tarsus Müzesi'ninki
  kaldırıldı. Kırkkaşık metni "Ulu Cami'ye gelir sağlamak için" oldu. Uzuncaburç'a not
  eklendi. Mersin'de iki mağara geri gelince 181 yer var.
- **Kural:** `36.583333` gibi dakikaya yuvarlanmış konum ikinci bir kaynakla
  denetlenmeden girilmez.

### 5. Şehir sınırları komşu illere taşıyordu (`aa54b30`, `e160b46`)

- **Bulgu:** Mersin 145 km'lik bir çemberdi; Adana, Karaman, Ereğli, Ermenek, Pozantı ve
  Dipkarpaz "Mersin" sayılıyordu. Aynı sorun Gaziantep'te (Kilis, Birecik, Halfeti) ve
  İstanbul'da (Gebze, Yalova) vardı. İslahiye ise Gaziantep'in dışında kalıyordu.
- **Çözüm:** Üç şehir de gerçek il sınırını kullanıyor: `lib/veri/sehir_sinirlari.dart`
  (Natural Earth, kamu malı) ve `PilotBolge.sinir` / `sinirPayiMetre`. `kapsamMetre`
  yalnız kaba elemedir. İstanbul'un üçüncü halkası (Adalar ve Tuzla kıyısı) elle çizildi,
  çünkü kaynakta yok.
- **Kural:** Yeni bir şehir (ör. Antalya) eklenince sınırı da çokgen olarak eklenir.
- **Test:** `test/model/pilot_bolge_test.dart`.

### 6. Akış bağlantı yokken "paylaşım yok" diyordu (`e160b46`)

- **Bulgu:** `nabiz_tumu.dart` bütün sunucu hatalarını yutup boş liste gösteriyordu.
  "En yeni" yalnız anlık notları sıralıyor, öbür kartlar araya karışıyordu.
- **Çözüm:** Ortak `YuklenemediSatiri` (bilesenler.dart) "yüklenemedi, yeniden dene"
  diyor; bir tür gelmezse gelenler duruyor. Anlatım, Foto ve Ses sekmelerinde de aynı.
  En yeni, Yakınımda ve En faydalı bütün kartlara uygulanıyor.
- **Kural:** `catchError` ile boş liste dönüp "yok" yazma; hatayı kullanıcıya söyle.
- **Test:** `test/ekran/akis_test.dart`.

### 7. Gizlilik metni uygulamanın yaptığını tam anlatmıyordu (`fca6460`)

- **Bulgu:** Mapbox'a bisiklet, scooter ve yedek yürüyüş tarifinde rotanın iki ucunun,
  aramada da konumun gittiği yazmıyordu. "Standart sözleşme hükümleri" deniyordu ama
  böyle bir sözleşme kaydı yok. Süresi dolan notlar, uğrama kayıtları ve yol tarifi
  sayaçları ancak biri yeni kayıt yazınca siliniyordu. Veri silme sayfası, uygulaması
  olmayan kişiden yalnız uygulamada görünen numarayı istiyordu.
- **Çözüm:** Metin üç dilde düzeltildi (`lib/ekran/kvkk.dart`), `site/gizlilik/index.html`
  aynı metni taşıyor. Adres aramasında konum yaklaşık 1 km'ye yuvarlanıyor
  (`yol_servisi.dart`). Sunucuda `gunluk_temizlik` işi (pg_cron, her gün 04.17) notları
  3 günden, öbür iki kaydı 7 günden sonra siliyor; canlı sunucuya kuruldu.
- **Kural:** Bir veri akışı değişirse önce `kvkk.dart`, sonra aynı metinle web sayfası
  değişir; test ikisini karşılaştırır.
- **Test:** `test/veri/gizlilik_sayfasi_test.dart`.

### 8. Mersin'in ilçe yerlerinde hikâyeler kısaydı

- **Bulgu:** `mersin_il.dart` içindeki 120 yerin hepsinin hikâyesi bir iki cümleydi (ortanca
  196 harf).
- **Çözüm:** `lib/veri/hikayeler/mersin_il.dart` dosyasında 105 uzun hikâye var; il listesindeki
  yerlerin 17'si dışında hepsi tamam. Her hikâye kaynağıyla bir kez daha karşılaştırıldı,
  kaynağın söylemediği ayrıntılar çıkarıldı. Haritadan çıkan tek kayıt Kaleburnu Kalesi
  ("Cemilli Kalesi"nin çift kaydı).
- **Kısa kalanlar (yeterli kaynak bulunamadı ya da işletme):** Tarsus Saat Kulesi, Miralay
  Ahmet Bey Camii, Eski Tarsus Evleri, Hacı Paşa Saat Kulesi, Alaeddin Camii (Silifke),
  Belenkeşlik Kalesi, Sarayın Kulesi, Hançerkale, Demirciören Ören Yeri, Korasion, Kıbrıs Şehitliği,
  Mersin Kültür Parkı ile beş kafe ve lokanta. Kaynak bulunursa aynı dosyaya eklenir.
- **Kural:** Her hikâye altındaki kaynağa dayanır, efsane ve rivayet metinde ayrılır.
  Kaynağı yetmeyen yer kısa kalır.
- **Test:** `test/veri/uzun_hikaye_test.dart`.

### 9. Topluluk koruması (`20261230180000_topluluk_korumasi.sql`)

- **Bulgu:** Şikâyet, oy, paylaşım, yükleme, yol tarifi ve yönetici girişindeki sınırlar
  yayın için yeterli değildi. Depo herkese açık olduğu için ayrıntı buraya yazılmaz.
- **Çözüm:**
  - **Şikâyet:** Her şikâyet ilk andan Onay ekranındaki "Şikâyetler" bölümüne düşer.
    İçerik ancak güvenilir hesapların şikâyetiyle kendiliğinden gizlenir. Yöneticinin
    "Kalsın" kararı kalıcıdır. Rota, yerel anlatım, birlikte yürüyüş ve şarkıda aynı kural;
    "Doğru değil" denen anlık notlar da aynı listede.
  - **Yönetici girişi:** Kod en az 16 karakterse başkalarının denemesi yöneticiyi
    bekletmez. "Sunucu (Supabase)" iş akışını elle çalıştırmak bekleyen sınırı sıfırlar.
  - **Ortak kaynaklar:** Depo alanı ve yol servisinin günlük hakkı sınırlandı. Hak dolunca
    yedek yürüyüş yolu kullanılır.
  - **Yayın koruması anahtarı:** Müslüm'ün sözü (30 Aralık): "Önemli olan yayına çıkınca
    yaşamamak bunları". Deneme döneminde kapalıdır, oy ve puan kısıtlanmaz. Açılınca yeni
    hesabın oyu 3 gün sonra sayılır, ilk gün daha az paylaşır. Hesap sayısı 200'e
    ulaşırsa kendiliğinden açılır.
  - **Bildirim:** Sunucu fotoğrafı almazsa bildirimin yazısı yine gider.
- **Kural:** Yeni bir şikâyet, oy ya da paylaşım işlevi eklenince aynı yardımcıları kullanır:
  `sikayet_hazirla`, `oy_siniri`, `yeni_hesap_mi`. Yeni şehir (ör. Antalya) eklenince
  `sehir_gecerli` ve tablolardaki şehir listeleri de güncellenir.
- **Kural:** Eski bir işlevi yeniden yazarken bu dosyadaki son hâlinden başla; daha eski
  bir migrasyondan kopyalamak korumayı geri alır.
- **Test:** `test/ekran/sikayet_onay_test.dart`, `test/durum/geri_bildirim_gonderici_test.dart`.
  Sunucu kuralları yerel bir Postgres'te denendi.

### 10. Fotoğrafın üstündeki yazılar okunmuyordu

- **Bulgu:** Fotoğrafı çekenin adı beyaz ve gölgeli yazılıyordu; açık renkli fotoğrafta,
  gündüz görünümünde de çoğu fotoğrafta kayboluyordu. "O zaman / Şimdi" yazıları da öyleydi.
  Yer penceresi tam ekrana açılınca ad "Haritada gör" düğmesinin altında kalıyordu. "Ayın
  kapağı" rozeti dinleme sayfasında geri okunun altına giriyor, kapak fotoğrafı yüklenmezse
  yedek fotoğrafın sahibiyle üst üste biniyordu.
- **Çözüm:** `FotografYazisi` (bilesenler.dart) yazıyı koyu bir şeridin üstüne koyar; bembeyaz
  fotoğrafta bile en az 7:1 karşıtlık kalır, gece ve gündüz aynıdır. Uzun ad en çok üç satıra
  iner. Yazının köşesini `yaziYeri` ile sayfanın kendisi seçer.
- **Düğmeler (Müslüm: "Tamam onuda yap"):** Dinleme ve yer sayfasındaki geri oku aynı koyulukta
  bir yuvarlağın içinde (`FotografGeriDugmesi`). Onay ekranındaki seçim halkası, eklenen
  fotoğrafı silme düğmesi ve "O zaman / Şimdi" çizgisi de açık fotoğrafta seçiliyor.
- **Kural:** Fotoğrafın üstüne yazı konacaksa `FotografYazisi` kullanılır. 29 Aralık'taki
  yalnız gölgeli künyeye geri dönülmez. Yer penceresi ayrıdır: orada fotoğrafın üstüne
  hiçbir şey konmaz (13. madde).
- **Test:** `test/ekran/fotograf_yazisi_test.dart`.

### 11. "En yeni"de yürüyüş ve yerel anlatım sona diziliyordu (`20261230190000_akis_paylasma_ani.sql`)

- **Bulgu:** `sehir_yuruyusleri` ve `sehir_yerel_yerleri` kartın ne zaman paylaşıldığını
  döndürmüyordu.
- **Çözüm:** İkisi de artık `olusturma` alanını döndürüyor, Akış buna göre sıralıyor. Yürüyüşün
  `zaman` alanı buluşma saatidir, sıralamada kullanılmaz. Kimin neyi gördüğü ve izinler
  değişmedi. Eski uygulama yeni sunucuyla, yeni uygulama eski sunucuyla çalışır.
- **Kural:** Bu iki işlev yeniden yazılacaksa bu dosyadaki son hâlinden başlanır.
- **Test:** `test/ekran/akis_test.dart`. Sunucu tarafı yerel bir Postgres'te eski hâliyle
  karşılaştırıldı.

### 12. "Beni oraya götür" düğmesinin yazısı kayboluyordu (Müslüm: "Düzelt, sonra APK")

- **Bulgu:** Küçük telefonda ya da büyük yazıda düğmede yalnız yürüyen adam kalıyordu. Yer
  sayfasındaki eş düğme normal telefonda da kesiliyordu; "Sevdiklerime ekle" gibi yazılar
  sözcüğün ortasından bölünüyordu.
- **Çözüm:** Yazı önce ölçülür (`yaziSigar`). Sığıyorsa düğme eskisi gibi tek satırdır,
  sığmazsa iki satıra iner, o da yetmezse kendi satırına geçer; Dinle ve Rotama ekle altına
  yan yana dizilir. Yer sayfasındaki ve Rotam'daki düğme çiftleri `DugmeCifti` kullanır.
- **Kural:** Ana düğmenin yazısı `ellipsis` ile kesilmez. Yan yana iki düğme `DugmeCifti` ile konur.
- **Test:** `test/ekran/gotur_dugmesi_test.dart`.

### 13. Yer penceresi sadeleşti (Müslüm: "Fotoğrafların üstü çok dolu")

Yeni düzen Müslüm'e çizilerek gösterildi, "Evet böyle iyi" dedi. Her yerde aynıdır.

- **Fotoğraf:** Üstünde yalnız açık/kapalı bilgisi durur (sol alt köşe, koyu şeritte; açıkken
  yeşil, kapalıyken kırmızı), boyu değişmedi (152). Sahibi ve lisansı hemen altında
  yazar; lisans gereği kaldırılamaz. "Haritada gör" ve kapatma düğmesi kalktı. Pencere aşağı
  çekerek, geri tuşuyla ya da dışına dokunarak kapanır; ekran okuyucu tutamaktan kapatır.
- **Kalp, yer imi ve ⋯:** Fotoğrafın altında, sağ kenarda, sık durur (her biri 30 × 48).
  Tür ile MOLA puanı tam karşısında tek satırdadır. Yer darsa tür puanın altına iner, puan
  hiçbir telefonda alta inmez (Müslüm'ün telefonu 360 genişliğinde; ilk hâlinde puan orada
  alta düşmüştü). 48 pikselin altındaki en yalnız bu üç düğmede ve onun isteğiyle var. Yerin adı bütün satırı kullanır.
- **Açık/kapalı yazısı:** "Açık - kapanış 17:00", "Kapalı - açılış 09:00" (Müslüm: "Şu an
  demeye gerek var mı"). Gün adı yalnız karışacaksa yazar: açılış yarından sonraysa ya da
  bugün o saat geçmeden gün boyu kapalıysa (`gunYaz`). Bilinmiyorsa "Saati bilinmiyor"
  yazar; saat uydurulmaz.
- **Çerçeveler (`ZiyaretKutulari`):** Gezi süresi, ücret ve Müzekart her yerde bu sırayla;
  saat fotoğrafın üstünde olduğu için burada yinelenmez. Ücretin ilk cümlesi
  çerçevede (`ucretOzeti`), ayrıntısı ve kaynağı aşağıdaki satırda. Kapalı ve tehlikeli yerde
  çerçeve yerine yalnız uyarı kutusu durur; o yerlerde "genelde sakin" tahmini de yazmaz.
- **Gezginlerden:** Yerin sayfasında tek not durur: en çok teşekkür alan, yoksa en yenisi.
  Gerisi "Tümünü gör"de. Bölüm orada olana ve daha önce uğramış olana hep görünür; uzaktan
  bakana yalnız not varsa, düğmesiz görünür (Müslüm: "uzaktan bakan için ekranda fazlalık").
  Not, fotoğraf ve ses yakındayken buradan paylaşılır. "Orada olmak" gerçek konuma bakar,
  haritada elle seçilen noktaya değil. Yandaki yerin notu artık bu sayfaya karışmaz.
- **Yere git:** Akış'taki notta "Yere git" haritada rota çizer, yerin adı sayfasını açar.
- **Sesler Akış'ta:** Yer için kaydedilen ses onaydan sonra Akış'a da düşer
  (`20261230210000_yer_sesleri_akista.sql`, `sehir_sesleri`). Kayıt izni ve gizlilik metni
  (uygulama ve site) buna göre güncellendi. Eski sunucuda işlev yoksa Akış hata vermez.
- **Günlük not sınırı:** Müslüm 26 Aralık'ta "olmasın" demişti; 29 Aralık'ta eklenen sınır
  denemede kalktı, yalnız "Yayın koruması" açıkken işler. İki not arasındaki bir dakika kalır.
- **Bildirim pencereleri:** "Bilgi yanlış" ile "Fotoğraf paylaş" aynı yazıyla açılıyordu.
  Şimdi ilki neyin yanlış olduğunu sorar ve yalnız MOLA ekibinin göreceğini söyler (boş
  gönderilmez, eklenen fotoğraf için yayın izni istenmez). İkincisi yalnız fotoğraf ister,
  onaydan sonra nerede görüneceğini söyler. Gönderince teşekkür pencerenin üstünde çıkar.
- **Ayasofya:** Ücret eklendi (istanbul.com, Ekim 2026). Kış saati iki gezi sitesinden
  (09.00-19.30, cuma öğlen kapalı); resmî çizelge yok, yaz saatinde anlaşamadıkları için
  yazın "Saati bilinmiyor" yazar. T.C. vatandaşının üst kat ücreti bulunamadı.
- **Dil dosyaları:** Aynı anahtar iki kez yazılırsa son yazılan öncekini sessizce ezer; bunu
  artık bir test yakalıyor.
- **Kural:** `anlik_not_yaz` yeniden yazılacaksa bu dosyadaki son hâlinden başlanır.
- **Test:** `test/ekran/yer_penceresi_test.dart`, `fotograf_yazisi_test.dart`,
  `dalga5_ozellikler_test.dart`, `test/yolculuk/sehrin_nabzi_test.dart`. Sunucu tarafı yerel
  bir Postgres'te denendi.

### 14. Müslüm'ün telefonunda gördüğü sorunlar (31 Aralık, `20261231020000_ayin_sarkisi_kasif_adi.sql`)

- **Şehrin şarkısı:** Süresi yazmıyordu, gerçekten de yoktu; en çok oylanan hep üstte
  duruyordu. Artık Ayın kapağı gibi aylık: ayın en çok oy alanı sonraki ay boyunca şehrin
  şarkısıdır, gönderen 100 puan alır, oylar her ay baştan sayılır. Geçen ay hiç oy yoksa
  son şarkı sürer. Sunucuda `sehrin_sarkisi(p_sehir)`, zamanlayıcı yok; ayın ilk isteğinde
  yazılır. Ay İstanbul saatiyle bölünür.
- **Fotoğraf:** Kazananın ne kadar süre kapak olacağı ve puanı gönderme penceresinde,
  Akış'ta ve yerin sayfasında yazıyor.
- **Ses ve yerel anlatım:** Onaylanınca MOLA'ya ekleneceği yazıyor. Fotoğraf, ses ve yerel
  anlatıma isteğe bağlı **kâşif adı** eklendi (`lib/ekran/kasif_adi.dart`; sunucuda
  `kasif_adi_yaz`, `kasif_adlari_getir`). Ad ayrı tablodadır: hesap silinince o da silinir.
  Onaylanan katkının adı değiştirilemez, çünkü onay ekranında görülen ad yayınlanır.
  Eksik yer bildirimi yayınlanmadığı için ad istemez; fotoğrafı varsa fotoğrafa yazılır.
- **Akış'taki +:** Dokunma alanı yalnız yazıdaydı, şimdi bütün satır not kutusunu açar.
- **Yeme içme pinleri:** Türü bilinmeyen yer fincanla çiziliyordu. `mekanSimgesi` artık
  `yemek_turleri.dart`'a bakar, bilinmeyen yer çatal bıçaktır.
- **Yanlış yere yakınlaşma:** Kümeye dokununca üyelerin ortalamasına gidiliyordu; artık
  dokunulan pine gidilir.
- **Havalimanı:** Uçak simgesi (`hizmetSimgesi`), minibüs durağı da kendi simgesiyle.
- **Nabız küresi:** Şimdilik yalnız Selçuklu yıldızı (`acikKureler`). Öbürleri silinmedi;
  Müslüm isterse listeye geri eklenir.
- **"Tümü"nde kasma:** Kümeleme her çizimde bütün yerleri birbiriyle karşılaştırıyordu
  (113 ms); ızgarayla 2 ms, sonuç aynı. Sokak yakınlığında yalnız çevredeki pinler çizilir
  (`pinYaricapi`), 3B haritada fotoğraflı pin en çok 60. Gerçek telefonda ölçülmedi.
- **İstanbul:** Harita artık bütün şehri göstererek açılır. Doğusu gerçekten boştu: 18
  Aralık'taki OpenStreetMap çekimi 29,08 boylamında bitiyordu. 15. maddede dolduruldu.
- **Eski uygulama** yeni sunucuyla çalışmaya devam eder; hiçbir işlevin imzası değişmedi.

### 15. İstanbul'un geri kalanı ve köklü lezzetler (31 Aralık)

- **Köklü yeme içme:** 23 yer eklendi (`lib/veri/mekanlar/istanbul_koklu.dart`, İngilizcesi
  `istanbul_koklu_en.dart`): lokanta, köfteci, büryancı, şekerci, pastane, börekçi,
  kahve ve meyhane. Hepsi en az 50 yıllık; 18'i kriterden 8 ve üstü, 5'i 7 aldı
  (`elleOnayli`). Yanında türü, yemekleri ve alerjenleri, semti, Arapça özeti var.
- **Zincirleşenler:** Hacı Bekir (Bahçekapı), Cafer Erol (Kadıköy), Baylan (Kadıköy),
  Karaköy Güllüoğlu ve Sultanahmet Köftecisi'nin yalnız en eski dükkânı girdi; kural
  gereği Müslüm'ün onayına sunulur. Yeni şube eklenmez.
- **Alınmayanlar:** Şahin Lokantası (Beyoğlu) ve Köfteci Arnavut (Balat) kalıcı kapanmış.
- **Saatler:** Kaynakları çelişen ya da bulunamayan yerlere saat yazılmadı (Hacı Abdullah,
  Cafer Erol, Hünkar, Karaköy Güllüoğlu, Sarıyer Börekçisi, İsmail Ağa).
- **Alkol:** Agora, Ayaspaşa Rus Lokantası ve 1924 İstanbul `alkolluYerler` listesinde;
  "Alkol servis edilen yerleri önerme" seçiliyken önerilmez.
- **İstanbul'un geri kalanı:** 18 Aralık çekiminin kutusu (40,95-41,20 enlem, 28,05-29,08
  boylam) dışında kalan her yer: Adalar, Maltepe, Kartal, Pendik, Tuzla, Ataşehir, Ümraniye,
  Sancaktepe, Çekmeköy, Beykoz, Şile, Sarıyer'in kuzeyi, Arnavutköy, Çatalca. 147 gezi
  yeri ve 28 belediye tesisi (`lib/veri/mekanlar/osm_dogu.dart`, artık elle tutulur).
- **Eleme:** `tool/osm/isle.py` ölçüleri, sonra tek tek bakış. Aynı parkın parçaları tek yere
  indi (Nezahat Gökyiğit'in adacıkları, Tuzla Yaşam Vadisi), site bahçesi ve fidanlık çıktı,
  tarihi doğrulanan camiler ve kiliseler girdi, geçmişi bilinmeyen yeni camiler girmedi. Su kemerleri, deniz fenerleri, Aya Yorgi,
  Troçki'nin evi, Riva ve Kilyos kaleleri gibi 60 kadar yerin kendi metni var.
- **isle.py'de iki hata düzeldi:** Kayıtlı yerleri alanların sırasına bakarak okuyordu, elle
  yazılan dosyalardaki yerleri atlayabiliyordu. İl sınırı kaba olduğu için kıyı köyleri
  (Garipçe, Kilyos, Rumelifeneri) dışarıda kalıyordu; artık uygulamadaki 2 km pay var.
- **Kapalı olanlar:** Kilyos Kalesi askerî bölgede, Damatrys Sarayı girişe kapalı;
  ikisi de nedeniyle haritada. Yassıada'ya düzenli vapur olmadığı notta yazıyor.
- **Eşleri:** 172 tuvalet, otogar ve durak, 498 bank ve bütün ilin sokak aydınlatması da
  eklendi (`hizmet_noktalari.dart`, `assets/aydinlatma/istanbul.json`, 66 KB'tan 155 KB'a).
- **Bulunamayan:** Küçükyalı Arkeopark'ın kesin konumu; bulununca eklenecek. Uzun hikâyeler
  (`hikayeler/`) henüz yok; veri görevi tamamlayacak.
- **Geçici dal:** `osm-istanbul-dogu` yalnız veri çekmek içindi, işi bitti; silinebilir.
- **Çevrimdışı harita:** İstanbul 574 karo (sınır 700), ayrıntı seviyesi
  değişmedi.
- **Test:** `test/veri/istanbul_dogu_test.dart`; 360 dp, üç dil ve büyük yazı resimleri
  `tool/ekran_resimleri/yeni_yerler_test.dart`.

### 16. Müslüm'ün gönderdiği kaynaklarla eksiklerin tamamlanması (31 Aralık)

Müslüm yedi kaynak gönderdi: "verdiğim tüm verileri kullan işte, işe yarar olan her
şeyi değerlendirelim". Her biri haritayla karşılaştırıldı.

- **Yüzyıllık Markalar Derneği:** Beyaz Fırın (Kadıköy), Hafız Mustafa (Bahçekapı),
  Cemilzade (Selamiçeşme), Turing Yüzyıllık Markalar Müzesi, Splendid Palas (Büyükada).
- **Kültür Portalı:** Sitenin kendisi buradan açılmadı; yer adları arama sonuçlarından
  karşılaştırıldı. Kız Kulesi, Galata Köprüsü ve Çiçek Pasajı gibi 46 büyük yerin hiç
  olmadığı görüldü: `istanbul_simge.dart`. OpenStreetMap elemesi bunları, etiketleri
  farklı olduğu için atlamıştı. "Büyük Mabeyn Köşkü"nün adı artık Yıldız Sarayı ile başlıyor.
- **UNESCO ve Yaşayan İnsan Hazineleri envanteri:** Sayfalarda atölye adresi yok.
  Adresi doğrulanan tek yeni atölye Ebristan (Hikmet Barutçugil) eklendi.
  Abdülkadir Mekki ve Mehmet Orhan Çakıroğlu zaten vardı.
- **Kültür Yolu Festivali lezzet noktaları (İstanbul 235, Gaziantep 69, Mersin 46):**
  İstanbul'dan 18 yer seçildi: `istanbul_lezzet.dart`. Kurallar Müslüm'ün sözleri:
  "Ortaya bir değer koyuyorsa 50 yılı esnetebiliriz" ve "Çok da abartıp 50 tane
  Karadeniz pidecisi, 30 tane Urfa lahmacuncusu falan koyma". Her türden bir iki yer;
  zincirlerin yalnız ilk dükkânı.
- **Odatv lezzet listesi:** Site erişimi engelledi, okunmadı.
- **Yapay zekâ önerisi (metin):** "Üretimi görülebilen" türler (kurukahveci, turşucu,
  fırın, muhallebici) seçimde kullanıldı. Google'dan toplu veri çekme önerisi kullanılmadı.
- **Mersin:** Dağpazarı Kilisesi (Mut) eklendi.

- **Denemede yakalanan:** Yeni yer türleri (Turşucu gibi) Arapçada İngilizce görünüyordu;
  çevrildi, testi eklendi. Safa Meyhanesi alkollü yerler listesinde.
- **İstanbul'un dünya ve azınlık mutfakları:** Müslüm: "İstanbul gibi bir metropolde bu
  doğru bir bakış açısı değil, İstanbul'un kendi kültürü bu kozmopolit yapısından geliyor
  zaten." Her mutfaktan bir iki yer, toplam 11: Tarihî Odabaşı Çiğbörekçisi, Giritli,
  Madam Despina, Jash, Antiochia, Haçapuri, Dubb Indian, Çok Çok Thai, Pizzeria Pera,
  Kafe Ara, Neolokal.
- **Gaziantep ve Mersin ("Mersin Antep için de ekle"):** Omaç, Katmerci Abdo Usta,
  Sakıp Usta; Kerebiççi Hayri Usta, Bedii Usta (Tarsus), Kiremithane.
- **Kaledeki müzenin fotoğrafı (`panorama-muzesi`):** Müslüm gördü: fotoğraf 25 Aralık
  Panorama Müzesi'nindi. İki müzenin adı çok benziyor. Yerine kalenin girişini gösteren
  bir Commons fotoğrafı kondu.
- **Panorama 25 Aralık ile Havara'nın pinleri:** Dış cephede duruyordu; ikisinin de girişi
  iç avluda. Müslüm'ün tarifi (merdivenlerden çık, sağdaki yapıya doğru 50 m; müzenin
  girişine dönükken Havara 20 m solda) OpenStreetMap'teki bina çizgilerine (w1005620789,
  w1005620787) oturtuldu. Giriş tarifi üç dilde yer sayfasında. Yerinde ölçülmedi, tahmini.

Açık kalanlar:

- ○ Yemek adları (Kazandibi gibi) Arapçada hâlâ İngilizce açıklamayla görünüyor.
- ○ Konumu bulunamadığı için eklenmeyenler: Kök
  Kardeşler (Beykoz), Paçacı Necip Usta, Sabırtaşı, Tarihî Fener İşkembecisi,
  Küveloğlu Han Pide Fırını, Avrupa Pasajı, Haliç Tersaneleri, Kristal İstanbul.
- ○ Adresi doğrulanamayan ustalar: Hüsamettin Yivlik, Mehmet Bülent Fıstıkçı (Gaziantep),
  Mehmet Tamdeğer (Istanbul Mehmet zilleri, Esenyurt; konumu yalnız Google'da).
- ○ **Gaziantep (Gemini'nin alanı), aday:** Eyüpoğlu Camii (OSM w1143100351, 37.06083,
  37.378177), Gaziantep Kültür Tarihi Müzesi, Saklı Konak Bakır Eserleri Müzesi,
  Özen Tahin Helva (1950; konumu bulunamadı). Bilgileri doğrulanmadan eklenmedi.
  Tarihî Hacı Baba Et Lokantası Malatya markası olduğu için alınmadı.
- ○ **Mersin, aday:** Al Oda, Arsinoe, Titiopolis, Sağlıklı Roma Yolu, Ziya Efendi (cezerye),
  Kerebiççi Oğuz. Konumları ve geçmişleri doğrulanmalı.

### 17. Kaç kişinin sevdiği, saatler, ücretler ve uzun hikâyeler (31 Aralık, `20261231170000_yer_sevenleri.sql`)

Müslüm: "tamam yapsana bu eksikleri de dostum".

- ✓ **Kaç kişi sevdi:** Kalbe basınca adsız hesapla `yer_sevenleri` tablosuna yazılır, geri
  alınca silinir. Yer sayfasında yalnız sayı görünür, kimin sevdiği hiçbir yerde görünmez;
  tablo doğrudan okunamaz. Kimse sevmediyse satır çıkmaz. İnternet yoksa sırada bekler
  (`lib/durum/sevenler.dart`). Bu sürümden önce basılmış kalpler sayılmaz. "Verilerimi sil"
  bunları da siler. Gizlilik metni uygulamada üç dilde, web sayfasında da güncel.
- ✓ **Saatler:** 21 yer ve her saat gezilen 28 açık alan (`calisma_saatleri.dart`); kaynağı ve
  bakıldığı gün yanında yazıyor. **Ücretler:** 12 yer, kaynağı ve ayıyla.
- ✓ **Uzun hikâyeler:** 24 simge yer (`hikayeler/istanbul_simge.dart`), söylenceler ayrı
  belirtildi. Uzun hikâyeler yalnız Türkçe; öbür dillerde kısa hikâye okunur.
- ✓ **Araştırırken çıkan yanlışlar:** Fener Rum Lisesi Temmuz 2026'da Kurtuluş'a taşınmış
  (Agos); PTT Müzesi onarım için kapalı görünüyor; Beyazıt Devlet Kütüphanesi onarıma
  giriyor; Perili Köşk yalnız hafta sonu geziliyor. Yarımburgaz'da "400 bin yıl" yerine
  "yüz binlerce yıl" yazıldı, çünkü kaynaklar farklı tarih veriyor.
- ✓ Bütün testler: 716'nın hepsi geçti; 360 noktalık ekranda Kız Kulesi sayfasına bakıldı.
- ○ Heybeliada Ruhban Okulu'nun eylülde açılıp açılmadığı doğrulanamadı; hikâyede böyle yazıyor.
- ○ Kaynakları çeliştiği ya da eski olduğu için saat yazılmayanlar `YAPILACAKLAR.md`'de.

### 18. Saatler Google Haritalar'dan (31 Aralık)

Müslüm: "Her şeyi Google üzerinden yürt sen."

- ✓ **98 yerin saati** yerin kendi Google Haritalar kaydından okundu (`_googleHaritalar`).
  Kayıt, adı ve konumu bizimkiyle karşılaştırılarak kabul edildi; tutmayanlar yazılmadı
  (ör. Sakıp Usta'nın kaydı başka şubesi, Beltur Harbiye'ninki 400 metre ötede).
- ✓ **Kalıcı kapalı görünenler** (haritada kapalı, nedeni yazıyor): Doğançay Müzesi, Türk
  Eczacılık Tarihi Müzesi, İstanbul El Sanatları Çarşısı, Çekmeköy Yeditepe ve Koru Park.
- ✓ **Geçici kapalı görünenler:** İnönü Evi, Yıldız Porselen, Abdülmecid Efendi Köşkü, Rıdvan
  Çelikel, Çağlar Boyu Aydınlatma, Sarı Köşk, Beltur Zafer, Şerefiye Sarnıcı.
- ✓ **Hilmi Nakipoğlu müzesi** taşınmış: konumu ve adresi kendi sitesinden düzeltildi.
- ✓ Bütün testler: 716'nın hepsi geçti; saati artık bilinen iki yere bakan iki test güncellendi.
- ✓ 1 Ocak veri turu (İstanbul): Sepetçi Han saatleri (pazartesi-cumartesi 08.00-19.00) Google kaydından. İstanbul'da saati bilinmeyen müze ve yeme içme yeri neredeyse kalmadı; kalanlar randevulu (Kandilli, Florence Nightingale), Google'da saatsiz ya da konumu tutmayan kayıtlar.
- ✓ 31 Aralık akşam veri turu (İstanbul): Adalar Müzesi (salı-pazar 10.30-18.00) ve Sepetçiler
  Kasrı (hafta içi 08.30-17.30, cumartesi 08.30-13.30) saatleri Google kaydından; Fikret Otyam
  Müzesi kalıcı kapalı görünüyor, işaretlendi. X Media Art Museum'un Google kaydı bizim konumdan
  2 km ötede (Watergarden); konuma dokunulmadı, saat yazılmadı.
- ○ 31 Aralık'ta bakıldığı için yılbaşı saatleri karışmış olabilir. Odabaşı'nın cuma günü ve
  Amphora Müzesi'nin günleri bu yüzden kesin değil (ikincisi yazılmadı).
- ○ **Yayından önce:** Google'ın koşulları bu bilgilerin toplu saklanmasına izin vermiyor.
  Deneme sürümünde kaynağıyla duruyor; mağazaya çıkmadan işletmelerin kendi sitelerinden ya
  da kullanıcı bildirimlerinden doğrulanıp kaynağı değiştirilecek.

### 19. Rota ekranı yenilendi (31 Aralık)

Müslüm yeni APK'da denedi: rota, rota seçerken de yoldayken de alttaki kartın altında
kalıyordu. Ön izlemeyi görüp "Böyle yap" dedi.

- **Nedeni:** Harita, kutuların boyunu bilmiyordu; sabit 260 ve 200 piksel boşluk
  bırakıyordu. Yoldayken yalnız üst boşluk veriliyordu. Şimdi üstteki kutu ve alttaki
  pencere ekranda ölçülüyor (`_BoyutBildiren`), kamera ikisinin arasına sığdırıyor
  (`lib/harita/kamera_boslugu.dart`). Haritayı elle kaydıran kullanıcının görünümü
  bozulmaz; nişangâh rotanın tamamına döner.
- **Rota seçerken:** Üstte gidilecek yerin tam adı. Altta ulaşım türleri dakikalarıyla,
  süre, uzunluk, varış saati, dört yol bilgisi (yokuş, aydınlık, oturacak yer, tuvalet),
  adlarıyla yoldaki MOLA yerleri, "Yola çık" ve "Rotamı gönder"
  (`lib/ekran/rota_paneli.dart`).
- **Üç yol:** Servis verdiyse en çok üç yol çizilir; balona dokununca o yol seçilir. "En
  düz" ve "En aydınlık" ancak öbür yolların hepsi ölçüldüyse ve fark belirginse yazılır
  (`lib/servis/yol_secenekleri.dart`).
- **Yoldayken:** Dönüş üstte, kalan süre ve varış saati alttaki ince şeritte. Konum
  işareti Selçuklu yıldızı ve ikisinin arasında durur. Tarifin sesi düğmeyle kapanır.
  Rota açıkken arama çubuğu olmadığı için menü sağdaki düğmelere geçti.
- **Yokuş ve aydınlatma** artık bisiklet ve scooterda da hesaplanıyor.
- **"Caddesi caddesine":** Mapbox'ın Türkçe cümlesi düzeltiliyor: "Ali Çebi Caddesi'ne"
  (`komutuDuzelt`).
- **Yatay telefonda** kutular solda, harita sağda.
- **İstek sayısı:** Her rotada yürüyüşün yanında bisiklet yolu da sorulur (scooter
  bisikletin yolunu kullanır), yani Mapbox'a bir yerine iki istek gider. Tür değiştirince
  yeniden sorulmaz. Kullanıcı artınca bu sayı izlenmeli.
- **Telefonda bakılacak:** Mapbox'ın gerçek haritasında sığma ve yoldayken kamera. Testler
  düz haritayla yapıldı (`test/ekran/rota_ekrani_test.dart`; `MOLA_RESIM=klasör` verilince
  ekranların resmini kaydeder).

### 20. "Yolda" sırası yolda olmayan yerleri yazıyordu (31 Aralık)

Müslüm yeni ekranda gördü: "Benim çizdiğim rota da bunların hiç biri yok ki." Sıra, çit
mesafesi kadar (500 m ile 5 km) uzaktaki yerleri de sayıyordu.

- **Kural:** Yalnız seçili yolun çizgisine 100 metreden (aynı akşam 200 oldu, 21. madde) yakın yerler yazılır, adın yanında
  çizgiye uzaklığıyla ("Bağlar Çeşmesi · 40 m"). Yoksa sıra hiç görünmez. Müslüm: "Sanırım
  100 metre mantıklı." (`yolUstuMetresi`, `lib/servis/mesafe.dart`)
- Yürüyüş, bisiklet ve scooterda aynı; başka yol seçilince sıra da değişir. Yol
  bulunmadıysa (kuş uçuşu çizgi) "Yolda" denmez.
- **Haritadaki pinler eksilmedi.** Müslüm: "Haritadan eksiltme ama." Çevredeki yerler rota
  açıkken de görünür.
- **Yoldayken alt şerit:** Sürenin üstünde gidilen yerin adı yazar. 100 metre içinde bir
  MOLA yeri varsa en yakını "Hemen yanında" satırında çıkar (yolun üstünde olması
  gerekmez); dokununca sayfası açılır, "Dinle" hikâyesini okur. Eski yüzen düğmelerin
  yerini aldı.
- **Bildirim konumu örtmüyor:** Yoldayken "yanındasın, hikâyesini dinlemek ister misin?"
  bildirimi ayrıca çıkmaz, satır aynı işi görür; tehlikeli yerin uyarısı yine çıkar. Rota
  açıkken öbür bildirimler pencerenin üstünde açılır (`_rotaBildirimYeri`).
- **Küçük telefon ve büyük yazı:** Yoldayken üç düğme sığmazsa menü düğmesi gizlenir;
  konum işareti dar alanda yukarı kayar.
- **Eski dost bildirimi:** Sevilen yerin semtine dönünce gelen hatırlatma artık 60 değil
  30 gün aradan sonra gelir. Müslüm: "1 ay yap dost bildirimini." (`mudavimAraligi`)
- **Bilinen sınır:** Uzaklık yerin işaretine ölçülür. Büyük bir parkın kenarından geçilse
  de işareti sınırdan (şimdi 200 metre) uzaksa sıraya girmez.

### 21. Yürüyüş yolu denizin üstünden geçiyordu (31 Aralık)

Müslüm uzun bir yürüyüş rotasında çizginin denizin üstünden geçtiğini gördü. İki ayrı neden vardı:

- **Vapur yol sayılıyordu:** Mapbox yürüyüşte vapura da biniyor. Bakırköy'den Yenikapı'ya
  8,9 kilometrelik vapur hattı, noktalı yürüyüş çizgisiyle çiziliyordu.
- **Asıl yürüyüş servisi hiç yanıt vermiyordu:** OpenRouteService Kasım 2026'da
  `api.openrouteservice.org` adresini kapattı (410), yenisi `api.heigit.org/openrouteservice`.
  Sunucu eski adresi sorduğu için her yürüyüş sessizce Mapbox'a düşüyordu. Basamaksız yol ve
  yol zemini bilgisi de bu yüzden çalışmıyordu. Aynı anahtar yeni adreste geçerli.

Yapılanlar:

- **Sunucu (`supabase/functions/yol/index.ts`):** Yeni adres. Dönen bütün yollar vapurluysa
  vapursuz yol 5 saniye sınırla bir kez daha sorulur (deniz aşırı yerde servis bir dakikadan
  uzun arıyor). Denemesi: `node --experimental-strip-types tool/yol_gecidi_test.mjs`.
- **Bir daha sessiz bozulmasın:** Sunucu kurulurken (`supabase.yml`) yol servisi sorulur,
  yanıt vermezse GitHub'da uyarı çıkar.
- **Uygulama:** Karadan yol varsa vapurlu yol gösterilmez (`vapursuzlariSec`). Mapbox yalnız
  vapurlu yol verirse `exclude=ferry` ile bir kez daha sorulur. Baştan böyle sorulmuyor, çünkü
  Kadıköy'e bisiklet yolunu Çubuklu iskelesi üzerinden 41 kilometreye uzatıyordu.
- **Başka yol yoksa (Kadıköy, Adalar):** Denizin üstü kesik çizgidir, kartta "Bu yolda vapur
  var" yazar, dönüş şeridi "Vapura bin" der. OpenRouteService vapuru yürüme hızıyla sayıyordu;
  süre saatte 15 kilometre ile hesaplanır, iskelede bekleme eklenmez ve bu kartta yazar.
- **"Yolda" sınırı 200 metre:** Müslüm: "Rota üzerinde yer önerisini de 200 metre yap 100 çok
  az oldu." Haritadaki yerler aynı kaldı. Yoldayken çıkan "Hemen yanında" satırı 100 metrede
  kaldı (`yanindaMetresi`; Müslüm: "o 100 metrede kalsın"). Vapurla geçilen yerin kıyısı "yolda" sayılmaz.
- **Denerken bulunan başka hata:** OpenRouteService öteki yollara bazen ilk yolun zemin ve yol
  türü bilgisini kopyalıyor. Öyle bilgi artık o yolda yazılmaz.

Gerçek yanıtlarla ölçülenler: Avcılar'dan Sultanahmet'e 28,1 km, Bakırköy'den Sultanahmet'e
10,8 km, ikisi de karadan. Sultanahmet'ten Kadıköy'e 7,7 km, 5,7 kilometresi vapur.

### 22. Uzun rotada yokuş ve süreler (31 Aralık)

Müslüm: "161 metre bulunduğum konumdan düzlüğe çıkmaya bile yetmez". Haklıydı.

- **Yokuş neden azdı:** Yükseklik, yol ne kadar uzun olursa olsun en çok 100 noktadan
  okunuyordu; 28 kilometrede noktalar 280 metre arayla düşüyor, aradaki yokuşlar kayboluyordu.
- **İkinci hata:** Open-Meteo'nun verisi binaların damını da ölçüyor. Dümdüz Florya sahilinde
  140 metre tırmanış çıkıyordu.
- **Yürüyüşte çözüm:** Yükseklik artık yol servisinden, yolla aynı yanıtta geliyor
  (`elevation: true`; `yoldanYokusOzeti`). Ayrı istek yok. Eğim en az 80 metrede ölçülür.
- **Bisiklet, scooter ve yedek yürüyüşte:** Open-Meteo kaldı ama 60 metrede bir, en çok 300
  nokta soruluyor ve komşularıyla ortalanıyor (`yukseltiyiYumusat`). Servis dakikada birkaç
  istekten sonra 429 verdiği için 6 kilometreden uzun öbür yollar ancak seçilince ölçülür.
  Bir parça gelmezse yokuş hiç yazılmaz. 18 kilometreden uzun bisiklet yolunda hâlâ biraz az
  çıkabilir.
- **Ölçülen (yürüyüş):** Avcılar'dan Sultanahmet'e 471 m, Eminönü'nden Taksim'e 103 m,
  Üsküdar'dan Çamlıca'ya 298 m, Florya'dan Yeşilköy'e 21 m.
- **Süreler kendiliğinden gelir:** 8 kilometreden uzakta ulaşım türü seçilene kadar yol
  aranmıyordu. Artık kuş uçuşu 40 kilometreye kadar hemen aranır (`enUzakRotaMetresi`, yol
  geçidinin sınırı) ve rota ekrana sığar. "Bu yol yürüyüş için uzun" uyarısı durur. Daha
  uzakta toplu taşıma ve araba önerilir, iki uç yine ekrana sığar.
- **Süre yazısı:** "352 dk" yerine "5 sa 52 dk" (`dakikaYazisi`).

### 23. Tarihi Yarımada'da harita kasması (31 Aralık)

Müslüm: "Yarım ada da aşırı kasıyordu harita". Telefonda ölçülemedi; nedenler koddan bulundu,
sonuç Müslüm'ün telefonunda görülecek.

- **Altın binalar durmadan boyanıyordu:** Harita her durduğunda ekrandaki 40 yerin binası
  yeniden soruluyor, bütün boya silinip baştan sürülüyordu. Boyama haritayı yeniden
  çizdirdiği için "durdu" haberi yine geliyor, iş kendini tekrar başlatıyordu. Yarımada'da
  274 yer ve sık binalar olduğu için en ağır orada. Şimdi bulunan bina akılda kalıyor
  (`BinaHafizasi`), yalnız değişene dokunuluyor, süren turun üstüne yenisi başlamıyor.
- **Rota açıkken görünmeyen pinler:** Ekranın çevresiyle sınırlama rota açılınca kalkıyordu.
  Artık rota açıkken de geçerli (`pinYaricapi`) ve mahalle ölçeğine kadar uzatıldı.
  Yarımada'da pin sayısı: 5 kilometrelik çitte 610 yerine 207, çit yokken 1.484 yerine 208.
  Haritadan yer eksilmez; kaydırınca oradaki pinler gelir.
- **Değiştirilmeyen:** Pin fotoğrafları. Kümeleme ekranda en çok 50 kadar pin bırakıyor.
- **Hâlâ kasarsa sıradaki şüpheli:** 3B binalar ve 50 derecelik eğim.

### 24. Telefonda görülen sorunlar, puanlama ve yeni yerler (1 Ocak 2027)

Müslüm d1db77b APK'sını telefonda denedi. Nedenler önce bulundu, kendisine
anlatıldı, "Başla" dedi; puanlama için ayrıca "Evet, yap" dedi.

- **Genel yavaşlık (sakin yerde, yalnız kaydırırken de):** Dünkü pin azaltma
  asıl neden değilmiş. En güçlü şüphe haritanın ekrana bağlanma biçimi:
  MapWidget'ın varsayılanı (Hybrid Composition) Flutter'ın çizim ipliğini ana
  iplikle birleştiriyor. Manifest'e `EnableHcpp` eklendi; Android 14+ ve
  Vulkan olan telefonda HCPP, ötekilerde doku (TLHC) kullanılır
  (`mapbox_zemin.dart`, `_baglamayiSec`). **Bu bir çıkarım; telefonda
  ölçülmedi.** Kanıt: Flutter belgesi, Esri ve google_mobile_ads kayıtları.
- **Hız ölçer:** Deneme notlarım > "Haritanın hızını göster". Haritanın solunda
  kare/sn, en az, kare süresi ve bağlama (1 HCPP, 2 doku) yazar
  (`lib/servis/hiz_olcer.dart`). Kapalıyken Mapbox kare haberi göndermez.
- **Pinlerin birden belirmesi:** Resimler 12'lik takımlarla yüklenir, hazır
  olan pin hemen çizilir; çizgiler pinleri beklemez.
- **Uzun rotada donma (İstanbul-Mersin):** Binlerce noktalı çizgi her çizimde
  ve her konumda baştan hesaplanıyordu. `yol_sade.dart` çizgiyi sadeleştirir,
  sonuçlar saklanır, büyük cevap arka iplikte okunur. 40.000 noktayla bu
  makinede: rota açılışı 17,1 sn'den 0,8-1,6 sn'ye, pencere 8,2 sn'den
  0,06-0,13 sn'ye, her konum 262 ms'den 13-19 ms'ye. 80 km üstünde seçenek
  yol sorulmaz.
- **Varış günü:** "varış yarın 02:06", "varış pazar 20:32"; 6 günden uzaksa
  tarih (`varisYazisi`).
- **Rotaya ekle:** Yer açık rotaya durak olur, yol hemen üstünden çizilir;
  düğme "Rotadan çıkar"a döner. Hedef ve duraklar kümeye girmez.
- **Rota ekranı:** Süre ve mesafe tek satır ince şerit, yalnız seçili yolda
  ikisi birden. Konum işareti yıldızsız, tek çerçeveli daire.
- **Küme (Yavuzeli):** Dokununca içindeki yerlerin hepsi ekrana sığar; yerler
  ekrana yayılmışsa küme açılır.
- **Gaziantep ve Mersin** bütün il görünerek açılır. Böyle uzaktan bakarken
  "Haritada bir nokta seç" denirse önce şehre yaklaşılır.
- **Puanlama:** "Burayı değerlendir" her açık yerin sayfasında hep durur
  (önce yalnız "Uğradım"dan sonra çıkıyordu). Son 7 günde gidilmemişse düğme
  ne gerektiğini söyler. Puansız işletmede "Henüz puan yok, ilk puanı sen
  ver." yazar. Google puanları koşulları gereği kopyalanmaz.
- **27 yeni yeme içme yeri** (`lezzet_2027.dart`): Gaziantep 7, Mersin 6,
  İstanbul 14; toplam 212. Kapanmış olanlar alınmadı: Topkapı'daki Konyalı,
  Balat'taki Köfteci Arnavut. Açık olduğu doğrulanamadı: Subaşı, Bankalar,
  Şahin Lokantası. Saatler Google'dan; mağazadan önce yerlerin kendi
  bilgisiyle değişmeli.

### 25. Yeni APK'da görülen sorunlar (1 Ocak akşamı)

Müslüm APK'yı (591d546) denedi: kasma çok azaldı ama bitmedi. Nedenler önce yazıldı,
"Başla" dedikten sonra düzeltildi.

- **Altın bina boyaması kaldırıldı.** Müslüm: "Binaları altına boyama işini doğru
  yapamıyoruz, kapatalım mı?" Boyama ekrandan sorguyla bina tahmin ediyordu: yandaki binayı
  da boyuyor, tek pinde toplanan yerlerin binaları pinsiz altın kalıyor, harita her
  durduğunda 40'a kadar sorgu yapıyordu. Tarihî yerlerin yumuşak altın ışığı kaldı. Kendi
  haritamıza geçince bina kimliğiyle (OSM) yeniden yapılabilir; eski kod 591d546'da.
- **Harita hafifledi:** 3B ağaçlar kapalı; 3B binalar ve eğik bakış duruyor.
  Mapbox'ın başarım belgesi 3B binaları, gölgeleri ve eğik bakışı en ağır işler sayıyor.
  Düz ve 3B'siz bir "Hızlı harita" ayarı denendi, **Müslüm istemedi**: "bizim yaptığımız
  şeyi sıradanlaştırır o, google haritalar gibi gözükmeyeceğiz değil mi?" Kasma görünüşe
  dokunmadan çözülecek; kalan neden hız ölçerle aranacak.
- **Hız ölçer** yalnız yönetici kodu girilince açılan sayfadaydı; Ayarlar'a da kondu.
  Yayına çıkarken Ayarlar'dan kaldırılacak.
- **Bisiklet ve scooter yolu artık OpenRouteService'ten** (`supabase/functions/yol`,
  `lib/servis/ors_yol.dart`), yedeği Mapbox. Ölçüldü: Mapbox bisiklette Üsküdar'dan
  Ankara'ya ve İzmit'e bile Pendik-Yalova vapuruna bindiriyor, Yenikapı-Kadıköy'e 104 km
  veriyor ve `exclude=ferry` işe yaramıyor; uzun yürüyüşte "Route exceeds maximum distance"
  diyor. OpenRouteService Yenikapı-Kadıköy'e 14,5 km, Yenikapı-Rumkale'ye üç türde de yol
  veriyor. Geçidin 40 km sınırı ülke içi 1700 km oldu, `vapursuz` isteği eklendi.
- **Boğaz'ı uzak yere geçerken ikinci yol:** karadan Beşiktaş'a, Üsküdar vapuru (1,6 km),
  gerisi karadan. Önce bu gösterilir ("En az vapur"); servisin kendi bulduğu uzun vapurlu
  yol ikinci seçenektir. Köprüler yayaya ve bisiklete kapalı olduğu için vapursuz yol yok.
  Denendi: Üsküdar-Rumkale vapursuz 1240 km bisiklet, 1262 km yürüyüş.
- **Uzun rota pencerenin altında kalıyordu:** Kamera hesabı artık bizde
  (`sigdirmaKamerasi`, `lib/harita/kamera_boslugu.dart`); Mapbox'ın sığdırması büyük
  pencerede haritayı yerinden oynatmıyordu.
- **Alternatif yol** çizgiye dokununca da seçilir (`dokunulanYol`); önceden yalnız süre balonu
  dinliyordu.
- **Menü** baştan tam boyda açılır; bölüme dokununca bütün pencere büyüyüp deseni her karede
  yeniden çiziyordu. Takılmanın nedeni büyük ihtimalle bu; telefonda görülecek.
- **"Burayı değerlendir" bilgisi** düğmenin altında yazar; bildirim şeridi alttan açılan yer
  penceresinin arkasında kalıyordu.
- **Küçükler:** 300 metreden fazla tırmanışa "Hafif yokuş" denmez; 40 km'den uzun yolda eksik
  olan oturacak yer ve tuvalet sayısı yazılmaz; rota açıkken uzaktan bakınca hizmet simgeleri
  gizlenir, yaklaşınca gelir (MOLA pinleri hiç eksilmez); yol çizilemezse pencerede söylenir;
  haritadaki şehir ve ülke adları uygulamanın dilinde.
- **Gizlilik metni** üç dilde güncellendi: bisiklet ve scooter rotasının iki ucu da
  OpenRouteService'e gider.

26. **Kalan kasma ve kümelere dokunma (1 Ocak 2027, akşam).** Müslüm hız ölçerin
    yazısını gönderdi: sakin yerde saniyede 97-115 kare, 3B binalı Gaziantep'te 66,
    bina görünmeyen Tarihi Yarımada'da 20. Yani yük 3B binalardan değil, pinlerden.
    Sözü: "kendimizden ödün vermek tek çözüm olmamalı". Haritanın görünüşü aynı kaldı.
    - **Nedenler.** Ekranda 75 pin varken haritaya 318 pin veriliyordu. Her ölçek
      adımında 80-190 yeni pin resmi PNG'ye çevrilip telefonda yeniden açılıyor, hiçbiri
      silinmiyordu (şehirde gezince 1.300). Pin kaynağı küçük karolara bölündüğü için
      kaydırınca yeni karoların resim dokuları hazırlanıyordu. Alt bandı saklamak için
      kaydırmanın başında ve sonunda bütün ekran yeniden kuruluyordu.
    - **Çözüm.** Pinler kameranın gerçekten gördüğü alana ve %35 payına göre seçilir
      (`lib/harita/gorunen_alan.dart`: eğim, yön ve kenar boşluğu hesaba girer). Önce
      bütün yerler gruplanır, sonra süzülür; kaydırırken grup sayıları değişmez ve
      gruplar bellekten gelir. Resimler ham piksel olarak verilir, en çok 220'si tutulur.
      Pin kaynağının `maxzoom` değeri 12 (Mapbox'ın nokta
      kaynakları için önerisi). Bant kendi `ValueNotifier`'ıyla saklanır.
    - **Sayı rozeti** pin resminin içinde kaldı: ayrı katman olunca arkadaki pinin sayısı
      öndeki pinin üstünde yüzer, hangi yere ait olduğu karışır.
    - **Hız ölçer** artık pin sayısını, en yavaş üç harita katmanını ve yükleme süresini
      de yazar; "en az" son on ölçümün en düşüğüdür.
    - **Kümeye dokunma** (`lib/servis/kume_odagi.dart`). Gaziantep Kalesi'ne 7 dokunuşla
      varılıyordu: harita her seferinde ilçenin bütün yerlerini sığdırıyor, pin aynı
      kalıyordu. Kalabalık grup sığınca dağılmıyorsa doğrudan pindeki yerin çevresine
      inilir; kale ve içindeki müze gibi hiç ayrılmayan yerlerde seçim listesi hemen
      açılır. Kale şimdi 3 dokunuş. 12 yere kadar gruplar eskisi gibi bütünüyle sığar.
    - **Grubun pini.** Puanlar eşitse fotoğraflı yer, sonra tarihî yer öne geçer;
      Şahinbey'in pininde Kale durur.
    - Kasmanın geçip geçmediği telefonda ölçülmeden "düzeldi" denmez.

27. **Yeni APK'dan önce genel tarama (1 Ocak 2027, gece).** Müslüm istedi: "Bir kontrol
    et başka sorun var mı diye, geliştirilmesi gereken bir yön var mı diye."
    - ✓ **Pin alanı boş yere yeniden seçiliyordu.** Konum ya da fotoğraf tazelenince
      ekran kurulurken pinler baştan seçiliyordu. Alan artık harita gerçekten
      kayınca değişir (`_pinAlaniOlcegi`, `_tazelemePayi`).
    - ✓ **İki kez eklenmiş üç yer.** Ertuğrul Tekke Camii, Falih Rıfkı Atay Tabiat
      Parkı ve Mehmet Akif Ersoy Koruluğu tek kayda indi; `tool/osm/isle.py` ikinci
      kayıtları artık almaz.
    - ✓ **Mapbox ve Flutter'ın önerileriyle karşılaştırma.** Az kaynak ve katman, nokta
      kaynağında `maxzoom` 12, seyrek güncelleme: uyuyoruz. Mapbox'ın Vulkan sürümü
      kare süresini yaklaşık %10 kısaltıyor ama eski telefonda çalışmıyor; kasma
      sürerse bakılacak. Sıradaki şüpheli katman: `mola-yaya-yollari` (ikinci
      `mapbox-streets-v8` kaynağı). Hız ölçer en yavaş katmanı adıyla yazar.
    - Aşağıdaki üç öneriye Müslüm "Üçünü de yap, sonra APK" dedi (1 Ocak, 22.58).
    - ✓ **Tatil günleri.** `CalismaSaatleri.kapaliTatiller` (yılbaşı, iki bayramın ilk
      günü, öteki resmî tatiller). Kendi kaynağı kapalı diyen 17 yer o günlerde
      "Kapalı" görünür; başka yere tahminle tatil yazılmaz. Bayram günleri Diyanet
      takviminden ve şimdilik yalnız 2027 için (9 Mart, 16 Mayıs): **2028 tarihleri
      Aralık 2027'de `lib/model/calisma_saatleri.dart` içine eklenmeli.** Uzaktan
      güncelleme dosyasında alan adı `tatilKapali`.
    - ✓ **Silmeden kurma.** Deneme APK'ları hep `android/app/deneme.keystore` ile
      imzalanır, CI imzayı her derlemede denetler. Bu anahtar depoda herkese açıktır ve
      yalnız deneme içindir; Play Store anahtarı GitHub Secrets'ta ayrı durur. Play
      sürümüne geçerken deneme sürümü bir kez silinecek.
    - ✓ **Hata kaydı** (`lib/servis/hata_kaydi.dart`, `hata_kayitlari` tablosu).
      Yalnız hatanın türü, kod satırı, gün, APK ve Android sürümü gider; hesap, konum,
      yazılan metin gitmez, kayıt hesapla eşleştirilmez, 30 günde silinir. Android 11
      ve sonrasında donma ve çökmeler de bir sonraki açılışta bildirilir. Özet Onay
      ekranında "Hata kayıtları" başlığında. Gizlilik metnine yazıldı; Play Console
      "Veri güvenliği" formunda kilitlenme günlükleri işaretlenmeli.
    - ○ **Hikâyesi henüz yazılmamış yerler:** İstanbul 455, Gaziantep 24, Mersin 16
      (veri işi, sürüyor).

28. **Yeşil ve sakin yürüyüş yolu denemesi (1 Ocak 2027, gece).** Müslüm heigit.org'u
    gönderdi, "Evet, dene" dedi. OpenRouteService'in yürüyüşteki `green` ve `quiet`
    ağırlıkları İstanbul'da 7, Gaziantep'te 2, Mersin'de 2 rotada denendi: üç hâlde de
    yol aynı, her yerde yeşil 10 ve gürültü 7 (boş veri). Aynı istek Heidelberg'de
    (Almanya) yolu %70 değiştirdi, yani istek doğru; **Türkiye verisi yok.** Bu iki
    ağırlık ve `extra_info` içindeki `green`/`noise` Türkiye'de kullanılmamalı.
    - ○ İleri sürüme kaldı (Müslüm): kendi ölçümüz. OpenStreetMap'in park ve koru alanlarından aydınlatma
      ızgarası gibi bir yeşil ızgarası; alternatif yollardan en yeşiline "En yeşil".
    - ○ Rota ekranında yolun kaynağı (OpenRouteService / HeiGIT) yazmalı.
    - Yol servisinin günlük hakkı 2.000 istek (yanıt başlığından okundu).

29. **Haritada sıra: il, ilçe, semt, sokak (2 Ocak 2027, gece).** Müslüm: "Dostum bu çok
    sert bir geçiş ... Bu düzende tüm ilçeler belli değil", ardından "İl - ilçe - semt -
    sokak vs gibi mantıklı bir süsleme oturtalım", "Hesapsız iş yapma" ve "her zaman göz
    önünde fotoğraflı pinler olsun görseli olmayanlar yaklaştıkça açılan kısımda kalsın".
    - **Neden sertti:** 25 ve 26. maddedeki dokunuş düzeltmesi kalabalık grupta doğrudan
      sokağa iniyordu (Mersin'de 7,5'ten 15,8'e). Daha eski düzen de Mersin'de 118 yeri
      hiç açmıyordu. Ayrıca birleşen pin yalnız bir ilçenin adını yazıyor, sığmayan ad
      gizleniyordu: "Erdemli · 58 yer"in 36'sı Silifke'deydi.
    - **Düzen:** `lib/servis/kademe.dart` (`Kademeler`). Kademe yalnız yakınlığa bağlıdır;
      dokununca ve parmakla aynı pinler çıkar. Her ilçe, yerleri ekrana sığınca
      semtlerine; her semt aynı kuralla yerlerine ayrılır. 15'ten yakında yerler tek
      tektir. Açılış görünümü her şehirde ilçe kademesidir, 1,25 ölçek daha uzakta bütün
      il tek pindir. `kume_odagi.dart`, `semtleKumele` ve `kumeEsigi` kalktı.
    - **Adlar:** Açılışta 61 ilçenin (İstanbul 39, Gaziantep 9, Mersin 13) hepsi kendi
      pininde ve adıyladır. Üst üste binen pin en yakın boşluğa kayar, ince altın çizgi
      (`CizgiDeseni.bag`) asıl yerini gösterir. İlçenin sayısı pinin köşesinde tam yazar.
      Ekranda iç içe geçen semtler önemli olanın adıyla durur: "Karagöz çevresi".
      Uzaktaki büyük semt (9 yer ve üstü, 80 pikselden uzak) komşusuna katılmaz. Semti
      boş yerleri toplayan pin ilçesinin adını yazar. Adı olan pin yandakinin üstünde
      çizilir, ad örtülmez.
      Ne ad ada ne bir pin başkasının adına biner: yer bulamayan semt, adının altında
      kalan yerleri kendine sayar. Testi üç şehirde, üç ekranda her çeyrek yakınlıkta
      sıfır çakışma arar.
    - **Öncelik:** sevilenler, gidilecekler, fotoğraf, MOLA puanı, tarihî yer. Fotoğrafsız
      yer uzaktayken 80 piksel yakınındaki fotoğraflı pine sayılır, yaklaşınca çıkar;
      yakınında pin yoksa kendi görünür. Hiçbir yer eksilmez, çitte hep pin vardır.
    - **Dokunuş:** bir kademe, en çok 4 ölçek iner; animasyon uzaklığa göre 0,7-1,3
      saniyedir. Grup tek kalacaksa bir sonraki kademeye kadar yaklaşır. Geri tuşu bir
      kademe yukarı çıkar. 360x780'de her yere en çok 7, Gaziantep Kalesi'ne 5 dokunuş.
    - **Hız:** haritaya verilen pin aynı ya da daha az (İstanbul 13 ölçekte 78 yerine 56).
      Gruplama en ağır yerde bilgisayarda 5 ms, sonucu saklanır.
    - **Veri:** ilçesi boş 16 yer yazıldı (Kadıköy 9, Bahçelievler 7).
    - **Testler:** `test/servis/kademe_test.dart` üç şehir ve üç ekranda bütün yerleri tek
      tek dener; `test/ekran/kademe_ekrani_test.dart` üç dilde dokunur ve geri çıkar.
    - **Yol kaynağı:** rota ayrıntılarında openrouteservice.org (HeiGIT) yazıyor.

30. **Harita 30 Aralık düzenine döndü, rota penceresi yenilendi (2 Ocak 2027).** Müslüm:
    "Yok biz bunu daha doğru bir düzende kullanıyorduk ve daha iyi yapmaya çalışırken bu
    hale geldi". 29. maddedeki harita düzeninin yerine geçer.
    - **Neden bozulmuştu:** 1 Ocak'ta çit bütün ile genişletilirken Gaziantep ve Mersin
      haritası da bütün ili gösterecek kadar uzaktan açılmıştı. Kale'nin 7 dokunuş olması
      bundandı; sonraki düzeltmeler bunun üstüne yapıldı.
    - **Düzen:** `lib/servis/kumeleme.dart`; `kademe.dart` kalktı. Uzaktan ilçeler, sonra
      semtler, sonra yerler. Gaziantep ve Mersin şehir merkezinden açılır, çit bütün ildir.
      Gruba dokununca içindekiler sığıyorsa hepsi ekrana gelir (Yavuzeli ve Rumkale),
      sığmıyorsa harita iki ölçek yaklaşır. Tek yerse penceresi açılır. Kale 3, Ayasofya 4,
      Rumkale 2 dokunuş. Adlar kısadır ("Şahinbey") ve yalnız boş yere yazılır. Testi:
      `test/servis/grup_dokunusu_test.dart`, `test/ekran/grup_ekrani_test.dart`.
    - **Pinler:** altıda bir küçüldü; tek ince çerçeve yerin türünün rengindedir, fotoğraf
      biraz büyüdü. Yakınlaşırken pinler harita durunca bir kez yenilenir.
    - **Rota penceresi:** ilk açılan yer penceresine dokunulmadı ("İlk açılan pencereye
      karışma"). Süre, uzunluk, "En kısa" ve varış tek sırada. Altındaki çerçevede yokuş,
      bank, merdiven ve tuvalet; dokununca en dik yerin eğimi ve yeri ile ilk bankın,
      merdivenin ve tuvaletin uzaklığı. Yolda olmayan ya da bilinmeyen yazılmaz. İlk üç
      rotada pencere bir kez kıpırdar. Uzun yürüyüşteki toplu taşıma uyarısı kalktı.
    - **Vapur:** yol servisi vapur hatlarını birleştirip iki vapurlu yol veriyordu.
      `lib/servis/vapur_hatlari.dart` aktarmasız hatları tutar; iskeleye kadar ve
      iskeleden sonra kara yolu çizilir, hattın adı "(sefer saatlerine bak)" notuyla
      yazar. Yürüyüş, bisiklet ve scooter aynı kuralla çalışır.
    - **Yavaşlık:** Boğaz'ı geçen yolda sunucu her seferinde var olmayan vapursuz yolu
      arıyor, 5 saniye bekliyordu. `supabase/functions/yol` bunu yalnız iki uç aynı
      yakadaysa yapar. **Kurulunca sunucuya da gitmesi gerekir.**
    - **Sis:** kaldı ("Büyük bir etkisi yoksa kalsın kaldırma"). Kenarı yuvarlak ve
      yumuşak (`lib/servis/sis.dart`); yalnız bakılan yerin çevresi haritaya gider.
    - **"Buradayım, yerini düzelt":** yalnız MOLA'nın kendi yerlerinde. Öneri Onay
      ekranına düşer, onaylanmadan harita değişmez. Yeni göç:
      `20270102180000_yer_duzeltmeleri.sql`. Gizlilik yazısı üç dilde güncellendi.
    - **Bulunan hata:** uzaktan gelen yer güncellemesi `tehlikeli` uyarısını siliyordu
      (iki derin mağara); düzeltildi.
    - **Yeni yerler:** Silivri'den Avcılar'a 31 yer, 15'i yeme içme
      (`lib/veri/mekanlar/bati_kiyisi.dart`).
    - **Bank ve tuvalet:** Mersin ve Gaziantep yalnız şehir merkezinin çevresinden
      çekilmişti; bütün ilden tamamlandı. 149 bank, 28 tuvalet, 6 ilçe otogarı eklendi.
      Gaziantep'te açık haritada hâlâ yalnız 10 bank kayıtlı.
    - ○ Kasmanın geçip geçmediği Müslüm'ün telefonundaki hız yazısıyla görülecek.

## Müslüm'ün kararları (30 Aralık)

- **Mersin:** "Bütün il kalsın."
- **Şarj noktaları:** "Şimdiki hali kalsın." Uzaktan bakınca görünmemeleri ve çerçeveli
  rozet bilerek böyle; geri çevirme. (İncelemede, bir kültür kategorisi seçiliyken yoldaki
  tuvalet ve bankların da gizlendiği görülmüştü; o davranışa da dokunulmadı.)
- **Açılış şehri:** "İstanbul kalsın." Konum kapalıyken uygulama İstanbul'la açılır.
- **Nabız küresi:** "Yalnız yeni not varken" döner; eski "hep döner" kararının yerine geçti.
- **Memoş Tantuni:** "Kalsın." Zincirleşen köklü markanın yalnız ilk ya da merkez yeri
  haritaya girer (`KULTUR_KRITERI.md`); Silifke Caddesi'ndeki merkez dükkân kalıyor.
- **Dördüncü şehir:** "Evet Antalya." Önce Mersin, Gaziantep ve İstanbul tamamlanır, sonra
  Antalya eklenir.
- **Mersin hikâyeleri:** "Sen uzat." `mersin_il.dart` içindeki yerlerin uzun hikâyelerini
  Claude yazıyor: `lib/veri/hikayeler/mersin_il.dart`. Çakışmamak için Gemini bu iki dosyaya
  dokunmasın, Gaziantep verisiyle devam etsin. Kaynağı olmayan yere uzun hikâye yazılmaz.
- **Sekme adları:** "Kalsın." Akış, Ses ve Foto.
- **Derin mağaralar:** "Geri koy ama tehlikesini bildir." Yukarıda 2. madde.
- **İş düzeni:** İşler tek tek yapılır, her işe başlamadan önce onayı alınır. Veri
  eksikleri (saat, ücret, hikâye) için onay beklenmez. Süreç bitmeden APK kurulması
  önerilmez.

## İyi olan, korunması gerekenler

- Fotoğraf, ses ve şarkı erişim kuralları gerçekten düzelmiş. Eski kurallarda yüklenen
  dosyalar hiç görünemiyordu; ikisi de yerel bir veritabanında çalıştırılıp karşılaştırıldı.
- "Verilerimi sil" eksiksiz çalışıyor; başkasının onaysız fotoğrafı görünmüyor.
- Aynı günkü yürüyüşün puanı artık sayılıyor.
- 112 ve KADES kartı menünün en üstünde ve büyük yazıda okunuyor.
- Yer penceresi ilk bakışta adı gösteriyor. Arapça yönler ve gündüz görünümü düzelmiş.
- Yanlış eşleşen 15 fotoğraf kaldırılmış.
- Mersin'deki 10 yeme içme yerinin hepsi gerçek.
- Play Store paketi, imza anahtarı eklendiğinde kendiliğinden üretilecek şekilde kurulmuş.

## Açık kalan işler

- ✓ **Büyük yazı ve küçük telefon:** Yapıldı, yukarıda 12. madde.
- ✓ **Fotoğraf sahibinin adı:** Yapıldı, yukarıda 10. madde.
- ✓ **Kötüye kullanıma karşı koruma:** Yapıldı, yukarıda 9. madde. Yayına çıkarken
  "Yayın koruması" açılacak (`YAYINLAMA.md`).
- ○ **Toplu hesap açmaya karşı CAPTCHA:** Yeni bir hizmet hesabı ve gizlilik metninde
  değişiklik ister; Müslüm'ün kararı.
- ○ **Gerçek ödül:** Puanın bir bölümünü telefon bildirir. İşletmede karşılığı olan ödül
  açılmadan önce uğramayı yerinde doğrulayan bir yol (ör. kasada okutulan kod) gerekir.
- ✓ **Akış'ta paylaşma anı:** Yapıldı, yukarıda 11. madde.
- ✓ **Geri oku:** Yapıldı, yukarıda 10. madde.
- ✓ **İstanbul'un doğusu** ve **köklü lokantaları:** Yapıldı, yukarıda 15 ve 16. maddeler.
- ✓ **Kaç kişinin sevdiği:** Yapıldı, 17. madde.
- ○ **Silifke Kalesi:** Temmuz 2026'da açılması bekleniyordu; açıldığı doğrulanamadı.
- ○ **Göksu Deltası:** Konumu yuvarlak; geniş bir alan olduğu için bırakıldı.
- ○ **Mersin'in geri kalanı:** Eklenen yaklaşık 100 yerde yalnız konum biçimi, çift kayıt
  ve fotoğraf adı denetlendi. Hikâyeler tek tek doğrulanmadı.
- ○ **Fotoğraflar:** Dosya adı, sahibi ve lisansı uygulamada yazdığı haliyle denetlendi;
  görüntüler açılıp Wikimedia sayfasıyla karşılaştırılmadı.
- ○ **Arapça metinler** Arapça bilen birine okutulmalı.
- ○ **Hukukçu:** Yurt dışına aktarımın dayanağı ve bütün gizlilik metni.
- ○ **Kullanılmayan misafir hesaplar** hiç silinmiyor (metin de böyle söylüyor); süre
  konup konmayacağı Müslüm'ün kararı.
- ○ **Gerçek telefonda denenecekler:** Mapbox haritası, çevrimdışı indirme, GPS, adım
  sayma, arka plan bildirimleri, kilit ekranında dinleme, ses, kamera, pil.

## Müslüm'e sorulan altı soru (hepsi cevaplandı)

Bunlar hata değil; önceki kararlarından farklı olduğu için tek tek soruluyor. ✓ olanlar
cevaplandı.

1. ✓ **Açılış şehri:** Cevaplandı, yukarıdaki kararlara taşındı.
2. ✓ **Nabız küresi:** Cevaplandı, yukarıdaki kararlara taşındı.
3. ✓ **Memoş Tantuni:** Cevaplandı, yukarıdaki kararlara taşındı.
4. ✓ **Dördüncü şehir:** Cevaplandı, yukarıdaki kararlara taşındı.
5. ✓ **Mersin hikâyeleri:** Cevaplandı, yukarıdaki kararlara taşındı.
6. ✓ **Sekme adları:** Cevaplandı, yukarıdaki kararlara taşındı.