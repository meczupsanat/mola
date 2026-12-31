import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/servis/yol_tarifi.dart';

/// Düz bir doğu-batı caddesinde 0,001 boylam yaklaşık 89 m.
LatLng nokta(double metreDogu, [double metreKuzey = 0]) =>
    LatLng(37.0 + metreKuzey / 111320, 37.0 + metreDogu / 88900);

const ornek = '''
{"routes":[{"distance":420,"duration":300,
 "geometry":{"type":"LineString","coordinates":[[37.0,37.0],[37.0045,37.0]]},
 "legs":[{"steps":[
  {"distance":200,"maneuver":{"type":"depart","instruction":"Doğuya doğru ilerleyin","location":[37.0,37.0]}},
  {"distance":220,"maneuver":{"type":"turn","modifier":"left","instruction":"Sola dönün","location":[37.00225,37.0]}},
  {"distance":0,"maneuver":{"type":"arrive","instruction":"Varış noktanız","location":[37.0045,37.0]}}
 ]}]}]}
''';

void main() {
  test('yol tarifi adımları Mapbox yanıtından okunur', () {
    final y = yoluOku(ornek)!;
    expect(y.adimlar, hasLength(3));
    expect(y.adimlar[1].komut, 'Sola dönün');
    expect(y.adimlar[1].yon, 'left');
    expect(y.adimlar[1].konum.longitude, closeTo(37.00225, 1e-9));
    expect(y.adimlar.last.varisMi, isTrue);
  });

  test('adımı olmayan yanıt da okunur', () {
    final veri = jsonDecode(ornek) as Map;
    ((veri['routes'] as List).first as Map).remove('legs');
    expect(yoluOku(jsonEncode(veri))!.adimlar, isEmpty);
  });

  test('yön açısı pusulaya göre hesaplanır', () {
    expect(yonAcisi(nokta(0), nokta(0, 100)), closeTo(0, 0.5));
    expect(yonAcisi(nokta(0), nokta(100)), closeTo(90, 0.5));
    expect(yonAcisi(nokta(0), nokta(0, -100)), closeTo(180, 0.5));
    expect(yonAcisi(nokta(0), nokta(-100)), closeTo(270, 0.5));
  });

  test('her dönüş yaklaşırken ve hemen önünde birer kez söylenir', () {
    final t = YolTarifi(yoluOku(ornek)!.adimlar);
    // Yola çıkış cümlesi hemen söylenir.
    expect(t.konum(nokta(0)), 'Doğuya doğru ilerleyin');
    expect(t.siradaki!.komut, 'Sola dönün');
    expect(t.konum(nokta(20)), isNull);
    // Dönüşe yaklaşık 100 m kala uzaktan haber.
    expect(t.konum(nokta(100)), '100 metre sonra sola dönün');
    expect(t.konum(nokta(110)), isNull);
    // Dönüşün önünde asıl cümle; ikinci kez söylenmez.
    expect(t.konum(nokta(185)), 'Sola dönün');
    expect(t.konum(nokta(190)), isNull);
    // Köşe dönülünce sıra varışa geçer.
    t.konum(nokta(200));
    expect(t.siradaki!.varisMi, isTrue);
    expect(t.kalanMetre, closeTo(200, 5));
  });

  test('köşe kesilirse sıra ilerler', () {
    final t = YolTarifi(yoluOku(ornek)!.adimlar);
    t.konum(nokta(0));
    // Dönüşe 30 m kadar yaklaşıp köşeyi keserek uzaklaşır.
    t.konum(nokta(170));
    expect(t.siradaki!.varisMi, isFalse);
    t.konum(nokta(230, 40));
    expect(t.siradaki!.varisMi, isTrue);
  });

  test('adımsız yol tarifi sessiz kalır', () {
    final t = YolTarifi(const []);
    expect(t.konum(nokta(0)), isNull);
    expect(t.siradaki, isNull);
  });

  YolAdimi adim(String komut, LatLng k, String tur) =>
      YolAdimi(komut: komut, metre: 0, konum: k, tur: tur, yon: '');

  test('yola sonraki dönüşte katılınca sıra o dönüşe atlar', () {
    final t = YolTarifi([
      adim('Doğuya ilerleyin', nokta(0), 'depart'),
      adim('Birinci sola', nokta(200), 'turn'),
      adim('İkinci sağa', nokta(400), 'turn'),
      adim('Varış', nokta(600), 'arrive'),
    ]);
    t.konum(nokta(0));
    // Paralel sokaktan gelip ikinci dönüşün 30 m yakınına çıkar.
    t.konum(nokta(370, 15));
    expect(t.siradaki!.komut, 'İkinci sağa');
  });

  test('başlangıca çok yakın ilk dönüş yutulmaz', () {
    final t = YolTarifi([
      adim('Doğuya ilerleyin', nokta(0), 'depart'),
      adim('Hemen sola', nokta(10), 'turn'),
      adim('Varış', nokta(300), 'arrive'),
    ]);
    expect(t.konum(nokta(0)), 'Hemen sola');
  });

  test('dar sokakta peş peşe iki dönüşte yakın olan ilk dönüş atlanmaz', () {
    final t = YolTarifi([
      adim('Doğuya ilerleyin', nokta(0), 'depart'),
      adim('İlk sağa', nokta(60), 'turn'),
      adim('Sonraki sola', nokta(85), 'turn'),
      adim('Varış', nokta(300), 'arrive'),
    ]);
    t.konum(nokta(0));
    // İlk dönüşe 18 m kala (yakinDuyuru=25 m içinde, geçiş eşiğinin dışında):
    // ikinci dönüş 43 m'de olduğu için atlanmaz, ilk dönüş söylenir ve sıra onda kalır.
    expect(t.konum(nokta(42)), 'İlk sağa');
    expect(t.siradaki!.komut, 'İlk sağa');
    // İlk dönüşe 10 m kala ikinci dönüş 35 m uzakta; aynı cümle tekrarlanmaz
    // ve sıra ikinci dönüşe geçer.
    expect(t.konum(nokta(50)), isNull);
    expect(t.siradaki!.komut, 'Sonraki sola');
  });

  test('yol adının sonuna ikinci kez "caddesi" eklenmez', () {
    expect(
      komutuDuzelt('Ali Çebi Caddesi caddesine doğru sola dönün'),
      "Ali Çebi Caddesi'ne doğru sola dönün",
    );
    expect(
      komutuDuzelt('İzmir Cd. caddesinde ilerleyin'),
      "İzmir Caddesi'nde ilerleyin",
    );
    expect(komutuDuzelt('Gül Sokağı caddesine dönün.'), "Gül Sokağı'na dönün.");
    // Adı "Caddesi" ile bitmeyen yolda söz yerinde kalır.
    for (final k in [
      'Divanyolu caddesine dönün',
      'Sola dönün',
      'Turn left onto Ali Çebi Caddesi',
      '',
    ]) {
      expect(komutuDuzelt(k), k);
    }
  });

  test('yol adı ve kalan yol adımlardan okunur', () {
    expect(yolAdiOku('-'), '');
    expect(yolAdiOku(null), '');
    expect(yolAdiOku(' İzmir Caddesi '), 'İzmir Caddesi');
    final t = YolTarifi(yoluOku(ornek)!.adimlar);
    expect(t.kalanYol, isNull);
    t.konum(nokta(50));
    expect(t.kalanYol, closeTo(370, 25));
    t.konum(nokta(195));
    t.konum(nokta(300));
    expect(t.kalanYol, closeTo(100, 25));
  });
}
