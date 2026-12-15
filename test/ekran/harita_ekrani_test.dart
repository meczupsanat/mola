import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

Future<void> ac(WidgetTester tester, LatLng? konum) async {
  tester.view.physicalSize = const Size(2000, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MolaUygulamasi(
    konumKaynagi: SabitKonumKaynagi(konum),
    karoGoster: false,
  ));
  await tester.pump();
  await tester.pump();
}

Finder pin(String id) => find.byKey(ValueKey('pin-$id'));

void main() {
  testWidgets('kalede açılınca 50 m içinde yalnız kale pini görünür',
      (tester) async {
    await ac(tester, gaziantepMerkez);
    expect(pin('gaziantep-kalesi'), findsOneWidget);
    expect(pin('zincirli-bedesten'), findsNothing);
    expect(find.byKey(const ValueKey('sehir-disi-bilgi')), findsNothing);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('kale yakınına gelince hikâye bildirimi çıkar', (tester) async {
    await ac(tester, gaziantepMerkez);
    expect(find.textContaining('Gaziantep Kalesi yanındasın'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('mesafe 500 m seçilince yakındaki pinler de görünür',
      (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.tap(find.byKey(const ValueKey('yaricap-500')));
    await tester.pump();
    expect(pin('emine-gogus-mutfak-muzesi'), findsOneWidget);
    expect(pin('zincirli-bedesten'), findsOneWidget);
    expect(pin('kurtulus-camii'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('yaricap-1000')));
    await tester.pump();
    expect(pin('kurtulus-camii'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('pine dokununca panel açılır; Kapat paneli kapatır',
      (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(pin('gaziantep-kalesi'));
    await tester.pumpAndSettle();
    expect(find.text('Detayları gör'), findsOneWidget);
    expect(find.text('Keşfet'), findsOneWidget);
    expect(find.text('Kapat'), findsOneWidget);
    await tester.tap(find.text('Kapat'));
    await tester.pumpAndSettle();
    expect(find.text('Detayları gör'), findsNothing);
  });

  testWidgets('Keşfet rota kartını açar', (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(find.byKey(const ValueKey('yaricap-500')));
    await tester.pump();
    await tester.tap(pin('zincirli-bedesten'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keşfet'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(find.text('Rota: Zincirli Bedesten'), findsOneWidget);
    await tester.tap(find.byTooltip('Rotayı kapat'));
    await tester.pump();
    expect(find.byKey(const ValueKey('rota-karti')), findsNothing);
  });

  testWidgets('Detayları gör hikâyeyi açar; Favori ve Radar değişir',
      (tester) async {
    await ac(tester, gaziantepMerkez);
    await tester.pumpAndSettle(const Duration(seconds: 5));
    await tester.tap(pin('gaziantep-kalesi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Detayları gör'));
    await tester.pumpAndSettle();
    expect(find.textContaining('höyüğün üzerinde'), findsOneWidget);
    expect(find.text('Dinle (ses kaydı yakında)'), findsOneWidget);
    await tester.tap(find.text('Favorime ekle'));
    await tester.pump();
    expect(find.text('Favoride'), findsOneWidget);
    await tester.tap(find.text('Radarıma ekle'));
    await tester.pump();
    expect(find.text('Radarımda'), findsOneWidget);
  });

  testWidgets('Gaziantep dışındayken tüm noktalar ve bilgi notu görünür',
      (tester) async {
    await ac(tester, const LatLng(41.0201, 28.5853));
    expect(find.byKey(const ValueKey('sehir-disi-bilgi')), findsOneWidget);
    for (final m in ornekMekanlar) {
      expect(pin(m.id), findsOneWidget, reason: m.id);
    }
  });

  testWidgets('konum alınamazsa da tüm noktalar görünür', (tester) async {
    await ac(tester, null);
    expect(find.textContaining('Konumun alınamadı'), findsOneWidget);
    expect(pin('zeugma-mozaik-muzesi'), findsOneWidget);
  });

  testWidgets('mola sayacı başlar ve ilerler', (tester) async {
    await ac(tester, null);
    expect(find.text('Mola 45:00'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mola-sayaci')));
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Mola 45:00'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('mola-sayaci')));
    await tester.pump();
  });
}
