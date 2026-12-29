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
import 'degerlendirme.dart';
import 'mekan_detay.dart';
import 'sesli_kapsul.dart';
import '../dil.dart';
import 'panel.dart';
import '../veri/muzekart.dart';
import '../veri/yemek_turleri.dart';

/// Pine dokununca alttan açılan, sürüklenebilir yer penceresi. Küçük hâlde
/// yer ve ana düğme; yukarı çekilince aynı pencere tam ekran olur ve
/// ayrıntılar içinde kayar (Müslüm, 28 Aralık 2026). Düğmeler altta sabit.
Future<void> mekanPaneliAc(
  BuildContext context, {
  required Mekan mekan,
  required double? metre,
  required Listelerim listelerim,
  required VoidCallback kesfet,
  TestNotlari? testNotlari,
  ValueChanged<Mekan>? hikayeBitti,
}) {
  final boy = DraggableScrollableController();
  return molaPaneliAc<void>(
    context,
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      controller: boy,
      initialChildSize: 0.42,
      minChildSize: 0.2,
      maxChildSize: 1,
      builder: (ctx, kaydirma) => MekanPaneli(
        mekan: mekan,
        metre: metre,
        listelerim: listelerim,
        kaydirma: kaydirma,
        boy: boy,
        testNotlari: testNotlari,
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
  ).whenComplete(boy.dispose);
}

class MekanPaneli extends StatelessWidget {
  const MekanPaneli({
    super.key,
    required this.mekan,
    required this.metre,
    required this.listelerim,
    required this.dinle,
    required this.kapat,
    required this.kesfet,
    required this.gizle,
    this.kaydirma,
    this.boy,
    this.testNotlari,
  });

  final Mekan mekan;
  final double? metre;
  final Listelerim listelerim;
  final VoidCallback dinle;
  final VoidCallback kapat;

  /// "Beni oraya götür": haritada yürüme rotasını açar.
  final VoidCallback kesfet;

  /// "Gitmek istemiyorum": noktayı haritadan kaldırır.
  final VoidCallback gizle;
  final ScrollController? kaydirma;

  /// Pencerenin boyu: tam ekrandayken "Haritada gör" görünür.
  final DraggableScrollableController? boy;
  final TestNotlari? testNotlari;

  void _haritadaGor() {
    final b = boy;
    if (b == null || !b.isAttached) return;
    b.animateTo(
      0.42,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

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
        final rotada = listelerim.rotadaMi(mekan.id);
        return Column(
          children: [
            Expanded(
              child: ListView(
                controller: kaydirma,
                padding: const EdgeInsets.only(bottom: 16),
                children: [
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
                            // Sol altta açık ya da kapalı rozeti.
                            Positioned(
                              left: 10,
                              bottom: 10,
                              child: _AcikRozeti(mekan: mekan),
                            ),
                            // Sağ altta kalp ve yer imi.
                            // Düğmelerin 8 piksellik dokunma payı var.
                            Positioned(
                              right: 2,
                              bottom: 0,
                              child: Row(
                                children: [
                                  _FotoDugmesi(
                                    anahtar: const ValueKey('panel-favori'),
                                    ikon: favori
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    renk: favori
                                        ? GeceRenk.mercan
                                        : GeceRenk.metin,
                                    ipucu: favori
                                        ? dil('Sevdiklerimde', 'In favourites')
                                        : dil(
                                            'Sevdiklerime ekle',
                                            'Add to favourites',
                                          ),
                                    basildi: () =>
                                        listelerim.favoriDegistir(mekan.id),
                                  ),
                                  _FotoDugmesi(
                                    anahtar: const ValueKey('panel-radar'),
                                    ikon: radar
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    renk: radar
                                        ? GeceRenk.altinParlak
                                        : GeceRenk.metin,
                                    ipucu: radar
                                        ? dil(
                                            'Gideceklerimde',
                                            'On my to-go list',
                                          )
                                        : dil(
                                            'Gitmek istiyorum',
                                            'I want to go',
                                          ),
                                    basildi: () =>
                                        listelerim.radarDegistir(mekan.id),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Row(
                                children: [
                                  if (boy case final b?)
                                    ListenableBuilder(
                                      listenable: b,
                                      builder: (_, _) =>
                                          b.isAttached && b.size > 0.9
                                          ? Padding(
                                              padding: EdgeInsets.zero,
                                              child: _FotoDugmesi(
                                                anahtar: const ValueKey(
                                                  'panel-haritada-gor',
                                                ),
                                                ikon: Icons.map_outlined,
                                                renk: GeceRenk.metin,
                                                ipucu: dil(
                                                  'Haritada gör',
                                                  'Show on map',
                                                ),
                                                yazi: dil(
                                                  'Haritada gör',
                                                  'Show on map',
                                                ),
                                                basildi: _haritadaGor,
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                    ),
                                  _FotoDugmesi(
                                    anahtar: const ValueKey('panel-kapat'),
                                    ikon: Icons.close,
                                    renk: GeceRenk.metin,
                                    ipucu: dil('Kapat', 'Close'),
                                    basildi: kapat,
                                  ),
                                ],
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
                        // Tür, mesafe ve MOLA puanı.
                        Row(
                          children: [
                            Icon(turIkonu(mekan.tur), size: 15, color: renk),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                buyukHarf(turYazisi(mekan)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: renk,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                  fontSize: 11.5,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            MolaPuanRozeti(mekan: mekan),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                mekan.ad,
                                style: yazi.headlineSmall?.copyWith(
                                  height: 1.1,
                                ),
                              ),
                            ),
                            PopupMenuButton<int>(
                              key: const ValueKey('panel-daha'),
                              tooltip: dil('Daha fazla', 'More'),
                              icon: Icon(
                                Icons.more_horiz,
                                color: MolaRenk.metinIkincil,
                              ),
                              onSelected: (s) => s == 0
                                  ? listelerim.ugramaDegistir(mekan.id)
                                  : gizle(),
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  key: const ValueKey('panel-ugradim'),
                                  value: 0,
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: Icon(
                                      ugradi
                                          ? Icons.check_circle
                                          : Icons.check_circle_outline,
                                      color: MolaRenk.zumrut,
                                    ),
                                    title: Text(
                                      ugradi
                                          ? dil(
                                              'Uğradın · geri al',
                                              'Visited · undo',
                                            )
                                          : dil('Uğradım', 'I was here'),
                                    ),
                                  ),
                                ),
                                PopupMenuItem(
                                  key: const ValueKey('gitmek-istemiyorum'),
                                  value: 1,
                                  child: ListTile(
                                    contentPadding: EdgeInsets.zero,
                                    leading: Icon(
                                      Icons.block,
                                      color: MolaRenk.metinIkincil,
                                    ),
                                    title: Text(
                                      dil(
                                        'Gitmek istemiyorum',
                                        'I don\'t want to go',
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          mekan.ozetYazisi,
                          style: yazi.bodyMedium?.copyWith(
                            color: MolaRenk.metinIkincil,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        KisaZiyaretSatiri(mekan: mekan, metre: m),
                        // Buradan aşağısı pencere yukarı çekilince görünür.
                        const SizedBox(height: 18),
                        MekanDetayBolumleri(
                          mekan: mekan,
                          listelerim: listelerim,
                          testNotlari: testNotlari,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Altta sabit düğmeler: her yerde aynı, ana düğme "Beni oraya
            // götür" (Müslüm).
            Container(
              decoration: BoxDecoration(
                color: MolaRenk.zemin,
                border: Border(
                  top: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.2)),
                ),
              ),
              padding: EdgeInsets.fromLTRB(
                16,
                10,
                16,
                10 + MediaQuery.viewPaddingOf(context).bottom,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      key: const ValueKey('panel-gotur'),
                      onPressed: kesfet,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        minimumSize: const Size(0, 52),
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
                    anahtar: const ValueKey('panel-rota'),
                    ikon: rotada
                        ? Icons.playlist_add_check
                        : Icons.playlist_add,
                    yazi: rotada
                        ? dil('Rotamda', 'On my route')
                        : dil('Rotama ekle', 'Add to route'),
                    basildi: () => listelerim.rotaDegistir(mekan.id),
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

/// Fotoğrafın sol altındaki küçük açık ya da kapalı rozeti; saati
/// bilinmeyen yerde hiç görünmez.
class _AcikRozeti extends StatelessWidget {
  const _AcikRozeti({required this.mekan});

  final Mekan mekan;

  @override
  Widget build(BuildContext context) {
    final d = mekan.kapali ? null : mekan.saatler?.durum(uygulamaSaati());
    final (String yazi, Color renk, IconData ikon) = switch (d?.acik) {
      _ when mekan.kapali => (
        dil('Kapalı', 'Closed'),
        GeceRenk.uyari,
        Icons.lock_outline,
      ),
      Acik.acik => (
        d!.saat == null
            ? dil('Açık', 'Open')
            : dil(
                'Açık · kapanış ${_saat(d.saat!)}',
                'Open · until ${_saat(d.saat!)}',
              ),
        GeceRenk.zumrut,
        Icons.circle,
      ),
      Acik.kapanmakUzere => (
        dil('Kapanmak üzere', 'Closing soon'),
        GeceRenk.altinParlak,
        Icons.circle,
      ),
      Acik.girisBitti || Acik.kapali => (
        dil('Şu an kapalı', 'Closed now'),
        GeceRenk.uyari,
        Icons.lock_outline,
      ),
      null => ('', GeceRenk.metin, Icons.circle),
    };
    if (yazi.isEmpty) return const SizedBox.shrink();
    return Container(
      key: const ValueKey('panel-acik-rozeti'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xB3000000),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: ikon == Icons.circle ? 8 : 12, color: renk),
          const SizedBox(width: 5),
          Text(
            yazi,
            style: TextStyle(
              color: GeceRenk.metin,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

String _saat(int dk) =>
    '${(dk ~/ 60).toString().padLeft(2, '0')}:${(dk % 60).toString().padLeft(2, '0')}';

/// Fotoğrafın üstündeki koyu, yuvarlak düğme.
class _FotoDugmesi extends StatelessWidget {
  const _FotoDugmesi({
    required this.anahtar,
    required this.ikon,
    required this.renk,
    required this.ipucu,
    required this.basildi,
    this.yazi,
  });

  final Key anahtar;
  final IconData ikon;
  final Color renk;
  final String ipucu;
  final VoidCallback basildi;
  final String? yazi;

  @override
  Widget build(BuildContext context) {
    // Görünen düğme 32 piksel; çevresindeki 8 piksel de dokunmayı alır,
    // dokunma alanı 48 piksele çıkar.
    return Tooltip(
      message: ipucu,
      child: Semantics(
        label: ipucu,
        button: true,
        excludeSemantics: true,
        onTap: basildi,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: basildi,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Material(
              color: const Color(0xB3000000),
              shape: const StadiumBorder(),
              child: InkWell(
                key: anahtar,
                customBorder: const StadiumBorder(),
                onTap: basildi,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: yazi == null ? 7 : 10,
                    vertical: 7,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(ikon, size: 18, color: renk),
                      if (yazi case final y?) ...[
                        const SizedBox(width: 5),
                        Text(
                          y,
                          style: TextStyle(
                            color: GeceRenk.metin,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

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
    final parcalar = <Widget>[
      // MOLA puanı başlıktaki tür satırında durur; açık ya da kapalı
      // durumu fotoğraftaki rozette.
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
      else if (m != null && yuruyusDakikasi(m) > 180)
        // Yürünemeyecek kadar uzakta dakika anlamsız; yalnız mesafe.
        Text(mesafeYazisi(m), style: kucuk)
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
    } else if (arapcaMi) {
      yazi =
          'العرض التالي: ${ilk.zaman.day} ${_ayAr[ilk.zaman.month - 1]} ${saat(ilk.zaman)}، ${ilk.oyun}';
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
    final durum = mekan.kapali ? null : saatler?.durum(uygulamaSaati());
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
const _ayAr = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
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
