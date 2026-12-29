import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/mekan_paneli.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/servis/saat.dart';
import 'package:mola/veri/calisma_saatleri.dart';
import 'package:mola/veri/ornek_mekanlar.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

Mekan bul(String id) =>
    [...ornekMekanlar, ...pilotMekanlar].firstWhere((m) => m.id == id);

Future<void> goster(WidgetTester t, Mekan m, DateTime an) async {
  uygulamaSaati = () => an;
  await t.pumpWidget(
    MaterialApp(
      home: Scaffold(body: ZiyaretBilgisi(mekan: m)),
    ),
  );
}

void main() {
  tearDown(() => uygulamaSaati = DateTime.now);

  test('saati girilen her yer veride var', () {
    final idler = {...ornekMekanlar, ...pilotMekanlar}.map((m) => m.id);
    for (final id in calismaSaatleri.keys) {
      expect(idler, contains(id));
    }
  });

  testWidgets('açık müzede kapanış ve kaynak görünür', (t) async {
    // 17 Aralık 2026 perşembe, Türkiye saatiyle 11.00.
    await goster(t, bul('zeugma-mozaik-muzesi'), DateTime.utc(2026, 12, 17, 8));
    expect(
      find.byKey(const ValueKey('saat-zeugma-mozaik-muzesi')),
      findsOneWidget,
    );
    expect(find.text('Şu an açık · kapanış 17:00'), findsOneWidget);
    expect(find.textContaining('turkishmuseums.com'), findsWidgets);
    expect(
      find.textContaining('Henüz doğrulanmadı: açılış saatleri'),
      findsNothing,
    );
  });

  testWidgets('pazartesi kapalı müze kapalı görünür', (t) async {
    // 21 Aralık 2026 pazartesi, 11.00.
    await goster(t, bul('arkeoloji-muzesi'), DateTime.utc(2026, 12, 21, 8));
    expect(find.text('Şu an kapalı · açılış yarın 08:00'), findsOneWidget);
    expect(
      bul('arkeoloji-muzesi').onerilirMi(DateTime.utc(2026, 12, 21, 8)),
      isFalse,
    );
  });

  testWidgets('yazın kış saati taşınmaz, doğrulanmadı yazar', (t) async {
    await goster(t, bul('arkeoloji-muzesi'), DateTime.utc(2026, 7, 16, 8));
    expect(find.byKey(const ValueKey('saat-arkeoloji-muzesi')), findsNothing);
    expect(
      find.textContaining('Henüz doğrulanmadı: açılış saatleri'),
      findsOneWidget,
    );
  });

  testWidgets('saati bilinmeyen yerde uydurma saat yok', (t) async {
    await goster(t, bul('yerebatan-sarnici'), DateTime.utc(2026, 12, 17, 8));
    expect(find.byKey(const ValueKey('saat-yerebatan-sarnici')), findsNothing);
    expect(
      find.textContaining('Henüz doğrulanmadı: açılış saatleri'),
      findsOneWidget,
    );
  });
}
