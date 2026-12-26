import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../model/kayitli_rota.dart';
import '../model/mekan.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'panel.dart';
import 'sehir_ekrani.dart' show rotaDakikasi, yaklasikSure;

/// Rotaya ad sorar; boş ya da vazgeçilirse null.
Future<String?> rotaAdiSor(
  BuildContext context, {
  String? ilk,
  String baslik = 'Rotana bir ad ver',
  String baslikEn = 'Name your route',
  String dugme = 'Kaydet',
  String dugmeEn = 'Save',
}) async {
  final ad = await showDialog<String>(
    context: context,
    builder: (ctx) {
      final c = TextEditingController(text: ilk);
      return AlertDialog(
        title: Text(dil(baslik, baslikEn)),
        content: TextField(
          key: const ValueKey('rota-adi'),
          controller: c,
          maxLength: 60,
          autofocus: true,
          decoration: InputDecoration(
            hintText: dil('Örnek: Hanlar arası', 'e.g. Between the inns'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(dil('Vazgeç', 'Cancel')),
          ),
          FilledButton(
            key: const ValueKey('rota-adi-tamam'),
            onPressed: () => Navigator.of(ctx).pop(c.text.trim()),
            child: Text(dil(dugme, dugmeEn)),
          ),
        ],
      );
    },
  );
  if (ad == null || ad.trim().isEmpty) return null;
  return ad.trim();
}

/// Bir rotayı paylaşma seçenekleri: mesajla gönder ya da (sunucu ve şehir
/// varsa) şehrin gezginleriyle paylaş.
Future<void> rotaPaylasmaPaneli(
  BuildContext context, {
  required String ad,
  required List<Mekan> duraklar,
  Sunucu? sunucu,
  String? sehirId,
  String? sehirAdi,
}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  void soyle(String m) => messenger?.showSnackBar(SnackBar(content: Text(m)));
  await molaPaneliAc<void>(
    context,
    builder: (ctx) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListTile(
              title: Text(
                dil('"$ad" rotasını paylaş', 'Share the route "$ad"'),
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            ListTile(
              key: const ValueKey('rota-mesajla'),
              leading: const KabarikIkon(
                ikon: Icons.send_outlined,
                renk: MolaRenk.gok,
                boyut: 36,
              ),
              title: Text(dil('Mesajla gönder', 'Send as a message')),
              subtitle: Text(
                dil(
                  'Durakların adları bir mesaj olarak gider',
                  'The stop names go as a message',
                ),
              ),
              onTap: () async {
                Navigator.of(ctx).pop();
                final metin = dil(
                  'MOLA rotam: $ad\n${[for (final m in duraklar) m.ad].join(' → ')}',
                  'My MOLA route: $ad\n${[for (final m in duraklar) m.ad].join(' → ')}',
                );
                await SharePlus.instance.share(
                  ShareParams(text: metin, subject: 'MOLA'),
                );
              },
            ),
            if (sunucu != null && sehirId != null && duraklar.length >= 2)
              ListTile(
                key: const ValueKey('rota-gezginlerle'),
                leading: const KabarikIkon(
                  ikon: Icons.public,
                  renk: MolaRenk.altin,
                  boyut: 36,
                ),
                title: Text(dil('Gezginlerle paylaş', 'Share with travellers')),
                subtitle: Text(
                  dil(
                    'Şehrin nabzında görünür; yürüyen oldukça puan '
                        'kazanırsın',
                    'Shows in City pulse; you earn points as others walk '
                        'it',
                  ),
                ),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  try {
                    await sunucu.rotaPaylas(
                      sehirId,
                      ad,
                      [for (final m in duraklar) m.id],
                      [for (final m in duraklar) m.ad],
                    );
                    soyle(
                      dil(
                        'Rotan paylaşıldı. Başkası yürüdükçe puan '
                            'kazanacaksın.',
                        'Your route is shared. You earn points as others '
                            'walk it.',
                      ),
                    );
                  } catch (e) {
                    soyle(
                      e is SunucuHatasi && e.mesaj.contains('uygunsuz')
                          ? dil(
                              'Rota adında uygunsuz bir söz var.',
                              'The route name has an inappropriate word.',
                            )
                          : dil(
                              'Rota paylaşılamadı.',
                              'The route could not be shared.',
                            ),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    ),
  );
}

/// Rotalarım: şu anki rota ve ad verilip saklanan rotalar. Her rotada
/// Başla, Paylaş, Sil.
class RotalarimEkrani extends StatelessWidget {
  const RotalarimEkrani({
    super.key,
    required this.listelerim,
    required this.yerBul,
    required this.rotamiAc,
    required this.basla,
    this.sunucu,
    this.sehirBul,
  });

  final Listelerim listelerim;
  final Mekan? Function(String id) yerBul;

  /// Rotam penceresi (sıralama, durak çıkarma).
  final VoidCallback rotamiAc;

  /// Rotam'ı yürümeye başlar.
  final VoidCallback basla;
  final Sunucu? sunucu;

  /// Rotanın ilk durağının şehri: (kimlik, ad).
  final (String, String)? Function(Mekan ilk)? sehirBul;

  List<Mekan> _duraklar(List<String> idler) => [
    for (final id in idler) ?yerBul(id),
  ];

  Future<void> _kaydet(BuildContext context) async {
    final ad = await rotaAdiSor(context);
    if (ad == null) return;
    listelerim.rotaKaydet(ad, listelerim.rotam);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(dil('"$ad" kaydedildi.', '"$ad" is saved.'))),
    );
  }

  Future<void> _paylas(BuildContext context, String ad, List<Mekan> d) {
    final sehir = d.isEmpty ? null : sehirBul?.call(d.first);
    return rotaPaylasmaPaneli(
      context,
      ad: ad,
      duraklar: d,
      sunucu: sunucu,
      sehirId: sehir?.$1,
      sehirAdi: sehir?.$2,
    );
  }

  void _sil(BuildContext context, KayitliRota k) {
    listelerim.kayitliRotaSil(k.ad);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(dil('"${k.ad}" silindi.', '"${k.ad}" is deleted.')),
        action: SnackBarAction(
          label: dil('Geri al', 'Undo'),
          onPressed: () => listelerim.rotaKaydet(k.ad, k.duraklar),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(
        backgroundColor: MolaRenk.zemin,
        title: Text(dil('Rotalarım', 'My routes')),
      ),
      body: ListenableBuilder(
        listenable: listelerim,
        builder: (context, _) {
          final simdiki = _duraklar(listelerim.rotam);
          final kayitli = listelerim.kayitliRotalar;
          return ListView(
            key: const ValueKey('rotalarim'),
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              32 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            children: [
              Text(
                buyukHarf(dil('Şu anki rotan', 'Your current route')),
                style: const TextStyle(
                  color: MolaRenk.altin,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              CamKutu(
                key: const ValueKey('rotalarim-simdiki'),
                child: simdiki.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          dil(
                            'Rotan boş. Bir yerin penceresindeki "Rotama '
                                'ekle" ile durak ekle ya da aşağıdaki '
                                'rotalardan birine başla.',
                            'Your route is empty. Add stops with "Add to my '
                                'route" on a place, or start one of the routes '
                                'below.',
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dil(
                              '${simdiki.length} durak · '
                                  '${yaklasikSure(rotaDakikasi(simdiki))}',
                              '${simdiki.length} stops · '
                                  '${yaklasikSure(rotaDakikasi(simdiki))}',
                            ),
                            style: yazi.titleSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            [for (final m in simdiki) m.ad].join(' → '),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: MolaRenk.metinIkincil,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: [
                              FilledButton.icon(
                                key: const ValueKey('rotalarim-basla'),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  basla();
                                },
                                icon: const Icon(Icons.flag),
                                label: Text(dil('Başla', 'Start')),
                              ),
                              OutlinedButton(
                                key: const ValueKey('rotalarim-duzenle'),
                                onPressed: rotamiAc,
                                child: Text(dil('Düzenle', 'Edit')),
                              ),
                              if (!listelerim.kayitliMi(listelerim.rotam))
                                OutlinedButton(
                                  key: const ValueKey('rotalarim-kaydet'),
                                  onPressed: () => _kaydet(context),
                                  child: Text(dil('Kaydet', 'Save')),
                                ),
                            ],
                          ),
                        ],
                      ),
              ),
              const SizedBox(height: 22),
              Text(
                buyukHarf(dil('Kayıtlı rotaların', 'Your saved routes')),
                style: const TextStyle(
                  color: MolaRenk.altin,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              if (kayitli.isEmpty)
                Text(
                  dil(
                    'Henüz kayıtlı rotan yok. Rotanı kaydedebilir ya da '
                        'şehir sayfasındaki rotalardan birini alabilirsin.',
                    'No saved routes yet. Save your route, or take one of '
                        'the routes on a city page.',
                  ),
                  key: const ValueKey('rotalarim-bos'),
                  style: const TextStyle(color: MolaRenk.metinIkincil),
                ),
              for (final (i, k) in kayitli.indexed)
                if (_duraklar(k.duraklar) case final d)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: CamKutu(
                      key: ValueKey('kayitli-rota-$i'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const KabarikIkon(
                                ikon: Icons.route,
                                renk: MolaRenk.zumrut,
                                boyut: 32,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(k.ad, style: yazi.titleMedium),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            d.isEmpty
                                ? dil(
                                    'Bu rotanın yerleri artık haritada yok.',
                                    'This route\'s places are no longer '
                                        'on the map.',
                                  )
                                : dil(
                                    '${d.length} durak · '
                                        '${yaklasikSure(rotaDakikasi(d))}',
                                    '${d.length} stops · '
                                        '${yaklasikSure(rotaDakikasi(d))}',
                                  ),
                            style: const TextStyle(color: MolaRenk.altin),
                          ),
                          if (d.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              [for (final m in d) m.ad].join(' → '),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: MolaRenk.metinIkincil,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (d.isNotEmpty)
                                FilledButton.icon(
                                  key: ValueKey('kayitli-basla-$i'),
                                  onPressed: () {
                                    listelerim.kayitliRotayiAc(k.ad);
                                    Navigator.of(context).pop();
                                    basla();
                                  },
                                  icon: const Icon(Icons.flag),
                                  label: Text(dil('Başla', 'Start')),
                                ),
                              if (d.isNotEmpty)
                                OutlinedButton.icon(
                                  key: ValueKey('kayitli-paylas-$i'),
                                  onPressed: () => _paylas(context, k.ad, d),
                                  icon: const Icon(Icons.ios_share, size: 18),
                                  label: Text(dil('Paylaş', 'Share')),
                                ),
                              TextButton.icon(
                                key: ValueKey('kayitli-sil-$i'),
                                onPressed: () => _sil(context, k),
                                style: TextButton.styleFrom(
                                  foregroundColor: MolaRenk.uyari,
                                ),
                                icon: const Icon(
                                  Icons.delete_outline,
                                  size: 18,
                                ),
                                label: Text(dil('Sil', 'Delete')),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}
