# MOLA için çalışma notları

- Proje sahibi Türkçe yazar; cevaplar, belgeler, arayüz metinleri ve commit mesajları Türkçe.
- Cihaza kurulum proje sahibinin adımı; Claude kurmaz.
- Her değişiklik testleriyle gelir: `flutter analyze` ve `flutter test` temiz olmadan gönderme.
- Harita Google Maps kullanmaz (proje sahibinin kararı). OpenStreetMap tabanlı `flutter_map`.
- Hangi yerin haritaya gireceğini `docs/KULTUR_KRITERI.md` belirler. [Öneri] işaretli kurallar onaylanmadan kesin kural gibi uygulanmaz.
- Plan ve durum `docs/YOL_HARITASI.md` içinde; iş bitince orayı güncelle.
- Mekân verisine yalnız kaynağı olan bilgi yazılır; koordinat ve hikâyenin kaynağı `kaynak` alanında durur.
- Bu depo herkese açık (Public); canlı uygulama gosteriler dalını ve veri/yer_guncellemeleri.json dosyasını okur. Gizli anahtar ve keystore dosyaları asla depoya eklenmez; commit'lerde kişisel e-posta değil GitHub noreply adresi kullanılır.
- Depoda Claude ve Gemini sırayla çalışır. Son inceleme, düzeltmeler, Müslüm'ün kararları ve açık işler `docs/INCELEME_30_ARALIK.md` içinde; işe başlamadan önce okunur.
