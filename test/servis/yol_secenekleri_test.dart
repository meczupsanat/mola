import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/yokus.dart';
import 'package:mola/servis/yol_secenekleri.dart';
import 'package:mola/servis/yol_servisi.dart';

LatLng _n(double dogu, double kuzey) =>
    LatLng(37 + kuzey / 111320, 37 + dogu / 88900);

Yol _yol(double metre, {double? tirmanis, double dik = 0}) => Yol(
  noktalar: [_n(0, 0), _n(metre, 0)],
  metre: metre,
  saniye: metre / 1.3,
  yokus: tirmanis == null
      ? null
      : YokusOzeti(tirmanis: tirmanis, dikYokusMetre: dik, enDikEgim: 5),
);

void main() {
  test('tek yolun ayırt edici özelliği yoktur', () {
    expect(yolOzellikleri([_yol(500)], [null]), [YolOzelligi.yok]);
    expect(yolOzellikleri([], []), isEmpty);
  });

  test('en kısa, en düz ve en aydınlık yollar ayrılır', () {
    expect(
      yolOzellikleri(
        [
          _yol(900, tirmanis: 30, dik: 80),
          _yol(1000, tirmanis: 5),
          _yol(1100, tirmanis: 28, dik: 60),
        ],
        [0.5, 0.5, 0.9],
      ),
      [YolOzelligi.enKisa, YolOzelligi.enDuz, YolOzelligi.enAydinlik],
    );
  });

  test('ölçülmeyen yol varken üstünlük söylenmez', () {
    expect(yolOzellikleri([_yol(900), _yol(1000, tirmanis: 2)], [null, 0.9]), [
      YolOzelligi.enKisa,
      YolOzelligi.yok,
    ]);
  });

  test('küçük fark üstünlük sayılmaz', () {
    expect(
      yolOzellikleri(
        [_yol(900, tirmanis: 12), _yol(1000, tirmanis: 10)],
        [0.80, 0.83],
      ),
      [YolOzelligi.enKisa, YolOzelligi.yok],
    );
  });

  test('balon, yolun öbür yoldan ayrıldığı yerde durur', () {
    // İlk yarı ortak; sonra biri kuzeyden, öbürü düz gider.
    final duz = Yol(
      noktalar: [_n(0, 0), _n(1000, 0)],
      metre: 1000,
      saniye: 800,
    );
    final kuzey = Yol(
      noktalar: [_n(0, 0), _n(500, 0), _n(700, 200), _n(1000, 0)],
      metre: 1150,
      saniye: 900,
    );
    final p = balonYerleri([duz, kuzey])[1];
    expect(cizgiyeUzaklik(p, duz.noktalar).metre, greaterThan(120));
    expect(cizgiyeUzaklik(p, kuzey.noktalar).metre, lessThan(1));
  });

  test('başka yol yoksa balon yolun ortasındadır; bozuk yolda çökmez', () {
    final y = _yol(1000);
    expect(metreArasi(balonYerleri([y]).single, _n(500, 0)), lessThan(3));
    final bozuk = Yol(noktalar: [_n(0, 0), _n(0, 0)], metre: 0, saniye: 0);
    expect(balonYerleri([bozuk, y]).first, _n(0, 0));
  });

  test('birbirine yakın giden yolların şeritleri yol boyunca aralanır', () {
    Yol y(double kuzey) => Yol(
      noktalar: [_n(0, 0), _n(50000, kuzey), _n(100000, 0)],
      metre: 100000,
      saniye: 80000,
    );
    final p = balonYerleri([y(0), y(300), y(600)]);
    for (var i = 0; i < 3; i++) {
      for (var j = 0; j < i; j++) {
        expect(metreArasi(p[i], p[j]), greaterThan(15000));
      }
    }
  });

  test('haritada çizgiye dokununca o yol seçilir', () {
    Yol yol(double kuzey) => Yol(
      noktalar: [_n(0, 0), _n(200, kuzey), _n(800, kuzey), _n(1000, 0)],
      metre: 1000,
      saniye: 700,
    );
    final yollar = [yol(0), yol(300)];
    int? dokun(LatLng k, {int secili = 0}) =>
        dokunulanYol(yollar, k, secili: secili, esik: 40);
    expect(dokun(_n(500, 280)), 1);
    expect(dokun(_n(500, 10)), isNull); // seçili yolun kendisi
    expect(dokun(_n(500, 10), secili: 1), 0);
    expect(dokun(_n(500, 150)), isNull); // ikisine de uzak
    expect(dokun(_n(1, 1), secili: 1), isNull); // ortak başlangıç
    expect(dokunulanYol([yol(0)], _n(0, 0), secili: 0, esik: 40), isNull);
  });

  test('vapurla çok daha az giden yol öyle adlandırılır', () {
    Yol yol(double metre, double vapur) => Yol(
      noktalar: [_n(0, 0), _n(metre, 0)],
      metre: metre,
      saniye: metre,
      vapurlar: [VapurParcasi(ad: '', bas: 0, son: 1, metre: vapur)],
    );
    expect(
      yolOzellikleri([yol(60000, 1600), yol(50000, 26000)], [null, null]),
      [YolOzelligi.enAzVapur, YolOzelligi.enKisa],
    );
  });
}
