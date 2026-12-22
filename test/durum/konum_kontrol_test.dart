import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/durum/konum_kontrol.dart';
import 'package:mola/servis/konum_kaynagi.dart';

class _SahteKaynak implements KonumKaynagi {
  _SahteKaynak({this.ilk, this.neden});

  final LatLng? ilk;
  final KonumSorunu? neden;
  final akislar = <bool>[];
  final denetleyici = StreamController<LatLng>.broadcast();
  final giderilen = <KonumSorunu>[];

  @override
  Future<LatLng?> ilkKonum() async => ilk;

  @override
  Stream<LatLng> akis({bool tasarruf = false}) {
    akislar.add(tasarruf);
    return denetleyici.stream;
  }

  @override
  Future<KonumSorunu?> sorun() async => neden;

  @override
  Future<void> gider(KonumSorunu s) async => giderilen.add(s);
}

class _AsiliKaynak extends _SahteKaynak {
  @override
  Future<LatLng?> ilkKonum() => Completer<LatLng?>().future;
}

void main() {
  const k = LatLng(37.06, 37.38);

  testWidgets('telefon hiç cevap vermezse "aranıyor" sonsuza dek kalmaz', (
    t,
  ) async {
    final kaynak = _AsiliKaynak();
    final kontrol = KonumKontrol(
      kaynak: kaynak,
      konumGeldi: (_, {ilkMi = false}) {},
    );
    unawaited(kontrol.baslat());
    await t.pump(const Duration(seconds: 5));
    expect(kontrol.araniyor, isTrue);
    await t.pump(KonumKontrol.ilkKonumSiniri);
    await t.pump(const Duration(seconds: 1));
    expect(kontrol.araniyor, isFalse);
    // Akış yine kurulur; konum sonradan gelebilir.
    expect(kaynak.akislar, isNotEmpty);
    kontrol.dispose();
  });

  test('akıştan konum gelince "aranıyor" kalkar', () {
    final kontrol = KonumKontrol(
      kaynak: _SahteKaynak(),
      konumGeldi: (_, {ilkMi = false}) {},
    );
    kontrol.araniyor = true;
    kontrol.guncelle(k);
    expect(kontrol.araniyor, isFalse);
  });

  test(
    'ilk konum gelir, akış kurulur, yeni konumlar ekrana iletilir',
    () async {
      final kaynak = _SahteKaynak(ilk: k);
      final gelenler = <(LatLng, bool)>[];
      late KonumKontrol kontrol;
      kontrol = KonumKontrol(
        kaynak: kaynak,
        konumGeldi: (p, {ilkMi = false}) {
          kontrol.guncelle(p);
          gelenler.add((p, ilkMi));
        },
      );
      await kontrol.baslat();
      expect(kontrol.konum, k);
      expect(gelenler.single.$2, isTrue);
      expect(kaynak.akislar, [false]);
      const yeni = LatLng(37.07, 37.39);
      kaynak.denetleyici.add(yeni);
      await Future<void>.delayed(Duration.zero);
      expect(gelenler.last, (yeni, false));
      kontrol.dispose();
    },
  );

  test('konum yoksa nedeni tutulur, giderince yeniden aranır', () async {
    final kaynak = _SahteKaynak(neden: KonumSorunu.kapali);
    final kontrol = KonumKontrol(
      kaynak: kaynak,
      konumGeldi: (_, {ilkMi = false}) {},
    );
    await kontrol.baslat();
    expect(kontrol.sorun, KonumSorunu.kapali);
    await kontrol.sorunuGider();
    expect(kaynak.giderilen, [KonumSorunu.kapali]);
    kontrol.dispose();
  });

  test(
    'tasarruf değişince akış seyrek kurulur, takip durunca kurulmaz',
    () async {
      final kaynak = _SahteKaynak(ilk: k);
      final kontrol = KonumKontrol(
        kaynak: kaynak,
        konumGeldi: (_, {ilkMi = false}) {},
      );
      await kontrol.baslat();
      kontrol.tasarrufIste(true);
      kontrol.tasarrufIste(true);
      expect(kaynak.akislar, [false, true]);
      kontrol.takibiDegistir();
      expect(kontrol.duraklatildi, isTrue);
      expect(kontrol.akisVar, isFalse);
      kontrol.takibiDegistir();
      expect(kaynak.akislar, [false, true, true]);
      kontrol.dispose();
    },
  );
}
