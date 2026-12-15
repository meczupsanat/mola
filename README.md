# MOLA

MOLA, şehirleri kültürel bir keşif alanına çeviren bir şehir keşfi uygulaması. Yürürken çevrendeki kültürel yerler haritada belirir; bir pine dokununca hikâyesini okursun, yakında dinleyebileceksin. Harita yalnızca kültürel değeri olan yerleri gösterir; hangi yerin gireceğine [MOLA Kültür Kriteri](docs/KULTUR_KRITERI.md) karar verir.

İlk pilot şehir **Gaziantep**. V1'in kapsamı ve sırası [docs/YOL_HARITASI.md](docs/YOL_HARITASI.md) içinde.

## Şu an neler çalışıyor

- Koyu zümrüt temalı harita (OpenStreetMap verisi, CARTO koyu karoları; Google Maps yok).
- Konuma göre pinler: 50 m, 100 m, 500 m, 1 km ya da tümü. Gaziantep dışındaysan ya da konum alınamazsa tüm noktalar görünür.
- Pine dokununca alttan sürüklenebilir panel: **Detayları gör**, **Kapat**, **Keşfet**.
- Keşfet: hedefe düz çizgi, mesafe ve yaklaşık yürüme süresi (sokak rotası sırada).
- Detay ekranı: hikâye, **Dinle** düğmesi (ses kayıtları sırada), **Favorime ekle** ve **Radarıma ekle**.
- 50 m sesli tetik mantığı: bir yere girince bir kez bildirim verir; sınırda gidip gelince tekrar tetiklemez.
- 45 dakikalık mola sayacı.
- Şimdilik 5 örnek nokta var (Kültür Envanteri'nden). Gerçek pilot verisi (50 tarihî nokta + 40 mola noktası) kriterden geçirilip ayrıca eklenecek.

## Teknoloji

- [Flutter](https://flutter.dev) 3.50 (Dart 3.14): tek koddan web (PC ve telefon tarayıcısı) ve Android.
- Harita: `flutter_map` + `latlong2`. Konum: `geolocator`.
- Her gönderimde GitHub Actions testleri çalıştırır, web sürümünü derler; `main`'e gönderimde Android test APK'sı da derlenir (Actions sekmesindeki "Artifacts").

## Klasörler

```
lib/
  main.dart            Uygulamanın girişi
  tema.dart            Koyu zümrüt renkler
  model/               Mekan, Kültür puanı
  servis/              Mesafe, sesli tetik, mola sayacı, konum
  veri/                Örnek noktalar
  durum/               Favori ve Radar listeleri
  ekran/               Harita, alt panel, detay
test/                  Birim ve ekran testleri
docs/                  Yol haritası ve Kültür Kriteri
```

## Geliştirme

```
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```
