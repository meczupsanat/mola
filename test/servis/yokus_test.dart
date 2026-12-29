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
}
