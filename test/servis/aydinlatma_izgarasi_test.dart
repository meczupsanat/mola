import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/guvenlik.dart';

void main() {
  // 3 kolon, 2 satır; hücreler 0,01 derece.
  AydinlatmaIzgarasi izgara({
    Set<int> acik = const {},
    Set<int> kapali = const {},
  }) => AydinlatmaIzgarasi(
    guney: 41,
    bati: 29,
    dla: 0.01,
    dlo: 0.01,
    kolon: 3,
    satir: 2,
    acik: acik,
    kapali: kapali,
  );

  test(
    'karanlık hücre, yanındaki aydınlık hücre yüzünden aydınlık sayılmaz',
    () {
      final i = izgara(acik: {1}, kapali: {0});
      expect(i.durum(const LatLng(41.005, 29.005)), isFalse);
    },
  );

  test('kenar hücrede komşu alt satırın başına kaymaz', () {
    // Hücre 3 alt satırın başı (1,0) ve aydınlık; (0,2) hücresinin komşusu
    // değil.
    final i = izgara(acik: {3});
    expect(i.durum(const LatLng(41.005, 29.025)), isNull);
  });

  test('ızgaranın üstündeki nokta kayıt dışı', () {
    final i = izgara(acik: {0, 1, 2, 3, 4, 5});
    expect(i.durum(const LatLng(41.05, 29.005)), isNull);
  });
}
