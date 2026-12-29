import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/hareket.dart';

Mekan yer(String id, MekanTuru tur, double lat, {bool kapali = false}) => Mekan(
  id: id,
  ad: id,
  tur: tur,
  konum: LatLng(lat, 37.38),
  ozet: '',
  hikaye: '',
  kaynak: '',
  kapali: kapali,
);

/// Enlemde 0,001 derece yaklaşık 111 metre.
const oturulan = LatLng(37.0, 37.38);

void main() {
  final t0 = DateTime(2026, 12, 16, 14);

  group('Hareketsizlik', () {
    test('1., 2. ve 3. saatte birer haber verir, sonra susar', () {
      final h = Hareketsizlik()..konum(oturulan, t0);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 59))), isNull);
      // 60 m kıpırdamak yerinden kalkmak sayılmaz.
      h.konum(
        const LatLng(37.00054, 37.38),
        t0.add(const Duration(minutes: 30)),
      );
      expect(h.haberSirasi(t0.add(const Duration(hours: 1))), 1);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 90))), isNull);
      expect(h.haberSirasi(t0.add(const Duration(hours: 2))), 2);
      expect(h.haberSirasi(t0.add(const Duration(hours: 3))), 3);
      expect(h.haberSirasi(t0.add(const Duration(hours: 4))), isNull);
      expect(h.haberSirasi(t0.add(const Duration(hours: 6))), isNull);
    });

    test('telefon uyurken eşikler geçtiyse tek haber verir', () {
      final h = Hareketsizlik()..konum(oturulan, t0);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 150))), 2);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 170))), isNull);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 180))), 3);
    });

    test('araca binince oturuş biter, inince baştan sayılır', () {
      final h = Hareketsizlik()..konum(oturulan, t0);
      h.sifirla();
      expect(h.capa, isNull);
      h.konum(oturulan, t0.add(const Duration(minutes: 50)));
      expect(h.haberSirasi(t0.add(const Duration(minutes: 70))), isNull);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 110))), 1);
    });

    test('yerinden kalkınca sayaç baştan başlar', () {
      final h = Hareketsizlik()..konum(oturulan, t0);
      h.konum(const LatLng(37.002, 37.38), t0.add(const Duration(minutes: 50)));
      expect(h.haberSirasi(t0.add(const Duration(minutes: 70))), isNull);
      expect(h.haberSirasi(t0.add(const Duration(minutes: 111))), 1);
    });
  });

  test('bir yerin dibinde beş dakika kalınca uğranmış sayılır', () {
    final kale = yer('kale', MekanTuru.tarihiAlan, 37.0002);
    final u = UgramaIzleyici();
    expect(u.konum(oturulan, t0, [kale]), isEmpty);
    expect(
      u.konum(oturulan, t0.add(const Duration(minutes: 4)), [kale]),
      isEmpty,
    );
    expect(u.konum(oturulan, t0.add(const Duration(minutes: 5)), [kale]), [
      kale,
    ]);
    // Uzaklaşınca süre sıfırlanır.
    final u2 = UgramaIzleyici()..konum(oturulan, t0, [kale]);
    u2.konum(const LatLng(37.01, 37.38), t0.add(const Duration(minutes: 3)), [
      kale,
    ]);
    expect(
      u2.konum(oturulan, t0.add(const Duration(minutes: 6)), [kale]),
      isEmpty,
    );
  });

  group('hareketOnerileri', () {
    final muze1 = yer('muze-yakin', MekanTuru.muze, 37.002);
    final muze2 = yer('muze-uzak', MekanTuru.muze, 37.006);
    final kale = yer('kale', MekanTuru.tarihiAlan, 37.004);
    final lokanta = yer('lokanta', MekanTuru.molaNoktasi, 37.003);
    final kapali = yer(
      'kapali-han',
      MekanTuru.tarihiAlan,
      37.001,
      kapali: true,
    );
    final cokUzak = yer('cok-uzak', MekanTuru.tarihiAlan, 37.03);
    final dibinde = yer('dibinde', MekanTuru.molaNoktasi, 37.0001);
    final hepsi = [muze1, muze2, kale, lokanta, kapali, cokUzak, dibinde];

    test('her türden en yakın biri, yakından uzağa, en fazla üç', () {
      final o = hareketOnerileri(oturulan, hepsi);
      expect(o.map((m) => m.id), ['muze-yakin', 'lokanta', 'kale']);
    });

    test('uğranan, istenmeyen ve kapalı yerler önerilmez', () {
      final o = hareketOnerileri(
        oturulan,
        hepsi,
        ugranan: {'muze-yakin'},
        istenmeyen: {'lokanta'},
      );
      expect(o.map((m) => m.id), ['kale', 'muze-uzak']);
    });

    test('çevrede yer yoksa liste boş', () {
      expect(hareketOnerileri(oturulan, [cokUzak, dibinde]), isEmpty);
    });

    test('sevilen tür ve radardaki yer öne çıkar', () {
      final o = hareketOnerileri(oturulan, hepsi, radar: {'kale'});
      expect(o.first.id, 'kale');
    });
  });

  test('cümleler', () {
    expect(sureYazisi(const Duration(hours: 1, minutes: 2)), '1 saattir');
    expect(
      sureYazisi(const Duration(hours: 2, minutes: 15)),
      '2 saat 15 dakikadır',
    );
    expect(sureYazisi(const Duration(minutes: 45)), '45 dakikadır');
    expect(oneriBasligi(const Duration(hours: 2)), '2 saattir buradasın');
    final kale = yer('Kale', MekanTuru.tarihiAlan, 37.004);
    expect(
      oneriCumlesi(oturulan, [kale]),
      'Kısa bir yürüyüş iyi gelir. 6 dk ötede Kale var. '
      'Gidip gezersen en çok puanı orada kazanırsın.',
    );
    // Elle yazılmış özeti olan yer cümleyi açar; her saat başka yer.
    final sarnic = Mekan(
      id: 'sarnic',
      ad: 'Sarnıç',
      tur: MekanTuru.tarihiAlan,
      konum: const LatLng(37.003, 37.38),
      ozet: '6. yüzyıldan kalma, Medusa başlarıyla bilinen yeraltı sarnıcı.',
      hikaye: '',
      kaynak: '',
    );
    expect(
      oneriCumlesi(oturulan, [sarnic, kale]),
      'Sarnıç: 6. yüzyıldan kalma, Medusa başlarıyla bilinen yeraltı '
      'sarnıcı. 5 dk ötede, yakınında 1 yer daha. Birini seçip gezersen en '
      'çok puanı orada kazanırsın.',
    );
    expect(
      oneriCumlesi(oturulan, [sarnic, kale], sira: 2),
      startsWith('Kısa bir yürüyüş iyi gelir. 6 dk ötede Kale var'),
      reason: 'Kale\'nin özeti yok; genel cümle kalır',
    );
    expect(
      oneriCumlesi(oturulan, [sarnic, kale], sira: 3),
      startsWith('Sarnıç:'),
    );
    expect(sarnic.davetCumlesi, isNotNull);
    expect(kale.davetCumlesi, isNull);
    expect(
      oneriCumlesi(oturulan, []),
      contains('10 dakika yürürsen puan kazanırsın'),
    );
    expect(
      oneriSatiri(oturulan, kale),
      'Kale: 6 dk yürüme · yaklaşık 30 dk gezilir',
    );
  });

  test('saati bilinmeyen çarşı gündüz önerilir, notu yazılır', () {
    const carsi = Mekan(
      id: 'deneme-carsi',
      ad: 'Bakırcılar',
      tur: MekanTuru.carsiPazar,
      konum: LatLng(37.0600, 37.3800),
      ozet: '',
      hikaye: '',
      kaynak: '',
    );
    // Türkiye saatiyle 12:00 ve 22:00.
    expect(carsi.onerilirMi(DateTime.utc(2026, 12, 22, 9)), isTrue);
    expect(carsi.onerilirMi(DateTime.utc(2026, 12, 22, 19)), isFalse);
    expect(
      oneriSatiri(oturulan, carsi),
      contains('saati bilinmiyor, gidersen bize yaz'),
    );
  });
}
