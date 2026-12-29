import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/susma.dart';

void main() {
  final t = DateTime(2026, 12, 19, 14, 20);

  test('1 saat sus bir saat, bugün sus gece yarısına kadar susturur', () {
    expect(susmaBitisi(susBirSaatYuku, t), DateTime(2026, 12, 19, 15, 20));
    expect(susmaBitisi(susBugunYuku, t), DateTime(2026, 12, 20));
    expect(susmaBitisi('oneri', t), isNull);
  });

  test('susma kaydedilir; süre bitince haber yeniden gelir', () async {
    final depo = BellekSusmaDeposu();
    final s = Susma(depo: depo);
    expect(s.susuyorMu(t), isFalse);
    expect(s.uygula(susBirSaatYuku, t), isTrue);
    expect(s.susuyorMu(t.add(const Duration(minutes: 59))), isTrue);
    expect(s.susuyorMu(t.add(const Duration(hours: 1))), isFalse);
    expect(depo.veri, DateTime(2026, 12, 19, 15, 20));
    expect(s.uygula('bilinmeyen', t), isFalse);
  });

  test('arka planda basılan düğme yenileyince okunur', () async {
    final depo = BellekSusmaDeposu();
    final s = Susma(depo: depo);
    depo.veri = DateTime(2026, 12, 20);
    expect(s.susuyorMu(t), isFalse);
    await s.yenile();
    expect(s.susuyorMu(t), isTrue);
    // Eski bir kayıt daha uzun susmayı kısaltmaz.
    depo.veri = DateTime(2026, 12, 19, 15);
    await s.yenile();
    expect(s.bitis, DateTime(2026, 12, 20));
  });

  test('gece 22.00 ile 08.00 arası', () {
    expect(geceMi(DateTime(2026, 12, 19, 7, 59)), isTrue);
    expect(geceMi(DateTime(2026, 12, 19, 8)), isFalse);
    expect(geceMi(DateTime(2026, 12, 19, 21, 59)), isFalse);
    expect(geceMi(DateTime(2026, 12, 19, 22)), isTrue);
  });

  test('dinle ve birak tekrar çağrılabilir', () {
    final s = Susma();
    s.dinle();
    s.dinle();
    s.birak();
    s.birak();
  });
}
