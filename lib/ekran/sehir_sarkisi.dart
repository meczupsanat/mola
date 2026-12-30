import 'dart:async';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/pilot_bolge.dart';
import '../model/sehir_sarkisi.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'katkilar.dart';

/// İçinde bulunulan aydan sonraki ay, yılıyla: "Ocak 2027". Sunucu ayı
/// İstanbul saatiyle böler.
String sonrakiAy(BuildContext context, {DateTime? simdi}) {
  final n = (simdi ?? DateTime.now()).toUtc().add(const Duration(hours: 3));
  return MaterialLocalizations.of(context)
      .formatMonthYear(DateTime(n.year, n.month + 1));
}

/// Şarkı dosyasının en büyük boyutu (bayt).
const enBuyukSarki = 8 * 1024 * 1024;

/// Şehrin sayfasında: gezginlerin gönderdiği şarkılar, oylama ve
/// "Şarkını gönder". Oylar her ay baştan sayılır; ayın en çok oy alanı,
/// sonraki ay boyunca "şehrin şarkısı"dır. Şarkı kendiliğinden çalmaz; yalnız
/// kullanıcı basınca çalar.
class SehirSarkisiBolumu extends StatefulWidget {
  const SehirSarkisiBolumu({
    super.key,
    required this.sehir,
    required this.sunucu,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;

  @override
  State<SehirSarkisiBolumu> createState() => _SehirSarkisiBolumuState();
}

class _SehirSarkisiBolumuState extends State<SehirSarkisiBolumu> {
  final _calar = AudioPlayer();
  List<SehirSarkisi>? _liste;
  SehirSarkisi? _secilen;
  int? _calan;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    unawaited(_getir());
  }

  @override
  void dispose() {
    unawaited(_calar.dispose());
    super.dispose();
  }

  Future<void> _getir() async {
    try {
      final (l, secilen) = await (
        widget.sunucu.sehirSarkilari(widget.sehir.id),
        widget.sunucu.sehrinSarkisi(widget.sehir.id),
      ).wait;
      if (!mounted) return;
      setState(() {
        _liste = l;
        _secilen = secilen;
        _hata = false;
      });
    } on Object {
      if (mounted) setState(() => _hata = true);
    }
  }

  void _bildir(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _cal(SehirSarkisi s) async {
    if (_calan == s.id) {
      await _calar.stop();
      setState(() => _calan = null);
      return;
    }
    setState(() => _calan = s.id);
    try {
      await _calar.setUrl(
        await widget.sunucu.fotoAdresi(s.yol, depo: Sunucu.sarkiDeposu),
      );
      unawaited(_calar.play());
    } on Object {
      if (mounted) setState(() => _calan = null);
      _bildir(ceviri.sarkiAcilamadi);
    }
  }

  Future<void> _oyla(SehirSarkisi s) async {
    final yeni = !s.oyladim;
    setState(() {
      _liste = [
        for (final x in _liste ?? const <SehirSarkisi>[])
          x.id == s.id ? x.oyuDegistir(yeni) : x,
      ];
    });
    try {
      await widget.sunucu.sarkiOyla(s.id, yeni);
    } on Object {
      unawaited(_getir());
    }
  }

  Future<void> _telif(SehirSarkisi s) async {
    final evet = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(ceviri.telifBildirimi),
        content: Text(ceviri.m0BaskasinaAitBirEserYa(s.eserAdi)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(ceviri.vazgec),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(ceviri.bildir),
          ),
        ],
      ),
    );
    if (evet != true) return;
    try {
      await widget.sunucu.sarkiTelifBildir(s.id);
      _bildir(ceviri.bildiriminAlindi);
    } on Object catch (e) {
      _bildir(sinirMesaji(e) ?? ceviri.gonderilemedi);
    }
  }

  Future<void> _gonder() async {
    if (!await katkiTanitimi(context) || !mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) =>
          _SarkiGonderPenceresi(sehir: widget.sehir, sunucu: widget.sunucu),
    );
    if (ok == true) {
      _bildir(ceviri.tesekkurlerSarkinIncelendiktenSonraOylamayaAcilir);
    }
  }

  Widget _calDugmesi(SehirSarkisi s) => IconButton(
    tooltip: _calan == s.id ? ceviri.durdur : ceviri.dinle,
    onPressed: () => _cal(s),
    icon: Icon(
      _calan == s.id ? Icons.stop_circle : Icons.play_circle,
      color: MolaRenk.altin,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final l = _liste ?? const <SehirSarkisi>[];
    return CamKutu(
      key: const ValueKey('sehir-sarkisi'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(ceviri.sehrinSarkisi, style: yazi.titleMedium),
            const SizedBox(height: 4),
            Text(
              '${ceviri.gezginlerinKendiSarkilariYaDaKendi} '
              '${ceviri.sarkiKazanirsa(sonrakiAy(context))}',
              key: const ValueKey('sarki-kurali'),
              style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 8),
            if (_secilen case final s?) ...[
              DecoratedBox(
                key: const ValueKey('ayin-sarkisi'),
                decoration: BoxDecoration(
                  color: MolaRenk.altin.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: MolaRenk.altin.withValues(alpha: 0.45),
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsetsDirectional.only(end: 12),
                  leading: _calDugmesi(s),
                  title: Text('★ ${s.eserAdi}'),
                  subtitle: Text('${ceviri.buAyinSarkisi} · ${s.gorunenAd}'),
                ),
              ),
              const SizedBox(height: 12),
              if (l.isNotEmpty)
                Text(ceviri.buAyinOylamasi, style: yazi.titleSmall),
            ],
            if (_hata)
              YuklenemediSatiri(yenidenDene: () => unawaited(_getir()))
            else if (_liste != null && l.isEmpty)
              Text(ceviri.henuzSarkiYok, style: yazi.bodyMedium),
            for (final s in l)
              ListTile(
                key: ValueKey('sarki-${s.id}'),
                contentPadding: EdgeInsets.zero,
                leading: _calDugmesi(s),
                title: Text(s.eserAdi),
                subtitle: Text(
                  '${s.gorunenAd} · '
                  '${s.ozgun ? ceviri.ozgun : ceviri.anonimKendiSeslendirmesi}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!s.benim)
                      IconButton(
                        tooltip: ceviri.oyVer,
                        onPressed: () => _oyla(s),
                        icon: Icon(
                          s.oyladim ? Icons.favorite : Icons.favorite_border,
                          color: MolaRenk.altin,
                        ),
                      ),
                    Text('${s.oy}'),
                    PopupMenuButton<String>(
                      onSelected: (_) => _telif(s),
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: 'telif',
                          child: Text(ceviri.telifBildir),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              key: const ValueKey('sarki-gonder'),
              onPressed: _gonder,
              icon: const Icon(Icons.library_music_outlined),
              label: Text(ceviri.sarkiniGonder),
            ),
          ],
        ),
      ),
    );
  }
}

class _SarkiGonderPenceresi extends StatefulWidget {
  const _SarkiGonderPenceresi({required this.sehir, required this.sunucu});

  final PilotBolge sehir;
  final Sunucu sunucu;

  @override
  State<_SarkiGonderPenceresi> createState() => _SarkiGonderPenceresiState();
}

class _SarkiGonderPenceresiState extends State<_SarkiGonderPenceresi> {
  final _eser = TextEditingController();
  final _ad = TextEditingController();
  bool _ozgun = true;
  bool _beyan = false;
  bool _izin = false;
  bool _gonderiliyor = false;
  String? _dosyaAdi;
  Uint8List? _veri;
  String? _hata;

  @override
  void dispose() {
    _eser.dispose();
    _ad.dispose();
    super.dispose();
  }

  bool get _tamam =>
      _veri != null &&
      _eser.text.trim().length >= 2 &&
      _ad.text.trim().length >= 2 &&
      _beyan &&
      _izin &&
      !_gonderiliyor;

  Future<void> _sec() async {
    final l = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['mp3', 'm4a'],
    );
    final f = l.firstOrNull;
    if (f == null) return;
    final boy = await f.length() ?? 0;
    if (boy > enBuyukSarki) {
      setState(() {
        _veri = null;
        _dosyaAdi = null;
        _hata = ceviri.dosyaEnCok8MbOlabilir;
      });
      return;
    }
    final veri = await f.readAsBytes();
    if (!mounted) return;
    setState(() {
      _veri = veri;
      _dosyaAdi = f.name;
      _hata = null;
    });
  }

  Future<void> _gonder() async {
    final veri = _veri;
    if (veri == null) return;
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.sarkiGonder(
        sehir: widget.sehir.id,
        eserAdi: _eser.text.trim(),
        gorunenAd: _ad.text.trim(),
        ozgun: _ozgun,
        ses: veri,
        mp3: (_dosyaAdi ?? '').toLowerCase().endsWith('.mp3'),
        beyan: _beyan,
        izin: _izin,
      );
      if (mounted) Navigator.pop(context, true);
    } on SunucuHatasi catch (h) {
      if (!mounted) return;
      setState(() {
        _gonderiliyor = false;
        _hata = h.mesaj.contains('Uygunsuz')
            ? ceviri.addaUygunsuzBirSozVar
            : h.mesaj.contains('sınır')
            ? dil('Bu hafta için sınır doldu.', "This week's limit is reached.")
            : ceviri.gonderilemedi;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _gonderiliyor = false;
        _hata = ceviri.gonderilemedi;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return AlertDialog(
      title: Text(ceviri.sarkiniGonder),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              ceviri.sarkiGonderAciklama(sonrakiAy(context)),
              style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _eser,
              maxLength: 80,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: ceviri.eserinAdi),
            ),
            TextField(
              controller: _ad,
              maxLength: 40,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: ceviri.gorunecekAd,
                helperText: ceviri.takmaAdDaOlabilir,
              ),
            ),
            const SizedBox(height: 8),
            RadioGroup<bool>(
              groupValue: _ozgun,
              onChanged: (v) => setState(() => _ozgun = v ?? true),
              child: Column(
                children: [
                  RadioListTile<bool>(
                    contentPadding: EdgeInsets.zero,
                    value: true,
                    title: Text(ceviri.kendiSarkim),
                  ),
                  RadioListTile<bool>(
                    contentPadding: EdgeInsets.zero,
                    value: false,
                    title: Text(ceviri.anonimBirEseriBenSeslendirdim),
                  ),
                ],
              ),
            ),
            OutlinedButton.icon(
              onPressed: _sec,
              icon: const Icon(Icons.attach_file),
              label: Text(_dosyaAdi ?? ceviri.dosyaSecMp3M4a),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _beyan,
              onChanged: (v) => setState(() => _beyan = v == true),
              title: Text(ceviri.eserVeKayitBanaAitYa, style: yazi.bodySmall),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _izin,
              onChanged: (v) => setState(() => _izin = v == true),
              title: Text(
                ceviri.molaNinBuKaydiUygulamadaUcretsiz,
                style: yazi.bodySmall,
              ),
            ),
            if (_hata != null)
              Text(
                _hata!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _gonderiliyor ? null : () => Navigator.pop(context, false),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          onPressed: _tamam ? _gonder : null,
          child: Text(ceviri.gonder),
        ),
      ],
    );
  }
}

/// Onay ekranında bir şarkı.
class SarkiOnayKarti extends StatefulWidget {
  const SarkiOnayKarti({
    super.key,
    required this.sarki,
    required this.sunucu,
    required this.bitti,
  });

  final SehirSarkisi sarki;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<SarkiOnayKarti> createState() => _SarkiOnayKartiState();
}

/// Onaydan önce bakılacaklar (şarkı).
const sarkiOnayKontrolleri = [
  ('Tanıdık bir şarkı ya da kayıt değil', 'Not a known song or recording'),
  (
    'Anonimse: düzenleme gönderenin kendi yorumu',
    'If anonymous: the arrangement is the sender\'s own',
  ),
  ('Uygunsuz söz yok', 'No inappropriate words'),
];

class _SarkiOnayKartiState extends State<SarkiOnayKarti> {
  final _calar = AudioPlayer();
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
        await widget.sunucu.fotoAdresi(
          widget.sarki.yol,
          depo: Sunucu.sarkiDeposu,
        ),
      );
      unawaited(_calar.play());
    } on Object {
      // Açılamazsa onay düğmesi yine de kontrol listesine bağlı kalır.
    }
  }

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.sarkiKarar(widget.sarki.id, onay);
      widget.bitti();
    } on Object {
      if (mounted) setState(() => _gonderiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.sarki;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${s.eserAdi} · ${s.gorunenAd}',
                  style: yazi.titleSmall,
                ),
              ),
              IconButton(
                tooltip: ceviri.dinle,
                onPressed: _dinle,
                icon: const Icon(Icons.play_arrow),
              ),
              IconButton(
                tooltip: ceviri.durdur,
                onPressed: _calar.stop,
                icon: const Icon(Icons.stop),
              ),
            ],
          ),
          Text(
            '${s.sehir ?? ''} · ${s.ozgun ? ceviri.ozgun : ceviri.anonim}'
            '${s.durum == 'gizli' ? ceviri.m0TelifBildirimiyleGizlendi(s.telif) : ''}',
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          for (final (i, (tr, en)) in sarkiOnayKontrolleri.indexed)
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
                    _gonderiliyor ||
                        _bakildi.length < sarkiOnayKontrolleri.length
                    ? null
                    : () => _karar(true),
                child: Text(ceviri.oylamayaAc),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
