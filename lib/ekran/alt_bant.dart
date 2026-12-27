import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';

/// Haritanın altındaki dalga biçimli bant: solda Rotam, ortada yükselen
/// yerde Şehrin nabzı, sağda Konumum (Müslüm, 27 Aralık 2026: "banner bir
/// dalga gibi olur, dalganın yüksek yeri şehrin nabzı olur"). Bant
/// ekranın dibine oturur ve telefonun alt çubuğunun arkasına uzanır, arada
/// boşluk kalmaz ("hiç boşluk kalmasına gerek yok"). Mapbox'ın logosu ve
/// (i) düğmesi bandın hemen üstünde durur.
class AltBant extends StatelessWidget {
  const AltBant({
    super.key,
    required this.rotamAc,
    required this.rotamSayisi,
    required this.konumAc,
    required this.konumIpucu,
    required this.konumIkonu,
    required this.konumVurgulu,
    this.kure,
    this.kureCapi = 62,
    this.altDolgu = 0,
  });

  final VoidCallback rotamAc;
  final int rotamSayisi;
  final VoidCallback konumAc;
  final String konumIpucu;
  final IconData konumIkonu;

  /// Yol tarifinde harita serbest kaldıysa Konumum düğmesi öne çıkar.
  final bool konumVurgulu;

  /// Şehrin nabzı küresi; yoksa bant düz kalır.
  final Widget? kure;
  final double kureCapi;

  /// Telefonun alt çubuğu kadar boşluk: bant onun arkasına da uzanır.
  final double altDolgu;

  static const double yukseklik = 62;

  @override
  Widget build(BuildContext context) {
    final tumsek = kure == null ? 0.0 : kureCapi * 0.42;
    return SizedBox(
      key: const ValueKey('alt-bant'),
      height: yukseklik + tumsek + altDolgu,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _DalgaPainter(
                tumsek: tumsek,
                genislik: kure == null ? 0 : kureCapi + 56,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: altDolgu,
            height: yukseklik,
            child: Row(
              children: [
                Expanded(
                  child: _BantDugmesi(
                    anahtar: ValueKey(rotamSayisi > 0 ? 'rotam' : 'bant-rotam'),
                    ikon: Icons.route,
                    renk: MolaRenk.altin,
                    yazi: rotamSayisi > 0
                        ? dil('Rotam · $rotamSayisi', 'My route · $rotamSayisi')
                        : dil('Rotam', 'My route'),
                    onTap: rotamAc,
                  ),
                ),
                SizedBox(width: kure == null ? 0 : kureCapi + 24),
                Expanded(
                  child: _BantDugmesi(
                    anahtar: const ValueKey('bant-konum'),
                    ikon: konumIkonu,
                    renk: konumVurgulu ? MolaRenk.altin : MolaRenk.zumrut,
                    yazi: dil('Konumum', 'My location'),
                    ipucu: konumIpucu,
                    onTap: konumAc,
                  ),
                ),
              ],
            ),
          ),
          if (kure != null)
            Positioned(top: -6, left: 0, right: 0, child: Center(child: kure)),
        ],
      ),
    );
  }
}

class _BantDugmesi extends StatelessWidget {
  const _BantDugmesi({
    required this.anahtar,
    required this.ikon,
    required this.renk,
    required this.yazi,
    required this.onTap,
    this.ipucu,
  });

  final Key anahtar;
  final IconData ikon;
  final Color renk;
  final String yazi;
  final String? ipucu;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dugme = InkWell(
      key: anahtar,
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      // Bant sabit yükseklikte; çok büyük yazıda yazı bandı taşırmasın.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.2,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, color: renk, size: 24),
              const SizedBox(height: 2),
              Text(
                yazi,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: MolaRenk.metin,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return ipucu == null ? dugme : Tooltip(message: ipucu, child: dugme);
  }
}

/// Bandın yüzeyi: yuvarlak köşeli koyu şerit, ortası dalga gibi yükselir;
/// üst kenarında bakırdan altına ince bir çizgi.
class _DalgaPainter extends CustomPainter {
  _DalgaPainter({required this.tumsek, required this.genislik});

  final double tumsek;
  final double genislik;

  @override
  void paint(Canvas c, Size s) {
    const kose = 22.0;
    final ust = tumsek;
    final orta = s.width / 2;
    final yari = genislik / 2;
    // Üst kenar: köşeler yuvarlak, ortada küre için yükselen dalga.
    final kenar = Path()..moveTo(0, s.height);
    kenar
      ..lineTo(0, ust + kose)
      ..quadraticBezierTo(0, ust, kose, ust);
    if (tumsek > 0) {
      final bas = orta - yari - 24;
      kenar
        ..lineTo(bas, ust)
        ..cubicTo(bas + 22, ust, orta - yari * 0.7, 0, orta, 0)
        ..cubicTo(
          orta + yari * 0.7,
          0,
          orta + yari + 2,
          ust,
          orta + yari + 24,
          ust,
        );
    }
    kenar
      ..lineTo(s.width - kose, ust)
      ..quadraticBezierTo(s.width, ust, s.width, ust + kose)
      ..lineTo(s.width, s.height);
    final yol = Path.from(kenar)..close();
    c.drawShadow(yol, Colors.black, 8, false);
    c.drawPath(
      yol,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            MolaRenk.yuzey.withValues(alpha: 0.94),
            MolaRenk.zemin.withValues(alpha: 0.97),
          ],
        ).createShader(Offset.zero & s),
    );
    c.drawPath(
      kenar,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..shader = LinearGradient(
          colors: [
            MolaRenk.bakir.withValues(alpha: 0.35),
            MolaRenk.altin,
            MolaRenk.bakir.withValues(alpha: 0.35),
          ],
        ).createShader(Offset.zero & s),
    );
  }

  @override
  bool shouldRepaint(_DalgaPainter e) =>
      e.tumsek != tumsek || e.genislik != genislik;
}
