import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/muzekart.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  test('Müzekart listesindeki her yer haritada var', () {
    final idler = pilotMekanlar.map((m) => m.id).toSet();
    for (final id in muzekartYerleri.keys) {
      expect(idler, contains(id), reason: id);
    }
  });

  test('kart varsa ücretsiz giriş, yoksa geçerli yazar', () {
    dilAyari.value = Dil.tr;
    final topkapi = pilotMekanlar.firstWhere((m) => m.id == 'topkapi-sarayi');
    expect(
      muzekartYazisi(topkapi, kartVar: true),
      'Müzekart ile ücretsiz giriş (Harem ve Aya İrini hariç)',
    );
    expect(
      muzekartYazisi(topkapi, kartVar: false),
      'Müzekart geçerli (Harem ve Aya İrini hariç)',
    );
    final baska = pilotMekanlar.firstWhere(
      (m) => !muzekartYerleri.containsKey(m.id),
    );
    expect(muzekartYazisi(baska, kartVar: true), isNull);
  });

  test('Arapçada hariç kısmıyla birlikte çevrilir', () {
    dilAyari.value = Dil.ar;
    final topkapi = pilotMekanlar.firstWhere((m) => m.id == 'topkapi-sarayi');
    expect(
      muzekartYazisi(topkapi, kartVar: true),
      'دخول مجاني ببطاقة المتاحف (باستثناء الحرملك وآيا إيريني)',
    );
    dilAyari.value = Dil.tr;
  });
}
