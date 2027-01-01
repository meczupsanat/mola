import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/ekran/kvkk.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('KVKK metninin on bölümü de Arapça', () {
    dilAyari.value = Dil.ar;
    final b = KvkkEkrani.bolumler;
    expect(b, hasLength(10));
    final latin = RegExp('[A-Za-zÇĞİÖŞÜçğıöşü]{4,}');
    // Sağlayıcı adları, KVKK ve MOLA dışında Latin harfli kelime kalmaz.
    const izinli = {
      'KVKK',
      'MOLA',
      'Supabase',
      'Mapbox',
      'OpenRouteService',
      'Open',
      'Meteo',
      'GitHub',
      'Android',
      'Wikimedia',
      'Commons',
      'meczup',
      'destek',
      'Müslüm',
      'KESİCİ',
    };
    for (final (baslik, metin) in b) {
      final kalan = latin
          .allMatches('$baslik $metin')
          .map((m) => m.group(0)!)
          .where((k) => !izinli.contains(k))
          .toList();
      expect(kalan, isEmpty, reason: baslik);
    }
    expect(b.first.$2, contains('destek@meczup.org'));
  });

  test('Türkçe metin bugünkü yol tarifi akışını anlatır', () {
    dilAyari.value = Dil.tr;
    final metin = KvkkEkrani.bolumler.map((b) => b.$2).join('\n');
    expect(metin, contains('MOLA\'nın sunucusu yalnız rotanın iki ucunu'));
    expect(metin, contains('deneme notların'));
  });
}
