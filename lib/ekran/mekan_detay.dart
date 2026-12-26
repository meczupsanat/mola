import 'hassasiyetlerim.dart';
import '../durum/test_notlari.dart';
import 'test_ekranlari.dart';

import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../model/mekan.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'mekan_paneli.dart';
import 'hikaye_kaynaklari.dart';
import 'onay_ekrani.dart';
import 'yerel_sesler.dart';
import '../servis/sunucu.dart';
import 'gezgin_notu.dart';
import '../veri/yer_sarkilari.dart';
import 'eski_foto.dart';
import 'bugun_buradaydilar.dart';
import 'degerlendirme.dart';
import '../veri/eski_fotograflar.dart';
import '../veri/gezgin_notlari.dart';
import 'sesli_kapsul.dart';
import '../dil.dart';
import '../veri/yemek_turleri.dart';

class MekanDetayEkrani extends StatelessWidget {
  const MekanDetayEkrani({
    super.key,
    required this.mekan,
    required this.listelerim,
    this.kapsulKurucu,
    this.testNotlari,
    this.hikayeBitti,
    this.gotur,
  });

  /// Hikâye sonuna kadar dinlenince; harita yerinde dinlenip
  /// dinlenmediğine bakar.
  final ValueChanged<Mekan>? hikayeBitti;

  /// "Beni oraya götür": sayfayı kapatıp haritada yol tarifini açar.
  final VoidCallback? gotur;

  VoidCallback? get _bitince =>
      hikayeBitti == null ? null : () => hikayeBitti!(mekan);

  /// Pilot testindeki "Bu yer hakkında" geri bildirimi; boşsa bölüm görünmez.
  final TestNotlari? testNotlari;

  final Mekan mekan;
  final Listelerim listelerim;

  /// Testte sahte oynatıcı vermek için.
  final SesKontrolKurucu? kapsulKurucu;

  void _dinle(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => kapsulKurucu == null
            ? SesliKapsulEkrani(mekan: mekan, bitince: _bitince)
            : SesliKapsulEkrani(
                mekan: mekan,
                kurucu: kapsulKurucu!,
                bitince: _bitince,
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
                  background: switch (uygulamaSunucusu) {
                    final sunucu? => AyinKapagi(
                      mekanId: mekan.id,
                      sunucu: sunucu,
                      yedek: MekanFotografKutusu(
                        mekan: mekan,
                        dolgu: true,
                        yedek: TurKahramani(tur: mekan.tur),
                      ),
                    ),
                    null => MekanFotografKutusu(
                      mekan: mekan,
                      dolgu: true,
                      yedek: TurKahramani(tur: mekan.tur),
                    ),
                  },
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
                        // Uzun tür adı büyük yazıda alt satıra geçer.
                        Expanded(
                          child: Text(
                            buyukHarf(turYazisi(mekan)),
                            style: TextStyle(
                              color: renk,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.6,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        MolaPuanRozeti(mekan: mekan),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(mekan.ad, style: yazi.displaySmall),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        if (gotur != null && !mekan.kapali) ...[
                          Expanded(
                            child: FilledButton.icon(
                              key: const ValueKey('detay-gotur'),
                              onPressed: gotur,
                              icon: const Icon(Icons.directions_walk),
                              label: Text(
                                dil('Beni oraya götür', 'Take me there'),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Expanded(
                          child: (gotur != null && !mekan.kapali)
                              ? OutlinedButton.icon(
                                  onPressed: () => _dinle(context),
                                  icon: const Icon(Icons.headphones),
                                  label: Text(dil('Dinle', 'Listen')),
                                )
                              : FilledButton.icon(
                                  onPressed: () => _dinle(context),
                                  icon: const Icon(Icons.headphones),
                                  label: Text(dil('Dinle', 'Listen')),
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
                    BugunBuradaydilar(mekanId: mekan.id),
                    ZiyaretciDegerlendirmesi(
                      mekan: mekan,
                      ugrandi: listelerim.ugrananlar.contains(mekan.id),
                    ),
                    const SizedBox(height: 16),
                    if (eskiFotograflar[mekan.id] case final ef?)
                      EskiFotoKutusu(id: mekan.id, foto: ef),
                    if (gezginNotlari[mekan.id] case final gn?)
                      GezginNotuKutusu(not: gn),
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
                    for (final sk in sarkilar(mekan)) ...[
                      const SizedBox(height: 14),
                      YerSarkisiKutusu(sarki: sk),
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
                                  ? dil('Sevdiklerimde', 'In favourites')
                                  : dil(
                                      'Sevdiklerime ekle',
                                      'Add to favourites',
                                    ),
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
                                  ? dil('Gideceklerimde', 'On my to-go list')
                                  : dil('Gitmek istiyorum', 'I want to go'),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dil(
                        '"Sevdiklerime ekle" dersen aylar sonra yakınından '
                            'geçince hatırlatırım. "Gitmek istiyorum" dersen o '
                            'şehre gelince haber veririm.',
                        'Add it to favourites and I will remind you when you '
                            'pass nearby months later. Tap "I want to go" and I '
                            'will let you know when you reach that city.',
                      ),
                      style: yazi.bodySmall?.copyWith(
                        color: MolaRenk.metinIkincil,
                      ),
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
                    if (!ingilizceMi && mekan.uzunHikaye != null)
                      HikayeKaynaklari(hikaye: mekan.uzunHikaye!),
                    if (uygulamaSunucusu case final sunucu?)
                      OnayliFotograflar(
                        mekanId: mekan.id,
                        sunucu: sunucu,
                        ugrandi: listelerim.ugrananlar.contains(mekan.id),
                      ),
                    if (uygulamaSunucusu case final sunucu?)
                      YerinSesleri(mekan: mekan, sunucu: sunucu),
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
