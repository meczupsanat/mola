import 'package:latlong2/latlong.dart';

import '../model/kultur_puani.dart';
import '../model/mekan.dart';

/// Gaziantep Kalesi; harita açılışta ve konum alınamazsa buraya bakar.
const LatLng gaziantepMerkez = LatLng(37.0664024, 37.383503);

/// İskelet için birkaç örnek nokta. Koordinatlar Kültür Envanteri'nden
/// (kulturenvanteri.com) ve latlong.net'ten alındı. Gerçek pilot verisi
/// (50 tarihî nokta + 40 mola noktası) Kültür Kriteri'nden geçirilerek
/// ayrı bir veri dosyasına girecek; bkz. docs/YOL_HARITASI.md.
final List<Mekan> ornekMekanlar = [
  Mekan(
    id: 'gaziantep-kalesi',
    ad: 'Gaziantep Kalesi',
    tur: MekanTuru.tarihiAlan,
    konum: gaziantepMerkez,
    ozet:
        'Şehrin ortasındaki höyüğün üstünde yükselen, yüzyıllar boyunca '
        'onarılıp genişletilmiş kale.',
    hikaye:
        'Kale, şehrin en eski yerleşim alanı olan höyüğün üzerinde durur. '
        'Bugünkü yapı birçok dönemin onarım ve eklerini taşır. 6 Şubat 2023 '
        'depreminde surlarının bir kısmı zarar gördü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Depremden sonra ziyaret koşulları değişmiş olabilir; gitmeden önce açık olup olmadığına bak.',
    kapali: true,
    kapaliNedeni: '2023 depremlerinde hasar gördü; Anadolu Ajansı\'na göre restorasyonu Aralık 2025\'te bitti ve kısa sürede açılacaktı. 23 Aralık 2026\'da Google Haritalar\'da hâlâ geçici kapalı görünüyor; açıldıysa bize yaz.',
  ),
  Mekan(
    id: 'zeugma-mozaik-muzesi',
    ad: 'Zeugma Mozaik Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.075558, 37.385555),
    ozet: 'Antik Zeugma kentinden çıkarılan mozaiklerin sergilendiği müze.',
    hikaye:
        'Fırat kıyısındaki antik Zeugma kentinin villalarını süsleyen '
        'mozaikler, kurtarma kazılarından sonra bu müzede bir araya getirildi.',
    kaynak: 'latlong.net (koordinat)',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 2,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'zincirli-bedesten',
    ad: 'Zincirli Bedesten',
    tur: MekanTuru.carsiPazar,
    konum: LatLng(37.0629807, 37.3854027),
    ozet:
        '18. yüzyılın başında yaptırılan, uzun yıllar kasapların '
        'çalıştığı kapalı çarşı.',
    hikaye:
        'Bedesteni 18. yüzyılın ilk çeyreğinde Darendeli Hüseyin Paşa '
        'yaptırdı. Uzun yıllar kasaplar burada çalıştığı için Et Hali diye de '
        'anıldı. Bir dönem üstüne kat eklenip adliye olarak kullanıldı; o kat '
        '1957 yangınında yandı.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'emine-gogus-mutfak-muzesi',
    ad: 'Emine Göğüş Mutfak Müzesi',
    tur: MekanTuru.muze,
    konum: LatLng(37.064485, 37.382469),
    ozet:
        'Kalenin güneyindeki 1904 tarihli konakta, Antep mutfağının '
        'tarihini anlatan müze.',
    hikaye:
        'Müze, 1904 yapımı Göğüş Konağı\'nda yer alır. Konak, Büyükşehir '
        'Belediyesi\'nin restorasyonundan sonra 2008\'de mutfak müzesi olarak '
        'açıldı ve Türkiye\'de kurulan ilk mutfak müzesi olarak anılır.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com)',
    puan: KulturPuani(
      derinlik: 2,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
  ),
  Mekan(
    id: 'kurtulus-camii',
    ad: 'Kurtuluş Camii',
    tur: MekanTuru.tarihiAlan,
    konum: LatLng(37.0602722, 37.3757133),
    ozet:
        '19. yüzyılda Meryem Ana Kilisesi olarak yapılan, sonra cezaevi ve '
        'cami olarak kullanılan yapı.',
    hikaye:
        'Ermeniler bu yapıyı 1892\'de Surp Asdvadzadzin, yani Meryem Ana '
        'Kilisesi olarak yaptırdı; mimarı Beylerbeyi ve Çırağan saraylarında '
        'da çalışan Sarkis Balyan\'dır. 1915\'ten sonra boş kaldı, 1930-1980 '
        'arasında yaklaşık elli yıl cezaevi olarak kullanıldı, 1980\'lerde '
        'Kurtuluş Camii adıyla ibadete açıldı. 6 Şubat 2023 depreminde kubbesi '
        'çöktü.',
    kaynak: 'Kültür Envanteri (kulturenvanteri.com); GZT',
    puan: KulturPuani(
      derinlik: 3,
      resmiTaninirlik: 1,
      yerelKimlik: 2,
      hikayeGucu: 2,
      ozgunluk: 1,
    ),
    not: 'Depremde ağır hasar gördü; gitmeden önce ziyarete açık olup olmadığına bak.',
  ),
];
