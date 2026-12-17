import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/kesif_izi.dart';

void main() {
  test('tek kare dört köşeli, saat yönünün tersine bir halka', () {
    final h = kesifSinirlari({(0, 0)});
    expect(h, hasLength(1));
    expect(h.single, hasLength(5));
    expect(halkaAlani(h.single), 1);
  });

  test('yan yana kareler tek dikdörtgende birleşir', () {
    final h = kesifSinirlari({(0, 0), (0, 1), (0, 2)});
    expect(h, hasLength(1));
    expect(h.single, hasLength(5));
    expect(halkaAlani(h.single), 3);
  });

  test('ortası boş halka: dış sınır ve iç boşluk ayrı yönlerde', () {
    final kareler = <(int, int)>{
      for (var a = 0; a < 3; a++)
        for (var b = 0; b < 3; b++)
          if (!(a == 1 && b == 1)) (a, b),
    };
    final h = kesifSinirlari(kareler);
    expect(h, hasLength(2));
    final alanlar = h.map(halkaAlani).toList()..sort();
    expect(alanlar, [-1, 9]);
  });

  test('köşeden değen iki kare iki ayrı halka olur', () {
    final h = kesifSinirlari({(0, 0), (1, 1)});
    expect(h, hasLength(2));
    for (final r in h) {
      expect(halkaAlani(r), 1);
    }
  });

  test('yürüdükçe kareler açılır ve telefonda saklanır', () async {
    final depo = BellekKesifDeposu();
    final iz = KesifIzi(depo: depo);
    await iz.yukle();
    const kale = LatLng(37.0662, 37.3833);
    expect(iz.konum(kale), isTrue);
    expect(iz.kareSayisi, 9);
    expect(iz.kesfedildiMi(kale), isTrue);
    // Aynı yerde durmak yeni bir şey açmaz.
    expect(iz.konum(kale), isFalse);
    // ~100 m kuzeye yürüyünce yeni kareler açılır.
    expect(iz.konum(const LatLng(37.0671, 37.3833)), isTrue);
    expect(iz.kesfedildiMi(const LatLng(37.0700, 37.3833)), isFalse);
    await iz.kaydet();
    final yeni = KesifIzi(depo: depo);
    await yeni.yukle();
    expect(yeni.kareSayisi, iz.kareSayisi);
    expect(yeni.kesfedildiMi(kale), isTrue);
  });

  test('sis dünyayı örter, keşfedilen yerler delik', () async {
    final iz = KesifIzi();
    await iz.yukle();
    iz.konum(const LatLng(41.0082, 28.9784));
    final g = jsonDecode(iz.sisGeoJson()) as Map;
    final halkalar =
        (g['features'] as List).single['geometry']['coordinates'] as List;
    expect(halkalar, hasLength(2));
    // Delik ~90 m genişliğinde, Sultanahmet'in çevresinde.
    final delik = (halkalar[1] as List).cast<List>();
    final enlemler = delik.map((p) => p[1] as num);
    expect(enlemler.reduce((a, b) => a < b ? a : b), closeTo(41.007, 0.002));
  });
}
