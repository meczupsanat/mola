import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/kesif_izi.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/sis.dart';

void main() {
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

  const sultanahmet = LatLng(41.0082, 28.9784);
  List<List> tabakalar(String g) => [
    for (final f in (jsonDecode(g) as Map)['features'] as List)
      (f['geometry'] as Map)['coordinates'] as List,
  ];
  double alan(List h) {
    var t = 0.0;
    for (var i = 0; i < h.length - 1; i++) {
      final p = h[i] as List, q = h[i + 1] as List;
      t += (p[0] as num) * (q[1] as num) - (q[0] as num) * (p[1] as num);
    }
    return t;
  }

  test('sis dünyayı örter, keşfedilen yer yuvarlak bir delik', () async {
    final iz = KesifIzi();
    await iz.yukle();
    iz.konum(sultanahmet);
    final g = tabakalar(iz.sisGeoJson(merkez: sultanahmet));
    expect(g, hasLength(3));
    final caplar = <double>[];
    for (final (i, t) in g.indexed) {
      final halkalar = t.single as List;
      expect(halkalar, hasLength(2));
      // Köşeler merkeze hemen hemen aynı uzaklıkta: kare değil, yuvarlak.
      final delik = (halkalar[1] as List).cast<List>();
      expect(delik.first, delik.last);
      final kose = [for (final p in delik) LatLng(p[1], p[0])];
      final orta = LatLng(
        kose.skip(1).map((k) => k.latitude).reduce((a, b) => a + b) /
            (kose.length - 1),
        kose.skip(1).map((k) => k.longitude).reduce((a, b) => a + b) /
            (kose.length - 1),
      );
      final r = [for (final k in kose) metreArasi(orta, k)]..sort();
      expect(r.last / r.first, lessThan(i < 2 ? 1.15 : 1.35));
      caplar.add(r.last * 2);
    }
    // Kenar yumuşak: üç tabakanın deliği gitgide daralır.
    expect(caplar[0], inInclusiveRange(100, 160));
    expect(caplar[1], lessThan(caplar[0] - 10));
    expect(caplar[2], lessThan(caplar[1] - 10));
  });

  test(
    'uzaktan bakarken sis yenilenmez; yakında yalnız çevresi gönderilir',
    () {
      final iz = KesifIzi()..konum(sultanahmet);
      // 9 km uzakta gezilmiş bir yer.
      iz.konum(const LatLng(41.0900, 28.9784));
      final g = iz.sisGeoJson(merkez: sultanahmet);
      expect(tabakalar(g).first.single, hasLength(2));
      expect(identical(iz.sisGeoJson(), g), isTrue);
      expect(
        identical(iz.sisGeoJson(merkez: const LatLng(41.0083, 28.9785)), g),
        isTrue,
      );
      // Oraya bakınca oranın deliği gelir.
      final h = iz.sisGeoJson(merkez: const LatLng(41.0900, 28.9784));
      expect(h, isNot(g));
      expect(tabakalar(h).first.single, hasLength(2));
      // Aynı karede durunca yeni veri üretilmez.
      iz.konum(const LatLng(41.0900, 28.9784));
      expect(
        identical(iz.sisGeoJson(merkez: const LatLng(41.0900, 28.9784)), h),
        isTrue,
      );
    },
  );

  test('keşfedilen halkanın içinde kalan yer ayrı bir sis parçası olur', () {
    final iz = KesifIzi();
    final (s0, t0) = KesifIzi.kare(const LatLng(41.0, 29.0));
    LatLng orta(int s, int t) => LatLng(
      (s0 + s + 0.5) * KesifIzi.enlemAdimi,
      (t0 + t + 0.5) * KesifIzi.boylamAdimi,
    );
    // Büyük bir adanın çevresinde tur: ortası keşfedilmemiş kalır; ortasında
    // da bir yer açılmıştır.
    for (var i = 0; i <= 18; i++) {
      for (final (s, t) in [(0, i), (18, i), (i, 0), (i, 18)]) {
        iz.konum(orta(s, t));
      }
    }
    iz.konum(orta(9, 9));
    for (final t in tabakalar(iz.sisGeoJson(merkez: orta(9, 9)))) {
      // Dünya (bir delikli) ve ortadaki ada (bir delikli).
      expect(t, hasLength(2));
      for (final c in t.cast<List>()) {
        expect(c, hasLength(2));
        // Her çokgenin dışı saat yönünün tersine, deliği saat yönünde.
        expect(alan(c.first as List), greaterThan(0));
        expect(alan(c[1] as List), lessThan(0));
      }
    }
  });

  test('rastgele izde eğriler kapanır, tabakalar iç içe kalır', () {
    final r = math.Random(7);
    for (var d = 0; d < 40; d++) {
      var a = 0, b = 0;
      final kareler = <(int, int)>{};
      for (var i = 0; i < 300; i++) {
        kareler.add((a, b));
        a += r.nextInt(3) - 1;
        b += r.nextInt(3) - 1;
      }
      double? onceki;
      for (final t in sisTabakalari(kareler)) {
        for (final e in t) {
          expect(e.first, e.last);
        }
        final toplam = t.fold(0.0, (s, e) => s + egriAlani(e));
        if (onceki != null) expect(toplam, lessThan(onceki));
        onceki = toplam;
      }
    }
  });

  test('tam dolu çevrenin sisi hızlı üretilir', () {
    final kareler = [
      for (var a = 0; a < 240; a++)
        for (var b = 0; b < 240; b++)
          if ((a ~/ 3 + b ~/ 5) % 4 != 0) (a, b),
    ];
    final s = Stopwatch()..start();
    sisTabakalari(kareler);
    expect(s.elapsedMilliseconds, lessThan(1500));
  });

  test('yükleme bitmeden gelen konum eski keşifleri silmez', () async {
    final depo = BellekKesifDeposu()..veri = ['10:10', '10:11'];
    final iz = KesifIzi(depo: depo);
    iz.konum(const LatLng(37.0662, 37.3833));
    await iz.kaydet();
    // Yükleme bitmeden kayıt yapılmaz.
    expect(depo.veri, ['10:10', '10:11']);
    await iz.yukle();
    expect(iz.kareSayisi, 11);
    await iz.kaydet();
    expect(depo.veri, hasLength(11));
  });
}
