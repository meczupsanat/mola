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
import '../servis/ucret_ozeti.dart';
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
  bool orada = false,
  required Listelerim listelerim,
  required VoidCallback kesfet,
  TestNotlari? testNotlari,
  ValueChanged<Mekan>? hikayeBitti,
  ({bool ekli, VoidCallback degistir})? durak,
}) {
  return molaPaneliAc<void>(
    context,
    tutamac: false,
    builder: (_) => _MekanPaneliKabugu(
      disBaglam: context,
      mekan: mekan,
      metre: metre,
      orada: orada,
      listelerim: listelerim,
      kesfet: kesfet,
      testNotlari: testNotlari,
      hikayeBitti: hikayeBitti,
      durak: durak,
    ),
  );
}

class _MekanPaneliKabugu extends StatelessWidget {
  const _MekanPaneliKabugu({
    required this.disBaglam,
    required this.mekan,
    required this.metre,
    required this.orada,
    required this.listelerim,
    required this.kesfet,
    this.testNotlari,
    this.hikayeBitti,
    this.durak,
  });

  /// Rota açıkken: bu yer yolun durağı mı, nasıl değişir.
  final ({bool ekli, VoidCallback degistir})? durak;

  final BuildContext disBaglam;
  final Mekan mekan;
  final double? metre;
  final bool orada;
  final Listelerim listelerim;
  final VoidCallback kesfet;
  final TestNotlari? testNotlari;
  final ValueChanged<Mekan>? hikayeBitti;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.50,
      minChildSize: 0.2,
      maxChildSize: 1,
      builder: (ctx, kaydirma) => MekanPaneli(
        mekan: mekan,
        metre: metre,
        orada: orada,
        listelerim: listelerim,
        kaydirma: kaydirma,
        testNotlari: testNotlari,
        dinle: () {
          Navigator.of(ctx).pop();
          Navigator.of(disBaglam).push(
            MaterialPageRoute<void>(
              builder: (_) => SesliKapsulEkrani(
                mekan: mekan,
                bitince: hikayeBitti == null ? null : () => hikayeBitti!(mekan),
              ),
            ),
          );
        },
        kapat: () => Navigator.of(ctx).pop(),
        durak: durak == null
            ? null
            : (
                ekli: durak!.ekli,
                degistir: () {
                  // Pencere kapanır ki yeni çizilen yol görünsün.
                  Navigator.of(ctx).pop();
                  durak!.degistir();
                },
              ),
        kesfet: () {
          Navigator.of(ctx).pop();
          kesfet();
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
    this.durak,
    required this.kesfet,
    required this.gizle,
    this.orada = false,
    this.kaydirma,
    this.testNotlari,
  });

  final Mekan mekan;
  final double? metre;

  /// Kişi gerçekten bu yerde mi (seçtiği nokta değil, kendi konumu).
  final bool orada;
  final Listelerim listelerim;
  final VoidCallback dinle;
  final VoidCallback kapat;

  /// Haritada bir rota açıksa: yeri çizili yola durak yapan düğme.
  final ({bool ekli, VoidCallback degistir})? durak;

  /// "Beni oraya götür": haritada yürüme rotasını açar.
  final VoidCallback kesfet;

  /// "Gitmek istemiyorum": noktayı haritadan kaldırır.
  final VoidCallback gizle;
  final ScrollController? kaydirma;

  final TestNotlari? testNotlari;

  /// Fotoğrafın üstünde yalnız açık/kapalı bilgisi durur (Müslüm, 30 Aralık
  /// 2026); sahibinin adı ve lisansı hemen altında yazar.
  Widget _fotografDuzeni(Widget resim, String? yazi) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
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
                resim,
                // Müslüm (30 Aralık 2026): açık ya da kapalı bilgisi sol altta.
                PositionedDirectional(
                  start: 8,
                  end: 8,
                  bottom: 8,
                  child: Align(
                    alignment: AlignmentDirectional.bottomStart,
                    child: _AcikRozeti(mekan: mekan),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      if (yazi != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 5, 22, 0),
          child: Text(
            yazi,
            key: const ValueKey('panel-kunye'),
            style: TextStyle(
              fontSize: 10.5,
              height: 1.25,
              color: MolaRenk.metinIkincil,
            ),
          ),
        ),
    ],
  );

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
                  // Kapatma düğmesi yok: pencere aşağı kayar, geri tuşu ve
                  // dışına dokunmak da kapatır. Ekran okuyucu tutamaktan
                  // kapatır.
                  PanelTutamaci(kapat: kapat),
                  switch (uygulamaSunucusu) {
                    final sunucu? => AyinKapagi(
                      mekanId: mekan.id,
                      sunucu: sunucu,
                      duzen: _fotografDuzeni,
                      yedek: MekanFotografKutusu(
                        mekan: mekan,
                        dolgu: true,
                        duzen: _fotografDuzeni,
                        yedek: _DesenliZemin(renk: renk),
                      ),
                    ),
                    null => MekanFotografKutusu(
                      mekan: mekan,
                      dolgu: true,
                      duzen: _fotografDuzeni,
                      yedek: _DesenliZemin(renk: renk),
                    ),
                  },
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(22, 4, 6, 0),
                    child: _BaslikSatiri(
                      mekan: mekan,
                      renk: renk,
                      dugmeler: [
                        _BaslikDugmesi(
                          anahtar: const ValueKey('panel-favori'),
                          ikon: favori ? Icons.favorite : Icons.favorite_border,
                          renk: favori ? MolaRenk.mercan : MolaRenk.metin,
                          ipucu: favori
                              ? ceviri.sevdiklerimde
                              : ceviri.sevdiklerimeEkle,
                          basildi: () => listelerim.favoriDegistir(mekan.id),
                        ),
                        _BaslikDugmesi(
                          anahtar: const ValueKey('panel-radar'),
                          ikon: radar ? Icons.bookmark : Icons.bookmark_border,
                          renk: radar ? MolaRenk.altin : MolaRenk.metin,
                          ipucu: radar
                              ? ceviri.gideceklerimde
                              : ceviri.gitmekIstiyorum,
                          basildi: () => listelerim.radarDegistir(mekan.id),
                        ),
                        PopupMenuButton<int>(
                          key: const ValueKey('panel-daha'),
                          tooltip: ceviri.dahaFazla,
                          style: _baslikDugmesiBicimi,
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
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 0, 22, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          mekan.ad,
                          style: yazi.headlineSmall?.copyWith(height: 1.1),
                        ),
                        const SizedBox(height: 4),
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
                        const SizedBox(height: 10),
                        MekanDetayBolumleri(
                          mekan: mekan,
                          listelerim: listelerim,
                          orada: orada,
                          saatKutusu: false,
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
                rotaDegistir:
                    durak?.degistir ?? () => listelerim.rotaDegistir(mekan.id),
                rotada: durak?.ekli ?? rotada,
                durakMi: durak != null,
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
    this.durakMi = false,
    required this.tehlikeli,
  });

  final VoidCallback gotur;
  final VoidCallback dinle;
  final VoidCallback rotaDegistir;
  final bool rotada;

  /// Haritada bir rota açık: düğme yeri Rotam listesine değil, çizili yola
  /// durak yapar.
  final bool durakMi;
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
    ikon: durakMi
        ? (rotada ? Icons.wrong_location_outlined : Icons.add_location_alt)
        : rotada
        ? Icons.playlist_add_check
        : Icons.playlist_add,
    yazi: durakMi
        ? (rotada ? ceviri.rotadanCikar : ceviri.rotayaEkle)
        : rotada
        ? ceviri.rotamda
        : ceviri.rotamaEkle,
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

/// Tür ve MOLA puanı solda; Sevdiklerim, Gitmek istiyorum ve ⋯ tam karşısında,
/// sağ kenarda (Müslüm, 30 Aralık 2026). Uzun türde tür puanın altına iner;
/// puan hiçbir telefonda alta inmez. Yerin adı bütün satırı kullanır.
/// Çok büyük yazıda düğmeler kendi satırına geçer.
class _BaslikSatiri extends StatelessWidget {
  const _BaslikSatiri({
    required this.mekan,
    required this.renk,
    required this.dugmeler,
  });

  final Mekan mekan;
  final Color renk;
  final List<Widget> dugmeler;

  @override
  Widget build(BuildContext context) {
    // Sığarsa tür ve puan yan yana; sığmazsa puan üstte, tür altında.
    final sol = OverflowBar(
      spacing: 7,
      overflowSpacing: 4,
      overflowDirection: VerticalDirection.up,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(turIkonu(mekan.tur), size: 15, color: renk),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                buyukHarf(turYazisi(mekan)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: renk,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  fontSize: 11.5,
                ),
              ),
            ),
          ],
        ),
        MolaPuanRozeti(mekan: mekan),
      ],
    );
    final sag = Row(mainAxisSize: MainAxisSize.min, children: dugmeler);
    return LayoutBuilder(
      builder: (context, k) {
        final kalan = k.maxWidth - _baslikDugmesiEni * dugmeler.length;
        if (kalan < MediaQuery.textScalerOf(context).scale(11.5) * 11) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 6),
              sol,
              Align(alignment: AlignmentDirectional.centerEnd, child: sag),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                // Puanın ortası 48 piksellik düğmelerin ortasına gelir.
                padding: const EdgeInsets.only(top: 9, bottom: 6),
                child: sol,
              ),
            ),
            sag,
          ],
        );
      },
    );
  }
}

/// Kalp, yer imi ve ⋯ yan yana sık durur (Müslüm, 30 Aralık 2026): böylece
/// tür ile puan dar telefonda da tek satıra sığar. Boyu 48 piksel kalır.
const _baslikDugmesiEni = 30.0;
final _baslikDugmesiBicimi = IconButton.styleFrom(
  padding: EdgeInsets.zero,
  minimumSize: const Size(_baslikDugmesiEni, 48),
  fixedSize: const Size(_baslikDugmesiEni, 48),
  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
);

class _BaslikDugmesi extends StatelessWidget {
  const _BaslikDugmesi({
    required this.anahtar,
    required this.ikon,
    required this.renk,
    required this.ipucu,
    required this.basildi,
  });

  final Key anahtar;
  final IconData ikon;
  final Color renk;
  final String ipucu;
  final VoidCallback basildi;

  @override
  Widget build(BuildContext context) => IconButton(
    key: anahtar,
    tooltip: ipucu,
    onPressed: basildi,
    style: _baslikDugmesiBicimi,
    icon: Icon(ikon, size: 23, color: renk),
  );
}

/// Fotoğrafın sol altındaki açık/kapalı bilgisi. Koyu şeridin üstünde
/// durduğu için renkleri gece paletindendir; bembeyaz fotoğrafta da okunur.
/// Saati bilinmeyen yerde bunu söyler, uydurmaz.
class _AcikRozeti extends StatelessWidget {
  const _AcikRozeti({required this.mekan});

  final Mekan mekan;

  @override
  Widget build(BuildContext context) {
    final d = mekan.kapali ? null : mekan.saatler?.durum(uygulamaSaati());
    if (d == null && !mekan.kapali && mekan.sahneSaatiGosteriye) {
      return const SizedBox.shrink();
    }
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
      Acik.acik => (d!.yazi, GeceRenk.zumrut, Icons.access_time_filled),
      Acik.kapanmakUzere || Acik.girisBitti => (
        d!.yazi,
        GeceRenk.altinParlak,
        Icons.access_time_filled,
      ),
      Acik.kapali => (d!.yazi, GeceRenk.uyari, Icons.access_time_filled),
      null => (
        ceviri.saatiBilinmiyor,
        GeceRenk.metin,
        Icons.access_time_filled,
      ),
    };
    return Container(
      key: const ValueKey('panel-acik-rozeti'),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: FotografYazisi.serit,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 13, color: renk),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              yazi,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: renk,
                fontSize: 12,
                height: 1.25,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
      // MOLA puanı başlıktaki tür satırında, saat ve gezi süresi alttaki
      // çerçevelerde durur.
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
        Text(
          '${mesafeYazisi(m)} · ${dakikaYazisi(yuruyusDakikasi(m))}',
          style: kucuk,
        ),
    ];
    if (parcalar.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 10,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: parcalar,
    );
  }
}

/// Saat, gezi süresi, ücret ve Müzekart: her yerde aynı sırada, küçük
/// çerçevelerde (Müslüm, 30 Aralık 2026). Bilinmeyen saat ve ücret de
/// çerçevede "bilinmiyor" diye yazar; saat uydurulmaz.
class ZiyaretKutulari extends StatelessWidget {
  const ZiyaretKutulari({super.key, required this.mekan, this.saat = true});

  final Mekan mekan;

  /// Açık/kapalı bilgisi fotoğrafın üstündeyse burada tekrar yazmaz.
  final bool saat;

  @override
  Widget build(BuildContext context) {
    final kucuk = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: MolaRenk.metinIkincil, height: 1.35);
    Widget kutu(
      IconData ikon,
      Color ikonRengi,
      String yazi, {
      Key? key,
      bool vurgulu = false,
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
          Flexible(
            child: Text(
              yazi,
              style: vurgulu
                  ? kucuk?.copyWith(
                      color: ikonRengi,
                      fontWeight: FontWeight.w600,
                    )
                  : kucuk,
            ),
          ),
        ],
      ),
    );

    final girilmez = mekan.kapali || mekan.tehlikeli;
    final durum = girilmez ? null : mekan.saatler?.durum(uygulamaSaati());
    final ucret = mekan.ucretYazisi;
    // Lokantada, atölyede ve çarşıda giriş ücreti beklenmez.
    final ucretBeklenir =
        !girilmez && !mekan.tur.isletmeMi && mekan.tur != MekanTuru.carsiPazar;
    return Wrap(
      key: ValueKey('ziyaret-kutulari-${mekan.id}'),
      spacing: 8,
      runSpacing: 8,
      children: [
        if (!saat)
          ...const <Widget>[]
        else if (girilmez)
          kutu(
            mekan.tehlikeli ? Icons.warning_amber_rounded : Icons.lock_outline,
            MolaRenk.uyari,
            mekan.tehlikeli ? ceviri.tehlikeli : ceviri.kapali,
            key: ValueKey('girilmez-${mekan.id}'),
            vurgulu: true,
          )
        else if (durum != null)
          kutu(
            Icons.access_time_filled,
            switch (durum.acik) {
              Acik.acik => MolaRenk.zumrut,
              Acik.kapanmakUzere || Acik.girisBitti => MolaRenk.bakir,
              Acik.kapali => MolaRenk.uyari,
            },
            durum.yazi,
            key: ValueKey('saat-${mekan.id}'),
            vurgulu: true,
          )
        else if (!mekan.sahneSaatiGosteriye)
          kutu(
            Icons.access_time_filled,
            MolaRenk.metinIkincil,
            ceviri.saatiBilinmiyor,
          ),
        if (!girilmez)
          kutu(
            Icons.schedule,
            MolaRenk.altin,
            ceviri.m0DkGezi(mekan.gezmeSuresi),
          ),
        if (ucret != null)
          kutu(
            Icons.confirmation_number_outlined,
            MolaRenk.altin,
            ucretOzeti(ucret).$1,
          )
        else if (ucretBeklenir)
          kutu(
            Icons.confirmation_number_outlined,
            MolaRenk.metinIkincil,
            ceviri.ucretiBilinmiyor,
          ),
        if (muzekartYazisi(mekan) case final m?)
          kutu(Icons.card_membership_outlined, MolaRenk.altin, m),
      ],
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
    this.kutular = true,
  });

  /// Çerçeveler ayrı yerde gösteriliyorsa yalnız ayrıntı satırları çıkar.
  final bool kutular;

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
    final saatler = mekan.saatler;
    final durum = mekan.kapali ? null : saatler?.durum(uygulamaSaati());
    final ucret = mekan.ucretYazisi;
    final ucretAyrinti = ucret == null ? null : ucretOzeti(ucret).$2;
    return Column(
      key: ValueKey('ziyaret-${mekan.id}'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (kutular)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ZiyaretKutulari(mekan: mekan),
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
        if (mekan.kapali ? null : sakinlikTahmini(mekan, uygulamaSaati())
            case final st?) ...[
          if (st.simdiTr != null)
            satir(Icons.groups, dil(st.simdiTr!, st.simdiEn ?? st.simdiTr!)),
          satir(Icons.groups_outlined, dil(st.genelTr, st.genelEn)),
        ],
        if (ucretAyrinti != null)
          satir(
            Icons.confirmation_number_outlined,
            ceviri.ucret0(ucretAyrinti),
          ),
        if (mekan.erisilebilirlikYazisi case final e?)
          satir(Icons.accessible, e),
        // Bilinmeyen saat ve ücret çerçevede yazar; burada yalnız erişim.
        if (eksikGoster && !mekan.erisimBiliniyor)
          satir(Icons.help_outline, ceviri.henuzDogrulanmadi + ceviri.erisim2),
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
