import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/servis/seslendirici.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('ses dili metne ve uygulama diline göre seçilir', () {
    dilAyari.value = Dil.tr;
    expect(sesDili('100 metre sonra sağa dön'), 'tr-TR');
    dilAyari.value = Dil.en;
    expect(sesDili('Turn right in 100 metres'), 'en-US');
    dilAyari.value = Dil.ar;
    expect(sesDili('انعطف يمينًا بعد ١٠٠ متر'), 'ar-SA');
    // Arapçada çevirisi olmayan cümle İngilizce okunur.
    expect(sesDili('Turn right'), 'en-US');
  });
}
