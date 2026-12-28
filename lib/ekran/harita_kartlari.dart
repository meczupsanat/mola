part of 'harita_ekrani.dart';

/// Dönüş için simge.
IconData donusIkonu(YolAdimi? a) {
  if (a == null || a.varisMi) return Icons.flag;
  return switch (a.yon) {
    'left' => Icons.turn_left,
    'right' => Icons.turn_right,
    'slight left' => Icons.turn_slight_left,
    'slight right' => Icons.turn_slight_right,
    'sharp left' => Icons.turn_sharp_left,
    'sharp right' => Icons.turn_sharp_right,
    'uturn' => Icons.u_turn_left,
    _ => Icons.straight,
  };
}

/// Yol tarifi açıkken alttaki kart: sıradaki dönüş, kalan yol ve
/// yaklaşılan MOLA yerleri.
class _TarifKarti extends StatelessWidget {
  const _TarifKarti({
    required this.hedef,
    required this.tarif,
    required this.kalanMetre,
    required this.yakindakiler,
    required this.yakindakiSec,
    required this.bitir,
  });

  final RotaHedefi hedef;
  final YolTarifi tarif;
  final double? kalanMetre;
  final List<Mekan> yakindakiler;
  final ValueChanged<Mekan> yakindakiSec;
  final VoidCallback bitir;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final a = tarif.siradaki;
    final donuseKalan = tarif.kalanMetre;
    final komut = a == null || a.komut.isEmpty
        ? dil('${hedef.ad} yönünde ilerle', 'Head towards ${hedef.ad}')
        : a.komut;
    return CamKutu(
      key: const ValueKey('tarif-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(donusIkonu(a), color: MolaRenk.altin, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (donuseKalan != null)
                      Text(
                        mesafeYazisi(donuseKalan),
                        key: const ValueKey('tarif-donuse-kalan'),
                        style: yazi.titleLarge?.copyWith(
                          color: MolaRenk.altin,
                          fontSize: 24,
                        ),
                      ),
                    Text(
                      komut,
                      key: const ValueKey('tarif-komut'),
                      style: yazi.titleMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            kalanMetre == null
                ? hedef.ad
                : dil(
                    '${hedef.ad} · ${mesafeYazisi(kalanMetre!)} kaldı',
                    '${hedef.ad} · ${mesafeYazisi(kalanMetre!)} to go',
                  ),
            key: const ValueKey('tarif-kalan'),
            style: const TextStyle(color: MolaRenk.metinIkincil),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (yakindakiler.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              dil('Hemen yanında:', 'Right next to you:'),
              style: const TextStyle(color: MolaRenk.altin),
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final m in yakindakiler)
                  ActionChip(
                    key: ValueKey('tarif-yakin-${m.id}'),
                    visualDensity: VisualDensity.compact,
                    side: const BorderSide(color: MolaRenk.altin),
                    avatar: Icon(
                      turIkonu(m.tur),
                      size: 16,
                      color: turRengi(m.tur),
                    ),
                    label: Text(m.ad),
                    onPressed: () => yakindakiSec(m),
                  ),
              ],
            ),
          ],
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              key: const ValueKey('tarifi-bitir'),
              onPressed: bitir,
              icon: const Icon(Icons.close, size: 18),
              label: Text(dil('Tarifi bitir', 'End directions')),
            ),
          ),
        ],
      ),
    );
  }
}

class _RotaKarti extends StatelessWidget {
  const _RotaKarti({
    required this.hedef,
    required this.kusUcusu,
    required this.yol,
    required this.araniyor,
    required this.ulasim,
    required this.ulasimSec,
    required this.yolUstu,
    required this.yolUstuSec,
    required this.disHaritaya,
    required this.varisBekleniyor,
    required this.kapat,
    this.durakBilgisi,
    this.sonrakiDurak,
    this.uzunOneri = false,
    this.yolaCik,
    this.yolNotu,
    this.aydinlatma,
    this.rotamiGonder,
  });

  /// Akşam ve gece: yolun aydınlatma özeti; gündüz ya da bilinmiyorsa boş.
  final String? aydinlatma;

  /// Hedefi ve tahmini varış saatini birine gönderir.
  final VoidCallback? rotamiGonder;

  /// "Yol boyunca 4 oturacak yer ve 1 tuvalet"; bilinmiyorsa boş.
  final String? yolNotu;

  /// Dönüş dönüş yol tarifini başlatır; yol bulunmadıysa boştur.
  final VoidCallback? yolaCik;

  /// Hedef uzak: önce toplu taşıma önerilir, yürüme yolu aranmadı.
  final bool uzunOneri;

  /// Rotam yürünüyorsa "Rotam · durak 2/5".
  final String? durakBilgisi;

  /// Şu anki durağı atlayıp sıradakine geçer; son duraksa boş.
  final VoidCallback? sonrakiDurak;
  final RotaHedefi hedef;

  /// Rotanın yakınından geçtiği MOLA yerleri, yoldaki sırasıyla.
  final List<Mekan> yolUstu;
  final ValueChanged<Mekan> yolUstuSec;

  /// Araba ve toplu taşıma; boşsa düğmeler görünmez.
  final ValueChanged<DisUlasim>? disHaritaya;

  /// Kullanıcı başka uygulamayla gidiyor; varınca MOLA haber verecek.
  final bool varisBekleniyor;
  final double kusUcusu;
  final Yol? yol;
  final bool araniyor;
  final UlasimTuru ulasim;

  /// Boşsa yol servisi yoktur; yalnız kuş uçuşu yürüyüş gösterilir.
  final ValueChanged<UlasimTuru>? ulasimSec;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final y = yol;
    final String bilgi;
    if (y != null) {
      bilgi = dil(
        '${mesafeYazisi(y.metre)} · yaklaşık ${y.dakika} dk '
            '${ulasim.kisa}',
        '${mesafeYazisi(y.metre)} · about ${y.dakika} min ${ulasim.kisa}',
      );
    } else if (araniyor) {
      bilgi = dil('Yol aranıyor…', 'Finding a route…');
    } else if (uzunOneri) {
      bilgi = dil(
        'Kuş uçuşu ${mesafeYazisi(kusUcusu)} · yürümek için uzun bir yol',
        '${mesafeYazisi(kusUcusu)} as the crow flies · a long way to walk',
      );
    } else {
      bilgi = dil(
        'Kuş uçuşu ${mesafeYazisi(kusUcusu)} · yaklaşık '
            '${yuruyusDakikasi(kusUcusu)} dk yürüme',
        '${mesafeYazisi(kusUcusu)} as the crow flies · about ${yuruyusDakikasi(kusUcusu)} min walk',
      );
    }
    return CamKutu(
      key: const ValueKey('rota-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                uzunOneri ? Icons.directions_bus : ulasimIkonu(ulasim),
                color: MolaRenk.altin,
                size: 30,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (durakBilgisi != null)
                      Text(
                        durakBilgisi!,
                        key: const ValueKey('durak-bilgisi'),
                        style: const TextStyle(color: MolaRenk.altin),
                      ),
                    Text(
                      dil('Rota: ${hedef.ad}', 'Route: ${hedef.ad}'),
                      style: yazi.titleLarge?.copyWith(fontSize: 22),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      bilgi,
                      key: const ValueKey('rota-bilgi'),
                      style: const TextStyle(color: MolaRenk.metinIkincil),
                    ),
                    if (y?.yokus case final yk?)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          children: [
                            Icon(
                              yk.duzMu
                                  ? Icons.trending_flat
                                  : Icons.trending_up,
                              size: 16,
                              color: yk.duzMu
                                  ? MolaRenk.zumrut
                                  : MolaRenk.bakir,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                yk.yazi,
                                key: const ValueKey('rota-yokus'),
                                style: TextStyle(
                                  color: yk.duzMu
                                      ? MolaRenk.zumrut
                                      : MolaRenk.bakir,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (y?.basamaksizDogrulanamadi ?? false)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.stairs,
                              size: 16,
                              color: MolaRenk.uyari,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                dil(
                                  'Basamaksız yol şu an bulunamadı; bu yolda basamak olabilir.',
                                  'No step-free path could be found right now; this path may have steps.',
                                ),
                                key: const ValueKey('rota-basamak-uyari'),
                                style: const TextStyle(
                                  color: MolaRenk.uyari,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (y?.zemin case final z?)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          children: [
                            Icon(
                              z.temizMi ? Icons.accessible : Icons.stairs,
                              size: 16,
                              color: z.temizMi
                                  ? MolaRenk.zumrut
                                  : MolaRenk.bakir,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                z.yazi,
                                key: const ValueKey('rota-zemin'),
                                style: TextStyle(
                                  color: z.temizMi
                                      ? MolaRenk.zumrut
                                      : MolaRenk.bakir,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (aydinlatma case final a?)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.light_outlined,
                              size: 16,
                              color: MolaRenk.altinSoluk,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                a,
                                key: const ValueKey('rota-aydinlatma'),
                                style: const TextStyle(
                                  color: MolaRenk.altinSoluk,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (yolNotu case final n?)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.event_seat_outlined,
                              size: 16,
                              color: MolaRenk.metinIkincil,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                n,
                                key: const ValueKey('rota-yol-notu'),
                                style: const TextStyle(
                                  color: MolaRenk.metinIkincil,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: dil('Rotayı kapat', 'Close route'),
                icon: const Icon(Icons.close),
                onPressed: kapat,
              ),
            ],
          ),
          if (yolaCik != null && !uzunOneri) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      key: const ValueKey('yola-cik'),
                      style: _inceDugme,
                      onPressed: yolaCik,
                      icon: const Icon(Icons.navigation, size: 18),
                      label: Text(dil('Yola çık', 'Start')),
                    ),
                  ),
                  if (rotamiGonder != null) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const ValueKey('rotami-gonder'),
                        style: _inceDugme,
                        onPressed: rotamiGonder,
                        icon: const Icon(Icons.send_outlined, size: 18),
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(dil('Rotamı gönder', 'Send my route')),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          if (ulasimSec != null) ...[
            const SizedBox(height: 6),
            // Üç seçenek tek sırada, küçük (Müslüm, 25 Aralık).
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  for (final t in UlasimTuru.values) ...[
                    if (t != UlasimTuru.values.first) const SizedBox(width: 6),
                    Expanded(
                      child: _KucukSecim(
                        anahtar: ValueKey('ulasim-${t.name}'),
                        ikon: ulasimIkonu(t),
                        yazi: t.etiket,
                        secili: !uzunOneri && ulasim == t,
                        onTap: () => ulasimSec!(t),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
          if (yolUstu.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              yolUstu.length == 1
                  ? dil(
                      'Yol üstünde bir MOLA yeri var:',
                      'There is a MOLA place on the way:',
                    )
                  : dil(
                      'Yol üstünde ${yolUstu.length} MOLA yeri var:',
                      'There are ${yolUstu.length} MOLA places on the way:',
                    ),
              key: const ValueKey('yol-ustu'),
              style: const TextStyle(color: MolaRenk.altin),
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final m in yolUstu)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        key: ValueKey('yol-ustu-${m.id}'),
                        visualDensity: VisualDensity.compact,
                        avatar: Icon(
                          turIkonu(m.tur),
                          size: 16,
                          color: turRengi(m.tur),
                        ),
                        label: Text(m.ad),
                        onPressed: () => yolUstuSec(m),
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (disHaritaya != null && uzunOneri) ...[
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: FilledButton.icon(
                key: const ValueKey('uzun-toplu'),
                onPressed: () => disHaritaya!(DisUlasim.toplu),
                icon: const Icon(Icons.directions_bus),
                label: Text(
                  dil('Toplu taşımayla git', 'Go by public transport'),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('uzun-araba'),
                onPressed: () => disHaritaya!(DisUlasim.araba),
                icon: const Icon(Icons.directions_car, size: 18),
                label: Text(dil('Arabayla git', 'Go by car')),
              ),
            ),
          ] else if (disHaritaya != null) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  (y?.metre ?? kusUcusu) > uzunYolMetresi
                      ? dil(
                          'Bu yol ${ulasim.kisa} için uzun. Daha hızlı:',
                          'This is a long way. Faster:',
                        )
                      : dil('Uzun yol için:', 'For longer trips:'),
                  key: const ValueKey('uzun-yol'),
                  style: TextStyle(
                    color: (y?.metre ?? kusUcusu) > uzunYolMetresi
                        ? MolaRenk.altin
                        : MolaRenk.metinIkincil,
                  ),
                ),
                for (final t in DisUlasim.values)
                  OutlinedButton.icon(
                    key: ValueKey('dis-${t.name}'),
                    style: _kucukDugme,
                    onPressed: () => disHaritaya!(t),
                    icon: Icon(
                      t == DisUlasim.toplu
                          ? Icons.directions_bus
                          : Icons.directions_car,
                      size: 16,
                    ),
                    label: Text(t.etiket),
                  ),
              ],
            ),
          ],
          if (sonrakiDurak != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('sonraki-durak'),
                onPressed: sonrakiDurak,
                icon: const Icon(Icons.skip_next),
                label: Text(dil('Bu durağı atla', 'Skip this stop')),
              ),
            ),
          if (varisBekleniyor) ...[
            const SizedBox(height: 6),
            Text(
              dil(
                'Varınca MOLA sana haber verecek.',
                'MOLA will let you know when you arrive.',
              ),
              key: ValueKey('varis-bekleniyor'),
              style: TextStyle(color: MolaRenk.metinIkincil),
            ),
          ],
        ],
      ),
    );
  }
}

/// Bundan uzun yolda araba ve toplu taşıma öne çıkarılır.
const uzunYolMetresi = 8000.0;

IconData ulasimIkonu(UlasimTuru t) => switch (t) {
  UlasimTuru.yuruyus => Icons.directions_walk,
  UlasimTuru.bisiklet => Icons.directions_bike,
  UlasimTuru.scooter => Icons.electric_scooter,
};

/// Arama sonuçlarından seçilen adresin kartı.
class _AdresKarti extends StatelessWidget {
  const _AdresKarti({
    required this.adres,
    required this.metre,
    required this.yolTarifi,
    required this.kapat,
  });
  final Adres adres;
  final double? metre;
  final VoidCallback yolTarifi;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final m = metre;
    return CamKutu(
      key: const ValueKey('adres-karti'),
      dolgu: const EdgeInsets.fromLTRB(16, 12, 4, 12),
      child: Row(
        children: [
          const Icon(Icons.place, color: MolaRenk.bakir, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  adres.ad,
                  style: yazi.titleLarge?.copyWith(fontSize: 22),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  [
                    if (adres.ayrinti.isNotEmpty) adres.ayrinti,
                    if (m != null)
                      dil(
                        'kuş uçuşu ${mesafeYazisi(m)}',
                        '${mesafeYazisi(m)} as the crow flies',
                      ),
                  ].join(' · '),
                  style: const TextStyle(color: MolaRenk.metinIkincil),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          TextButton.icon(
            key: const ValueKey('yol-tarifi'),
            onPressed: yolTarifi,
            icon: const Icon(Icons.directions),
            label: Text(dil('Yol tarifi', 'Directions')),
          ),
          IconButton(
            tooltip: dil('Adresi kapat', 'Close address'),
            icon: const Icon(Icons.close),
            onPressed: kapat,
          ),
        ],
      ),
    );
  }
}

/// Rota kartındaki ana düğmeler: okunur yazı, rahat basılan yükseklik,
/// gereksiz iç boşluk yok (Müslüm, 25 Aralık: "daha doğru boyutlandır").
final ButtonStyle _inceDugme = ButtonStyle(
  minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
  padding: const WidgetStatePropertyAll(
    EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  ),
);

/// Toplu taşıma ve araba: "Uzun yol için" yanında, yan yana.
final ButtonStyle _kucukDugme = ButtonStyle(
  minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
  padding: const WidgetStatePropertyAll(
    EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  ),
);

/// Ulaşım türü seçimi: üçü tek sıraya sığar, yazı okunur, basması rahat.
class _KucukSecim extends StatelessWidget {
  const _KucukSecim({
    required this.anahtar,
    required this.ikon,
    required this.yazi,
    required this.secili,
    required this.onTap,
  });

  final Key anahtar;
  final IconData ikon;
  final String yazi;
  final bool secili;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: secili,
      child: Material(
        color: secili
            ? MolaRenk.zumrut.withValues(alpha: 0.28)
            : Colors.transparent,
        shape: StadiumBorder(
          side: BorderSide(
            color: secili
                ? MolaRenk.zumrut
                : MolaRenk.altin.withValues(alpha: 0.5),
          ),
        ),
        child: InkWell(
          key: anahtar,
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(ikon, size: 17, color: MolaRenk.metin),
                  const SizedBox(width: 6),
                  Text(
                    yazi,
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: MolaRenk.metin,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
