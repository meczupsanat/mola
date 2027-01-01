# MOLA — Google Play Yayınlama Kontrol Listesi

Bu belge, MOLA (`com.meczupsanat.mola`) Android sürümünün Google Play Console'a güvenli şekilde yüklenmesi ve incelemeden geçmesi için gereken adımları özetler.

## 1. Yayın imza anahtarı (upload keystore) oluşturma ve GitHub Secrets

Depodaki `android/app/build.gradle.kts`, `android/key.properties` dosyası varsa yayın imzasını kullanır; yoksa yerel ve deneme derlemeleri için otomatik olarak debug anahtarına düşer. O debug anahtarı depodaki herkese açık `android/app/deneme.keystore` dosyasıdır; yalnız deneme APK'ları birbirinin üstüne kurulsun diye vardır, Play Store'a onunla çıkılmaz. **Yayın keystore dosyası ve şifreleri asla depoya eklenmez** (`.gitignore` ile korunur).

Bilgisayarınızda bir kez şu komutu çalıştırıp `.jks` dosyasını güvenli bir yerde (parola yöneticisi / çevrimdışı yedek) saklayın:

```bash
keytool -genkey -v -keystore upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

Ardından dosyayı tek satır Base64'e çevirin:

```bash
# Linux
base64 -w 0 upload-keystore.jks

# macOS
base64 -i upload-keystore.jks | tr -d '\n'
```

GitHub deposunda **Settings → Secrets and variables → Actions → Repository secrets** altına şu 4 gizli değeri tam adlarıyla ekleyin:

| Secret adı | Değer |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Yukarıdaki `base64` çıktısının tamamı |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore parolası (`storePassword`) |
| `ANDROID_KEY_ALIAS` | Anahtar takma adı (ör. `upload`) |
| `ANDROID_KEY_PASSWORD` | Anahtar parolası (`keyPassword`) |

> **Not:** Java `.properties` biçiminde ters bölü (`\`) kaçış karakteri sayıldığı için parolalarda `\` kullanmamaya dikkat edin.

Bu 4 secret tanımlandığında `main` dalındaki **CI** iş akışı (`android` işi):
- İmza anahtarını geçici olarak oluşturur,
- İmzalı `app-release.apk` (`mola-android`) ve Play Store paketi **`app-release.aab` (`mola-play-aab`)** çıktılarını üretir,
- Derleme sonunda (`if: always()`) geçici imza dosyalarını siler.

> **Önemli:** Play App Signing açıksa, Google'ın sakladığı uygulama imzalama anahtarı kaybolmaz; yine de `upload-keystore.jks` ve parolaları mutlaka yedekleyin.

## 2. Play Console bağlantıları (canlı sayfalar)

GitHub Pages (`site.yml`) üzerinden yayına alınan TR/EN/AR sayfaları:

- **Gizlilik Politikası:** `https://meczupsanat.github.io/mola/gizlilik/`
  - İngilizce: `https://meczupsanat.github.io/mola/gizlilik/?lang=en`
  - Arapça: `https://meczupsanat.github.io/mola/gizlilik/?lang=ar`
- **Hesap / Veri Silme URL'si:** `https://meczupsanat.github.io/mola/gizlilik/#veri-silme`

Play Console → **Uygulama içeriği → Gizlilik politikası** ve **Veri güvenliği → Veri silme** alanlarına bu adresleri girin.

## 3. Veri Güvenliği (Data Safety) ve hesap özeti

- **Hesap yapısı:** Ad, e-posta veya telefon istenmez; rastgele numaralı adsız misafir hesap açılır.
- **Uygulama içi silme:** Menü → Gizlilik → **Verilerimi sil** düğmesi sunucudaki tüm kullanıcı kayıtlarını siler; cihazdaki yerel veriler uygulama kaldırılınca silinir.
- **Reklam ve izleme:** Reklam yok, üçüncü taraf reklam SDK'sı yok, pazarlama amaçlı veri satışı/paylaşımı yok.
- **Üçüncü taraf sağlayıcılar** (`lib/ekran/kvkk.dart` ile birebir):
  - **Supabase (Avrupa):** misafir hesap, puanlar, ziyaretler, değerlendirmeler, bildirimler ve fotoğraflar, paylaşılan rotalar, anlık notlar, birlikte yürüyüşler, öneri kutusu, yerel anlatımlar, ses kayıtları ve şarkılar; yürüyüş tarifi uç noktaları.
  - **Hata kaydı (Supabase):** hatanın türü, kod satırı, günü, uygulama ve Android sürümü; hesapla eşleştirilmez, 30 günde silinir. Play Console'da "Uygulama bilgileri ve performansı → Kilitlenme günlükleri" toplanıyor olarak işaretlenir.
  - **Mapbox (ABD):** görüntülenen harita bölgesi, teknik kullanım ölçümleri, arama metinleri ve ~1 km yuvarlanmış konum; yol tarifi sunucumuzdan alınamazsa yedek olarak rotanın iki ucu.
  - **OpenRouteService (Almanya):** yürüyüş, bisiklet ve scooter rotasının iki ucu (hesapsız); açık rızayla **Basamaksız yol** açıkken tekerlekli sandalye profili bayrağı.
  - **Open-Meteo:** hava durumu için ~1 km yuvarlanmış konum; yokuş hesabı için rota noktaları.
  - **GitHub (ABD) / Wikimedia Commons & Vikiveri (ABD):** tiyatro programı, yer güncellemeleri, fotoğraf ve bilgi indirilirken teknik bağlantı bilgileri.

## 4. Hassas Android izinleri ve inceleme beyanları

`android/app/src/main/AndroidManifest.xml` içinde yer alan ve Play Console incelemesinde gerekçe isteyen izinler:

- **`ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` / `FOREGROUND_SERVICE_LOCATION`:** Yakındaki kültür noktalarını göstermek, yürüyüş mesafesi ve mola/uğrama takibi yapmak (kullanıcı aktif olarak yürüyüşü/takibi başlattığında bildirimle çalışır). İnceleme için kısa bir **ekran kaydı videosu** (konum izni → yürüyüş takibi → ön plan bildirimi) yüklenmesi önerilir.
- **`ACTIVITY_RECOGNITION`:** GPS kapalıyken kullanıcının yürümeye başladığını düşük pil tüketimiyle algılamak (bekleme modu).
- **`FOREGROUND_SERVICE_MEDIA_PLAYBACK`:** Sesli hikâye ve yerel anlatımların ekran kapalıyken de bildirim/kilit ekranı kontrolleriyle dinlenebilmesi.
- **`RECORD_AUDIO`:** Yalnız kullanıcı "Sesini kaydet" düğmesine bastığında yerel anlatım kaydı almak.
- **`POST_NOTIFICATIONS` / `RECEIVE_BOOT_COMPLETED`:** Birlikte yürüyüş hatırlatması (1 saat önce), mola ve yakındaki yer bildirimleri; telefon yeniden başlatılınca kurulu hatırlatmaları geri yüklemek.

> **Not:** `Deneme notlarım` menü öğesi yayın (`release`) derlemelerinde normal kullanıcılara gizlenir; yalnız yönetici kodlu hesapta (ve geliştirme/test sürümlerinde) görünür.

## 5. Sürüm numarası ve yayın öncesi son kontroller

- **Yayın koruması:** Uygulamayı başkalarına açmadan önce Menü → Onay bekleyenler → **Yayın koruması** düğmesini açın. Deneme döneminde kapalıdır.
- **Yönetici kodu:** `YONETICI_KODU` en az 16 karakter olsun; başka yerde kullanılmayan, tahmin edilemeyen bir söz seçin. Kod değişince telefonda yeniden girilir.
- **Sürüm artırma:** Her Play Store yüklemesinde `pubspec.yaml` içindeki `version: 1.0.0+1` satırının `+` sonrasındaki derleme numarasını (`versionCode`) artırın (ör. `1.0.0+2`).
- **Gerçek Android cihaz testi (1–2 gün saha testi):**
  - Harita (Mapbox) açılışı, konum kapalıyken İstanbul (Tarihî Yarımada) varsayılan görünümü ve konum açma.
  - GPS / yürüyüş takibi, ön plan bildirimi, ekran kapalıyken sesli hikâye dinleme ve duraklatma.
  - Bildirim + fotoğraf yükleme, anlık not, rota paylaşma, birlikte yürüyüş, öneri kutusu, teşekkür ve şikâyet akışları.
  - Menü → Gizlilik → KVKK aydınlatma metni ve **Verilerimi sil** akışı.
  - TR / EN / AR (RTL) dil geçişleri ve dar ekran kontrolleri.
- **Hukukçu kontrolü:** Yayından önce `lib/ekran/kvkk.dart` ve `site/gizlilik/index.html` metinlerinin (ve özellikle telif / ses / fotoğraf / çocuk güvenliği / Basamaksız yol açık rıza beyanının) bir hukukçu tarafından gözden geçirilmesi önerilir.
- **Yurt dışına aktarım (KVKK m.9):** Metin artık yalnız aktarımın yapıldığını söylüyor; "standart sözleşme hükümleri" ifadesi, imzalı bir sözleşme kaydı olmadığı için çıkarıldı. Dayanağı (standart sözleşme ve Kurul'a bildirim ya da bir istisna) hukukçu belirlemeli, sonra metne eklenmeli.
- **Play Console testi:** Doğrudan açık yayın yerine önce **Kapalı test** kanalına yükleyip (yeni kişisel geliştirici hesaplarında 12 testçi / 14 gün kuralı geçerliyse tamamlayıp) ardından üretime geçin.
