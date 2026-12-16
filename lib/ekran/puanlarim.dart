import 'package:material_ui/material_ui.dart';

import '../durum/puanlar.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Puanlarım: toplam puan, nereden kazanıldığı ve gelecek ödüller.
class PuanlarimSayfasi extends StatelessWidget {
  const PuanlarimSayfasi({super.key, required this.puanlar});
  final Puanlar puanlar;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: puanlar,
      builder: (context, _) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
          child: Column(
            key: const ValueKey('puanlarim-sayfasi'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Puanlarım', style: yazi.headlineSmall),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Icon(
                    Icons.stars_rounded,
                    color: MolaRenk.altin,
                    size: 34,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${puanlar.toplam}',
                    key: const ValueKey('puan-toplami'),
                    style: yazi.displaySmall?.copyWith(
                      color: MolaRenk.altin,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      'puan · ${mesafeYazisi(puanlar.yuruyusMetresi)} yürüdün',
                      style: const TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const _Kural(
                ikon: Icons.directions_walk,
                yazi: 'Her 10 metre yürüyüş 1 puan',
              ),
              const _Kural(
                ikon: Icons.check_circle_outline,
                yazi: 'Uğradığın her yeni yer ${Puanlar.ugramaPuani} puan',
              ),
              const _Kural(
                ikon: Icons.local_cafe_outlined,
                yazi:
                    'Önerilen yeri gezip oturduğun yere dönünce '
                    '${Puanlar.oneriPuani} puan',
              ),
              const SizedBox(height: 14),
              CamKutu(
                dolgu: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    const Icon(Icons.redeem, color: MolaRenk.bakir),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Ödüller yakında: puanların anlaşmalı mola '
                        'noktalarında hediye ve indirime dönüşecek.',
                        key: const ValueKey('oduller-yakinda'),
                        style: yazi.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              if (puanlar.kayitlar.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text('Son kazandıkların', style: yazi.titleMedium),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 220),
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final k in puanlar.kayitlar)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(_ikon(k.tur), color: MolaRenk.altin),
                          title: Text(k.aciklama),
                          trailing: Text(
                            '+${k.puan}',
                            style: const TextStyle(
                              color: MolaRenk.altin,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static IconData _ikon(PuanTuru t) => switch (t) {
    PuanTuru.yuruyus => Icons.directions_walk,
    PuanTuru.ugrama => Icons.check_circle_outline,
    PuanTuru.oneri => Icons.local_cafe_outlined,
  };
}

class _Kural extends StatelessWidget {
  const _Kural({required this.ikon, required this.yazi});
  final IconData ikon;
  final String yazi;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        Icon(ikon, size: 18, color: MolaRenk.zumrut),
        const SizedBox(width: 8),
        Expanded(
          child: Text(yazi, style: const TextStyle(color: MolaRenk.metin)),
        ),
      ],
    ),
  );
}
