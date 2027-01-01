import 'dart:ui';

import 'package:flutter/widgets.dart' show EdgeInsets;
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/harita/gorunen_alan.dart';
import 'package:mola/harita/kamera_boslugu.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/foto_servisi.dart';
import 'package:mola/servis/kume_odagi.dart';
import 'package:mola/servis/kumeleme.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/yol_sade.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/semtler.dart';

const _ekran = Size(360, 780);
const _merkez = LatLng(41.0115, 28.975);

GorunenAlan _alan({
  LatLng merkez = _merkez,
  double z = 15,
  double egim = 0,
  double yon = 0,
  double kayma = 0,
}) => GorunenAlan(
  merkez: merkez,
  yakinlik: z,
  ekran: _ekran,
  egim: egim,
  yon: yon,
  kayma: kayma,
);

/// Merkezden [dogu] ve [kuzey] piksel ötesi.
LatLng _piksel(double dogu, double kuzey, {double z = 15}) {
  const d = Distance();
  final mp = metrePiksel(_merkez.latitude, z);
  final y = d.offset(_merkez, kuzey.abs() * mp, kuzey < 0 ? 180 : 0);
  return d.offset(y, dogu.abs() * mp, dogu < 0 ? 270 : 90);
}

/// Haritanın kullandığı sıra: puan, fotoğraf, tarihî yer.
List<Mekan> _yerler(bool Function(Mekan) icinde) {
  final l = pilotMekanlar.where((m) => icinde(m)).toList();
  final sira = {for (final (i, m) in l.indexed) m: i};
  int a(Mekan m) =>
      (m.puan?.toplam ?? 0) * 10 +
      (FotoServisi.ortak.varMi(m) ? 2 : 0) +
      (m.tur.tarihiMi ? 1 : 0);
  return l..sort((x, y) {
    final f = a(y).compareTo(a(x));
    return f != 0 ? f : sira[x]!.compareTo(sira[y]!);
  });
}

List<Kume<Mekan>> _kumele(List<Mekan> l, double z) => semtleKumele<Mekan>(
  l,
  (m) => m.konum,
  (m) => yerSemtleri[m.id],
  yakinlik: z,
  pikselEsigi: kumeEsigi(z),
);

void main() {
  test('düz haritada ekranın içi ve dışı', () {
    final a = _alan();
    expect(a.iceriyorMu(_piksel(170, 380)), isTrue);
    expect(a.iceriyorMu(_piksel(190, 0)), isFalse);
    expect(a.iceriyorMu(_piksel(0, -400)), isFalse);
    expect(a.iceriyorMu(_piksel(0, -400), pay: 0.35), isTrue);
  });

  test('eğik haritada ileriyi çok, geriyi az görür', () {
    final a = _alan(egim: 50);
    expect(a.iceriyorMu(_piksel(0, 900)), isTrue);
    expect(a.iceriyorMu(_piksel(0, -450)), isFalse);
    // Uzakta ekranın eni daha geniş yeri gösterir.
    expect(a.iceriyorMu(_piksel(280, 900)), isTrue);
    expect(a.iceriyorMu(_piksel(280, 0)), isFalse);
  });

  test('harita döndürülünce alan da döner', () {
    final a = _alan(egim: 50, yon: 90);
    expect(a.iceriyorMu(_piksel(900, 0)), isTrue);
    expect(a.iceriyorMu(_piksel(0, 900)), isFalse);
  });

  test('yol tarifinde işaret altta durunca önü daha çok görünür', () {
    expect(_alan().iceriyorMu(_piksel(0, 500)), isFalse);
    expect(_alan(kayma: 150).iceriyorMu(_piksel(0, 500)), isTrue);
  });

  test('az kaydırınca pinler yeniden seçilmez, ekran taşınca seçilir', () {
    for (final egim in [0.0, 50.0]) {
      final a = _alan(egim: egim);
      LatLng m(double x) => _piksel(x, 0);
      expect(a.tasiyorMu(_alan(merkez: m(40), egim: egim), pay: 0.21), isFalse);
      expect(a.tasiyorMu(_alan(merkez: m(200), egim: egim), pay: 0.21), isTrue);
      // Yeniden seçilene kadar ekranda pinsiz yer kalmaz: seçilen pay,
      // tazeleme payından büyüktür.
      expect(a.tasiyorMu(a, pay: 0.01), isFalse);
    }
  });

  test('Tarihi Yarımada: haritaya verilen pin yarıdan aza iner', () {
    final l = _yerler((m) => istanbul.iceriyorMu(m.konum));
    final a = _alan(egim: 50);
    final hepsi = _kumele(l, 15);
    final verilen = hepsi
        .where((k) => a.iceriyorMu(k.bas.konum, pay: 0.35))
        .length;
    final eski = hepsi
        .where((k) => metreArasi(_merkez, k.bas.konum) <= 5000)
        .length;
    expect(eski, greaterThan(280));
    expect(verilen, lessThan(eski / 2));
  });

  test('Gaziantep Kalesi\'ne en çok üç dokunuşla varılır', () {
    final l = _yerler((m) => gaziantep.iceriyorMu(m.konum));
    final kale = l.firstWhere((m) => m.id == 'gaziantep-kalesi');
    const bosluk = EdgeInsets.fromLTRB(56, 154, 56, 158);
    var z = gaziantep.yakinlik;
    var n = 0;
    while (true) {
      n++;
      final k = _kumele(l, z).firstWhere((k) => k.uyeler.contains(kale));
      // Fotoğrafı olan Kale, puanı eşit fotoğrafsız atölyenin önündedir.
      expect(k.bas, kale);
      if (k.tekMi) break;
      if (z >= 16.5 || ayrilmazMi([for (final u in k.uyeler) u.konum])) {
        n++;
        break;
      }
      final odak = kumeOdagi<Mekan>(
        k.uyeler,
        (m) => m.konum,
        (m) => yerSemtleri[m.id],
        _ekran,
        bosluk,
      );
      z = sigdirmaKamerasi(
        kutuKoseleri([for (final m in odak) m.konum]),
        _ekran,
        bosluk,
      )!.yakinlik;
    }
    expect(n, lessThanOrEqualTo(3));
  });

  test('küçük grubun hepsi sığar', () {
    final l = _yerler((m) => yerSemtleri[m.id]?.$2 == 'Yavuzeli');
    expect(l.length, inInclusiveRange(2, kumeSigdirmaSiniri));
    expect(
      kumeOdagi<Mekan>(
        l,
        (m) => m.konum,
        (m) => yerSemtleri[m.id],
        _ekran,
        EdgeInsets.zero,
      ),
      l,
    );
  });

  test('aynı yapıdaki yerler yaklaşınca da ayrılmaz', () {
    expect(ayrilmazMi([_merkez, _piksel(8, 0, z: 17)]), isTrue);
    expect(ayrilmazMi([_merkez, _piksel(120, 0, z: 17)]), isFalse);
  });
}
