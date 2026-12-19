import 'package:material_ui/material_ui.dart';

import '../durum/hareketsizlik_puani.dart';
import '../durum/puanlar.dart';
import '../servis/kalori.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import '../dil.dart';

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
          child: SingleChildScrollView(
            child: Column(
              key: const ValueKey('puanlarim-sayfasi'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dil('Puanlarım', 'My points'), style: yazi.headlineSmall),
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
                        dil(
                          'puan · ${mesafeYazisi(puanlar.yuruyusMetresi)} yürüdün',
                          'points · you walked ${mesafeYazisi(puanlar.yuruyusMetresi)}',
                        ),
                        style: const TextStyle(color: MolaRenk.metinIkincil),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _BugunKutusu(puanlar: puanlar),
                const SizedBox(height: 14),
                _Kural(
                  ikon: Icons.directions_walk,
                  yazi: dil(
                    'Her 10 metre yürüyüş 1 puan',
                    '1 point for every 10 metres walked',
                  ),
                ),
                _Kural(
                  ikon: Icons.check_circle_outline,
                  yazi: dil(
                    'Uğradığın her yeni yer ${Puanlar.ugramaPuani} puan',
                    '${Puanlar.ugramaPuani} points for each new place you visit',
                  ),
                ),
                _Kural(
                  ikon: Icons.directions_run,
                  yazi: dil(
                    'Uzun oturuştan sonra kalkıp 10 dakika yürüyünce '
                        '${HareketsizlikPuani.yuruyusPuanlari[0]} puan; '
                        '2. ve 3. saatte '
                        '${HareketsizlikPuani.yuruyusPuanlari[1]}',
                    '${HareketsizlikPuani.yuruyusPuanlari[0]} points for '
                        'getting up and walking 10 minutes after a long '
                        'sit; ${HareketsizlikPuani.yuruyusPuanlari[1]} '
                        'at the 2nd and 3rd hour',
                  ),
                ),
                _Kural(
                  ikon: Icons.bolt,
                  yazi: dil(
                    'Haberden sonraki 10 dakikada kalkarsan '
                        '${HareketsizlikPuani.hizliKalkisPuani} puan daha',
                    '${HareketsizlikPuani.hizliKalkisPuani} more if you '
                        'get up within 10 minutes',
                  ),
                ),
                _Kural(
                  ikon: Icons.explore_outlined,
                  yazi: dil(
                    'Önerilen yeri seçip orada gezince '
                        '${HareketsizlikPuani.kesifPuani} puan',
                    '${HareketsizlikPuani.kesifPuani} points for picking '
                        'a suggested place and exploring it',
                  ),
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
                          dil(
                            'Ödüller yakında: puanların anlaşmalı mola '
                                'noktalarında hediye ve indirime dönüşecek.',
                            'Rewards coming soon: your points will turn into gifts and discounts at partner break spots.',
                          ),
                          key: const ValueKey('oduller-yakinda'),
                          style: yazi.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                if (puanlar.kayitlar.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    dil('Son kazandıkların', 'Recently earned'),
                    style: yazi.titleMedium,
                  ),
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
                            title: Text(k.yazi),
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
      ),
    );
  }

  static IconData _ikon(PuanTuru t) => switch (t) {
    PuanTuru.yuruyus => Icons.directions_walk,
    PuanTuru.ugrama => Icons.check_circle_outline,
    PuanTuru.oneri => Icons.local_cafe_outlined,
    PuanTuru.kalkis => Icons.directions_run,
    PuanTuru.hizliKalkis => Icons.bolt,
    PuanTuru.kesif => Icons.explore_outlined,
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

/// Bugünün yürüyüşü ve yakılan enerjinin tahmini.
class _BugunKutusu extends StatelessWidget {
  const _BugunKutusu({required this.puanlar});

  final Puanlar puanlar;

  Future<void> _kiloSor(BuildContext context) async {
    final sonuc = await showDialog<String>(
      context: context,
      builder: (_) => DenetimliPencere(
        ilkler: [puanlar.kilo?.round().toString() ?? ''],
        kur: (ctx, d) => AlertDialog(
          title: Text(dil('Kilon', 'Your weight')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                key: const ValueKey('kilo-alani'),
                controller: d.first,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(suffixText: 'kg'),
                autofocus: true,
              ),
              const SizedBox(height: 8),
              Text(
                dil(
                  'İsteğe bağlı. Yalnız bu telefonda kalır; boş bırakırsan '
                      '${ortalamaKilo.round()} kg sayarım.',
                  'Optional. It stays on this phone; if empty I use '
                      '${ortalamaKilo.round()} kg.',
                ),
                style: const TextStyle(color: MolaRenk.metinIkincil),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, ''),
              child: Text(dil('Temizle', 'Clear')),
            ),
            TextButton(
              key: const ValueKey('kilo-kaydet'),
              onPressed: () => Navigator.pop(ctx, d.first.text),
              child: Text(dil('Kaydet', 'Save')),
            ),
          ],
        ),
      ),
    );
    if (sonuc == null) return;
    puanlar.kiloAyarla(double.tryParse(sonuc.replaceAll(',', '.')));
  }

  @override
  Widget build(BuildContext context) {
    final metre = puanlar.bugunkuMetre;
    final kcal = yakilanKalori(metre, kilo: puanlar.kilo);
    final yazi = Theme.of(context).textTheme;
    return CamKutu(
      dolgu: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.local_fire_department_outlined,
                color: MolaRenk.mercan,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  metre <= 0
                      ? dil(
                          'Bugün henüz yürümedin.',
                          "You haven't walked yet today.",
                        )
                      : dil(
                          'Bugün ${mesafeYazisi(metre)} yürüdün, yaklaşık '
                              '$kcal kalori yaktın.',
                          'Today you walked ${mesafeYazisi(metre)} and burned '
                              'about $kcal calories.',
                        ),
                  key: const ValueKey('bugun-kalori'),
                  style: yazi.bodyLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            dil(
              'Tahmindir. Kaynak: $kaloriKaynagi.',
              'An estimate. Source: $kaloriKaynagiEn.',
            ),
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              key: const ValueKey('kilo-gir'),
              onPressed: () => _kiloSor(context),
              child: Text(
                puanlar.kilo == null
                    ? dil(
                        'Kilonu girersen tahmin sana göre olur',
                        'Add your weight for a closer estimate',
                      )
                    : dil(
                        'Kilo: ${puanlar.kilo!.round()} kg · değiştir',
                        'Weight: ${puanlar.kilo!.round()} kg · change',
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
