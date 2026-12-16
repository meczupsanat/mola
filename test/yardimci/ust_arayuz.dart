import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _bekle(WidgetTester t) async {
  await t.pump();
  await t.pump(const Duration(milliseconds: 500));
}

/// Çevre hapından çitin genişliğini seçer.
Future<void> mesafeSec(WidgetTester t, int metre) async {
  await t.tap(find.byKey(const ValueKey('bolge-sec')));
  await _bekle(t);
  await t.tap(find.byKey(ValueKey('yaricap-$metre')));
  await _bekle(t);
}

/// Menüyü açıp içindeki bir satıra dokunur.
Future<void> menudenAc(WidgetTester t, String anahtar) async {
  await t.tap(find.byKey(const ValueKey('menu')));
  await _bekle(t);
  await t.tap(find.byKey(ValueKey(anahtar)));
  await _bekle(t);
}
