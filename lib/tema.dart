import 'package:material_ui/material_ui.dart';

import 'dil.dart';

/// MOLA logosunun renkleri (Müslüm'ün seçimi, 22 Aralık 2026): gece mavisi
/// zemin ve üç boyutlu, parlak eski altın. 26 Aralık'ta lacivert biraz
/// morla ısındı ("soğuk olmasın"). Sıcaklık için bakır, nar ve fildişi;
/// zümrüt yalnız doğa ve onay işaretlerinde.
class MolaRenk {
  static const zemin = Color(0xFF0A1630);
  static const yuzey = Color(0xFF13203F);
  static const yuzeyAcik = Color(0xFF1B2A4E);
  static const zumrut = Color(0xFF3FC7A0);

  /// Seçili çip: zeminden belirgin, sıcak çivit.
  static const secili = Color(0xFF34477E);

  /// Düz altın: simgeler ve ince çizgiler. Yazı ve düğmelerde
  /// [altinMetal] geçişi kullanılır.
  static const altin = Color(0xFFE6A24A);
  static const altinSoluk = Color(0xFFCB8F40);

  /// Logodaki altının ışık ve gölge tonları.
  static const altinIsik = Color(0xFFF7E3A3);
  static const altinParlak = Color(0xFFFDC062);
  static const altinGolge = Color(0xFF9A5A22);
  static const mercan = Color(0xFFE07A5F);

  /// Bakır cezve rengi: mola noktaları ve sayaç.
  static const bakir = Color(0xFFE08A4F);

  /// Park ve doğa yerleri: logodaki kuşların arkasındaki çam yeşilinin
  /// biraz parlak hâli.
  static const yaprak = Color(0xFF2FA67C);

  /// Logodaki koyu çam yeşili: zeminde hafif ışık olarak.
  static const cam = Color(0xFF0E4A3C);
  static const camParlak = Color(0xFF14684F);

  /// Seyir noktaları: açık gök mavisi.
  static const gok = Color(0xFF6FA8DC);

  /// Sanat ve sahne: erguvan moru.
  static const erguvan = Color(0xFFB07CC6);

  /// Nar kırmızısı: küçük, seyrek vurgular.
  static const nar = Color(0xFFE36A57);

  /// Uyarı yazısı: koyu zeminde okunacak kadar parlak nar tonu
  /// (zemine karşı yaklaşık 6:1 kontrast).
  static const uyari = Color(0xFFF07167);

  /// Eski kâğıt fildişisi: ana yazı.
  static const metin = Color(0xFFFFF4DD);
  static const metinIkincil = Color(0xFFC4C1D6);
}

/// Logodaki gibi üç boyutlu altın: üstte ışık, ortada parlak altın,
/// altta koyu bakır gölge.
const altinMetal = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    MolaRenk.altinIsik,
    MolaRenk.altinParlak,
    Color(0xFFF0B055),
    Color(0xFFD99A45),
    Color(0xFFB0732F),
  ],
  stops: [0, 0.3, 0.6, 0.85, 1],
);

/// Logodaki zemin gibi geçişli petrol laciverdi: üstte biraz açık,
/// aşağı doğru koyulaşır.
const zeminGecisi = LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [Color(0xFF1A2550), MolaRenk.zemin, Color(0xFF050C20)],
  stops: [0, 0.45, 1],
);

/// Türkçe büyük harf: i → İ (Dart'ın toUpperCase'i noktasız I verir).
String buyukHarf(String s) => dilAyari.value == Dil.tr
    ? s.replaceAll('i', 'İ').toUpperCase()
    : s.toUpperCase();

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
        backgroundColor: const Color(0x00000000),
        disabledBackgroundColor: MolaRenk.yuzeyAcik,
        foregroundColor: const Color(0xFF2A1808),
        shape: sekil,
        backgroundBuilder: (context, durum, child) {
          if (durum.contains(WidgetState.disabled)) return child!;
          return DecoratedBox(
            decoration: BoxDecoration(
              gradient: altinMetal,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: MolaRenk.altinIsik.withValues(alpha: 0.6),
                width: 0.8,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x99000000),
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: child,
          );
        },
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
    // Kartların kenarında hafif bakır parıltısı.
    cardTheme: CardThemeData(
      color: MolaRenk.yuzeyAcik,
      shape: sekil.copyWith(
        side: BorderSide(color: MolaRenk.bakir.withValues(alpha: 0.28)),
      ),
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
