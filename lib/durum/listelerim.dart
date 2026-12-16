import 'package:material_ui/material_ui.dart';

import '../servis/liste_deposu.dart';

/// Kullanıcının kişisel listeleri: Favorilerim, Radarımdakiler,
/// Gitmek İstemiyorum ve Rotam (sıralı duraklar). Depo verilirse her değişiklik telefona yazılır ve
/// [yukle] ile geri okunur.
class Listelerim extends ChangeNotifier {
  Listelerim({this.depo});

  final ListeDeposu? depo;

  final Set<String> _favori = {};
  final Set<String> _radar = {};
  final Set<String> _istenmeyen = {};

  /// Önceden hazırlanan rotanın durakları, gidiş sırasıyla.
  final List<String> _rota = [];

  bool rotadaMi(String id) => _rota.contains(id);
  List<String> get rotam => List.unmodifiable(_rota);

  /// Rotada yoksa sona ekler, varsa çıkarır.
  void rotaDegistir(String id) {
    if (!_rota.remove(id)) _rota.add(id);
    notifyListeners();
  }

  /// Durakların yeni sırası (sürükleyerek ya da "en kısa sıra" ile).
  void rotaSirasi(List<String> sira) {
    _rota
      ..clear()
      ..addAll(sira);
    notifyListeners();
  }

  void rotayiTemizle() {
    _rota.clear();
    notifyListeners();
  }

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
    for (final id in okunan['rota'] ?? const <String>[]) {
      if (!_rota.contains(id) && !_istenmeyen.contains(id)) _rota.add(id);
    }
    notifyListeners();
  }

  void _kaydet() {
    final d = depo;
    if (d == null) return;
    List<String> sirali(Set<String> s) => s.toList()..sort();
    d.yaz('favori', sirali(_favori));
    d.yaz('radar', sirali(_radar));
    d.yaz('istenmeyen', sirali(_istenmeyen));
    d.yaz('rota', List.of(_rota));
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
    _rota.remove(id);
    notifyListeners();
  }

  void geriGetir(String id) {
    if (_istenmeyen.remove(id)) notifyListeners();
  }
}
