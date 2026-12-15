import 'package:material_ui/material_ui.dart';

/// Kullanıcının Favori ve Radar listeleri. Şimdilik yalnız bellekte durur;
/// kalıcı kayıt yol haritasında.
class Listelerim extends ChangeNotifier {
  final Set<String> _favori = {};
  final Set<String> _radar = {};

  bool favorideMi(String id) => _favori.contains(id);
  bool radardaMi(String id) => _radar.contains(id);

  Set<String> get favoriler => Set.unmodifiable(_favori);
  Set<String> get radar => Set.unmodifiable(_radar);

  void favoriDegistir(String id) {
    if (!_favori.remove(id)) _favori.add(id);
    notifyListeners();
  }

  void radarDegistir(String id) {
    if (!_radar.remove(id)) _radar.add(id);
    notifyListeners();
  }
}
