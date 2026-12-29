import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/arapca.dart';

/// Uygulamadaki her dil('…', '…') çağrısının Arapçası olmalı; yoksa ekranda
/// İngilizcesi görünür. Yeni bir yazı Arapçasız eklenirse bu test düşer.
/// Arapça seçiliyken ayrı dal kuran çağrılar (arapcaMi, Dil.ar) ve yalnız
/// yönetici hesabında görünen onay ekranı sayılmaz.
void main() {
  test('her dil() yazısının Arapçası var', () {
    final cagri = RegExp(r"\bdil\(\s*((?:'(?:[^'\\]|\\.)*'\s*)+),");
    final parca = RegExp(r"'((?:[^'\\]|\\.)*)'");
    final degisken = RegExp(r'\$\{[^}]*\}|\$[a-zA-Z_][a-zA-Z0-9_]*');
    final eksik = <String>[];
    final dosyalar = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'))
        .where((f) => !f.path.contains('/veri/'))
        .where((f) => !f.path.endsWith('onay_ekrani.dart'));
    for (final f in dosyalar) {
      final s = f.readAsStringSync();
      for (final m in cagri.allMatches(s)) {
        final once = s.substring((m.start - 1500).clamp(0, m.start), m.start);
        final satirlar = once.split('\n');
        final yakin = satirlar
            .sublist((satirlar.length - 24).clamp(0, satirlar.length))
            .join('\n');
        if (yakin.contains('arapcaMi') || yakin.contains('Dil.ar')) continue;
        final metin = parca
            .allMatches(m.group(1)!)
            .map((p) => p.group(1)!)
            .join()
            .replaceAll(r"\'", "'")
            .replaceAll(r'\n', '\n');
        if (arapcaMetinler.containsKey(metin)) continue;
        // Değişkenli yazı, şablonla eşleşen örnek bir değerle denenir.
        final ornek = metin.replaceAll(degisken, '7');
        if (arapcaSablondan(ornek) != null) continue;
        final satir = '\n'.allMatches(s.substring(0, m.start)).length + 1;
        eksik.add('${f.path}:$satir  $metin');
      }
    }
    expect(eksik, isEmpty, reason: eksik.join('\n'));
  });
}
