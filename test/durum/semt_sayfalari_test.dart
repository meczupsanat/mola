import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/semt_sayfalari.dart';
import 'package:mola/model/mekan.dart';

Mekan yer(String id) => Mekan(
  id: id,
  ad: id,
  tur: MekanTuru.tarihiAlan,
  konum: const LatLng(41, 29),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  final yerler = [
    for (final id in ['a', 'b', 'c', 'd', 'e']) yer(id),
  ];
  const semtler = {
    'a': ('Balat Mahallesi', 'Fatih'),
    'b': ('Balat Mahallesi', 'Fatih'),
    'c': ('Balat Mahallesi', 'Fatih'),
    'd': ('Moda', 'Kadıköy'),
  };

  test('yalnız gezilmiş semtler, en son gezilen önce, eki atılmış adla', () {
    final zaman = {
      'a': DateTime(2026, 12, 1),
      'd': DateTime(2026, 12, 5),
      'e': DateTime(2026, 12, 9),
    };
    final s = semtSayfalari(
      yerler: yerler,
      ugrama: (id) => zaman[id],
      ugrandiMi: zaman.containsKey,
      semtler: semtler,
    );
    expect([for (final x in s) x.baslik], ['Moda', 'Balat', 'Diğer yerler']);
    final balat = s[1];
    expect(balat.ilce, 'Fatih');
    expect(balat.gezilen.single.id, 'a');
    expect(balat.toplam, 3);
    expect(balat.sayi, '3 yerin 1 tanesi');
    expect(s.first.tamam, isTrue);
  });

  test('hiç uğranmadıysa sayfa yok', () {
    expect(
      semtSayfalari(
        yerler: yerler,
        ugrama: (_) => null,
        ugrandiMi: (_) => false,
        semtler: semtler,
      ),
      isEmpty,
    );
  });
}
