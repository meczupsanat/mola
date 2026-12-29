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
  // Büyük yazıda çip pencerenin altında kalabilir; kullanıcı gibi kaydırılır.
  await t.ensureVisible(find.byKey(ValueKey('yaricap-$metre')));
  await t.pumpAndSettle();
  await t.tap(find.byKey(ValueKey('yaricap-$metre')));
  await _bekle(t);
}

/// Menüyü açar ve Keşif, Benim, Ayarlar bölümlerinin hepsini açık getirir.
Future<void> menuyuAc(WidgetTester t) async {
  // Menüden açılan sayfa kapanınca menü kendiliğinden yeniden açılır.
  if (find.byKey(const ValueKey('menu-bolum-kesif')).evaluate().isEmpty) {
    await t.tap(find.byKey(const ValueKey('menu')));
    await t.pumpAndSettle();
  }
  await bolumleriAc(t);
}

/// Açık menüde kapalı bölümleri açar.
Future<void> bolumleriAc(WidgetTester t) async {
  for (final b in ['kesif', 'topluluk', 'benim', 'ayarlar']) {
    if (find.byKey(ValueKey('menu-bolum-$b-icerik')).evaluate().isEmpty) {
      final baslik = find.byKey(ValueKey('menu-bolum-$b'));
      await t.ensureVisible(baslik);
      await t.pumpAndSettle();
      await t.tap(baslik);
      await t.pumpAndSettle();
    }
  }
}

/// Menüyü açıp içindeki bir satıra dokunur.
Future<void> menudenAc(WidgetTester t, String anahtar) async {
  await menuyuAc(t);
  await t.ensureVisible(find.byKey(ValueKey(anahtar)));
  await t.pumpAndSettle();
  await t.tap(find.byKey(ValueKey(anahtar)));
  await _bekle(t);
}
