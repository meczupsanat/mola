import 'package:latlong2/latlong.dart';

import '../model/pilot_bolge.dart';
import 'ornek_mekanlar.dart';

/// Gaziantep Kültür Yolu: kaleden başlayıp çarşılar, hanlar, bedestenler,
/// Bey Mahallesi ve Şehreküstü'ye uzanan tarihî çekirdek. Belediyenin
/// Kültür Yolu çalışması bu aksı kale çevresinden Dereboyu, Uzun Çarşı,
/// Bakırcılar ve Şire Han'a kadar tanımlar. Şimdilik bu yerlerin hepsini
/// kapsayan 1,45 km'lik bir daire; sokak sokak sınır Müslüm'ün
/// düzeltmesiyle kesinleşecek.
final PilotBolge gaziantepKulturYolu = PilotBolge(
  id: 'gaziantep-kultur-yolu',
  ad: 'Kültür Yolu',
  sehir: 'Gaziantep',
  merkez: gaziantepMerkez,
  sinir: daireSiniri(const LatLng(37.0650, 37.3840), 1450),
);

/// İstanbul Tarihi Yarımada: Haliç, Sarayburnu ve Marmara kıyısı ile
/// Kara Surları arasında kalan alan. Köşeler yaklaşık; kıyıdan biraz
/// denize taşar ki kıyıdaki yerler dışarıda kalmasın.
/// Öneri; Müslüm'ün düzeltmesiyle kesinleşecek.
const PilotBolge tarihiYarimada = PilotBolge(
  id: 'istanbul-tarihi-yarimada',
  ad: 'Tarihi Yarımada',
  sehir: 'İstanbul',
  merkez: LatLng(41.0082, 28.9784),
  yakinlik: 14,
  sinir: [
    LatLng(41.0435, 28.9400), // Ayvansaray, surların Haliç ucu
    LatLng(41.0350, 28.9510), // Fener-Balat kıyısı
    LatLng(41.0250, 28.9615), // Unkapanı
    LatLng(41.0185, 28.9720), // Eminönü
    LatLng(41.0175, 28.9895), // Sarayburnu
    LatLng(41.0100, 28.9880), // Topkapı Sarayı kıyısı
    LatLng(41.0035, 28.9830), // Ahırkapı
    LatLng(40.9995, 28.9665), // Kumkapı
    LatLng(41.0025, 28.9505), // Yenikapı
    LatLng(40.9975, 28.9345), // Samatya
    LatLng(40.9925, 28.9225), // Yedikule, surların Marmara ucu
    LatLng(41.0180, 28.9205), // Topkapı kapısı
    LatLng(41.0305, 28.9345), // Edirnekapı
  ],
);

/// Uygulamanın açık olduğu bölgeler, sırasıyla.
final List<PilotBolge> pilotBolgeler = [gaziantepKulturYolu, tarihiYarimada];
