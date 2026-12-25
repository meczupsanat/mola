import 'dart:math' as math;

import '../durum/test_notlari.dart';

import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../model/calisma_saatleri.dart';
import '../model/mekan.dart';
import '../model/sakin_saatler.dart';
import '../servis/gosteriler.dart';
import '../servis/saat.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'mekan_detay.dart';
import 'sesli_kapsul.dart';
import '../dil.dart';
import 'panel.dart';
import '../veri/muzekart.dart';
import '../veri/yemek_turleri.dart';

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
      initialChildSize: 0.4,
      minChildSize: 0.2,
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
              builder: (detayCtx) => MekanDetayEkrani(
                mekan: mekan,
                listelerim: listelerim,
                testNotlari: testNotlari,
                hikayeBitti: hikayeBitti,
                gotur: () {
                  Navigator.of(detayCtx).pop();
                  kesfet();
                },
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
        return ListView(
          controller: kaydirma,
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            // Üstte yerin fotoğrafı; adı ve kısa özeti fotoğrafın üstünde.
            // Fotoğrafı olmayan yerde (işletmeler gibi) desenli zemin durur.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  key: ValueKey('panel-baslik-${mekan.id}'),
                  height: 172,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      MekanFotografKutusu(
                        mekan: mekan,
                        dolgu: true,
                        kunyeUstte: true,
                        yedek: _DesenliZemin(renk: renk),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  turIkonu(mekan.tur),
                                  size: 15,
                                  color: renk,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  buyukHarf(turYazisi(mekan)),
                                  style: TextStyle(
                                    color: renk,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.6,
                                    fontSize: 11,
                                    shadows: _golge,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              mekan.ad,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: yazi.headlineSmall?.copyWith(
                                height: 1.05,
                                color: MolaRenk.metin,
                                shadows: _golge,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              mekan.ozetYazisi,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: yazi.bodyMedium?.copyWith(
                                color: MolaRenk.metin.withValues(alpha: 0.9),
                                shadows: _golge,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: IconButton.filled(
                          tooltip: dil('Kapat', 'Close'),
                          visualDensity: VisualDensity.compact,
                          style: IconButton.styleFrom(
                            backgroundColor: MolaRenk.zemin.withValues(
                              alpha: 0.7,
                            ),
                          ),
                          onPressed: kapat,
                          icon: const Icon(Icons.close, color: MolaRenk.metin),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  KisaZiyaretSatiri(mekan: mekan, metre: m),
                  const SizedBox(height: 12),
                  // Kalıcı kapalı yerde önce kapalı bilgisi ve ana düğme
                  // Detaylar olur; yol tarifi küçük düğmeye iner.
                  if (mekan.kapali) ...[
                    KapaliUyarisi(mekan: mekan),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            key: const ValueKey('panel-detay'),
                            onPressed: detay,
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              minimumSize: const Size(0, 56),
                            ),
                            icon: const Icon(Icons.article_outlined, size: 20),
                            label: Text(
                              dil('Detaylar', 'Details'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _KucukDugme(
                          anahtar: const ValueKey('panel-dinle'),
                          ikon: Icons.headphones,
                          yazi: dil('Dinle', 'Listen'),
                          basildi: dinle,
                        ),
                        const SizedBox(width: 8),
                        _KucukDugme(
                          anahtar: const ValueKey('panel-gotur'),
                          ikon: Icons.directions_walk,
                          yazi: dil('Yol', 'Route'),
                          basildi: kesfet,
                        ),
                      ],
                    ),
                  ] else
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            key: const ValueKey('panel-gotur'),
                            onPressed: kesfet,
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              minimumSize: const Size(0, 56),
                            ),
                            icon: const Icon(Icons.directions_walk, size: 20),
                            label: Text(
                              dil('Beni oraya götür', 'Take me there'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _KucukDugme(
                          anahtar: const ValueKey('panel-dinle'),
                          ikon: Icons.headphones,
                          yazi: dil('Dinle', 'Listen'),
                          basildi: dinle,
                        ),
                        const SizedBox(width: 8),
                        _KucukDugme(
                          anahtar: const ValueKey('panel-detay'),
                          ikon: Icons.article_outlined,
                          yazi: dil('Detaylar', 'Details'),
                          basildi: detay,
                        ),
                      ],
                    ),
                  // Buradan aşağısı pencere yukarı çekilince görünür.
                  const SizedBox(height: 22),
                  // Özet başlıkta tek satıra sığdıysa burada tekrarlanmaz.
                  LayoutBuilder(
                    builder: (context, kutu) {
                      final baslikta = TextPainter(
                        text: TextSpan(
                          text: mekan.ozetYazisi,
                          style: yazi.bodyMedium,
                        ),
                        maxLines: 1,
                        textDirection: Directionality.of(context),
                        textScaler: MediaQuery.textScalerOf(context),
                      )..layout(maxWidth: math.max(0, kutu.maxWidth - 72));
                      final sigdi = !baslikta.didExceedMaxLines;
                      baslikta.dispose();
                      if (sigdi) return const SizedBox.shrink();
                      return Text(
                        mekan.ozetYazisi,
                        style: yazi.bodyLarge?.copyWith(height: 1.45),
                      );
                    },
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
                  const SizedBox(height: 14),
                  ZiyaretBilgisi(mekan: mekan, eksikGoster: false),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: OutlinedButton.icon(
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
                              ? dil('Sevdiklerimde', 'In favourites')
                              : dil('Sevdiklerime ekle', 'Add to favourites'),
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
                              ? dil('Gideceklerimde', 'On my to-go list')
                              : dil('Gitmek istiyorum', 'I want to go'),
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
            ),
          ],
        );
      },
    );
  }
}

const _golge = [Shadow(blurRadius: 8, color: Color(0xCC000000))];

/// Fotoğrafı olmayan yerin başlığında türün renginde desenli zemin.
class _DesenliZemin extends StatelessWidget {
  const _DesenliZemin({required this.renk});
  final Color renk;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(MolaRenk.zemin, renk, 0.35)!, MolaRenk.zemin],
        ),
      ),
      child: const Stack(
        fit: StackFit.expand,
        children: [GirihDeseni(aralik: 56, saydamlik: 0.12)],
      ),
    );
  }
}

/// Önizlemedeki küçük, yazılı düğme (Dinle, Detaylar).
class _KucukDugme extends StatelessWidget {
  const _KucukDugme({
    required this.anahtar,
    required this.ikon,
    required this.yazi,
    required this.basildi,
  });

  final Key anahtar;
  final IconData ikon;
  final String yazi;
  final VoidCallback basildi;

  @override
  Widget build(BuildContext context) {
    // Büyük yazıda düğme biraz genişler, yazı yine de sığmazsa küçülür;
    // böylece "Detaylar" yarıda kesilmez.
    final olcek = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.5);
    return SizedBox(
      width: 64 * olcek,
      height: 56 * olcek,
      child: OutlinedButton(
        key: anahtar,
        onPressed: basildi,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, size: 19, color: MolaRenk.altin),
              const SizedBox(height: 2),
              Text(yazi, maxLines: 1, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Önizlemenin tek satırı: uzaklık, MOLA puanı, gezme süresi ve açık mı.
class KisaZiyaretSatiri extends StatelessWidget {
  const KisaZiyaretSatiri({super.key, required this.mekan, this.metre});

  final Mekan mekan;
  final double? metre;

  @override
  Widget build(BuildContext context) {
    final kucuk = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: MolaRenk.metinIkincil);
    final m = metre;
    final durum = mekan.saatler?.durum(uygulamaSaati());
    final parcalar = <Widget>[
      // Kültür puanı yalnız tarihî ve kültürel yerlerde; işletmede düşük bir
      // kültür puanı yerin kötü olduğu gibi okunur.
      if (mekan.puan != null && !mekan.tur.isletmeMi)
        PuanRozeti(puan: mekan.puan!.toplam),
      // Yerin dibindeyken "0 m · 0 dk" yerine düz bir söz.
      if (m != null && m < 25)
        Text(
          key: ValueKey('buradasin-${mekan.id}'),
          dil('Buradasın', 'You are here'),
          style: kucuk?.copyWith(
            fontWeight: FontWeight.w600,
            color: MolaRenk.zumrut,
          ),
        )
      else if (m != null)
        Text(
          dil(
            '${mesafeYazisi(m)} · ${yuruyusDakikasi(m)} dk',
            '${mesafeYazisi(m)} · ${yuruyusDakikasi(m)} min',
          ),
          style: kucuk,
        ),
      Text(
        dil('~${mekan.gezmeSuresi} dk gezi', '~${mekan.gezmeSuresi} min visit'),
        style: kucuk,
      ),
      if (durum != null)
        Text(
          key: ValueKey('kisa-saat-${mekan.id}'),
          durum.yazi,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: kucuk?.copyWith(
            fontWeight: FontWeight.w600,
            color: switch (durum.acik) {
              Acik.acik => MolaRenk.zumrut,
              Acik.kapanmakUzere || Acik.girisBitti => MolaRenk.bakir,
              Acik.kapali => MolaRenk.uyari,
            },
          ),
        ),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: parcalar,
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

  /// Sahnenin o akşamki ya da sıradaki gösterisi (resmî programdan).
  List<Widget> _gosteriSatirlari(
    Widget Function(IconData, String) satir,
    TextStyle? kucuk,
  ) {
    final program = gosteriProgrami.value;
    final g = yerinGosterileri(mekan.id, program, uygulamaSaati());
    if (g.isEmpty) return const [];
    final simdi = uygulamaSaati();
    final ilk = g.first;
    String saat(DateTime t) =>
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    final bugun =
        ilk.zaman.year == simdi.year &&
        ilk.zaman.month == simdi.month &&
        ilk.zaman.day == simdi.day;
    final bugunkuler = [
      for (final x in g)
        if (x.zaman.year == simdi.year &&
            x.zaman.month == simdi.month &&
            x.zaman.day == simdi.day)
          x,
    ];
    final String yazi;
    if (bugun) {
      final saatler = bugunkuler.map((x) => saat(x.zaman)).join(', ');
      final tukendi = bugunkuler.every((x) => x.tukendi);
      yazi = dil(
        'Bugün: ${ilk.oyun}, $saatler${tukendi ? ' (biletler tükendi)' : ''}',
        'Today: ${ilk.oyun}, $saatler${tukendi ? ' (sold out)' : ''}',
      );
    } else {
      yazi = dil(
        'Sıradaki gösteri: ${ilk.zaman.day} ${_ayTr[ilk.zaman.month - 1]} ${saat(ilk.zaman)}, ${ilk.oyun}',
        'Next show: ${_ayEn[ilk.zaman.month - 1]} ${ilk.zaman.day}, ${saat(ilk.zaman)}, ${ilk.oyun}',
      );
    }
    return [
      Padding(
        key: ValueKey('gosteri-${mekan.id}'),
        padding: EdgeInsets.zero,
        child: satir(Icons.theater_comedy_outlined, yazi),
      ),
    ];
  }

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
    final eksik = !mekan.ucretBiliniyor || !mekan.erisimBiliniyor;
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
        if (mekan.saatBilgisiYok)
          satir(
            Icons.help_outline,
            dil(
              'Saat bilgisi henüz yok. Gidersen kapıdaki saatleri bize bildir.',
              'No opening hours yet. If you go, please tell us the hours on the door.',
            ),
          ),
        if (mekan.sahneSaatiGosteriye)
          satir(
            Icons.theater_comedy_outlined,
            dil(
              'Kapısı gösteri saatlerine göre açılır; programına bak.',
              'Open around show times; check its programme.',
            ),
          ),
        if (durum != null && saatler != null && !saatler.herZaman)
          satir(
            Icons.verified_outlined,
            dil(
              'Saatler: ${saatler.kaynak}, ${saatler.dogrulandi}',
              'Hours: ${saatler.kaynak}, checked ${saatler.dogrulandi}',
            ),
          ),
        ..._gosteriSatirlari(satir, kucuk),
        if (sakinlikTahmini(mekan, uygulamaSaati()) case final st?) ...[
          if (st.simdiTr != null)
            satir(Icons.groups, dil(st.simdiTr!, st.simdiEn ?? st.simdiTr!)),
          satir(Icons.groups_outlined, dil(st.genelTr, st.genelEn)),
        ],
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
        if (mekan.ucretBiliniyor)
          satir(Icons.confirmation_number_outlined, mekan.ucretYazisi!),
        if (muzekartYazisi(mekan) case final mk?)
          satir(Icons.card_membership_outlined, mk),
        if (mekan.erisilebilirlikYazisi case final e?)
          satir(Icons.accessible, e),
        // Doğrulanmamış bilgiler tek satırda.
        if (eksikGoster && (durum == null || eksik))
          satir(
            Icons.help_outline,
            dil('Henüz doğrulanmadı: ', 'Not verified yet: ') +
                [
                  if (durum == null) dil('açılış saatleri', 'opening hours'),
                  if (eksik && !mekan.ucretBiliniyor) dil('ücret', 'fee'),
                  if (eksik && !mekan.erisimBiliniyor) dil('erişim', 'access'),
                ].join(', '),
          ),
      ],
    );
  }
}

const _ayTr = [
  'Ocak',
  'Şubat',
  'Mart',
  'Nisan',
  'Mayıs',
  'Haziran',
  'Temmuz',
  'Ağustos',
  'Eylül',
  'Ekim',
  'Kasım',
  'Aralık',
];
const _ayEn = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];
