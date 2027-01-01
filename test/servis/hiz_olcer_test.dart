import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/hiz_olcer.dart';

void main() {
  test('hareket sürerken kare sayısı ölçülür, ara verilince baştan', () {
    final o = HizOlcer()..baglama = 1;
    o.kareBitti(0, 10000);
    expect(o.kare, isNull);
    o.degistir();
    var t = 0;
    void oynat(int araMs, int adet) {
      for (var i = 0; i < adet; i++) {
        t += araMs * 1000;
        o.kareBitti(t - 12000, t);
      }
    }

    oynat(20, 60);
    expect(o.kare, 50);
    expect(o.sureMs, 12);
    t += 5000000; // Harita durdu; bu ara yavaşlık sayılmaz.
    oynat(40, 30);
    expect(o.kare, 25);
    expect(o.enAz, 25);
    o.pin = 74;
    expect(o.yazi, '25 kare/sn · en az 25 · 12 ms · bağlama 1\npin 74');
    // Eski yavaşlık on ölçüm sonra unutulur.
    oynat(10, 1200);
    expect(o.enAz, 100);
    o.degistir();
    expect(o.acik, isFalse);
    expect(o.kare, isNull);
  });
}
