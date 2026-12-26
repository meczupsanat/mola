import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/anlik_not.dart';
import '../tema.dart';

/// Düz haritada anlık not balonu: üstte tek satırda yerin adı, altında not,
/// ucunda notun yerini gösteren fener gibi altın nokta. Açıkken büyür ve
/// notun tamamı görünür. Mapbox haritasında aynı balon resim olarak
/// çizilir ([PinGorunumu.balon]).
class AnlikBalon extends StatelessWidget {
  const AnlikBalon({
    super.key,
    required this.not,
    required this.acik,
    required this.onTap,
  });

  final AnlikNot not;
  final bool acik;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: dil(
        'Anlık not, ${not.yerAdi}: ${not.metin}',
        'Live note, ${not.yerAdi}: ${not.metin}',
      ),
      excludeSemantics: true,
      child: GestureDetector(
        key: ValueKey('balon-${not.id}'),
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: BoxConstraints(maxWidth: acik ? 220 : 160),
              padding: const EdgeInsets.fromLTRB(9, 6, 9, 7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xF02A3D6A), Color(0xF03B2F45)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(11),
                border: Border.all(
                  color: MolaRenk.altin.withValues(alpha: 0.5),
                ),
                boxShadow: const [
                  BoxShadow(color: Color(0x66000000), blurRadius: 10),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    buyukHarf(not.yerAdi),
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: MolaRenk.altin,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    not.metin,
                    maxLines: acik ? 8 : 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFFFBF4EA),
                      fontSize: acik ? 13 : 11,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MolaRenk.altinParlak,
                boxShadow: [
                  BoxShadow(
                    color: MolaRenk.altin.withValues(alpha: 0.7),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Açılan notun altındaki küçük kart: Teşekkür, Doğru değil, Şehrin nabzı.
class AcikNotKarti extends StatelessWidget {
  const AcikNotKarti({
    super.key,
    required this.not,
    required this.tesekkur,
    required this.yanlis,
    required this.nabzaGit,
    required this.kapat,
  });

  final AnlikNot not;
  final VoidCallback tesekkur;
  final VoidCallback yanlis;
  final VoidCallback nabzaGit;
  final VoidCallback kapat;

  @override
  Widget build(BuildContext context) {
    final kucuk = TextButton.styleFrom(
      minimumSize: const Size(44, 44),
      padding: const EdgeInsets.symmetric(horizontal: 10),
    );
    return Container(
      key: const ValueKey('acik-not'),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      decoration: BoxDecoration(
        color: MolaRenk.yuzey.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Wrap(
              spacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (not.benim)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      dil('Senin notun', 'Your note'),
                      style: const TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  )
                else ...[
                  TextButton.icon(
                    key: const ValueKey('acik-not-tesekkur'),
                    style: kucuk,
                    onPressed: tesekkur,
                    icon: Icon(
                      not.benimTesekkur
                          ? Icons.favorite
                          : Icons.favorite_border,
                      size: 18,
                    ),
                    label: Text(
                      not.tesekkur == 0
                          ? dil('Teşekkür', 'Thanks')
                          : dil(
                              'Teşekkür ${not.tesekkur}',
                              'Thanks ${not.tesekkur}',
                            ),
                    ),
                  ),
                  TextButton(
                    key: const ValueKey('acik-not-yanlis'),
                    style: kucuk.copyWith(
                      foregroundColor: WidgetStatePropertyAll(
                        not.benimYanlis ? MolaRenk.nar : MolaRenk.metinIkincil,
                      ),
                    ),
                    onPressed: yanlis,
                    child: Text(dil('Doğru değil', 'Not right')),
                  ),
                ],
                TextButton(
                  key: const ValueKey('acik-not-nabiz'),
                  style: kucuk,
                  onPressed: nabzaGit,
                  child: Text(dil('Tüm notlar', 'All notes')),
                ),
              ],
            ),
          ),
          IconButton(
            key: const ValueKey('acik-not-kapat'),
            tooltip: dil('Kapat', 'Close'),
            onPressed: kapat,
            icon: const Icon(Icons.close, size: 20),
          ),
        ],
      ),
    );
  }
}
