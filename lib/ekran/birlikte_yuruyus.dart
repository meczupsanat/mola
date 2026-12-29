import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/birlikte_yuruyus.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/sunucu.dart';
import '../servis/yuruyus_hatirlatici.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'panel.dart';

/// "Cumartesi 14.30" gibi gün ve saat.
String yuruyusZamani(DateTime z) {
  const gunler = [
    'Pazartesi',
    'Salı',
    'Çarşamba',
    'Perşembe',
    'Cuma',
    'Cumartesi',
    'Pazar',
  ];
  const days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  final s =
      '${z.hour.toString().padLeft(2, '0')}.${z.minute.toString().padLeft(2, '0')}';
  if (arapcaMi) {
    const gunlerAr = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    return '${gunlerAr[z.weekday - 1]} ${z.day}/${z.month}، $s';
  }
  return dil(
    '${z.day}.${z.month} ${gunler[z.weekday - 1]} $s',
    '${days[z.weekday - 1]} ${z.day}/${z.month}, $s',
  );
}

/// Paylaşımlar sayfasında: şehrin yaklaşan birlikte yürüyüşleri.
/// Başka bir bölümden (paylaşılan rota kartı) yürüyüş açma panelini
/// açmak için; [BirlikteYuruyusler] kendini buna bağlar.
class YuruyusAcici {
  BirlikteYuruyuslerState? _durum;

  bool get hazir => _durum?.mounted ?? false;

  Future<void> ac({Mekan? mekan, String? rota, String? rotaAdi}) async =>
      _durum?.ac(mekan: mekan, rota: rota, rotaAdi: rotaAdi);
}

class BirlikteYuruyusler extends StatefulWidget {
  const BirlikteYuruyusler({
    super.key,
    required this.sehir,
    required this.sunucu,
    required this.mekanlar,
    this.acici,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final YuruyusAcici? acici;

  @override
  State<BirlikteYuruyusler> createState() => BirlikteYuruyuslerState();
}

class BirlikteYuruyuslerState extends State<BirlikteYuruyusler> {
  List<BirlikteYuruyus>? _liste;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    widget.acici?._durum = this;
    yukle();
  }

  @override
  void didUpdateWidget(BirlikteYuruyusler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.acici?._durum == this) oldWidget.acici?._durum = null;
    widget.acici?._durum = this;
  }

  @override
  void dispose() {
    if (widget.acici?._durum == this) widget.acici?._durum = null;
    super.dispose();
  }

  Future<void> yukle() async {
    try {
      final l = await widget.sunucu.sehirYuruyusleri(widget.sehir.id);
      await uygulamaHatirlaticisi?.esitle(l);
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

  Future<void> _katil(BirlikteYuruyus y) async {
    if (y.benim) return;
    setState(() {
      _liste = [
        for (final x in _liste ?? const <BirlikteYuruyus>[])
          x.id == y.id ? x.katilimDegistir() : x,
      ];
    });
    try {
      await widget.sunucu.yuruyuseKatil(y.id, !y.katildim);
      if (y.katildim) {
        await uygulamaHatirlaticisi?.kaldir(y.id);
      } else {
        await uygulamaHatirlaticisi?.kur(y.katilimDegistir());
        _soyle(
          dil(
            'Katıldın. Yürüyüşten 1 saat önce hatırlatırım.',
            "You're in. I'll remind you 1 hour before the walk.",
          ),
        );
      }
    } catch (_) {
      await yukle();
    }
  }

  Future<void> _iptal(BirlikteYuruyus y) async {
    try {
      await widget.sunucu.yuruyusIptal(y.id);
      await uygulamaHatirlaticisi?.kaldir(y.id);
      _soyle(dil('Yürüyüş iptal edildi.', 'The walk was cancelled.'));
    } catch (_) {
      _soyle(dil('İptal edilemedi.', 'Could not cancel.'));
    }
    await yukle();
  }

  Future<void> _sikayet(BirlikteYuruyus y) async {
    try {
      await widget.sunucu.yuruyusSikayet(y.id);
      _soyle(
        dil(
          'Teşekkürler, MOLA ekibi bakacak.',
          'Thanks, the MOLA team will take a look.',
        ),
      );
    } catch (_) {
      _soyle(dil('Şikâyet gönderilemedi.', 'Could not send the report.'));
    }
  }

  /// Yürüyüş açma paneli; [mekan] ve [rota] doluysa hazır gelir.
  Future<void> ac({Mekan? mekan, String? rota, String? rotaAdi}) async {
    final sonuc = await molaPaneliAc<(Mekan, DateTime, String)>(
      context,
      backgroundColor: MolaRenk.yuzey,
      builder: (_) => _YuruyusAcPaneli(
        mekanlar: [
          for (final m in widget.mekanlar)
            if (!m.kapali) m,
        ],
        mekan: mekan,
        rotaAdi: rotaAdi,
      ),
    );
    if (sonuc == null) return;
    try {
      await widget.sunucu.yuruyusAc(
        sehir: widget.sehir.id,
        mekanId: sonuc.$1.id,
        mekanAdi: sonuc.$1.ad,
        rota: rota,
        zaman: sonuc.$2,
        not: sonuc.$3,
      );
      _soyle(
        dil(
          'Yürüyüşün açıldı. Katılanlar saati ve buluşma yerini görür.',
          'Your walk is open. People who join see the time and meeting place.',
        ),
      );
      await yukle();
    } catch (e) {
      final m = e is SunucuHatasi ? e.mesaj : '';
      _soyle(
        m.contains('Saat')
            ? dil(
                'Saat en az 1 saat, en çok 30 gün sonrası olabilir.',
                'The time must be between 1 hour and 30 days from now.',
              )
            : m.contains('uygunsuz')
            ? dil(
                'Notta uygunsuz bir söz var.',
                'The note has an inappropriate word.',
              )
            : m.contains('sınır')
            ? dil(
                'Aynı anda en çok 3 yürüyüş açabilirsin.',
                'You can have at most 3 open walks.',
              )
            : dil('Yürüyüş açılamadı.', 'The walk could not be opened.'),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final l = _liste;
    return Column(
      key: const ValueKey('birlikte-yuruyusler'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                dil('Birlikte yürüyüş', 'Walk together'),
                style: yazi.titleLarge,
              ),
            ),
            TextButton.icon(
              key: const ValueKey('yuruyus-ac'),
              onPressed: () => ac(),
              icon: const Icon(Icons.add),
              label: Text(dil('Yürüyüş aç', 'Open a walk')),
            ),
          ],
        ),
        Text(
          dil(
            'Buluşma yeri her zaman bir MOLA yeri. Canlı konum paylaşılmaz, kimin katıldığı görünmez.',
            'The meeting place is always a MOLA place. No live location is shared, and who joins is not shown.',
          ),
          style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
        ),
        const SizedBox(height: 8),
        if (_hata)
          Text(dil('Yürüyüşler yüklenemedi.', 'Walks could not load.'))
        else if (l == null)
          const Center(child: CircularProgressIndicator())
        else if (l.isEmpty)
          Text(
            dil(
              'Yaklaşan yürüyüş yok. İlkini sen aç.',
              'No upcoming walks. Open the first one.',
            ),
          )
        else
          for (final y in l)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: CamKutu(
                key: ValueKey('yuruyus-${y.id}'),
                dolgu: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(yuruyusZamani(y.zaman), style: yazi.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      dil('Buluşma: ${y.mekanAdi}', 'Meet at: ${y.mekanAdi}'),
                    ),
                    if (y.rotaAdi case final r?)
                      Text(dil('Rota: $r', 'Route: $r'), style: yazi.bodySmall),
                    if (y.not.isNotEmpty) Text(y.not, style: yazi.bodySmall),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dil(
                              '${y.katilimci} kişi katılıyor',
                              '${y.katilimci} joining',
                            ),
                            style: yazi.bodySmall?.copyWith(
                              color: MolaRenk.altin,
                            ),
                          ),
                        ),
                        if (y.benim)
                          TextButton(
                            key: ValueKey('yuruyus-iptal-${y.id}'),
                            onPressed: () => _iptal(y),
                            child: Text(dil('İptal et', 'Cancel')),
                          )
                        else ...[
                          FilledButton.tonal(
                            key: ValueKey('yuruyus-katil-${y.id}'),
                            onPressed: () => _katil(y),
                            child: Text(
                              y.katildim
                                  ? dil('Katılıyorsun', 'You\'re in')
                                  : dil('Katıl', 'Join'),
                            ),
                          ),
                          IconButton(
                            tooltip: dil('Şikâyet et', 'Report'),
                            onPressed: () => _sikayet(y),
                            icon: const Icon(Icons.flag_outlined, size: 20),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}

class _YuruyusAcPaneli extends StatefulWidget {
  const _YuruyusAcPaneli({required this.mekanlar, this.mekan, this.rotaAdi});

  final List<Mekan> mekanlar;
  final Mekan? mekan;
  final String? rotaAdi;

  @override
  State<_YuruyusAcPaneli> createState() => _YuruyusAcPaneliState();
}

class _YuruyusAcPaneliState extends State<_YuruyusAcPaneli> {
  late Mekan? _mekan = widget.mekan;
  DateTime? _zaman;
  final _not = TextEditingController();

  @override
  void dispose() {
    _not.dispose();
    super.dispose();
  }

  Future<void> _zamanSec() async {
    final simdi = DateTime.now();
    final gun = await showDatePicker(
      context: context,
      firstDate: simdi,
      lastDate: simdi.add(const Duration(days: 30)),
      initialDate: simdi.add(const Duration(days: 1)),
    );
    if (gun == null || !mounted) return;
    final saat = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );
    if (saat == null) return;
    setState(
      () => _zaman = DateTime(
        gun.year,
        gun.month,
        gun.day,
        saat.hour,
        saat.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final mekan = _mekan;
    final zaman = _zaman;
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
          Text(dil('Yürüyüş aç', 'Open a walk'), style: yazi.titleMedium),
          if (widget.rotaAdi case final r?)
            Text(dil('Rota: $r', 'Route: $r'), style: yazi.bodySmall),
          const SizedBox(height: 10),
          Autocomplete<Mekan>(
            initialValue: TextEditingValue(text: mekan?.ad ?? ''),
            displayStringForOption: (m) => m.ad,
            optionsBuilder: (v) {
              final q = v.text.toLowerCase();
              if (q.length < 2) return const [];
              return widget.mekanlar
                  .where((m) => m.ad.toLowerCase().contains(q))
                  .take(8);
            },
            onSelected: (m) => setState(() => _mekan = m),
            fieldViewBuilder: (context, c, odak, _) => TextField(
              key: const ValueKey('yuruyus-yer'),
              controller: c,
              focusNode: odak,
              decoration: InputDecoration(
                labelText: dil(
                  'Buluşma yeri (MOLA yeri)',
                  'Meeting place (a MOLA place)',
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            key: const ValueKey('yuruyus-zaman'),
            onPressed: _zamanSec,
            icon: const Icon(Icons.event),
            label: Text(
              zaman == null
                  ? dil('Gün ve saat seç', 'Pick day and time')
                  : yuruyusZamani(zaman),
            ),
          ),
          TextField(
            key: const ValueKey('yuruyus-not'),
            controller: _not,
            maxLength: 200,
            decoration: InputDecoration(
              labelText: dil(
                'Kısa not (isteğe bağlı)',
                'Short note (optional)',
              ),
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton(
              key: const ValueKey('yuruyus-gonder'),
              onPressed: mekan != null && zaman != null
                  ? () =>
                        Navigator.of(context)
                            .pop((mekan, zaman, _not.text.trim()))
                  : null,
              child: Text(dil('Aç', 'Open')),
            ),
          ),
        ],
      ),
    );
  }
}
