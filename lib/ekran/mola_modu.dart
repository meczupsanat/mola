import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../durum/mola_kontrol.dart';
import '../tema.dart';

/// Sunumdaki "Mekân İçi Mod": ortada dairesel 45 dakika sayacı. Süre
/// dolunca telefon titrer ve kısa bir yürüyüş önerilir.
class MolaModuEkrani extends StatefulWidget {
  const MolaModuEkrani({super.key, required this.mola, this.sonrakiOneri});

  final MolaKontrol mola;

  /// Süre dolunca önerilecek en yakın nokta, ör. "Zincirli Bedesten,
  /// yaklaşık 4 dk yürüme".
  final String? sonrakiOneri;

  @override
  State<MolaModuEkrani> createState() => _MolaModuEkraniState();
}

class _MolaModuEkraniState extends State<MolaModuEkrani> {
  @override
  void initState() {
    super.initState();
    widget.mola.addListener(_degisti);
  }

  void _degisti() {
    if (widget.mola.bitisiAl()) HapticFeedback.vibrate();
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
      appBar: AppBar(title: const Text('Mola')),
      body: ListenableBuilder(
        listenable: widget.mola,
        builder: (context, _) {
          final m = widget.mola;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (m.mekanAdi != null)
                Text(
                  m.mekanAdi!,
                  textAlign: TextAlign.center,
                  style: yazi.titleMedium,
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
                        strokeWidth: 14,
                        color: MolaRenk.zumrut,
                        backgroundColor: MolaRenk.yuzeyAcik,
                      ),
                      Center(
                        child: Text(
                          m.kalanYazisi,
                          key: const ValueKey('mola-kalan'),
                          style: yazi.displayMedium,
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
                          ? '45 dakika doldu. Kısa bir yürüyüşe ne dersin?'
                          : '45 dakika doldu. Kısa bir yürüyüşe ne dersin? '
                                'En yakın nokta: ${widget.sonrakiOneri}.',
                      style: yazi.bodyLarge,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: m.sifirla,
                      child: const Text('Sıfırla'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      key: const ValueKey('mola-baslat'),
                      onPressed: m.degistir,
                      child: Text(
                        m.calisiyor
                            ? 'Duraklat'
                            : m.bitti
                            ? 'Yeniden başlat'
                            : 'Başlat',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
