import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/sehrin_nabzi.dart';

import '../yolculuk/sahte_sunucu.dart';

Map<String, dynamic> not(int id, DateTime zaman, {int yanlis = 0}) => {
  'id': id,
  'sehir': 'mersin',
  'yer_adi': 'Yer $id',
  'enlem': 36.8,
  'boylam': 34.6,
  'metin': 'Not $id',
  'olusturma': zaman.toUtc().toIso8601String(),
  'tesekkur': 0,
  'yanlis': yanlis,
};

void main() {
  test('yeni not varken canlı; balonlar en fazla üç, sonra solar', () async {
    {
      final simdi = DateTime(2027, 1, 9, 12);
      var saat = simdi;
      final sahte = SahteSupabase();
      for (var i = 1; i <= 5; i++) {
        sahte.notlar.add(not(i, simdi.subtract(Duration(minutes: i))));
      }
      sahte.notlar.add(not(9, simdi, yanlis: 3)); // solmuş not balon olmaz
      final n = SehrinNabzi(
        sunucu: sahte.sunucu(),
        saat: () => saat,
        balonSuresi: const Duration(milliseconds: 50),
      );
      n.sehriSec('mersin');
      await pumpEventQueue();
      expect(n.notlar, hasLength(6));
      expect(n.canli, isTrue);
      expect(n.balonlar.map((x) => x.id), [1, 2, 3]);

      // Açılan balon süre geçse de kalır.
      n.ac(2);
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(n.balonlar.map((x) => x.id), [2]);
      n.ac(2);
      expect(n.balonlar, isEmpty);

      // Yarım saat geçince küre sakinleşir.
      saat = simdi.add(const Duration(minutes: 40));
      expect(n.canli, isFalse);

      n.guncelle(n.notlar.first.tepkiyle(tesekkurEtti: true));
      expect(n.notlar.first.tesekkur, 1);
      n.dispose();
    }
  });

  test('başka şehre geçince eski notlar silinir', () async {
    {
      final sahte = SahteSupabase();
      sahte.notlar.add(not(1, DateTime(2027, 1, 9, 12)));
      final n = SehrinNabzi(
        sunucu: sahte.sunucu(),
        saat: () => DateTime(2027, 1, 9, 12),
      );
      n.sehriSec('mersin');
      await pumpEventQueue();
      expect(n.notlar, hasLength(1));
      n.sehriSec('istanbul');
      expect(n.notlar, isEmpty);
      expect(n.acik, isNull);
      n.dispose();
    }
  });
}
