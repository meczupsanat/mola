import 'package:latlong2/latlong.dart';

/// Altın renge boyanan binaların hafızası.
///
/// Harita her durduğunda ekrandaki 40 yerin binası yeniden soruluyor, bütün
/// boya silinip baştan sürülüyordu; binaların sık olduğu Tarihi Yarımada'da
/// harita kasıyordu (31 Aralık 2026). Bulunan bina artık akılda kalır:
/// her yer bir kez sorulur, yalnız değişen binaya dokunulur.
class BinaHafizasi<T> {
  BinaHafizasi(this.kimlik);

  /// Binanın değişmeyen kimliği.
  final String Function(T) kimlik;

  final _yerler = <LatLng, ({double yakinlik, List<T> binalar})>{};
  final _bos = <LatLng, int>{};

  /// Bina çıkmayan yer (meydan, park) bu kadar denemeden sonra sorulmaz.
  /// İlk denemede bina henüz yüklenmemiş olabilir.
  static const enCokDeneme = 3;

  /// Bu yerin binası sorulsun mu? Belirgin yaklaşınca bir kez daha sorulur:
  /// uzaktan bakarken komşu bina seçilmiş olabilir.
  bool sorulsunMu(LatLng yer, double yakinlik) {
    final k = _yerler[yer];
    if (k != null) return yakinlik > k.yakinlik + 1;
    return (_bos[yer] ?? 0) < enCokDeneme;
  }

  /// Sorgunun sonucunu saklar; hangi binaların boyanacağını ve hangilerinin
  /// boyasının silineceğini söyler.
  ({List<T> boya, List<T> sil}) kaydet(
    LatLng yer,
    double yakinlik,
    List<T> binalar,
  ) {
    final eski = _yerler[yer];
    if (binalar.isEmpty) {
      if (eski != null) {
        // Yakından bulunamadıysa eldeki bina kalır, bir daha sorulmaz.
        _yerler[yer] = (yakinlik: yakinlik, binalar: eski.binalar);
      } else {
        _bos[yer] = (_bos[yer] ?? 0) + 1;
      }
      return (boya: const [], sil: const []);
    }
    final once = _boyali();
    _bos.remove(yer);
    _yerler[yer] = (yakinlik: yakinlik, binalar: binalar);
    final sonra = _boyali();
    return (
      boya: [
        for (final b in sonra.entries)
          if (!once.containsKey(b.key)) b.value,
      ],
      sil: [
        for (final b in once.entries)
          if (!sonra.containsKey(b.key)) b.value,
      ],
    );
  }

  /// Haritadan kalkan yerlerin (ör. tür seçimi değişti) boyası silinecek
  /// binaları.
  List<T> yalnizBunlarKalsin(Set<LatLng> yerler) {
    if (_yerler.keys.every(yerler.contains)) return const [];
    final once = _boyali();
    _yerler.removeWhere((yer, _) => !yerler.contains(yer));
    final sonra = _boyali();
    return [
      for (final b in once.entries)
        if (!sonra.containsKey(b.key)) b.value,
    ];
  }

  void temizle() {
    _yerler.clear();
    _bos.clear();
  }

  /// İki yer aynı binada olabilir; bina bir kez sayılır.
  Map<String, T> _boyali() => {
    for (final y in _yerler.values)
      for (final b in y.binalar) kimlik(b): b,
  };
}
