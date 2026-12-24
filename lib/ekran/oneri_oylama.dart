import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Yakındaki eksik yer önerilerine oy verme. Oylar karar vermez; öneri
/// haritaya yalnız MOLA ekibi onaylarsa girer.
class OneriOylamaEkrani extends StatefulWidget {
  const OneriOylamaEkrani({
    super.key,
    required this.sunucu,
    required this.konum,
  });

  final Sunucu sunucu;
  final LatLng konum;

  @override
  State<OneriOylamaEkrani> createState() => _OneriOylamaEkraniState();
}

class _OneriOylamaEkraniState extends State<OneriOylamaEkrani> {
  List<YerOnerisi>? _liste;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final l = await widget.sunucu.yakinOneriler(
        widget.konum.latitude,
        widget.konum.longitude,
      );
      if (mounted) {
        setState(() {
          _liste = l;
          _hata = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  Future<void> _oyla(YerOnerisi o, int deger) async {
    try {
      await widget.sunucu.oneriOyla(o.id, deger);
      await _yukle();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          content: Text(
            dil(
              'Oyun gönderilemedi; internet bağlantını kontrol et.',
              'Your vote could not be sent; check your connection.',
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    final l = _liste;
    return DesenliSayfa(
      appBar: AppBar(title: Text(dil('Yer önerileri', 'Place suggestions'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            dil(
              'Kâşiflerin yakınında önerdiği yerler. Haritada olmalı mı? '
                  'Oyun karar vermez; MOLA ekibi Kültür Kriteri\'ne bakıp '
                  'karar verirken oyları da görür.',
              'Places other explorers suggested near you. Should they be on '
                  'the map? Your vote does not decide; the MOLA team sees '
                  'the votes when it checks the Culture Criteria.',
            ),
            style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 16),
          if (_hata)
            Text(
              dil(
                'Öneriler yüklenemedi; internet bağlantını kontrol et.',
                'Suggestions could not be loaded; check your connection.',
              ),
              style: yazi.bodyMedium,
            )
          else if (l == null)
            const Center(child: CircularProgressIndicator())
          else if (l.isEmpty)
            Text(
              dil(
                'Yakınında oylanacak öneri yok.\n\n'
                    'Biri menüdeki "Eksik yer bildir" ile haritada olmayan '
                    'bir yeri önerdiğinde, o yer burada çıkar. Yakındaki '
                    'kâşifler "Olmalı" ya da "Olmamalı" diye oylar; '
                    'yeterli oy alan öneri MOLA ekibine incelemeye gider.\n\n'
                    'Gezgin rotaları, yerel anlatımlar ve şehrin şarkısı için '
                    'menüdeki "Gezginlerin paylaşımları"na bak.',
                'There are no suggestions to vote on near you.\n\n'
                    'When someone suggests a missing place with "Report a '
                    'missing place", it appears here for nearby explorers to '
                    'vote on.\n\nFor explorers\' routes, local stories and '
                    'the city song, see "Explorers\' shares" in the menu.',
              ),
              style: yazi.bodyMedium,
            )
          else
            for (final o in l)
              Card(
                key: ValueKey('oneri-${o.id}'),
                color: MolaRenk.yuzey,
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(o.ad, style: yazi.titleMedium),
                      Text(
                        mesafeYazisi(
                          metreArasi(widget.konum, LatLng(o.enlem, o.boylam)),
                        ),
                        style: soluk,
                      ),
                      const SizedBox(height: 8),
                      if (o.benim)
                        Text(
                          dil(
                            'Senin önerin · ${o.evet} olmalı, ${o.hayir} olmamalı',
                            'Your suggestion · ${o.evet} yes, ${o.hayir} no',
                          ),
                          style: soluk,
                        )
                      else
                        Row(
                          children: [
                            _OyDugmesi(
                              etiket: dil(
                                'Olmalı · ${o.evet}',
                                'Yes · ${o.evet}',
                              ),
                              simge: Icons.thumb_up_alt_outlined,
                              secili: o.oyum == 1,
                              basinca: () => _oyla(o, 1),
                            ),
                            const SizedBox(width: 10),
                            _OyDugmesi(
                              etiket: dil(
                                'Olmamalı · ${o.hayir}',
                                'No · ${o.hayir}',
                              ),
                              simge: Icons.thumb_down_alt_outlined,
                              secili: o.oyum == -1,
                              basinca: () => _oyla(o, -1),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _OyDugmesi extends StatelessWidget {
  const _OyDugmesi({
    required this.etiket,
    required this.simge,
    required this.secili,
    required this.basinca,
  });

  final String etiket;
  final IconData simge;
  final bool secili;
  final VoidCallback basinca;

  @override
  Widget build(BuildContext context) => secili
      ? FilledButton.icon(
          onPressed: basinca,
          icon: Icon(simge, size: 18),
          label: Text(etiket),
        )
      : OutlinedButton.icon(
          onPressed: basinca,
          icon: Icon(simge, size: 18),
          label: Text(etiket),
        );
}
