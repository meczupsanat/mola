import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../model/mekan.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'mekan_detay.dart';

/// Pine dokununca alttan açılan, sürüklenebilir panel.
Future<void> mekanPaneliAc(
  BuildContext context, {
  required Mekan mekan,
  required double? metre,
  required Listelerim listelerim,
  required VoidCallback kesfet,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.38,
      minChildSize: 0.2,
      maxChildSize: 0.9,
      builder: (ctx, kaydirma) => MekanPaneli(
        mekan: mekan,
        metre: metre,
        kaydirma: kaydirma,
        detay: () {
          Navigator.of(ctx).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  MekanDetayEkrani(mekan: mekan, listelerim: listelerim),
            ),
          );
        },
        kapat: () => Navigator.of(ctx).pop(),
        kesfet: () {
          Navigator.of(ctx).pop();
          kesfet();
        },
      ),
    ),
  );
}

class MekanPaneli extends StatelessWidget {
  const MekanPaneli({
    super.key,
    required this.mekan,
    required this.metre,
    required this.detay,
    required this.kapat,
    required this.kesfet,
    this.kaydirma,
  });

  final Mekan mekan;
  final double? metre;
  final VoidCallback detay;
  final VoidCallback kapat;
  final VoidCallback kesfet;
  final ScrollController? kaydirma;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return ListView(
      controller: kaydirma,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Text(mekan.ad, style: yazi.titleLarge),
        const SizedBox(height: 4),
        Text(
          metre == null
              ? mekan.tur.etiket
              : '${mekan.tur.etiket} · ${mesafeYazisi(metre!)}',
          style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
        ),
        const SizedBox(height: 12),
        Text(mekan.ozet, style: yazi.bodyLarge),
        if (mekan.not != null) ...[
          const SizedBox(height: 8),
          Text(mekan.not!,
              style: yazi.bodySmall?.copyWith(color: MolaRenk.altin)),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: kapat,
                child: const Text('Kapat'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: detay,
                child: const Text('Detayları gör'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton(
                onPressed: kesfet,
                child: const Text('Keşfet'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
