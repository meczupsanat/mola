import '../dil.dart';
import 'mekan.dart';

/// Yılın MOLA'sı (25 Aralık 2026): kişisel yıl özeti. Kimseyle kıyaslanmaz.
class YilOzeti {
  const YilOzeti({
    required this.yil,
    required this.metre,
    required this.yerler,
    this.enSevilenSemt,
    this.enSevilenTur,
    this.ilkYer,
  });

  final int yil;
  final double metre;

  /// Bu yıl uğranan yerler, ilk uğranan başta.
  final List<Mekan> yerler;
  final String? enSevilenSemt;
  final MekanTuru? enSevilenTur;
  final Mekan? ilkYer;

  bool get bos => yerler.isEmpty && metre < 100;

  String get kilometre => (metre / 1000).toStringAsFixed(metre < 10000 ? 1 : 0);

  String paylasimMetni() => [
    ceviri.yilinMolaSi0(yil),
    ceviri.m0KmYurudum(kilometre),
    ceviri.m0YerKesfettim(yerler.length),
    if (enSevilenSemt case final s?) ceviri.enCokDolastigimSemt0(s),
    if (ilkYer case final m?) ceviri.ilkDuragim0(m.ad),
  ].join('\n');
}

YilOzeti yilOzeti({
  required int yil,
  required double metre,
  required Iterable<String> ugrananlar,
  required DateTime? Function(String id) ugramaZamani,
  required Mekan? Function(String id) mekanBul,
  required (String?, String?)? Function(String id) semt,
}) {
  final buYil = <(Mekan, DateTime)>[];
  for (final id in ugrananlar) {
    final z = ugramaZamani(id);
    final m = mekanBul(id);
    if (z == null || m == null || z.year != yil) continue;
    buYil.add((m, z));
  }
  buYil.sort((a, b) => a.$2.compareTo(b.$2));
  final semtSay = <String, int>{};
  final turSay = <MekanTuru, int>{};
  for (final (m, _) in buYil) {
    final s = semt(m.id);
    final ad = s?.$1 ?? s?.$2;
    if (ad != null) semtSay[ad] = (semtSay[ad] ?? 0) + 1;
    turSay[m.tur] = (turSay[m.tur] ?? 0) + 1;
  }
  K? enCok<K>(Map<K, int> s) => s.isEmpty
      ? null
      : (s.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
            .first
            .key;
  return YilOzeti(
    yil: yil,
    metre: metre,
    yerler: [for (final (m, _) in buYil) m],
    enSevilenSemt: enCok(semtSay),
    enSevilenTur: enCok(turSay),
    ilkYer: buYil.isEmpty ? null : buYil.first.$1,
  );
}
