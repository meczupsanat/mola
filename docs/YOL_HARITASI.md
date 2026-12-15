# MOLA V1 yol haritası

Hedef: Gaziantep pilotu. Önce proje sahibi ve 10 kişilik bir test grubu dener; pazara çıkılmaz. Test sırasında yerler "kültürel / değil" diye işaretlenir, eksik yerler bildirilir.

V1 kapsamı (sunumdaki V1): 50 tarihî nokta + 40 mola noktası, 50 m sesli tetik, ses oynatıcı, 45 dakikalık mola sayacı; pine dokununca alttan panel (Detayları gör / Kapat / Keşfet), rota, hikâye + Dinle, Favori / Radar, koyu zümrüt görünüm, PC'de ve telefonda çalışma.

Durum işaretleri: ✓ bitti, ◐ iskelet var, ○ başlamadı.

## 1. Temel (15 Aralık 2026)

- ✓ Private depo, Flutter iskeleti, testler, GitHub Actions (test + web + Android APK)
- ✓ Koyu zümrüt tema
- ✓ Harita (OpenStreetMap + CARTO koyu karolar), pinler, mesafe seçici (50 m / 100 m / 500 m / 1 km / tümü)
- ✓ Alt panel: Detayları gör / Kapat / Keşfet
- ✓ Detay ekranı: hikâye, Dinle düğmesi, Favori / Radar (şimdilik yalnız bellekte)
- ✓ Kültür puanı modeli ve eşik kuralı (8+ girer, 6–7 elle bakılır, 0–5 girmez)
- ◐ Sesli tetik: 50 m'ye girince bildirim (mantık ve test var; ses çalma yok)
- ◐ 45 dk mola sayacı (çalışıyor; bitince bildirim yok)
- ◐ Keşfet rotası: şimdilik düz çizgi ve yürüme süresi

## 2. Veri

- ○ Gaziantep aday listesini toplamak (resmî kayıtlar, Kültür Envanteri, müze listeleri)
- ○ Her adayı Kültür Kriteri'ne göre puanlamak; kaynak ve gerekçeyle
- ○ 50 tarihî nokta + 40 mola noktasını bir veri dosyasına (JSON) almak
- ○ Örnek noktaları gerçek veriyle değiştirmek

## 3. Ses

- ○ Ses oynatıcı (Dinle): oynat / duraklat / ilerleme
- ○ 50 m'ye girince sesi başlatma (ayarla açılıp kapanır)
- ○ Telefon cebindeyken konum takibi ve sesli tetik (Android)
- ○ Hikâye metinleri ve ses kayıtları

## 4. Rota

- ○ Sokak üzerinden yürüyüş rotası (Google dışı bir rota servisi seçilecek)
- ○ Çok mekânlı rota (sırayla birkaç yer)

## 5. Kullanıcı

- ○ Favori / Radar listelerinin cihazda kalıcı olması
- ○ Favoriler ekranı
- ○ "Kültürel / değil" işaretleme ve eksik yer bildirme (test geri bildirimi)

## 6. Yayın

- ○ Web sürümünü test grubunun açabileceği bir adrese koymak (yer seçimi proje sahibinde)
- ○ Android test sürümü (cihaza kurulum proje sahibinin adımı)

## Kararı proje sahibinde olanlar

- Web sürümünün yayın yeri
- Sokak rotası için servis
- Ses kayıtlarını kimin, nasıl hazırlayacağı


## Sunumla hizalama (15 Aralık 2026)

Yatırımcı sunumundaki V1 kapsamına göre eklenenler:
- Sesli Kapsül: büyük görsel alan, ses dalgası, 10 sn ileri ve geri, okunan cümleyle akan metin. Kaydı olan yerde buluttan akış; kaydı olmayan yerde hikâye cihazın Türkçe sesiyle okunur.
- Mekân İçi Mod: dairesel 45 dakika sayacı; süre dolunca titreşim ve en yakın noktaya kısa yürüyüş önerisi.
- Gitmek İstemiyorum: nokta haritadan ve sesli tetikten kalkar; listeden geri getirilebilir.
- Harita: Mapbox görünümü. Anahtar GitHub'da MAPBOX_TOKEN gizli değeri olarak verilir, koda yazılmaz. Anahtar yoksa ücretsiz CARTO koyu haritası yedek olarak çalışır.

Sırada: arka planda 50 m tetiği ve bildirim (aynı ses günde bir kez), 50 tarihi nokta ve 40 mola noktası verisi, kalıcı listeler, Mapbox Studio'da zümrüt tema.
