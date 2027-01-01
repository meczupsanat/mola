import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/kumeleme.dart';

void main() {
  const a = LatLng(37.0629, 37.3854);
  const b = LatLng(37.0633, 37.3857); // a'ya ~50 m
  const c = LatLng(37.0700, 37.3900); // a'ya ~1 km

  test('uzaktan bakınca yakın yerler bir kümede toplanır', () {
    final k = kumele(
      ['a', 'b', 'c'],
      (s) => {'a': a, 'b': b, 'c': c}[s]!,
      yakinlik: 14,
    );
    expect(k.length, 2);
    expect(k.first.bas, 'a');
    expect(k.first.uyeler, ['a', 'b']);
    expect(k.last.tekMi, isTrue);
  });

  test('yaklaşınca küme açılır', () {
    final k = kumele(
      ['a', 'b', 'c'],
      (s) => {'a': a, 'b': b, 'c': c}[s]!,
      yakinlik: 18,
    );
    expect(k.length, 3);
  });

  test('kümenin başı listede ilk gelen (en önemli) yerdir', () {
    final k = kumele(['b', 'a'], (s) => {'a': a, 'b': b}[s]!, yakinlik: 14);
    expect(k.single.bas, 'b');
  });

  test('uzaklaştıkça gruplar büyür, sokak ölçeğinde değişmez', () {
    expect(kumeEsigi(16), 40);
    expect(kumeEsigi(15), 40);
    expect(kumeEsigi(13.5), greaterThan(40));
    expect(kumeEsigi(11), 64);
    expect(kumeEsigi(13), lessThan(kumeEsigi(12.5)));
  });

  group('semtlere göre toplama', () {
    // Fatih'te iki mahalle, Beyoğlu'nda bir yer, semti bilinmeyen bir yer.
    final yerler = <String, LatLng>{
      'ayasofya': const LatLng(41.0086, 28.9802),
      'sultanahmet': const LatLng(41.0054, 28.9768),
      'suleymaniye': const LatLng(41.0162, 28.9639),
      'galata': const LatLng(41.0256, 28.9742),
      'bilinmeyen': const LatLng(41.0400, 29.0300),
    };
    final semtler = <String, (String?, String?)>{
      'ayasofya': ('Cankurtaran', 'Fatih'),
      'sultanahmet': ('Cankurtaran', 'Fatih'),
      'suleymaniye': ('Süleymaniye', 'Fatih'),
      'galata': ('Bereketzade', 'Beyoğlu'),
    };
    List<Kume<String>> topla(double yakinlik) => semtleKumele<String>(
      yerler.keys.toList(),
      (s) => yerler[s]!,
      (s) => semtler[s],
      yakinlik: yakinlik,
      pikselEsigi: 30,
    );

    test('ölçekler', () {
      expect(grupOlcegi(11), GrupOlcegi.ilce);
      expect(grupOlcegi(14), GrupOlcegi.mahalle);
      expect(grupOlcegi(16), GrupOlcegi.tek);
    });

    test('şehir ölçeğinde ilçeler birer grup olur', () {
      final k = topla(12);
      final fatih = k.firstWhere((x) => x.bas == 'ayasofya');
      expect(fatih.uyeler, ['ayasofya', 'sultanahmet', 'suleymaniye']);
      expect(k.any((x) => x.bas == 'galata' && x.tekMi), isTrue);
      expect(k.any((x) => x.bas == 'bilinmeyen'), isTrue);
    });

    test('semt ölçeğinde mahalleler ayrılır', () {
      final k = topla(14);
      final cankurtaran = k.firstWhere((x) => x.bas == 'ayasofya');
      expect(cankurtaran.uyeler, ['ayasofya', 'sultanahmet']);
      expect(k.any((x) => x.bas == 'suleymaniye'), isTrue);
    });

    test('yakından bakınca hepsi tek tek', () {
      expect(topla(17).every((x) => x.tekMi), isTrue);
    });

    test('kalabalık ilçenin ikinci değerli yeri ayrıca görünür', () {
      final ad = ['a', 'b', 'c', 'd', 'e', 'f'];
      final konumlar = {
        'a': const LatLng(41.00, 28.90),
        'b': const LatLng(41.00, 29.00),
        for (final x in ['c', 'd', 'e', 'f']) x: const LatLng(41.001, 28.901),
      };
      final k = semtleKumele<String>(
        ad,
        (s) => konumlar[s]!,
        (s) => ('M', 'İlçe'),
        yakinlik: 12,
      );
      expect(k.length, 2);
      expect(k.first.bas, 'a');
      expect(k.first.uyeler, ['a', 'c', 'd', 'e', 'f']);
      expect(k.last.bas, 'b');
      expect(k.last.tekMi, isTrue);
    });

    test('ekrana yayılan ilçe dağılır, toplu duran tek pinde kalır', () {
      // Yavuzeli: yerler 25 kilometreye yayılı.
      final konumlar = {
        'rumkale': const LatLng(37.272, 37.838),
        'kesik-kopru': const LatLng(37.316, 37.683),
        'saraymagara': const LatLng(37.267, 37.589),
        'akdegirmen': const LatLng(37.288, 37.550),
      };
      List<Kume<String>> yavuzeli(double yakinlik) => semtleKumele<String>(
        konumlar.keys.toList(),
        (s) => konumlar[s]!,
        (s) => (null, 'Yavuzeli'),
        yakinlik: yakinlik,
        pikselEsigi: kumeEsigi(yakinlik),
      );
      expect(yavuzeli(9).single.uyeler, hasLength(4));
      expect(yavuzeli(11), hasLength(4));
    });

    test('üst üste binen grup pinleri birleşir', () {
      final k = semtleKumele<String>(
        ['a', 'b'],
        (s) => const LatLng(41.0, 29.0),
        (s) => s == 'a' ? ('M1', 'İlçe A') : ('M2', 'İlçe B'),
        yakinlik: 11,
      );
      expect(k.single.uyeler, ['a', 'b']);
    });
  });

  test('grup etiketi ölçeğe göre ilçe ya da mahalle adını yazar', () {
    expect(
      grupEtiketi(GrupOlcegi.ilce, ('Balat', 'Fatih'), 24),
      'Fatih · 24 yer',
    );
    expect(
      grupEtiketi(GrupOlcegi.mahalle, ('Balat', 'Fatih'), 6),
      'Balat · 6 yer',
    );
    expect(
      grupEtiketi(GrupOlcegi.mahalle, (null, 'Fatih'), 3),
      'Fatih · 3 yer',
    );
    expect(grupEtiketi(GrupOlcegi.tek, ('Balat', 'Fatih'), 4), isNull);
    expect(grupEtiketi(GrupOlcegi.ilce, ('Balat', 'Fatih'), 1), isNull);
  });
}
