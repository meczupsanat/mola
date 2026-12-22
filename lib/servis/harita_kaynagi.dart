import '../dil.dart';

/// Haritanın görüntüsünün nereden geldiği.
///
/// Mapbox anahtarı derlemede verilir (GitHub'daki MAPBOX_TOKEN gizli
/// değeri); koda yazılmaz. Anahtar yoksa harita zemini çizilmez, yalnız
/// MOLA yerleri ve rota görünür. OpenStreetMap'in kendi karo sunucusu
/// uygulamaların böyle kullanmasına izin vermiyor, CARTO da artık anahtar
/// istiyor; bu yüzden yedek zemin yok (19 Aralık 2026). APK zaten anahtarsız
/// derlenmez.
class HaritaKaynagi {
  const HaritaKaynagi({
    required this.adres,
    this.altAlanlar = const [],
    required this.mapboxMu,
  });

  final String adres;

  /// Zemin çizilecek mi: yalnız Mapbox anahtarı varken.
  bool get varMi => adres.isNotEmpty;

  /// Atıf yazısı; dil değişince kendiliğinden değişir. Yer verisinin bir
  /// kısmı da OpenStreetMap'ten geldiği için zemin yokken de yazılır.
  String get atif => mapboxMu
      ? dil(
          '© Mapbox © OpenStreetMap katkıcıları',
          '© Mapbox © OpenStreetMap contributors',
        )
      : dil(
          'Harita anahtarı yok · © OpenStreetMap katkıcıları',
          'No map key · © OpenStreetMap contributors',
        );
  final List<String> altAlanlar;
  final bool mapboxMu;

  static const _anahtar = String.fromEnvironment('MAPBOX_TOKEN');

  /// Derlemede verilen Mapbox anahtarı; yoksa boş.
  static String get anahtar => _anahtar;

  /// Telefon dışındaki düz haritada (web) kullanılan hazır stil. Mapbox
  /// Studio'da MOLA'nın kendi stili hazırlanana kadar mavi gece stili;
  /// uygulamanın gece mavisine yakın.
  static const _stil = String.fromEnvironment(
    'MAPBOX_STYLE',
    defaultValue: 'mapbox/navigation-night-v1',
  );

  static HaritaKaynagi sec({String anahtar = _anahtar, String stil = _stil}) {
    if (anahtar.isEmpty) {
      return const HaritaKaynagi(adres: '', mapboxMu: false);
    }
    return HaritaKaynagi(
      adres:
          'https://api.mapbox.com/styles/v1/$stil/tiles/256/{z}/{x}/{y}@2x'
          '?access_token=$anahtar',
      mapboxMu: true,
    );
  }
}
