import 'package:material_ui/material_ui.dart';

import 'tesekkur.dart';

import '../dil.dart';
import '../model/oneri.dart';
import '../model/yerel_yer.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'yerel_sesler.dart';
import 'sehir_sarkisi.dart';
import '../model/sehir_sarkisi.dart';

/// Yönetici kodunu sorar; doğruysa bu telefon onay ekranını görür.
Future<bool> yoneticiKoduAc(BuildContext context, Sunucu sunucu) async {
  final alan = TextEditingController();
  final kod = await showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(dil('Yönetici kodu', 'Admin code')),
      content: TextField(
        key: const ValueKey('yonetici-kodu-alani'),
        controller: alan,
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          hintText: dil('Kodu yaz', 'Enter the code'),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text(dil('Vazgeç', 'Cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, alan.text),
          child: Text(dil('Gönder', 'Submit')),
        ),
      ],
    ),
  );
  alan.dispose();
  if (kod == null || kod.isEmpty || !context.mounted) return false;
  String mesaj;
  var oldu = false;
  try {
    oldu = await sunucu.yoneticiOl(kod);
    mesaj = oldu
        ? dil('Bu telefon artık yönetici.', 'This phone is now an admin.')
        : dil('Kod yanlış.', 'Wrong code.');
  } on SunucuHatasi catch (h) {
    mesaj = h.mesaj.contains('Çok fazla deneme')
        ? dil(
            'Çok fazla deneme oldu; bir saat sonra yeniden dene.',
            'Too many tries; try again in an hour.',
          )
        : dil('Sunucuya ulaşılamadı.', 'Could not reach the server.');
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }
  return oldu;
}

/// Yalnız yöneticinin gördüğü ekran: gönderenin izin verdiği bildirim
/// fotoğrafları burada onaylanır ya da reddedilir. Onaylanan fotoğraf yerin
/// sayfasında görünür ve gönderene 100 puan yazılır.
class OnayEkrani extends StatefulWidget {
  const OnayEkrani({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<OnayEkrani> createState() => _OnayEkraniState();
}

class _OnayEkraniState extends State<OnayEkrani> {
  late Future<List<OnayBekleyen>> _liste = widget.sunucu
      .onayBekleyenFotograflar();
  late Future<List<YerelYer>> _yerler = widget.sunucu.onayBekleyenYerelYerler();
  late Future<List<OnayBekleyenSes>> _sesler = widget.sunucu
      .onayBekleyenSesler();
  late Future<List<SehirSarkisi>> _sarkilar = widget.sunucu
      .onayBekleyenSarkilar();
  late Future<List<Oneri>> _oneriler = _gecenOneriler();

  Future<List<Oneri>> _gecenOneriler() async => [
    for (final o in await widget.sunucu.oneriKutusu())
      if (o.durum == 'gecti' || o.durum == 'yapiliyor') o,
  ];

  void _yenile() => setState(() {
    _liste = widget.sunucu.onayBekleyenFotograflar();
    _yerler = widget.sunucu.onayBekleyenYerelYerler();
    _sesler = widget.sunucu.onayBekleyenSesler();
    _sarkilar = widget.sunucu.onayBekleyenSarkilar();
    _oneriler = _gecenOneriler();
  });

  Future<void> _karar(Oneri o, String durum) async {
    final not = TextEditingController();
    final tamam = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(o.baslik),
        content: TextField(
          controller: not,
          maxLength: 300,
          decoration: InputDecoration(
            labelText: dil(
              'Kullanıcılara not (isteğe bağlı)',
              'Note to users (optional)',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(dil('Vazgeç', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(dil('Kaydet', 'Save')),
          ),
        ],
      ),
    );
    final metin = not.text;
    not.dispose();
    if (tamam != true) return;
    try {
      await widget.sunucu.oneriKarar(o.id, durum, metin);
    } catch (_) {}
    _yenile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dil('Onay bekleyenler', 'Awaiting approval'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            dil('Fotoğraflar', 'Photos'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<OnayBekleyen>>(
            future: _liste,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(
                  dil('Liste alınamadı.', 'Could not load the list.'),
                );
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(
                  dil('Onay bekleyen fotoğraf yok.', 'No photos waiting.'),
                );
              }
              return Column(
                children: [
                  for (final b in l)
                    _OnayKarti(
                      key: ValueKey('onay-${b.id}'),
                      bekleyen: b,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            dil('Sesler', 'Recordings'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<OnayBekleyenSes>>(
            future: _sesler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(
                  dil('Liste alınamadı.', 'Could not load the list.'),
                );
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(
                  dil('Onay bekleyen ses yok.', 'No recordings waiting.'),
                );
              }
              return Column(
                children: [
                  for (final x in l)
                    SesOnayKarti(
                      key: ValueKey('onay-ses-${x.id}'),
                      ses: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            dil('Şarkılar', 'Songs'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<SehirSarkisi>>(
            future: _sarkilar,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(
                  dil('Liste alınamadı.', 'Could not load the list.'),
                );
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(
                  dil('Onay bekleyen şarkı yok.', 'No songs waiting.'),
                );
              }
              return Column(
                children: [
                  for (final x in l)
                    SarkiOnayKarti(
                      key: ValueKey('onay-sarki-${x.id}'),
                      sarki: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            dil('Geçen öneriler', 'Passed suggestions'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<Oneri>>(
            future: _oneriler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final l = s.data ?? const <Oneri>[];
              if (s.hasError || l.isEmpty) {
                return Text(
                  dil(
                    'Karar bekleyen öneri yok.',
                    'No suggestions waiting for a decision.',
                  ),
                );
              }
              return Column(
                children: [
                  for (final o in l)
                    ListTile(
                      key: ValueKey('onay-oneri-${o.id}'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(o.baslik),
                      subtitle: Text(
                        '${dil(o.durumAdi.$1, o.durumAdi.$2)} · '
                        '${o.evet}/${o.toplam}',
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (d) => _karar(o, d),
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'yapiliyor',
                            child: Text(dil('Yapılıyor', 'In progress')),
                          ),
                          PopupMenuItem(
                            value: 'yapildi',
                            child: Text(dil('Yapıldı', 'Done')),
                          ),
                          PopupMenuItem(
                            value: 'yapilmayacak',
                            child: Text(
                              dil('Yapılmayacak', 'Will not be done'),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'gizli',
                            child: Text(dil('Gizle', 'Hide')),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            dil('Yerel anlatım yerleri', 'Local-account places'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<YerelYer>>(
            future: _yerler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(
                  dil('Liste alınamadı.', 'Could not load the list.'),
                );
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(
                  dil('Onay bekleyen yer yok.', 'No places waiting.'),
                );
              }
              return Column(
                children: [
                  for (final y in l)
                    _YerelYerKarti(
                      key: ValueKey('onay-yerel-${y.id}'),
                      yer: y,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Onaydan önce bakılacaklar (yerel anlatım yeri).
const yerelOnayKontrolleri = [
  (
    'Konum anlatılan yerle uyuşuyor',
    'The location matches the place described',
  ),
  ('Kişisel bilgi ya da suçlama yok', 'No personal details or accusations'),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _YerelYerKarti extends StatefulWidget {
  const _YerelYerKarti({
    super.key,
    required this.yer,
    required this.sunucu,
    required this.bitti,
  });

  final YerelYer yer;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_YerelYerKarti> createState() => _YerelYerKartiState();
}

class _YerelYerKartiState extends State<_YerelYerKarti> {
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.yerelYerKarar(widget.yer.id, onay);
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(dil('Kaydedilemedi.', 'Could not save.'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final y = widget.yer;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(y.ad, style: yazi.titleMedium),
              Text(
                dil(
                  '${y.sehir ?? ''} · ${y.dogrulama} doğrulama · ${y.sikayet} şikâyet'
                      '${y.durum == 'gizli' ? ' · şikâyetle gizlendi' : ''}',
                  '${y.sehir ?? ''} · ${y.dogrulama} confirmations · ${y.sikayet} reports'
                      '${y.durum == 'gizli' ? ' · hidden by reports' : ''}',
                ),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 6),
              Text(y.anlatim, style: yazi.bodyMedium),
              Text(
                '${y.konum.latitude.toStringAsFixed(5)}, ${y.konum.longitude.toStringAsFixed(5)}',
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              for (final (i, (tr, en)) in yerelOnayKontrolleri.indexed)
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _bakildi.contains(i),
                  onChanged: (v) => setState(
                    () => v == true ? _bakildi.add(i) : _bakildi.remove(i),
                  ),
                  title: Text(dil(tr, en)),
                ),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: _gonderiliyor ? null : () => _karar(false),
                    child: Text(dil('Reddet', 'Reject')),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed:
                        _gonderiliyor ||
                            _bakildi.length < yerelOnayKontrolleri.length
                        ? null
                        : () => _karar(true),
                    child: Text(dil('Onayla', 'Approve')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnayKarti extends StatefulWidget {
  const _OnayKarti({
    super.key,
    required this.bekleyen,
    required this.sunucu,
    required this.bitti,
  });

  final OnayBekleyen bekleyen;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_OnayKarti> createState() => _OnayKartiState();
}

/// Onaydan önce bakılacaklar.
const onayKontrolleri = [
  ('Fotoğraf bu yere ait', 'The photo is of this place'),
  ('Yüz ya da plaka seçilmiyor', 'No faces or number plates can be made out'),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _OnayKartiState extends State<_OnayKarti> {
  late final Set<String> _secilen = {...widget.bekleyen.fotograflar};
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;

  bool get _onaylanabilir =>
      _secilen.isNotEmpty &&
      _bakildi.length == onayKontrolleri.length &&
      widget.bekleyen.mekanId != null;

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.fotoKarar(
        widget.bekleyen.id,
        onay ? _secilen.toList() : const [],
      );
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(dil('Kaydedilemedi.', 'Could not save.'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bekleyen;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                b.mekanAdi ?? dil('Yer belirtilmemiş', 'No place given'),
                style: yazi.titleMedium,
              ),
              if (b.not.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(b.not, style: yazi.bodyMedium),
              ],
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final f in b.fotograflar)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _SecilebilirFoto(
                          yol: f,
                          sunucu: widget.sunucu,
                          secili: _secilen.contains(f),
                          degisti: (v) => setState(
                            () => v ? _secilen.add(f) : _secilen.remove(f),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              for (final (i, (tr, en)) in onayKontrolleri.indexed)
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _bakildi.contains(i),
                  onChanged: (v) => setState(
                    () => v == true ? _bakildi.add(i) : _bakildi.remove(i),
                  ),
                  title: Text(dil(tr, en)),
                ),
              if (b.mekanId == null)
                Text(
                  dil(
                    'Bu bildirim bir yere bağlı değil; yalnız reddedilebilir.',
                    'This report is not tied to a place; it can only be rejected.',
                  ),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: _gonderiliyor ? null : () => _karar(false),
                    child: Text(dil('Reddet', 'Reject')),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: _gonderiliyor || !_onaylanabilir
                        ? null
                        : () => _karar(true),
                    child: Text(dil('Onayla', 'Approve')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecilebilirFoto extends StatelessWidget {
  const _SecilebilirFoto({
    required this.yol,
    required this.sunucu,
    required this.secili,
    required this.degisti,
  });

  final String yol;
  final Sunucu sunucu;
  final bool secili;
  final ValueChanged<bool> degisti;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => degisti(!secili),
      child: Stack(
        children: [
          SunucuFotografi(yol: yol, sunucu: sunucu, boyut: 120),
          Positioned(
            right: 4,
            top: 4,
            child: Icon(
              secili ? Icons.check_circle : Icons.circle_outlined,
              color: secili ? MolaRenk.altin : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kapalı depodaki bir fotoğrafı imzalı adresle gösterir.
class SunucuFotografi extends StatefulWidget {
  const SunucuFotografi({
    super.key,
    required this.yol,
    required this.sunucu,
    this.boyut = 120,
  });

  final String yol;
  final Sunucu sunucu;
  final double boyut;

  @override
  State<SunucuFotografi> createState() => _SunucuFotografiState();
}

class _SunucuFotografiState extends State<SunucuFotografi> {
  late final Future<String> _adres = widget.sunucu.fotoAdresi(widget.yol);

  @override
  Widget build(BuildContext context) {
    final yer = SizedBox(
      width: widget.boyut,
      height: widget.boyut,
      child: const ColoredBox(color: Colors.black26),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: FutureBuilder<String>(
        future: _adres,
        builder: (context, s) => s.hasData
            ? Image.network(
                s.data!,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                width: widget.boyut,
                height: widget.boyut,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => yer,
              )
            : yer,
      ),
    );
  }
}

/// Yerin sayfasında, onaylanmış gezgin fotoğrafları.
class OnayliFotograflar extends StatefulWidget {
  const OnayliFotograflar({
    super.key,
    required this.mekanId,
    required this.sunucu,
    this.ugrandi = true,
  });

  final String mekanId;
  final Sunucu sunucu;

  /// Ayın kapağı için oyu yalnız o yere uğrayanlar verir.
  final bool ugrandi;

  @override
  State<OnayliFotograflar> createState() => _OnayliFotograflarState();
}

class _OnayliFotograflarState extends State<OnayliFotograflar> {
  late final Future<List<String>> _liste = widget.sunucu
      .mekanFotograflari(widget.mekanId)
      .catchError((Object _) => const <String>[]);
  late final Future<Map<String, (int, bool)>> _tesekkurler = _liste.then(
    (l) => tesekkurleriYukle(widget.sunucu, 'foto', l),
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const [];
        if (l.isEmpty) {
          if (s.connectionState != ConnectionState.done) {
            return const SizedBox.shrink();
          }
          return Padding(
            key: const ValueKey('gezgin-fotografi-yok'),
            padding: const EdgeInsets.only(top: 20),
            child: Text(
              dil(
                'Henüz gezgin fotoğrafı yok. Yukarıdaki "Fotoğraf paylaş" ile '
                    'ekleyebilirsin; onaylanınca burada görünür, en çok '
                    'teşekkür alan gelecek ay bu yerin kapağı olur.',
                'No traveller photos yet. Add one with "Share a photo" above; '
                    'once approved it shows here, and the most-thanked photo '
                    'becomes this place\'s cover next month.',
              ),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: MolaRenk.metinIkincil),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dil('Gezginlerin fotoğrafları', "Travellers' photos"),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text(
                dil(
                  'Ayın en çok teşekkür alan fotoğrafı gelecek ay bu yerin kapağı olur.',
                  'The most-thanked photo of the month becomes this place\'s cover next month.',
                ),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 8),
              FutureBuilder<Map<String, (int, bool)>>(
                future: _tesekkurler,
                builder: (context, t) {
                  final sayilar = t.data ?? const {};
                  return SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        for (final y in l)
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Column(
                              children: [
                                SunucuFotografi(
                                  yol: y,
                                  sunucu: widget.sunucu,
                                  boyut: 110,
                                ),
                                TesekkurDugmesi(
                                  tur: 'foto',
                                  hedef: y,
                                  sunucu: widget.sunucu,
                                  sayi: sayilar[y]?.$1 ?? 0,
                                  benim: sayilar[y]?.$2 ?? false,
                                  kucuk: true,
                                  kapali: widget.ugrandi
                                      ? null
                                      : dil(
                                          'Buraya uğrayınca fotoğraflara teşekkür edebilirsin.',
                                          'You can thank photos once you have visited this place.',
                                        ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Yer sayfasının üstündeki büyük fotoğraf: bu ayın kapağı varsa gezgin
/// fotoğrafı, yoksa [yedek].
class AyinKapagi extends StatefulWidget {
  const AyinKapagi({
    super.key,
    required this.mekanId,
    required this.sunucu,
    required this.yedek,
  });

  final String mekanId;
  final Sunucu sunucu;
  final Widget yedek;

  @override
  State<AyinKapagi> createState() => _AyinKapagiState();
}

class _AyinKapagiState extends State<AyinKapagi> {
  late final Future<String?> _adres = _yukle();

  Future<String?> _yukle() async {
    try {
      final y = await widget.sunucu.mekanKapagi(widget.mekanId);
      return y == null ? null : await widget.sunucu.fotoAdresi(y);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _adres,
      builder: (context, s) {
        final adres = s.data;
        if (adres == null) return widget.yedek;
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              adres,
              webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => widget.yedek,
            ),
            PositionedDirectional(
              start: 12,
              bottom: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: Text(
                    dil(
                      'Ayın kapağı · gezgin fotoğrafı',
                      'Cover of the month · traveller photo',
                    ),
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
