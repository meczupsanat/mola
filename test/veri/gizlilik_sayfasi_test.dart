import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/kvkk.dart';

/// Web'deki gizlilik sayfası uygulamadaki metnin aynısını taşır ve metin
/// uygulamanın yaptığını anlatır.
void main() {
  tearDown(() => dilAyari.value = Dil.tr);
  final sayfa = File('site/gizlilik/index.html').readAsStringSync();

  for (final d in Dil.values) {
    test('web sayfası uygulamayla aynı: ${d.name}', () {
      dilAyari.value = d;
      for (final (baslik, metin) in KvkkEkrani.bolumler) {
        expect(
          sayfa.contains('[${jsonEncode(baslik)}, ${jsonEncode(metin)}]'),
          isTrue,
          reason: baslik,
        );
        if (d == Dil.tr) {
          // Betik çalışmadan da görünen Türkçe metin.
          final duz = metin.replaceAll('&', '&amp;');
          expect(sayfa.contains('<p>$duz</p>'), isTrue, reason: baslik);
        }
      }
    });
  }

  test('Mapbox\'a giden konum ve temizlik yazıyor, dayanaksız söz yok', () {
    final metin = KvkkEkrani.bolumler.map((b) => b.$2).join('\n');
    expect(metin, contains('bisiklet ya da scooter tarifi istediğinde'));
    expect(metin, contains('kilometreye yuvarlanmış konum'));
    expect(metin, contains('her gün yapılan temizlikte'));
    expect(metin, isNot(contains('standart sözleşme')));
  });

  test('süresi dolan kayıtları sunucuda günlük iş siler', () {
    final sql = File('supabase/migrations/20261230120000_gunluk_temizlik.sql')
        .readAsStringSync();
    for (final t in ['anlik_notlar', 'ziyaretler', 'yol_istekleri']) {
      expect(sql, contains('delete from public.$t'));
    }
    expect(sql, contains('cron.schedule'));
  });
}
