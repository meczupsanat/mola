import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/degerlendirmeler.dart';
import '../durum/ziyaret_sayaci.dart';
import '../model/mekan.dart';
import '../model/ziyaretci_puani.dart';
import '../servis/saat.dart';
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
  DegerlendirmeBasligi.kultur => ceviri.kulturVeTarih,
  DegerlendirmeBasligi.deneyim => ceviri.deneyim,
  DegerlendirmeBasligi.erisilebilirlik => ceviri.erisilebilirlik,
  DegerlendirmeBasligi.fiyat => ceviri.fiyatinaDeger,
  DegerlendirmeBasligi.lezzet => ceviri.lezzet2,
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
  DegerlendirmeDeposu? get _depo => widget.depo ?? degerlendirmeDeposu;

  @override
  void initState() {
    super.initState();
    _yukle();
    _depo?.degisti.addListener(_yukle);
  }

  @override
  void didUpdateWidget(MolaPuanRozeti eski) {
    super.didUpdateWidget(eski);
    if (eski.depo != widget.depo) {
      (eski.depo ?? degerlendirmeDeposu)?.degisti.removeListener(_yukle);
      _depo?.degisti.addListener(_yukle);
    }
    if (eski.mekan.id != widget.mekan.id || eski.depo != widget.depo) {
      _ozet = null;
      _yukle();
    }
  }

  @override
  void dispose() {
    _depo?.degisti.removeListener(_yukle);
    super.dispose();
  }

  /// Değerlendirme gönderilince ya da yer değişince puan yeniden sorulur.
  void _yukle() {
    final id = widget.mekan.id;
    _depo?.ozet(id).then((o) {
      if (mounted && o != null && widget.mekan.id == id) {
        setState(() => _ozet = o);
      }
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
/// başlık başlık özet; altında her açık yerde "Burayı değerlendir" düğmesi.
class ZiyaretciDegerlendirmesi extends StatefulWidget {
  const ZiyaretciDegerlendirmesi({super.key, required this.mekan, this.depo});

  final Mekan mekan;

  final DegerlendirmeDeposu? depo;

  @override
  State<ZiyaretciDegerlendirmesi> createState() =>
      _ZiyaretciDegerlendirmesiState();
}

class _ZiyaretciDegerlendirmesiState extends State<ZiyaretciDegerlendirmesi> {
  DegerlendirmeOzeti? _ozet;

  /// Düğmenin altında yazan bilgi: ne gerektiği ya da gönderim sonucu. Yer
  /// penceresi alttan açıldığı için bildirim şeridi onun arkasında kalıyor,
  /// düğme hiçbir şey yapmıyor sanılıyordu (Müslüm, 1 Ocak 2027).
  String? _bilgi;

  DegerlendirmeDeposu? get _depo => widget.depo ?? degerlendirmeDeposu;

  /// Son 7 günde yerde bulunuldu mu; sayaç yoksa (test, sunucusuz) evet.
  bool get _yerdeBulunuldu =>
      ziyaretSayaci?.yakindaBulunulduMu(widget.mekan.id, uygulamaSaati()) ??
      true;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  @override
  void didUpdateWidget(ZiyaretciDegerlendirmesi eski) {
    super.didUpdateWidget(eski);
    if (eski.mekan.id != widget.mekan.id) {
      _ozet = null;
      _bilgi = null;
      _yukle();
    }
  }

  void _yukle() {
    final id = widget.mekan.id;
    _depo?.ozet(id).then((o) {
      if (mounted && o != null && widget.mekan.id == id) {
        setState(() => _ozet = o);
      }
    });
  }

  Future<void> _degerlendir() async {
    final depo = _depo;
    if (depo == null) return;
    // Düğme hep görünür; gidilmemiş yerde ne gerektiği söylenir
    // (Müslüm, 1 Ocak 2027: "nasıl puanlayacağı yok").
    if (!_yerdeBulunuldu) {
      setState(() => _bilgi = ceviri.burayaGidinceDegerlendirebilirsin);
      return;
    }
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
      DegerlendirmeSonucu.tamam => ceviri.tesekkurlerDegerlendirmenKaydedildi,
      DegerlendirmeSonucu.ziyaretGerekli => ceviri.degerlendirmekIcinBuYeriSon7,
      DegerlendirmeSonucu.sinirDoldu =>
        ceviri.bugunlukDegerlendirmeSiniriDolduYarinYeniden,
      DegerlendirmeSonucu.baglantiYok =>
        ceviri.suAnGonderilemediInternetGelinceYeniden,
    };
    setState(() => _bilgi = mesaj);
    if (sonuc == DegerlendirmeSonucu.tamam) _yukle();
  }

  @override
  Widget build(BuildContext context) {
    if (_depo == null) return const SizedBox.shrink();
    final o = _ozet;
    final ozetVar = o != null && o.kisi >= 3 && o.basliklar.isNotEmpty;
    if (!ozetVar && widget.mekan.kapali) return const SizedBox.shrink();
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
                ceviri.ziyaretciDegerlendirmeleriSonZamanlardaDustuMola,
                style: yazi.bodySmall?.copyWith(color: MolaRenk.uyari),
              ),
            ),
          if (ozetVar) ...[
            Text(ceviri.ziyaretciler0Kisi(o.kisi), style: yazi.titleSmall),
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
          // İşletmenin başlangıç puanı gösterilmez; puansız kalınca
          // puanlama yokmuş sanılıyordu.
          if (!ozetVar && widget.mekan.tur.isletmeMi)
            Text(
              (o?.kisi ?? 0) > 0
                  ? ceviri.puan3KisiDegerlendirinceGorunur
                  : ceviri.henuzPuanYokIlkPuaniSenVer,
              key: const ValueKey('puan-yok'),
              style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
            ),
          if (!widget.mekan.kapali)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                key: const ValueKey('degerlendir'),
                onPressed: _degerlendir,
                icon: const Icon(Icons.rate_review_outlined),
                label: Text(
                  benimVar
                      ? ceviri.degerlendirmeniDegistir
                      : ceviri.burayiDegerlendir,
                ),
              ),
            ),
          if (_bilgi case final b?)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  b,
                  key: const ValueKey('degerlendirme-bilgisi'),
                  style: yazi.bodyMedium?.copyWith(color: MolaRenk.altin),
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
              ceviri.istediginBasliklariSecBosBiraktiklarinGonderilmez,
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
                // Hepsi boşaltılınca önceki değerlendirme silinebilir.
                onPressed: _secim.isEmpty && widget.onceki.isEmpty
                    ? null
                    : () => Navigator.pop(context, {
                        // Önceden verilip şimdi boşaltılan başlık silinir.
                        for (final b in widget.onceki.keys) b: 0,
                        ..._secim,
                      }),
                child: Text(
                  _secim.isEmpty ? ceviri.degerlendirmemiSil : ceviri.gonder,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
