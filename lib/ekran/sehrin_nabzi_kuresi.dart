import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../tema.dart';

/// Kürenin görünümü. Müslüm, 27 Aralık 2026: Fener, İnci ve Sıvı cam
/// "güzel"; büyük ve küçük boy da seçilebilir kalsın.
enum KureGorunumu {
  fener('Fener', 'Lantern'),
  inci('İnci', 'Pearl'),
  cam('Sıvı cam', 'Liquid glass');

  const KureGorunumu(this._ad, this._adEn);
  final String _ad;
  final String _adEn;
  String get ad => dil(_ad, _adEn);

  /// Seçerken adın altındaki açıklama (Müslüm: Fener'deki yıldız Davut
  /// yıldızı sanılmasın).
  String? get aciklama =>
      this == fener ? dil('Selçuklu yıldızı', 'Seljuk star') : null;
}

/// Kürenin renk takımı (Müslüm, 28 Aralık 2026: "her birine bir kaç renk
/// ekleyelim").
enum KureRengi {
  gece('Gece tonları', 'Night tones'),
  gunduz('Gündüz tonları', 'Day tones'),
  gunBatimi('Gün batımı', 'Sunset');

  const KureRengi(this._ad, this._adEn);
  final String _ad;
  final String _adEn;
  String get ad => dil(_ad, _adEn);
}

/// Bir kürenin bir renk takımındaki renkleri.
class _KureRenkleri {
  const _KureRenkleri({
    required this.halka,
    required this.ic,
    required this.isik,
    required this.cizgi,
    required this.lekeler,
    required this.kenar,
    required this.parilti,
    this.lekeKarisimi = BlendMode.screen,
  });

  /// Fener halkası ya da İnci'nin akan renkleri.
  final List<Color> halka;

  /// Kürenin iç zemini (iki ton).
  final List<Color> ic;

  /// Fener'in nefes alan ışığı.
  final List<Color> isik;

  /// Fener'in yıldız çizgisi.
  final Color cizgi;

  /// Sıvı cam'ın akan lekeleri.
  final List<Color> lekeler;
  final Color kenar;
  final Color parilti;
  final BlendMode lekeKarisimi;

  static _KureRenkleri sec(KureGorunumu g, KureRengi r) => switch ((g, r)) {
    (KureGorunumu.fener, KureRengi.gece) => const _KureRenkleri(
      halka: [
        Color(0xFFF6D9A6),
        Color(0xFFB8763E),
        Color(0xFFF2C98D),
        Color(0xFF8A5A2E),
        Color(0xFFF6D9A6),
      ],
      ic: [Color(0xFF2A3566), Color(0xFF0B1530)],
      isik: [Color(0xFFFFE9C0), Color(0xFFF0B860), Color(0x00E0A85E)],
      cizgi: Color(0xFFF2C98D),
      lekeler: [],
      kenar: Color(0xFFE6A24A),
      parilti: Color(0xFFE6A24A),
    ),
    (KureGorunumu.fener, KureRengi.gunduz) => const _KureRenkleri(
      halka: [
        Color(0xFFE9C98F),
        Color(0xFF9A5418),
        Color(0xFFD9A55E),
        Color(0xFF7A4515),
        Color(0xFFE9C98F),
      ],
      ic: [Color(0xFFFFFBF2), Color(0xFFE9DEC8)],
      isik: [Color(0xFFFFF4D8), Color(0xFFF3C77A), Color(0x00E9B064)],
      cizgi: Color(0xFF8A4E1C),
      lekeler: [],
      kenar: Color(0xFF9A5418),
      parilti: Color(0xFFB56A1E),
    ),
    (KureGorunumu.fener, KureRengi.gunBatimi) => const _KureRenkleri(
      halka: [
        Color(0xFFF7C59F),
        Color(0xFFC0392B),
        Color(0xFFF2A65A),
        Color(0xFF7A2E4A),
        Color(0xFFF7C59F),
      ],
      ic: [Color(0xFF5A1E3A), Color(0xFF24091C)],
      isik: [Color(0xFFFFE0C2), Color(0xFFF08A5D), Color(0x00E36A57)],
      cizgi: Color(0xFFF7C59F),
      lekeler: [],
      kenar: Color(0xFFE36A57),
      parilti: Color(0xFFE36A57),
    ),
    (KureGorunumu.inci, KureRengi.gunduz) => const _KureRenkleri(
      halka: [
        Color(0xFFFBE7D0),
        Color(0xFFE8D6F5),
        Color(0xFFD2ECF2),
        Color(0xFFF7E3C2),
        Color(0xFFF3D1D8),
        Color(0xFFFBE7D0),
      ],
      ic: [],
      isik: [],
      cizgi: Color(0xFFE0A85E),
      lekeler: [],
      kenar: Color(0xFFE0A85E),
      parilti: Color(0xFFE6A24A),
    ),
    (KureGorunumu.inci, KureRengi.gece) => const _KureRenkleri(
      halka: [
        Color(0xFFE6E2F5),
        Color(0xFFC9D3EE),
        Color(0xFFD8CDEA),
        Color(0xFFECE4D8),
        Color(0xFFD4DCEC),
        Color(0xFFE6E2F5),
      ],
      ic: [],
      isik: [],
      cizgi: Color(0xFFC4C1D6),
      lekeler: [],
      kenar: Color(0xFFC4C1D6),
      parilti: Color(0xFF8A7CF0),
    ),
    (KureGorunumu.inci, KureRengi.gunBatimi) => const _KureRenkleri(
      halka: [
        Color(0xFFF9D2B5),
        Color(0xFFF2B3B8),
        Color(0xFFE3B6DE),
        Color(0xFFF7DDA8),
        Color(0xFFF4C0A4),
        Color(0xFFF9D2B5),
      ],
      ic: [],
      isik: [],
      cizgi: Color(0xFFE36A57),
      lekeler: [],
      kenar: Color(0xFFE36A57),
      parilti: Color(0xFFE36A57),
    ),
    (KureGorunumu.cam, KureRengi.gece) => const _KureRenkleri(
      halka: [],
      ic: [Color(0xFF16244D), Color(0xFF060C1F)],
      isik: [],
      cizgi: Color(0xFFE0A85E),
      lekeler: [Color(0xFFF2A64A), Color(0xFFE2557A), Color(0xFF2FB8C8)],
      kenar: Color(0xFFE0A85E),
      parilti: Color(0xFF8A7CF0),
    ),
    (KureGorunumu.cam, KureRengi.gunduz) => const _KureRenkleri(
      halka: [],
      ic: [Color(0xFFFFFBF2), Color(0xFFE6D9BF)],
      isik: [],
      cizgi: Color(0xFF9A5418),
      lekeler: [Color(0xFFD98C3A), Color(0xFF2FA67C), Color(0xFF4F8CC9)],
      kenar: Color(0xFF9A5418),
      parilti: Color(0xFFB56A1E),
      lekeKarisimi: BlendMode.multiply,
    ),
    (KureGorunumu.cam, KureRengi.gunBatimi) => const _KureRenkleri(
      halka: [],
      ic: [Color(0xFF3A1530), Color(0xFF14060F)],
      isik: [],
      cizgi: Color(0xFFF2A64A),
      lekeler: [Color(0xFFF2A64A), Color(0xFFE2557A), Color(0xFF9A5CC8)],
      kenar: Color(0xFFF2A64A),
      parilti: Color(0xFFE2557A),
    ),
  };
}

/// Kürenin görünümü, boyu ve renk takımı; Ayarlar'dan seçilir, telefonda
/// kalır.
class KureAyari extends ValueNotifier<(KureGorunumu, bool, KureRengi)> {
  // Müslüm, 27 Aralık 2026: "2'yi tut" — köşeleri aşağıda bant, Sıvı cam.
  KureAyari() : super((KureGorunumu.cam, false, KureRengi.gece));

  static const _gorunumAnahtari = 'mola.kure.gorunum';
  static const _boyAnahtari = 'mola.kure.buyuk';
  static const _renkAnahtari = 'mola.kure.renk';

  KureGorunumu get gorunum => value.$1;
  bool get buyuk => value.$2;
  KureRengi get renk => value.$3;
  double get cap => buyuk ? 58 : 48;

  Future<void> yukle() async {
    try {
      final p = await SharedPreferences.getInstance();
      final ad = p.getString(_gorunumAnahtari);
      value = (
        KureGorunumu.values.firstWhere(
          (g) => g.name == ad,
          orElse: () => KureGorunumu.cam,
        ),
        p.getBool(_boyAnahtari) ?? false,
        KureRengi.values.firstWhere(
          (r) => r.name == p.getString(_renkAnahtari),
          orElse: () => KureRengi.gece,
        ),
      );
    } catch (_) {}
  }

  Future<void> sec({
    KureGorunumu? gorunum,
    bool? buyuk,
    KureRengi? renk,
  }) async {
    value = (gorunum ?? this.gorunum, buyuk ?? this.buyuk, renk ?? this.renk);
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_gorunumAnahtari, this.gorunum.name);
      await p.setBool(_boyAnahtari, this.buyuk);
      await p.setString(_renkAnahtari, this.renk.name);
    } catch (_) {}
  }
}

final kureAyari = KureAyari();

/// Ana ekranın altındaki Şehrin nabzı küresi. Her zaman yavaşça kıpırdar;
/// yakında yeni not varken kalp gibi atar ve çevresine altın halkalar
/// yayılır. Telefonda "hareketi azalt" açıksa hiç kıpırdamaz.
class SehrinNabziKuresi extends StatefulWidget {
  const SehrinNabziKuresi({
    super.key,
    required this.canli,
    required this.onTap,
    this.cap,
    this.gorunum,
    this.renk,
  });

  final bool canli;
  final VoidCallback onTap;

  /// Boşsa Ayarlar'daki boy kullanılır.
  final double? cap;

  /// Boşsa Ayarlar'daki görünüm kullanılır.
  final KureGorunumu? gorunum;

  /// Boşsa Ayarlar'daki renk takımı kullanılır.
  final KureRengi? renk;

  /// Testlerde küre durur; sürekli dönen küre ekranın yerleşmesini bekleyen
  /// testleri bitmez kılar. Testte canlıyken yine atar.
  static bool sessizDonus = true;

  @override
  State<SehrinNabziKuresi> createState() => _SehrinNabziKuresiState();
}

class _SehrinNabziKuresiState extends State<SehrinNabziKuresi>
    with SingleTickerProviderStateMixin {
  // Bir tur 24 sn: içteki hareketler bu sürenin tam katlarıyla döner, böylece
  // tur başına dönerken atlama olmaz.
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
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
    return ValueListenableBuilder<(KureGorunumu, bool, KureRengi)>(
      valueListenable: kureAyari,
      builder: (context, ayar, _) {
        final cap = widget.cap ?? kureAyari.cap;
        final gorunum = widget.gorunum ?? ayar.$1;
        final renk = widget.renk ?? ayar.$3;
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
                dimension: cap + 12,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    RepaintBoundary(
                      child: AnimatedBuilder(
                        animation: _c,
                        builder: (_, _) => CustomPaint(
                          size: Size.square(cap),
                          painter: _KurePainter(
                            t: _c.value,
                            atiyor: widget.canli,
                            gorunum: gorunum,
                            renk: renk,
                          ),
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
      },
    );
  }
}

class _KurePainter extends CustomPainter {
  _KurePainter({
    required this.t,
    required this.atiyor,
    required this.gorunum,
    this.renk = KureRengi.gece,
  }) : _r = _KureRenkleri.sec(gorunum, renk);

  /// 0–1 arası, 24 saniyelik tur.
  final double t;
  final bool atiyor;
  final KureGorunumu gorunum;
  final KureRengi renk;
  final _KureRenkleri _r;

  static double _ara(double a, double b, double x) =>
      a + (b - a) * Curves.easeInOut.transform(x.clamp(0, 1));

  /// Kalp atışının evresi: 1,6 saniyede bir.
  double get _atis => (t * 15) % 1.0;

  double get _kalpOlcegi {
    if (!atiyor) return 1;
    final p = _atis;
    if (p < 0.12) return _ara(0.94, 1.07, p / 0.12);
    if (p < 0.22) return _ara(1.07, 0.97, (p - 0.12) / 0.10);
    if (p < 0.32) return _ara(0.97, 1.04, (p - 0.22) / 0.10);
    if (p < 0.60) return _ara(1.04, 0.94, (p - 0.32) / 0.28);
    return 0.94;
  }

  @override
  void paint(Canvas c, Size s) {
    final o = s.center(Offset.zero);
    final r = s.width / 2;
    if (atiyor) _halkalar(c, o, r);
    c.save();
    final k = gorunum == KureGorunumu.fener ? 1.0 : _kalpOlcegi;
    c.translate(o.dx, o.dy);
    c.scale(k);
    c.translate(-o.dx, -o.dy);
    switch (gorunum) {
      case KureGorunumu.fener:
        _fener(c, o, r);
      case KureGorunumu.inci:
        _inci(c, o, r);
      case KureGorunumu.cam:
        _cam(c, o, r);
    }
    c.restore();
  }

  /// Yeni not varken dışa yayılan iki altın halka.
  void _halkalar(Canvas c, Offset o, double r) {
    for (final gecikme in const [0.0, 0.5]) {
      final p = ((t * 10) + gecikme) % 1.0;
      c.drawCircle(
        o,
        r * (1 + 0.9 * p),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = MolaRenk.altin.withValues(alpha: 0.8 * (1 - p)),
      );
    }
  }

  void _golge(Canvas c, Offset o, double r) {
    c.drawCircle(
      o.translate(0, r * 0.12),
      r,
      Paint()
        ..color = const Color(0x99000000)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 8),
    );
  }

  Shader _donenHalka(Offset o, List<Color> renkler, double aci) =>
      ui.Gradient.sweep(
        o,
        renkler,
        [for (var i = 0; i < renkler.length; i++) i / (renkler.length - 1)],
        TileMode.clamp,
        0,
        2 * math.pi,
        (Matrix4.identity()
              ..translateByDouble(o.dx, o.dy, 0, 1)
              ..rotateZ(aci)
              ..translateByDouble(-o.dx, -o.dy, 0, 1))
            .storage,
      );

  /// Fener: dönen bakır halka, ortada sekiz köşeli yıldız ve nefes alan
  /// sıcak ışık. Yeni not varken ışık kalp gibi atar.
  void _fener(Canvas c, Offset o, double r) {
    _golge(c, o, r);
    c.drawCircle(
      o,
      r * 1.05,
      Paint()
        ..color = _r.parilti.withValues(alpha: 0.22)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 9),
    );
    // Bakır halka: renk geçişi turda iki kez döner.
    c.drawCircle(
      o,
      r,
      Paint()..shader = _donenHalka(o, _r.halka, t * 2 * math.pi * 2),
    );
    final ic = r * 0.82;
    c.drawCircle(
      o,
      ic,
      Paint()
        ..shader = ui.Gradient.radial(o.translate(0, -ic * 0.1), ic, _r.ic),
    );
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: ic)));
    // Işık: sakinken 4,8 sn'de bir nefes alır, canlıyken kalp gibi atar.
    double guc;
    double olcek;
    if (atiyor) {
      final p = _atis;
      if (p < 0.12) {
        guc = _ara(0.4, 1, p / 0.12);
      } else if (p < 0.22) {
        guc = _ara(1, 0.7, (p - 0.12) / 0.10);
      } else if (p < 0.32) {
        guc = _ara(0.7, 0.95, (p - 0.22) / 0.10);
      } else if (p < 0.6) {
        guc = _ara(0.95, 0.45, (p - 0.32) / 0.28);
      } else {
        guc = 0.45;
      }
      olcek = 0.85 + 0.27 * guc;
    } else {
      final n = (math.sin(t * 2 * math.pi * 5) + 1) / 2;
      guc = 0.45 + 0.4 * n;
      olcek = 0.9 + 0.15 * n;
    }
    final ir = ic * 0.78 * olcek;
    c.drawCircle(
      o,
      ir,
      Paint()
        ..shader = ui.Gradient.radial(
          o,
          ir,
          [
            _r.isik[0].withValues(alpha: guc),
            _r.isik[1].withValues(alpha: guc * 0.85),
            _r.isik[2],
          ],
          const [0, 0.35, 1],
        ),
    );
    // Sekiz köşeli yıldız ve iki kare: turda bir kez döner.
    c.translate(o.dx, o.dy);
    c.rotate(t * 2 * math.pi);
    final cizgi = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, r * 0.035)
      ..color = _r.cizgi.withValues(alpha: 0.85);
    final yildiz = Path();
    for (var i = 0; i < 16; i++) {
      final a = -math.pi / 2 + i * math.pi / 8;
      final rr = i.isEven ? ic * 0.72 : ic * 0.4;
      final p = Offset(math.cos(a) * rr, math.sin(a) * rr);
      if (i == 0) {
        yildiz.moveTo(p.dx, p.dy);
      } else {
        yildiz.lineTo(p.dx, p.dy);
      }
    }
    yildiz.close();
    c.drawPath(yildiz, cizgi);
    final kare = Rect.fromCenter(
      center: Offset.zero,
      width: ic * 0.98,
      height: ic * 0.98,
    );
    final soluk = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = cizgi.strokeWidth
      ..color = _r.cizgi.withValues(alpha: 0.55);
    c.drawRect(kare, soluk);
    c.save();
    c.rotate(math.pi / 4);
    c.drawRect(kare, soluk);
    c.restore();
    c.drawCircle(Offset.zero, ic * 0.17, cizgi);
    c.restore();
  }

  /// İnci: açık, sedef renkli küre; içindeki renkler yavaşça akar, kenarı
  /// ince altın.
  void _inci(Canvas c, Offset o, double r) {
    _golge(c, o, r);
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: r)));
    c.drawCircle(
      o,
      r * 1.2,
      Paint()
        ..shader = _donenHalka(o, _r.halka, t * 2 * math.pi * 2)
        ..maskFilter = ui.MaskFilter.blur(BlurStyle.normal, r * 0.18),
    );
    // Parıltı: sol üstte beyaz ışık, sağ altta hafif gölge.
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          o.translate(-r * 0.32, -r * 0.44),
          r * 0.8,
          const [Color(0xFFFFFFFF), Color(0x88FFFFFF), Color(0x00FFFFFF)],
          const [0, 0.35, 1],
        ),
    );
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = ui.Gradient.radial(
          o.translate(r * 0.2, r * 0.5),
          r,
          const [Color(0x00000000), Color(0x00000000), Color(0x337A5A3A)],
          const [0, 0.5, 1],
        ),
    );
    c.restore();
    c.drawCircle(
      o,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = _r.kenar.withValues(alpha: 0.8),
    );
  }

  /// Sıvı cam: koyu cam kürenin içinde altın, gül ve turkuaz lekeler
  /// birbirine akar; üstte parlak bir yansıma.
  void _cam(Canvas c, Offset o, double r) {
    _golge(c, o, r);
    c.drawCircle(
      o,
      r * 1.04,
      Paint()
        ..color = _r.parilti.withValues(alpha: 0.2)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 10),
    );
    c.drawCircle(
      o,
      r,
      Paint()
        ..shader = ui.Gradient.radial(o.translate(0, r * 0.2), r * 1.1, _r.ic),
    );
    c.save();
    c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: r - 1)));
    final lekeler = [
      (_r.lekeler[0], 3, 2, 0.0),
      (_r.lekeler[1], 2, 3, 2.1),
      (_r.lekeler[2], 3, 4, 4.2),
    ];
    final a = t * 2 * math.pi;
    for (final (renk, fx, fy, faz) in lekeler) {
      final p = o.translate(
        math.sin(a * fx + faz) * r * 0.34,
        math.cos(a * fy + faz) * r * 0.30,
      );
      final rr = r * (0.55 + 0.1 * math.sin(a * (fx + fy) + faz));
      c.drawCircle(
        p,
        rr,
        Paint()
          ..blendMode = _r.lekeKarisimi
          ..color = renk.withValues(alpha: 0.85)
          ..maskFilter = ui.MaskFilter.blur(BlurStyle.normal, r * 0.22),
      );
    }
    final yansima = Rect.fromLTWH(
      o.dx - r * 0.64,
      o.dy - r * 0.86,
      r * 1.28,
      r * 0.68,
    );
    c.drawOval(
      yansima,
      Paint()
        ..shader = ui.Gradient.linear(
          yansima.topCenter,
          yansima.bottomCenter,
          const [Color(0x70FFFFFF), Color(0x00FFFFFF)],
        ),
    );
    c.restore();
    c.drawCircle(
      o,
      r - 1,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = _r.kenar.withValues(alpha: 0.67),
    );
  }

  @override
  bool shouldRepaint(_KurePainter e) =>
      e.t != t || e.atiyor != atiyor || e.gorunum != gorunum || e.renk != renk;
}
