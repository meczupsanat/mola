import 'package:material_ui/material_ui.dart';

import '../servis/liste_deposu.dart';

/// Kullanıcının kişisel listeleri: Favorilerim, Radarımdakiler ve
/// Gitmek İstemiyorum. Depo verilirse her değişiklik telefona yazılır ve
/// [yukle] ile geri okunur.
class Listelerim extends ChangeNotifier {
  Listelerim({this.depo});

  final ListeDeposu? depo;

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

  /// Kayıtlı listeleri depodan okur. Okuma bitmeden yapılan değişiklikler
  /// kaybolmasın diye okunanlar eldekilerle birleştirilir.
  Future<void> yukle() async {
    final d = depo;
    if (d == null) return;
    final okunan = await d.oku();
    _favori.addAll(okunan['favori'] ?? const []);
    _radar.addAll(okunan['radar'] ?? const []);
    _istenmeyen.addAll(okunan['istenmeyen'] ?? const []);
    _radar.removeAll(_istenmeyen);
    notifyListeners();
  }

  void _kaydet() {
    final d = depo;
    if (d == null) return;
    d.yaz('favori', _favori);
    d.yaz('radar', _radar);
    d.yaz('istenmeyen', _istenmeyen);
  }

  @override
  void notifyListeners() {
    _kaydet();
    super.notifyListeners();
  }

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
