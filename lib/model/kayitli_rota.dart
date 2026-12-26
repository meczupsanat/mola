import 'dart:convert';

/// Rotalarım'daki bir rota: adı ve durakları, gidiş sırasıyla. Telefonda
/// saklanır.
class KayitliRota {
  const KayitliRota({
    required this.ad,
    required this.duraklar,
    required this.kayit,
  });

  final String ad;
  final List<String> duraklar;
  final DateTime kayit;

  String yaziya() =>
      jsonEncode({'ad': ad, 'd': duraklar, 'k': kayit.toIso8601String()});

  static KayitliRota? yazidan(String s) {
    try {
      final j = jsonDecode(s) as Map<String, dynamic>;
      final ad = (j['ad'] as String).trim();
      final d = [for (final x in j['d'] as List) x as String];
      if (ad.isEmpty || d.isEmpty) return null;
      return KayitliRota(
        ad: ad,
        duraklar: d,
        kayit: DateTime.tryParse(j['k'] as String? ?? '') ?? DateTime(2026),
      );
    } catch (_) {
      return null;
    }
  }
}
