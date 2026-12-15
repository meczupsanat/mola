import 'package:flutter_test/flutter_test.dart';
import 'package:mola/servis/mola_sayaci.dart';

void main() {
  late DateTime simdi;
  MolaSayaci sayac() => MolaSayaci(saat: () => simdi);

  setUp(() => simdi = DateTime(2026, 12, 15, 15));

  test('başlamadan 45:00 gösterir', () {
    final s = sayac();
    expect(s.calisiyor, isFalse);
    expect(s.kalanYazisi, '45:00');
  });

  test('zaman ilerledikçe kalan azalır ve 45 dakikada biter', () {
    final s = sayac()..baslat();
    simdi = simdi.add(const Duration(minutes: 10, seconds: 30));
    expect(s.kalanYazisi, '34:30');
    simdi = simdi.add(const Duration(minutes: 40));
    expect(s.bitti, isTrue);
    expect(s.kalanYazisi, '00:00');
  });

  test('duraklatınca süre durur, sürdürünce devam eder', () {
    final s = sayac()..baslat();
    simdi = simdi.add(const Duration(minutes: 5));
    s.duraklat();
    simdi = simdi.add(const Duration(minutes: 20));
    expect(s.kalanYazisi, '40:00');
    s.baslat();
    simdi = simdi.add(const Duration(minutes: 1));
    expect(s.kalanYazisi, '39:00');
  });

  test('sıfırlayınca başa döner', () {
    final s = sayac()..baslat();
    simdi = simdi.add(const Duration(minutes: 5));
    s.sifirla();
    expect(s.calisiyor, isFalse);
    expect(s.kalanYazisi, '45:00');
  });
}
