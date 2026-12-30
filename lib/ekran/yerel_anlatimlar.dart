import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/pilot_bolge.dart';
import '../model/yerel_yer.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'kasif_adi.dart';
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

  Map<String, String> _adlar = const {};

  Future<List<YerelYer>> _getir() async {
    final l = await widget.sunucu.sehirYerelYerleri(widget.sehir.id);
    _adlar = await kasifAdlariYukle(widget.sunucu, 'yer', [
      for (final y in l) '${y.id}',
    ]);
    return l;
  }

  void _yenile() => setState(() {
    _liste = _getir();
  });

  void _bildir(String mesaj) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }

  Future<void> _anlat() async {
    final k = widget.konum;
    if (k == null || !widget.sehir.iceriyorMu(k)) return;
    if (!await katkiTanitimi(context) || !mounted) return;
    final sonuc = await showDialog<(String, String, String)>(
      context: context,
      builder: (_) => const _AnlatimPenceresi(),
    );
    if (sonuc == null) return;
    try {
      final id = await widget.sunucu.yerelYerOner(
        sehir: widget.sehir.id,
        ad: sonuc.$1,
        anlatim: sonuc.$2,
        enlem: k.latitude,
        boylam: k.longitude,
      );
      final adli =
          id == null ||
          await kasifAdiYaz(widget.sunucu, 'yer', ['$id'], sonuc.$3);
      await kasifAdiSakla(sonuc.$3);
      _bildir(
        adli
            ? ceviri.tesekkurler3GezginBurayiBiliyorumDeyince
            : ceviri.katkiGittiAdYazilamadi,
      );
      _yenile();
    } on SunucuHatasi catch (h) {
      _bildir(
        h.mesaj.contains('Uygunsuz')
            ? ceviri.metindeUygunsuzBirSozVar
            : sinirMesaji(h) ?? ceviri.gonderilemedi,
      );
    }
  }

  Future<void> _dogrula(YerelYer y) async {
    try {
      await widget.sunucu.yerelYerDogrula(y.id);
      _yenile();
    } on Object {
      _bildir(ceviri.kaydedilemedi);
    }
  }

  Future<void> _sikayet(YerelYer y) async {
    try {
      await widget.sunucu.yerelYerSikayet(y.id);
      _bildir(ceviri.bildiriminAlindi);
    } on Object catch (e) {
      _bildir(sinirMesaji(e) ?? ceviri.gonderilemedi);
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
            Text(ceviri.yerelAnlatimlar, style: yazi.titleMedium),
            const SizedBox(height: 4),
            Text(
              ceviri.yerelAnlatimAciklama,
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
                if (s.hasError) return YuklenemediSatiri(yenidenDene: _yenile);
                if (l.isEmpty) {
                  return Text(
                    ceviri.henuzAnlatilanBirYerYok,
                    style: yazi.bodyMedium,
                  );
                }
                return Column(
                  children: [
                    for (final y in l)
                      _YerelYerSatiri(
                        key: ValueKey('yerel-${y.id}'),
                        yer: y,
                        kasif: _adlar['${y.id}'],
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
              label: Text(ceviri.bulundugunYeriAnlat),
            ),
            if (!burada)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  ceviri.birYeriAnlatmakIcinOYerde,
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
    this.kasif,
    required this.dogrula,
    required this.sikayet,
  });

  final YerelYer yer;
  final String? kasif;
  final VoidCallback dogrula;
  final VoidCallback sikayet;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final durum = yer.onaylandi
        ? null
        : yer.durum == 'onay'
        ? ceviri.inceleniyor
        : ceviri.dogrulama01(yer.dogrulama, YerelYer.gerekenDogrulama);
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
          KasifSatiri(ad: kasif),
          Row(
            children: [
              if (yer.dogrulanabilir)
                TextButton(
                  onPressed: dogrula,
                  child: Text(ceviri.burayiBiliyorum),
                ),
              if (yer.dogruladim)
                Text(
                  ceviri.dogruladin,
                  style: yazi.labelSmall?.copyWith(
                    color: MolaRenk.metinIkincil,
                  ),
                ),
              const Spacer(),
              if (!yer.benim)
                TextButton(
                  onPressed: sikayet,
                  child: Text(
                    ceviri.sikayetEt,
                    style: TextStyle(color: MolaRenk.metinIkincil),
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
  final _kasif = TextEditingController();

  @override
  void dispose() {
    _ad.dispose();
    _anlatim.dispose();
    _kasif.dispose();
    super.dispose();
  }

  bool get _tamam =>
      _ad.text.trim().length >= 3 && _anlatim.text.trim().length >= 20;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(ceviri.bulundugunYeriAnlat),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ceviri.yerelAnlatimSonucu,
              style: TextStyle(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 8),
            TextField(
              key: const ValueKey('yerel-ad'),
              controller: _ad,
              maxLength: 80,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: ceviri.yerinAdi),
            ),
            TextField(
              key: const ValueKey('yerel-anlatim'),
              controller: _anlatim,
              maxLength: 1000,
              minLines: 3,
              maxLines: 8,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: ceviri.neAnlatilir,
                helperText: ceviri.konumSuAnkiYerindenAlinir,
              ),
            ),
            KasifAdiAlani(denetim: _kasif),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          onPressed: _tamam
              ? () {
                  if (kasifAdiUyarisi(_kasif.text) != null) return;
                  Navigator.pop(context, (
                    _ad.text.trim(),
                    _anlatim.text.trim(),
                    kasifAdiTemiz(_kasif.text),
                  ));
                }
              : null,
          child: Text(ceviri.gonder),
        ),
      ],
    );
  }
}
