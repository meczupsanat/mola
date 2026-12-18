import 'hassasiyetlerim.dart';
import '../durum/test_notlari.dart';
import 'test_ekranlari.dart';

import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../durum/mola_kontrol.dart';
import '../model/mekan.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'mekan_paneli.dart';
import 'mola_modu.dart';
import 'sesli_kapsul.dart';
import '../dil.dart';

class MekanDetayEkrani extends StatelessWidget {
  const MekanDetayEkrani({
    super.key,
    required this.mekan,
    required this.listelerim,
    required this.mola,
    this.sonrakiOneri,
    this.sonrakiyeGit,
    this.kapsulKurucu,
    this.testNotlari,
  });

  /// Pilot testindeki "Bu yer hakkında" geri bildirimi; boşsa bölüm görünmez.
  final TestNotlari? testNotlari;

  final Mekan mekan;
  final Listelerim listelerim;
  final MolaKontrol mola;
  final String? sonrakiOneri;
  final VoidCallback? sonrakiyeGit;

  /// Testte sahte oynatıcı vermek için.
  final SesKontrolKurucu? kapsulKurucu;

  void _dinle(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => kapsulKurucu == null
            ? SesliKapsulEkrani(mekan: mekan)
            : SesliKapsulEkrani(mekan: mekan, kurucu: kapsulKurucu!),
      ),
    );
  }

  void _molaVer(BuildContext context) {
    mola.baslat(mekanAdi: mekan.ad);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MolaModuEkrani(
          mola: mola,
          sonrakiOneri: sonrakiOneri,
          sonrakiyeGit: sonrakiyeGit,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final renk = turRengi(mekan.tur);
    return Scaffold(
      body: ListenableBuilder(
        listenable: listelerim,
        builder: (context, _) {
          final favori = listelerim.favorideMi(mekan.id);
          final radar = listelerim.radardaMi(mekan.id);
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: MolaRenk.zemin,
                flexibleSpace: FlexibleSpaceBar(
                  background: MekanFotografKutusu(
                    mekan: mekan,
                    dolgu: true,
                    yedek: TurKahramani(tur: mekan.tur),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  22,
                  8,
                  22,
                  32 + MediaQuery.viewPaddingOf(context).bottom,
                ),
                sliver: SliverList.list(
                  children: [
                    Row(
                      children: [
                        Text(
                          buyukHarf(mekan.tur.etiket),
                          style: TextStyle(
                            color: renk,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.6,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        if (mekan.puan != null)
                          PuanRozeti(puan: mekan.puan!.toplam),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(mekan.ad, style: yazi.displaySmall),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => _dinle(context),
                            icon: const Icon(Icons.headphones),
                            label: Text(dil('Dinle', 'Listen')),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _molaVer(context),
                            icon: const Icon(
                              Icons.local_cafe_outlined,
                              color: MolaRenk.altin,
                            ),
                            label: Text(
                              dil('Burada mola ver', 'Take a break here'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    if (mekan.kapali) ...[
                      KapaliUyarisi(mekan: mekan),
                      const SizedBox(height: 16),
                    ],
                    ZiyaretBilgisi(mekan: mekan),
                    const SizedBox(height: 16),
                    Text(
                      mekan.hikayeYazisi,
                      style: yazi.bodyLarge?.copyWith(height: 1.6),
                    ),
                    if (mekan.not != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: MolaRenk.altin.withValues(alpha: 0.4),
                          ),
                        ),
                        child: Text(
                          mekan.notYazisi!,
                          style: yazi.bodyMedium?.copyWith(
                            color: MolaRenk.altin,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    YemekBolumu(mekanId: mekan.id, listelerim: listelerim),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                listelerim.favoriDegistir(mekan.id),
                            icon: Icon(
                              favori ? Icons.favorite : Icons.favorite_border,
                              color: favori ? MolaRenk.mercan : null,
                            ),
                            label: Text(
                              favori
                                  ? dil('Favoride', 'In favourites')
                                  : dil('Favorime ekle', 'Add to favourites'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => listelerim.radarDegistir(mekan.id),
                            icon: Icon(
                              radar ? Icons.radar : Icons.add_location_alt,
                              color: radar ? MolaRenk.zumrut : null,
                            ),
                            label: Text(
                              radar
                                  ? dil('Radarımda', 'On my radar')
                                  : dil('Radarıma ekle', 'Add to my radar'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (testNotlari != null) ...[
                      const SizedBox(height: 22),
                      GeriBildirimBolumu(
                        mekan: mekan,
                        testNotlari: testNotlari!,
                      ),
                    ],
                    if (mekan.adres != null) ...[
                      const SizedBox(height: 24),
                      Row(
                        key: const ValueKey('mekan-adresi'),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            size: 18,
                            color: MolaRenk.altin,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(mekan.adres!, style: yazi.bodyMedium),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 24),
                    Text(
                      dil('Kaynak: ${mekan.kaynak}', 'Source: ${mekan.kaynak}'),
                      style: yazi.bodySmall?.copyWith(
                        color: MolaRenk.metinIkincil,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
