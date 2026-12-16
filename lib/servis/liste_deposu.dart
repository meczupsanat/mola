import 'package:shared_preferences/shared_preferences.dart';

/// Kişisel listelerin kaydedildiği yer. Uygulama kapanıp açılınca
/// Favorilerim, Radarım ve Gitmek İstemiyorum aynen geri gelir.
abstract class ListeDeposu {
  Future<Map<String, List<String>>> oku();

  /// Sıra korunur (Rotam'ın durak sırası için).
  Future<void> yaz(String liste, List<String> kimlikler);
}

/// Telefonun kendi hafızası (SharedPreferences). Hesap gerekmez, veri
/// cihazdan çıkmaz.
class CihazListeDeposu implements ListeDeposu {
  static const _onEk = 'mola.liste.';

  @override
  Future<Map<String, List<String>>> oku() async {
    final t = await SharedPreferences.getInstance();
    return {
      for (final anahtar in t.getKeys().where((k) => k.startsWith(_onEk)))
        anahtar.substring(_onEk.length): t.getStringList(anahtar) ?? const [],
    };
  }

  @override
  Future<void> yaz(String liste, List<String> kimlikler) async {
    final t = await SharedPreferences.getInstance();
    await t.setStringList('$_onEk$liste', kimlikler);
  }
}

/// Testler için bellekte duran depo.
class BellekListeDeposu implements ListeDeposu {
  final Map<String, List<String>> veri = {};

  @override
  Future<Map<String, List<String>>> oku() async => {
    for (final e in veri.entries) e.key: List.of(e.value),
  };

  @override
  Future<void> yaz(String liste, List<String> kimlikler) async {
    veri[liste] = List.of(kimlikler);
  }
}
