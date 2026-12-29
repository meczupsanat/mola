import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mola/dil.dart';
import 'package:mola/main.dart';
import 'package:mola/servis/konum_kaynagi.dart';
import 'package:mola/veri/ornek_mekanlar.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  for (final (d, geri) in [
    (Dil.tr, 'Geri'),
    (Dil.ar, 'رجوع'),
    (Dil.en, 'Back'),
  ]) {
    testWidgets('Flutter\'ın kendi yazıları ${d.name} dilinde', (t) async {
      dilAyari.value = d;
      await t.pumpWidget(
        MolaUygulamasi(
          konumKaynagi: SabitKonumKaynagi(gaziantepMerkez),
          karoGoster: false,
        ),
      );
      await t.pump();
      final e = t.element(find.byType(Scaffold).first);
      expect(MaterialLocalizations.of(e).backButtonTooltip, geri);
      expect(
        Directionality.of(e),
        d == Dil.ar ? TextDirection.rtl : TextDirection.ltr,
      );
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 5));
    });
  }
}
