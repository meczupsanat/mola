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
}
