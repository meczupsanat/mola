import '../dil.dart';

/// Türk Gıda Kodeksi Etiketleme Yönetmeliği'nin (Ek-1) saydığı 14 alerjen
/// grubu. Kullanıcı bunlardan hassas olduklarını seçer.
enum Alerjen {
  gluten('Gluten (buğday, arpa, bulgur)', 'Gluten (wheat, barley, bulgur)'),
  sut('Süt ve süt ürünleri', 'Milk and dairy'),
  yumurta('Yumurta', 'Egg'),
  kuruyemis(
    'Kuruyemiş (Antep fıstığı, ceviz, fındık, badem)',
    'Tree nuts (pistachio, walnut, hazelnut, almond)',
  ),
  yerFistigi('Yer fıstığı', 'Peanut'),
  susam('Susam ve tahin', 'Sesame and tahini'),
  soya('Soya', 'Soy'),
  balik('Balık', 'Fish'),
  kabuklular('Kabuklu deniz ürünleri', 'Crustaceans'),
  yumusakcalar('Yumuşakçalar (midye, kalamar)', 'Molluscs (mussel, squid)'),
  kereviz('Kereviz', 'Celery'),
  hardal('Hardal', 'Mustard'),
  sulfit('Sülfit', 'Sulphites'),
  acibakla('Acı bakla (lüpen)', 'Lupin'),

  /// Alerjen değil: et ve tavuk. Vejetaryen ve vegan seçimi bunu kullanır;
  /// alerjen listesinde seçenek olarak görünmez.
  et('Et ve tavuk', 'Meat and poultry');

  /// Alerjen listesinde seçilebilir mi?
  bool get secilebilir => this != Alerjen.et;

  const Alerjen(this._etiket, this._etiketEn);
  final String _etiket;
  final String _etiketEn;

  String get etiket => dil(_etiket, _etiketEn);

  /// Cümle içinde kullanılan kısa ad.
  String get kisa => switch (this) {
    Alerjen.gluten => 'gluten',
    Alerjen.sut => ceviri.sut,
    Alerjen.yumurta => ceviri.yumurta,
    Alerjen.kuruyemis => ceviri.kuruyemis,
    Alerjen.yerFistigi => ceviri.yerFistigi,
    Alerjen.susam => ceviri.susam,
    Alerjen.soya => ceviri.soya,
    Alerjen.balik => ceviri.balik,
    Alerjen.kabuklular => ceviri.kabukluDenizUrunu,
    Alerjen.yumusakcalar => ceviri.yumusakca,
    Alerjen.kereviz => ceviri.kereviz,
    Alerjen.hardal => ceviri.hardal,
    Alerjen.sulfit => ceviri.sulfit,
    Alerjen.acibakla => ceviri.aciBakla,
    Alerjen.et => ceviri.et,
  };

  static Alerjen? adla(String ad) {
    for (final a in values) {
      if (a.name == ad) return a;
    }
    return null;
  }
}

/// Beslenme tercihi.
enum Beslenme {
  vejetaryen('Vejetaryen', 'Vegetarian'),
  vegan('Vegan', 'Vegan');

  const Beslenme(this._etiket, this._etiketEn);
  final String _etiket;
  final String _etiketEn;
  String get etiket => dil(_etiket, _etiketEn);

  /// Bu tercihte kaçınılan içerikler.
  Set<Alerjen> get kacinilan => switch (this) {
    Beslenme.vejetaryen => const {
      Alerjen.et,
      Alerjen.balik,
      Alerjen.kabuklular,
      Alerjen.yumusakcalar,
    },
    Beslenme.vegan => const {
      Alerjen.et,
      Alerjen.balik,
      Alerjen.kabuklular,
      Alerjen.yumusakcalar,
      Alerjen.sut,
      Alerjen.yumurta,
    },
  };

  static Beslenme? adla(String ad) {
    for (final b in values) {
      if (b.name == ad) return b;
    }
    return null;
  }
}

/// Bir yerin bilinen yemeklerinden biri ve genel tarifinde bulunan
/// alerjenler. Bu bir tahmindir: tarif mekâna göre değişir.
class Yemek {
  const Yemek({
    required this.id,
    required this.ad,
    required this.adEn,
    this.genelde = const {},
    this.olabilir = const {},
  });

  final String id;
  final String ad;
  final String adEn;

  /// Bilinen genel tarifte bulunan alerjenler.
  final Set<Alerjen> genelde;

  /// Bazı tariflerde ya da yanında gelenlerde (lavaş, yoğurt) bulunanlar.
  final Set<Alerjen> olabilir;

  String get adi => dil(ad, adEn);
}
