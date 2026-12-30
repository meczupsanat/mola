import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../model/mekan.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'onay_ekrani.dart';
import 'tesekkur.dart';
import 'kasif_adi.dart';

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

  late Future<List<(String, String)>> _liste = _getir();
  late Future<Map<String, (int, bool)>> _tesekkurler = _sayilar();

  Future<List<(String, String)>> _getir() async => _yakindakiler.isEmpty
      ? const []
      : widget.sunucu.sehirFotograflari([for (final m in _yakindakiler) m.id]);

  Future<Map<String, (int, bool)>> _sayilar() => _liste
      .then(
        (l) =>
            tesekkurleriYukle(widget.sunucu, 'foto', [for (final f in l) f.$1]),
      )
      .catchError((Object _) => const <String, (int, bool)>{});

  late Future<Map<String, String>> _adlar = _adlariGetir();

  Future<Map<String, String>> _adlariGetir() => _liste
      .then(
        (l) =>
            kasifAdlariYukle(widget.sunucu, 'foto', [for (final f in l) f.$1]),
      )
      .catchError((Object _) => const <String, String>{});

  void _yenile() => setState(() {
    _liste = _getir();
    _adlar = _adlariGetir();
    _tesekkurler = _sayilar();
  });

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
          if (s.hasError) return YuklenemediSatiri(yenidenDene: _yenile);
          return Text(
            key: const ValueKey('sehir-fotografi-yok'),
            widget.konum != null
                ? ceviri.m500MetreCevrendeVeUgradiginYerlerde
                : ceviri.buSehirdeHenuzOnayliGezginFotografi,
            style: kucuk,
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.konum != null) ...[
              Text(
                ceviri.m500MetreCevrendekiVeUgradiginYerler,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
            ],
            Text(ceviri.begendiginFotografaTesekkurEtAyinEn, style: kucuk),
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
                                FutureBuilder<Map<String, String>>(
                                  future: _adlar,
                                  builder: (_, a) =>
                                      KasifSatiri(ad: a.data?[yol]),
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
                                      : ceviri.buYereUgrayincaYaDaYakinindayken,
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
