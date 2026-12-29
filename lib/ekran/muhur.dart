import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../model/mekan.dart';
import '../tema.dart';
import '../dil.dart';
import 'bilesenler.dart';

/// Bir yerin MOLA mührü: çevresinde yerin adı, ortada türünün simgesi,
/// altında ilk uğrama tarihi. Hikâyesi yerinde dinlenen yerin mührü altın.
/// Henüz uğranmamış yer soluk, kesik çizgili bir boşluk olarak görünür.
class MolaMuhru extends StatelessWidget {
  const MolaMuhru({
    super.key,
    required this.mekan,
    this.tarih,
    this.ugrandi = true,
    this.dinlendi = false,
    this.cap = 92,
  });

  final Mekan mekan;
  final DateTime? tarih;
  final bool ugrandi;
  final bool dinlendi;
  final double cap;

  Color get renk => !ugrandi
      ? MolaRenk.metinIkincil.withValues(alpha: 0.35)
      : turRengi(mekan.tur);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: muhurAciklamasi(mekan, ugrandi: ugrandi, dinlendi: dinlendi),
      child: SizedBox.square(
        dimension: cap,
        child: CustomPaint(
          painter: _MuhurBoyasi(
            ad: mekan.ad,
            tarih: ugrandi ? muhurTarihi(tarih) : '',
            renk: renk,
            bos: !ugrandi,
            altin: ugrandi && dinlendi,
            temel: DefaultTextStyle.of(context).style,
          ),
          child: Center(
            child: Icon(turIkonu(mekan.tur), size: cap * 0.28, color: renk),
          ),
        ),
      ),
    );
  }
}

/// Mührün altındaki kısa tarih, ör. 21.12.2026; tarih yoksa boş.
String muhurTarihi(DateTime? z) {
  if (z == null) return '';
  String iki(int n) => n.toString().padLeft(2, '0');
  return '${iki(z.day)}.${iki(z.month)}.${z.year}';
}

/// Ekran okuyucu için mührün açıklaması.
String muhurAciklamasi(
  Mekan m, {
  required bool ugrandi,
  required bool dinlendi,
}) {
  if (!ugrandi) return ceviri.m0HenuzMuhurYok(m.ad);
  if (dinlendi) {
    return ceviri.m0AltinMuhurHikayesiYerindeDinlendi(m.ad);
  }
  return ceviri.m0Muhur(m.ad);
}

/// Mührün çevresine sığacak ad: uzun adlar kısaltılır.
String muhurAdi(String ad, {int enFazla = 24}) {
  // Yer adları Türkçe: "Camii" büyük harfle "CAMİİ" olur, noktasız I değil.
  final b = ad.replaceAll('i', 'İ').toUpperCase();
  return b.length <= enFazla
      ? b
      : '${b.substring(0, enFazla - 1).trimRight()}…';
}

class _MuhurBoyasi extends CustomPainter {
  _MuhurBoyasi({
    required this.ad,
    required this.tarih,
    required this.renk,
    required this.bos,
    required this.altin,
    required this.temel,
  });

  final String ad;
  final String tarih;
  final Color renk;
  final bool bos;
  final bool altin;
  final TextStyle temel;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final merkez = Offset(r, r);
    final kalem = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;
    if (altin) {
      canvas.drawCircle(
        merkez,
        r * 0.94,
        Paint()..color = renk.withValues(alpha: 0.12),
      );
    }
    if (bos) {
      _kesikDaire(canvas, merkez, r * 0.94, kalem);
    } else {
      canvas.drawCircle(merkez, r * 0.94, kalem);
      if (altin) {
        canvas.drawCircle(
          merkez,
          r * 0.86,
          Paint()
            ..color = MolaRenk.altin.withValues(alpha: 0.9)
            ..style = PaintingStyle.stroke
            ..strokeWidth = r * 0.02,
        );
      }
      canvas.drawCircle(merkez, r * 0.62, kalem..strokeWidth = r * 0.025);
    }
    final yazi = temel.copyWith(
      color: renk,
      fontSize: r * 0.19,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
    );
    _yayaYaz(canvas, merkez, r * 0.78, muhurAdi(ad), yazi, ust: true);
    if (tarih.isNotEmpty) {
      _yayaYaz(
        canvas,
        merkez,
        r * 0.78,
        tarih,
        yazi.copyWith(fontWeight: FontWeight.w500),
        ust: false,
      );
    }
  }

  void _kesikDaire(Canvas c, Offset m, double r, Paint p) {
    const parca = 28;
    for (var i = 0; i < parca; i++) {
      final a = 2 * math.pi * i / parca;
      c.drawArc(
        Rect.fromCircle(center: m, radius: r),
        a,
        math.pi / parca,
        false,
        p,
      );
    }
  }

  /// Metni dairenin üst yayına soldan sağa, alt yayına da soldan sağa,
  /// harfler dik okunacak biçimde dizer.
  void _yayaYaz(
    Canvas c,
    Offset m,
    double r,
    String metin,
    TextStyle stil, {
    required bool ust,
  }) {
    // Arapça harfler birbirine bağlanır ve sağdan sola okunur: harf harf
    // değil kelime kelime, ters sırayla yaya dizilir.
    final arapca = RegExp(r'[\u0600-\u06FF]').hasMatch(metin);
    final parcalar = arapca
        ? metin
              .split(' ')
              .where((k) => k.isNotEmpty)
              .toList()
              .reversed
              .map((k) => ' $k ')
        : metin.characters;
    final harfler = [
      for (final h in parcalar)
        TextPainter(
          text: TextSpan(text: h, style: stil),
          textDirection: arapca ? TextDirection.rtl : TextDirection.ltr,
        )..layout(),
    ];
    final toplam = harfler.fold<double>(0, (t, h) => t + h.width);
    // Yazı en fazla yayın %80'ini kaplasın.
    final olcek = math.min(1.0, (math.pi * r * 0.8) / toplam);
    var aci =
        (ust ? -math.pi / 2 : math.pi / 2) +
        (ust ? -1 : 1) * (toplam * olcek / r) / 2;
    for (final h in harfler) {
      final w = h.width * olcek;
      final yarim = (w / r) / 2;
      aci += ust ? yarim : -yarim;
      c.save();
      c.translate(m.dx + r * math.cos(aci), m.dy + r * math.sin(aci));
      c.rotate(ust ? aci + math.pi / 2 : aci - math.pi / 2);
      c.scale(olcek);
      h.paint(c, Offset(-h.width / 2, -h.height / 2));
      c.restore();
      aci += ust ? yarim : -yarim;
    }
  }

  @override
  bool shouldRepaint(_MuhurBoyasi o) =>
      o.ad != ad ||
      o.tarih != tarih ||
      o.renk != renk ||
      o.bos != bos ||
      o.altin != altin;
}
