part of 'harita_ekrani.dart';

/// Dönüş için simge.
IconData donusIkonu(YolAdimi? a) {
  if (a == null || a.varisMi) return Icons.flag;
  if (a.vapurMu) return Icons.directions_boat;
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

/// Bundan uzun yolda araba ve toplu taşıma öne çıkarılır.
const uzunYolMetresi = 8000.0;

/// Kuş uçuşu bundan uzak yere uygulama içinde yol aranmaz (yol geçidinin
/// sınırı da bu); toplu taşıma ve araba önerilir.
const enUzakRotaMetresi = 40000.0;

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
      dolgu: const EdgeInsetsDirectional.fromSTEB(16, 12, 4, 12),
      child: Row(
        children: [
          Icon(Icons.place, color: MolaRenk.bakir, size: 30),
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
                    if (m != null) ceviri.kusUcusu0(mesafeYazisi(m)),
                  ].join(' · '),
                  style: TextStyle(color: MolaRenk.metinIkincil),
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
            label: Text(ceviri.yolTarifi),
          ),
          IconButton(
            tooltip: ceviri.adresiKapat,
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

/// Deneme notlarımdan açılan hız ölçümü; kapalıyken yer tutmaz.
class _HizYazisi extends StatelessWidget {
  const _HizYazisi();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: hizOlcer,
    builder: (context, _) => !hizOlcer.acik
        ? const SizedBox.shrink()
        : DecoratedBox(
            key: const ValueKey('hiz-yazisi'),
            decoration: BoxDecoration(
              color: GeceRenk.zemin.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Text(
                  hizOlcer.yazi,
                  style: TextStyle(fontSize: 12, color: GeceRenk.metin),
                ),
              ),
            ),
          ),
  );
}
