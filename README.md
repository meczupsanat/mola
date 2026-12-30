# MOLA

[![CI](https://github.com/meczupsanat/mola/actions/workflows/ci.yml/badge.svg)](https://github.com/meczupsanat/mola/actions/workflows/ci.yml)

**MOLA**, şehirleri yürüyerek kültürel bir keşif alanına çeviren ve yalnızca değer taşıyan paylaşımları öne çıkaran bir şehir keşfi ve topluluk uygulamasıdır. Haritaya hangi yerin gireceğine [MOLA Kültür Kriteri](docs/KULTUR_KRITERI.md) karar verir.

**Canlı bağlantılar:** [Web sayfası](https://meczupsanat.github.io/mola/) · [Gizlilik Politikası (KVKK)](https://meczupsanat.github.io/mola/gizlilik/) · [Hesap ve Veri Silme](https://meczupsanat.github.io/mola/gizlilik/#veri-silme)

## Kapsam (30 Aralık 2026)

- **Şehirler:** Gaziantep, İstanbul (Silivri'den Moda'ya ve Tarihî Yarımada) ve Mersin — toplam **1.135+ kültürel yer** (açık veriler ve elle doğrulanmış kaynaklarla).
- **Diller:** Türkçe (`TR`), İngilizce (`EN`) ve Arapça (`AR`, tam **RTL** düzeni).
- **Platformlar:** Android ve Web.

## Öne Çıkan Özellikler

- **Kültür haritası ve hareketli çit:** Yakındaki kültürel yerler seçilen mesafede (50 m – 5 km) görünür; konum kapalıyken İstanbul (Tarihî Yarımada) varsayılan olarak açılır. Gece ve gündüz temaları, kümeleme, kategori filtreleri, şarj ve hizmet noktaları.
- **Yer paneli ve detaylar:** Hikâye, ziyaret süresi, açılış saatleri, ücret/Müzekart ve erişim bilgisi, yemekler ve alerjen uyarıları, "O zaman / Şimdi" karşılaştırması, kaynak bağlantıları ve yakın anlık notlar özeti.
- **Sesli Kapsül:** Cümle vurgulu hikâye okuma, hız ayarı, gerçek fotoğraf desteği ve kilit ekranında/arka planda dinleme.
- **Şehrin Nabzı (değer odaklı topluluk):** Birleşik **Akış** ile **Anlatım**, **Rota**, **Yürüyüş**, **Foto**, **Ses** ve **Öneri** bölümleri; teşekkür sistemi, şikâyet/moderasyon ve yönetici onay ekranı.
- **Mola ve erişilebilirlik:** Uzun süre oturuşta nazik yürüyüş/mola hatırlatması, **Basamaksız yol** (açık rızayla tekerlekli sandalye profili), **Hassasiyetlerim**, **Acil 112** ve **KADES** hızlı erişimi.
- **Damga defteri ve Hatıra kartı:** Şehir setleri, ziyaret/yürüyüş puanları, kategori renkli mühürler ve paylaşılabilir hatıra/rota kartları.
- **Gizlilik ve KVKK:** Ad, e-posta veya telefon istemeyen adsız misafir hesap; fotoğraf EXIF temizliği; uygulama içinden tek dokunuşla **Verilerimi sil** ve 3 dilli [web gizlilik sayfası](https://meczupsanat.github.io/mola/gizlilik/).

## Teknoloji

- **İstemci:** [Flutter](https://flutter.dev) 3.50 (Dart 3.14) — tek kod tabanından Android ve Web.
- **Harita ve yönlendirme:** `flutter_map` + `latlong2`, Mapbox harita görünümü, OpenRouteService (yürüyüş ve basamaksız yol geçidi), Open-Meteo (hava ve yokuş).
- **Sunucu ve veri:** Supabase (PostgreSQL, RLS politikaları, Storage, Edge Functions), GitHub Pages (`site/`), günlük tiyatro programı akışı (`gosteriler` dalı).
- **Otomasyon (GitHub Actions):**
  - `CI` — `flutter analyze`, `flutter test`, web derlemesi, imzalı/debug Android APK ve Play Store `.aab` üretimi.
  - `Sunucu (Supabase)` — migrasyonlar, misafir giriş, yönetici kodu ve `yol` Edge Function kurulumu.
  - `Web sayfası (GitHub Pages)` — `site/` yayını (ana sayfa, rota bağlantıları, TR/EN/AR KVKK sayfası).
  - `Gösteriler` — her gün resmî tiyatro programlarını çekip `gosteriler` dalını günceller.

## Klasör Yapısı

```text
lib/        Uygulama kodu (ekran, durum, servis, model, veri, tema, harita)
site/       GitHub Pages web sayfaları (ana sayfa, /r/ rota, /gizlilik/ KVKK)
supabase/   Veritabanı migrasyonları (RLS/RPC) ve yol Edge Function'ı
veri/       Uzak yer güncellemeleri (yer_guncellemeleri.json)
tool/       Veri çekme, doğrulama ve önizleme yardımcı betikleri
test/       Birim, ekran ve yolculuk testleri
docs/       Kültür Kriteri, yol haritası, yapılacaklar, sunucu ve yayın rehberleri
```

## Belgeler

- [MOLA Kültür Kriteri](docs/KULTUR_KRITERI.md)
- [Yol Haritası](docs/YOL_HARITASI.md)
- [Yapılacaklar](docs/YAPILACAKLAR.md)
- [Sunucu (Supabase)](docs/SUNUCU.md)
- [Google Play Yayınlama Kontrol Listesi](docs/YAYINLAMA.md)
- [Veri Kaynakları](docs/KAYNAKLAR.md)

## Geliştirme ve Doğrulama

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Güvenlik ve KVKK bildirimleri için lütfen herkese açık Issue açmak yerine [SECURITY.md](.github/SECURITY.md) dosyasındaki yönergeleri izleyin.

## Telif ve Lisans

Bu depodaki uygulama kodunun tüm hakları saklıdır; ayrıca açık kaynak lisansı eklenmemiştir. Kültürel yer bilgileri, metinler ve fotoğraflar kendi alıntılanan kaynaklarının (resmî kurumlar, Wikimedia Commons, OpenStreetMap vb.) koşullarına tabidir.
