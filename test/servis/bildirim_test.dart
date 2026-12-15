import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/bildirim.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('aynı yerin haberi günde bir kez verilir', () async {
    final g = BellekHaberGunlugu();
    final sabah = DateTime(2026, 12, 15, 9);
    expect(await g.bugunIlkMi('kale', sabah), isTrue);
    expect(
      await g.bugunIlkMi('kale', sabah.add(const Duration(hours: 5))),
      isFalse,
    );
    expect(await g.bugunIlkMi('bedesten', sabah), isTrue);
    expect(await g.bugunIlkMi('kale', DateTime(2026, 12, 16, 8)), isTrue);
  });

  test('cihaz günlüğü uygulama yeniden açılınca da hatırlar', () async {
    SharedPreferences.setMockInitialValues({});
    final gun = DateTime(2026, 12, 15, 10);
    expect(await CihazHaberGunlugu().bugunIlkMi('kale', gun), isTrue);
    expect(await CihazHaberGunlugu().bugunIlkMi('kale', gun), isFalse);
  });
}
