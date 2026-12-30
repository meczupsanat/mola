import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../dil.dart';
import '../model/mekan.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'kasif_adi.dart';
import 'katkilar.dart';
import 'tesekkur.dart';

/// Kaydın en uzun süresi (saniye).
const enUzunSesSn = 120;

/// "Bu yeri kendi sesinle anlat": kayıt yalnız kullanıcı düğmeye basınca
/// başlar, en çok 2 dakika sürer, gönderilmeden dinlenebilir.
Future<void> sesKaydiAc(
  BuildContext context,
  Mekan mekan,
  Sunucu sunucu,
) async {
  if (!await katkiTanitimi(context) || !context.mounted) return;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _SesKaydi(mekan: mekan, sunucu: sunucu),
  );
}

class _SesKaydi extends StatefulWidget {
  const _SesKaydi({required this.mekan, required this.sunucu});

  final Mekan mekan;
  final Sunucu sunucu;

  @override
  State<_SesKaydi> createState() => _SesKaydiState();
}

class _SesKaydiState extends State<_SesKaydi> {
  final _kaydedici = AudioRecorder();
  final _calar = AudioPlayer();
  final _kasif = TextEditingController();
  Timer? _sayac;
  int _saniye = 0;
  bool _kayitta = false;
  bool _izin = false;
  bool _gonderiliyor = false;
  String? _dosya;

  @override
  void dispose() {
    _sayac?.cancel();
    _kasif.dispose();
    unawaited(_kaydedici.dispose());
    unawaited(_calar.dispose());
    super.dispose();
  }

  void _bildir(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _basla() async {
    if (!await _kaydedici.hasPermission()) {
      _bildir(ceviri.mikrofonIzniVerilmedi);
      return;
    }
    final dizin = await getTemporaryDirectory();
    final yol =
        '${dizin.path}/mola-ses-${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _calar.stop();
    await _kaydedici.start(
      const RecordConfig(
        encoder: AudioEncoder.aacLc,
        bitRate: 64000,
        numChannels: 1,
      ),
      path: yol,
    );
    setState(() {
      _kayitta = true;
      _saniye = 0;
      _dosya = null;
    });
    _sayac = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _saniye++);
      if (_saniye >= enUzunSesSn) unawaited(_dur());
    });
  }

  Future<void> _dur() async {
    _sayac?.cancel();
    final yol = await _kaydedici.stop();
    if (!mounted) return;
    setState(() {
      _kayitta = false;
      _dosya = _saniye >= 3 ? yol : null;
    });
    if (_saniye < 3) {
      _bildir(ceviri.kayitCokKisaOldu);
    }
  }

  Future<void> _dinle() async {
    final d = _dosya;
    if (d == null) return;
    await _calar.setFilePath(d);
    await _calar.play();
  }

  Future<void> _gonder() async {
    final d = _dosya;
    if (d == null || !_izin || kasifAdiUyarisi(_kasif.text) != null) return;
    setState(() => _gonderiliyor = true);
    try {
      final ad = kasifAdiTemiz(_kasif.text);
      final yol = await widget.sunucu.sesGonder(
        mekanId: widget.mekan.id,
        mekanAdi: widget.mekan.ad,
        ses: await File(d).readAsBytes(),
        sureSn: _saniye.clamp(3, enUzunSesSn),
        izin: _izin,
      );
      final adli = await kasifAdiYaz(widget.sunucu, 'ses', [yol], ad);
      unawaited(kasifAdiSakla(ad));
      unawaited(File(d).delete().catchError((Object _) => File(d)));
      if (!mounted) return;
      _bildir(
        adli
            ? ceviri.tesekkurlerSesIncelendiktenSonraYerinSayfasinda
            : ceviri.katkiGittiAdYazilamadi,
      );
      Navigator.pop(context);
    } on SunucuHatasi catch (h) {
      if (!mounted) return;
      setState(() => _gonderiliyor = false);
      _bildir(
        h.mesaj.contains('sınır')
            ? dil('Bugün için sınır doldu.', "Today's limit is reached.")
            : ceviri.gonderilemedi,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _gonderiliyor = false);
      _bildir(ceviri.gonderilemedi);
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final dk = '${_saniye ~/ 60}:${(_saniye % 60).toString().padLeft(2, '0')}';
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ceviri.m0KendiSesinleAnlat(widget.mekan.ad),
              style: yazi.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              ceviri.buraninHikayesiniYaDaSeninBildigini,
              style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                FilledButton.icon(
                  key: const ValueKey('ses-kayit'),
                  onPressed: _gonderiliyor ? null : (_kayitta ? _dur : _basla),
                  icon: Icon(_kayitta ? Icons.stop : Icons.mic),
                  label: Text(
                    _kayitta
                        ? ceviri.durdur
                        : (_dosya == null
                              ? ceviri.kaydiBaslat
                              : ceviri.yenidenKaydet),
                  ),
                ),
                const SizedBox(width: 12),
                Text('$dk / 2:00', style: yazi.bodyMedium),
                const Spacer(),
                if (_dosya != null && !_kayitta)
                  IconButton(
                    tooltip: ceviri.dinle,
                    onPressed: _dinle,
                    icon: const Icon(Icons.play_arrow),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              key: const ValueKey('ses-izin'),
              contentPadding: EdgeInsets.zero,
              value: _izin,
              onChanged: (v) => setState(() => _izin = v == true),
              title: Text(ceviri.sesBenimMolaNinBuKaydi, style: yazi.bodySmall),
            ),
            KasifAdiAlani(denetim: _kasif),
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton(
                key: const ValueKey('ses-gonder'),
                onPressed:
                    _dosya != null && _izin && !_gonderiliyor && !_kayitta
                    ? _gonder
                    : null,
                child: Text(ceviri.gonder),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Yerin sayfasında: onaylı yerel sesler ve "kendi sesinle anlat".
class YerinSesleri extends StatefulWidget {
  const YerinSesleri({
    super.key,
    required this.mekan,
    required this.sunucu,
    this.anlat = true,
  });

  final Mekan mekan;
  final Sunucu sunucu;

  /// Ses kaydetme düğmesi burada mı durur.
  final bool anlat;

  @override
  State<YerinSesleri> createState() => _YerinSesleriState();
}

class _YerinSesleriState extends State<YerinSesleri> {
  late final Future<List<(String, int)>> _liste = widget.sunucu
      .mekanSesleri(widget.mekan.id)
      .catchError((Object _) => const <(String, int)>[]);
  late final Future<Map<String, (int, bool)>> _tesekkurler = _liste.then(
    (l) => tesekkurleriYukle(widget.sunucu, 'ses', [for (final (y, _) in l) y]),
  );
  late final Future<Map<String, String>> _adlar = _liste.then(
    (l) => kasifAdlariYukle(widget.sunucu, 'ses', [for (final (y, _) in l) y]),
  );
  final _calar = AudioPlayer();
  String? _calan;

  @override
  void dispose() {
    unawaited(_calar.dispose());
    super.dispose();
  }

  Future<void> _cal(String yol) async {
    if (_calan == yol) {
      await _calar.stop();
      setState(() => _calan = null);
      return;
    }
    setState(() => _calan = yol);
    try {
      await _calar.setUrl(
        await widget.sunucu.fotoAdresi(yol, depo: Sunucu.sesDeposu),
      );
      await _calar.play();
    } on Object {
      if (mounted) setState(() => _calan = null);
    }
    if (mounted && _calan == yol) setState(() => _calan = null);
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return FutureBuilder<List<(String, int)>>(
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const <(String, int)>[];
        final anlat = widget.anlat && !kIsWeb;
        if (l.isEmpty && !anlat) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (l.isNotEmpty)
                Text(ceviri.gezginlerinSesinden, style: yazi.titleSmall),
              for (final (i, (yol, sn)) in l.indexed)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _calan == yol ? Icons.stop_circle : Icons.play_circle,
                    color: MolaRenk.altin,
                  ),
                  title: Text(ceviri.anlatim0(i + 1)),
                  subtitle: FutureBuilder<Map<String, String>>(
                    future: _adlar,
                    builder: (context, a) => KasifSatiri(ad: a.data?[yol]),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${sn ~/ 60}:${(sn % 60).toString().padLeft(2, '0')}',
                      ),
                      FutureBuilder<Map<String, (int, bool)>>(
                        future: _tesekkurler,
                        builder: (context, t) => TesekkurDugmesi(
                          tur: 'ses',
                          hedef: yol,
                          sunucu: widget.sunucu,
                          sayi: t.data?[yol]?.$1 ?? 0,
                          benim: t.data?[yol]?.$2 ?? false,
                          kucuk: true,
                        ),
                      ),
                    ],
                  ),
                  onTap: () => _cal(yol),
                ),
              if (anlat)
                TextButton.icon(
                  key: const ValueKey('yer-ses-anlat'),
                  onPressed: () =>
                      sesKaydiAc(context, widget.mekan, widget.sunucu),
                  icon: const Icon(Icons.mic_none),
                  label: Text(ceviri.buYeriKendiSesinleAnlat),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Onay ekranında bir ses kaydı: dinle, kontrol et, onayla ya da reddet.
class SesOnayKarti extends StatefulWidget {
  const SesOnayKarti({
    super.key,
    required this.ses,
    required this.sunucu,
    required this.bitti,
  });

  final OnayBekleyenSes ses;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<SesOnayKarti> createState() => _SesOnayKartiState();
}

/// Onaydan önce bakılacaklar (ses).
const sesOnayKontrolleri = [
  ('Ses bu yerle ilgili', 'The recording is about this place'),
  (
    'Ad, adres ya da kişisel bilgi söylenmiyor',
    'No names, addresses or personal details',
  ),
  (
    'Müzik ya da başkasına ait kayıt yok',
    'No music or someone else\'s recording',
  ),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _SesOnayKartiState extends State<SesOnayKarti> {
  final _calar = AudioPlayer();
  late final Future<Map<String, String>> _ad = kasifAdlariYukle(
    widget.sunucu,
    'ses',
    [widget.ses.yol],
  );
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;

  @override
  void dispose() {
    unawaited(_calar.dispose());
    super.dispose();
  }

  Future<void> _dinle() async {
    try {
      await _calar.setUrl(
        await widget.sunucu.fotoAdresi(widget.ses.yol, depo: Sunucu.sesDeposu),
      );
      await _calar.play();
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ceviri.sesAcilamadi)));
      }
    }
  }

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.sesKarar(widget.ses.id, onay);
      widget.bitti();
    } on Object {
      if (mounted) setState(() => _gonderiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.ses;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(s.mekanAdi ?? s.mekanId, style: yazi.titleSmall),
              ),
              Text(
                '${s.sureSn ~/ 60}:${(s.sureSn % 60).toString().padLeft(2, '0')}',
              ),
              IconButton(
                tooltip: ceviri.dinle,
                onPressed: _dinle,
                icon: const Icon(Icons.play_arrow),
              ),
            ],
          ),
          FutureBuilder<Map<String, String>>(
            future: _ad,
            builder: (_, a) => KasifSatiri(ad: a.data?[s.yol], satir: 2),
          ),
          for (final (i, (tr, en)) in sesOnayKontrolleri.indexed)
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
                child: Text(ceviri.reddet),
              ),
              const SizedBox(width: 12),
              FilledButton(
                onPressed:
                    _gonderiliyor || _bakildi.length < sesOnayKontrolleri.length
                    ? null
                    : () => _karar(true),
                child: Text(ceviri.onayla),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
