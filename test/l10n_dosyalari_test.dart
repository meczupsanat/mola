import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Üç dil dosyası (lib/l10n/metin_*.arb) aynı anahtarları ve aynı yer
/// tutucuları taşır; Arapça yazı İngilizcesinin kopyası olarak kalmaz.
void main() {
  Map<String, dynamic> oku(String d) =>
      jsonDecode(File('lib/l10n/metin_$d.arb').readAsStringSync())
          as Map<String, dynamic>;
  final tr = oku('tr'), en = oku('en'), ar = oku('ar');
  Iterable<String> anahtarlar(Map<String, dynamic> m) =>
      m.keys.where((k) => !k.startsWith('@'));
  Set<String> tutucular(String s) =>
      RegExp(r'\{p\d+\}').allMatches(s).map((m) => m.group(0)!).toSet();

  test('üç dosyada aynı anahtarlar', () {
    expect(anahtarlar(en).toSet(), anahtarlar(tr).toSet());
    expect(anahtarlar(ar).toSet(), anahtarlar(tr).toSet());
  });

  test('yer tutucular her dilde aynı', () {
    for (final k in anahtarlar(tr)) {
      final t = tutucular(tr[k] as String);
      expect(tutucular(en[k] as String), t, reason: k);
      expect(tutucular(ar[k] as String), t, reason: k);
    }
  });

  test('Arapça yazı İngilizcenin kopyası değil', () {
    // Özel adlar ve sayılar her dilde aynı kalabilir.
    final latin = RegExp('[A-Za-z]{3,}');
    const izinli = {'MOLA', 'OpenStreetMap', 'KADES', 'Müzekart'};
    final kopya = [
      for (final k in anahtarlar(tr))
        if (ar[k] == en[k] &&
            latin
                .allMatches(ar[k] as String)
                .any((m) => !izinli.contains(m.group(0))))
          '$k: ${ar[k]}',
    ];
    expect(kopya, isEmpty, reason: kopya.join('\n'));
  });
}
