import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';

/// Ana ekranın altındaki Şehrin nabzı küresi: koyu kürenin içinde renkli,
/// yarı saydam şeritler her zaman yavaşça dönüp birbirine dolanır. Yakında
/// yeni not varken ayrıca kalp gibi atar: önce derine çekilir, sonra iki
/// vuruşla öne gelir. Telefonda "hareketi azalt" açıksa hiç kıpırdamaz.
class SehrinNabziKuresi extends StatefulWidget {
  const SehrinNabziKuresi({
    super.key,
    required this.canli,
    required this.onTap,
    this.cap = 72,
  });

  final bool canli;
  final VoidCallback onTap;
  final double cap;

  /// Testlerde küre durur; sürekli dönen küre ekranın yerleşmesini bekleyen
  /// testleri bitmez kılar. Testte canlıyken yine atar.
  static bool sessizDonus = true;

  @override
  State<SehrinNabziKuresi> createState() => _SehrinNabziKuresiState();
}

class _SehrinNabziKuresiState extends State<SehrinNabziKuresi>
    with SingleTickerProviderStateMixin {
  // Bir tur 9,6 sn: altı kalp atışı, şeritlerin bir dönüşü.
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 9600),
  );

  bool get _oynasin =>
      !MediaQuery.disableAnimationsOf(context) &&
      (SehrinNabziKuresi.sessizDonus || widget.canli);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _ayarla();
  }

  @override
  void didUpdateWidget(SehrinNabziKuresi eski) {
    super.didUpdateWidget(eski);
    _ayarla();
  }

  void _ayarla() {
    if (_oynasin) {
      if (!_c.isAnimating) _c.repeat();
    } else if (_c.isAnimating) {
      _c.stop();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = dil('Şehrin nabzı', 'City pulse');
    return Semantics(
      button: true,
      label: widget.canli
          ? dil('$ad, yakında yeni not var', '$ad, new notes nearby')
          : ad,
      excludeSemantics: true,
      child: Tooltip(
        message: ad,
        child: GestureDetector(
          key: const ValueKey('sehrin-nabzi'),
          onTap: widget.onTap,
          child: SizedBox.square(
            dimension: widget.cap + 12,
            child: Stack(
              alignment: Alignment.center,
              children: [
                RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (_, _) => CustomPaint(
                      size: Size.square(widget.cap),
                      painter: _KurePainter(t: _c.value, atiyor: widget.canli),
                    ),
                  ),
                ),
                if (widget.canli)
                  Positioned(
                    top: 4,
                    right: 6,
                    child: Container(
                      key: const ValueKey('sehrin-nabzi-yeni'),
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: MolaRenk.metin,
                        border: Border.all(color: MolaRenk.zemin, width: 3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KurePainter extends CustomPainter {
  _KurePainter({required this.t, required this.atiyor});

  final double t;
  final bool atiyor;

  static const _renkler = [
    [Color(0xFFF2C98D), Color(0xFFE0A85E), Color(0xFFD9708A)],
    [Color(0xFF8A7CF0), Color(0xFF5FB6D9)],
    [Color(0xFFD9708A), Color(0xFFB7A6FF)],
    [Color(0xFF5FB6D9), Color(0xFF8A7CF0)],
  ];

  /// Kalp atışı: derine çekiliş, iki vuruş, dinlenme.
  static double _kalp(double p) {
    double ara(double a, double b, double x) =>
        a + (b - a) * Curves.easeInOut.transform(x.clamp(0, 1));
    if (p < 0.10) return ara(0.80, 1.08, p / 0.10);
    if (p < 0.18) return ara(1.08, 0.90, (p - 0.10) / 0.08);
    if (p < 0.28) return ara(0.90, 1.03, (p - 0.18) / 0.10);
    if (p < 0.45) return ara(1.03, 0.80, (p - 0.28) / 0.17);
    return 0.80;
  }

  @override
  void paint(Canvas c, Size s) {
    final o = s.center(Offset.zero);
    final r = s.width / 2;
    final atis = atiyor ? (t * 6) % 1.0 : 0.6;
    final olcek = atiyor ? _kalp(atis) : 0.86;
    final parilti = atiyor ? (olcek - 0.8) / 0.28 : 0.15;

    // Dış ışık
    c.drawCircle(
      o,
      r,
      Paint()
        ..color = MolaRenk.altin.withValues(alpha: 0.25 + 0.25 * parilti)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 10),
    );
    // Koyu küre
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          o.translate(-r * 0.15, -r * 0.2),
          r * 1.2,
          const [Color(0xFF1D2A52), Color(0xFF070D20)],
        ),
    );
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: r - 1)));
    // Ortadaki çekirdek ışığı
    c.drawCircle(
      o,
      r * 0.55,
      Paint()
        ..shader = ui.Gradient.radial(
          o,
          r * 0.55,
          [
            const Color(0xFFFFF2DC).withValues(alpha: 0.6 * parilti),
            const Color(0xFFE0A85E).withValues(alpha: 0.3 * parilti),
            const Color(0x00E0A85E),
          ],
          [0, 0.35, 1],
        ),
    );
    c.translate(o.dx, o.dy);
    c.scale(olcek);
    final don = t * 2 * math.pi;
    for (var i = 0; i < _renkler.length; i++) {
      final aci = don * (i.isEven ? 1 : -0.7) + i * math.pi * 2 / 3;
      final kivrim = math.cos(t * 2 * math.pi * (1.4 + i * 0.3) + i);
      c.save();
      c.rotate(aci);
      // Şerit kendi etrafında kıvrılır: dikeyde daralıp genişler.
      c.scale(1, 0.35 + 0.65 * kivrim.abs());
      final w = r * 0.95;
      final serit = Path()
        ..moveTo(-w, r * 0.1)
        ..cubicTo(-w * 0.5, -r * 0.95, w * 0.5, -r * 0.95, w, r * 0.1)
        ..cubicTo(w * 0.45, -r * 0.1, -w * 0.45, -r * 0.1, -w, r * 0.1)
        ..close();
      c.drawPath(
        serit,
        Paint()
          ..blendMode = BlendMode.screen
          ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 2.2)
          ..shader = ui.Gradient.linear(
            Offset(-w, 0),
            Offset(w, 0),
            _renkler[i],
            _renkler[i].length == 3 ? const [0, 0.5, 1] : null,
          )
          ..color = Colors.white.withValues(alpha: i == 3 ? 0.5 : 0.75),
      );
      c.restore();
    }
    c.restore();
    // Parlaklık ve kenar
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          o.translate(-r * 0.3, -r * 0.5),
          r * 0.8,
          const [Color(0x59FFFFFF), Color(0x00FFFFFF)],
        ),
    );
    c.drawCircle(
      o,
      r - 0.5,
      Paint()
        ..color = const Color(0x4DF6D6A4)
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_KurePainter e) => e.t != t || e.atiyor != atiyor;
}
