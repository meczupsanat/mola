import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/harita/bina_hafizasi.dart';

void main() {
  const cami = LatLng(41.0, 28.97), han = LatLng(41.001, 28.971);
  late BinaHafizasi<String> h;
  setUp(() => h = BinaHafizasi((b) => b));

  test('binası bulunan yer yeniden sorulmaz; belirgin yaklaşınca sorulur', () {
    expect(h.sorulsunMu(cami, 15), isTrue);
    final ilk = h.kaydet(cami, 15, ['a']);
    expect(ilk.boya, ['a']);
    expect(ilk.sil, isEmpty);
    expect(h.sorulsunMu(cami, 15), isFalse);
    expect(h.sorulsunMu(cami, 14.6), isFalse);
    expect(h.sorulsunMu(cami, 16.5), isTrue);
    // Yakından bakınca doğru bina bulunur: eskinin boyası silinir.
    final yakin = h.kaydet(cami, 16.5, ['b']);
    expect(yakin.boya, ['b']);
    expect(yakin.sil, ['a']);
    // Yakından bulunamazsa eldeki kalır.
    final bos = h.kaydet(cami, 18, []);
    expect(bos.sil, isEmpty);
    expect(h.sorulsunMu(cami, 18), isFalse);
  });

  test('binası olmayan yer birkaç denemeden sonra sorulmaz', () {
    for (var i = 0; i < BinaHafizasi.enCokDeneme; i++) {
      expect(h.sorulsunMu(cami, 16), isTrue);
      h.kaydet(cami, 16, []);
    }
    expect(h.sorulsunMu(cami, 16), isFalse);
    h.temizle();
    expect(h.sorulsunMu(cami, 16), isTrue);
  });

  test('aynı binadaki iki yerden biri kalkınca boya silinmez', () {
    h.kaydet(cami, 16, ['a', 'c']);
    expect(h.kaydet(han, 16, ['a']).boya, isEmpty);
    expect(h.yalnizBunlarKalsin({cami, han}), isEmpty);
    expect(h.yalnizBunlarKalsin({han}), ['c']);
    expect(h.yalnizBunlarKalsin({}), ['a']);
    // Geri gelen yer yeniden sorulur.
    expect(h.sorulsunMu(cami, 16), isTrue);
  });
}
