// Yolculuk: ana ekranda Şehrin nabzı küresi ve anlık not balonları.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';

import 'sahte_sunucu.dart';
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

void main() {
  setUp(() => WidgetController.hitTestWarningShouldBeFatal = true);

  testWidgets('yakındaki not balon olur; dokununca büyür, teşekkür edilir', (
    tester,
  ) async {
    // Küre canlıyken sürekli atar; testte hareket azaltılmış olsun ki
    // ekran yerleşsin.
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final sahte = SahteSupabase();
    final saat = Saat(DateTime(2027, 1, 9, 12));
    sahte.notlar.add({
      'id': 7,
      'sehir': 'gaziantep',
      'yer_adi': 'Gaziantep Kalesi',
      'enlem': kale.latitude,
      'boylam': kale.longitude,
      'metin': 'Avluda bugün kuyruk yok, hemen giriliyor.',
      'olusturma': DateTime(2027, 1, 9, 11, 50).toUtc().toIso8601String(),
      'tesekkur': 0,
      'yanlis': 0,
      'benim': false,
    });
    sahte.fotograflar.add({
      'yol': 'kullanici/kale-avlu.jpg',
      'mekan_id': 'gaziantep-kalesi',
    });
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: YuruyenKonum(kale),
        karoGoster: false,
        saat: saat.call,
        sunucu: sahte.sunucu(),
      ),
    );
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Küre görünür ve yakında yeni not olduğunu gösterir; balon çıkar.
    expect(find.byKey(const ValueKey('sehrin-nabzi')), findsOneWidget);
    expect(find.byKey(const ValueKey('sehrin-nabzi-yeni')), findsOneWidget);
    expect(find.byKey(const ValueKey('balon-7')), findsOneWidget);
    expect(find.text('GAZİANTEP KALESİ'), findsOneWidget);

    // Balona dokununca büyür; Teşekkür ve Doğru değil çıkar.
    await tester.tap(find.byKey(const ValueKey('balon-7')));
    await tester.pump();
    expect(find.byKey(const ValueKey('acik-not')), findsOneWidget);
    // Açılış bildirimi kartın üstünde durabilir; kaldırıp dokunuyoruz.
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger).first)
        .clearSnackBars();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('acik-not-tesekkur')));
    await tester.pump();
    await tester.pump();
    expect(find.text('Teşekkür 1'), findsOneWidget);

    // Balona yeniden dokununca kapanır; birkaç saniye sonra balon da solar.
    await tester.tap(find.byKey(const ValueKey('balon-7')));
    await tester.pump();
    expect(find.byKey(const ValueKey('acik-not')), findsNothing);
    await tester.pump(const Duration(seconds: 11));
    expect(find.byKey(const ValueKey('balon-7')), findsNothing);

    // Küreye dokununca Şehrin nabzı Akış ile açılır, not orada da durur.
    await haberlerKapansin(tester);
    await dokun(tester, find.byKey(const ValueKey('sehrin-nabzi')));
    expect(find.byKey(const ValueKey('nabiz-tumu-akisi')), findsOneWidget);
    expect(find.text('Avluda bugün kuyruk yok, hemen giriliyor.'), findsOne);

    // Yedi sekme kaydırmadan telefon ekranına sığar.
    final ekran = tester.view.physicalSize / tester.view.devicePixelRatio;
    for (final s in [
      'nabiz-akis',
      'nabiz-rotalar',
      'nabiz-yuruyusler',
      'nabiz-anlatimlar',
      'nabiz-fotograflar',
      'nabiz-ses',
      'nabiz-oneri',
    ]) {
      final r = tester.getRect(find.byKey(ValueKey(s)));
      expect(r.left, greaterThanOrEqualTo(0), reason: s);
      expect(r.right, lessThanOrEqualTo(ekran.width + 0.01), reason: s);
    }
    // Anlatım sekmesi: kendi esas yapısı (yerel anlatımlar).
    await dokun(tester, find.byKey(const ValueKey('nabiz-anlatimlar')));
    expect(
      find.byKey(const ValueKey('sehir-yerel-anlatimlar')),
      findsOneWidget,
    );
    // Fotoğraflar sekmesi: şehirdeki onaylı fotoğraflar, teşekkürle oylanır.
    await dokun(tester, find.byKey(const ValueKey('nabiz-fotograflar')));
    expect(
      find.byKey(const ValueKey('sehir-foto-kullanici/kale-avlu.jpg')),
      findsOneWidget,
    );
    expect(find.text('Gaziantep Kalesi'), findsWidgets);
    await dokun(tester, find.byKey(const ValueKey('nabiz-akis')));

    // Pencere yer penceresi gibi alttan açılır; başlıktan yukarı çekilince
    // büyür, kapatınca harita geri gelir.
    final panel = find.byKey(const ValueKey('nabiz-paneli'));
    expect(panel, findsOneWidget);
    final ilkBoy = tester.getSize(panel).height;
    await tester.drag(
      find.byKey(const ValueKey('nabiz-sekmeleri')),
      const Offset(0, -300),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(panel).height, greaterThan(ilkBoy));
    await dokun(tester, find.byKey(const ValueKey('nabiz-kapat')));
    expect(panel, findsNothing);
    expect(find.byKey(const ValueKey('sehrin-nabzi')), findsOneWidget);

    // Nottaki yerin adı sayfasını açar, "Yere git" haritada rota çizer.
    await dokun(tester, find.byKey(const ValueKey('sehrin-nabzi')));
    await dokun(
      tester,
      find.descendant(
        of: find.byKey(const ValueKey('tumu-anlatim-7')),
        matching: find.byIcon(Icons.chevron_right),
      ),
    );
    expect(panel, findsNothing);
    expect(find.byKey(const ValueKey('panel-gotur')), findsOneWidget);
    await geri(tester);
    await dokun(tester, find.byKey(const ValueKey('sehrin-nabzi')));
    await dokun(tester, find.byKey(const ValueKey('tumu-yere-git-7')));
    expect(panel, findsNothing);
    expect(find.byKey(const ValueKey('panel-gotur')), findsNothing);
    expect(find.byKey(const ValueKey('rota-karti')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
