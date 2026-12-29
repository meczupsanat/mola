import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/rota_kontrol.dart';
import 'package:mola/servis/yokus.dart';
import 'package:mola/servis/yol_servisi.dart';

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
}
