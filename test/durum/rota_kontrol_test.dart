import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/rota_kontrol.dart';
import 'package:mola/servis/yol_servisi.dart';

class _BekleyenYol implements YolServisi {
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
}
