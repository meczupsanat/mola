import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/degerlendirmeler.dart';
import '../model/mekan.dart';
import '../model/ziyaretci_puani.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Bir yer türünde sorulan başlıklar; yeme-içme yerlerinde Lezzet de var.
List<DegerlendirmeBasligi> sorulanBasliklar(Mekan m) => [
  DegerlendirmeBasligi.kultur,
  DegerlendirmeBasligi.deneyim,
  if (m.tur == MekanTuru.molaNoktasi) DegerlendirmeBasligi.lezzet,
  DegerlendirmeBasligi.erisilebilirlik,
  DegerlendirmeBasligi.fiyat,
];

String baslikAdi(DegerlendirmeBasligi b) => switch (b) {
  DegerlendirmeBasligi.kultur => dil('Kültür ve tarih', 'Culture and history'),
  DegerlendirmeBasligi.deneyim => dil('Deneyim', 'Experience'),
  DegerlendirmeBasligi.erisilebilirlik => dil(
    'Erişilebilirlik',
    'Accessibility',
  ),
  DegerlendirmeBasligi.fiyat => dil('Fiyatına değer', 'Value for money'),
  DegerlendirmeBasligi.lezzet => dil('Lezzet', 'Taste'),
};

String degerAdi(int d) => dil(degerAdiTr(d), degerAdiEn(d));

/// Başlıktaki MOLA puanı: başlangıç puanı, ziyaretçi değerlendirmeleri
/// geldikçe onlarla birlikte hesaplanır.
class MolaPuanRozeti extends StatefulWidget {
  const MolaPuanRozeti({super.key, required this.mekan, this.depo});

  final Mekan mekan;

  /// Testler için; verilmezse uygulamanın deposu kullanılır.
  final DegerlendirmeDeposu? depo;

  @override
  State<MolaPuanRozeti> createState() => _MolaPuanRozetiState();
}

class _MolaPuanRozetiState extends State<MolaPuanRozeti> {
  DegerlendirmeOzeti? _ozet;

  @override
  void initState() {
    super.initState();
    (widget.depo ?? degerlendirmeDeposu)?.ozet(widget.mekan.id).then((o) {
      if (mounted && o != null) setState(() => _ozet = o);
    });
  }

  @override
  Widget build(BuildContext context) {
    // İşletmede başlangıç kültür puanı gösterilmez; yalnız ziyaretçi
    // değerlendirmeleri gelince puan çıkar.
    final isletme = widget.mekan.tur.isletmeMi;
    final p = molaPuani(
      baslangic: isletme ? null : widget.mekan.puan?.toplam,
      ozet: _ozet,
    );
    if (p == null) return const SizedBox.shrink();
    return PuanRozeti(puan: p.round());
  }
}

/// Detay sayfasındaki "Ziyaretçiler" bölümü: en az 3 kişi değerlendirdiyse
/// başlık başlık özet; yere uğrandıysa "Değerlendir" düğmesi.
class ZiyaretciDegerlendirmesi extends StatefulWidget {
  const ZiyaretciDegerlendirmesi({
    super.key,
    required this.mekan,
    required this.ugrandi,
    this.depo,
  });

  final Mekan mekan;

  /// Bu telefonda yere uğrandı mı; değilse düğme gösterilmez.
  final bool ugrandi;

  final DegerlendirmeDeposu? depo;

  @override
  State<ZiyaretciDegerlendirmesi> createState() =>
      _ZiyaretciDegerlendirmesiState();
}

class _ZiyaretciDegerlendirmesiState extends State<ZiyaretciDegerlendirmesi> {
  DegerlendirmeOzeti? _ozet;

  DegerlendirmeDeposu? get _depo => widget.depo ?? degerlendirmeDeposu;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  void _yukle() {
    _depo?.ozet(widget.mekan.id).then((o) {
      if (mounted && o != null) setState(() => _ozet = o);
    });
  }

  Future<void> _degerlendir() async {
    final depo = _depo;
    if (depo == null) return;
    final secim = await showModalBottomSheet<Map<DegerlendirmeBasligi, int>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: MolaRenk.yuzey,
      builder: (_) => DegerlendirmeFormu(
        mekan: widget.mekan,
        onceki: _ozet?.benim ?? const {},
      ),
    );
    if (secim == null || secim.isEmpty || !mounted) return;
    final sonuc = await depo.gonder(widget.mekan.id, secim);
    if (!mounted) return;
    final mesaj = switch (sonuc) {
      DegerlendirmeSonucu.tamam => dil(
        'Teşekkürler, değerlendirmen kaydedildi.',
        'Thanks, your rating was saved.',
      ),
      DegerlendirmeSonucu.ziyaretGerekli => dil(
        'Değerlendirmek için bu yeri son 7 gün içinde ziyaret etmiş olmalısın.',
        'You can rate this place within 7 days of visiting it.',
      ),
      DegerlendirmeSonucu.sinirDoldu => dil(
        'Bugünlük değerlendirme sınırı doldu, yarın yeniden deneyebilirsin.',
        'You have reached today\'s rating limit; try again tomorrow.',
      ),
      DegerlendirmeSonucu.baglantiYok => dil(
        'Şu an gönderilemedi, internet gelince yeniden dene.',
        'Could not send right now; try again when you are online.',
      ),
    };
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(mesaj)));
    if (sonuc == DegerlendirmeSonucu.tamam) _yukle();
  }

  @override
  Widget build(BuildContext context) {
    if (_depo == null) return const SizedBox.shrink();
    final o = _ozet;
    final ozetVar = o != null && o.kisi >= 3 && o.basliklar.isNotEmpty;
    if (!ozetVar && !widget.ugrandi) return const SizedBox.shrink();
    final yazi = Theme.of(context).textTheme;
    final benimVar = (o?.benim ?? const {}).isNotEmpty;
    final askida =
        widget.mekan.tur.isletmeMi &&
        isletmeDurumu(
              baslangic: widget.mekan.puan?.toplam,
              gidis: puanGidisleri.value[widget.mekan.id],
            ) ==
            IsletmeDurumu.askida;
    return Padding(
      key: const ValueKey('ziyaretci-degerlendirmesi'),
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (askida)
            Padding(
              key: const ValueKey('isletme-askida'),
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                dil(
                  'Ziyaretçi değerlendirmeleri son zamanlarda düştü. MOLA bu '
                      'yeri inceliyor; düzelmezse haritadan çıkacak.',
                  'Visitor ratings have dropped recently. MOLA is reviewing '
                      'this place; if they do not improve, it will leave the '
                      'map.',
                ),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.uyari),
              ),
            ),
          if (ozetVar) ...[
            Text(
              dil(
                'Ziyaretçiler (${o.kisi} kişi)',
                'Visitors (${o.kisi} people)',
              ),
              style: yazi.titleSmall,
            ),
            const SizedBox(height: 6),
            for (final b in sorulanBasliklar(widget.mekan))
              if (o.basliklar[b] case final ort?)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(baslikAdi(b), style: yazi.bodyMedium),
                      ),
                      Text(
                        degerAdi(ort.round().clamp(1, 4)),
                        style: yazi.bodyMedium?.copyWith(
                          color: MolaRenk.altin,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
          if (widget.ugrandi)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const ValueKey('degerlendir'),
                onPressed: _degerlendir,
                icon: const Icon(Icons.rate_review_outlined),
                label: Text(
                  benimVar
                      ? dil('Değerlendirmeni değiştir', 'Change your rating')
                      : dil('Burayı değerlendir', 'Rate this place'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Başlık başlık Kötü / İdare eder / İyi / Çok iyi seçimi. Boş bırakılan
/// başlık gönderilmez.
class DegerlendirmeFormu extends StatefulWidget {
  const DegerlendirmeFormu({
    super.key,
    required this.mekan,
    this.onceki = const {},
  });

  final Mekan mekan;
  final Map<DegerlendirmeBasligi, int> onceki;

  @override
  State<DegerlendirmeFormu> createState() => _DegerlendirmeFormuState();
}

class _DegerlendirmeFormuState extends State<DegerlendirmeFormu> {
  late final Map<DegerlendirmeBasligi, int> _secim = {...widget.onceki};

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.mekan.ad, style: yazi.titleLarge),
            const SizedBox(height: 4),
            Text(
              dil(
                'İstediğin başlıkları seç; boş bıraktıkların gönderilmez.',
                'Pick the headings you like; empty ones are not sent.',
              ),
              style: yazi.bodySmall,
            ),
            const SizedBox(height: 12),
            for (final b in sorulanBasliklar(widget.mekan)) ...[
              Text(baslikAdi(b), style: yazi.titleSmall),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (var d = 1; d <= 4; d++)
                    ChoiceChip(
                      key: ValueKey('deger-${b.name}-$d'),
                      label: Text(degerAdi(d)),
                      selected: _secim[b] == d,
                      onSelected: (s) => setState(() {
                        if (s) {
                          _secim[b] = d;
                        } else {
                          _secim.remove(b);
                        }
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const ValueKey('degerlendirme-gonder'),
                onPressed: _secim.isEmpty
                    ? null
                    : () => Navigator.pop(context, {
                        // Önceden verilip şimdi boşaltılan başlık silinir.
                        for (final b in widget.onceki.keys) b: 0,
                        ..._secim,
                      }),
                child: Text(dil('Gönder', 'Send')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
