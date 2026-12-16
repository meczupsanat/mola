import '../dil.dart';

/// Haritanın görüntüsünün nereden geldiği.
///
/// Mapbox anahtarı derlemede verilir (GitHub'daki MAPBOX_TOKEN gizli
/// değeri); koda yazılmaz. Anahtar yoksa ücretsiz CARTO koyu haritası
/// yedek olarak kullanılır.
class HaritaKaynagi {
  const HaritaKaynagi({
    required this.adres,
    this.altAlanlar = const [],
    required this.mapboxMu,
  });

  final String adres;

  /// Atıf yazısı; dil değişince kendiliğinden değişir.
  String get atif => mapboxMu
      ? dil(
          '© Mapbox © OpenStreetMap katkıcıları',
          '© Mapbox © OpenStreetMap contributors',
        )
      : dil(
          '© OpenStreetMap katkıcıları © CARTO',
          '© OpenStreetMap contributors © CARTO',
        );
  final List<String> altAlanlar;
  final bool mapboxMu;

  static const _anahtar = String.fromEnvironment('MAPBOX_TOKEN');

  /// Mapbox Studio'da hazırlanacak zümrüt tema gelene kadar koyu tema.
  static const _stil = String.fromEnvironment(
    'MAPBOX_STYLE',
    defaultValue: 'mapbox/dark-v11',
  );

  static HaritaKaynagi sec({String anahtar = _anahtar, String stil = _stil}) {
    if (anahtar.isEmpty) {
      return HaritaKaynagi(
        adres: 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
        altAlanlar: ['a', 'b', 'c', 'd'],
        mapboxMu: false,
      );
    }
    return HaritaKaynagi(
      adres:
          'https://api.mapbox.com/styles/v1/$stil/tiles/256/{z}/{x}/{y}@2x'
          '?access_token=$anahtar',
      mapboxMu: true,
    );
  }
}
