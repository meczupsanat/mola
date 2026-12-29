part of 'harita_ekrani.dart';

/// Üst satır: menü (amblem) ve arama.
class _UstSerit extends StatelessWidget {
  const _UstSerit({required this.arama, this.genis = false});

  final Widget arama;

  /// Arama açıkken kutu bütün satırı kaplar.
  final bool genis;

  @override
  Widget build(BuildContext context) {
    // Arama kutusu iki durumda da aynı anahtarla aynı satırda kalır;
    // böylece genişlerken klavye kapanmaz ve yazılan silinmez.
    final kutu = Expanded(key: const ValueKey('arama-yeri'), child: arama);
    // MOLA, arama çubuğunun sağında; dokununca menü açılır (Müslüm,
    // 28 Aralık 2026: "Liste yazısı yerine Mola").
    return Row(children: [kutu]);
  }
}

/// Arama çubuğunun sağındaki MOLA yazısı: menüyü açar.
class _MenuDugmesi extends StatelessWidget {
  const _MenuDugmesi({required this.menuAc});

  final VoidCallback menuAc;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 1,
          height: 22,
          color: MolaRenk.altin.withValues(alpha: 0.35),
        ),
        Tooltip(
          message: dil('Menü', 'Menu'),
          child: InkWell(
            key: const ValueKey('menu'),
            onTap: menuAc,
            borderRadius: BorderRadius.circular(20),
            // Büyük yazıda satır taşmasın; ad ve işaret yine okunur.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 11,
                ),
                child: Semantics(
                  label: dil('Menü', 'Menu'),
                  button: true,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MolaAmblemi(boyut: 18),
                      const SizedBox(width: 4),
                      Icon(Icons.menu, size: 16, color: MolaRenk.metin),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// İkinci satırdaki küçük düğme.
class _Hap extends StatelessWidget {
  const _Hap({
    required this.anahtar,
    required this.ikon,
    required this.yazi,
    required this.onTap,
    this.ikonRengi,
    this.yaziRengi,
    this.secili = false,
    this.acilir = false,
  });

  final Key anahtar;
  final IconData ikon;
  final Color? ikonRengi;
  final Color? yaziRengi;
  final String yazi;
  final bool secili;
  final bool acilir;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final kutu = CamKutu(
      bulanik: false,
      dolgu: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(ikon, size: 16, color: ikonRengi ?? MolaRenk.altin),
          const SizedBox(width: 6),
          Text(
            yazi,
            style: TextStyle(
              color: yaziRengi ?? MolaRenk.metin,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (acilir) ...[
            const SizedBox(width: 2),
            Icon(Icons.expand_more, size: 16, color: MolaRenk.metinIkincil),
          ],
        ],
      ),
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: anahtar,
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: secili
            ? DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: MolaRenk.altin, width: 1.2),
                ),
                child: kutu,
              )
            : kutu,
      ),
    );
  }
}

/// Hava hapı: hissedilen sıcaklık ve en zayıf durumun rengi. Hava kötüyse
/// uyarı ikonu çıkar; ayrıntı dokununca açılır.
class _HavaHapi extends StatelessWidget {
  const _HavaHapi({required this.hava, required this.onTap});

  final HavaSaati hava;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = anlikDurum(hava);
    final enKotu = [
      d.yuruyus,
      d.bisiklet,
      d.kesif,
    ].reduce((a, b) => a.index >= b.index ? a : b);
    final renk = HavaSeridi.renk(enKotu);
    return Semantics(
      label: dil(
        'Hava ${hava.hissedilen.round()} derece hissediliyor. '
            'Yürüyüş ${d.yuruyus.etiket}, bisiklet ${d.bisiklet.etiket}, '
            'keşif ${d.kesif.etiket}.',
        'Feels like ${hava.hissedilen.round()} degrees. '
            'Walking ${d.yuruyus.etiket}, cycling ${d.bisiklet.etiket}, '
            'exploring ${d.kesif.etiket}.',
      ),
      button: true,
      excludeSemantics: true,
      child: _Hap(
        anahtar: const ValueKey('hava-seridi'),
        ikon: enKotu == Uygunluk.kotu
            ? Icons.warning_amber_rounded
            : enKotu == Uygunluk.sinirli
            ? Icons.info_outline
            : Icons.wb_sunny_outlined,
        ikonRengi: renk,
        yaziRengi: enKotu == Uygunluk.iyi ? MolaRenk.metin : renk,
        yazi: '${hava.hissedilen.round()}° · ${enKotu.etiket}',
        onTap: onTap,
      ),
    );
  }
}

class _CipSirasi extends StatelessWidget {
  const _CipSirasi({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final c in children)
            Padding(padding: const EdgeInsets.only(right: 6), child: c),
        ],
      ),
    );
  }
}

/// Rotam'da durak varken görünen, dokununca Rotam'ı açan düğme.
/// Ekran okuyucunun bir pin için söylediği cümle.
String pinEtiketi(YakinMekan y, {int digerSayisi = 0, bool ugrandi = false}) {
  final m = y.mekan;
  final parca = <String>[m.ad, turYazisi(m)];
  if (y.metre >= 0) {
    parca.add(
      dil('${mesafeYazisi(y.metre)} uzakta', '${mesafeYazisi(y.metre)} away'),
    );
  }
  if (m.kapali || m.saatler?.durum(uygulamaSaati())?.acik == Acik.kapali) {
    parca.add(dil('şu an kapalı', 'closed right now'));
  }
  if (ugrandi) parca.add(dil('uğradın', 'visited'));
  if (digerSayisi > 0) {
    parca.add(
      dil(
        'yanında $digerSayisi yer daha',
        '${sayili(digerSayisi, 'more place')} next to it',
      ),
    );
  }
  return parca.join(', ');
}

/// Anlık hava şeridi: sıcaklık ve yürüyüş, bisiklet, keşif için durum.
class HavaSeridi extends StatelessWidget {
  const HavaSeridi({super.key, required this.hava});

  final HavaSaati hava;

  static Color renk(Uygunluk u) => switch (u) {
    Uygunluk.iyi => MolaRenk.zumrut,
    Uygunluk.sinirli => MolaRenk.altin,
    Uygunluk.kotu => MolaRenk.uyari,
  };

  @override
  Widget build(BuildContext context) {
    final d = anlikDurum(hava);
    Widget parca(IconData ikon, Uygunluk u, String ad) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, size: 16, color: renk(u)),
        const SizedBox(width: 2),
        Text(
          u.etiket,
          key: ValueKey('hava-$ad-${u.name}'),
          style: TextStyle(color: renk(u), fontSize: 12.5),
        ),
      ],
    );
    return Semantics(
      label: dil(
        'Hava ${hava.hissedilen.round()} derece hissediliyor. '
            'Yürüyüş ${d.yuruyus.etiket}, bisiklet ${d.bisiklet.etiket}, '
            'keşif ${d.kesif.etiket}.',
        'Feels like ${hava.hissedilen.round()} degrees. '
            'Walking ${d.yuruyus.etiket}, cycling ${d.bisiklet.etiket}, '
            'exploring ${d.kesif.etiket}.',
      ),
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${hava.hissedilen.round()}°',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 8),
            parca(Icons.directions_walk, d.yuruyus, 'yuruyus'),
            const SizedBox(width: 8),
            parca(Icons.directions_bike, d.bisiklet, 'bisiklet'),
            const SizedBox(width: 8),
            parca(Icons.explore_outlined, d.kesif, 'kesif'),
          ],
        ),
      ),
    );
  }
}
