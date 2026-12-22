import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  group('bakmaAyrintisi', () {
    test('gözle görülen ayrıntıyı anlatan cümleyi seçer', () {
      const metin =
          'Cami 1550 yılında yaptırıldı ve uzun yıllar mahallenin merkezi oldu. '
          'Avluya girince mermer şadırvana bak, sonra kapının üstündeki kitabeyi ara. '
          'Mahalle bugün de kalabalık.';
      expect(
        bakmaAyrintisi(metin),
        'Avluya girince mermer şadırvana bak, sonra kapının üstündeki kitabeyi ara.',
      );
    });

    test('artık orada olmayanı anlatan cümleyi almaz', () {
      const metin =
          'Fresklerle birlikte mozaik de duvardan alınıp müzeye götürüldü. '
          'Tuz Hanı\'nın kapısında bir kitabe yok, vakfiyesi de bugüne ulaşmamış.';
      expect(bakmaAyrintisi(metin), isNull);
    });

    test('kelime içindeki benzer harfleri ayrıntı saymaz', () {
      const metin =
          'Boğaz\'ın Marmara\'ya açıldığı noktada, parkın ucunda bir heykel var.';
      expect(bakmaAyrintisi(metin), isNull);
    });

    test('geçmişte kalan olayı anlatan cümleyi almaz', () {
      const metin =
          '1900 yılında kuzey avludaki kubbe çöktü ve yapılar zarar gördü.';
      expect(bakmaAyrintisi(metin), isNull);
    });
  });

  group('YavasBakmaIzleyici', () {
    final kale = ornekMekanlar.firstWhere((m) => m.id == 'gaziantep-kalesi');
    final t0 = DateTime(2026, 12, 22, 10);

    test('yerde iki dakika kalınca yeri bir kez döner', () {
      final iz = YavasBakmaIzleyici();
      expect(iz.konum(kale.konum, t0, [kale]), isEmpty);
      expect(
        iz.konum(kale.konum, t0.add(const Duration(minutes: 1)), [kale]),
        isEmpty,
      );
      expect(iz.konum(kale.konum, t0.add(const Duration(minutes: 2)), [kale]), [
        kale,
      ]);
      expect(
        iz.konum(kale.konum, t0.add(const Duration(minutes: 5)), [kale]),
        isEmpty,
      );
    });

    test('uzaklaşınca süre baştan sayılır', () {
      final iz = YavasBakmaIzleyici();
      const uzak = LatLng(37.08, 37.39);
      iz.konum(kale.konum, t0, [kale]);
      iz.konum(uzak, t0.add(const Duration(minutes: 1)), [kale]);
      expect(
        iz.konum(kale.konum, t0.add(const Duration(minutes: 2)), [kale]),
        isEmpty,
      );
      expect(iz.konum(kale.konum, t0.add(const Duration(minutes: 4)), [kale]), [
        kale,
      ]);
    });
  });
}
