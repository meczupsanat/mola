import '../dil.dart';

/// Haritanın görüntüsünün nereden geldiği.
///
/// Mapbox anahtarı derlemede verilir (GitHub'daki MAPBOX_TOKEN gizli
/// değeri); koda yazılmaz. Anahtar yoksa OpenStreetMap'in açık renkli
/// haritası yedek olarak kullanılır ve koyulaştırılır. (CARTO artık anahtar
/// istiyor.)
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
      : dil('© OpenStreetMap katkıcıları', '© OpenStreetMap contributors');
  final List<String> altAlanlar;
  final bool mapboxMu;

  static const _anahtar = String.fromEnvironment('MAPBOX_TOKEN');

  /// Derlemede verilen Mapbox anahtarı; yoksa boş.
  static String get anahtar => _anahtar;

  /// Mapbox Studio'da hazırlanacak zümrüt tema gelene kadar koyu tema.
  static const _stil = String.fromEnvironment(
    'MAPBOX_STYLE',
    defaultValue: 'mapbox/dark-v11',
  );

  static HaritaKaynagi sec({String anahtar = _anahtar, String stil = _stil}) {
    if (anahtar.isEmpty) {
      return const HaritaKaynagi(
        adres: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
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
