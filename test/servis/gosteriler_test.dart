import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/gosteriler.dart';

const _ornek = '''
{"guncellendi": "2026-12-23T04:00+00:00",
 "kaynak": "İBB Şehir Tiyatroları",
 "sahneler": {
  "harbiye-muhsin-ertugrul-sahnesi": {"ad": "Harbiye Muhsin Ertuğrul Sahnesi",
   "adres": "https://sehirtiyatrolari.ibb.istanbul/sahne/harbiye-muhsin-ertugrul-sahnesi",
   "gosteriler": [
    {"tarih": "2026-12-23", "saat": "15:00", "oyun": "Fosforlu Cevriye", "tukendi": true},
    {"tarih": "2026-12-23", "saat": "20:00", "oyun": "Fosforlu Cevriye", "tukendi": false},
    {"tarih": "2026-12-24", "saat": "20:00", "oyun": "Fosforlu Cevriye", "tukendi": true}]},
  "muze-gazhane-prof-dr-sevda-sener-sahnesi": {"ad": "Sevda Şener", "adres": "",
   "gosteriler": [{"tarih": "2026-12-23", "saat": "20:00", "oyun": "Kahvaltıya Kalsana"}]},
  "muze-gazhane-meydan-sahne": {"ad": "Meydan", "adres": "",
   "gosteriler": [{"tarih": "2026-12-23", "saat": "19:00", "oyun": "İstila"}]}
 }}
''';

void main() {
  final p = programiCoz(_ornek);

  test('program çözülür', () {
    expect(p.keys, hasLength(3));
    final h = p['harbiye-muhsin-ertugrul-sahnesi']!;
    expect(h.gosteriler, hasLength(3));
    expect(h.gosteriler.first.zaman, DateTime(2026, 12, 23, 15));
    expect(h.gosteriler.first.tukendi, isTrue);
  });

  test('geçmiş gösteriler düşer, başlayan bir saat kalır', () {
    final g = yerinGosterileri(
      'osm-w59595672',
      p,
      DateTime(2026, 12, 23, 16, 30),
    );
    expect(g.map((x) => x.zaman.hour), [20, 20]);
    final g2 = yerinGosterileri(
      'osm-w59595672',
      p,
      DateTime(2026, 12, 23, 15, 40),
    );
    expect(g2.first.zaman.hour, 15);
  });

  test('Gazhane iki sahneyi birlikte gösterir', () {
    final g = yerinGosterileri('osm-w286321642', p, DateTime(2026, 12, 23, 12));
    expect(g.map((x) => x.oyun), ['İstila', 'Kahvaltıya Kalsana']);
  });

  test('programı olmayan yer boş döner, bozuk dosya çökmez', () {
    expect(yerinGosterileri('ayasofya', p, DateTime(2026, 12, 23)), isEmpty);
    expect(programiCoz('[]'), isEmpty);
  });
}
