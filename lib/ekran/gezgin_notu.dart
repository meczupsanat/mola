import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../dil.dart';
import '../tema.dart';
import '../veri/gezgin_notlari.dart';
import '../veri/yer_sarkilari.dart';

/// Yerin hikâyesinin başında bir gezginin bu yer hakkındaki sözü.
class GezginNotuKutusu extends StatelessWidget {
  const GezginNotuKutusu({super.key, required this.not});

  final GezginNotu not;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    return Container(
      key: const ValueKey('gezgin-notu'),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(14, 10, 12, 10),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: MolaRenk.altin, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(dil('Gezgin notu', 'Traveller\'s note'), style: soluk),
          const SizedBox(height: 4),
          Text(
            not.metin,
            style: yazi.bodyLarge?.copyWith(
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          Text('— ${not.imza}', style: soluk),
          Semantics(
            link: true,
            child: InkWell(
              onTap: () => launchUrl(
                Uri.parse(not.kaynakAdres),
                mode: LaunchMode.externalApplication,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  dil('Kaynak: ${not.kaynakAd}', 'Source: ${not.kaynakAd}'),
                  style: soluk?.copyWith(
                    color: MolaRenk.altin,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Yer ya da semt için söylenmiş şarkı: adı, kimin olduğu, kısa not, kaynak.
class YerSarkisiKutusu extends StatelessWidget {
  const YerSarkisiKutusu({super.key, required this.sarki});

  final YerSarkisi sarki;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    return Container(
      key: const ValueKey('yer-sarkisi'),
      padding: const EdgeInsets.fromLTRB(14, 10, 12, 10),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: MolaRenk.bakir, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.music_note, size: 16, color: MolaRenk.bakir),
              const SizedBox(width: 6),
              Text(
                dil('Bu yerin şarkısı', 'A song of this place'),
                style: soluk,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(sarki.ad, style: yazi.titleMedium),
          Text(sarki.kim, style: soluk),
          const SizedBox(height: 4),
          Text(sarki.aciklama, style: yazi.bodyMedium),
          Semantics(
            link: true,
            child: InkWell(
              onTap: () => launchUrl(
                Uri.parse(sarki.kaynakAdres),
                mode: LaunchMode.externalApplication,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  dil('Kaynak: ${sarki.kaynakAd}', 'Source: ${sarki.kaynakAd}'),
                  style: soluk?.copyWith(
                    color: MolaRenk.altin,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
