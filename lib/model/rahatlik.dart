import '../dil.dart';

/// Şehir rahatlık puanının ölçütleri (Müslüm, 24 Aralık 2026). Hepsi
/// OpenStreetMap'te kayıtlı noktalardan sayılır; suç verisi kullanılmaz.
/// Sokak lambası OSM'de çok az ilçede işlendiği için ölçüte alınmadı.
enum RahatlikOlcutu {
  bank('Bank', 'Benches'),
  tuvalet('Umumi tuvalet', 'Public toilets'),
  engelliTuvalet('Engelli tuvaleti', 'Accessible toilets'),
  icmeSuyu('İçme suyu noktası', 'Drinking water points'),
  cesme('Çeşme', 'Fountains'),
  park('Park', 'Parks'),
  engelliOtopark('Engelli otoparkı', 'Accessible parking');

  const RahatlikOlcutu(this._tr, this._en);
  final String _tr;
  final String _en;
  String get ad => dil(_tr, _en);
}

/// Bir ilçenin OpenStreetMap sayımları.
class IlceRahatligi {
  const IlceRahatligi({
    required this.il,
    required this.ilce,
    required this.nufus,
    required this.sayim,
  });

  final String il;
  final String ilce;

  /// OpenStreetMap'teki nüfus etiketi; yoksa puan hesaplanmaz.
  final int? nufus;
  final Map<RahatlikOlcutu, int> sayim;

  /// 10.000 kişi başına sayı.
  double? onBinde(RahatlikOlcutu o) {
    final n = nufus;
    if (n == null || n <= 0) return null;
    return (sayim[o] ?? 0) * 10000 / n;
  }
}

/// Bir şehrin şebeke suyu hakkında resmî ağızdan söylenen.
class SuBilgisi {
  const SuBilgisi({required this.tr, required this.en, required this.kaynak});
  final String tr;
  final String en;
  final String kaynak;
  String get yazi => dil(tr, en);
}

/// Her ölçütte ilçenin bütün ilçeler arasındaki yüzdelik sırası
/// (0 en az, 1 en çok), ortalamasıyla 0-100 puan. Nüfusu bilinmeyen
/// ilçe puan almaz.
Map<String, int> rahatlikPuanlari(List<IlceRahatligi> ilceler) {
  final puanli = [
    for (final i in ilceler)
      if (i.nufus != null) i,
  ];
  if (puanli.length < 2) return {};
  final toplam = <String, double>{};
  for (final o in RahatlikOlcutu.values) {
    final degerler = [for (final i in puanli) i.onBinde(o)!]..sort();
    for (final i in puanli) {
      final d = i.onBinde(o)!;
      final altinda = degerler.where((x) => x < d).length;
      final esit = degerler.where((x) => x == d).length;
      final yuzdelik = (altinda + (esit - 1) / 2) / (degerler.length - 1);
      toplam[_anahtar(i)] = (toplam[_anahtar(i)] ?? 0) + yuzdelik;
    }
  }
  return {
    for (final e in toplam.entries)
      e.key: (e.value / RahatlikOlcutu.values.length * 100).round(),
  };
}

String _anahtar(IlceRahatligi i) => '${i.il}|${i.ilce}';

/// [rahatlikPuanlari] sonucundan bir ilçenin puanı.
int? ilcePuani(Map<String, int> puanlar, IlceRahatligi i) =>
    puanlar[_anahtar(i)];
