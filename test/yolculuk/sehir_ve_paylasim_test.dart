// Yolculuk 3: şehir sayfası, damga defteri, rotayı paylaşmak ve paylaşılan
// rotadan birlikte yürüyüş açmak (sahte sunucuyla).
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/main.dart';

import '../yardimci/ust_arayuz.dart' show mesafeSec;
import 'sahte_sunucu.dart';
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

void main() {
  setUp(() => WidgetController.hitTestWarningShouldBeFatal = true);

  testWidgets('rotayı paylaş, şehir sayfasında gör, birlikte yürüyüş aç', (
    tester,
  ) async {
    final sahte = SahteSupabase();
    final konum = YuruyenKonum(kale);
    final saat = Saat(DateTime(2027, 1, 9, 12));
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MolaUygulamasi(
        konumKaynagi: konum,
        karoGoster: false,
        saat: saat.call,
        sunucu: sahte.sunucu(),
      ),
    );
    await tester.pump();
    await tester.pump();
    await haberlerKapansin(tester);

    // İki yeri rotaya ekle.
    await mesafeSec(tester, 500);
    await tester.pumpAndSettle();
    for (final id in ['gaziantep-kalesi', 'emine-gogus-mutfak-muzesi']) {
      await yereDokun(tester, id);
      await dokun(tester, find.byKey(const ValueKey('panel-rota')));
      await geri(tester);
    }

    // Şehir sayfası: damga defteri görünür.
    await menudenSec(tester, 'menu-sehir');
    expect(find.byKey(const ValueKey('damga-defteri')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await geri(tester);

    // Şehrin nabzı: Akış içinde hızlı ipucu çipi metni doldurur, ardından anlık not bırak.
    await menudenSec(tester, 'menu-paylasimlar');
    expect(find.byKey(const ValueKey('nabiz-tumu-akisi')), findsOneWidget);
    await dokun(tester, find.textContaining('anlık bir not'));
    await dokun(tester, find.byKey(const ValueKey('not-ipucu-0')));
    expect(find.text('Sakin ve huzurlu'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.byKey(const ValueKey('anlik-not-paylas')))
          .onPressed,
      isNotNull,
    );
    await tester.enterText(
      find.byKey(const ValueKey('anlik-not-metin')),
      'Avluda kuyruk yok',
    );
    await tester.pump();
    await dokun(tester, find.byKey(const ValueKey('anlik-not-paylas')));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(sahte.notlar, hasLength(1));
    expect(find.text('Avluda kuyruk yok'), findsOneWidget);
    expect(find.text('Senin notun'), findsOneWidget);

    // Rotalar sekmesi: rotamı paylaş.
    await dokun(tester, find.byKey(const ValueKey('nabiz-rotalar')));
    await kaydir(tester, find.byKey(const ValueKey('rotami-paylas')));
    await dokun(tester, find.byKey(const ValueKey('rotami-paylas')));
    await tester.enterText(
      find.byKey(const ValueKey('rota-adi')),
      'Kaleden mutfağa',
    );
    await dokun(tester, find.byKey(const ValueKey('rota-paylas-gonder')));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(sahte.rotalar, hasLength(1));
    expect(sahte.rotalar.single['duraklar'], [
      'gaziantep-kalesi',
      'emine-gogus-mutfak-muzesi',
    ]);
    expect(find.byKey(const ValueKey('gezgin-rota-rota-1')), findsOneWidget);
    await haberlerKapansin(tester);

    // Paylaşılan rotadan birlikte yürüyüş: buluşma yeri ilk açık durak.
    await kaydir(tester, find.byKey(const ValueKey('gezgin-rota-yuru-rota-1')));
    await dokun(tester, find.byKey(const ValueKey('gezgin-rota-yuru-rota-1')));
    expect(find.byKey(const ValueKey('yuruyus-gonder')), findsOneWidget);
    expect(find.textContaining('Kaleden mutfağa'), findsWidgets);
    final yer = tester.widget<TextField>(
      find.byKey(const ValueKey('yuruyus-yer')),
    );
    // Kale şu an kapalı görünüyor; buluşma ilk açık durakta.
    expect(yer.controller!.text, 'Emine Göğüş Mutfak Müzesi');

    // Gün ve saat: takvimde yarın, saat 10.00.
    await dokun(tester, find.byKey(const ValueKey('yuruyus-zaman')));
    await dokun(tester, find.byType(TextButton).last); // Takvim: Tamam
    await dokun(tester, find.byType(TextButton).last); // Saat: Tamam
    await dokun(tester, find.byKey(const ValueKey('yuruyus-gonder')));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(sahte.yuruyusler, hasLength(1));
    expect(sahte.yuruyusler.single['mekan_id'], 'emine-gogus-mutfak-muzesi');
    expect(sahte.yuruyusler.single['rota'], 'rota-1');
    expect(find.textContaining('Yürüyüşün açıldı'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
