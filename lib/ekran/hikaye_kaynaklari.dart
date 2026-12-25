import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/uzun_hikaye.dart';
import '../tema.dart';

/// Uzun hikâyenin kaynakları. Vikipedi'den yararlanılan hikâyelerde
/// Vikipedi'nin kullanım koşulu gereği madde adıyla ve bağlantısıyla anılır.
class HikayeKaynaklari extends StatelessWidget {
  const HikayeKaynaklari({super.key, required this.hikaye});

  final UzunHikaye hikaye;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    final vikipedi = hikaye.vikipedi;
    return Padding(
      key: const Key('hikaye-kaynaklari'),
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (vikipedi != null)
            Text(
              'Hikâyede Vikipedi\'deki "${vikipediMaddeAdi(vikipedi.ad)}" maddesinden '
              'yararlanıldı (CC BY-SA 4.0).',
              style: soluk,
            ),
          const SizedBox(height: 4),
          Text('Hikâyenin kaynakları:', style: soluk),
          for (final k in hikaye.kaynaklar)
            Semantics(
              link: true,
              child: InkWell(
                onTap: () => launchUrl(
                  Uri.parse(k.adres),
                  mode: LaunchMode.externalApplication,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    k.ad,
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

/// Madde adının başındaki "Vikipedi: " ekini atar; cümlede zaten geçiyor.
String vikipediMaddeAdi(String ad) =>
    ad.replaceFirst(RegExp(r'^(Vikipedi|Wikipedia)\s*:\s*'), '');
