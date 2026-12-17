import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/mola_kontrol.dart';
import '../tema.dart';
import 'bilesenler.dart';
import '../dil.dart';

/// Sunumdaki "Mekân İçi Mod": ortada dairesel 45 dakika sayacı. Süre
/// dolunca telefon titrer ve kısa bir yürüyüş önerilir.
class MolaModuEkrani extends StatefulWidget {
  const MolaModuEkrani({
    super.key,
    required this.mola,
    this.sonrakiOneri,
    this.sonrakiyeGit,
  });

  final MolaKontrol mola;

  /// Süre dolunca önerilecek en yakın nokta, ör. "Zincirli Bedesten,
  /// yaklaşık 4 dk yürüme".
  final String? sonrakiOneri;

  /// "Beni oraya götür": haritaya dönüp önerilen yere rota açar.
  final VoidCallback? sonrakiyeGit;

  @override
  State<MolaModuEkrani> createState() => _MolaModuEkraniState();
}

class _MolaModuEkraniState extends State<MolaModuEkrani> {
  @override
  void initState() {
    super.initState();
    widget.mola.addListener(_degisti);
  }

  late bool _bittiydi = widget.mola.bitti;

  void _degisti() {
    final bitti = widget.mola.bitti;
    if (bitti && !_bittiydi) HapticFeedback.vibrate();
    _bittiydi = bitti;
  }

  @override
  void dispose() {
    widget.mola.removeListener(_degisti);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(dil('Mola', 'Break')),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          // Ilık bir köşe ışığı ve soluk yıldız deseni: kahve molası havası.
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0, -0.35),
                  radius: 0.9,
                  colors: [Color(0x33D08A54), Color(0x00D08A54)],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: GirihDeseni(saydamlik: 0.06)),
          ListenableBuilder(
            listenable: widget.mola,
            builder: (context, _) {
              final m = widget.mola;
              return ListView(
                padding: EdgeInsets.fromLTRB(
                  24,
                  MediaQuery.paddingOf(context).top + kToolbarHeight + 24,
                  24,
                  24 + MediaQuery.viewPaddingOf(context).bottom,
                ),
                children: [
                  const Icon(
                    Icons.local_cafe_outlined,
                    color: MolaRenk.bakir,
                    size: 28,
                  ),
                  const SizedBox(height: 8),
                  if (m.mekanAdi != null)
                    Text(
                      m.mekanAdi!,
                      textAlign: TextAlign.center,
                      style: yazi.headlineSmall?.copyWith(
                        color: MolaRenk.altin,
                      ),
                    ),
                  const SizedBox(height: 24),
                  Center(
                    child: SizedBox(
                      width: 240,
                      height: 240,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            key: const ValueKey('mola-halkasi'),
                            value: m.kalanOrani,
                            strokeWidth: 12,
                            strokeCap: StrokeCap.round,
                            color: MolaRenk.bakir,
                            backgroundColor: MolaRenk.yuzeyAcik,
                          ),
                          Center(
                            child: Text(
                              m.kalanYazisi,
                              key: const ValueKey('mola-kalan'),
                              style: yazi.displayMedium?.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (m.bitti)
                    Card(
                      key: const ValueKey('mola-bitti'),
                      color: MolaRenk.yuzeyAcik,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          widget.sonrakiOneri == null
                              ? dil(
                                  'Mola süren doldu. Kısa bir yürüyüşe ne dersin?',
                                  'Your break time is up. How about a short walk?',
                                )
                              : dil(
                                  'Mola süren doldu. Kısa bir yürüyüşe ne dersin? '
                                      'En yakın nokta: ${widget.sonrakiOneri}.',
                                  'Your break time is up. How about a short walk? Nearest spot: ${widget.sonrakiOneri}.',
                                ),
                          style: yazi.bodyLarge,
                        ),
                      ),
                    ),
                  if (m.bitti) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        if (widget.sonrakiyeGit != null)
                          FilledButton.icon(
                            key: const ValueKey('mola-oraya'),
                            onPressed: () {
                              m.sifirla();
                              Navigator.of(context).popUntil((r) => r.isFirst);
                              widget.sonrakiyeGit!();
                            },
                            icon: const Icon(Icons.directions_walk),
                            label: Text(
                              dil('Beni oraya götür', 'Take me there'),
                            ),
                          ),
                        OutlinedButton.icon(
                          key: const ValueKey('mola-uzat'),
                          onPressed: m.uzat,
                          icon: const Icon(Icons.more_time),
                          label: Text(dil('15 dk daha', '15 more min')),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: m.sifirla,
                          child: Text(dil('Sıfırla', 'Reset')),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          key: const ValueKey('mola-baslat'),
                          style: FilledButton.styleFrom(
                            backgroundColor: MolaRenk.bakir,
                            foregroundColor: MolaRenk.zemin,
                          ),
                          onPressed: m.degistir,
                          child: Text(
                            m.calisiyor
                                ? dil('Duraklat', 'Pause')
                                : m.bitti
                                ? dil('Yeniden başlat', 'Restart')
                                : dil('Başlat', 'Start'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
