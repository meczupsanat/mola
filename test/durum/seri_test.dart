import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/durum/seri.dart';
import 'package:mola/ekran/sehir_ekrani.dart' show defterOzeti;
import 'package:mola/servis/liste_deposu.dart';

void main() {
  // 16 Aralık 2026 çarşamba.
  final cars = DateTime(2026, 12, 16, 14);

  test('2 km yürünen ya da bir yer gezilen gün seriye sayılır', () {
    final s = Seri();
    s.bugun(cars, metre: 1500, gezilen: 0);
    expect(s.haftalik(cars), 0);
    s.bugun(cars, metre: 2100, gezilen: 0);
    expect(s.haftalik(cars), 1);
    s.bugun(DateTime(2026, 12, 14, 9), metre: 300, gezilen: 1);
    expect(s.hafta(cars), [true, false, true, false, false, false, false]);
    // Önceki pazar başka haftadır; kaçırılan günler hiçbir şeyi silmez.
    s.bugun(DateTime(2026, 12, 13, 9), metre: 5000, gezilen: 0);
    expect(s.haftalik(cars), 2);
    expect(Seri.haftaBasi(DateTime(2026, 12, 20, 23)), DateTime(2026, 12, 14));
  });

  test('akşam özeti 21.00\'den sonra günde bir kez', () {
    final s = Seri();
    expect(s.ozetZamani(DateTime(2026, 12, 16, 20, 59)), isFalse);
    expect(s.ozetZamani(DateTime(2026, 12, 16, 21)), isTrue);
    expect(s.ozetZamani(DateTime(2026, 12, 16, 21, 30)), isFalse);
    expect(s.ozetZamani(DateTime(2026, 12, 17, 21, 1)), isTrue);
  });

  test('seri ve özet günü kaydedilir', () async {
    final depo = BellekSeriDeposu();
    Seri(depo: depo)
      ..bugun(cars, metre: 2500, gezilen: 0)
      ..ozetZamani(DateTime(2026, 12, 16, 21));
    await Future<void>.delayed(Duration.zero);
    final yeni = Seri(depo: depo);
    await yeni.yukle();
    expect(yeni.aktifMi(cars), isTrue);
    expect(yeni.ozetZamani(DateTime(2026, 12, 16, 21, 5)), isFalse);
  });

  test('gün sonu özeti cümlesi', () {
    expect(
      gunSonuOzeti(metre: 4200, gezilen: 2, puan: 650, haftalik: 3),
      'Bugün 4,2 km yürüdün, 2 yer keşfettin ve 650 puan kazandın. '
      'Bu hafta 3/5 gün.',
    );
    expect(
      gunSonuOzeti(metre: 3000, gezilen: 0, puan: 0, haftalik: 5),
      'Bugün 3 km yürüdün. Bu haftanın hedefi tamam.',
    );
    expect(gunSonuOzeti(metre: 40, gezilen: 0, puan: 4, haftalik: 1), isNull);
    expect(kmYazisi(10000), '10');
  });

  test('yerinde dinlenen hikâyeler ve günün uğramaları kaydedilir', () async {
    final depo = BellekListeDeposu();
    final l = Listelerim(depo: depo)
      ..ugrandi('kale', zaman: cars)
      ..ugrandi('han', zaman: DateTime(2026, 12, 15, 10));
    expect(l.gunIcindeUgranan(cars), 1);
    expect(l.yerindeDinlendi('kale', zaman: cars), isTrue);
    expect(l.yerindeDinlendi('kale', zaman: cars), isFalse);
    final yeni = Listelerim(depo: depo);
    await yeni.yukle();
    expect(yeni.yerindeDinlendiMi('kale'), isTrue);
    expect(yeni.yerindeDinlendiMi('han'), isFalse);
  });

  test('şehir defteri özeti', () {
    expect(
      defterOzeti(toplam: 146, gezilen: 12, dinlenen: 5),
      '146 yerin 12 tanesini gezdin · 5 hikâyeyi yerinde dinledin',
    );
    expect(
      defterOzeti(toplam: 146, gezilen: 3, dinlenen: 0),
      '146 yerin 3 tanesini gezdin',
    );
    expect(
      defterOzeti(toplam: 146, gezilen: 0, dinlenen: 0),
      startsWith('Bu şehirde henüz'),
    );
  });

  test('özet bekliyor işaretlemez; gösterilince işaretlenir', () {
    final s = Seri();
    final aksam = DateTime(2026, 12, 16, 21, 10);
    expect(s.ozetBekliyor(aksam), isTrue);
    expect(s.ozetBekliyor(aksam), isTrue);
    expect(s.ozetZamani(aksam), isTrue);
    expect(s.ozetBekliyor(aksam), isFalse);
  });
}
