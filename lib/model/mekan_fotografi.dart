/// Bir yerin Wikimedia Commons'taki açık lisanslı fotoğrafı.
///
/// Fotoğraflar yalnızca tarihî ve kültürel yerler için kullanılır;
/// işletmelerin fotoğrafı izinleri olmadan konmaz. Her fotoğraf yazarı
/// ve lisansıyla birlikte gösterilir.
class MekanFotografi {
  const MekanFotografi({
    required this.adres,
    required this.dosya,
    required this.yazar,
    required this.lisans,
  });

  /// Fotoğrafın küçültülmüş hâlinin indirileceği adres.
  final String adres;

  /// Commons'taki dosya adı, "File:" öneki olmadan.
  final String dosya;

  /// Fotoğrafı çekenin Commons'ta yazan adı.
  final String yazar;

  /// Kısa lisans adı (ör. "CC BY-SA 4.0").
  final String lisans;

  /// Fotoğrafın altında görünen kaynak satırı.
  String get kunye => '$yazar · $lisans · Wikimedia Commons';

  Map<String, String> toJson() => {
    'adres': adres,
    'dosya': dosya,
    'yazar': yazar,
    'lisans': lisans,
  };

  static MekanFotografi? fromJson(Object? j) {
    if (j is! Map) return null;
    final adres = j['adres'], dosya = j['dosya'];
    final yazar = j['yazar'], lisans = j['lisans'];
    if (adres is! String || dosya is! String) return null;
    if (yazar is! String || lisans is! String) return null;
    return MekanFotografi(
      adres: adres,
      dosya: dosya,
      yazar: yazar,
      lisans: lisans,
    );
  }
}
