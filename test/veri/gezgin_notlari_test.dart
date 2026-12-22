import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/gezgin_notlari.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('her gezgin notunun yeri haritada var ve kaynağı bağlantılı', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final e in gezginNotlari.entries) {
      expect(idler, contains(e.key), reason: e.key);
      expect(e.value.kaynakAdres, startsWith('https://'), reason: e.key);
    }
  });

  test('hakaret ya da küçümseme içeren söz yok', () {
    const yasak = [
      'heathen',
      'dinsiz',
      'filth',
      'dirt',
      'kirli',
      'pis',
      'barbar',
      'savage',
      'vahşi',
      'lazy',
      'tembel',
      'infidel',
      'kâfir',
      'rusty',
    ];
    for (final n in gezginNotlari.values) {
      final metin = '${n.tr} ${n.en} ${n.baglamTr ?? ''}'.toLowerCase();
      for (final y in yasak) {
        expect(metin.contains(y), isFalse, reason: '${n.gezgin}: $y');
      }
    }
  });

  test('alıntı tırnakla, aktarma tırnaksız, imza adı ve yılı taşır', () {
    dilAyari.value = Dil.tr;
    final twain = gezginNotlari['kapalicarsi']!;
    expect(twain.metin, '“Küçük dükkânlardan oluşan devasa bir arı kovanı.”');
    expect(twain.imza, 'Mark Twain, 1867 · Yurtdışındaki Masumlar');
    final andersen = gezginNotlari['sultanahmet-camii']!;
    expect(andersen.metin, startsWith('Mevlid gecesi, kandiller yanarken: “'));
    final hezarfen = gezginNotlari['osm-w23236783']!;
    expect(hezarfen.metin, isNot(startsWith('“')));
    expect(hezarfen.imza, 'Evliya Çelebi · Seyahatname, 1. kitap');
    dilAyari.value = Dil.en;
    expect(twain.metin, '“A monstrous hive of little shops.”');
    dilAyari.value = Dil.tr;
  });
}
