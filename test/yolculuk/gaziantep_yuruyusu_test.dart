// Yolculuk 1: ilk açılış, tanıtım, Gaziantep Kalesi'nden Bayazhan'a yürüyüş.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/ekran/tanitim.dart';

import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);
const bayazhan = LatLng(37.061746, 37.370799);

void main() {
  testWidgets('ilk açılış: tanıtım, kale haberi, Bayazhan yürüyüşü ve puan', (
    tester,
  ) async {
    final konum = YuruyenKonum(kale);
    final saat = Saat(DateTime(2027, 1, 9, 10));
    final tanitim = BellekTanitimDeposu();
    await uygulamayiAc(tester, konum: konum, saat: saat, tanitim: tanitim);

    // Tanıtım: ileri, ileri ... "Keşfetmeye başla".
    expect(find.byKey(const ValueKey('tanitim-ileri')), findsOneWidget);
    for (var i = 0; i < 8; i++) {
      if (find.text('Keşfetmeye başla').evaluate().isNotEmpty) break;
      await dokun(tester, find.byKey(const ValueKey('tanitim-ileri')));
    }
    expect(find.text('Keşfetmeye başla'), findsOneWidget);
    await dokun(tester, find.text('Keşfetmeye başla'));
    expect(tanitim.gorulduMu, isTrue);
    expect(tester.takeException(), isNull);

    // Haritada, kalenin yanında.
    konum.git(kale);
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Gaziantep Kalesi'), findsWidgets);
    await haberlerKapansin(tester);

    // Bayazhan'a yürü (yaklaşık 1,2 km).
    await yuru(tester, konum, saat, kale, bayazhan);
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Bayazhan (Kent Müzesi'), findsWidgets);

    // 6 dakika orada kal: uğrama sayılır.
    await bekle(tester, konum, saat, bayazhan, const Duration(minutes: 6));
    await haberlerKapansin(tester);
    expect(tester.takeException(), isNull);

    // Menüden Puanlarım: yürüyüş ve uğrama puanı görünür.
    await menudenSec(tester, 'puanlarim');
    final toplam = tester.widget<Text>(
      find
          .descendant(
            of: find.byKey(const ValueKey('puan-toplami')),
            matching: find.byType(Text),
            matchRoot: true,
          )
          .first,
    );
    // 1,2 km yürüyüş (~120) ve Bayazhan'a uğrama (50).
    expect(int.parse(toplam.data!), greaterThanOrEqualTo(150));
    expect(find.textContaining('Yürüyüş'), findsWidgets);
    expect(find.textContaining('Bayazhan'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
