import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/yil_ozeti.dart';

Mekan _yer(String id, MekanTuru tur) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: const LatLng(37, 37),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  test('yılın özeti yalnız o yılın uğramalarını sayar', () {
    final yerler = {
      'a': _yer('a', MekanTuru.muze),
      'b': _yer('b', MekanTuru.muze),
      'c': _yer('c', MekanTuru.tarihiAlan),
      'd': _yer('d', MekanTuru.tarihiAlan),
    };
    final zaman = {
      'a': DateTime(2026, 12, 20),
      'b': DateTime(2026, 12, 3),
      'c': DateTime(2026, 12, 24),
      'd': DateTime(2025, 5, 1),
    };
    final o = yilOzeti(
      yil: 2026,
      metre: 12345,
      ugrananlar: zaman.keys,
      ugramaZamani: (id) => zaman[id],
      mekanBul: (id) => yerler[id],
      semt: (id) => id == 'c' ? ('Bey', 'Şahinbey') : ('Tahtani', 'Şahinbey'),
    );
    expect(o.yerler.map((m) => m.id), ['b', 'a', 'c']);
    expect(o.ilkYer?.id, 'b');
    expect(o.enSevilenTur, MekanTuru.muze);
    expect(o.enSevilenSemt, 'Tahtani');
    expect(o.kilometre, '12');
    expect(o.paylasimMetni(), contains('3 yer keşfettim'));
  });
}
