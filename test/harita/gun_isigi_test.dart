import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/gun_isigi.dart';

void main() {
  // İstanbul, Sultanahmet.
  const enlem = 41.0082, boylam = 28.9784;

  test('İstanbul kış gününde güneş saatleri gerçeğe yakın', () {
    final s = gunesSaatleri(DateTime.utc(2026, 12, 18, 12), enlem, boylam)!;
    // 18 Aralık: doğuş ~08:23, batış ~17:38 (UTC+3; güneş öğlesi ~13:00).
    expect(s.dogus.hour, 5);
    expect(s.dogus.minute, inInclusiveRange(10, 30));
    expect(s.batis.hour, 14);
    expect(s.batis.minute, inInclusiveRange(27, 47));
  });

  test('yazın gün uzun', () {
    final s = gunesSaatleri(DateTime.utc(2026, 6, 21, 12), enlem, boylam)!;
    // 21 Haziran: gün yaklaşık 15 saat.
    expect(s.batis.difference(s.dogus).inMinutes, inInclusiveRange(890, 920));
  });

  GunIsigi saatte(int saat, int dk, {int ay = 12, int gun = 18}) =>
      gunIsigi(DateTime.utc(2026, ay, gun, saat - 3, dk), enlem, boylam);

  test('saate göre ışık: şafak, gündüz, akşam, gece', () {
    expect(saatte(3, 0), GunIsigi.gece);
    expect(saatte(8, 20), GunIsigi.safak);
    expect(saatte(12, 0), GunIsigi.gunduz);
    expect(saatte(16, 40), GunIsigi.gunduz);
    expect(saatte(17, 40), GunIsigi.aksam);
    expect(saatte(19, 0), GunIsigi.gece);
    // Yazın akşam 18.30 hâlâ gündüz.
    expect(saatte(18, 30, ay: 6, gun: 21), GunIsigi.gunduz);
  });

  test('kutup gecesinde ve gününde çökmez', () {
    expect(gunIsigi(DateTime.utc(2026, 12, 21, 12), 78.2, 15.6), GunIsigi.gece);
    expect(gunIsigi(DateTime.utc(2026, 6, 21, 0), 78.2, 15.6), GunIsigi.gunduz);
  });

  test('gündüz yolları açık, gece koyu', () {
    expect(yolRenkleri(GunIsigi.gunduz)['colorRoads'], '#DADDE1');
    expect(yolRenkleri(GunIsigi.gece)['colorRoads'], '#34467A');
  });
}
