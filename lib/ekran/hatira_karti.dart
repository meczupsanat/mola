import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../dil.dart';
import '../durum/seri.dart';
import '../model/mekan.dart';
import '../tema.dart';
import 'muhur.dart';
import 'bilesenler.dart';

/// Kartın resmini telefonun paylaş menüsüyle gönderir; testte sahtesi verilir.
typedef ResimPaylasici = Future<void> Function(Uint8List png, String metin);

Future<void> cihazdaResimPaylas(Uint8List png, String metin) async {
  await SharePlus.instance.share(
    ShareParams(
      text: metin,
      files: [XFile.fromData(png, mimeType: 'image/png', name: 'mola.png')],
    ),
  );
}

/// Bir günün hatıra kartı: o gün alınan mühürler, yürünen yol ve puan.
/// Akşam özetine dokununca açılır; altındaki tek düğme kartı resim olarak
/// paylaşır.
class HatiraKartiSayfasi extends StatefulWidget {
  const HatiraKartiSayfasi({
    super.key,
    required this.gun,
    required this.yerler,
    required this.dinlendi,
    required this.metre,
    required this.puan,
    this.paylas = cihazdaResimPaylas,
  });

  final DateTime gun;

  /// O gün uğranan yerler ve ilk uğrama saatleri.
  final List<(Mekan, DateTime?)> yerler;
  final bool Function(String id) dinlendi;
  final double metre;
  final int puan;
  final ResimPaylasici paylas;

  @override
  State<HatiraKartiSayfasi> createState() => _HatiraKartiSayfasiState();
}

class _HatiraKartiSayfasiState extends State<HatiraKartiSayfasi> {
  final _kart = GlobalKey();
  bool _paylasiliyor = false;
  bool _hikaye = false;

  Future<void> _paylas() async {
    setState(() => _paylasiliyor = true);
    try {
      final sinir =
          _kart.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (sinir == null) return;
      final resim = await sinir.toImage(pixelRatio: 3);
      final veri = await resim.toByteData(format: ui.ImageByteFormat.png);
      resim.dispose();
      if (veri == null) return;
      await widget.paylas(
        veri.buffer.asUint8List(),
        hatiraMetni(
          gun: widget.gun,
          yerSayisi: widget.yerler.length,
          metre: widget.metre,
        ),
      );
    } finally {
      if (mounted) setState(() => _paylasiliyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DesenliSayfa(
      appBar: AppBar(title: Text(ceviri.gununHatirasi)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Center(
              child: SegmentedButton<bool>(
                key: const ValueKey('hatira-bicim'),
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: false,
                    label: Text(arapcaMi ? 'بطاقة' : dil('Kart', 'Card')),
                  ),
                  ButtonSegment(
                    value: true,
                    label: Text(
                      arapcaMi ? 'قصة 9:16' : dil('Hikâye 9:16', 'Story 9:16'),
                    ),
                  ),
                ],
                selected: {_hikaye},
                onSelectionChanged: (s) => setState(() => _hikaye = s.first),
              ),
            ),
            const SizedBox(height: 14),
            RepaintBoundary(
              key: _kart,
              child: HatiraKarti(
                gun: widget.gun,
                yerler: widget.yerler,
                dinlendi: widget.dinlendi,
                metre: widget.metre,
                puan: widget.puan,
                hikayeOrani: _hikaye,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const ValueKey('hatira-paylas'),
              onPressed: _paylasiliyor ? null : _paylas,
              icon: const Icon(Icons.ios_share),
              label: Text(ceviri.paylas),
            ),
          ],
        ),
      ),
    );
  }
}

/// Paylaşırken resmin yanına giden kısa yazı.
String hatiraMetni({
  required DateTime gun,
  required int yerSayisi,
  required double metre,
}) {
  final km = kmYazisi(metre);
  final kmEn = kmYazisi(metre, ingilizce: true);
  if (yerSayisi == 0) {
    return dil(
      'Bugün MOLA ile $km km yürüdüm.',
      'I walked $kmEn km with MOLA today.',
    );
  }
  return dil(
    'Bugün MOLA ile $km km yürüdüm ve $yerSayisi yer keşfettim.',
    'I walked $kmEn km with MOLA today and discovered '
        '${yerSayisi == 1 ? 'a place' : '$yerSayisi places'}.',
  );
}

/// Kartın tarihi, ör. "22 Aralık 2026".
String hatiraTarihi(DateTime z) {
  const aylar = [
    'Ocak',
    'Şubat',
    'Mart',
    'Nisan',
    'Mayıs',
    'Haziran',
    'Temmuz',
    'Ağustos',
    'Eylül',
    'Ekim',
    'Kasım',
    'Aralık',
  ];
  const aylarEn = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  if (arapcaMi) {
    const aylarAr = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return '${z.day} ${aylarAr[z.month - 1]} ${z.year}';
  }
  return dil(
    '${z.day} ${aylar[z.month - 1]} ${z.year}',
    '${z.day} ${aylarEn[z.month - 1]} ${z.year}',
  );
}

/// Kartın kendisi; paylaşılan resim budur.
class HatiraKarti extends StatelessWidget {
  const HatiraKarti({
    super.key,
    required this.gun,
    required this.yerler,
    required this.dinlendi,
    required this.metre,
    required this.puan,
    this.hikayeOrani = false,
  });

  final DateTime gun;
  final List<(Mekan, DateTime?)> yerler;
  final bool Function(String id) dinlendi;
  final double metre;
  final int puan;
  final bool hikayeOrani;

  /// Kartta gösterilen en çok mühür sayısı.
  static const enFazla = 9;

  @override
  Widget build(BuildContext context) {
    final gosterilen = yerler.take(enFazla).toList();
    final kalan = yerler.length - gosterilen.length;
    final icerik = Column(
      mainAxisSize: hikayeOrani ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: hikayeOrani
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MolaAmblemi(boyut: 28),
            const SizedBox(height: 4),
            Text(
              hatiraTarihi(gun),
              style: TextStyle(color: MolaRenk.metinIkincil),
            ),
          ],
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Büyük yazıda üç sayı yan yana sığsın diye her biri eşit pay.
                Expanded(
                  child: _Sayi(
                    deger: kmYazisi(metre),
                    etiket: ceviri.kmYurudun,
                  ),
                ),
                Expanded(
                  child: _Sayi(
                    deger: '${yerler.length}',
                    etiket: ceviri.yerKesfettin,
                  ),
                ),
                Expanded(
                  child: _Sayi(deger: '$puan', etiket: ceviri.puan),
                ),
              ],
            ),
            if (gosterilen.isNotEmpty) ...[
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final (m, z) in gosterilen)
                    MolaMuhru(
                      key: ValueKey('hatira-muhur-${m.id}'),
                      mekan: m,
                      tarih: z,
                      dinlendi: dinlendi(m.id),
                      cap: 82,
                    ),
                ],
              ),
              if (kalan > 0) ...[
                const SizedBox(height: 8),
                Text(
                  ceviri.ve0YerDaha(kalan),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
              ],
            ] else ...[
              const SizedBox(height: 16),
              Text(
                ceviri.bugunBedeniniYuruttunYarinBirMuhur,
                textAlign: TextAlign.center,
                style: TextStyle(color: MolaRenk.metin),
              ),
            ],
          ],
        ),
        if (hikayeOrani)
          Text(
            arapcaMi
                ? 'MOLA · امشِ، اكتشف، شارك'
                : dil(
                    'MOLA · Yürü, keşfet, paylaş',
                    'MOLA · Walk, discover, share',
                  ),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MolaRenk.metinIkincil,
              fontSize: 12,
              letterSpacing: 0.6,
            ),
          ),
      ],
    );
    final kart = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: DecoratedBox(
        key: const ValueKey('hatira-karti'),
        decoration: BoxDecoration(
          // MOLA'nın kendi petrol laciverdi; açık mavi değil.
          gradient: zeminGecisi,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.6)),
        ),
        child: Stack(
          children: [
            const Positioned.fill(
              child: IgnorePointer(
                child: GirihDeseni(aralik: 54, saydamlik: 0.09),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
              child: icerik,
            ),
          ],
        ),
      ),
    );
    if (!hikayeOrani) return kart;
    return AspectRatio(aspectRatio: 9 / 16, child: kart);
  }
}

class _Sayi extends StatelessWidget {
  const _Sayi({required this.deger, required this.etiket});

  final String deger;
  final String etiket;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          deger,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(color: MolaRenk.altin, fontWeight: FontWeight.w700),
        ),
        Text(
          etiket,
          textAlign: TextAlign.center,
          style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
        ),
      ],
    );
  }
}
