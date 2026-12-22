import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/veri/eski_fotograflar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('her eski fotoğrafın yeri haritada, dosyası uygulamada', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final e in eskiFotograflar.entries) {
      expect(idler, contains(e.key), reason: e.key);
      expect(File(e.value.varlik(e.key)).existsSync(), isTrue, reason: e.key);
      expect(
        e.value.commons,
        startsWith('https://commons.wikimedia.org/wiki/File:'),
      );
      expect(['Kamu malı', 'CC0'], contains(e.value.lisans));
    }
  });
}
