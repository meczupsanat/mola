import 'dart:async';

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

  test('hareketli günde bugünkü puan 30 kayıt sınırına takılmaz', () {
    final simdi = DateTime(2026, 12, 16, 9);
    final p = Puanlar(saat: () => simdi);
    for (var i = 0; i < 40; i++) {
      p.ugrama('Yer $i', mekanId: 'yer-$i');
    }
    expect(p.kayitlar, hasLength(30));
    expect(p.bugunkuPuan, 40 * 50);
  });

  test('okuma bitmeden kazanılan puan eski puanları silmez', () async {
    final depo = _YavasPuanDeposu()
      ..veri = '{"toplam": 900, "metre": 0, "kayitlar": []}';
    final p = Puanlar(depo: depo);
    final okuma = p.yukle();
    p.ugrama('Kale', mekanId: 'kale');
    expect(depo.veri, contains('"toplam": 900'));
    depo.birak();
    await okuma;
    expect(p.toplam, 950);
    final yeni = Puanlar(depo: depo);
    await yeni.yukle();
    expect(yeni.toplam, 950);
  });

  test(
    'aynı gün yürüyüşte bugünkü puan artar ve ilk yürüyüş tek olay üretir',
    () {
      final simdi = DateTime(2026, 12, 29, 10);
      final olaylar = <PuanOlayi>[];
      final p = Puanlar(saat: () => simdi)..olaylar = olaylar.add;
      p.yuruyus(10);
      expect(p.toplam, 1);
      expect(p.bugunkuPuan, 1);
      expect(olaylar, hasLength(1));
      expect(olaylar.first.metre, 10);
      p.yuruyus(490);
      expect(p.toplam, 50);
      expect(p.bugunkuPuan, 50);
      expect(olaylar, hasLength(2));
      expect(olaylar.last.metre, 490);
    },
  );

  test('sifirla yıllık yürüyüş meteresini de temizler', () {
    final simdi = DateTime(2026, 12, 29, 10);
    final p = Puanlar(saat: () => simdi)..yuruyus(500);
    expect(p.yilinMetresi(2026), 500);
    p.sifirla();
    expect(p.yilinMetresi(2026), 0);
    expect(p.bugunkuPuan, 0);
    expect(p.toplam, 0);
  });
}

class _YavasPuanDeposu extends BellekPuanDeposu {
  final _kapi = Completer<void>();
  void birak() => _kapi.complete();

  @override
  Future<String?> oku() async {
    await _kapi.future;
    return super.oku();
  }
}
