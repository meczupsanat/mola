import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/ekran/sehir_ekrani.dart';
import 'package:mola/harita/cevrimdisi_harita.dart';
import 'package:mola/veri/pilot_bolgeler.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

class SahteCevrimdisi implements CevrimdisiHarita {
  final indirilen = <String, int>{};
  StreamController<double>? akis;
  List<LatLng>? sonYerler;

  @override
  Future<CevrimdisiDurum> durum(String sehirId) async =>
      indirilen.containsKey(sehirId)
      ? CevrimdisiDurum(indirildi: true, bayt: indirilen[sehirId]!)
      : const CevrimdisiDurum();

  @override
  Stream<double> indir(String sehirId, List<LatLng> yerler) {
    sonYerler = yerler;
    akis = StreamController<double>();
    return akis!.stream;
  }

  @override
  Future<void> sil(String sehirId) async => indirilen.remove(sehirId);

  int iptalSayisi = 0;
  @override
  Future<void> iptal(String sehirId) async {
    iptalSayisi++;
    await akis?.close();
  }
}

void main() {
  test('ayrıntılı alan yakın yerleri tek dairede toplar', () {
    final kultur = [
      for (final m in pilotMekanlar)
        if (gaziantep.iceriyorMu(m.konum)) m.konum,
    ];
    final alan = cevrimdisiAlani(kultur);
    expect(alan['type'], 'MultiPolygon');
    final daireler = alan['coordinates']! as List;
    expect(daireler.length, lessThan(kultur.length ~/ 3));
    expect(daireler, isNotEmpty);
    final c = cevrimdisiCercevesi(kultur);
    final halka = (c['coordinates']! as List).single as List;
    expect(halka, hasLength(5));
  });

  testWidgets('şehir haritası telefona inip silinebilir', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = SahteCevrimdisi();
    final yerler = [
      for (final m in pilotMekanlar)
        if (gaziantep.iceriyorMu(m.konum)) m,
    ];
    await tester.pumpWidget(
      MaterialApp(
        home: SehirEkrani(
          sehir: gaziantep,
          mekanlar: yerler,
          rotalar: const [],
          listelerim: Listelerim(),
          rotayiAl: () {},
          cevrimdisi: c,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-indir')));
    await tester.pump();
    expect(c.sonYerler, hasLength(yerler.length));
    c.akis!.add(0.5);
    await tester.pump();
    expect(find.textContaining('%50'), findsOneWidget);
    c.indirilen['gaziantep'] = 42 * 1024 * 1024;
    c.akis!.add(1);
    await c.akis!.close();
    await tester.pumpAndSettle();
    expect(find.textContaining('42 MB'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-sil')));
    await tester.pumpAndSettle();
    // Silmeden önce sorulur.
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-sil-onay')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('cevrimdisi-indir')), findsOneWidget);
  });

  testWidgets('indirme yarıda kalırsa söylenir', (tester) async {
    final c = SahteCevrimdisi();
    await tester.pumpWidget(
      MaterialApp(
        home: SehirEkrani(
          sehir: istanbul,
          mekanlar: pilotMekanlar.take(3).toList(),
          rotalar: const [],
          listelerim: Listelerim(),
          rotayiAl: () {},
          cevrimdisi: c,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-indir')));
    await tester.pump();
    c.akis!.addError(Exception('bağlantı yok'));
    await c.akis!.close();
    await tester.pumpAndSettle();
    expect(find.textContaining('yarım kaldı'), findsOneWidget);
    expect(find.byKey(const ValueKey('cevrimdisi-indir')), findsOneWidget);
  });

  testWidgets('süren indirmeden vazgeçilebilir', (tester) async {
    final c = SahteCevrimdisi();
    await tester.pumpWidget(
      MaterialApp(
        home: SehirEkrani(
          sehir: istanbul,
          mekanlar: pilotMekanlar.take(3).toList(),
          rotalar: const [],
          listelerim: Listelerim(),
          rotayiAl: () {},
          cevrimdisi: c,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-indir')));
    await tester.pump();
    c.akis!.add(0.3);
    await tester.pump();
    expect(find.byKey(const ValueKey('cevrimdisi-indir')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('cevrimdisi-iptal')));
    await tester.pumpAndSettle();
    expect(c.iptalSayisi, 1);
    expect(find.textContaining('%30'), findsNothing);
    expect(find.textContaining('yarım kaldı'), findsNothing);
    expect(find.byKey(const ValueKey('cevrimdisi-indir')), findsOneWidget);
  });
}
