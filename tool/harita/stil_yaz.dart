// MOLA harita stilini önizleme için JSON dosyalarına yazar:
// dart run tool/harita/stil_yaz.dart build/harita
import 'dart:io';

import 'package:mola/harita/mola_stili.dart';

void main(List<String> argumanlar) {
  final klasor = Directory(argumanlar.isEmpty ? 'build/harita' : argumanlar[0])
    ..createSync(recursive: true);
  for (final isik in MolaIsik.values) {
    File('${klasor.path}/mola_${isik.name}.json')
        .writeAsStringSync(molaStiliJson(isik));
  }
  stdout.writeln('Yazıldı: ${klasor.path}');
}
