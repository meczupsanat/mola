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
  }) : tur = PinTuru.mekan;

  /// Bulunduğun yer; [simge] ulaşım türü (yürüyen, bisikletli...).
  const PinGorunumu.konum({this.simge})
    : tur = PinTuru.konum,
      renk = MolaRenk.zumrut,
      secili = false,
      adet = 1;

  /// Aranan adres ya da seçilen nokta gibi bakır renkli iğne.
  const PinGorunumu.igne({required this.simge})
    : tur = PinTuru.igne,
      renk = MolaRenk.bakir,
      secili = false,
      adet = 1;

  final PinTuru tur;
  final Color renk;
  final IconData? simge;
  final bool secili;
  final int adet;

  String get anahtar => [
    'mola',
    tur.name,
    renk.toARGB32().toRadixString(16),
    simge?.codePoint ?? 0,
    if (secili) 's',
    if (adet > 1) (adet > 9 ? '9+' : '$adet'),
  ].join('-');

  /// Mantıksal boyut (dp); resim [olcek] katı piksel olarak çizilir.
  Size get boyut => switch (tur) {
    PinTuru.mekan => const Size(64, 64),
    PinTuru.konum => const Size(48, 48),
    PinTuru.igne => const Size(44, 44),
  };

  Future<Uint8List> png(double olcek) async {
    final kayit = ui.PictureRecorder();
    final tuval = Canvas(kayit);
    tuval.scale(olcek);
    _ciz(tuval);
    final resim = await kayit.endRecording().toImage(
      (boyut.width * olcek).ceil(),
      (boyut.height * olcek).ceil(),
    );
    final veri = await resim.toByteData(format: ui.ImageByteFormat.png);
    resim.dispose();
    return veri!.buffer.asUint8List();
  }

  void _ciz(Canvas c) {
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
          renk,
        );
    }
  }

  void _mekanCiz(Canvas c) {
    final o = Offset(boyut.width / 2, boyut.height - 26);
    final dis = secili ? 23.0 : 19.0;
    // Işıltı
    c.drawCircle(
      o,
      dis + (secili ? 6 : 2),
      Paint()
        ..color = renk.withValues(alpha: secili ? 0.55 : 0.3)
        ..maskFilter = ui.MaskFilter.blur(BlurStyle.normal, secili ? 8 : 4),
    );
    // Alttaki küçük sivri uç, pinin yere bastığı nokta.
    final uc = Path()
      ..moveTo(o.dx - 6, o.dy + dis - 3)
      ..lineTo(o.dx + 6, o.dy + dis - 3)
      ..lineTo(o.dx, o.dy + dis + 7)
      ..close();
    c.drawPath(uc, Paint()..color = MolaRenk.altin);
    c.drawCircle(o, dis, Paint()..color = MolaRenk.zemin);
    c.drawCircle(
      o,
      dis - 1,
      Paint()
        ..color = MolaRenk.altin
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    c.drawCircle(o, dis - 5, Paint()..color = renk);
    if (simge != null) {
      _simgeCiz(c, simge!, o, secili ? 20 : 16, MolaRenk.zemin);
    }
    if (adet > 1) {
      final yazi = adet > 9 ? '9+' : '$adet';
      final ressam = TextPainter(
        text: TextSpan(
          text: yazi,
          style: const TextStyle(
            color: MolaRenk.zemin,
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
      c.drawRRect(kutu, Paint()..color = MolaRenk.altin);
      c.drawRRect(
        kutu,
        Paint()
          ..color = MolaRenk.zemin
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
    final r = simge == null ? 9.0 : 16.0;
    c.drawCircle(
      o,
      r + 4,
      Paint()
        ..color = MolaRenk.zumrut.withValues(alpha: 0.45)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawCircle(o, r, Paint()..color = MolaRenk.zumrut);
    c.drawCircle(
      o,
      r,
      Paint()
        ..color = MolaRenk.metin
        ..style = PaintingStyle.stroke
        ..strokeWidth = simge == null ? 3 : 2,
    );
    if (simge != null) _simgeCiz(c, simge!, o, 20, MolaRenk.zemin);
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
enum PinTuru { mekan, konum, igne }
