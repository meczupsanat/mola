import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/pilot_bolge.dart';
import '../model/yerel_yer.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'katkilar.dart';

/// Şehrin sayfasında: gezginlerin anlattığı, yazılı kaynağı olmayan yerler.
/// Onaylananlar herkese görünür; doğrulama bekleyenlerde başkaları
/// "Burayı biliyorum" diyebilir. Yeni yer yalnız o yerdeyken anlatılır.
class YerelAnlatimlar extends StatefulWidget {
  const YerelAnlatimlar({
    super.key,
    required this.sehir,
    required this.sunucu,
    this.konum,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final LatLng? konum;

  @override
  State<YerelAnlatimlar> createState() => _YerelAnlatimlarState();
}

class _YerelAnlatimlarState extends State<YerelAnlatimlar> {
  late Future<List<YerelYer>> _liste = _getir();

  Future<List<YerelYer>> _getir() => widget.sunucu
      .sehirYerelYerleri(widget.sehir.id)
      .catchError((Object _) => const <YerelYer>[]);

  void _yenile() => setState(() => _liste = _getir());

  void _bildir(String mesaj) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }

  Future<void> _anlat() async {
    final k = widget.konum;
    if (k == null || !widget.sehir.iceriyorMu(k)) return;
    if (!await katkiTanitimi(context) || !mounted) return;
    final sonuc = await showDialog<(String, String)>(
      context: context,
      builder: (_) => const _AnlatimPenceresi(),
    );
    if (sonuc == null) return;
    try {
      await widget.sunucu.yerelYerOner(
        sehir: widget.sehir.id,
        ad: sonuc.$1,
        anlatim: sonuc.$2,
        enlem: k.latitude,
        boylam: k.longitude,
      );
      _bildir(
        dil(
          'Teşekkürler. 3 gezgin "Burayı biliyorum" deyince incelemeye gider.',
          'Thanks. Once 3 travellers confirm it, it goes for review.',
        ),
      );
      _yenile();
    } on SunucuHatasi catch (h) {
      _bildir(
        h.mesaj.contains('Uygunsuz')
            ? dil(
                'Metinde uygunsuz bir söz var.',
                'The text has an inappropriate word.',
              )
            : h.mesaj.contains('sınır')
            ? dil('Bugün için sınır doldu.', "Today's limit is reached.")
            : dil('Gönderilemedi.', 'Could not send.'),
      );
    }
  }

  Future<void> _dogrula(YerelYer y) async {
    try {
      await widget.sunucu.yerelYerDogrula(y.id);
      _yenile();
    } on Object {
      _bildir(dil('Kaydedilemedi.', 'Could not save.'));
    }
  }

  Future<void> _sikayet(YerelYer y) async {
    try {
      await widget.sunucu.yerelYerSikayet(y.id);
      _bildir(dil('Bildirimin alındı.', 'Thanks, we got your report.'));
    } on Object {
      _bildir(dil('Gönderilemedi.', 'Could not send.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final k = widget.konum;
    final burada = k != null && widget.sehir.iceriyorMu(k);
    return CamKutu(
      key: const ValueKey('sehir-yerel-anlatimlar'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dil('Yerel anlatımlar', 'Local accounts'),
              style: yazi.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              dil(
                'Kitaplarda yazmayan ama buranın insanlarının bildiği yerler. '
                    'Bir yeri anlatırsan ve onaylanırsa 100 puan, doğruladığın '
                    'yer onaylanırsa 20 puan kazanırsın.',
                "Places no book mentions but locals know. If a place you "
                    "describe is approved you earn 100 points; 20 for each "
                    "place you confirm that gets approved.",
              ),
              style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<YerelYer>>(
              future: _liste,
              builder: (context, s) {
                final l = s.data ?? const <YerelYer>[];
                if (s.connectionState != ConnectionState.done) {
                  return const SizedBox(height: 8);
                }
                if (l.isEmpty) {
                  return Text(
                    dil('Henüz anlatılan bir yer yok.', 'No places yet.'),
                    style: yazi.bodyMedium,
                  );
                }
                return Column(
                  children: [
                    for (final y in l)
                      _YerelYerSatiri(
                        key: ValueKey('yerel-${y.id}'),
                        yer: y,
                        dogrula: () => _dogrula(y),
                        sikayet: () => _sikayet(y),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              key: const ValueKey('yerel-anlat'),
              onPressed: burada ? _anlat : null,
              icon: const Icon(Icons.record_voice_over_outlined),
              label: Text(
                dil('Bulunduğun yeri anlat', 'Describe where you are'),
              ),
            ),
            if (!burada)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  dil(
                    'Bir yeri anlatmak için o yerde olman gerekiyor.',
                    'You need to be at the place to describe it.',
                  ),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _YerelYerSatiri extends StatelessWidget {
  const _YerelYerSatiri({
    super.key,
    required this.yer,
    required this.dogrula,
    required this.sikayet,
  });

  final YerelYer yer;
  final VoidCallback dogrula;
  final VoidCallback sikayet;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final durum = yer.onaylandi
        ? null
        : yer.durum == 'onay'
        ? dil('İnceleniyor', 'Under review')
        : dil(
            'Doğrulama: ${yer.dogrulama}/${YerelYer.gerekenDogrulama}',
            'Confirmations: ${yer.dogrulama}/${YerelYer.gerekenDogrulama}',
          );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(yer.ad, style: yazi.titleSmall)),
              if (durum != null)
                Text(
                  durum,
                  style: yazi.labelSmall?.copyWith(color: MolaRenk.altin),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(yer.anlatim, style: yazi.bodyMedium),
          Row(
            children: [
              if (yer.dogrulanabilir)
                TextButton(
                  onPressed: dogrula,
                  child: Text(dil('Burayı biliyorum', 'I know this place')),
                ),
              if (yer.dogruladim)
                Text(
                  dil('Doğruladın', 'You confirmed'),
                  style: yazi.labelSmall?.copyWith(
                    color: MolaRenk.metinIkincil,
                  ),
                ),
              const Spacer(),
              if (!yer.benim)
                TextButton(
                  onPressed: sikayet,
                  child: Text(
                    dil('Şikâyet et', 'Report'),
                    style: const TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnlatimPenceresi extends StatefulWidget {
  const _AnlatimPenceresi();

  @override
  State<_AnlatimPenceresi> createState() => _AnlatimPenceresiState();
}

class _AnlatimPenceresiState extends State<_AnlatimPenceresi> {
  final _ad = TextEditingController();
  final _anlatim = TextEditingController();

  @override
  void dispose() {
    _ad.dispose();
    _anlatim.dispose();
    super.dispose();
  }

  bool get _tamam =>
      _ad.text.trim().length >= 3 && _anlatim.text.trim().length >= 20;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(dil('Bulunduğun yeri anlat', 'Describe where you are')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              key: const ValueKey('yerel-ad'),
              controller: _ad,
              maxLength: 80,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: dil('Yerin adı', 'Name of the place'),
              ),
            ),
            TextField(
              key: const ValueKey('yerel-anlatim'),
              controller: _anlatim,
              maxLength: 1000,
              minLines: 3,
              maxLines: 8,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: dil('Ne anlatılır?', 'What do people tell?'),
                helperText: dil(
                  'Konum şu anki yerinden alınır.',
                  'Your current location is used.',
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(dil('Vazgeç', 'Cancel')),
        ),
        FilledButton(
          onPressed: _tamam
              ? () => Navigator.pop(context, (
                  _ad.text.trim(),
                  _anlatim.text.trim(),
                ))
              : null,
          child: Text(dil('Gönder', 'Send')),
        ),
      ],
    );
  }
}
