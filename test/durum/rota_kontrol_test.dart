import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/rota_kontrol.dart';
import 'package:mola/servis/yokus.dart';
import 'package:mola/servis/yol_servisi.dart';
import 'package:mola/servis/yol_tarifi.dart';

class _BekleyenYol extends YolServisi {
  final istekler = <Completer<Yol?>>[];

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) {
    final c = Completer<Yol?>();
    istekler.add(c);
    return c.future;
  }
}

/// İki yol verir: ilki kısa ama yokuşlu (doğuya), ikincisi biraz uzun düz.
class _IkiYol extends YolServisi {
  _IkiYol(this.dik, this.duz);
  final Yol dik, duz;

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async => dik;

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async => [
    dik,
    duz,
  ];
}

class _YollarServisi extends YolServisi {
  _YollarServisi(this.yollar);
  final List<Yol> yollar;

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async => yollar.first;

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) async =>
      yollar;
}

/// Doğuya gidildikçe yükselen arazi: boylamla artan yükseklik.
class _EgimliArazi implements YukseklikServisi {
  @override
  Future<List<double>?> yukseklikler(List<LatLng> n) async => [
    for (final x in n) (x.longitude - 37.38) * 12000,
  ];
}

/// Kaç nokta sorulduğunu sayan düz arazi.
class _SayanArazi implements YukseklikServisi {
  final sayilar = <int>[];
  @override
  Future<List<double>?> yukseklikler(List<LatLng> n) async {
    sayilar.add(n.length);
    return List.filled(n.length, 10);
  }
}

/// Her iki nokta arasına düz yol; sorulanları saklar.
class _DuzYol extends YolServisi {
  final sorulan = <(LatLng, LatLng)>[];

  /// Bu noktaya yol yok.
  LatLng? kapali;

  @override
  Future<List<Adres>> adresAra(String sorgu, {LatLng? yakin}) async => [];

  @override
  Future<Yol?> yolBul(LatLng a, LatLng b, UlasimTuru tur) async {
    sorulan.add((a, b));
    if (a == kapali || b == kapali) return null;
    return Yol(
      noktalar: [a, b],
      metre: 100,
      saniye: 80,
      adimlar: [
        YolAdimi(komut: 'Yola çık', metre: 100, konum: a, tur: 'depart'),
        YolAdimi(komut: 'Vardın', metre: 0, konum: b, tur: 'arrive'),
      ],
      vapurlar: const [VapurParcasi(ad: 'Hat', bas: 0, son: 1, metre: 100)],
    );
  }
}

void main() {
  const a = LatLng(37.0600, 37.3800);
  const b = LatLng(37.0620, 37.3820);
  const hedef = RotaHedefi(ad: 'Kale', konum: b);
  const yol = Yol(noktalar: [a, b], metre: 280, saniye: 240);

  test('yol bulununca rota hazır olur, tarif başlatılabilir', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    final gelecek = rota.basla(hedef, baslangic: a, uzun: false);
    expect(rota.araniyor, isTrue);
    servis.istekler.single.complete(yol);
    expect(await gelecek, same(yol));
    expect(rota.araniyor, isFalse);
    expect(rota.tarifeBasla(), isTrue);
    expect(rota.tarif, isNotNull);
  });

  test('eskiyen arama sonucu yeni hedefin üstüne yazılmaz', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    final ilk = rota.basla(hedef, baslangic: a, uzun: false);
    const yeni = RotaHedefi(ad: 'Müze', konum: a);
    unawaited(rota.basla(yeni, baslangic: b, uzun: false));
    servis.istekler.first.complete(yol);
    expect(await ilk, isNull);
    expect(rota.hedef, same(yeni));
    expect(rota.yol, isNull);
  });

  test('uzak hedefte yol aranmaz, dış harita önerilir', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    expect(await rota.basla(hedef, baslangic: a, uzun: true), isNull);
    expect(rota.uzunOneri, isTrue);
    expect(servis.istekler, isEmpty);
  });

  test('hedefe 25 metre kalınca tarif varışla biter', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    final g = rota.basla(hedef, baslangic: a, uzun: false);
    servis.istekler.single.complete(yol);
    await g;
    rota.tarifeBasla();
    expect(rota.konum(a)?.varildi, isFalse);
    final varis = rota.konum(const LatLng(37.06201, 37.38201));
    expect(varis?.varildi, isTrue);
    expect(varis?.varisSozu, contains('Kale'));
    expect(rota.tarifiBitir(), isTrue);
    expect(rota.konum(a), isNull);
  });

  test('kapatılınca arama sonucu sessizce atılır', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    final g = rota.basla(hedef, baslangic: a, uzun: false);
    rota.dispose();
    servis.istekler.single.complete(yol);
    expect(await g, isNull);
  });

  test('hedefiBirak ve kapat açık tarifi de temizler', () async {
    final servis = _BekleyenYol();
    final rota = RotaKontrol(servis: servis);
    final g = rota.basla(hedef, baslangic: a, uzun: false);
    servis.istekler.single.complete(yol);
    await g;
    rota.tarifeBasla();
    expect(rota.tarif, isNotNull);
    rota.hedefiBirak();
    expect(rota.tarif, isNull);
    expect(rota.tarifSerbest, isFalse);

    final g2 = rota.basla(hedef, baslangic: a, uzun: false);
    servis.istekler.last.complete(yol);
    await g2;
    rota.tarifeBasla();
    expect(rota.tarif, isNotNull);
    rota.kapat();
    expect(rota.tarif, isNull);
    expect(rota.tarifSerbest, isFalse);
  });

  group('yokuş', () {
    const bas = LatLng(37.0600, 37.3800);
    const son = LatLng(37.0600, 37.3840);
    const dik = Yol(noktalar: [bas, son], metre: 360, saniye: 300);
    const duz = Yol(
      noktalar: [bas, LatLng(37.0630, 37.3800), LatLng(37.0630, 37.3801)],
      metre: 420,
      saniye: 360,
    );

    test('yürüyüş yolunun yokuşu ölçülür', () async {
      final rota = RotaKontrol(
        servis: _IkiYol(dik, duz),
        yukseklik: _EgimliArazi(),
      );
      final y = await rota.basla(
        const RotaHedefi(ad: 'Tepe', konum: son),
        baslangic: bas,
        uzun: false,
      );
      expect(y?.yokus, isNotNull);
      expect(y!.yokus!.duzMu, isFalse);
      expect(rota.yol?.yokus, isNotNull);
    });

    test('Yokuşlardan kaçın seçiliyse düz yol seçilir', () async {
      final rota = RotaKontrol(
        servis: _IkiYol(dik, duz),
        yukseklik: _EgimliArazi(),
        yokussuzMu: () => true,
      );
      final y = await rota.basla(
        const RotaHedefi(ad: 'Tepe', konum: son),
        baslangic: bas,
        uzun: false,
      );
      expect(y?.metre, 420);
      expect(y?.yokus?.duzMu, isTrue);
    });

    test(
      'Yokuşlardan kaçın açıkken akşam düz yolların en aydınlığı seçilir',
      () async {
        const aydinlik = Yol(
          noktalar: [bas, LatLng(37.0640, 37.3800), LatLng(37.0640, 37.3801)],
          metre: 440,
          saniye: 380,
        );
        final rota = RotaKontrol(
          servis: _YollarServisi([dik, duz, aydinlik]),
          yukseklik: _EgimliArazi(),
          yokussuzMu: () => true,
          aydinlikOrani: (y) => y.metre == 440 ? 0.9 : 0.3,
        );
        final y = await rota.basla(
          const RotaHedefi(ad: 'Tepe', konum: son),
          baslangic: bas,
          uzun: false,
        );
        expect(y?.metre, 440);
        expect(y?.yokus?.duzMu, isTrue);
      },
    );
  });

  group('birden çok yol', () {
    const uzun = Yol(noktalar: [a, b], metre: 400, saniye: 320);
    late _SayanServis servis;
    late RotaKontrol rota;

    setUp(() async {
      servis = _SayanServis([yol, uzun, uzun, uzun]);
      rota = RotaKontrol(servis: servis);
      await rota.basla(hedef, baslangic: a, uzun: false);
      await pumpEventQueue();
    });

    test('en çok üç yol gösterilir ve dokunulan seçilir', () {
      expect(rota.secenekler, hasLength(3));
      expect(rota.yol, same(yol));
      final nesil = rota.yolNesli;
      rota.yolSec(1);
      expect(rota.yol!.metre, 400);
      rota.yolSec(7);
      rota.yolSec(-1);
      expect(rota.yol!.metre, 400);
      // Seçim değişince harita yeniden sığdırılmaz.
      expect(rota.yolNesli, nesil);
    });

    test('öbür türlerin süresi hazır durur; tür değişince yol yeniden '
        'sorulmaz', () async {
      for (final t in UlasimTuru.values) {
        expect(rota.dakika(t), isNotNull, reason: t.name);
      }
      final once = servis.sayi;
      // Yürüyüş ve bisiklet; scooter bisikletin yolunu kullanır.
      expect(once, 2);
      await rota.basla(
        hedef,
        baslangic: a,
        tur: UlasimTuru.scooter,
        uzun: false,
      );
      await pumpEventQueue();
      expect(servis.sayi, once);
      expect(rota.yol, isNotNull);
    });

    test('başka hedefte eski yollar kullanılmaz', () async {
      const yeni = RotaHedefi(ad: 'Müze', konum: LatLng(37.07, 37.39));
      final once = servis.sayi;
      await rota.basla(yeni, baslangic: a, uzun: false);
      expect(servis.sayi, greaterThan(once));
    });

    test('yoldayken seçim değişmez; kalan süre yolla azalır', () {
      expect(rota.kalan!.metre, yol.metre);
      rota.tarifeBasla();
      rota.yolSec(1);
      expect(rota.yol, same(yol));
      rota.kapat();
      expect(rota.kalan, isNull);
      expect(rota.secenekler, isEmpty);
    });
  });

  test('uzun yolda seçili yol sık ölçülür, öbürü seçilince ölçülür', () async {
    const uzak = LatLng(37.0600, 37.5000);
    const h = RotaHedefi(ad: 'Uzak', konum: uzak);
    const y1 = Yol(noktalar: [a, uzak], metre: 10700, saniye: 9000);
    const y2 = Yol(
      noktalar: [a, LatLng(37.07, 37.44), uzak],
      metre: 11200,
      saniye: 9500,
    );
    final arazi = _SayanArazi();
    final rota = RotaKontrol(
      servis: _YollarServisi([y1, y2]),
      yukseklik: arazi,
    );
    await rota.basla(h, baslangic: a, uzun: false);
    expect(arazi.sayilar, hasLength(1));
    expect(arazi.sayilar.single, greaterThan(150));
    expect(rota.secenekler[0].yokus, isNotNull);
    expect(rota.secenekler[1].yokus, isNull);
    rota.yolSec(1);
    await pumpEventQueue();
    expect(rota.yol!.yokus, isNotNull);
    expect(arazi.sayilar, hasLength(2));
  });

  group('yola durak ekleme', () {
    const d1 = RotaHedefi(
      ad: 'Han',
      konum: LatLng(37.0605, 37.3805),
      mekanId: '1',
    );
    const d2 = RotaHedefi(
      ad: 'Çarşı',
      konum: LatLng(37.0615, 37.3815),
      mekanId: '2',
    );
    const son = RotaHedefi(ad: 'Kale', konum: b, mekanId: 'k');

    test(
      'yol duraklardan yoldaki sırayla geçer; adımlarda durak yazar',
      () async {
        final rota = RotaKontrol(servis: _DuzYol());
        await rota.basla(son, baslangic: a, uzun: false);
        expect(await rota.durakDegistir(d2, baslangic: a), isTrue);
        expect(await rota.durakDegistir(d1, baslangic: a), isTrue);
        expect([for (final d in rota.araDuraklar) d.ad], ['Han', 'Çarşı']);
        final y = rota.yol!;
        expect(y.noktalar, [a, d1.konum, d1.konum, d2.konum, d2.konum, b]);
        expect(y.metre, 300);
        expect(y.saniye, 240);
        expect(
          [for (final v in y.vapurlar) (v.bas, v.son)],
          [(0, 1), (2, 3), (4, 5)],
        );
        expect(
          [for (final x in y.adimlar) x.komut],
          ['Yola çık', 'Durağın: Han', 'Durağın: Çarşı', 'Vardın'],
        );
        expect(rota.duraktaMi('1'), isTrue);

        // Yeniden basınca çıkar; yeni hedefte duraklar kalmaz.
        await rota.durakDegistir(d2, baslangic: a);
        expect([for (final d in rota.araDuraklar) d.ad], ['Han']);
        await rota.basla(hedef, baslangic: a, uzun: false);
        expect(rota.araDuraklar, isEmpty);
      },
    );

    test('ulaşım türü değişince duraklar kalır', () async {
      final rota = RotaKontrol(servis: _DuzYol());
      await rota.basla(son, baslangic: a, uzun: false);
      await rota.durakDegistir(d1, baslangic: a);
      await rota.basla(
        son,
        baslangic: a,
        tur: UlasimTuru.bisiklet,
        uzun: false,
      );
      expect(rota.yol!.noktalar, contains(d1.konum));
    });

    test('durağa yol yoksa eski yol kalır', () async {
      final servis = _DuzYol()..kapali = d1.konum;
      final rota = RotaKontrol(servis: servis);
      await rota.basla(son, baslangic: a, uzun: false);
      final once = rota.yol;
      expect(await rota.durakDegistir(d1, baslangic: a), isFalse);
      expect(rota.yol, same(once));
      expect(rota.araDuraklar, isEmpty);
      expect(rota.araniyor, isFalse);
    });

    test('yoldayken eklenen durak tarifi sürdürür, uğrayınca düşer', () async {
      final rota = RotaKontrol(servis: _DuzYol());
      await rota.basla(son, baslangic: a, uzun: false);
      rota.tarifeBasla();
      await rota.durakDegistir(d1, baslangic: a);
      expect(rota.tarif, isNotNull);
      rota.konum(a);
      expect(rota.tarif!.siradaki!.durakMi, isTrue);
      rota.konum(d1.konum);
      expect(rota.araDuraklar, isEmpty);
      expect(rota.yol!.noktalar, contains(d1.konum));
    });
  });
}

class _SayanServis extends _YollarServisi {
  _SayanServis(super.yollar);
  int sayi = 0;

  @override
  Future<List<Yol>> yollarBul(LatLng a, LatLng b, UlasimTuru tur) {
    sayi++;
    return super.yollarBul(a, b, tur);
  }
}
