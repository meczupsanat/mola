import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../model/mekan.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'onay_ekrani.dart';
import 'tesekkur.dart';

/// Şehrin nabzındaki Fotoğraflar sekmesi: şehirdeki yerlerin onaylı gezgin
/// fotoğrafları. Teşekkür, fotoğraf oylamasıdır: ayın en çok teşekkür alan
/// fotoğrafı gelecek ay o yerin kapağı olur. Oyu yalnız o yere uğrayanlar
/// verir.
class SehirFotograflari extends StatefulWidget {
  const SehirFotograflari({
    super.key,
    required this.sunucu,
    required this.mekanlar,
    required this.listelerim,
    this.konum,
  });

  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final Listelerim listelerim;

  /// Kullanıcının konumu; varsa yalnız çevresindeki yerlerin fotoğrafları
  /// görünür (Müslüm: "Konuma göre gözüksün, örn. 1 km çevresi"; sonra "biraz daraltalım": 500 m).
  final LatLng? konum;

  @override
  State<SehirFotograflari> createState() => _SehirFotograflariState();
}

class _SehirFotograflariState extends State<SehirFotograflari> {
  /// Konum varken bakılan çevre.
  static const double cevre = 500;

  bool _yakin(Mekan m) {
    final k = widget.konum;
    return k != null && metreArasi(k, m.konum) <= cevre;
  }

  /// Konum varken 1 km çevredeki ve uğranan yerler; yoksa şehrin hepsi.
  List<Mekan> get _yakindakiler {
    if (widget.konum == null) return widget.mekanlar;
    return [
      for (final m in widget.mekanlar)
        if (_yakin(m) || widget.listelerim.ugradiMi(m.id)) m,
    ];
  }

  /// Oyu yalnız o yere uğrayan ya da şu an yakınında olan verir (Müslüm).
  bool _oylayabilir(String id) {
    if (widget.listelerim.ugradiMi(id)) return true;
    for (final m in widget.mekanlar) {
      if (m.id == id) return _yakin(m);
    }
    return false;
  }

  late final Future<List<(String, String)>> _liste = _yakindakiler.isEmpty
      ? Future.value(const <(String, String)>[])
      : widget.sunucu
            .sehirFotograflari([for (final m in _yakindakiler) m.id])
            .catchError((Object _) => const <(String, String)>[]);
  late final Future<Map<String, (int, bool)>> _tesekkurler = _liste.then(
    (l) => tesekkurleriYukle(widget.sunucu, 'foto', [for (final f in l) f.$1]),
  );

  String _ad(String id) {
    for (final m in widget.mekanlar) {
      if (m.id == id) return m.ad;
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final kucuk = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: MolaRenk.metinIkincil);
    return FutureBuilder<List<(String, String)>>(
      key: const ValueKey('sehir-fotograflari'),
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const [];
        if (l.isEmpty) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          return Text(
            key: const ValueKey('sehir-fotografi-yok'),
            widget.konum != null
                ? dil(
                    '500 metre çevrende ve uğradığın yerlerde henüz onaylı gezgin '
                        'fotoğrafı yok. Bir '
                        'yerin sayfasındaki "Fotoğraf paylaş" ile '
                        'ekleyebilirsin; onaylanınca burada görünür ve oylanır.',
                    'No approved traveller photos within 500 m or at places you '
                        'visited yet. Add '
                        'one with "Share a photo" on a place\'s page; once '
                        'approved it shows here and can be voted on.',
                  )
                : dil(
                    'Bu şehirde henüz onaylı gezgin fotoğrafı yok. Bir yerin '
                        'sayfasındaki "Fotoğraf paylaş" ile ekleyebilirsin; '
                        'onaylanınca burada görünür ve oylanır.',
                    'No approved traveller photos in this city yet. Add one with '
                        '"Share a photo" on a place\'s page; once approved it shows '
                        'here and can be voted on.',
                  ),
            style: kucuk,
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.konum != null) ...[
              Text(
                dil(
                  '500 metre çevrendeki ve uğradığın yerler',
                  'Places within 500 m of you and places you visited',
                ),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
            ],
            Text(
              dil(
                'Beğendiğin fotoğrafa teşekkür et. Ayın en çok teşekkür alan '
                    'fotoğrafı gelecek ay o yerin kapağı olur.',
                'Thank the photos you like. The most-thanked photo of the '
                    'month becomes that place\'s cover next month.',
              ),
              style: kucuk,
            ),
            const SizedBox(height: 12),
            FutureBuilder<Map<String, (int, bool)>>(
              future: _tesekkurler,
              builder: (context, t) {
                final sayilar = t.data ?? const {};
                return LayoutBuilder(
                  builder: (context, kutu) {
                    final boyut = (kutu.maxWidth - 12) / 2;
                    return Wrap(
                      spacing: 12,
                      runSpacing: 14,
                      children: [
                        for (final (yol, mekan) in l)
                          SizedBox(
                            key: ValueKey('sehir-foto-$yol'),
                            width: boyut,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SunucuFotografi(
                                  yol: yol,
                                  sunucu: widget.sunucu,
                                  boyut: boyut,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _ad(mekan),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                TesekkurDugmesi(
                                  tur: 'foto',
                                  hedef: yol,
                                  sunucu: widget.sunucu,
                                  sayi: sayilar[yol]?.$1 ?? 0,
                                  benim: sayilar[yol]?.$2 ?? false,
                                  kucuk: true,
                                  kapali: _oylayabilir(mekan)
                                      ? null
                                      : dil(
                                          'Bu yere uğrayınca ya da yakınındayken fotoğraflarına teşekkür edebilirsin.',
                                          'You can thank its photos once you have visited it or while you are nearby.',
                                        ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
