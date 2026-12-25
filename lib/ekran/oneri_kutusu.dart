import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/oneri.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'panel.dart';

/// Öneri kutusunu açar.
Future<void> oneriKutusuAc(BuildContext context, Sunucu sunucu) =>
    molaSayfasiAc<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => OneriKutusuEkrani(sunucu: sunucu),
      ),
    );

/// Öneri kutusu (25 Aralık 2026): MOLA ile ilgili her şey önerilebilir,
/// öneren 30 günlük oylamaya açar. Geçen öneri MOLA ekibine gelir.
class OneriKutusuEkrani extends StatefulWidget {
  const OneriKutusuEkrani({super.key, required this.sunucu, this.saat});

  final Sunucu sunucu;
  final DateTime Function()? saat;

  @override
  State<OneriKutusuEkrani> createState() => _OneriKutusuEkraniState();
}

class _OneriKutusuEkraniState extends State<OneriKutusuEkrani> {
  List<Oneri>? _liste;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final l = await widget.sunucu.oneriKutusu();
      if (mounted) {
        setState(() {
          _liste = l;
          _hata = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  void _soyle(String s) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  Future<void> _oyla(Oneri o, int deger) async {
    if (o.benim || !o.oylamada) return;
    final yeni = o.oyum == deger ? 0 : deger;
    setState(() {
      _liste = [
        for (final x in _liste ?? const <Oneri>[])
          x.id == o.id ? x.oyla(yeni) : x,
      ];
    });
    try {
      await widget.sunucu.oneriKutusuOyla(o.id, yeni);
    } catch (_) {
      _soyle(dil('Oy gönderilemedi.', 'Could not send the vote.'));
      await _yukle();
    }
  }

  Future<void> _yaz() async {
    final sonuc = await molaPaneliAc<(String, String)>(
      context,
      backgroundColor: MolaRenk.yuzey,
      builder: (_) =>
          _OneriYazPaneli(liste: _liste ?? const [], oyVer: (o) => _oyla(o, 1)),
    );
    if (sonuc == null) return;
    try {
      await widget.sunucu.oneriYaz(sonuc.$1, sonuc.$2);
      _soyle(
        dil(
          'Önerin 30 günlük oylamaya açıldı.',
          'Your suggestion is open for a 30-day vote.',
        ),
      );
      await _yukle();
    } catch (e) {
      final m = e is SunucuHatasi ? e.mesaj : '';
      _soyle(
        m.contains('uygunsuz')
            ? dil(
                'Öneride uygunsuz bir söz var.',
                'The suggestion has an inappropriate word.',
              )
            : m.contains('sınır')
            ? dil(
                '30 günde en çok 3 öneri açabilirsin.',
                'You can open at most 3 suggestions in 30 days.',
              )
            : dil('Öneri gönderilemedi.', 'The suggestion could not be sent.'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final simdi = (widget.saat ?? DateTime.now)();
    final l = _liste;
    final oylamada = [
      for (final o in l ?? const <Oneri>[])
        if (o.oylamada) o,
    ];
    final biten = [
      for (final o in l ?? const <Oneri>[])
        if (!o.oylamada) o,
    ];
    return DesenliSayfa(
      appBar: AppBar(title: Text(dil('Öneri kutusu', 'Suggestion box'))),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('oneri-yaz'),
        onPressed: _yaz,
        icon: const Icon(Icons.lightbulb_outline),
        label: Text(dil('Öner', 'Suggest')),
      ),
      body: RefreshIndicator(
        onRefresh: _yukle,
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            20,
            12,
            20,
            96 + MediaQuery.viewPaddingOf(context).bottom,
          ),
          children: [
            Text(
              dil(
                'MOLA ile ilgili ne istersen öner. Önerin 30 gün oylanır; oy verenlerin üçte ikisi "evet" der ve yeterli oy gelirse MOLA ekibi değerlendirir.',
                'Suggest anything about MOLA. Your suggestion is voted on for 30 days; if two thirds of voters say yes and enough people vote, the MOLA team reviews it.',
              ),
              style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 16),
            if (_hata)
              Text(
                dil(
                  'Öneriler yüklenemedi. İnternet gelince aşağı çekip yenile.',
                  'Suggestions could not load. Pull down to refresh when online.',
                ),
              )
            else if (l == null)
              const Center(child: CircularProgressIndicator())
            else if (l.isEmpty)
              Text(
                dil(
                  'Henüz öneri yok. İlk öneriyi sen yap.',
                  'No suggestions yet. Make the first one.',
                ),
              ),
            if (oylamada.isNotEmpty) ...[
              Text(dil('Oylamada', 'Voting'), style: yazi.titleMedium),
              const SizedBox(height: 8),
              for (final o in oylamada)
                _OneriKarti(oneri: o, simdi: simdi, oyla: (d) => _oyla(o, d)),
            ],
            if (biten.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(dil('Sonuçlananlar', 'Decided'), style: yazi.titleMedium),
              const SizedBox(height: 8),
              for (final o in biten) _OneriKarti(oneri: o, simdi: simdi),
            ],
          ],
        ),
      ),
    );
  }
}

class _OneriKarti extends StatelessWidget {
  const _OneriKarti({required this.oneri, required this.simdi, this.oyla});

  final Oneri oneri;
  final DateTime simdi;
  final ValueChanged<int>? oyla;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final o = oneri;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CamKutu(
        key: ValueKey('oneri-${o.id}'),
        dolgu: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(o.baslik, style: yazi.titleSmall),
            if (o.aciklama.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(o.aciklama, style: yazi.bodyMedium),
            ],
            const SizedBox(height: 6),
            Text(
              oneriSatiri(o, simdi),
              style: yazi.bodySmall?.copyWith(
                color: o.oylamada || o.durum == 'yapildi'
                    ? MolaRenk.altin
                    : MolaRenk.metinIkincil,
              ),
            ),
            if (o.kararNotu case final n?) ...[
              const SizedBox(height: 4),
              Text(
                dil('MOLA ekibi: $n', 'MOLA team: $n'),
                style: yazi.bodySmall,
              ),
            ],
            if (oyla != null) ...[
              const SizedBox(height: 8),
              if (o.benim)
                Text(
                  dil(
                    'Senin önerin · ${o.evet} evet, ${o.hayir} hayır',
                    'Your suggestion · ${o.evet} yes, ${o.hayir} no',
                  ),
                  style: yazi.bodySmall,
                )
              else
                Wrap(
                  spacing: 8,
                  children: [
                    ChoiceChip(
                      key: ValueKey('oneri-evet-${o.id}'),
                      label: Text(dil('Evet · ${o.evet}', 'Yes · ${o.evet}')),
                      selected: o.oyum == 1,
                      onSelected: (_) => oyla!(1),
                    ),
                    ChoiceChip(
                      key: ValueKey('oneri-hayir-${o.id}'),
                      label: Text(dil('Hayır · ${o.hayir}', 'No · ${o.hayir}')),
                      selected: o.oyum == -1,
                      onSelected: (_) => oyla!(-1),
                    ),
                  ],
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _OneriYazPaneli extends StatefulWidget {
  const _OneriYazPaneli({required this.liste, required this.oyVer});

  final List<Oneri> liste;
  final ValueChanged<Oneri> oyVer;

  @override
  State<_OneriYazPaneli> createState() => _OneriYazPaneliState();
}

class _OneriYazPaneliState extends State<_OneriYazPaneli> {
  final _baslik = TextEditingController();
  final _aciklama = TextEditingController();
  List<Oneri> _benzer = const [];

  @override
  void dispose() {
    _baslik.dispose();
    _aciklama.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final hazir = _baslik.text.trim().length >= 5;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            dil('Ne önerirsin?', 'What do you suggest?'),
            style: yazi.titleMedium,
          ),
          const SizedBox(height: 10),
          TextField(
            key: const ValueKey('oneri-baslik'),
            controller: _baslik,
            maxLength: 80,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: dil('Kısaca önerin', 'Your suggestion in short'),
            ),
            onChanged: (v) =>
                setState(() => _benzer = benzerOneriler(v, widget.liste)),
          ),
          if (_benzer.isNotEmpty) ...[
            Text(
              dil('Bunu mu demek istedin?', 'Did you mean one of these?'),
              style: yazi.bodySmall?.copyWith(color: MolaRenk.altin),
            ),
            for (final o in _benzer)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(o.baslik),
                trailing: o.oylamada && !o.benim
                    ? TextButton(
                        key: ValueKey('benzer-oy-${o.id}'),
                        onPressed: () {
                          widget.oyVer(o);
                          Navigator.of(context).pop();
                        },
                        child: Text(dil('Evet de', 'Vote yes')),
                      )
                    : Text(dil(o.durumAdi.$1, o.durumAdi.$2)),
              ),
          ],
          TextField(
            key: const ValueKey('oneri-aciklama'),
            controller: _aciklama,
            maxLength: 600,
            maxLines: 4,
            minLines: 2,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: dil(
                'Biraz anlat (isteğe bağlı)',
                'Tell a bit more (optional)',
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton(
              key: const ValueKey('oneri-gonder'),
              onPressed: hazir
                  ? () =>
                        Navigator.of(context)
                            .pop((_baslik.text.trim(), _aciklama.text.trim()))
                  : null,
              child: Text(dil('Oylamaya aç', 'Open for voting')),
            ),
          ),
        ],
      ),
    );
  }
}
