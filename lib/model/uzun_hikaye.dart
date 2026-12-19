/// Bir yerin uzun hikâyesi ve dayandığı kaynaklar.
///
/// Kısa [Mekan.hikaye] yerine detay sayfasında okunur ve sesli dinletilir.
/// Efsane ve rivayetler metnin içinde "Anlatılana göre" ya da "Rivayete
/// göre" diye ayrılır; belgeli bilgiyle karışmaz.
class UzunHikaye {
  const UzunHikaye({required this.metin, required this.kaynaklar});

  final String metin;
  final List<HikayeKaynagi> kaynaklar;

  /// Kaynaklardan biri Vikipedi ise o madde. Vikipedi'nin kullanım koşulu
  /// gereği detay sayfasında adıyla ve bağlantısıyla gösterilir.
  HikayeKaynagi? get vikipedi {
    for (final k in kaynaklar) {
      if (k.vikipediMi) return k;
    }
    return null;
  }
}

class HikayeKaynagi {
  const HikayeKaynagi(this.ad, this.adres);

  final String ad;
  final String adres;

  bool get vikipediMi =>
      Uri.tryParse(adres)?.host.endsWith('wikipedia.org') ?? false;
}
