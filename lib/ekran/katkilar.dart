import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../model/katki.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Katkı türleri: ne işe yarar, nasıl onaylanır, kaç puan.
const katkiTurleri = [
  (
    Icons.photo_camera_outlined,
    'Fotoğraf: Bildirime eklediğin fotoğraf onaylanınca yerin sayfasında görünür. 100 puan.',
    'Photo: A photo you add to a report appears on the place page once approved. 100 points.',
  ),
  (
    Icons.mic_none,
    'Ses: Bir yeri kendi sesinle anlatırsın; onaylanınca herkes dinler. 100 puan.',
    'Voice: You tell a place in your own voice; once approved anyone can listen. 100 points.',
  ),
  (
    Icons.record_voice_over_outlined,
    'Yerel anlatım: Kitaplarda olmayan bir yeri anlatırsın; 3 kişi doğrulayıp onaylanınca 100 puan, doğrulayana 20 puan.',
    'Local account: You describe a place no book mentions; once 3 people confirm and it is approved, 100 points, and 20 to each confirmer.',
  ),
  (
    Icons.library_music_outlined,
    'Şarkı: Kendi şarkını ya da seslendirdiğin anonim bir eseri gönderirsin; onaylanınca oylamaya açılır. 100 puan.',
    'Song: You send your own song or an anonymous piece you perform; once approved it opens for voting. 100 points.',
  ),
  (
    Icons.alt_route,
    'Rota: Gezdiğin yerleri rota olarak paylaşırsın; biri rotanın yarısını yürüyünce 10 puan.',
    'Route: You share the places you visited as a route; when someone walks half of it, 10 points.',
  ),
];

const _tanitimAnahtari = 'katki_tanitimi_goruldu';

/// İlk katkıdan önce bir kez: katkıların ne işe yaradığını ve puanları
/// anlatır. Kullanıcı "Devam" derse true döner.
Future<bool> katkiTanitimi(BuildContext context) async {
  final ayar = await SharedPreferences.getInstance();
  if (ayar.getBool(_tanitimAnahtari) ?? false) return true;
  if (!context.mounted) return false;
  final devam = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(dil('Şehre katkı', 'Contributing to the city')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dil(
                'Gönderdiklerin başka gezginlerin şehri daha iyi tanımasına '
                    'yardım eder. Fotoğraf, ses, yer ve şarkılar yayınlanmadan '
                    'önce MOLA ekibi tarafından incelenir. Durumlarını '
                    'Puanlarım > Katkılarım\'da görürsün.',
                'What you send helps other travellers know the city better. '
                    'Photos, recordings, places and songs are reviewed by the '
                    'MOLA team before they are published. You can follow them '
                    'in My points > My contributions.',
              ),
            ),
            const SizedBox(height: 12),
            for (final (ikon, tr, en) in katkiTurleri)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(ikon, size: 20, color: MolaRenk.altin),
                    const SizedBox(width: 8),
                    Expanded(child: Text(dil(tr, en))),
                  ],
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(dil('Vazgeç', 'Cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(dil('Devam', 'Continue')),
        ),
      ],
    ),
  );
  if (devam == true) await ayar.setBool(_tanitimAnahtari, true);
  return devam == true;
}

/// Puanlarım'da: kendi katkıların ve durumları.
class Katkilarim extends StatefulWidget {
  const Katkilarim({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<Katkilarim> createState() => _KatkilarimState();
}

class _KatkilarimState extends State<Katkilarim> {
  late final Future<List<Katki>> _liste = widget.sunucu.katkilarim().catchError(
    (Object _) => const <Katki>[],
  );
  late final Future<int?> _onayli = widget.sunucu
      .onayliKatkim()
      .then<int?>((v) => v)
      .catchError((Object _) => null);

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return CamKutu(
      key: const ValueKey('katkilarim'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<Katki>>(
          future: _liste,
          builder: (context, s) {
            final l = s.data ?? const <Katki>[];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dil('Katkılarım', 'My contributions'),
                  style: yazi.titleMedium,
                ),
                FutureBuilder<int?>(
                  future: _onayli,
                  builder: (context, o) {
                    final n = o.data;
                    if (n == null) return const SizedBox.shrink();
                    final u = Unvan.icin(n);
                    final s = u.sonraki;
                    return Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        s == null
                            ? dil(
                                '${u.ad} · $n onaylı katkı. Yerel anlatım doğrulaman iki kişi sayılır.',
                                '${u.ad} · $n approved contributions. Your local story confirmations count double.',
                              )
                            : dil(
                                '${u.ad} · $n onaylı katkı. ${s.ad} olmana ${s.esik - n} katkı kaldı.',
                                '${u.ad} · $n approved contributions. ${s.esik - n} more to become ${s.ad}.',
                              ),
                        key: const ValueKey('unvan'),
                        style: yazi.bodySmall?.copyWith(color: MolaRenk.altin),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                if (s.connectionState == ConnectionState.done && l.isEmpty) ...[
                  Text(
                    dil(
                      'Henüz bir katkın yok. Şunları gönderebilirsin:',
                      'No contributions yet. You can send:',
                    ),
                    style: yazi.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final (ikon, tr, en) in katkiTurleri)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(ikon, size: 18, color: MolaRenk.altin),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(dil(tr, en), style: yazi.bodySmall),
                          ),
                        ],
                      ),
                    ),
                ],
                for (final k in l)
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      k.baslik.isEmpty
                          ? dil(k.turAdi.$1, k.turAdi.$2)
                          : k.baslik,
                    ),
                    subtitle: Text(dil(k.turAdi.$1, k.turAdi.$2)),
                    trailing: Text(
                      dil(k.durumAdi.$1, k.durumAdi.$2),
                      style: yazi.labelSmall?.copyWith(
                        color: k.durum == 'reddedildi' || k.durum == 'gizli'
                            ? MolaRenk.metinIkincil
                            : MolaRenk.altin,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
