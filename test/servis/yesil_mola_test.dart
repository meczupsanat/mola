import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/dil.dart';
import 'package:mola/durum/dinlenme.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/hareket.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

Mekan yer(String id, MekanTuru tur, double lat, double lon) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: LatLng(lat, lon),
  ozet: '',
  hikaye: '',
  kaynak: '',
);

void main() {
  setUp(() => dilAyari.value = Dil.tr);

  // Gülhane çevresi: çay bahçesi parkın 100 m yakınında, öbür park uzakta.
  final cay = yer('cay', MekanTuru.molaNoktasi, 41.0130, 28.9810);
  final park = yer('park', MekanTuru.dogaAlani, 41.0139, 28.9810);
  final uzakPark = yer('uzak-park', MekanTuru.dogaAlani, 41.0160, 28.9810);
  final muze = yer('muze', MekanTuru.tarihiAlan, 41.0110, 28.9790);
  const ben = LatLng(41.0100, 28.9800);

  test('MOLA noktasının 200 m içindeki park eşi olur', () {
    expect(yesilEs(cay, [cay, park, uzakPark])?.id, 'park');
    expect(yesilEs(cay, [cay, uzakPark]), isNull);
    expect(yesilEs(park, [cay, park]), isNull);
  });

  test('eşi olan park ayrıca önerilmez, işletme yerini korur', () {
    final o = hareketOnerileri(ben, [cay, park, muze]);
    expect(o.map((m) => m.id), containsAll(['cay', 'muze']));
    expect(o.map((m) => m.id), isNot(contains('park')));
  });

  test('eşi olmayan park eskisi gibi önerilir', () {
    final o = hareketOnerileri(ben, [cay, uzakPark, muze]);
    expect(o.map((m) => m.id), contains('uzak-park'));
  });

  test('öne çıkan işletmenin cümlesi parkı da anar', () {
    final yesil = yesilEsler([cay], [cay, park]);
    final c = oneriCumlesi(ben, [cay], yesil: yesil);
    expect(c, contains('Yanında park var'));
    expect(
      oneriSatiri(ben, cay, yesil: yesil['cay']),
      contains('yanında park'),
    );
  });

  test('dinlenmede önce MOLA noktası gelir, parkı anılır', () {
    // Gerçek yerler: MSM ve yanındaki Botanik Bahçesi (Gaziantep).
    final msm = pilotMekanlar.firstWhere(
      (m) => m.id == 'mutfak-sanatlari-merkezi',
    );
    final botanik = yer(
      'botanik',
      MekanTuru.dogaAlani,
      msm.konum.latitude + 0.001,
      msm.konum.longitude,
    );
    final yakin = LatLng(msm.konum.latitude - 0.0005, msm.konum.longitude);
    final simdi = DateTime(2026, 6, 3, 12); // Çarşamba öğlen.
    final hepsi = [botanik, msm];
    final yerler = dinlenmeYerleri(yakin, hepsi, simdi: simdi);
    expect(yerler.first.id, msm.id);
    final yesil = yesilEsler(yerler, hepsi, simdi: simdi);
    expect(
      dinlenmeCumlesi(yakin, yerler, yesil: yesil),
      contains('Yanında botanik da var'),
    );
  });
}
