# MOLA

MOLA, şehirleri kültürel bir keşif alanına çeviren bir şehir keşfi uygulaması. Yürürken çevrendeki kültürel yerler haritada belirir; bir pine dokununca hikâyesini okursun, yakında dinleyebileceksin. Harita yalnızca kültürel değeri olan yerleri gösterir; hangi yerin gireceğine [MOLA Kültür Kriteri](docs/KULTUR_KRITERI.md) karar verir.

İlk pilot şehir **Gaziantep**. V1'in kapsamı ve sırası [docs/YOL_HARITASI.md](docs/YOL_HARITASI.md) içinde.

## Şu an neler çalışıyor (17 Aralık 2026)

- **Çit seninle gelir:** çevrendeki kültürel yerler 50 m ile 5 km arasında seçtiğin mesafede görünür. Çevrede yer yoksa harita standart harita gibi kalır. İstersen haritada bir nokta ya da şehir seçip uzaktan bakabilirsin.
- **Veri:** Gaziantep Kültür Yolu ve İstanbul Tarihi Yarımada'dan 109 yer (Türkçe ve İngilizce), kaynaklarıyla. Kapalı yerler nedeniyle birlikte gösterilir.
- **Üst alan:** iki satır. Amblem menüyü açar, ortada arama, sağda mola; altta Çevrem (mesafe ve şehir), Filtre, hava ve Rotam hapları.
- **Pin, panel ve detay:** hikâye, ziyaret süresi, açılış saatleri ("şu an açık", resmî kaynağıyla; bilinmeyen "doğrulanmadı"), ücret ve erişim (bilinenler), yemekler ve alerjen uyarısı, Favori ve Radar, Rotama ekle, Uğradım, Gitmek istemiyorum.
- **Şehir sayfası:** şehrin tanıtımı, keşif ilerlemesi, tarihli gezi günlüğü ve her şehre bir hazır rota ("Rotama al").
- **Sesli Kapsül:** hikâye okunur, okunan cümle vurgulanır, bir cümleye dokununca oradan başlar; gerçek kayıt gelene kadar telefonun sesi.
- **Yol:** adres arama, yürüyüş, bisiklet ve scooter rotası (yol üstündeki MOLA yerleriyle), araba ve toplu taşıma için telefonun seçtiği harita uygulamasına devir, varmak üzereyken tek bildirim, çok duraklı Rotam.
- **Yerinde kalınca:** bir süre hareketsiz kalınca yakındaki uğranmamış ve o an açık yerler önerilir; 50 m'ye girince günde bir kez haber verilir. Oturunca konum seyrek okunur, menüden takip duraklatılabilir.
- **Mola:** düğme yok, kendiliğinden çalışır. Aynı yerde 1., 2. ve 3. saatte yakındaki yerlerle bir öneri gelir; kalkıp yürüyene ve önerilen yeri gezene puan verilir. Bildirimde "1 saat sus" ve "Bugün sus" vardır.
- **Puan ve sağlık:** yürüyüş ve uğrama puanı, yakılan kalori tahmini, yaz ve kış için hava notu ve anlık yürüyüş/bisiklet/keşif durumu.
- **Pilot testi:** geri bildirim, olay günlüğü ve masa kalkış ölçümü; tanıtım ve gizlilik sayfası; İngilizce.

## Teknoloji

- [Flutter](https://flutter.dev) 3.50 (Dart 3.14): tek koddan web (PC ve telefon tarayıcısı) ve Android.
- Harita: `flutter_map` + `latlong2`; görünüm Mapbox (anahtar yoksa zemin çizilmez, yalnız MOLA yerleri görünür). Konum: `geolocator`. Hava: Open-Meteo.
- Her gönderimde GitHub Actions testleri çalıştırır, web sürümünü derler; `main`'e gönderimde Android test APK'sı da derlenir (Actions sekmesindeki "Artifacts").

## Klasörler

```
lib/
  main.dart            Uygulamanın girişi
  dil.dart             Türkçe / İngilizce
  tema.dart            Koyu zümrüt renkler
  model/               Mekan, bölge, kültür puanı
  servis/              Mesafe, konum, yol, hava, bildirim, ses, kalori
  veri/                Pilot yerler (TR ve EN)
  durum/               Listeler, puanlar, mola, test notları
  ekran/               Harita, panel, detay, sesli kapsül, mola, puanlar
test/                  Birim ve ekran testleri
tool/                  Veri betiği ve ekran görüntüleri
docs/                  Yol haritası ve Kültür Kriteri
```

## Geliştirme

```
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```
