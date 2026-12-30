import 'package:material_ui/material_ui.dart';

import 'dil.dart';

/// Bir görünümün renkleri. Gece paleti MOLA logosundan (Müslüm'ün seçimi,
/// 22 Aralık 2026); gündüz paleti Gemini'nin güneşte okunan açık önerisinden
/// (Müslüm, 28 Aralık 2026: "gündüz renkleri Gemini'den, gece bizim").
class MolaPalet {
  const MolaPalet({
    required this.gunduz,
    required this.zemin,
    required this.yuzey,
    required this.yuzeyAcik,
    required this.zumrut,
    required this.secili,
    required this.altin,
    required this.altinSoluk,
    required this.altinIsik,
    required this.altinParlak,
    required this.altinGolge,
    required this.mercan,
    required this.bakir,
    required this.yaprak,
    required this.cam,
    required this.camParlak,
    required this.gok,
    required this.erguvan,
    required this.nar,
    required this.uyari,
    required this.metin,
    required this.metinIkincil,
    required this.zeminUst,
    required this.zeminAlt,
  });

  final bool gunduz;
  final Color zemin;
  final Color yuzey;
  final Color yuzeyAcik;
  final Color zumrut;
  final Color secili;
  final Color altin;
  final Color altinSoluk;
  final Color altinIsik;
  final Color altinParlak;
  final Color altinGolge;
  final Color mercan;
  final Color bakir;
  final Color yaprak;
  final Color cam;
  final Color camParlak;
  final Color gok;
  final Color erguvan;
  final Color nar;
  final Color uyari;
  final Color metin;
  final Color metinIkincil;

  /// Zemin geçişinin açık ve koyu uçları.
  final Color zeminUst;
  final Color zeminAlt;

  List<Color> get _renkler => [
    zumrut,
    altin,
    altinSoluk,
    altinParlak,
    mercan,
    bakir,
    yaprak,
    gok,
    erguvan,
    nar,
    uyari,
    metin,
    metinIkincil,
  ];

  /// Gece: gece mavisi zemin ve üç boyutlu, parlak eski altın. 26 Aralık'ta
  /// lacivert biraz morla ısındı ("soğuk olmasın"). Sıcaklık için bakır, nar
  /// ve fildişi; zümrüt yalnız doğa ve onay işaretlerinde.
  static const gece = MolaPalet(
    gunduz: false,
    zemin: Color(0xFF0A1630),
    yuzey: Color(0xFF13203F),
    yuzeyAcik: Color(0xFF1B2A4E),
    zumrut: Color(0xFF3FC7A0),
    secili: Color(0xFF34477E),
    altin: Color(0xFFE6A24A),
    altinSoluk: Color(0xFFCB8F40),
    altinIsik: Color(0xFFF7E3A3),
    altinParlak: Color(0xFFFDC062),
    altinGolge: Color(0xFF9A5A22),
    mercan: Color(0xFFE07A5F),
    bakir: Color(0xFFE08A4F),
    yaprak: Color(0xFF2FA67C),
    cam: Color(0xFF0E4A3C),
    camParlak: Color(0xFF14684F),
    gok: Color(0xFF6FA8DC),
    erguvan: Color(0xFFB07CC6),
    nar: Color(0xFFE36A57),
    uyari: Color(0xFFF07167),
    metin: Color(0xFFFFF4DD),
    metinIkincil: Color(0xFFC4C1D6),
    zeminUst: Color(0xFF1A2550),
    zeminAlt: Color(0xFF050C20),
  );

  /// Gündüz: parşömen zemin, koyu petrol yazı, bakır vurgu. Küçük yazıda
  /// kullanılan her renk açık zemine karşı en az 4.5:1 okunur.
  static const gunduzPaleti = MolaPalet(
    gunduz: true,
    zemin: Color(0xFFF5EFE2),
    yuzey: Color(0xFFFFFBF2),
    yuzeyAcik: Color(0xFFEAE0CC),
    zumrut: Color(0xFF186F53),
    secili: Color(0xFFE2CFA6),
    altin: Color(0xFF9A5418),
    altinSoluk: Color(0xFF8A4E1C),
    altinIsik: Color(0xFF8A4E1C),
    altinParlak: Color(0xFFB56A1E),
    altinGolge: Color(0xFF7A4515),
    mercan: Color(0xFFA84A33),
    bakir: Color(0xFFA0521F),
    yaprak: Color(0xFF1C7C5E),
    cam: Color(0xFFD6E6DA),
    camParlak: Color(0xFFBFD9C8),
    gok: Color(0xFF2D679C),
    erguvan: Color(0xFF7A4693),
    nar: Color(0xFFB23E31),
    uyari: Color(0xFFB23A2C),
    metin: Color(0xFF092030),
    metinIkincil: Color(0xFF4D5E6B),
    zeminUst: Color(0xFFFFFBF2),
    zeminAlt: Color(0xFFE9DEC8),
  );
}

/// Gece paletinin sabit kopyası: haritadaki pinler gibi her görünümde
/// aynı kalan çizimler için.
class GeceRenk {
  static const zemin = Color(0xFF0A1630);
  static const yuzey = Color(0xFF13203F);
  static const yuzeyAcik = Color(0xFF1B2A4E);
  static const zumrut = Color(0xFF3FC7A0);
  static const secili = Color(0xFF34477E);
  static const altin = Color(0xFFE6A24A);
  static const altinSoluk = Color(0xFFCB8F40);
  static const altinIsik = Color(0xFFF7E3A3);
  static const altinParlak = Color(0xFFFDC062);
  static const altinGolge = Color(0xFF9A5A22);
  static const mercan = Color(0xFFE07A5F);
  static const bakir = Color(0xFFE08A4F);
  static const yaprak = Color(0xFF2FA67C);
  static const cam = Color(0xFF0E4A3C);
  static const camParlak = Color(0xFF14684F);
  static const gok = Color(0xFF6FA8DC);
  static const erguvan = Color(0xFFB07CC6);
  static const nar = Color(0xFFE36A57);
  static const uyari = Color(0xFFF07167);
  static const metin = Color(0xFFFFF4DD);
  static const metinIkincil = Color(0xFFC4C1D6);
  static const zeminUst = Color(0xFF1A2550);
  static const zeminAlt = Color(0xFF050C20);
}

/// Gündüz paletindeki bir rengin gece paletindeki karşılığı; paletlerde
/// olmayan renk olduğu gibi döner.
Color geceKarsiligi(Color c) {
  final g = MolaPalet.gunduzPaleti._renkler;
  final k = MolaPalet.gece._renkler;
  for (var i = 0; i < g.length; i++) {
    if (g[i] == c) return k[i];
  }
  return c;
}

/// O an kullanılan palet. [paletiSec] değiştirir; [MolaRenk] her okumada
/// buradan alır.
MolaPalet _palet = MolaPalet.gece;
MolaPalet get etkinPalet => _palet;
void paletiSec(MolaPalet p) => _palet = p;

/// MOLA'nın renkleri. Değerler o anki görünümün paletinden gelir.
class MolaRenk {
  static Color get zemin => _palet.zemin;
  static Color get yuzey => _palet.yuzey;
  static Color get yuzeyAcik => _palet.yuzeyAcik;
  static Color get zumrut => _palet.zumrut;

  /// Seçili çip: zeminden belirgin, sıcak ton.
  static Color get secili => _palet.secili;

  /// Düz altın: simgeler ve ince çizgiler. Yazı ve düğmelerde
  /// [altinMetal] geçişi kullanılır.
  static Color get altin => _palet.altin;
  static Color get altinSoluk => _palet.altinSoluk;

  /// Logodaki altının ışık ve gölge tonları.
  static Color get altinIsik => _palet.altinIsik;
  static Color get altinParlak => _palet.altinParlak;
  static Color get altinGolge => _palet.altinGolge;
  static Color get mercan => _palet.mercan;

  /// Bakır cezve rengi: mola noktaları ve sayaç.
  static Color get bakir => _palet.bakir;

  /// Park ve doğa yerleri.
  static Color get yaprak => _palet.yaprak;

  /// Zeminde hafif ışık olarak çam yeşili.
  static Color get cam => _palet.cam;
  static Color get camParlak => _palet.camParlak;

  /// Seyir noktaları: gök mavisi.
  static Color get gok => _palet.gok;

  /// Sanat ve sahne: erguvan moru.
  static Color get erguvan => _palet.erguvan;

  /// Nar kırmızısı: küçük, seyrek vurgular.
  static Color get nar => _palet.nar;

  /// Uyarı yazısı: zemine karşı okunacak kadar belirgin nar tonu.
  static Color get uyari => _palet.uyari;

  /// Ana yazı ve ikincil yazı.
  static Color get metin => _palet.metin;
  static Color get metinIkincil => _palet.metinIkincil;

  /// Altın, zümrüt ya da nar dolgunun üstündeki yazı ve simge: gündüzde
  /// koyu doygun renklerin üstünde sıcak beyaz, gecede açık altının
  /// üstünde koyu lacivert.
  static Color get altinUstu =>
      _palet.gunduz ? const Color(0xFFFFFBF2) : const Color(0xFF0A1630);

  /// Haritadaki pinler ve işaretler: her iki görünümde de koyu kalır, açık
  /// gündüz haritasında da seçilir.
  static const pinZemini = Color(0xFF0A1630);
}

/// Logodaki gibi üç boyutlu altın: üstte ışık, ortada parlak altın,
/// altta koyu bakır gölge.
const altinMetal = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFFF7E3A3),
    Color(0xFFFDC062),
    Color(0xFFF0B055),
    Color(0xFFD99A45),
    Color(0xFFB0732F),
  ],
  stops: [0, 0.3, 0.6, 0.85, 1],
);

/// Logodaki zemin gibi geçişli petrol laciverdi: üstte biraz açık,
/// aşağı doğru koyulaşır.
LinearGradient get zeminGecisi => LinearGradient(
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  colors: [_palet.zeminUst, _palet.zemin, _palet.zeminAlt],
  stops: const [0, 0.45, 1],
);

/// Silme gibi geri alınamaz işlerin düğmesi: altın değil, uyarı renginde
/// (Gemini raporu: altın yalnız ana düğmelerde).
ButtonStyle tehlikeDugmeStili() => FilledButton.styleFrom(
  backgroundColor: MolaRenk.uyari,
  foregroundColor: const Color(0xFFFFFFFF),
  backgroundBuilder: (context, durum, child) => child!,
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
        brightness: _palet.gunduz ? Brightness.light : Brightness.dark,
      ).copyWith(
        primary: MolaRenk.altin,
        onPrimary: MolaRenk.altinUstu,
        secondary: MolaRenk.altin,
        onSecondary: MolaRenk.altinUstu,
        surface: MolaRenk.yuzey,
        onSurface: MolaRenk.metin,
        surfaceContainerHighest: MolaRenk.yuzeyAcik,
        secondaryContainer: MolaRenk.secili,
        onSecondaryContainer: MolaRenk.metin,
      );
  final temel = ThemeData(
    colorScheme: renkler,
    brightness: _palet.gunduz ? Brightness.light : Brightness.dark,
    fontFamily: molaGovdeYazisi,
    fontFamilyFallback: molaYaziYedegi,
  );
  TextStyle? baslik(TextStyle? s, {FontWeight agirlik = FontWeight.w600}) =>
      s?.copyWith(
        fontFamily: molaBaslikYazisi,
        fontFamilyFallback: molaYaziYedegi,
        fontWeight: agirlik,
        color: MolaRenk.metin,
        fontFeatures: const [FontFeature.liningFigures()],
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
    // Her pencere aynı zeminde durur; kendi rengini vermeyen pencere
    // kahverengi kalıyordu.
    dialogTheme: DialogThemeData(backgroundColor: MolaRenk.yuzey),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: MolaRenk.zemin,
      showDragHandle: false,
      clipBehavior: Clip.antiAlias,
      dragHandleColor: MolaRenk.altinSoluk,
      shape: const RoundedRectangleBorder(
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
      backgroundColor: MolaRenk.yuzey,
      elevation: 1,
      contentTextStyle: yazi.bodyMedium?.copyWith(
        color: MolaRenk.metin,
        fontSize: 13.5,
      ),
      actionTextColor: MolaRenk.altin,
      behavior: SnackBarBehavior.floating,
      // Haritadaki alt bandın (dört simge ve küre) üstünde dursun.
      insetPadding: const EdgeInsets.fromLTRB(12, 0, 12, 68),
      shape: sekil.copyWith(
        side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.42)),
      ),
    ),
  );
}
