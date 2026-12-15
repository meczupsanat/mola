import 'package:material_ui/material_ui.dart';

import '../durum/listelerim.dart';
import '../model/mekan.dart';
import '../tema.dart';

class MekanDetayEkrani extends StatelessWidget {
  const MekanDetayEkrani({
    super.key,
    required this.mekan,
    required this.listelerim,
  });

  final Mekan mekan;
  final Listelerim listelerim;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final sesVar = mekan.sesYolu != null;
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
              FilledButton.icon(
                onPressed: sesVar ? () {} : null,
                icon: const Icon(Icons.headphones),
                label: Text(sesVar ? 'Dinle' : 'Dinle (ses kaydı yakında)'),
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
