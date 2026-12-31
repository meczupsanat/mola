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
- [Karar, 31 Aralık 2026] Yeme içmede 50 yıl kesin sınır değil. Müslüm'ün sözü: "Ortaya bir değer koyuyorsa 50 yılı esnetebiliriz bence." Unutulan bir tarifi yaşatan, yöresini temsil eden ya da üretimini gösteren yer girebilir. Sayı abartılmaz: "Çok da abartıp 50 tane Karadeniz pidecisi, 30 tane Urfa lahmacuncusu falan koyma." Her türden en sağlam bir iki yer.
- [Karar, 30 Aralık 2026] Köklü olup sonradan zincirleşen yerel markaların (ör. Mersin'de Memoş Tantuni) şubeleri alınmaz; yalnızca kurucu / ilk merkez yeri Kültür Kriteri ve proje sahibi onayıyla alınabilir.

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
- [Karar, 20 Aralık 2026] Bir atölye beş ölçünün beşini de sağlarsa girer:
  1. Usta işini orada yapıyor, üretim gözle görülüyor.
  2. Zanaat geleneksel (bakırcılık, sedefkârlık, kutnu dokuma gibi).
  3. Ziyaretçi bir şey almadan izleyebiliyor.
  4. Geçmişi en az 50 yıl: dükkânın kendisi ya da ustadan çırağa geçen
     aile geleneği. Kuruluş yılı güvenilir kaynaktan doğrulanır.
  5. Başka platformlarda 5 üzerinden 4.5'in üstünde puan. Puan otomatik
     çekilmez, elle bakılır; uygulamada yalnız "eşiği geçti" bilgisi ve
     kontrol tarihi tutulur.
- [Karar, 21 Aralık 2026] Bakanlık onaylı ustalar (Kültür ve Turizm
  Bakanlığı "Yaşayan İnsan Hazineleri" ve benzeri) için ölçüler esnetilir:
  50 yıl şartı aranmaz. Müslüm'ün sözü: "Adam bakanlık onaylı ama böyle
  durumlarda kriterleri esnet."
- [Karar, 21 Aralık 2026] Puan ölçüsü (5.) şimdilik aranmaz, sonra kontrol
  edilir.
- [Karar] Atölyenin adı güvenilir bir kaynakta geçmeli: belediye, Kültür
  Bakanlığı, UNESCO yaşayan miras listeleri ya da bunlara denk bir kaynak.
- [Karar] Aday listesi Müslüm'e gösterilir; haritaya onun onayıyla girer.
- [Karar, 21 Aralık 2026] Zanaat atölyelerinde ölçüler genel olarak
  esnetilebilir. Müslüm'ün sözü: "Bu konuda kriterlerimizi biraz esnetmenin
  zararı yok bence." Konum yine güvenilir bir kaynaktan gelmeli; konumu
  belli olmayan atölyeye pin konmaz.
- [Karar, 21 Aralık 2026] Haritaya giren ilk iki merkez: Caferağa Medresesi
  ve İstanbul El Sanatları Çarşısı (OpenStreetMap zanaat kayıtlarından).

## OpenStreetMap'ten toplu çekim (18 Aralık 2026)

Veri © OpenStreetMap katkıcıları, ODbL lisansı. Uygulamada bu kaynak yazılır.

- [Karar] Çekilir: tarihî yerler (kale, sur, kapı, su kemeri, ören yeri, anıt,
  türbe, çeşme, han, hamam, köşk, tescilli yapılar); tarihî ibadet yerleri
  (tescilli, 1923'ten eski ya da ansiklopedide maddesi olan); müze ve galeri;
  adı olan park, koru, tabiat parkı ve seyir noktaları; tarihî çarşılar.
- [Karar] Sahneler: yalnız gösteri olmadan da görülmeye değer olanlar.
  Tarihî ya da mimarisiyle öne çıkan sahneler, devlet ve şehir tiyatrolarının,
  operanın ve senfoninin ana salonları ile kültür merkezleri girer. AVM ve otel
  içindeki salonlar, sinemalar ve küçük özel sahneler girmez.
- [Karar] Çekilmez: adı olmayanlar, plaket ve küçük hatıra taşları, sınır
  taşları, bizde zaten olan yerlerin tekrarı.
- [Karar] Puan veriden hesaplanır (yaş, tescil, ansiklopedi maddesi, türün
  özgünlüğü). 7 ve üstü haritaya girer; 5–6 elle bakılacak listeye düşer;
  4 ve altı girmez. Kapalı yerler kapalı olduğu yazılarak girer.
- [Öneri] Yeme içme: yalnız açık işareti olanlar çekilir (kuruluşu 50 yıldan
  eski, tescilli binada ya da ansiklopedide maddesi var). Doğrudan haritaya
  girmez; aday listesine düşer, Kültür Kriteri ile elle bakılır.

## Belediye ve bakanlık tesisleri (21 Aralık 2026)

- [Karar] Belediye sosyal tesisleri ve Beltur işletmeleri puan eşiği aranmadan haritaya girer. Kent lokantaları ve benzerleri girmez (Müslüm, 27 Aralık 2026: "böylece oraya giden düşük imkanlı insanların hakkını girmeyelim"). Çay bahçeleri ve kahveler 24 Aralık 2026'dan beri yalnız kriterden geçerse girer ("kültür kriterlerine uymuyorsa kullanma").
- [Karar, 27 Aralık 2026] Esnaf lokantaları da diğer işletmeler gibi kriterden geçmek zorunda; toplu eklenmez. Müslüm'ün sözleriyle: "Belediyenin sosyal tesisleri çok güzel yerler. Örn: İBB Florya Sosyal Tesisi ... aynı zamanda yeşil alan burası. Bazıları tarihi yapıların restorasyonu ile yapılmış yerler. Ayrıca bunlar uygun fiyatlı ve doğru şekilde denetlenen yerler o yüzden kaşifler için bence çok değerli lokasyonlar."
- [Karar] Gerekçe: Kullanıcı keşif sırasında dinlenmek istediğinde ya da MOLA mola önerdiğinde yakında her zaman bir yeme-içme yeri olmayabilir; belediye ve bakanlık yerleri çoğu zaman bu boşluğu doldurur (Müslüm, 21 Aralık 2026).
- [Karar] Uygulamada bu yerler `kamuTesisi: true` ile işaretlenir; puanları yine hesaplanır ama eşik testi onları atlar.
- [Karar] Adı OpenStreetMap'te yalnız "Beltur" ya da "Çay bahçesi" diye kayıtlı yerler de girer; aynı tesisin 150 metre içindeki ikinci kaydı alınmaz.
- [Karar] Kent lokantaları girmez: dar gelirliler için kurulmuş, kuyruğu uzun yerler; kaşifleri oraya yönlendirmek ihtiyacı olanların yerini alır (Müslüm onayladı: "Çıkar", 21 Aralık 2026).
- [Karar] Zincir kafeler (Kahve Dünyası, Caffè Nero, Espressolab gibi) bu kurala girmez.

## Yaş sınırı ve dünya mutfakları (31 Aralık 2026)

- [Karar] 50 yıl kesin sınır değil: "Ortaya bir değer koyuyorsa 50 yılı esnetebiliriz" (Müslüm). Unutulan bir tarifi yaşatan, yöresini temsil eden ya da üretimini gösteren yer girebilir.
- [Karar] İstanbul'da dünya ve azınlık mutfakları da şehrin kültürüdür: "İstanbul'un kendi kültürü bu kozmopolit yapısından geliyor zaten" (Müslüm). Köklerinin İstanbul'da olmaması dışarıda bırakma nedeni değildir.
- [Karar] Abartılmaz: her mutfaktan ve her türden bir iki yer. Zincir şubesi girmez, yalnız ilk dükkân girer.
