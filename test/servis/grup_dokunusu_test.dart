import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mola/harita/gorunen_alan.dart';
import 'package:mola/harita/mapbox_zemin.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/pilot_bolge.dart';
import 'package:mola/servis/foto_servisi.dart';
import 'package:mola/servis/kumeleme.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/semtler.dart';

/// Üç şehrin bütün yerlerine haritada dokunarak varılır.
const _ekranlar = [Size(360, 780), Size(360, 640), Size(800, 1280)];
const _bosluk = EdgeInsets.fromLTRB(56, 154, 56, 134);

// Testte ortak servis boştur; burada uygulamanın gerçek fotoğraf listesi.
final _fotolar = FotoServisi();

/// Haritanın kullandığı sıra: fotoğraf, MOLA puanı, tarihî yer.
List<Mekan> _yerler(PilotBolge b) {
  final l = pilotMekanlar.where((m) => b.iceriyorMu(m.konum)).toList();
  final sira = {for (final (i, m) in l.indexed) m: i};
  int a(Mekan m) =>
      (_fotolar.varMi(m) ? 300 : 0) +
      (m.puan?.toplam ?? 0) * 10 +
      (m.tur.tarihiMi ? 1 : 0);
  return l..sort((x, y) {
    final f = a(y).compareTo(a(x));
    return f != 0 ? f : sira[x]!.compareTo(sira[y]!);
  });
}

class _Harita {
  _Harita(this.sehir, this.ekran) : yerler = _yerler(sehir);

  final PilotBolge sehir;
  final Size ekran;
  final List<Mekan> yerler;
  final _bellek = <double, List<Kume<Mekan>>>{};

  List<Kume<Mekan>> kumele(double z) => _bellek[z] ??= semtleKumele<Mekan>(
    yerler,
    (m) => m.konum,
    (m) => yerSemtleri[m.id],
    yakinlik: z,
    pikselEsigi: kumeEsigi(z),
  );

  HaritaGorusu? dokun(Kume<Mekan> k, double z) => kumeyeYaklas<Mekan>(
    k,
    (m) => m.konum,
    z,
    ekran,
    _bosluk,
    kumelet: kumele,
    egim: MapboxKamera.egim,
  );

  bool gorunur(HaritaGorusu g, Mekan m) => GorunenAlan(
    merkez: g.merkez,
    yakinlik: g.yakinlik,
    ekran: ekran,
    egim: MapboxKamera.egim(g.yakinlik),
  ).iceriyorMu(m.konum);
}

/// [h]nin sayfasına kaç dokunuşla varıldığı; [bas] yoksa şehrin açılışından.
({int dokunus, bool disarida, double adim}) _var(
  _Harita d,
  Mekan h, [
  double? bas,
]) {
  var g = (merkez: d.sehir.merkez, yakinlik: bas ?? d.sehir.yakinlik);
  var n = 0, adim = 0.0;
  var disarida = false;
  while (true) {
    final k = d.kumele(g.yakinlik).firstWhere((k) => k.uyeler.contains(h));
    n++;
    expect(n, lessThan(10), reason: h.ad);
    if (k.tekMi) return (dokunus: n, disarida: disarida, adim: adim);
    final y = d.dokun(k, g.yakinlik);
    // Yaklaşınca da ayrılmayanlar: seçim listesi, sonra yer.
    if (y == null) return (dokunus: n + 1, disarida: disarida, adim: adim);
    expect(y.yakinlik, greaterThan(g.yakinlik), reason: h.ad);
    adim = math.max(adim, y.yakinlik - g.yakinlik);
    g = y;
    // Dokunulan gruptaki yer yeni görüşte de ekranda mı (kendisi ya da onu
    // gösteren grup)?
    final yeni = d.kumele(g.yakinlik).firstWhere((k) => k.uyeler.contains(h));
    if (!d.gorunur(g, yeni.bas) && !d.gorunur(g, h)) {
      disarida = true;
      if (k.uyeler.length <= kumeSigdirmaSiniri) {
        fail('${h.ad}: az yerli gruptan ekran dışına düştü');
      }
    }
  }
}

void main() {
  int dokunus(PilotBolge b, String id, [double? z]) {
    final d = _Harita(b, _ekranlar.first);
    return _var(d, d.yerler.firstWhere((m) => m.id == id), z).dokunus;
  }

  test('bilinen yerlere kaç dokunuşla varılır', () {
    expect(dokunus(gaziantep, 'gaziantep-kalesi'), lessThanOrEqualTo(3));
    expect(dokunus(istanbul, 'ayasofya'), lessThanOrEqualTo(4));
    // Yavuzeli pininden.
    expect(dokunus(gaziantep, 'rumkale', 9), 2);
  });

  for (final b in pilotBolgeler) {
    for (final ekran in _ekranlar) {
      final ad = '${b.ad} ${ekran.width.round()}x${ekran.height.round()}';
      test('$ad: her yere dokunarak varılır, kimse kaybolmaz', () {
        final d = _Harita(b, ekran);
        for (final bas in {b.yakinlik, 8.0, 11.0}) {
          final dagilim = <int, int>{};
          final disarida = <String>[];
          var adim = 0.0;
          for (final h in d.yerler) {
            final v = _var(d, h, bas);
            dagilim[v.dokunus] = (dagilim[v.dokunus] ?? 0) + 1;
            if (v.disarida) disarida.add(h.ad);
            adim = math.max(adim, v.adim);
          }
          final enCok = dagilim.keys.reduce(math.max);
          if (bas == b.yakinlik) {
            expect(enCok, lessThanOrEqualTo(b == istanbul ? 6 : 3));
          }
          expect(enCok, lessThanOrEqualTo(8), reason: '$dagilim');
          // Yalnız ekrana sığmayan kalabalık ilçelerde (ör. Fatih) pinden
          // uzak yerler dışarıda kalabilir.
          expect(disarida.length, lessThan(d.yerler.length * 0.25));
          expect(adim, lessThanOrEqualTo(kumeEnCokAdim + 0.001));
        }
      });

      test('$ad: hiçbir ölçekte yer eksilmez, ad iki kez yazmaz', () {
        final d = _Harita(b, ekran);
        for (var z = 6.0; z <= 18; z += 0.25) {
          final k = d.kumele(z);
          expect(
            k.fold<int>(0, (t, k) => t + k.uyeler.length),
            d.yerler.length,
            reason: 'z$z',
          );
          final adlar = grupAdlari<Mekan>(
            k,
            grupOlcegi(z),
            (m) => yerSemtleri[m.id],
          ).values.toList();
          expect(adlar.toSet(), hasLength(adlar.length), reason: 'z$z');
          for (final a in adlar) {
            expect(a, isNot(contains('·')));
            expect(a, isNot(contains('çevresi')));
          }
        }
      });
    }
  }

  // Müslüm, 18 Aralık 2026: şehri yürüyerek geçen biri 5 km ölçeğinde hep bir
  // pin görsün. Gruplama bunu bozmaz.
  for (final b in pilotBolgeler) {
    test('${b.ad}: 5 km ölçeğinde hep bir pin görünür', () {
      final d = _Harita(b, _ekranlar.first);
      for (final m in d.yerler) {
        final k = [
          for (final k in d.kumele(13))
            if (k.uyeler.contains(m)) metreArasi(k.bas.konum, m.konum),
        ].single;
        expect(k, lessThan(5000), reason: m.ad);
      }
    });
  }
}
