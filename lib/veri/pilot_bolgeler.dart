import 'package:latlong2/latlong.dart';

import '../model/pilot_bolge.dart';
import 'ornek_mekanlar.dart';

/// Gaziantep Kültür Yolu: kaleden başlayıp çarşılar, hanlar, bedestenler,
/// Bey Mahallesi, Şehreküstü ve Zeugma'ya uzanan tarihî çekirdek
/// (Bey, Tepebaşı, Şekeroğlu, Karagöz, Seferpaşa, Suyabatmaz, Kozluca,
/// Eyüpoğlu, Türktepe ve Hacıbaba mahalleleri). Sınır, haritadaki bütün
/// Kültür Yolu yerlerini 150 m payla saran taslak bir çizgi (16 Aralık 2026);
/// resmî mahalle sınırları ve Müslüm'ün düzeltmesiyle kesinleşecek.
final PilotBolge gaziantepKulturYolu = PilotBolge(
  id: 'gaziantep-kultur-yolu',
  ad: 'Kültür Yolu',
  sehir: 'Gaziantep',
  merkez: gaziantepMerkez,
  sinir: const [
    LatLng(37.05447, 37.39105),
    LatLng(37.05748, 37.37596),
    LatLng(37.05879, 37.37305),
    LatLng(37.06058, 37.36995),
    LatLng(37.06175, 37.36911),
    LatLng(37.07806, 37.38397),
    LatLng(37.07874, 37.38544),
    LatLng(37.07806, 37.38690),
    LatLng(37.06394, 37.39304),
    LatLng(37.05671, 37.39439),
    LatLng(37.05547, 37.39424),
    LatLng(37.05452, 37.39149),
  ],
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
