import 'dart:convert';

import 'package:http/testing.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/yokus.dart';

void main() {
  setUp(() => dilAyari.value = Dil.tr);

  // Kuzeye doğru 1 km'lik düz bir hat.
  final yol = [const LatLng(41.0, 29.0), const LatLng(41.009, 29.0)];

  test('yol eşit aralıklı noktalara bölünür, en çok 100 nokta', () {
    final o = yoluOrnekle(yol);
    expect(o.first, yol.first);
    expect(o.last, yol.last);
    expect(o.length, inInclusiveRange(20, 100));
    final uzun = yoluOrnekle([
      const LatLng(41.0, 29.0),
      const LatLng(41.1, 29.0),
    ]);
    expect(uzun.length, lessThanOrEqualTo(100));
  });

  test('düz yol düz sayılır', () {
    final o = yoluOrnekle(yol);
    final oz = yokusOzeti(o, [for (final _ in o) 20.0]);
    expect(oz.duzMu, isTrue);
    expect(oz.yazi, 'Yokuşsuz, düz bir yol');
  });

  test('dik yokuş ölçülür', () {
    final o = yoluOrnekle(yol);
    // İlk 300 metrede %12 tırmanış, sonra düz.
    var toplam = 0.0;
    final h = <double>[];
    for (var i = 0; i < o.length; i++) {
      if (i > 0) toplam += metreArasi(o[i - 1], o[i]);
      h.add(toplam <= 300 ? toplam * 0.12 : 36);
    }
    final oz = yokusOzeti(o, h);
    expect(oz.duzMu, isFalse);
    expect(oz.dikYokusMetre, closeTo(300, 60));
    expect(oz.enDikEgim, closeTo(12, 1));
    expect(oz.tirmanis, closeTo(36, 3));
    expect(oz.yazi, contains('dik yokuş'));
  });

  test('en az yokuşlu yol seçilir, çok uzunsa seçilmez', () {
    const dik = YokusOzeti(tirmanis: 40, dikYokusMetre: 300, enDikEgim: 12);
    const duz = YokusOzeti(tirmanis: 5, dikYokusMetre: 0, enDikEgim: 2);
    expect(enAzYokuslu([(1000, dik), (1200, duz)]), 1);
    expect(enAzYokuslu([(1000, dik), (1600, duz)]), 0);
  });

  test('uzun ve hafif yokuşun küçük adımları toplanır', () {
    final o = yoluOrnekle(yol);
    // Her 40 metrede 0,8 m: tek adım 1 metreyi geçmez, toplamı geçer.
    final y = [for (var i = 0; i < o.length; i++) 20 + i * 0.8];
    final oz = yokusOzeti(o, y);
    expect(oz.tirmanis, greaterThan(15));
    expect(oz.duzMu, isFalse);
  });

  test('boş gelen yükseklik ölçümü düşürmez', () {
    expect(boslariDoldur([null, 10, null, 12]), [10, 10, 10, 12]);
    expect(boslariDoldur([null, null]), isNull);
  });

  test('kısa son parçadaki yükseklik oynaması dik yokuş sayılmaz', () {
    final o = [...yoluOrnekle(yol)];
    // Varıştan 1,5 m önce bir nokta daha; orada veri 1,2 m oynuyor.
    final son = o.removeLast();
    o
      ..add(LatLng(son.latitude - 1.5 / 111320, son.longitude))
      ..add(son);
    final h = [for (final _ in o) 20.0];
    h[h.length - 1] = 21.2;
    final oz = yokusOzeti(o, h);
    expect(oz.dikYokusMetre, 0);
    expect(oz.enDikEgim, lessThan(dikEgim));
  });

  test('çok uzun yolda varış noktası kesilmez', () {
    final uzun = [const LatLng(41.0, 29.0), const LatLng(41.2, 29.0)];
    final o = yoluOrnekle(uzun);
    expect(o.length, lessThanOrEqualTo(100));
    expect(o.last, uzun.last);
  });

  test('bina damları düz yolu yokuş göstermez', () {
    final o = yoluOrnekle(yol, aralik: 60);
    // Her dördüncü noktada 6 metrelik bir bina.
    final h = [for (var i = 0; i < o.length; i++) i % 4 == 2 ? 8.0 : 2.0];
    final ham = yokusOzeti(o, h).tirmanis;
    final yumusak = yokusOzeti(o, yukseltiyiYumusat(h)).tirmanis;
    expect(yumusak, lessThan(ham * 0.4));
    expect(yukseltiyiYumusat([1, 9, 1]), [1, 9, 1]);
  });

  test('uzun yolda ara yokuşlar kaybolmaz', () {
    // 20 kilometre; her kilometrede 20 metre çıkılıp inilir.
    final n = [for (var i = 0; i <= 400; i++) LatLng(41 + i * 0.00045, 29)];
    final h = [
      for (var i = 0; i <= 400; i++) (i % 20 < 10 ? i % 20 : 20 - i % 20) * 2.0,
    ];
    final oz = yoldanYokusOzeti(n, h);
    expect(oz.tirmanis, closeTo(400, 30));
    // Tek köşeli uzun parçada da çalışır.
    final iki = yoldanYokusOzeti([n.first, n.last], [0, 100]);
    expect(iki.tirmanis, closeTo(100, 2));
    expect(iki.dikYokusMetre, 0);
  });

  test('en eğimli yerin eğimi ve yolun neresinde olduğu bilinir', () {
    // 2 kilometre; 1,0-1,3 km arası %6, gerisi düz.
    final n = [for (var i = 0; i <= 40; i++) LatLng(41 + i * 0.00045, 29)];
    final h = [for (var i = 0; i <= 40; i++) (i - 20).clamp(0, 6) * 3.0];
    final oz = yoldanYokusOzeti(n, h);
    expect(oz.tepeEgim, closeTo(6, 0.5));
    expect(oz.tepeYeri, inInclusiveRange(980, 1320));
    expect(oz.dikYokusMetre, 0);
    final duz = yoldanYokusOzeti(n, List.filled(41, 5));
    expect(duz.tepeYeri, isNull);
  });

  test('yükseklik servisi uzun yolu 100 noktalık parçalarla sorar; biri '
      'gelmezse hiç yazmaz', () async {
    final sayilar = <int>[];
    var bozuk = false;
    final s = OpenMeteoYukseklik(
      istemci: MockClient((r) async {
        final n = r.url.queryParameters['latitude']!.split(',').length;
        sayilar.add(n);
        if (bozuk && sayilar.length == 2) return http.Response('', 429);
        return http.Response(jsonEncode({'elevation': List.filled(n, 5)}), 200);
      }),
    );
    final n = [for (var i = 0; i < 250; i++) LatLng(41 + i * 0.0005, 29)];
    expect(await s.yukseklikler(n), hasLength(250));
    expect(sayilar, [100, 100, 50]);
    sayilar.clear();
    bozuk = true;
    expect(await s.yukseklikler(n), isNull);
  });

  test('uzun süre saat ve dakikayla yazılır', () {
    expect(dakikaYazisi(42), '42 dk');
    expect(dakikaYazisi(60), '1 sa');
    expect(dakikaYazisi(352), '5 sa 52 dk');
  });

  test('binlerce metre tırmanışa hafif denmez', () {
    const az = YokusOzeti(tirmanis: 40, dikYokusMetre: 0, enDikEgim: 4);
    const cok = YokusOzeti(tirmanis: 5303, dikYokusMetre: 0, enDikEgim: 5);
    expect(az.yazi, startsWith('Hafif yokuş'));
    expect(cok.yazi, startsWith('Yokuşlu'));
  });
}
