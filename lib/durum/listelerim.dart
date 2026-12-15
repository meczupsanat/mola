import 'package:material_ui/material_ui.dart';

/// Kullanıcının kişisel listeleri: Favorilerim, Radarımdakiler ve
/// Gitmek İstemiyorum. Şimdilik yalnız bellekte durur; kalıcı kayıt yol
/// haritasında.
class Listelerim extends ChangeNotifier {
  final Set<String> _favori = {};
  final Set<String> _radar = {};
  final Set<String> _istenmeyen = {};

  bool favorideMi(String id) => _favori.contains(id);
  bool radardaMi(String id) => _radar.contains(id);

  /// Haritadan tamamen kaldırılan nokta mı?
  bool istenmiyorMu(String id) => _istenmeyen.contains(id);

  Set<String> get favoriler => Set.unmodifiable(_favori);
  Set<String> get radar => Set.unmodifiable(_radar);
  Set<String> get istenmeyenler => Set.unmodifiable(_istenmeyen);

  void favoriDegistir(String id) {
    if (!_favori.remove(id)) _favori.add(id);
    notifyListeners();
  }

  void radarDegistir(String id) {
    if (!_radar.remove(id)) _radar.add(id);
    notifyListeners();
  }

  /// "Gitmek istemiyorum": nokta haritadan ve sesli tetikten çıkar.
  /// Radarda olan bir yer kaldırılınca radardan da çıkar.
  void istenmeyeneEkle(String id) {
    _istenmeyen.add(id);
    _radar.remove(id);
    notifyListeners();
  }

  void geriGetir(String id) {
    if (_istenmeyen.remove(id)) notifyListeners();
  }
}
