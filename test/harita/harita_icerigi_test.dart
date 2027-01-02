import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/harita/harita_icerigi.dart';
import 'package:mola/harita/pin_resmi.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/tema.dart';

void main() {
  const kale = LatLng(37.0662, 37.3833);
  const han = LatLng(37.0640, 37.3810);

  test('pinler GeoJSON noktası olur, seçili pin en üste çizilir', () {
    final icerik = HaritaIcerigi(
      pinler: [
        const HaritaPini(id: 'kale', konum: kale, gorsel: 'a'),
        const HaritaPini(
          id: 'han',
          konum: han,
          gorsel: 'b',
          secili: true,
          opaklik: 0.5,
        ),
      ],
    );
    final veri = jsonDecode(icerik.pinlerGeoJson()) as Map;
    final ozellikler = veri['features'] as List;
    expect(ozellikler, hasLength(2));
    final ilk = ozellikler.first as Map;
    expect(ilk['geometry']['coordinates'], [kale.longitude, kale.latitude]);
    expect(ilk['properties']['id'], 'kale');
    final secili = ozellikler.last as Map;
    expect(secili['properties']['opaklik'], 0.5);
    expect(
      secili['properties']['sira'] as num,
      greaterThan(ilk['properties']['sira'] as num),
    );
  });

  test('tarihî yerler işaretlenir', () {
    final icerik = HaritaIcerigi(
      pinler: [
        const HaritaPini(id: 'kale', konum: kale, gorsel: 'a', tarihi: true),
      ],
    );
    final f = (jsonDecode(icerik.pinlerGeoJson())['features'] as List).single;
    expect(f['properties']['tarihi'], isTrue);
  });

  test('rota çizgisi desenini taşır', () {
    final icerik = HaritaIcerigi(
      cizgiler: [
        const HaritaCizgisi(noktalar: [kale, han], desen: CizgiDeseni.noktali),
      ],
    );
    final c = (jsonDecode(icerik.cizgilerGeoJson())['features'] as List).single;
    expect(c['geometry']['type'], 'LineString');
    expect(c['properties']['desen'], 'noktali');
  });

  test('çit çemberi verilen yarıçapta ve kapalı', () {
    final nokta = cemberNoktalari(kale, 300);
    expect(nokta.first, nokta.last);
    for (final p in nokta) {
      expect(metreArasi(kale, p), closeTo(300, 3));
    }
  });

  test('çitin dışı dünyayı kaplar, çit içi delik olarak kalır', () {
    final icerik = HaritaIcerigi(
      cit: const HaritaCiti(merkez: kale, yaricap: 500),
    );
    final f = (jsonDecode(icerik.citDisiGeoJson())['features'] as List).single;
    final halkalar = f['geometry']['coordinates'] as List;
    expect(halkalar, hasLength(2));
    expect((halkalar.first as List).length, 5);
  });

  test('çit yoksa çit katmanları boş', () {
    const icerik = HaritaIcerigi();
    expect(jsonDecode(icerik.citGeoJson())['features'], isEmpty);
    expect(jsonDecode(icerik.citDisiGeoJson())['features'], isEmpty);
  });

  test('yakınlık iki harita arasında birebir çevrilir', () {
    expect(mapboxYakinligi(16), 15);
    expect(uygulamaYakinligi(mapboxYakinligi(14.5)), 14.5);
    expect(mapboxYakinligi(0.4), 0);
  });

  test('aynı görünüm aynı anahtarı, farklı görünüm farklı anahtarı alır', () {
    final a = PinGorunumu.mekan(renk: MolaRenk.altin, simge: Icons.castle);
    final b = PinGorunumu.mekan(renk: MolaRenk.altin, simge: Icons.castle);
    final secili = PinGorunumu.mekan(
      renk: MolaRenk.altin,
      simge: Icons.castle,
      secili: true,
    );
    final kume = PinGorunumu.mekan(
      renk: MolaRenk.altin,
      simge: Icons.castle,
      adet: 3,
    );
    expect(a.anahtar, b.anahtar);
    expect(a.anahtar, isNot(secili.anahtar));
    expect(a.anahtar, isNot(kume.anahtar));
  });

  testWidgets('pin resmi ham piksel olarak çizilir', (tester) async {
    final r = await tester.runAsync(
      () => PinGorunumu.mekan(
        renk: MolaRenk.zumrut,
        simge: Icons.coffee,
        adet: 4,
      ).pikseller(2),
    );
    // Mapbox tam olarak 4 x en x boy bayt ister.
    expect((r!.en, r.boy), (116, 100));
    expect(r.veri.length, 116 * 100 * 4);
    expect(r.veri.any((b) => b != 0), isTrue);
  });

  test('resmi hazır olmayan pin öbürlerini bekletmez', () {
    const icerik = HaritaIcerigi(
      pinler: [
        HaritaPini(id: 'kale', konum: kale, gorsel: 'kale-foto'),
        HaritaPini(id: 'han', konum: han, gorsel: 'han-simge'),
        HaritaPini(id: 'yeni', konum: han, gorsel: 'yeni-simge'),
      ],
    );
    final p = icerik.hazirPinler({'kale-simge', 'han-simge'}.contains, {
      'kale': 'kale-simge',
    });
    // Fotoğrafı gelen pin simgesiyle bekler, hiç resmi olmayan atlanır.
    expect(
      {for (final x in p) x.id: x.gorsel},
      {'kale': 'kale-simge', 'han': 'han-simge'},
    );
  });
}
