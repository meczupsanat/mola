import 'package:material_ui/material_ui.dart';

/// Sunumdaki koyu zümrüt estetik.
class MolaRenk {
  static const zemin = Color(0xFF071A15);
  static const yuzey = Color(0xFF0E2A22);
  static const yuzeyAcik = Color(0xFF16392F);
  static const zumrut = Color(0xFF10B981);
  static const zumrutKoyu = Color(0xFF047857);
  static const altin = Color(0xFFD4AF37);
  static const metin = Color(0xFFE8F5EF);
  static const metinIkincil = Color(0xFF9CC5B6);
}

ThemeData molaTemasi() {
  final renkler = ColorScheme.fromSeed(
    seedColor: MolaRenk.zumrut,
    brightness: Brightness.dark,
  ).copyWith(
    primary: MolaRenk.zumrut,
    secondary: MolaRenk.altin,
    surface: MolaRenk.yuzey,
    onSurface: MolaRenk.metin,
  );
  return ThemeData(
    colorScheme: renkler,
    scaffoldBackgroundColor: MolaRenk.zemin,
    appBarTheme: const AppBarTheme(
      backgroundColor: MolaRenk.zemin,
      foregroundColor: MolaRenk.metin,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: MolaRenk.yuzey,
      showDragHandle: true,
    ),
  );
}
