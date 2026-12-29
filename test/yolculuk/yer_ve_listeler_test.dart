// Yolculuk 2: yer penceresi, detay ve hikâye, Sevdiklerim, Gideceklerim,
// Rotam.
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../yardimci/ust_arayuz.dart' show mesafeSec;
import 'yardimci.dart';

const kale = LatLng(37.0664024, 37.383503);

void main() {
  testWidgets(
    'kaleyi sevdiklerime, gideceklerime ve rotama ekle, rotaya başla',
    (tester) async {
      final konum = YuruyenKonum(kale);
      final saat = Saat(DateTime(2027, 1, 9, 11));
      await uygulamayiAc(tester, konum: konum, saat: saat);
      await haberlerKapansin(tester);
      await mesafeSec(tester, 500);
      await tester.pumpAndSettle();

      // Kale: yer penceresi.
      await yereDokun(tester, 'gaziantep-kalesi');
      await dokun(tester, find.byKey(const ValueKey('panel-favori')));
      expect(find.byTooltip('Sevdiklerimde'), findsOneWidget);
      await dokun(tester, find.byKey(const ValueKey('panel-radar')));
      expect(find.byTooltip('Gideceklerimde'), findsOneWidget);
      await dokun(tester, find.byKey(const ValueKey('panel-rota')));
      expect(find.text('Rotamda'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Detay sayfası: adres ve hikâye.
      await panelBuyut(tester);
      expect(find.textContaining('Gaziantep Kalesi'), findsWidgets);
      expect(tester.takeException(), isNull);
      await geri(tester);

      // İkinci yer: mutfak müzesi rotaya.
      await yereDokun(tester, 'emine-gogus-mutfak-muzesi');
      await dokun(tester, find.byKey(const ValueKey('panel-rota')));
      expect(find.text('Rotamda'), findsOneWidget);
      await geri(tester);

      // Rotam: iki durak, başla.
      await dokun(tester, find.byKey(const ValueKey('rotam')));
      expect(find.textContaining('Gaziantep Kalesi'), findsWidgets);
      expect(find.textContaining('Mutfak'), findsWidgets);
      expect(find.byKey(const ValueKey('rotama-basla')), findsOneWidget);
      await dokun(tester, find.byKey(const ValueKey('rotama-basla')));
      expect(tester.takeException(), isNull);

      // Menüden Sevdiklerim ve Gideceklerim: kale iki listede.
      await haberlerKapansin(tester);
      // Yol tarifinde alt bant yok; listeler menüden açılır.
      await menudenSec(tester, 'menu-listelerim');
      expect(find.byKey(const ValueKey('listelerim')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('listelerim')),
          matching: find.textContaining('Gaziantep Kalesi'),
        ),
        findsWidgets,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
