import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/harita_kaynagi.dart';
import 'package:mola/servis/ses_kontrol.dart';

void main() {
  test('metin cümlelere bölünür', () {
    expect(metniParcala('Bir. İki! Üç? Dört…  Beş'), [
      'Bir.',
      'İki!',
      'Üç?',
      'Dört…',
      'Beş',
    ]);
    expect(metniParcala('10. yüzyıla uzanan yapı. Prof. Dr. İlber anlattı.'), [
      '10. yüzyıla uzanan yapı.',
      'Prof. Dr. İlber anlattı.',
    ]);
    expect(metniParcala('1923. Cumhuriyet kuruldu.'), [
      '1923.',
      'Cumhuriyet kuruldu.',
    ]);
    expect(metniParcala('  '), isEmpty);
  });

  test('anahtar yoksa zemin çizilmez, varsa Mapbox seçilir', () {
    final yedek = HaritaKaynagi.sec(anahtar: '');
    expect(yedek.mapboxMu, isFalse);
    expect(yedek.varMi, isFalse);
    expect(yedek.atif, contains('OpenStreetMap'));
    final mb = HaritaKaynagi.sec(anahtar: 'pk.deneme', stil: 'mola/zumrut');
    expect(mb.mapboxMu, isTrue);
    expect(mb.adres, contains('styles/v1/mola/zumrut/'));
    expect(mb.adres, endsWith('access_token=pk.deneme'));
    expect(mb.atif, contains('Mapbox'));
  });
}
