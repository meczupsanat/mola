import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../model/katki.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Katkı türleri: ne işe yarar, nasıl onaylanır, sonunda ne olur, kaç puan.
List<(IconData, String)> get katkiTurleri => [
  (Icons.photo_camera_outlined, ceviri.katkiFotograf),
  (Icons.mic_none, ceviri.katkiSes),
  (Icons.record_voice_over_outlined, ceviri.katkiYerelAnlatim),
  (Icons.library_music_outlined, ceviri.katkiSarki),
  (Icons.alt_route, ceviri.katkiRota),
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
      title: Text(ceviri.sehreKatki),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(ceviri.gonderdiklerinBaskaGezginlerinSehriDahaIyi),
            const SizedBox(height: 12),
            for (final (ikon, metin) in katkiTurleri)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(ikon, size: 20, color: MolaRenk.altin),
                    const SizedBox(width: 8),
                    Expanded(child: Text(metin)),
                  ],
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(ceviri.devam),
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
                Text(ceviri.katkilarim, style: yazi.titleMedium),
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
                            ? ceviri.m01OnayliKatkiYerelAnlatim(u.ad, n)
                            : ceviri.m01OnayliKatki2Olmana(
                                u.ad,
                                n,
                                s.ad,
                                s.esik - n,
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
                    ceviri.henuzBirKatkinYokSunlariGonderebilirsin,
                    style: yazi.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  for (final (ikon, metin) in katkiTurleri)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(ikon, size: 18, color: MolaRenk.altin),
                          const SizedBox(width: 8),
                          Expanded(child: Text(metin, style: yazi.bodySmall)),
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
