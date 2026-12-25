import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/damga.dart';
import 'package:mola/model/mekan.dart';

Mekan _yer(String id, String ad, MekanTuru tur, {bool kapali = false}) => Mekan(
  id: id,
  ad: ad,
  tur: tur,
  konum: const LatLng(37.06, 37.38),
  ozet: '',
  hikaye: '',
  kaynak: '',
  kapali: kapali,
);

void main() {
  test('tarihî yerler adlarına göre setlenir', () {
    expect(
      damgaSetiAnahtari(_yer('a', 'Bayazhan', MekanTuru.tarihiAlan)),
      'hanlar',
    );
    expect(
      damgaSetiAnahtari(_yer('b', 'Tuz Hanı', MekanTuru.tarihiAlan)),
      'hanlar',
    );
    expect(
      damgaSetiAnahtari(
        _yer('c', 'Şeyh Fethullah Camii', MekanTuru.tarihiAlan),
      ),
      'camiler',
    );
    expect(
      damgaSetiAnahtari(_yer('d', 'Naib Hamamı', MekanTuru.tarihiAlan)),
      'hamamlar',
    );
    expect(
      damgaSetiAnahtari(_yer('e', 'Gaziantep Kalesi', MekanTuru.tarihiAlan)),
      'kaleler',
    );
    expect(
      damgaSetiAnahtari(_yer('f', 'Zeugma Mozaik Müzesi', MekanTuru.muze)),
      'muzeler',
    );
    expect(
      damgaSetiAnahtari(_yer('g', 'Dülük Baba Tepesi', MekanTuru.tarihiAlan)),
      isNull,
    );
    expect(
      damgaSetiAnahtari(
        _yer('h', 'Kapalı Han', MekanTuru.tarihiAlan, kapali: true),
      ),
      isNull,
    );
  });

  test(
    'üçten az yeri olan konu set olmaz, kalabalık set 10 damgayla biter',
    () {
      final hanlar = [
        for (var i = 0; i < 4; i++)
          _yer('han$i', 'Han $i', MekanTuru.tarihiAlan),
      ];
      final camiler = [
        for (var i = 0; i < 14; i++)
          _yer('cami$i', 'Cami $i', MekanTuru.tarihiAlan),
      ];
      final hamamlar = [
        for (var i = 0; i < 2; i++)
          _yer('hamam$i', 'Hamam $i', MekanTuru.tarihiAlan),
      ];
      final setler = damgaSetleri(
        [...hanlar, ...camiler, ...hamamlar],
        {'han0', 'han1', 'han2', 'han3', 'cami0'},
      );
      expect(setler.map((s) => s.anahtar), ['hanlar', 'camiler']);
      expect(setler.first.tamam, isTrue);
      expect(setler.last.hedef, 10);
      expect(setler.last.damgalar.length, 1);
      expect(setler.last.tamam, isFalse);
    },
  );
}
