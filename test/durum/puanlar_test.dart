import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/puanlar.dart';

void main() {
  test('yürüyüş, uğrama ve öneri puanı; aynı günün yürüyüşü tek kayıt', () {
    var simdi = DateTime(2026, 12, 16, 14);
    final p = Puanlar(saat: () => simdi);
    p.yuruyus(25);
    p.yuruyus(7);
    expect(p.toplam, 3);
    expect(p.kayitlar, hasLength(1));
    p.ugrama('Gaziantep Kalesi');
    p.yuruyus(100);
    expect(p.toplam, 3 + 50 + 10);
    // Uğramadan sonra yürüyüş yeni bir kayıt açar.
    expect(p.kayitlar.map((k) => k.tur), [
      PuanTuru.yuruyus,
      PuanTuru.ugrama,
      PuanTuru.yuruyus,
    ]);
    simdi = DateTime(2026, 12, 17, 9);
    p.kalkis(100);
    p.hizliKalkis(50);
    p.kesif('Bayazhan', 300);
    expect(p.toplam, 63 + 450);
    expect(p.kayitlar.first.yazi, 'Keşif: Bayazhan');
    expect(p.kayitlar[1].yazi, 'Hemen kalktın');
    expect(p.kayitlar[2].yazi, 'Mola yürüyüşü');
  });

  test('puanlar kaydedilir ve geri okunur', () async {
    final depo = BellekPuanDeposu();
    final p = Puanlar(depo: depo)
      ..yuruyus(55)
      ..ugrama('Bayazhan');
    await Future<void>.delayed(Duration.zero);
    final yeni = Puanlar(depo: depo);
    await yeni.yukle();
    expect(yeni.toplam, p.toplam);
    expect(yeni.yuruyusMetresi, 55);
    expect(yeni.kayitlar.map((k) => k.yazi), ['Bayazhan', 'Yürüyüş']);
    // Kalan 5 metre kaybolmaz.
    yeni.yuruyus(5);
    expect(yeni.toplam, p.toplam + 1);
  });

  test('bugünün yürüyüşü gün değişince sıfırlanır, kilo kaydedilir', () async {
    var simdi = DateTime(2026, 12, 16, 10);
    final depo = BellekPuanDeposu();
    final p = Puanlar(depo: depo, saat: () => simdi)
      ..yuruyus(1200)
      ..kiloAyarla(80);
    expect(p.bugunkuMetre, 1200);
    final q = Puanlar(depo: depo, saat: () => simdi);
    await q.yukle();
    expect(q.bugunkuMetre, 1200);
    expect(q.kilo, 80);
    simdi = DateTime(2026, 12, 17, 8);
    expect(q.bugunkuMetre, 0);
    q.yuruyus(300);
    expect(q.bugunkuMetre, 300);
    q.kiloAyarla(null);
    expect(q.kilo, isNull);
  });

  test('aynı yere ikinci uğrama puan getirmez', () {
    final p = Puanlar();
    expect(p.ugrama('Kale', mekanId: 'kale'), isTrue);
    expect(p.ugrama('Kale', mekanId: 'kale'), isFalse);
    expect(p.toplam, Puanlar.ugramaPuani);
  });

  test('10 metrenin altındaki yürüyüş de kaydedilir', () async {
    final depo = BellekPuanDeposu();
    Puanlar(depo: depo).yuruyus(6);
    final q = Puanlar(depo: depo);
    await q.yukle();
    expect(q.yuruyusMetresi, 6);
  });

  test('damga seti puanı set başına bir kez', () {
    final p = Puanlar();
    expect(p.damgaSeti('gaziantep:hanlar', 'Hanlar'), isTrue);
    expect(p.toplam, Puanlar.damgaSetiPuani);
    expect(p.damgaSeti('gaziantep:hanlar', 'Hanlar'), isFalse);
    expect(p.damgaSeti('istanbul:hanlar', 'Hanlar'), isTrue);
    expect(p.toplam, 2 * Puanlar.damgaSetiPuani);
    expect(p.kayitlar.first.tur, PuanTuru.damgaSeti);
  });
}
