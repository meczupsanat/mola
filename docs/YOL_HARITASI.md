# MOLA V1 yol haritası

Hedef: Gaziantep pilotu. Önce proje sahibi ve 10 kişilik bir test grubu dener; pazara çıkılmaz. Test sırasında yerler "kültürel / değil" diye işaretlenir, eksik yerler bildirilir.

Durum işaretleri: ✓ bitti, ◐ kısmen, ○ başlamadı.

## V1 (17 Aralık 2026 itibarıyla)

- ✓ Koyu zümrüt tema, Mapbox görünümü (anahtar yoksa CARTO)
- ✓ Çit kullanıcıyla gelir (50 m - 5 km); elle nokta ve şehir seçimi
- ✓ Gaziantep Kültür Yolu ve İstanbul Tarihi Yarımada verisi (109 yer, TR ve EN)
- ✓ Pin, alt panel, detay; Favorilerim ve Radarım; Gitmek istemiyorum
- ✓ 50 m'de günde bir kez haber, Sesli Kapsül (telefonun sesiyle)
- ✓ Adres arama, yavaş yolculuk rotası, haritalara devir, varış bildirimi, Rotam
- ✓ Hareketsizlik önerisi, puanlar, yakılan kalori, hava notu, alerjenler
- ✓ 45 dk mola: bitince öneri, "Beni oraya götür", "15 dk daha"; uygulama kapalıyken de bitiş bildirimi
- ✓ İki satırlık üst alan; şehir sayfası, gezi günlüğü ve iki hazır rota
- ◐ Açılış saatleri: resmî kaynağı olanlar girdi, kalanlar "doğrulanmadı"
- ✓ Pil tasarrufu ve takibi duraklatma
- ✓ Pilot testi araçları, tanıtım, gizlilik, İngilizce
- ◐ Ücret ve erişim bilgisi: bazı yerlerde doğrulanmadı
- ○ Gerçek ses kayıtları (test sonrası)
- ✓ Çevrimdışı harita (şehir sayfasından indirilir); ses telefonun kendi sesiyle

## İlk saha testinden sonra (17 Aralık 2026)

Hızlı düzeltmeler:
- ✓ Alt tuşların altında kalan sayfa ve paneller
- ✓ Paneller tam çekilsin; menüden açılan panelde geri oku menüye dönsün, telefonun geri tuşu da menüye dönsün
- ✓ Arama kutusu dokununca genişlesin, yazı kaybolmasın
- ✓ Yürüyüş rotası noktalı çizgi; aranırken kuş uçuşu çizgi çizilmesin
- ✓ Konum simgesi seçilen tarza göre (yürüyen, bisikletli, scooterlı)
- ✓ Uzun yolda varsayılan toplu taşıma
- ✓ Pinlerde yerin türüne özel simge
- ✓ Eksik yer bildirme: yer haritada seçilsin, türü sorulsun

Harita: Mapbox SDK'ya geçiş (sunumdaki harita motoru):
- ✓ 3B binalar, eğilip dönen harita, daha akıcı çalışma (web sürümünde şimdiki harita kalır)
- ✓ Yeşil renk filtresi kalkar
- ✓ Haritada yalnızca MOLA için değerli olanlar: işletme adları ve simgeleri gizlenir; sokak, semt, park, deniz, bina şekli, metro ve tramvay durakları kalır
- ✓ MOLA'daki yerlerin binaları öne çıkar; diğer binalar sade, tek renk, ayrıntısız kalır
- ✓ Çit içi aydın, dışı sönük
- ✓ Yürüyene göre yollar: ara sokak ve yaya yolları belirgin, otoyollar sönük
- ✓ Tarihi doku vurgusu: surlar, eski çarşılar, tarihi bölge sınırları hafif altın tonla
- ✓ Yol tarifi modu: "Beni oraya götür" deyince harita konumu izler, eğilir, gidilen yöne döner ve yakınlaşır; sıradaki dönüş kartı ve sesli tarif; yol üstündeki MOLA yerleri yaklaştıkça parlar ("Yola çık" düğmesiyle)
- ✓ Saate göre ışık: sabah, gün batımı, gece
- ✓ Keşfettikçe açılan harita: uğranan sokaklar aydınlanır, gidilmeyenler sisli kalır
- ✓ Çevrimdışı harita

3. aşama (18 Aralık 2026):
- ✓ Mersin pilot bölgesi: yalnızca şehir merkezi; 9 yer ve 2 hazır rota (Tarsus ve Soli dışarıda)
- ✓ İstanbul hattı: Silivri'den Moda'ya, Tarihi Yarımada'dan seyrek; 10 öne çıkan tarihî ve kültürel yer
- ✓ Fotoğraflar: tarihî ve kültürel yerlerde Wikimedia Commons'tan yazarı ve lisansıyla; Vikiveri kaydı yerin konumuyla örtüşmezse gösterilmez. 58 yer bağlı, kalanlar türün çizimiyle kalır
- ○ Kalan yerlerin fotoğrafları (Vikiveri kaydı bulunamayan Gaziantep yerleri)
- ✓ Yer sayısı artırıldı (18 Aralık): Mersin +8, İstanbul +10, Gaziantep +2 (Panorama 25 Aralık Müzesi dahil); her yere adres; 16 yere daha fotoğraf
- ✓ Yol tarifinde elle kaydırınca harita konuma geri atlamaz; nişangâh takibi geri açar
- ✓ 5 km kuralı (18 Aralık): üç şehirde 5 km içinde pin olmayan boşluklara 19 tarihî ve kültürel yer; kalan küçük boşluklar Kumburgaz ve Avcılar kıyısında (5-5,7 km), Gaziantep'in doğu ve batı ucu ile Mersin'in kuzey tepeleri
- ◐ Mersin Atatürk Evi saatleri ve ücretsiz girişi eklendi; diğer müzeler için resmî kaynak aranıyor
- ◐ 7 yere daha Wikidata fotoğraf bağlantısı
- ✓ Yeni yer türleri (18 Aralık): park ve doğa, seyir noktası, sanat ve sahne, çarşı ve pazar, zanaat atölyesi; her birinin simgesi, rengi ve filtresi var
- ✓ İlk yerler: Gülhane Parkı, Pierre Loti Tepesi, Fenerbahçe Feneri, Sahaflar Çarşısı, AKM, İstanbul Modern, Haldun Taner Sahnesi, Mersin Atatürk Parkı, Mersin Balık Pazarı, Yenişehir AKM; mevcut çarşılar ve operalar yeni türlerine taşındı
- ○ Gaziantep'te park ve doğa (Burç Ormanı, Doğal Yaşam Parkı), sahne ve seyir yerleri: kesin konum kaynağı aranıyor
- ○ Zanaat atölyeleri: ölçüler konuşulacak, sonra eklenecek
- ✓ OpenStreetMap'ten toplu yer çekimi: 665 yer haritada; elle bakılacaklar docs/OSM_INCELEME.md'de
- ○ Fikir: sunucu gelince sahne sayfasında o akşamki gösteri
- Hareketsizlik önerisi her türden bir yer, en çok 5 öneri

Sonraya kalanlar:
- İşletme logo ve fotoğrafları: işletmenin izniyle
- Ünlü yapılar için ayrıntılı 3B modeller
- Fikir, karar proje sahibinde: son 50 metrede telefon kamerasıyla gerçek sokak görüntüsü üzerinde ok ve parlayan MOLA yeri (artırılmış gerçeklik)
- Fikir, karar proje sahibinde: gerçek görünümlü 3B şehir (fotoğraftan üretilmiş modeller; ücretli, veri ağır)

## İncelemeden sonra konuşulacaklar

- ✓ Harita ekranının kod olarak parçalara bölünmesi: görsel parçalar (17 Aralık); rota, konum, arama ve Rotam mantığı ayrı denetleyicilere taşındı (19 Aralık). Öneri, hava ve mola mantığı ekranda; bekleme modu ve üç mola işlerinde taşınacak.
- ✓ Yer verisinin şehir başına dosyalara taşınması
- ✓ Bekleme modu: 10 dakika kıpırdamayınca GPS kapanır, hareket sensörü uyandırır (19 Aralık)
- ✓ Hareketsizlik haberi ve puanı (19 Aralık): 1., 2. ve 3. saatte birer haber; 10 dakika yürüyüş 100/150/150, hemen kalkana 50, önerilen yeri seçip gezme süresinin üçte biri kalana 300 (seyir noktası gibi yerlerde gidiş-dönüş süresi). Hikâye yalnız kullanıcı başlatınca çalar.
- ✓ Susma kuralları (19 Aralık): gece 22.00–08.00 haber yok; telefonun Rahatsız Etmeyin modu aşılmaz; araçtayken haber yok, inince oturuş baştan sayılır; bildirimde ve öneri listesinde "1 saat sus" ve "Bugün sus".
- ✓ Bildirimlerde davet dili (19 Aralık): saatlik öneri ve yaklaşma bildirimi yerin elle yazılmış özetiyle açılır (230 yer); her saat başka yer öne çıkar; özeti tek kelime olan yerlerde genel cümle.
- ✓ Elle başlatılan 45 dakikalık mola sayacı (sunumdaki Mekân İçi Mod) kaldırıldı (19 Aralık); oturma algılama aynı işi kendiliğinden yapıyor.
- ✓ Üç mola (19 Aralık), ekrana düğme koymadan: yürüyüş molası (saatlik haber ve puan); keşif akışı (keşif puanından sonra ekranda sıradaki, farklı türden yakın yer); dinlenme molası (durmadan 3 km ya da 90 dakika yürüyene bir kez yakındaki açık lokanta, kafe ya da park; 15 dakika oturmak sayacı sıfırlar).
- ✓ Gün sonu özeti, seri ve şehir defteri (19 Aralık): akşam 21.00'de o gün hareket olduysa tek özet; haftada 5 gün cezasız seri (en az 2 km ya da bir yer gezilen gün), Puanlarım'da yedi gün; şehir sayfasındaki günlük "Şehir defterim" oldu: kaç yerin gezildiği ve yerinde dinlenen hikâyeler.
- ✓ Kişiye ve güne göre öneri (19 Aralık): keşif puanı alınan türler iki kat öne çıkar; yağmurda ya da sert rüzgârda kapalı yerler, güzel havada açık hava önce; özel günlerde bağlı yer ilk sırada ve bildirim o günle açılır (Gaziantep 25 Aralık, Mersin 3 Ocak, İstanbul 6 Ekim; kaynaklar lib/veri/ozel_gunler.dart'ta); gün batımından önceki bir saatte seyir noktaları öne çıkar (gün batımı telefonda hesaplanır).
- ✓ Uygulama simgesi (21 Aralık): pin ve ona varan patika, altın geçişli. Asıl logo dışarıda yapılacak (Müslüm).
- Sonraya: penceresi değişen logo. Ana ekran simgesi ülkeye göre, uygulama içi pencere şehre ve özel güne göre değişir (Müslüm, 21 Aralık; ayrıntı docs/logo/README.md).
- ✓ Sunucu temeli (21 Aralık): Supabase, misafir hesap, puanlar sunucuda (docs/SUNUCU.md). Bekleyen: e-postayla giriş yolu, puan ekranında sunucu toplamı.
- Fazladan hazır rotalar (kasteller, Bey Mahallesi konakları)
- Topluluk: puan, yorum, herkese açık rotalar (sunucu gerekir, V2)
- iOS sürümü

## Kararı proje sahibinde olanlar

- APK ve saha testinin zamanı
- Ses kayıtlarını kimin, nasıl hazırlayacağı

## 29 Aralık 2026 — Derin denetim ve 4 dalga iyileştirme

- ✓ Dalga 1 (`4e69ee8`): Web `SusmaAyari` koruması, `yol` Edge Function CORS/sınır/timeout, aynı gün yürüyüş puanı ve sıfırlama, `PinFotolari` bellek/zamanlayıcı/dispose güvenliği, kategori filtresi hizmet sızıntısı, dönüş dönüş yol tarifi geri atlama düzeltmesi, `SnackBarAction` `persist: false`, `"15 dk"` süre sınırı, ses cümle bölme, gece yarısı `sonGiris`, pasif hareket sensörü kontrolü ve 401 yenileme.
- ✓ Dalga 2 (`ed05ad7`): Supabase Storage RLS ve yükleme kotaları, `iceriklerimi_kaldir()` (KVKK m.11), yönetici kilidi, topluluk puan/şikâyet anti-abuse sertleştirmeleri, `site/r/index.html` publishable key uyumu, `basamaksiz` KVKK m.6 açık rıza onayı ve güncellenmiş KVKK aydınlatma metni (TR/EN/AR).
- ✓ Dalga 3 (`bc20849`): 15 hatalı Wikimedia fotoğrafı ve Vikiveri eşleşmesinin temizlenmesi, `ResizeImage` bellek koruması, polis evi kaydının çıkarılması, Mersin Atatürk Evi saat ve `Portakal Mahallesi` düzeltmesi, çok dilli uzak ücretler, `MekanPaneli` tutamaç/`AyinKapagi`/kapalı yerde `Dinle` önceliği, gündüz modu kontrast düzeltmeleri, Arapça RTL `O zaman · Şimdi` kaydırıcısı, EN/AR Türkçe sızıntılar, gece hava ay simgesi ve tek satır ayar düğmeleri.
- ✓ Dalga 4 (`0b6dca6`): Pil dostu `SehrinNabziKuresi` (yalnız canlı notta atım), 38 dp kompakt `AltBant` (`BackdropFilter` kaldırıldı), şehir ölçeğinde `sarj` pin gürültüsünün azaltılması ve `28×28` çerçeveli/gölgeli hizmet rozetleri, ince altın kenarlıklı yumuşatılmış `SnackBar`, tek dokunuşlu `"Kaç dakikam var?"` hapı, `AnlikNotlar` değer odaklı hızlı not çipleri, sade gölgeli Wikimedia künyesi, kapalı yerlerde de ana `"Beni oraya götür"` düğmesi, `GirihDeseni`/tek `MOLA` başlığı/9:16 Hikâye biçimli `HatiraKarti`, kategori renkli mühürler (dinlenenlerde ince altın şeref halkası), fotoğraflı ve çakışmasız sağ üst künyeli `SesliKapsulEkrani` ile satır içi hız düğmesi, tüm alt panellerde tutamaca kadar kesintisiz Girih süslemesi, Cormorant `liningFigures()`, derli toplu 112/KADES kartı ve özet kutucuklu `ZiyaretBilgisi`.

## 30 Aralık 2026 — Dalga 5, canlı sunucu, yayın hazırlığı ve GitHub düzenlemesi

- ✓ Dalga 5 (`8939886`): Konum kapalıyken İstanbul (Tarihî Yarımada) varsayılan açılışı, `"Uzaktan bakıyorsun"` bandının kaldırılması (X ile kapanan şehir bandı korundu), yer panelinde tek sabit `⚡ Anlık notlar` özet kartı ve ayrı kaydırılabilir pencere, Şehrin Nabzı birleşik akış altyapısı.
- ✓ Şehrin Nabzı Akış ve Anlatım (`39ed995`): Birleşik **Akış** sekmesi (açılır anlık not kutusuyla) ve **Anlatım** sekmesinin kendi özgün yapısına dönmesi (625/625 test yeşil).
- ✓ Canlı Supabase yayını (`a6a5254`): `supabase/setup-cli@v1` için `github-token` eklendi; `20261229200000_guvenlik_ve_storage_rls.sql`, misafir giriş, yönetici kodu ve `yol` Edge Function canlı sunucuya uygulandı.
- ✓ Play Store yayın hazırlığı (`82c0c20`): Canlı TR/EN/AR Gizlilik Politikası ve Veri Silme web sayfası (`https://meczupsanat.github.io/mola/gizlilik/` ve `#veri-silme`), `"Deneme notlarım"` yayın kilidi, Android release imzalama + CI `.aab` (`mola-play-aab`) hattı ve `docs/YAYINLAMA.md`.
- ✓ GitHub düzenlemesi (`acb9bbb`): 14 eski dal ve 16 tek seferlik workflow temizlendi (`main` + canlı `gosteriler` dalı ve 4 ana workflow korundu), `README.md` / `CLAUDE.md` güncellendi, `.github/SECURITY.md` + Türkçe Issue/PR şablonları + 9 Türkçe etiket ve güvenlik taramaları açıldı.
- ○ Yayına çıkış adımları (proje sahibi tarafı): keystore + 4 GitHub Secret, gerçek cihaz saha testi + izin videosu, hukukçu gözden geçirmesi ve Kapalı test yayını — ayrıntılar `docs/YAYINLAMA.md`.
