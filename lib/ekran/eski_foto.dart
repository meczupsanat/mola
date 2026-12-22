import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../dil.dart';
import '../tema.dart';
import '../veri/eski_fotograflar.dart';

/// "O zaman": yer sayfasında yerin eski fotoğrafı, tarihi ve kaynağıyla.
class EskiFotoKutusu extends StatelessWidget {
  const EskiFotoKutusu({super.key, required this.id, required this.foto});

  final String id;
  final EskiFoto foto;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final soluk = yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil);
    return Padding(
      key: const ValueKey('eski-foto'),
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dil('O zaman · ${foto.tarih}', 'Back then · ${foto.tarih}'),
            style: yazi.labelLarge?.copyWith(color: MolaRenk.altin),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              foto.varlik(id),
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
          const SizedBox(height: 6),
          Text(foto.aciklama, style: yazi.bodyMedium),
          Text(foto.imza, style: soluk),
          Semantics(
            link: true,
            child: InkWell(
              onTap: () => launchUrl(
                Uri.parse(foto.commons),
                mode: LaunchMode.externalApplication,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  dil('Kaynak: ${foto.kaynak}', 'Source: ${foto.kaynak}'),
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
