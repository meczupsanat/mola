import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// Mapbox haritasına konan pin ve işaretlerin görünümü.
///
/// Mapbox pinleri Flutter bileşeni olarak değil, resim olarak çizer. Bu
/// sınıf uygulamadaki pinlerin aynısını bir tuvale çizip PNG verir; aynı
/// görünüm bir kez çizilir, anahtarıyla tekrar kullanılır.
class PinGorunumu {
  const PinGorunumu.mekan({
    required this.renk,
    required this.simge,
    this.secili = false,
    this.adet = 1,
    this.foto,
    this.fotoId,
  }) : tur = PinTuru.mekan,
       balonBaslik = null,
       balonMetin = null;

  /// Bulunduğun yer; [simge] ulaşım türü (yürüyen, bisikletli...).
  const PinGorunumu.konum({this.simge})
    : tur = PinTuru.konum,
      balonBaslik = null,
      balonMetin = null,
      renk = GeceRenk.zumrut,
      secili = false,
      adet = 1,
      foto = null,
      fotoId = null;

  /// Aranan adres ya da seçilen nokta gibi bakır renkli iğne.
  const PinGorunumu.igne({required this.simge})
    : tur = PinTuru.igne,
      balonBaslik = null,
      balonMetin = null,
      renk = GeceRenk.bakir,
      secili = false,
      adet = 1,
      foto = null,
      fotoId = null;

  /// Ulaşım, şarj ya da tuvalet: küçük, sade bir kare.
  const PinGorunumu.hizmet({required this.simge, required this.renk})
    : tur = PinTuru.hizmet,
      balonBaslik = null,
      balonMetin = null,
      secili = false,
      adet = 1,
      foto = null,
      fotoId = null;

  /// Şehrin nabzından anlık not balonu: üstte yerin adı, altında not,
  /// ucunda notun yerini gösteren parlak altın nokta. [acik] ise büyür ve
  /// notun tamamı görünür.
  const PinGorunumu.balon({
    required String this.balonBaslik,
    required String this.balonMetin,
    bool acik = false,
  }) : tur = PinTuru.balon,
       renk = GeceRenk.altin,
       simge = null,
       secili = acik,
       adet = 1,
       foto = null,
       fotoId = null;

  /// Rota seçerken yolun yanında duran süre balonu: üstte "12 dk", altında
  /// yolu ayıran özellik ("En aydınlık"). Seçili yolunki altın renklidir.
  const PinGorunumu.sure({
    required String this.balonBaslik,
    required String this.balonMetin,
    this.secili = false,
  }) : tur = PinTuru.sure,
       renk = GeceRenk.altin,
       simge = null,
       adet = 1,
       foto = null,
       fotoId = null;

  final PinTuru tur;
  final String? balonBaslik;
  final String? balonMetin;
  final Color renk;

  /// Pinler her görünümde gece renkleriyle çizilir: koyu pin zemininde
  /// parlak renk okunur.
  Color get _renk => geceKarsiligi(renk);
  final IconData? simge;
  final bool secili;
  final int adet;

  /// Yerin küçük fotoğrafı; varsa simgenin yerine çizilir.
  final ui.Image? foto;

  /// Fotoğrafın ait olduğu yer; aynı görünüm tekrar çizilmesin diye
  /// anahtara girer.
  final String? fotoId;

  bool get _fotoluMu => foto != null && fotoId != null;

  /// Şarj noktası: kutusuz, yalnız şimşek.
  bool get _yalinMi =>
      tur == PinTuru.hizmet &&
      simge?.codePoint == Icons.electric_bolt.codePoint;

  String get anahtar => [
    'mola',
    tur.name,
    renk.toARGB32().toRadixString(16),
    simge?.codePoint ?? 0,
    if (secili) 's',
    if (adet > 1) (adet > 9 ? '9+' : '$adet'),
    if (_fotoluMu) 'f:$fotoId',
    if (tur == PinTuru.balon || tur == PinTuru.sure)
      '${Object.hash(balonBaslik, balonMetin)}',
  ].join('-');

  /// Mantıksal boyut (dp); resim [olcek] katı piksel olarak çizilir.
  Size get boyut => switch (tur) {
    // Seçili pin büyür: tuval de büyür ki ışıltı, alt uç ve sayı rozeti
    // kenardan kesilmesin.
    PinTuru.mekan =>
      _fotoluMu
          ? (secili ? const Size(96, 96) : const Size(80, 80))
          : (secili ? const Size(76, 76) : const Size(64, 64)),
    // Ulaşım simgesi sekiz köşeli yıldızın içinde durur; yıldız büyüktür.
    PinTuru.konum => simge == null ? const Size(48, 48) : const Size(64, 64),
    PinTuru.igne => const Size(44, 44),
    PinTuru.hizmet => _yalinMi ? const Size(28, 28) : const Size(30, 30),
    PinTuru.balon => _balonDuzeni().boyut,
    PinTuru.sure => _sureDuzeni().boyut,
  };

  static const _balonUc = 18.0;

  ({Size boyut, TextPainter baslik, TextPainter metin}) _balonDuzeni() {
    final enGenis = secili ? 220.0 : 160.0;
    final baslik = TextPainter(
      text: TextSpan(
        text: buyukHarf(balonBaslik ?? ''),
        style: TextStyle(
          color: GeceRenk.altin,
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
      maxLines: 1,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: enGenis);
    final metin = TextPainter(
      text: TextSpan(
        text: balonMetin ?? '',
        style: TextStyle(
          color: const Color(0xFFFBF4EA),
          fontSize: secili ? 13 : 11,
          height: 1.25,
        ),
      ),
      maxLines: secili ? 8 : 3,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: enGenis);
    final w = (baslik.width > metin.width ? baslik.width : metin.width) + 18;
    final h = baslik.height + metin.height + 14;
    return (
      boyut: Size(w < 60 ? 60 : w, h + _balonUc),
      baslik: baslik,
      metin: metin,
    );
  }

  static const _sureUc = 7.0;

  ({Size boyut, TextPainter baslik, TextPainter metin}) _sureDuzeni() {
    TextPainter yaz(String s, double boy, FontWeight kalin, Color renk) =>
        TextPainter(
          text: TextSpan(
            text: s,
            style: TextStyle(
              fontFamily: molaGovdeYazisi,
              fontFamilyFallback: molaYaziYedegi,
              color: renk,
              fontSize: boy,
              height: 1.2,
              fontWeight: kalin,
            ),
          ),
          maxLines: 1,
          ellipsis: '…',
          textDirection: s.contains(RegExp('[\u0600-\u06FF]'))
              ? TextDirection.rtl
              : TextDirection.ltr,
        )..layout(maxWidth: 130);
    final baslik = yaz(
      balonBaslik ?? '',
      14,
      FontWeight.w700,
      secili ? const Color(0xFF1A1208) : GeceRenk.metin,
    );
    final metin = yaz(
      balonMetin ?? '',
      12,
      FontWeight.w500,
      secili ? const Color(0xFF3A260C) : const Color(0xFFC4C1D6),
    );
    final g = baslik.width > metin.width ? baslik.width : metin.width;
    return (
      boyut: Size(g + 20, baslik.height + metin.height + 10 + _sureUc),
      baslik: baslik,
      metin: metin,
    );
  }

  void _sureCiz(Canvas c) {
    final d = _sureDuzeni();
    final w = d.boyut.width;
    final h = d.boyut.height - _sureUc;
    final sekil = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(1, 1, w - 2, h - 1),
          const Radius.circular(11),
        ),
      );
    final uc = Path()
      ..moveTo(w / 2 - 6, h - 1)
      ..lineTo(w / 2, h + _sureUc - 1)
      ..lineTo(w / 2 + 6, h - 1)
      ..close();
    final tam = Path.combine(PathOperation.union, sekil, uc);
    c.drawPath(
      tam,
      Paint()..color = secili ? GeceRenk.altinParlak : GeceRenk.zemin,
    );
    c.drawPath(
      tam,
      Paint()
        ..color = secili
            ? GeceRenk.zemin
            : GeceRenk.altin.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    d.baslik.paint(c, Offset((w - d.baslik.width) / 2, 6));
    d.metin.paint(c, Offset((w - d.metin.width) / 2, 6 + d.baslik.height));
  }

  void _balonCiz(Canvas c) {
    final d = _balonDuzeni();
    final w = d.boyut.width;
    final h = d.boyut.height - _balonUc;
    final kutu = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.5, 0.5, w - 1, h - 1),
      const Radius.circular(11),
    );
    final orta = w / 2;
    final kuyruk = Path()
      ..moveTo(orta - 6, h - 1)
      ..lineTo(orta, h + 6)
      ..lineTo(orta + 6, h - 1)
      ..close();
    final zemin = Paint()
      ..shader = ui.Gradient.linear(Offset.zero, Offset(w, h), const [
        Color(0xF02A3D6A),
        Color(0xF03B2F45),
      ]);
    c.drawPath(
      Path()
        ..addRRect(kutu)
        ..addPath(kuyruk, Offset.zero),
      zemin,
    );
    final kenar = Paint()
      ..color = GeceRenk.altin.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    c.drawRRect(kutu, kenar);
    d.baslik.paint(c, const Offset(9, 6));
    d.metin.paint(c, Offset(9, 8 + d.baslik.height));
    // Notun yerini gösteren fener gibi parlayan altın nokta.
    final nokta = Offset(orta, d.boyut.height - 5);
    c.drawCircle(
      nokta,
      7,
      Paint()
        ..color = GeceRenk.altin.withValues(alpha: 0.45)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 4),
    );
    c.drawCircle(nokta, 4, Paint()..color = GeceRenk.altinParlak);
  }

  Future<Uint8List> png(double olcek) async {
    final kayit = ui.PictureRecorder();
    final tuval = Canvas(kayit);
    tuval.scale(olcek);
    ciz(tuval);
    final cizim = kayit.endRecording();
    final resim = await cizim.toImage(
      (boyut.width * olcek).ceil(),
      (boyut.height * olcek).ceil(),
    );
    cizim.dispose();
    final veri = await resim.toByteData(format: ui.ImageByteFormat.png);
    resim.dispose();
    return veri!.buffer.asUint8List();
  }

  /// Resmi tuvale çizer; süre balonunu düz harita da böyle kullanır.
  void ciz(Canvas c) {
    switch (tur) {
      case PinTuru.mekan:
        _mekanCiz(c);
      case PinTuru.konum:
        _konumCiz(c);
      case PinTuru.igne:
        _simgeCiz(
          c,
          simge!,
          Offset(boyut.width / 2, boyut.height / 2),
          40,
          _renk,
        );
      case PinTuru.balon:
        _balonCiz(c);
      case PinTuru.sure:
        _sureCiz(c);
      case PinTuru.hizmet when _yalinMi:
        // Şarj noktası kompakt çerçeveli, gölgeli küçük rozet; altındaki
        // pinden net biçimde ayrılır.
        final kutu = RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 24, 24),
          const Radius.circular(7.5),
        );
        c.drawRRect(
          kutu.shift(const Offset(0, 1)),
          Paint()
            ..color = const Color(0x55000000)
            ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 3),
        );
        c.drawRRect(kutu, Paint()..color = GeceRenk.zemin);
        c.drawRRect(
          kutu,
          Paint()
            ..color = _renk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
        _simgeCiz(c, simge!, const Offset(14, 14), 16, _renk);
      case PinTuru.hizmet:
        final kutu = RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 26, 26),
          const Radius.circular(8),
        );
        c.drawRRect(
          kutu.shift(const Offset(0, 1)),
          Paint()
            ..color = const Color(0x55000000)
            ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 3),
        );
        c.drawRRect(kutu, Paint()..color = GeceRenk.zemin);
        c.drawRRect(
          kutu,
          Paint()
            ..color = _renk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
        _simgeCiz(c, simge!, const Offset(15, 15), 16, _renk);
    }
  }

  void _mekanCiz(Canvas c) {
    final fotolu = _fotoluMu;
    final dis = fotolu ? (secili ? 30.0 : 26.0) : (secili ? 23.0 : 19.0);
    // Alt uç (dis + 7) tuvalin tam altına değer; resim alttan bağlanır.
    final o = Offset(boyut.width / 2, boyut.height - dis - 7);
    // Işıltı
    c.drawCircle(
      o,
      dis + (secili ? 6 : 2),
      Paint()
        ..color = _renk.withValues(alpha: secili ? 0.55 : 0.3)
        ..maskFilter = ui.MaskFilter.blur(BlurStyle.normal, secili ? 8 : 4),
    );
    // Alttaki küçük sivri uç, pinin yere bastığı nokta.
    final uc = Path()
      ..moveTo(o.dx - 6, o.dy + dis - 3)
      ..lineTo(o.dx + 6, o.dy + dis - 3)
      ..lineTo(o.dx, o.dy + dis + 7)
      ..close();
    c.drawPath(uc, Paint()..color = GeceRenk.altin);
    c.drawCircle(o, dis, Paint()..color = GeceRenk.zemin);
    c.drawCircle(
      o,
      dis - 1,
      Paint()
        ..color = GeceRenk.altin
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    if (fotolu) {
      // Fotoğraf daireye ortadan kırpılır; çevresinde türün rengi kalır.
      c.drawCircle(o, dis - 4, Paint()..color = _renk);
      final r = dis - 6.5;
      final f = foto!;
      final kenar = f.width < f.height ? f.width : f.height;
      final kaynak = Rect.fromCenter(
        center: Offset(f.width / 2, f.height / 2),
        width: kenar.toDouble(),
        height: kenar.toDouble(),
      );
      c.save();
      c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: r)));
      c.drawImageRect(
        f,
        kaynak,
        Rect.fromCircle(center: o, radius: r),
        Paint()..filterQuality = FilterQuality.medium,
      );
      c.restore();
    } else {
      c.drawCircle(o, dis - 5, Paint()..color = _renk);
      if (simge != null) {
        _simgeCiz(c, simge!, o, secili ? 20 : 16, GeceRenk.zemin);
      }
    }
    if (adet > 1) {
      final yazi = adet > 9 ? '9+' : '$adet';
      final ressam = TextPainter(
        text: TextSpan(
          text: yazi,
          style: TextStyle(
            fontFamily: molaGovdeYazisi,
            color: GeceRenk.zemin,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final g = (ressam.width + 10).clamp(18.0, 30.0);
      final kutu = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(o.dx + dis - 2, o.dy - dis + 2),
          width: g,
          height: 18,
        ),
        const Radius.circular(9),
      );
      c.drawRRect(kutu, Paint()..color = GeceRenk.altin);
      c.drawRRect(
        kutu,
        Paint()
          ..color = GeceRenk.zemin
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      ressam.paint(
        c,
        kutu.center - Offset(ressam.width / 2, ressam.height / 2),
      );
    }
  }

  void _konumCiz(Canvas c) {
    final o = Offset(boyut.width / 2, boyut.height / 2);
    if (simge != null) {
      konumYildiziCiz(c, o, 22);
      _simgeCiz(c, simge!, o, 21, GeceRenk.zumrut);
      return;
    }
    const r = 9.0;
    c.drawCircle(
      o,
      r + 4,
      Paint()
        ..color = GeceRenk.zumrut.withValues(alpha: 0.45)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawCircle(o, r, Paint()..color = GeceRenk.zumrut);
    c.drawCircle(
      o,
      r,
      Paint()
        ..color = GeceRenk.metin
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  static void _simgeCiz(
    Canvas c,
    IconData simge,
    Offset orta,
    double boy,
    Color renk,
  ) {
    final ressam = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(simge.codePoint),
        style: TextStyle(
          fontFamily: simge.fontFamily,
          package: simge.fontPackage,
          fontSize: boy,
          height: 1,
          color: renk,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    ressam.paint(c, orta - Offset(ressam.width / 2, ressam.height / 2));
  }
}

/// Pinin çeşidi.
enum PinTuru { mekan, konum, igne, hizmet, balon, sure }

/// Rota varken konum işareti: şehrin nabzındaki Selçuklu yıldızı. İki kare
/// iç içe, çevresinde altın ışık; [r] yıldızın ucuna kadar olan yarıçap.
void konumYildiziCiz(Canvas c, Offset o, double r) {
  c.drawCircle(
    o,
    r + 4,
    Paint()
      ..color = GeceRenk.altinParlak.withValues(alpha: 0.5)
      ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 6),
  );
  final kare = Rect.fromCenter(
    center: Offset.zero,
    width: r * math.sqrt2,
    height: r * math.sqrt2,
  );
  c.save();
  c.translate(o.dx, o.dy);
  for (final boya in [
    Paint()..color = GeceRenk.zemin,
    Paint()
      ..color = GeceRenk.altinParlak
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2,
  ]) {
    for (var i = 0; i < 2; i++) {
      c.drawRect(kare, boya);
      c.rotate(math.pi / 4);
    }
  }
  c.restore();
}
