// Gaziantep Büyükşehir Belediyesi'nin duyurduğu akülü sandalye şarj
// noktaları (Müslüm'ün derlediği liste, 23 Aralık 2026). Duyurular yeri
// tarif ediyor, koordinat vermiyor; konum, tarif edilen yerin
// OpenStreetMap'teki konumudur (tool/sarj/ara.py). Karataş Vakıfbank önü ve
// Karşıyaka İlçe Emniyet Müdürlüğü önü OpenStreetMap'te bulunamadığı için
// eklenmedi.
import 'package:latlong2/latlong.dart';

import '../model/hizmet.dart';

const _kaynak = 'Gaziantep Büyükşehir Belediyesi duyurusu';
const _yaklasik = (
  'Konum, tarif edilen yere göre yaklaşıktır; istasyonun bugün çalıştığı '
      'doğrulanmadı.',
  'The location is approximate, based on the description; it has not been '
      'confirmed that the station still works.',
);

const List<HizmetNoktasi> sarjNoktalari = [
  HizmetNoktasi(
    id: 'sarj-gaziantep-demokrasi-meydani',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0654069, 37.3773822),
    tarif: ('Demokrasi Meydanı', 'Democracy Square'),
    not: _yaklasik,
    kaynak: _kaynak,
  ),
  HizmetNoktasi(
    id: 'sarj-gaziantep-duztepe-yasam',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0472886, 37.381443),
    tarif: (
      'Düztepe Yaşam Hastanesi karşısı',
      'Opposite Düztepe Yaşam Hospital',
    ),
    not: _yaklasik,
    kaynak: _kaynak,
  ),
  HizmetNoktasi(
    id: 'sarj-gaziantep-sanko-park',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0630513, 37.3614735),
    tarif: ('SANKO Park yanı', 'Next to SANKO Park'),
    not: _yaklasik,
    kaynak: _kaynak,
  ),
  HizmetNoktasi(
    id: 'sarj-gaziantep-annac-parki',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0927355, 37.4180065),
    tarif: ('Gazikent Annaç Parkı içi', 'Inside Annaç Park, Gazikent'),
    not: _yaklasik,
    kaynak: _kaynak,
  ),
  HizmetNoktasi(
    id: 'sarj-gaziantep-buyuksehir',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0662458, 37.3735379),
    tarif: (
      'Büyükşehir Belediyesi hizmet binası içi (Değirmiçem Mah. Şehit Yusuf '
          'Erin Cad.)',
      'Inside the Metropolitan Municipality building (Değirmiçem, Şehit Yusuf '
          'Erin Cad.)',
    ),
    not: _yaklasik,
    kaynak: _kaynak,
  ),
  HizmetNoktasi(
    id: 'sarj-islahiye-devlet-hastanesi',
    tur: HizmetTuru.sarj,
    alt: 'akulu',
    ad: '',
    konum: LatLng(37.0448365, 36.6286621),
    tarif: ('İslahiye Devlet Hastanesi', 'İslahiye State Hospital'),
    not: _yaklasik,
    kaynak: 'Gaziantep Büyükşehir Belediyesi resmî paylaşımı',
  ),
];
