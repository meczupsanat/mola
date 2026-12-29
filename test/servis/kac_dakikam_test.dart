import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/kac_dakikam.dart';

Mekan _yer(String id, double kuzey, {int gez = 20, bool kapali = false}) =>
    Mekan(
      id: id,
      ad: id,
      tur: MekanTuru.tarihiAlan,
      konum: LatLng(37.0600 + kuzey, 37.3800),
      ozet: '',
      hikaye: '',
      kaynak: '',
      gezmeSuresiDk: gez,
      kapali: kapali,
    );

void main() {
  const bas = LatLng(37.0600, 37.3800);
  final ogle = DateTime.utc(2026, 12, 22, 9);
  // 0.0009 derece kuzey yaklaşık 100 m, 1-2 dk yürüme.
  final yakin = _yer('yakin', 0.0009);
  final orta = _yer('orta', 0.0018);
  final uzak = _yer('uzak', 0.02, gez: 30);

  test('süreye sığan yerler en yakından sırayla gelir', () {
    final r = dakikaRotasi(bas, [uzak, orta, yakin], 60, simdi: ogle);
    expect(r.map((m) => m.id), ['yakin', 'orta']);
    expect(dakikaRotasiSuresi(bas, r), lessThanOrEqualTo(60));
  });

  test('kısa sürede yalnız bir yer sığar', () {
    final r = dakikaRotasi(bas, [yakin, orta], 25, simdi: ogle);
    expect(r.map((m) => m.id), ['yakin']);
  });

  test('kapalı, uğranmış ve istenmeyen yer alınmaz', () {
    final kapali = _yer('kapali', 0.0005, kapali: true);
    final r = dakikaRotasi(
      bas,
      [kapali, yakin, orta],
      60,
      simdi: ogle,
      ugranan: {'yakin'},
      istenmeyen: {'orta'},
    );
    expect(r, isEmpty);
  });

  test('hiçbir yer sığmazsa boş döner', () {
    expect(dakikaRotasi(bas, [uzak], 15, simdi: ogle), isEmpty);
  });

  test('15 dakikalık rotada yakındaki açık hava yeri sığar', () {
    const seyir = Mekan(
      id: 'seyir',
      ad: 'Seyir Terası',
      tur: MekanTuru.seyirNoktasi,
      konum: LatLng(37.0609, 37.3800),
      ozet: '',
      hikaye: '',
      kaynak: '',
    );
    const acikAlan = Mekan(
      id: 'alan',
      ad: 'Eski Meydan',
      tur: MekanTuru.tarihiAlan,
      konum: LatLng(37.0609, 37.3800),
      ozet: '',
      hikaye: '',
      kaynak: '',
    );
    final r1 = dakikaRotasi(bas, [seyir], 15, simdi: ogle);
    expect(r1.map((m) => m.id), ['seyir']);
    expect(dakikaRotasiSuresi(bas, r1, hedefDakika: 15), lessThanOrEqualTo(15));
    final r2 = dakikaRotasi(bas, [acikAlan], 15, simdi: ogle);
    expect(r2.map((m) => m.id), ['alan']);
    expect(dakikaRotasiSuresi(bas, r2, hedefDakika: 15), lessThanOrEqualTo(15));
  });
}
