import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/liste_deposu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('cihaz deposu yazdığını geri okur', () async {
    SharedPreferences.setMockInitialValues({});
    final depo = CihazListeDeposu();
    await depo.yaz('favori', {'kale', 'bedesten'});
    await depo.yaz('istenmeyen', {});
    final okunan = await depo.oku();
    expect(okunan['favori'], ['bedesten', 'kale']);
    expect(okunan['istenmeyen'], isEmpty);
  });
}
