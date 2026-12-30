import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../dil.dart';
import '../model/mekan.dart';
import '../model/mekan_fotografi.dart';
import '../servis/foto_servisi.dart';
import '../tema.dart';
import '../veri/eski_fotograflar.dart';
import 'bilesenler.dart';

/// "O zaman": yer sayfasında yerin eski fotoğrafı, tarihi ve kaynağıyla.
/// Yerin bugünkü fotoğrafı da varsa ikisi üst üste durur, altındaki
/// sürgüyle "O zaman"dan "Şimdi"ye kaydırılır (Gemini raporu; Müslüm,
/// 29 Aralık 2026: "yapılması gereken her şeyi").
class EskiFotoKutusu extends StatelessWidget {
  const EskiFotoKutusu({
    super.key,
    required this.id,
    required this.foto,
    this.mekan,
  });

  final String id;
  final EskiFoto foto;

  /// Bugünkü fotoğrafı aramak için; yoksa yalnız eski fotoğraf görünür.
  final Mekan? mekan;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    final eski = Image.asset(
      foto.varlik(id),
      width: double.infinity,
      fit: BoxFit.cover,
      // Resim açılamazsa başlık ve kaynak boşta kalmasın: yerine sade bir
      // kutu durur.
      errorBuilder: (_, _, _) => const _ResimYok(),
    );
    final m = mekan;
    final onizleme = onizlemeYerFotografi;
    final bugunVar =
        m != null &&
        !m.tur.isletmeMi &&
        (onizleme != null || FotoServisi.ortak.varMi(m));
    return Padding(
      key: const ValueKey('eski-foto'),
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ceviri.oZaman0(foto.tarih),
            style: yazi.labelLarge?.copyWith(color: MolaRenk.altin),
          ),
          const SizedBox(height: 8),
          if (bugunVar)
            FutureBuilder<MekanFotografi?>(
              future: onizleme != null
                  ? Future.value(onizleme)
                  : FotoServisi.ortak.getir(m),
              initialData: onizleme,
              builder: (_, d) {
                final bugun = d.data;
                if (bugun == null) return _cerceve(eski);
                return _OZamanSimdi(eski: eski, bugun: bugun, ad: m.ad);
              },
            )
          else
            _cerceve(eski),
          const SizedBox(height: 6),
          Text(foto.aciklama, style: yazi.bodyMedium),
          Text(foto.imza, style: soluk),
          Semantics(
            link: true,
            child: InkWell(
              onTap: () => launchUrl(
                Uri.parse(foto.commons),
                mode: LaunchMode.externalApplication,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  ceviri.kaynak0(foto.kaynak),
                  style: soluk?.copyWith(
                    color: MolaRenk.altin,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _cerceve(Widget resim) =>
      ClipRRect(borderRadius: BorderRadius.circular(12), child: resim);
}

/// Eski ve bugünkü fotoğraf üst üste; sürgü eskisinin ne kadarının
/// görüneceğini seçer.
class _OZamanSimdi extends StatefulWidget {
  const _OZamanSimdi({
    required this.eski,
    required this.bugun,
    required this.ad,
  });

  final Widget eski;
  final MekanFotografi bugun;
  final String ad;

  @override
  State<_OZamanSimdi> createState() => _OZamanSimdiState();
}

class _OZamanSimdiState extends State<_OZamanSimdi> {
  double _oran = 0.5;

  @override
  Widget build(BuildContext context) {
    final bugun = Image(
      image:
          onizlemeYerResmi ??
          NetworkImage(
            widget.bugun.adres,
            headers: const {'User-Agent': wikimediaKimligi},
            webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          ),
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Column(
      key: const ValueKey('o-zaman-simdi'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: LayoutBuilder(
              builder: (_, k) => GestureDetector(
                onHorizontalDragUpdate: (a) => setState(() {
                  final ham = a.localPosition.dx / k.maxWidth;
                  _oran = (rtl ? 1 - ham : ham).clamp(0.0, 1.0);
                }),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    bugun,
                    ClipRect(
                      clipper: _SolKirpma(_oran, rtl: rtl),
                      child: SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.cover,
                          clipBehavior: Clip.hardEdge,
                          child: SizedBox(
                            width: k.maxWidth,
                            height: k.maxWidth * 3 / 4,
                            child: widget.eski,
                          ),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: k.maxWidth * _oran - 1,
                      top: 0,
                      bottom: 0,
                      child: const IgnorePointer(
                        child: SizedBox(
                          width: 2,
                          // Koyu kenar: çizgi açık fotoğrafta da seçilir.
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Color(0xE6FFFFFF),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xB3000000),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: 8,
                      top: 6,
                      child: FotografYazisi(
                        ceviri.oZaman,
                        boyut: 11,
                        kalinlik: FontWeight.w600,
                      ),
                    ),
                    PositionedDirectional(
                      end: 8,
                      top: 6,
                      child: FotografYazisi(
                        ceviri.simdi2,
                        boyut: 11,
                        kalinlik: FontWeight.w600,
                      ),
                    ),
                    PositionedDirectional(
                      end: 8,
                      bottom: 6,
                      start: 8,
                      child: Align(
                        alignment: AlignmentDirectional.bottomEnd,
                        child: FotografYazisi.kunye(widget.bugun.kunye),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Slider(
          key: const ValueKey('o-zaman-surgu'),
          value: _oran,
          onChanged: (v) => setState(() => _oran = v),
          semanticFormatterCallback: (v) =>
              ceviri.m0Yuzde1OZaman(widget.ad, (v * 100).round()),
        ),
      ],
    );
  }
}

class _SolKirpma extends CustomClipper<Rect> {
  const _SolKirpma(this.oran, {this.rtl = false});

  final double oran;
  final bool rtl;

  @override
  Rect getClip(Size s) => rtl
      ? Rect.fromLTWH(s.width * (1 - oran), 0, s.width * oran, s.height)
      : Rect.fromLTWH(0, 0, s.width * oran, s.height);

  @override
  bool shouldReclip(_SolKirpma eski) => eski.oran != oran || eski.rtl != rtl;
}

/// Açılamayan arşiv fotoğrafının yerinde duran sade kutu.
class _ResimYok extends StatelessWidget {
  const _ResimYok();

  @override
  Widget build(BuildContext context) => Container(
    height: 120,
    width: double.infinity,
    decoration: BoxDecoration(
      color: MolaRenk.yuzey,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(
      Icons.image_not_supported_outlined,
      color: MolaRenk.metinIkincil,
    ),
  );
}
