part of 'harita_ekrani.dart';

/// Üst satır: menü (amblem), arama ve mola düğmesi.
class _UstSerit extends StatelessWidget {
  const _UstSerit({
    required this.mola,
    required this.molaAc,
    required this.menuAc,
    required this.arama,
    this.genis = false,
  });

  final MolaKontrol mola;
  final VoidCallback molaAc;
  final VoidCallback menuAc;
  final Widget arama;

  /// Arama açıkken kutu bütün satırı kaplar.
  final bool genis;

  @override
  Widget build(BuildContext context) {
    // Arama kutusu iki durumda da aynı anahtarla aynı satırda kalır;
    // böylece genişlerken klavye kapanmaz ve yazılan silinmez.
    final kutu = Expanded(key: const ValueKey('arama-yeri'), child: arama);
    if (genis) return Row(children: [kutu]);
    return Row(
      children: [
        CamKutu(
          bulanik: false,
          dolgu: EdgeInsets.zero,
          child: Tooltip(
            message: dil('Menü', 'Menu'),
            child: InkWell(
              key: const ValueKey('menu'),
              onTap: menuAc,
              borderRadius: BorderRadius.circular(24),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(12, 12, 6, 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MolaAmblemi(boyut: 22),
                    Icon(
                      Icons.expand_more,
                      size: 16,
                      color: MolaRenk.metinIkincil,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        kutu,
        const SizedBox(width: 8),
        ListenableBuilder(
          listenable: mola,
          builder: (context, _) => CamKutu(
            bulanik: false,
            dolgu: EdgeInsets.zero,
            child: mola.calisiyor
                ? TextButton.icon(
                    key: const ValueKey('mola-sayaci'),
                    onPressed: molaAc,
                    style: TextButton.styleFrom(
                      foregroundColor: MolaRenk.bakir,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      minimumSize: const Size(0, 48),
                    ),
                    icon: const Icon(Icons.hourglass_bottom, size: 18),
                    label: Text(
                      mola.kalanYazisi,
                      semanticsLabel: dil(
                        'Mola: ${mola.kalanYazisi} kaldı',
                        'Break: ${mola.kalanYazisi} left',
                      ),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  )
                : IconButton(
                    key: const ValueKey('mola-sayaci'),
                    tooltip: dil('Mola ver', 'Take a break'),
                    onPressed: molaAc,
                    color: MolaRenk.bakir,
                    icon: const Icon(Icons.local_cafe_outlined),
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
    this.ikonRengi = MolaRenk.altin,
    this.yaziRengi = MolaRenk.metin,
    this.secili = false,
    this.acilir = false,
  });

  final Key anahtar;
  final IconData ikon;
  final Color ikonRengi;
  final Color yaziRengi;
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
          Icon(ikon, size: 16, color: ikonRengi),
          const SizedBox(width: 6),
          Text(
            yazi,
            style: TextStyle(
              color: yaziRengi,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          if (acilir) ...[
            const SizedBox(width: 2),
            const Icon(
              Icons.expand_more,
              size: 16,
              color: MolaRenk.metinIkincil,
            ),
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
  final parca = <String>[m.ad, m.tur.etiket];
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
