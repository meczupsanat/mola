import 'package:material_ui/material_ui.dart';

/// Gece mavisi ve parlak altın (Müslüm'ün seçimi, 22 Aralık 2026): parlak
/// lacivert zemin, canlı altın vurgu; sıcaklık için bakır, nar ve fildişi.
/// Zümrüt yalnız doğa ve onay işaretlerinde kalır.
class MolaRenk {
  static const zemin = Color(0xFF0A1230);
  static const yuzey = Color(0xFF131F4A);
  static const yuzeyAcik = Color(0xFF1D2D63);
  static const zumrut = Color(0xFF3FC7A0);

  /// Seçili çip: zeminden belirgin, parlak lacivert.
  static const secili = Color(0xFF2A4BA8);
  static const altin = Color(0xFFF2C14E);
  static const altinSoluk = Color(0xFFD9B36A);
  static const mercan = Color(0xFFE07A5F);

  /// Bakır cezve rengi: mola noktaları ve sayaç.
  static const bakir = Color(0xFFE08A4F);

  /// Park ve doğa yerleri: taze yaprak yeşili.
  static const yaprak = Color(0xFF8FBF5A);

  /// Seyir noktaları: açık gök mavisi.
  static const gok = Color(0xFF6FA8DC);

  /// Sanat ve sahne: erguvan moru.
  static const erguvan = Color(0xFFB07CC6);

  /// Nar kırmızısı: küçük, seyrek vurgular.
  static const nar = Color(0xFFC0493A);

  /// Uyarı yazısı: koyu zeminde okunacak kadar parlak nar tonu
  /// (zemine karşı yaklaşık 6:1 kontrast).
  static const uyari = Color(0xFFF07167);

  /// Eski kâğıt fildişisi: ana yazı.
  static const metin = Color(0xFFFFF4DD);
  static const metinIkincil = Color(0xFFC4C1D6);
}

/// Türkçe büyük harf: i → İ (Dart'ın toUpperCase'i noktasız I verir).
String buyukHarf(String s) => s.replaceAll('i', 'İ').toUpperCase();

/// Başlıklarda kullanılan zarif, tırnaklı yazı (Cormorant Garamond).
const molaBaslikYazisi = 'Cormorant';

/// Gövde yazısı: IBM Plex Sans. Arapçada hem başlık hem gövde aynı ailenin
/// Arapçasıyla (IBM Plex Sans Arabic) görünür. İkisi de OFL lisanslı.
const molaGovdeYazisi = 'IBMPlexSans';
const molaYaziYedegi = ['IBMPlexSansArabic'];

/// Harita karolarını gece zümrüdüne boyar: gri koyu harita yeşile,
/// beyaz yazılar nane rengine döner.
const ColorFilter zumrutFiltresi = ColorFilter.matrix(<double>[
  0.45, 0, 0, 0, 0, //
  0, 0.90, 0, 0, 12, //
  0, 0, 0.75, 0, 6, //
  0, 0, 0, 1, 0, //
]);

ThemeData molaTemasi() {
  final renkler =
      ColorScheme.fromSeed(
        seedColor: MolaRenk.altin,
        brightness: Brightness.dark,
      ).copyWith(
        primary: MolaRenk.altin,
        onPrimary: MolaRenk.zemin,
        secondary: MolaRenk.altin,
        onSecondary: MolaRenk.zemin,
        surface: MolaRenk.yuzey,
        onSurface: MolaRenk.metin,
        surfaceContainerHighest: MolaRenk.yuzeyAcik,
      );
  final temel = ThemeData(
    colorScheme: renkler,
    brightness: Brightness.dark,
    fontFamily: molaGovdeYazisi,
    fontFamilyFallback: molaYaziYedegi,
  );
  TextStyle? baslik(TextStyle? s, {FontWeight agirlik = FontWeight.w600}) =>
      s?.copyWith(
        fontFamily: molaBaslikYazisi,
        fontFamilyFallback: molaYaziYedegi,
        fontWeight: agirlik,
        color: MolaRenk.metin,
      );
  final yazi = temel.textTheme;
  final sekil = RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
  return temel.copyWith(
    scaffoldBackgroundColor: MolaRenk.zemin,
    textTheme: yazi.copyWith(
      displayLarge: baslik(yazi.displayLarge),
      displayMedium: baslik(yazi.displayMedium),
      displaySmall: baslik(yazi.displaySmall),
      headlineLarge: baslik(yazi.headlineLarge),
      headlineMedium: baslik(yazi.headlineMedium),
      headlineSmall: baslik(yazi.headlineSmall),
      titleLarge: baslik(yazi.titleLarge, agirlik: FontWeight.w700),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: MolaRenk.zemin,
      foregroundColor: MolaRenk.metin,
      centerTitle: false,
      titleTextStyle: baslik(
        yazi.titleLarge,
        agirlik: FontWeight.w700,
      )?.copyWith(fontSize: 26),
    ),
    // Pencereler sayfalarla aynı koyu lacivertte (22 Aralık, Müslüm
    // Gizlilik sayfasının rengini beğendi; açık lacivert kalktı).
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: MolaRenk.zemin,
      showDragHandle: true,
      dragHandleColor: MolaRenk.altinSoluk,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: MolaRenk.yuzey.withValues(alpha: 0.92),
      selectedColor: MolaRenk.secili,
      side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.35)),
      labelStyle: yazi.labelLarge?.copyWith(color: MolaRenk.metin),
      shape: const StadiumBorder(),
      showCheckmark: false,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: MolaRenk.altin,
        foregroundColor: MolaRenk.zemin,
        shape: sekil,
        minimumSize: const Size(0, 52),
        textStyle: yazi.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 15,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: MolaRenk.metin,
        side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.5)),
        shape: sekil,
        minimumSize: const Size(0, 48),
      ),
    ),
    cardTheme: CardThemeData(
      color: MolaRenk.yuzeyAcik,
      shape: sekil,
      elevation: 6,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: MolaRenk.yuzeyAcik,
      contentTextStyle: yazi.bodyMedium?.copyWith(
        color: MolaRenk.metin,
        fontSize: 15,
      ),
      actionTextColor: MolaRenk.altin,
      behavior: SnackBarBehavior.floating,
      shape: sekil,
    ),
  );
}
