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
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'degerlendirme.dart';
import 'mekan_detay.dart';
import 'onay_ekrani.dart';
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
  return molaPaneliAc<void>(
    context,
    tutamac: false,
    builder: (_) => _MekanPaneliKabugu(
      disBaglam: context,
      mekan: mekan,
      metre: metre,
      listelerim: listelerim,
      kesfet: kesfet,
      testNotlari: testNotlari,
      hikayeBitti: hikayeBitti,
    ),
  );
}

/// Denetleyiciyi pencere çıkış animasyonu bitince bırakır.
class _MekanPaneliKabugu extends StatefulWidget {
  const _MekanPaneliKabugu({
    required this.disBaglam,
    required this.mekan,
    required this.metre,
    required this.listelerim,
    required this.kesfet,
    this.testNotlari,
    this.hikayeBitti,
  });

  final BuildContext disBaglam;
  final Mekan mekan;
  final double? metre;
  final Listelerim listelerim;
  final VoidCallback kesfet;
  final TestNotlari? testNotlari;
  final ValueChanged<Mekan>? hikayeBitti;

  @override
  State<_MekanPaneliKabugu> createState() => _MekanPaneliKabuguState();
}

class _MekanPaneliKabuguState extends State<_MekanPaneliKabugu> {
  final _boy = DraggableScrollableController();

  @override
  void dispose() {
    _boy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mekan = widget.mekan;
    final listelerim = widget.listelerim;
    final disBaglam = widget.disBaglam;
    final hikayeBitti = widget.hikayeBitti;
    return DraggableScrollableSheet(
      expand: false,
      controller: _boy,
      initialChildSize: 0.50,
      minChildSize: 0.2,
      maxChildSize: 1,
      builder: (ctx, kaydirma) => MekanPaneli(
        mekan: mekan,
        metre: widget.metre,
        listelerim: listelerim,
        kaydirma: kaydirma,
        boy: _boy,
        testNotlari: widget.testNotlari,
        dinle: () {
          Navigator.of(ctx).pop();
          Navigator.of(disBaglam).push(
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
          widget.kesfet();
        },
        gizle: () {
          // Yanlışlıkla basılırsa geri alınabilsin.
          final haber = ScaffoldMessenger.maybeOf(disBaglam);
          final radardaydi = listelerim.radardaMi(mekan.id);
          final rotadaydi = listelerim.rotadaMi(mekan.id);
          Navigator.of(ctx).pop();
          listelerim.istenmeyeneEkle(mekan.id);
          haber?.showSnackBar(
            SnackBar(
              key: const ValueKey('gizlendi-haberi'),
              persist: false,
              content: Text(ceviri.m0HaritadanCikti(mekan.ad)),
              action: SnackBarAction(
                key: const ValueKey('gizlendi-geri-al'),
                label: ceviri.geriAl,
                onPressed: () {
                  listelerim.geriGetir(mekan.id);
                  if (radardaydi) listelerim.radarDegistir(mekan.id);
                  if (rotadaydi) listelerim.rotaDegistir(mekan.id);
                },
              ),
            ),
          );
        },
      ),
    );
  }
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

  bool get _tamBoy => boy != null && boy!.isAttached && boy!.size > 0.9;

  /// Fotoğrafın üstündeki yazı sol üstte, kapatma düğmesinin yanında durur.
  /// Pencere tam ekranken orada "Haritada gör" de olduğu için o düğmenin
  /// altına iner; alttaki rozete ve kalbe değmesin diye orada büyümez.
  Widget _solUstYazi(Widget yazi) {
    Widget yer(BuildContext context, {required bool asagida}) {
      final satir = MediaQuery.textScalerOf(context).scale(12) * 1.5;
      return PositionedDirectional(
        top: asagida ? 8 + 14 + math.max(18, satir) + 5 : 6,
        start: 8,
        end: asagida ? 8 : 56,
        child: Align(
          alignment: AlignmentDirectional.topStart,
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: asagida ? 1 : double.infinity,
            child: yazi,
          ),
        ),
      );
    }

    final b = boy;
    if (b == null) return Builder(builder: (c) => yer(c, asagida: false));
    return ListenableBuilder(
      listenable: b,
      builder: (c, _) => yer(c, asagida: _tamBoy),
    );
  }

  void _haritadaGor() {
    final b = boy;
    if (b == null || !b.isAttached) return;
    b.animateTo(
      0.50,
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
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(top: 10, bottom: 8),
                      decoration: BoxDecoration(
                        color: MolaRenk.altinSoluk,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: SizedBox(
                        key: ValueKey('panel-baslik-${mekan.id}'),
                        height: 152,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            switch (uygulamaSunucusu) {
                              final sunucu? => AyinKapagi(
                                mekanId: mekan.id,
                                sunucu: sunucu,
                                yaziYeri: _solUstYazi,
                                yedek: MekanFotografKutusu(
                                  mekan: mekan,
                                  dolgu: true,
                                  yaziYeri: _solUstYazi,
                                  yedek: _DesenliZemin(renk: renk),
                                ),
                              ),
                              null => MekanFotografKutusu(
                                mekan: mekan,
                                dolgu: true,
                                yaziYeri: _solUstYazi,
                                yedek: _DesenliZemin(renk: renk),
                              ),
                            },
                            // Sol altta açık ya da kapalı rozeti.
                            PositionedDirectional(
                              start: 10,
                              bottom: 10,
                              child: _AcikRozeti(mekan: mekan),
                            ),
                            // Sağ altta kalp ve yer imi.
                            // Düğmelerin 8 piksellik dokunma payı var.
                            PositionedDirectional(
                              end: 2,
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
                                        ? ceviri.sevdiklerimde
                                        : ceviri.sevdiklerimeEkle,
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
                                        ? ceviri.gideceklerimde
                                        : ceviri.gitmekIstiyorum,
                                    basildi: () =>
                                        listelerim.radarDegistir(mekan.id),
                                  ),
                                ],
                              ),
                            ),
                            PositionedDirectional(
                              top: 0,
                              end: 0,
                              child: Row(
                                children: [
                                  if (boy case final b?)
                                    ListenableBuilder(
                                      listenable: b,
                                      builder: (_, _) => _tamBoy
                                          ? Padding(
                                              padding: EdgeInsets.zero,
                                              child: _FotoDugmesi(
                                                anahtar: const ValueKey(
                                                  'panel-haritada-gor',
                                                ),
                                                ikon: Icons.map_outlined,
                                                renk: GeceRenk.metin,
                                                ipucu: ceviri.haritadaGor,
                                                yazi: ceviri.haritadaGor,
                                                basildi: _haritadaGor,
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                    ),
                                  _FotoDugmesi(
                                    anahtar: const ValueKey('panel-kapat'),
                                    ikon: Icons.close,
                                    renk: GeceRenk.metin,
                                    ipucu: ceviri.kapat,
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
                              tooltip: ceviri.dahaFazla,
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
                                          ? ceviri.ugradinGeriAl
                                          : ceviri.ugradim,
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
                                    title: Text(ceviri.gitmekIstemiyorum),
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
                        if (!mekan.tehlikeli)
                          KisaZiyaretSatiri(mekan: mekan, metre: m),
                        // Buradan aşağısı pencere yukarı çekilince görünür.
                        const SizedBox(height: 18),
                        MekanDetayBolumleri(
                          mekan: mekan,
                          listelerim: listelerim,
                          metre: m,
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
              child: _AltDugmeler(
                gotur: kesfet,
                dinle: dinle,
                rotaDegistir: () => listelerim.rotaDegistir(mekan.id),
                rotada: rotada,
                tehlikeli: mekan.tehlikeli,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Yer penceresinin altındaki sabit düğmeler. "Beni oraya götür" normal
/// telefonda tek satırdır; sığmazsa iki satıra iner, iki satıra da sığmazsa
/// (küçük telefon, büyük yazı) üstte kendi satırına geçer.
class _AltDugmeler extends StatelessWidget {
  const _AltDugmeler({
    required this.gotur,
    required this.dinle,
    required this.rotaDegistir,
    required this.rotada,
    required this.tehlikeli,
  });

  final VoidCallback gotur;
  final VoidCallback dinle;
  final VoidCallback rotaDegistir;
  final bool rotada;
  final bool tehlikeli;

  Widget _ana(Widget yazi) => FilledButton.icon(
    key: const ValueKey('panel-gotur'),
    onPressed: gotur,
    style: FilledButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      minimumSize: const Size(0, 52),
    ),
    icon: const Icon(Icons.directions_walk, size: 20),
    label: yazi,
  );

  Widget _dinle({bool genis = false}) => _KucukDugme(
    anahtar: const ValueKey('panel-dinle'),
    ikon: Icons.headphones,
    yazi: ceviri.dinle,
    basildi: dinle,
    genis: genis,
  );

  Widget _rota({bool genis = false}) => _KucukDugme(
    anahtar: const ValueKey('panel-rota'),
    ikon: rotada ? Icons.playlist_add_check : Icons.playlist_add,
    yazi: rotada ? ceviri.rotamda : ceviri.rotamaEkle,
    basildi: rotaDegistir,
    genis: genis,
  );

  @override
  Widget build(BuildContext context) {
    // Tehlikeli yere yol tarifi verilmez, rotaya eklenmez.
    if (tehlikeli) return Row(children: [_dinle()]);
    final yazi = ceviri.beniOrayaGotur;
    final stil = Theme.of(context).filledButtonTheme.style?.textStyle
        ?.resolve(const {});
    return LayoutBuilder(
      builder: (context, k) {
        // Kenar boşlukları 24, simge 20, arası 8.
        final en = k.maxWidth - 2 * (_KucukDugme.en(context) + 8) - 52;
        if (yaziSigar(context, yazi, en, stil: stil)) {
          return Row(
            children: [
              Expanded(
                child: _ana(
                  Text(yazi, maxLines: 2, textAlign: TextAlign.center),
                ),
              ),
              const SizedBox(width: 8),
              _dinle(),
              const SizedBox(width: 8),
              _rota(),
            ],
          );
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ana(
              FittedBox(fit: BoxFit.scaleDown, child: Text(yazi, maxLines: 1)),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _dinle(genis: true)),
                const SizedBox(width: 8),
                Expanded(child: _rota(genis: true)),
              ],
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
      _ when mekan.tehlikeli => (
        ceviri.tehlikeli,
        GeceRenk.uyari,
        Icons.warning_amber_rounded,
      ),
      _ when mekan.kapali => (
        ceviri.kapali,
        GeceRenk.uyari,
        Icons.lock_outline,
      ),
      Acik.acik => (
        d!.saat == null ? ceviri.acik : ceviri.acikKapanis0(_saat(d.saat!)),
        GeceRenk.zumrut,
        Icons.circle,
      ),
      Acik.kapanmakUzere => (
        ceviri.kapanmakUzere,
        GeceRenk.altinParlak,
        Icons.circle,
      ),
      Acik.girisBitti ||
      Acik.kapali => (ceviri.suAnKapali, GeceRenk.uyari, Icons.lock_outline),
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
    this.genis = false,
  });

  final Key anahtar;
  final IconData ikon;
  final String yazi;
  final VoidCallback basildi;

  /// Bulunduğu yeri doldurur; simge yazının üstünde değil yanında durur.
  final bool genis;

  // Büyük yazıda düğme biraz genişler, yazı yine de sığmazsa küçülür;
  // böylece "Detaylar" yarıda kesilmez.
  static double _olcek(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.5);

  static double en(BuildContext context) => 64 * _olcek(context);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: genis ? null : en(context),
      height: genis ? 48 : 56 * _olcek(context),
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
          child: Flex(
            direction: genis ? Axis.horizontal : Axis.vertical,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, size: 19, color: MolaRenk.altin),
              SizedBox(width: genis ? 6 : 0, height: genis ? 0 : 2),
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
          ceviri.buradasin,
          style: kucuk?.copyWith(
            fontWeight: FontWeight.w600,
            color: MolaRenk.zumrut,
          ),
        )
      else if (m != null && yuruyusDakikasi(m) > 180)
        // Yürünemeyecek kadar uzakta dakika anlamsız; yalnız mesafe.
        Text(mesafeYazisi(m), style: kucuk)
      else if (m != null)
        Text(ceviri.m01Dk(mesafeYazisi(m), yuruyusDakikasi(m)), style: kucuk),
      Text(ceviri.m0DkGezi(mekan.gezmeSuresi), style: kucuk),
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
      // Aynı gün iki ayrı oyun varsa her biri kendi saatleriyle yazılır.
      final oyunlar = <String, List<String>>{};
      for (final x in bugunkuler) {
        oyunlar.putIfAbsent(x.oyun, () => []).add(saat(x.zaman));
      }
      final liste = [
        for (final e in oyunlar.entries) '${e.key}, ${e.value.join(', ')}',
      ].join('; ');
      final tukendi = bugunkuler.every((x) => x.tukendi);
      yazi = arapcaMi
          ? 'اليوم: $liste${tukendi ? ' (نفدت التذاكر)' : ''}'
          : dil(
              'Bugün: $liste${tukendi ? ' (biletler tükendi)' : ''}',
              'Today: $liste${tukendi ? ' (sold out)' : ''}',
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
    final muzekart = muzekartYazisi(mekan);
    final sureYazisi = mekan.gezmeSuresiDk == null
        ? ceviri.yaklasik0DkGezilirTahmini(mekan.gezmeSuresi)
        : ceviri.yaklasik0DkGezilir2(mekan.gezmeSuresi);
    Color durumRengi(Acik a) => switch (a) {
      Acik.acik => MolaRenk.zumrut,
      Acik.kapanmakUzere || Acik.girisBitti => MolaRenk.bakir,
      Acik.kapali => MolaRenk.uyari,
    };
    Widget kutu({
      Key? key,
      required IconData ikon,
      required Color ikonRengi,
      required String yazi,
      TextStyle? stil,
    }) => Container(
      key: key,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: MolaRenk.yuzeyAcik.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ikon, size: 15, color: ikonRengi),
          const SizedBox(width: 6),
          Flexible(child: Text(yazi, style: stil ?? kucuk)),
        ],
      ),
    );
    return Column(
      key: ValueKey('ziyaret-${mekan.id}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (durum != null)
                kutu(
                  key: ValueKey('saat-${mekan.id}'),
                  ikon: Icons.access_time_filled,
                  ikonRengi: durumRengi(durum.acik),
                  yazi: durum.yazi,
                  stil: kucuk?.copyWith(
                    color: durumRengi(durum.acik),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              kutu(
                ikon: Icons.schedule,
                ikonRengi: MolaRenk.altin,
                yazi: sureYazisi,
              ),
              if (muzekart != null)
                kutu(
                  ikon: Icons.card_membership_outlined,
                  ikonRengi: MolaRenk.altin,
                  yazi: muzekart,
                ),
            ],
          ),
        ),
        if (saatler?.notYazisi case final n?) satir(Icons.info_outline, n),
        if (mekan.saatBilgisiYok)
          satir(Icons.help_outline, ceviri.saatBilgisiHenuzYokGidersenKapidaki),
        if (mekan.sahneSaatiGosteriye)
          satir(
            Icons.theater_comedy_outlined,
            ceviri.kapisiGosteriSaatlerineGoreAcilirProgramina,
          ),
        if (durum != null && saatler != null && !saatler.herZaman)
          satir(
            Icons.verified_outlined,
            ceviri.saatler01(saatler.kaynak, saatler.dogrulandi),
          ),
        ..._gosteriSatirlari(satir, kucuk),
        if (sakinlikTahmini(mekan, uygulamaSaati()) case final st?) ...[
          if (st.simdiTr != null)
            satir(Icons.groups, dil(st.simdiTr!, st.simdiEn ?? st.simdiTr!)),
          satir(Icons.groups_outlined, dil(st.genelTr, st.genelEn)),
        ],
        if (mekan.ucretBiliniyor)
          satir(Icons.confirmation_number_outlined, mekan.ucretYazisi!),
        if (mekan.erisilebilirlikYazisi case final e?)
          satir(Icons.accessible, e),
        // Doğrulanmamış bilgiler tek satırda.
        if (eksikGoster && (durum == null || eksik))
          satir(
            Icons.help_outline,
            ceviri.henuzDogrulanmadi +
                [
                  if (durum == null) ceviri.acilisSaatleri,
                  if (eksik && !mekan.ucretBiliniyor) ceviri.ucret,
                  if (eksik && !mekan.erisimBiliniyor) ceviri.erisim2,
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
