import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../durum/mola_kontrol.dart';
import '../model/mekan.dart';
import '../tema.dart';
import 'mola_modu.dart';
import 'sesli_kapsul.dart';

class MekanDetayEkrani extends StatelessWidget {
  const MekanDetayEkrani({
    super.key,
    required this.mekan,
    required this.listelerim,
    required this.mola,
    this.sonrakiOneri,
    this.kapsulKurucu,
  });

  final Mekan mekan;
  final Listelerim listelerim;
  final MolaKontrol mola;
  final String? sonrakiOneri;

  /// Testte sahte oynatıcı vermek için.
  final SesKontrolKurucu? kapsulKurucu;

  void _dinle(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => kapsulKurucu == null
          ? SesliKapsulEkrani(mekan: mekan)
          : SesliKapsulEkrani(mekan: mekan, kurucu: kapsulKurucu!),
    ));
  }

  void _molaVer(BuildContext context) {
    mola.baslat(mekanAdi: mekan.ad);
    Navigator.of(context).push(MaterialPageRoute<void>(
      builder: (_) => MolaModuEkrani(mola: mola, sonrakiOneri: sonrakiOneri),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(mekan.ad)),
      body: ListenableBuilder(
        listenable: listelerim,
        builder: (context, _) {
          final favori = listelerim.favorideMi(mekan.id);
          final radar = listelerim.radardaMi(mekan.id);
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(mekan.tur.etiket,
                  style: yazi.labelLarge?.copyWith(color: MolaRenk.zumrut)),
              const SizedBox(height: 12),
              Text(mekan.hikaye, style: yazi.bodyLarge),
              if (mekan.not != null) ...[
                const SizedBox(height: 12),
                Text(mekan.not!,
                    style: yazi.bodyMedium?.copyWith(color: MolaRenk.altin)),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _dinle(context),
                      icon: const Icon(Icons.headphones),
                      label: const Text('Dinle'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => _molaVer(context),
                      icon: const Icon(Icons.local_cafe),
                      label: const Text('Burada mola ver'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => listelerim.favoriDegistir(mekan.id),
                      icon: Icon(favori ? Icons.favorite : Icons.favorite_border),
                      label: Text(favori ? 'Favoride' : 'Favorime ekle'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => listelerim.radarDegistir(mekan.id),
                      icon: Icon(radar ? Icons.radar : Icons.add_location_alt),
                      label: Text(radar ? 'Radarımda' : 'Radarıma ekle'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text('Kaynak: ${mekan.kaynak}',
                  style: yazi.bodySmall
                      ?.copyWith(color: MolaRenk.metinIkincil)),
            ],
          );
        },
      ),
    );
  }
}
