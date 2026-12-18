# MOLA Kültür Kriteri (özet)

Tam belge ayrı tutuluyor. Kriter 12 Aralık 2026'da kesinleşti. Bu dosya, kodda kullanılan kuralların özeti.

**[Karar]** proje sahibinin kararı. **[Öneri]** henüz onaylanmamış öneri.

## İlkeler

- [Karar] Harita tamamen kültür odaklı; sıradan espresso, pizza ve zincir tarzı işletmeler girmez.
- [Karar] Kültürel değeri olmayan yer MOLA'ya hiç girmez.
- [Karar] Puan 10 üzerinden; kültürel değer ile bilginin güvenilirliği ayrı puanlanır.
- [Karar] Ücretli üyelik ya da reklam kültürel puanı satın aldıramaz.
- [Karar] Google vb. olumlu algı yalnız eşiği geçen aynı türden yerleri kendi aralarında sıralamak için kullanılır.

## Kapsam (pilot)

- [Karar] Tarihî alanlar, müzeler ve kriterden geçen 40 yeme-içme mola noktası.

## Kültürel değer puanı (0–10) [Karar]

| Alt ölçüt | Puan |
|---|---|
| Tarihî derinlik (yeme-içmede: gelenek ve tarif sürekliliği) | 0–3 |
| Resmî tanınırlık | 0–2 |
| Yerel kimliği temsil | 0–2 |
| Hikâye gücü | 0–2 |
| Özgünlük | 0–1 |

Kodda: `lib/model/kultur_puani.dart`.

## Tarihî ve kültürel alanlar her zaman girer [Karar, 16 Aralık 2026]

Verisi hazırlanan şehirdeki her tarihî ve kültürel alan haritaya doğrudan girer. Önceden çizilmiş bir alan yoktur: harita her zaman kullanıcının bulunduğu yerin çevresini, seçtiği mesafe kadar gösterir; orada yer yoksa hiçbir şey göstermez (Müslüm, 16 Aralık 2026).
Kapsam bilerek geniş tutulur ve bir liste ile daraltılmaz (Müslüm: "Tarihi ve
kültürel alanlar deyince kapsam daha geniş olmaz mı?").

Puan bu yerler için de hesaplanır, ama yalnız sıralama ve hangi hikâyenin önce
yazılacağı için kullanılır.

Kapalı yerler de haritada kalır. Kullanıcı yere dokununca kapalı olduğunu ve
biliniyorsa nedenini görür (kodda `Mekan.kapali` ve `Mekan.kapaliNedeni`).

Aşağıdaki eşik yalnız işletmeler (mola noktaları, lezzet durakları) için
geçerlidir.

## Eşik

- [Karar] 8–10: girer.
- [Karar] 6–7: elle bakılır, benzerleriyle kıyaslanır, uygunsa girer.
- [Öneri] 0–5: girmez.

## Öneri olarak kalanlar

Güvenilirlik puanı (0–5) ve 3 eşiği; zincir tarzı yerlerin yerel kimlik ve özgünlükten 0 alması; her puana kaynak ve gerekçe yazma; haftalık yeniden puanlama; ikincil sıralama ölçüleri.

## Yer türleri (18 Aralık 2026)

Tarihî alan, müze ve mola noktasına ek olarak: park ve doğa, seyir noktası,
sanat ve sahne, çarşı ve pazar, zanaat atölyesi. Her türün haritada kendi
simgesi, rengi ve filtresi var.

Çarşı, pazar ve atölyelerden işletme olanlar bu eşikten geçer.

## Zanaat atölyeleri

- [Karar] Bakırcılar Çarşısı gibi büyük çarşılar tek pin olur; içindeki
  dükkânlar tek tek eklenmez. Bu merkezlerin dışında şehre değer katan
  atölyeler ayrı pin olur.
- [Öneri] Aranacak üç şey: usta işini orada yapıyor ve üretim görülüyor;
  zanaat geleneksel; ziyaretçi bir şey almadan izleyebiliyor. Güvenilir bir
  kaynakta (belediye, Kültür Bakanlığı, UNESCO yaşayan miras listeleri) adı
  geçmeli.
- [Konuşulacak] Müslüm'ün önerisi: en az 50 yıllık olmak ve başka
  platformlarda 5 üzerinden 4.5'in üstünde puan almak. Kuruluş yılı resmî
  kaynaktan doğrulanır; puan otomatik çekilmez, elle bakılır ve uygulamada
  yalnız "eşiği geçti" bilgisi ile kontrol tarihi tutulur.
