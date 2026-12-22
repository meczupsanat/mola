import '../durum/test_notlari.dart';

import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../model/calisma_saatleri.dart';
import '../model/mekan.dart';
import '../servis/saat.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'mekan_detay.dart';
import 'sesli_kapsul.dart';
import '../dil.dart';
import 'panel.dart';
import '../veri/muzekart.dart';

/// Pine dokununca alttan açılan, sürüklenebilir önizleme kartı.
Future<void> mekanPaneliAc(
  BuildContext context, {
  required Mekan mekan,
  required double? metre,
  required Listelerim listelerim,
  required VoidCallback kesfet,
  TestNotlari? testNotlari,
  ValueChanged<Mekan>? hikayeBitti,
}) {
  return molaPaneliAc<void>(
    context,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.46,
      minChildSize: 0.25,
      maxChildSize: 1,
      builder: (ctx, kaydirma) => MekanPaneli(
        mekan: mekan,
        metre: metre,
        listelerim: listelerim,
        kaydirma: kaydirma,
        detay: () {
          Navigator.of(ctx).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => MekanDetayEkrani(
                mekan: mekan,
                listelerim: listelerim,
                testNotlari: testNotlari,
                hikayeBitti: hikayeBitti,
              ),
            ),
          );
        },
        dinle: () {
          Navigator.of(ctx).pop();
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => SesliKapsulEkrani(
                mekan: mekan,
                bitince: hikayeBitti == null ? null : () => hikayeBitti(mekan),
              ),
            ),
          );
        },
        kapat: () => Navigator.of(ctx).pop(),
        kesfet: () {
          Navigator.of(ctx).pop();
          kesfet();
        },
        gizle: () {
          Navigator.of(ctx).pop();
          listelerim.istenmeyeneEkle(mekan.id);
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
    required this.listelerim,
    required this.detay,
    required this.dinle,
    required this.kapat,
    required this.kesfet,
    required this.gizle,
    this.kaydirma,
  });

  final Mekan mekan;
  final double? metre;
  final Listelerim listelerim;
  final VoidCallback detay;
  final VoidCallback dinle;
  final VoidCallback kapat;

  /// "Beni oraya götür": haritada yürüme rotasını açar.
  final VoidCallback kesfet;

  /// "Gitmek istemiyorum": noktayı haritadan kaldırır.
  final VoidCallback gizle;
  final ScrollController? kaydirma;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final renk = turRengi(mekan.tur);
    final m = metre;
    return ListenableBuilder(
      listenable: listelerim,
      builder: (context, _) {
        final radar = listelerim.radardaMi(mekan.id);
        final ugradi = listelerim.ugradiMi(mekan.id);
        final favori = listelerim.favorideMi(mekan.id);
        return Stack(
          children: [
            // Kartın üstünde soluk yıldız deseni ve sol üstten bakır ışık;
            // aşağı doğru zemine karışır.
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 220,
              child: IgnorePointer(
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (r) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
                  ).createShader(r),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [const GirihDeseni(aralik: 56, saydamlik: 0.09)],
                  ),
                ),
              ),
            ),
            ListView(
              controller: kaydirma,
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
              children: [
                Row(
                  children: [
                    Icon(turIkonu(mekan.tur), size: 18, color: renk),
                    const SizedBox(width: 6),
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
                    IconButton(
                      tooltip: dil('Kapat', 'Close'),
                      visualDensity: VisualDensity.compact,
                      onPressed: kapat,
                      icon: const Icon(
                        Icons.close,
                        color: MolaRenk.metinIkincil,
                      ),
                    ),
                  ],
                ),
                Text(
                  mekan.ad,
                  style: yazi.headlineMedium?.copyWith(height: 1.05),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (m != null)
                      Text(
                        dil(
                          '${mesafeYazisi(m)} · ${yuruyusDakikasi(m)} dk yürüme',
                          '${mesafeYazisi(m)} · ${yuruyusDakikasi(m)} min walk',
                        ),
                        style: const TextStyle(color: MolaRenk.metinIkincil),
                      ),
                    if (mekan.puan != null)
                      PuanRozeti(puan: mekan.puan!.toplam),
                  ],
                ),
                const SizedBox(height: 10),
                ZiyaretBilgisi(mekan: mekan, eksikGoster: false),
                const SizedBox(height: 14),
                MekanFotografKutusu(mekan: mekan, yukseklik: 150),
                if (mekan.kapali) ...[
                  KapaliUyarisi(mekan: mekan),
                  const SizedBox(height: 12),
                ],
                Text(
                  mekan.ozetYazisi,
                  style: yazi.bodyLarge?.copyWith(height: 1.45),
                ),
                if (mekan.not != null) ...[
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 16,
                        color: MolaRenk.altin,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          mekan.notYazisi!,
                          style: yazi.bodySmall?.copyWith(
                            color: MolaRenk.altin,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: kesfet,
                        icon: const Icon(Icons.directions_walk),
                        label: Text(dil('Beni oraya götür', 'Take me there')),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      key: const ValueKey('panel-rota'),
                      onPressed: () => listelerim.rotaDegistir(mekan.id),
                      icon: Icon(
                        listelerim.rotadaMi(mekan.id)
                            ? Icons.playlist_add_check
                            : Icons.playlist_add,
                        color: MolaRenk.altin,
                      ),
                      label: Text(
                        listelerim.rotadaMi(mekan.id)
                            ? dil('Rotamda', 'On my route')
                            : dil('Rotama ekle', 'Add to my route'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: dinle,
                        icon: const Icon(
                          Icons.headphones,
                          color: MolaRenk.altin,
                        ),
                        label: Text(dil('Dinle', 'Listen')),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: detay,
                        child: Text(dil('Detayları gör', 'See details')),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      key: const ValueKey('panel-favori'),
                      onPressed: () => listelerim.favoriDegistir(mekan.id),
                      icon: Icon(
                        favori ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                      ),
                      label: Text(
                        favori
                            ? dil('Favorimde', 'In favourites')
                            : dil('Favorime ekle', 'Add to favourites'),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: favori
                            ? MolaRenk.zumrut
                            : MolaRenk.metinIkincil,
                      ),
                    ),
                    TextButton.icon(
                      key: const ValueKey('panel-radar'),
                      onPressed: () => listelerim.radarDegistir(mekan.id),
                      icon: Icon(
                        radar ? Icons.radar : Icons.add_location_alt,
                        size: 18,
                      ),
                      label: Text(
                        radar
                            ? dil('Radarımda', 'On my radar')
                            : dil('Radarıma ekle', 'Add to my radar'),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: radar
                            ? MolaRenk.zumrut
                            : MolaRenk.metinIkincil,
                      ),
                    ),
                    TextButton.icon(
                      key: const ValueKey('panel-ugradim'),
                      onPressed: () => listelerim.ugramaDegistir(mekan.id),
                      icon: Icon(
                        ugradi
                            ? Icons.check_circle
                            : Icons.check_circle_outline,
                        size: 18,
                      ),
                      label: Text(
                        ugradi
                            ? dil('Uğradın', 'Visited')
                            : dil('Uğradım', 'I was here'),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: ugradi
                            ? MolaRenk.zumrut
                            : MolaRenk.metinIkincil,
                      ),
                    ),
                    TextButton.icon(
                      key: const ValueKey('gitmek-istemiyorum'),
                      onPressed: gizle,
                      icon: const Icon(Icons.block, size: 18),
                      label: Text(
                        dil('Gitmek istemiyorum', 'I don\'t want to go'),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: MolaRenk.metinIkincil,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Gezme süresi, giriş ücreti ve erişilebilirlik. Doğrulanmamış bilgi
/// uydurulmaz; eksikse bunu açıkça söyler.
class ZiyaretBilgisi extends StatelessWidget {
  const ZiyaretBilgisi({
    super.key,
    required this.mekan,
    this.eksikGoster = true,
  });

  /// Doğrulanmamış bilgi notu: önizlemede gizlenir, detayda görünür.
  final bool eksikGoster;
  final Mekan mekan;

  @override
  Widget build(BuildContext context) {
    final kucuk = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: MolaRenk.metinIkincil, height: 1.35);
    Widget satir(IconData ikon, String yazi) => Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 15, color: MolaRenk.altin),
          const SizedBox(width: 6),
          Expanded(child: Text(yazi, style: kucuk)),
        ],
      ),
    );
    final eksik = mekan.ucret == null || mekan.erisilebilirlik == null;
    final saatler = mekan.saatler;
    final durum = saatler?.durum(uygulamaSaati());
    return Column(
      key: ValueKey('ziyaret-${mekan.id}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (durum != null)
          Padding(
            key: ValueKey('saat-${mekan.id}'),
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_filled,
                  size: 15,
                  color: switch (durum.acik) {
                    Acik.acik => MolaRenk.zumrut,
                    Acik.kapanmakUzere || Acik.girisBitti => MolaRenk.bakir,
                    Acik.kapali => MolaRenk.uyari,
                  },
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    durum.yazi,
                    style: kucuk?.copyWith(
                      color: switch (durum.acik) {
                        Acik.acik => MolaRenk.zumrut,
                        Acik.kapanmakUzere || Acik.girisBitti => MolaRenk.bakir,
                        Acik.kapali => MolaRenk.uyari,
                      },
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (saatler?.notYazisi case final n?) satir(Icons.info_outline, n),
        if (durum != null && saatler != null && saatler.tahmini)
          satir(
            Icons.help_outline,
            dil(
              'Tahmini saat (standart kurum saati); gerçek saat henüz bulunamadı.',
              'Estimated hours (standard opening hours); real hours not found yet.',
            ),
          ),
        if (durum != null &&
            saatler != null &&
            !saatler.herZaman &&
            !saatler.tahmini)
          satir(
            Icons.verified_outlined,
            dil(
              'Saatler: ${saatler.kaynak}, ${saatler.dogrulandi}',
              'Hours: ${saatler.kaynak}, checked ${saatler.dogrulandi}',
            ),
          ),
        satir(
          Icons.schedule,
          mekan.gezmeSuresiDk == null
              ? dil(
                  'Yaklaşık ${mekan.gezmeSuresi} dk gezilir (tahmini)',
                  'About ${mekan.gezmeSuresi} min to visit (estimate)',
                )
              : dil(
                  'Yaklaşık ${mekan.gezmeSuresi} dk gezilir',
                  'About ${mekan.gezmeSuresi} min to visit',
                ),
        ),
        if (mekan.ucret != null)
          satir(Icons.confirmation_number_outlined, mekan.ucretYazisi!),
        if (muzekartYazisi(mekan) case final mk?)
          satir(Icons.card_membership_outlined, mk),
        if (mekan.erisilebilirlik != null)
          satir(Icons.accessible, mekan.erisilebilirlikYazisi!),
        if (durum == null && eksikGoster)
          satir(
            Icons.help_outline,
            dil(
              'Açılış saatleri henüz doğrulanmadı.',
              'Opening hours not verified yet.',
            ),
          ),
        if (eksik && eksikGoster)
          satir(
            Icons.help_outline,
            mekan.ucret == null && mekan.erisilebilirlik == null
                ? dil(
                    'Ücret ve erişim bilgisi henüz doğrulanmadı.',
                    'Fee and access info not verified yet.',
                  )
                : mekan.ucret == null
                ? dil(
                    'Ücret bilgisi henüz doğrulanmadı.',
                    'Fee info not verified yet.',
                  )
                : dil(
                    'Erişim bilgisi henüz doğrulanmadı.',
                    'Access info not verified yet.',
                  ),
          ),
      ],
    );
  }
}
