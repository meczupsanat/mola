import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/harita/gorunen_alan.dart';
import 'package:mola/harita/mapbox_zemin.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/model/pilot_bolge.dart';
import 'package:mola/servis/foto_servisi.dart';
import 'package:mola/servis/kademe.dart';
import 'package:mola/servis/kumeleme.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/semtler.dart';

const _ekranlar = [Size(360, 780), Size(360, 640), Size(800, 1280)];
const _bosluk = EdgeInsets.fromLTRB(56, 154, 56, 158);

// Testte ortak servis boştur; burada uygulamanın gerçek fotoğraf listesi.
final _fotolar = FotoServisi();
bool _foto(Mekan m) => _fotolar.varMi(m);

/// Haritanın kullandığı sıra: fotoğraf, MOLA puanı, tarihî yer.
List<Mekan> _yerler(PilotBolge b) {
  final l = pilotMekanlar.where((m) => b.iceriyorMu(m.konum)).toList();
  final sira = {for (final (i, m) in l.indexed) m: i};
  int a(Mekan m) =>
      (_foto(m) ? 300 : 0) +
      (m.puan?.toplam ?? 0) * 10 +
      (m.tur.tarihiMi ? 1 : 0);
  return l..sort((x, y) {
    final f = a(y).compareTo(a(x));
    return f != 0 ? f : sira[x]!.compareTo(sira[y]!);
  });
}

Kademeler<Mekan> _kur(PilotBolge b, List<Mekan> l, Size ekran) =>
    Kademeler<Mekan>(
      l,
      konum: (m) => m.konum,
      semt: (m) => yerSemtleri[m.id],
      fotoMu: _foto,
      ekran: ekran,
      bosluk: _bosluk,
      il: b.ad,
      acilis: (merkez: b.acilis, yakinlik: b.yakinlik),
      egim: MapboxKamera.egim,
    );

LatLng _yer(Kume<Mekan> k) => k.konum ?? k.bas.konum;

(double, double) _piksel(LatLng p, double z) {
  final s = math.sin(p.latitude * math.pi / 180);
  final d = 256 * math.pow(2, z);
  return (
    (p.longitude + 180) / 360 * d,
    (0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi)) *
        d *
        math.cos(MapboxKamera.egim(z) * math.pi / 180),
  );
}

Rect _pinKutusu(Kume<Mekan> k, double z) {
  final (x, y) = _piksel(_yer(k), z);
  return Rect.fromLTWH(x - 25, y - 56, 50, 56);
}

Rect? _adKutusu(Kume<Mekan> k, double z) {
  final ad = grupEtiketi(k);
  if (ad == null) return null;
  final (x, y) = _piksel(_yer(k), z);
  // 24 harften uzun satır ikiye bölünür (haritadaki en geniş yazı 13 em).
  final satir = [
    for (final s in ad.split('\n'))
      if (s.length > 24) ...[s.substring(0, 24), ''] else s,
  ];
  final en = satir.map((s) => s.length).reduce(math.max) * 6.0;
  return Rect.fromLTWH(x - en / 2, y + 4, en, 13.0 * satir.length);
}

/// [id]nin sayfasına kaç dokunuşla varıldığı.
int _dokunus(PilotBolge b, String id) {
  final l = _yerler(b);
  final kd = _kur(b, l, _ekranlar.first);
  final hedef = l.firstWhere((m) => m.id == id);
  var z = b.yakinlik;
  for (var n = 1; ; n++) {
    final k = kd.kumele(z).firstWhere((k) => k.uyeler.contains(hedef));
    if (k.tekMi) return n;
    final g = kd.dokununca(k, z);
    if (g == null) return n + 1;
    z = g.yakinlik;
  }
}

void main() {
  test('bilinen yerlere en çok beş dokunuşla varılır', () {
    expect(_dokunus(gaziantep, 'gaziantep-kalesi'), lessThanOrEqualTo(5));
    expect(_dokunus(gaziantep, 'rumkale'), 2);
    expect(_dokunus(istanbul, 'ayasofya'), lessThanOrEqualTo(5));
    expect(_dokunus(mersin, 'silifke-kalesi'), lessThanOrEqualTo(5));
  });

  test('en uzaktan il tek pindir, dokununca ilçeler çıkar', () {
    final kd = _kur(mersin, _yerler(mersin), _ekranlar.first);
    final k = kd.kumele(5).single;
    expect(k.kademe, GrupKademesi.il);
    expect(grupEtiketi(k), startsWith('Mersin\n'));
    final g = kd.dokununca(k, 5)!;
    expect(kd.kumele(g.yakinlik).map((k) => k.kademe).toSet(), {
      GrupKademesi.ilce,
    });
  });

  test('semt adı kısalır, birleşen semtler çevresiyle yazılır', () {
    expect(semtAdi('Karagöz Mahallesi'), 'Karagöz');
    expect(grupAdi(['Karagöz', 'Alaybey']), 'Karagöz çevresi');
  });

  for (final b in pilotBolgeler) {
    final l = _yerler(b);
    for (final ekran in _ekranlar) {
      final ad = '${b.ad} ${ekran.width.round()}x${ekran.height.round()}';
      final kd = _kur(b, l, ekran);
      final bellek = <double, List<Kume<Mekan>>>{};
      List<Kume<Mekan>> kumele(double z) => bellek[z] ??= kd.kumele(z);
      bool gorunur(KademeKamerasi c, LatLng p) => GorunenAlan(
        merkez: c.merkez,
        yakinlik: c.yakinlik,
        ekran: ekran,
        egim: MapboxKamera.egim(c.yakinlik),
      ).iceriyorMu(p);

      test('$ad: açılışta her ilçe kendi adı ve pinindedir', () {
        final ilceler = {for (final m in l) yerSemtleri[m.id]?.$2};
        expect(ilceler, isNot(contains(null)));
        final pinler = kumele(b.yakinlik);
        final adli = <String?>{};
        for (final k in pinler) {
          if (k.kademe != GrupKademesi.ilce) continue;
          expect(k.adlar, hasLength(1), reason: '${k.adlar}');
          adli.add(k.adlar.first);
        }
        expect(adli, ilceler);
        for (final k in pinler) {
          if (b == istanbul) break;
          expect(
            gorunur((merkez: b.acilis, yakinlik: b.yakinlik), _yer(k)),
            isTrue,
            reason: '${k.adlar}',
          );
        }
      });

      test('$ad: her yere sırayla, takılmadan varılır', () {
        final dagilim = <int, int>{};
        final disarida = <String>[];
        var sert = 0.0;
        for (final h in l) {
          KademeKamerasi c = (merkez: b.acilis, yakinlik: b.yakinlik);
          var n = 0;
          var kademe = GrupKademesi.il.index;
          while (true) {
            final k = kumele(c.yakinlik)
                .firstWhere((k) => k.uyeler.contains(h));
            n++;
            expect(n, lessThan(9), reason: h.ad);
            expect(k.kademe.index, greaterThanOrEqualTo(kademe), reason: h.ad);
            kademe = k.kademe.index;
            if (n > 1 && !gorunur(c, _yer(k))) disarida.add(h.ad);
            if (k.tekMi) break;
            final g = kd.dokununca(k, c.yakinlik);
            if (g == null) {
              n++;
              break;
            }
            expect(g.yakinlik, greaterThan(c.yakinlik), reason: h.ad);
            sert = math.max(sert, g.yakinlik - c.yakinlik);
            c = g;
          }
          dagilim[n] = (dagilim[n] ?? 0) + 1;
        }
        expect(dagilim.keys.reduce(math.max), lessThanOrEqualTo(7));
        // Dokunulan grubun içindekiler ekranda kalır; yalnız dağınık
        // grupların uçları hemen kenarda kalabilir.
        expect(disarida.length, lessThan(l.length * 0.13), reason: '$disarida');
        expect(sert, lessThanOrEqualTo(4.001));
      });

      test('$ad: hiçbir yer eksilmez, fotoğraflılar öndedir, adlar okunur', () {
        for (var z = 6.0; z <= 17.5; z += 0.25) {
          final k = kumele(z);
          expect(
            k.fold<int>(0, (t, k) => t + k.uyeler.length),
            l.length,
            reason: 'z$z',
          );
          for (final g in k) {
            if (_foto(g.bas)) continue;
            expect(g.uyeler.any(_foto), isFalse, reason: 'z$z ${g.adlar}');
          }
          final adlar = [
            for (final g in k)
              if (_adKutusu(g, z) case final r?) (g, r),
          ];
          var ust = 0, pin = 0;
          final orn = <String>[];
          for (final (i, a) in adlar.indexed) {
            for (final c in adlar.skip(i + 1)) {
              if (a.$2.overlaps(c.$2)) {
                ust++;
                orn.add('${a.$1.adlar.first}/${c.$1.adlar.first}');
              }
            }
            for (final g in k) {
              if (g != a.$1 && a.$2.overlaps(_pinKutusu(g, z))) {
                pin++;
                orn.add(
                  '${a.$1.adlar.first}(${a.$1.kademe.name}) < ${g.kademe.name} ${g.adlar.take(1)}',
                );
              }
            }
          }
          // Ne ad ada biner ne de bir pin başkasının adına.
          expect(ust + pin, 0, reason: 'z$z $orn');
        }
      });

      // Çitte yalnız çitin içindeki yerler toplanır; pin çitin dışına kaymaz.
      test('$ad: 5 km\'lik çitte hep bir pin görünür', () {
        for (var i = 0; i < l.length; i += 7) {
          final o = l[i].konum;
          final cit = [
            for (final m in l)
              if (metreArasi(o, m.konum) <= 5000) m,
          ];
          final z =
              math.log(
                156543.03 *
                    math.cos(o.latitude * math.pi / 180) *
                    ekran.width /
                    10000,
              ) /
              math.ln2;
          final enYakin = _kur(
            b,
            cit,
            ekran,
          ).kumele(z).map((k) => metreArasi(o, _yer(k))).reduce(math.min);
          expect(enYakin, lessThan(5000), reason: l[i].ad);
        }
      });
    }
  }
}
