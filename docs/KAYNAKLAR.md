# MOLA veri kaynakları

Türkiye geneline genişlerken yeniden kullanmak için, yer, hikâye, saat, ücret ve
hizmet verisi için bulduğumuz kaynaklar. Her yeni kaynak buraya eklenir.

Kurallar:
- Metin kopyalanmaz; hikâyeler kendi cümlelerimizle yazılır, kaynak satırına kaynağın adı girer.
- Google puanı, yorumu ve fotoğrafı kopyalanmaz (kullanım şartları).
- Bir kaynağın kullanım şartı varsa (ör. ücretsiz erişim zorunluluğu) burada yazılı durur.
- Kaynak yoksa bilgi girmez; yerel anlatım ancak "yerel anlatım" diye işaretlenerek girer.

## Kullanılanlar

| Kaynak | Ne verir | Nasıl erişildi | Not |
|---|---|---|---|
| OpenStreetMap (Overpass, Nominatim) | Konum, yapı, tür, hizmet noktası | GitHub Actions üzerinden | ODbL; "© OpenStreetMap katkıcıları" yazılır |
| Vikipedi / Vikiveri / Wikimedia Commons | Tarihçe, konum, fotoğraf | Vikiveri adayları iş akışı | Lisanslı fotoğraf; yazar ve lisans gösterilir |
| Kültür Envanteri (kulturenvanteri.com) | Tescilli yapılar, tarihçe | Sayfa sayfa | Gaziantep ve İstanbul'da kullanıldı |
| Hrant Dink Vakfı, Türkiye Kültür Varlıkları Haritası (turkiyekulturvarliklari.hrantdink.org) | 9.727 Ermeni, Rum, Süryani, Yahudi vb. kültür varlığı; kaynakçalı | Harita verisi `/a/mapPois`, ayrıntı `/m/poi-view/ID` | Kayıtların çoğu 1915 öncesi envanterden; bugünkü durumu ayrıca doğrulanır. Eksik yer bulmak için çok değerli |
| Anadolu Kültür, "Antep: Risk Altındaki Mimari Mirasın Deprem Sonrası Değerlendirmesi" (2025) | 123 yapı, GPS ve tarihçe | PDF, belge iş akışı | Gaziantep |
| İl Kültür ve Turizm Müdürlükleri (ör. gaziantep.ktb.gov.tr) | Camiler, hanlar, türbeler | Sayfa sayfa | Her ilde benzeri var |
| turkishmuseums.com, muze.gov.tr | Bakanlık müze ve ören yeri saatleri, ücretler, Müzekart | Sayfa sayfa | |
| Müzelerin ve kurumların kendi siteleri | Saat ve ücret | Sayfa sayfa | Google Haritalar yalnız ipucu |
| Archaeology Magazine (archaeology.org) | Kazı ve arkeoloji yazıları | Sayfa | Zeugma kaya mezarları |
| Belediye duyuruları | Akülü sandalye şarj noktaları vb. | Sayfa | Gaziantep şarj noktaları |
| Engelsiz Şarj uygulaması | İstanbul akülü sandalye şarj istasyonları | Ekran görüntüleri | Şart: bu veriyle yapılan şeye erişim ücretli olamaz |
| Devlet ve şehir tiyatroları programları | O akşamki gösteriler | Günlük çekim | |
| OpenRouteService (HeiGIT) | Basamaksız ve tekerlekli sandalye rotası | API, ORS_KEY | Ücretsiz kota |

- **Devlet Tiyatroları genel programı** (devtiyatro.gov.tr/api/v1/program/schedule):
  bütün şehirlerin sahne sahne programı, JSON. Türkiye geneline geçişte diğer
  şehirler aynı veriden eklenir.
- **Gaziantep Büyükşehir etkinlikleri** (gaziantep.bel.tr/tr/basin/etkinlikler):
  Şehir Tiyatrosu oyunları; başlık, tarih, saat ve konum sabit alanlarda.
- **İBB Şehir Tiyatroları** (sehirtiyatrolari.ibb.istanbul/sahneler): sahne sayfaları.

## Bakılanlar ve adaylar (23 Aralık taraması)

| Kaynak | Ne verir | Durum |
|---|---|---|
| Kahve Tabela, Türkiye Kültürel Miras Atlası (kahvetabela.com/tr/acik-veri) | 32.483 miras noktası; açık dökümde 15.824 nokta: ad, tür, il, ilçe, konum, Vikiveri kimliği. Anahtarsız ücretsiz API (/api/locations, /api/nearby) | En değerli aday. Derleme kendilerinin, ham veri kaynakların lisansıyla (Bakanlık kamuya açık, Vikiveri CC0, OSM ODbL). Atıf: "Kahve Tabela · Türkiye Kültürel Miras Atlası, kahvetabela.com". Müslüm'ün izniyle GitHub üzerinden indirildi (23 Aralık); 49 yer eklendi |
| Anatolian Atlas, Chicago Üniversitesi ISAC (isac.uchicago.edu) | Arkeolojik yerleşimler, yazıtlar, kabartmalar; çoğu Tunç ve Demir Çağı | Lisans ve indirme biçimi bulunamadı; arkeoloji için ipucu |
| ÇEKÜL Vakfı "Rota Miras" | Anıtlar, sivil mimari, ören yerleri, kırsal miras; tematik rotalar | Haber metinlerinde var, adresi bulunamadı |
| ÇEKÜL "Ortak Bellek" | 20.000'i aşkın fotoğraf ve belge (Anadolu Kent Arşivi) | Harita değil; hikâye ve eski fotoğraf için |
| Eski haritalar: Wikimedia Commons "Old maps of Turkey", İTÜ Dijital Koleksiyonlar, Old Maps Online (TimeMap) | Eski haritalar ve yer adları | Vetus Maps bulunamadı; bunlar yerine |
| JewishGen mezarlık veri tabanı, Jewish Heritage Europe | Sinagoglar ve Yahudi mezarlıkları | Bakılacak |
| Tur Abdin Süryani köy, kilise ve manastır kaynakları | Mardin ve çevresi | Mardin eklenince |
| Harita Genel Müdürlüğü (HGM) | Resmî yer adları, haritalar | Bakılmadı |
| Yüzyıllık Markalar Derneği (yuzyillikmarkalar.org/uye-markalarimiz) | Yüz yılı aşmış markalar; kuruluş yılı doğrulamak için | Kullanıldı (Müslüm, 31 Aralık 2026) |
| Türkiye Kültür Yolu Festivali lezzet noktaları (kulturyolufestivali.com/lezzet-noktalari) | 26 ilde 1.479 yeme içme yeri, ad ve adres | Kullanıldı; öykü ve kuruluş yılı yok, yeni şehir eklerken ilk bakılacak liste |
| Kültür Portalı (kulturportali.gov.tr) | Bakanlığın gezilecek yerler, müze ve yemek sayfaları | Bu çalışma ortamından açılmıyor; adlar arama sonuçlarından karşılaştırıldı |
| Yaşayan İnsan Hazineleri Ulusal Envanteri (yakegm.ktb.gov.tr) | 102 usta | Kullanıldı; atölye adresi vermiyor |
| UNESCO Türkiye Millî Komisyonu (unesco.org.tr/Home/Page/184) | Somut olmayan miras listesi | Kullanıldı; adres vermiyor |
| Odatv, İstanbul'un lezzet noktaları | Haber listesi | Site erişimi engelledi, okunmadı |
| UMAY, HistorIQly | | Bu adlarla bir harita bulunamadı; Müslüm'den adres istenebilir |
| Alevi cemevleri ve ziyaret yerleri haritası | | Bulunamadı; akademik çalışmalar var (ör. İstanbul cemevleri) |

## Kaynağı olmayan, yerel anlatım bekleyenler

- Kuştam (Nizip, Güder Mahallesi) ırmağı: köylülere göre kutsal; yazılı kaynak yok. Köyde eskiden Ezidi nüfus yaşadığı söyleniyor; Ezidilik ile Zerdüştlük ayrı inançlar. Sonraya bırakıldı.
