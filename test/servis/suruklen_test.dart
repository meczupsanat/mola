import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/suruklen.dart';

Mekan yer(String id, double lat, double lon) => Mekan(
  id: id,
  ad: id,
  tur: MekanTuru.tarihiAlan,
  konum: LatLng(lat, lon),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  setUp(() => dilAyari.value = Dil.tr);
  const ben = LatLng(41.0, 29.0);
  // Kuzeyde üç yer, doğuda bir yer, hemen yanımızda bir yer.
  final burada = yer('burada', 41.0002, 29.0);
  final k1 = yer('k1', 41.004, 29.0);
  final k2 = yer('k2', 41.006, 29.0005);
  final k3 = yer('k3', 41.009, 28.9995);
  final d1 = yer('d1', 41.0, 29.006);
  final hepsi = [burada, k1, k2, k3, d1];

  test('pusula açısı ve dilim', () {
    expect(yonDilimi(pusulaAcisi(ben, k1.konum)), 0);
    expect(yonDilimi(pusulaAcisi(ben, d1.konum)), 2);
    expect(yonDilimi(359), 0);
    expect(yonDilimi(200), 4);
  });

  test('en kalabalık yön seçilir, semt adı cümleye girer', () {
    const semtler = {
      'burada': ('Moda Mahallesi', 'Kadıköy'),
      'k1': ('Caferağa Mahallesi', 'Kadıköy'),
      'k2': ('Caferağa Mahallesi', 'Kadıköy'),
      'k3': ('Rasimpaşa Mahallesi', 'Kadıköy'),
    };
    final o = yonOnerisi(ben, hepsi, semtler: semtler)!;
    expect(o.yon, 0);
    expect(o.yerler.map((m) => m.id), ['k1', 'k2', 'k3']);
    expect(o.ad, 'Caferağa');
    expect(
      yonCumlesi(o),
      startsWith('Bugün bir yer seçmek yerine Caferağa yönüne yürü;'),
    );
    expect(yonCumlesi(o), contains('3 MOLA yerinin'));
  });

  test('semt yoksa yön adıyla söylenir; gezilenler sayılmaz', () {
    final o = yonOnerisi(ben, hepsi, semtler: const {})!;
    expect(yonCumlesi(o), contains('kuzeye doğru yürü'));
    expect(
      yonOnerisi(ben, hepsi, ugranan: {'k1', 'k2'}, semtler: const {}),
      isNull,
    );
  });
}
