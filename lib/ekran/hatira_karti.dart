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

  Future<void> _paylas() async {
    setState(() => _paylasiliyor = true);
    try {
      final sinir =
          _kart.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (sinir == null) return;
      final resim = await sinir.toImage(pixelRatio: 3);
      final veri = await resim.toByteData(format: ui.ImageByteFormat.png);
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
      appBar: AppBar(title: Text(dil('Günün hatırası', 'Your day'))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            RepaintBoundary(
              key: _kart,
              child: HatiraKarti(
                gun: widget.gun,
                yerler: widget.yerler,
                dinlendi: widget.dinlendi,
                metre: widget.metre,
                puan: widget.puan,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const ValueKey('hatira-paylas'),
              onPressed: _paylasiliyor ? null : _paylas,
              icon: const Icon(Icons.ios_share),
              label: Text(dil('Paylaş', 'Share')),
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
  });

  final DateTime gun;
  final List<(Mekan, DateTime?)> yerler;
  final bool Function(String id) dinlendi;
  final double metre;
  final int puan;

  /// Kartta gösterilen en çok mühür sayısı.
  static const enFazla = 9;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final gosterilen = yerler.take(enFazla).toList();
    final kalan = yerler.length - gosterilen.length;
    return Container(
      key: const ValueKey('hatira-karti'),
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3550B0), MolaRenk.zemin],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.6)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'MOLA',
            style: yazi.titleLarge?.copyWith(
              color: MolaRenk.altin,
              letterSpacing: 6,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            hatiraTarihi(gun),
            style: TextStyle(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Büyük yazıda üç sayı yan yana sığsın diye her biri eşit pay.
              Expanded(
                child: _Sayi(
                  deger: kmYazisi(metre),
                  etiket: dil('km yürüdün', 'km walked'),
                ),
              ),
              Expanded(
                child: _Sayi(
                  deger: '${yerler.length}',
                  etiket: dil('yer keşfettin', 'places found'),
                ),
              ),
              Expanded(
                child: _Sayi(deger: '$puan', etiket: dil('puan', 'points')),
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
                dil('ve $kalan yer daha', 'and $kalan more'),
                style: TextStyle(color: MolaRenk.metinIkincil),
              ),
            ],
          ] else ...[
            const SizedBox(height: 16),
            Text(
              dil(
                'Bugün bedenini yürüttün; yarın bir mühür seni bekliyor.',
                'You kept moving today; a stamp is waiting for you tomorrow.',
              ),
              textAlign: TextAlign.center,
              style: TextStyle(color: MolaRenk.metin),
            ),
          ],
        ],
      ),
    );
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
