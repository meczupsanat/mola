import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'tesekkur.dart';

import '../dil.dart';
import '../durum/yer_duzeltmeleri.dart';
import '../model/oneri.dart';
import '../model/sikayet.dart';
import '../model/yerel_yer.dart';
import '../servis/harita_devri.dart';
import '../servis/hata_kaydi.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'yerel_sesler.dart';
import 'sehir_sarkisi.dart';
import 'kasif_adi.dart';
import '../model/sehir_sarkisi.dart';

/// Yönetici kodunu sorar; doğruysa bu telefon onay ekranını görür.
Future<bool> yoneticiKoduAc(BuildContext context, Sunucu sunucu) async {
  final alan = TextEditingController();
  final kod = await showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(ceviri.yoneticiKodu),
      content: TextField(
        key: const ValueKey('yonetici-kodu-alani'),
        controller: alan,
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(hintText: ceviri.koduYaz),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, alan.text),
          child: Text(ceviri.gonder2),
        ),
      ],
    ),
  );
  alan.dispose();
  if (kod == null || kod.isEmpty || !context.mounted) return false;
  String mesaj;
  var oldu = false;
  try {
    oldu = await sunucu.yoneticiOl(kod);
    mesaj = oldu ? ceviri.buTelefonArtikYonetici : ceviri.kodYanlis;
  } on SunucuHatasi catch (h) {
    mesaj = h.mesaj.contains('Çok fazla deneme')
        ? ceviri.cokFazlaDenemeOlduBirSaat
        : ceviri.sunucuyaUlasilamadi;
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }
  return oldu;
}

/// Yalnız yöneticinin gördüğü ekran: gönderenin izin verdiği bildirim
/// fotoğrafları burada onaylanır ya da reddedilir. Onaylanan fotoğraf yerin
/// sayfasında görünür ve gönderene 100 puan yazılır.
class OnayEkrani extends StatefulWidget {
  const OnayEkrani({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<OnayEkrani> createState() => _OnayEkraniState();
}

class _OnayEkraniState extends State<OnayEkrani> {
  late Future<List<OnayBekleyen>> _liste = widget.sunucu
      .onayBekleyenFotograflar();
  late Future<List<YerelYer>> _yerler = widget.sunucu.onayBekleyenYerelYerler();
  late Future<List<OnayBekleyenSes>> _sesler = widget.sunucu
      .onayBekleyenSesler();
  late Future<List<SehirSarkisi>> _sarkilar = widget.sunucu
      .onayBekleyenSarkilar();
  late Future<List<Oneri>> _oneriler = _gecenOneriler();
  late Future<List<SikayetEdilen>> _sikayetler = widget.sunucu.sikayetKuyrugu();

  Future<List<Oneri>> _gecenOneriler() async => [
    for (final o in await widget.sunucu.oneriKutusu())
      if (o.durum == 'gecti' || o.durum == 'yapiliyor') o,
  ];

  late Future<List<YerDuzeltmesi>> _noktalar = widget.sunucu
      .bekleyenYerDuzeltmeleri();

  void _yenile() => setState(() {
    _noktalar = widget.sunucu.bekleyenYerDuzeltmeleri();
    _liste = widget.sunucu.onayBekleyenFotograflar();
    _yerler = widget.sunucu.onayBekleyenYerelYerler();
    _sesler = widget.sunucu.onayBekleyenSesler();
    _sarkilar = widget.sunucu.onayBekleyenSarkilar();
    _oneriler = _gecenOneriler();
    _sikayetler = widget.sunucu.sikayetKuyrugu();
  });

  Future<void> _karar(Oneri o, String durum) async {
    final not = TextEditingController();
    final tamam = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(o.baslik),
        content: TextField(
          controller: not,
          maxLength: 300,
          decoration: InputDecoration(
            labelText: ceviri.kullanicilaraNotIstegeBagli,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(ceviri.vazgec),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(ceviri.kaydet),
          ),
        ],
      ),
    );
    final metin = not.text;
    not.dispose();
    if (tamam != true) return;
    try {
      await widget.sunucu.oneriKarar(o.id, durum, metin);
    } catch (_) {}
    _yenile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ceviri.onayBekleyenler)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          YayinKorumasi(sunucu: widget.sunucu),
          const SizedBox(height: 24),
          Text(
            ceviri.sikayetler,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<SikayetEdilen>>(
            future: _sikayetler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) return Text(ceviri.listeAlinamadi);
              final l = s.data ?? const <SikayetEdilen>[];
              if (l.isEmpty) return Text(ceviri.sikayetYok);
              return Column(
                children: [
                  for (final x in l)
                    _SikayetKarti(
                      key: ValueKey('sikayet-${x.tur}-${x.id}'),
                      sikayet: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            ceviri.yerDuzeltmeleri,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<YerDuzeltmesi>>(
            future: _noktalar,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) return Text(ceviri.listeAlinamadi);
              final l = s.data ?? const <YerDuzeltmesi>[];
              if (l.isEmpty) return Text(ceviri.onayBekleyenDuzeltmeYok);
              return Column(
                children: [
                  for (final x in l)
                    _DuzeltmeKarti(
                      key: ValueKey('duzeltme-${x.id}'),
                      duzeltme: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            ceviri.fotograflar,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<OnayBekleyen>>(
            future: _liste,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(ceviri.listeAlinamadi);
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(ceviri.onayBekleyenFotografYok);
              }
              return Column(
                children: [
                  for (final b in l)
                    _OnayKarti(
                      key: ValueKey('onay-${b.id}'),
                      bekleyen: b,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(ceviri.sesler, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          FutureBuilder<List<OnayBekleyenSes>>(
            future: _sesler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(ceviri.listeAlinamadi);
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(ceviri.onayBekleyenSesYok);
              }
              return Column(
                children: [
                  for (final x in l)
                    SesOnayKarti(
                      key: ValueKey('onay-ses-${x.id}'),
                      ses: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(ceviri.sarkilar, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          FutureBuilder<List<SehirSarkisi>>(
            future: _sarkilar,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(ceviri.listeAlinamadi);
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(ceviri.onayBekleyenSarkiYok);
              }
              return Column(
                children: [
                  for (final x in l)
                    SarkiOnayKarti(
                      key: ValueKey('onay-sarki-${x.id}'),
                      sarki: x,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            ceviri.gecenOneriler,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<Oneri>>(
            future: _oneriler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              final l = s.data ?? const <Oneri>[];
              if (s.hasError || l.isEmpty) {
                return Text(ceviri.kararBekleyenOneriYok);
              }
              return Column(
                children: [
                  for (final o in l)
                    ListTile(
                      key: ValueKey('onay-oneri-${o.id}'),
                      contentPadding: EdgeInsets.zero,
                      title: Text(o.baslik),
                      subtitle: Text(
                        '${dil(o.durumAdi.$1, o.durumAdi.$2)} · '
                        '${o.evet}/${o.toplam}',
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (d) => _karar(o, d),
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'yapiliyor',
                            child: Text(ceviri.yapiliyor),
                          ),
                          PopupMenuItem(
                            value: 'yapildi',
                            child: Text(ceviri.yapildi),
                          ),
                          PopupMenuItem(
                            value: 'yapilmayacak',
                            child: Text(ceviri.yapilmayacak),
                          ),
                          PopupMenuItem(
                            value: 'gizli',
                            child: Text(ceviri.gizle),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            ceviri.yerelAnlatimYerleri,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          FutureBuilder<List<YerelYer>>(
            future: _yerler,
            builder: (context, s) {
              if (s.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.hasError) {
                return Text(ceviri.listeAlinamadi);
              }
              final l = s.data ?? const [];
              if (l.isEmpty) {
                return Text(ceviri.onayBekleyenYerYok);
              }
              return Column(
                children: [
                  for (final y in l)
                    _YerelYerKarti(
                      key: ValueKey('onay-yerel-${y.id}'),
                      yer: y,
                      sunucu: widget.sunucu,
                      bitti: _yenile,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          HataKayitlari(sunucu: widget.sunucu),
        ],
      ),
    );
  }
}

/// Uygulamanın verdiği hatalar; kişisel bilgi taşımaz. En yenisi üstte.
class HataKayitlari extends StatefulWidget {
  const HataKayitlari({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<HataKayitlari> createState() => _HataKayitlariState();
}

class _HataKayitlariState extends State<HataKayitlari> {
  late Future<List<HataOzeti>> _liste = _getir();

  Future<List<HataOzeti>> _getir() async => [
    for (final h in await widget.sunucu.hataOzeti()) HataOzeti.jsondan(h),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return FutureBuilder<List<HataOzeti>>(
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const <HataOzeti>[];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(ceviri.hataKayitlari, style: yazi.titleMedium),
            const SizedBox(height: 8),
            if (s.connectionState != ConnectionState.done)
              const Center(child: CircularProgressIndicator())
            else if (s.hasError)
              YuklenemediSatiri(
                yenidenDene: () => setState(() => _liste = _getir()),
              )
            else if (l.isEmpty)
              Text(ceviri.hataYok)
            else ...[
              TextButton.icon(
                key: const ValueKey('hatalari-kopyala'),
                onPressed: () => Clipboard.setData(
                  ClipboardData(text: l.map((h) => h.yazi).join('\n\n')),
                ),
                icon: const Icon(Icons.copy),
                label: Text(ceviri.hatalariKopyala),
              ),
              for (final h in l)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    h.yazi,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    textDirection: TextDirection.ltr,
                    style: yazi.bodySmall,
                  ),
                ),
            ],
          ],
        );
      },
    );
  }
}

/// Yayın koruması anahtarı: deneme döneminde kapalı, yayına çıkarken açılır.
class YayinKorumasi extends StatefulWidget {
  const YayinKorumasi({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<YayinKorumasi> createState() => _YayinKorumasiState();
}

class _YayinKorumasiState extends State<YayinKorumasi> {
  KorumaDurumu? _durum;
  bool _hata = false;
  bool _gonderiliyor = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    if (_hata) setState(() => _hata = false);
    try {
      final d = await widget.sunucu.korumaDurumu();
      if (mounted) setState(() => _durum = d);
    } on Object {
      if (mounted) setState(() => _hata = true);
    }
  }

  Future<void> _cevir(bool acik) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.korumaAyarla(acik);
      await _yukle();
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ceviri.kaydedilemedi)));
      }
    }
    if (mounted) setState(() => _gonderiliyor = false);
  }

  @override
  Widget build(BuildContext context) {
    final d = _durum;
    if (d == null) {
      return _hata
          ? YuklenemediSatiri(yenidenDene: _yukle)
          : const Center(child: CircularProgressIndicator());
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          key: const ValueKey('yayin-korumasi'),
          contentPadding: EdgeInsets.zero,
          value: d.yayinda,
          onChanged: _gonderiliyor ? null : _cevir,
          title: Text(ceviri.yayinKorumasi),
          subtitle: Text(
            d.yayinda ? ceviri.yayinKorumasiAcik : ceviri.yayinKorumasiKapali,
          ),
        ),
        if (!d.kodUzun)
          Text(
            ceviri.yoneticiKoduKisa,
            key: const ValueKey('yonetici-kodu-kisa'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
      ],
    );
  }
}

/// Şikâyet edilmiş bir içerik: kalsın ya da kaldır.
class _SikayetKarti extends StatefulWidget {
  const _SikayetKarti({
    super.key,
    required this.sikayet,
    required this.sunucu,
    required this.bitti,
  });

  final SikayetEdilen sikayet;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_SikayetKarti> createState() => _SikayetKartiState();
}

class _SikayetKartiState extends State<_SikayetKarti> {
  bool _gonderiliyor = false;

  Future<void> _karar(bool kalsin) async {
    if (!kalsin) {
      final evet = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(widget.sikayet.baslik),
          content: Text(ceviri.sikayetKaldirilsinMi),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(ceviri.vazgec),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(ceviri.sikayetKaldir),
            ),
          ],
        ),
      );
      if (evet != true || !mounted) return;
    }
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.sikayetKarar(widget.sikayet, kalsin);
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ceviri.kaydedilemedi)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final x = widget.sikayet;
    final yazi = Theme.of(context).textTheme;
    final tur = switch (x.tur) {
      'rota' => ceviri.rota,
      'yuruyus' => ceviri.birlikteYuruyus,
      'yer' => ceviri.yerelAnlatimlar,
      'sarki' => ceviri.sarki,
      _ => dil('Anlık not', 'Live note'),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(x.baslik, style: yazi.titleMedium),
              Text(
                [
                  tur,
                  if (x.sehir.isNotEmpty) x.sehir,
                  dil('${x.sikayet} şikâyet', '${x.sikayet} reports'),
                  if (x.gizli) ceviri.sikayetGizlendi,
                ].join(' · '),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              if (x.metin.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(x.metin, style: yazi.bodyMedium),
              ],
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  OutlinedButton(
                    key: ValueKey('sikayet-kaldir-${x.tur}-${x.id}'),
                    onPressed: _gonderiliyor ? null : () => _karar(false),
                    child: Text(ceviri.sikayetKaldir),
                  ),
                  FilledButton(
                    key: ValueKey('sikayet-kalsin-${x.tur}-${x.id}'),
                    onPressed: _gonderiliyor ? null : () => _karar(true),
                    child: Text(ceviri.sikayetKalsin),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Onaydan önce bakılacaklar (yerel anlatım yeri).
const yerelOnayKontrolleri = [
  (
    'Konum anlatılan yerle uyuşuyor',
    'The location matches the place described',
  ),
  ('Kişisel bilgi ya da suçlama yok', 'No personal details or accusations'),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _YerelYerKarti extends StatefulWidget {
  const _YerelYerKarti({
    super.key,
    required this.yer,
    required this.sunucu,
    required this.bitti,
  });

  final YerelYer yer;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_YerelYerKarti> createState() => _YerelYerKartiState();
}

class _YerelYerKartiState extends State<_YerelYerKarti> {
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;
  late final Future<Map<String, String>> _ad = kasifAdlariYukle(
    widget.sunucu,
    'yer',
    ['${widget.yer.id}'],
  );

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.yerelYerKarar(widget.yer.id, onay);
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ceviri.kaydedilemedi)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final y = widget.yer;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(y.ad, style: yazi.titleMedium),
              Text(
                dil(
                  '${y.sehir ?? ''} · ${y.dogrulama} doğrulama · ${y.sikayet} şikâyet'
                      '${y.durum == 'gizli' ? ' · şikâyetle gizlendi' : ''}',
                  '${y.sehir ?? ''} · ${y.dogrulama} confirmations · ${y.sikayet} reports'
                      '${y.durum == 'gizli' ? ' · hidden by reports' : ''}',
                ),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 6),
              Text(y.anlatim, style: yazi.bodyMedium),
              FutureBuilder<Map<String, String>>(
                future: _ad,
                builder: (_, a) =>
                    KasifSatiri(ad: a.data?['${y.id}'], satir: 2),
              ),
              Text(
                '${y.konum.latitude.toStringAsFixed(5)}, ${y.konum.longitude.toStringAsFixed(5)}',
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
              for (final (i, (tr, en)) in yerelOnayKontrolleri.indexed)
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
                            _bakildi.length < yerelOnayKontrolleri.length
                        ? null
                        : () => _karar(true),
                    child: Text(ceviri.onayla),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnayKarti extends StatefulWidget {
  const _OnayKarti({
    super.key,
    required this.bekleyen,
    required this.sunucu,
    required this.bitti,
  });

  final OnayBekleyen bekleyen;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_OnayKarti> createState() => _OnayKartiState();
}

/// Onaydan önce bakılacaklar.
const onayKontrolleri = [
  ('Fotoğraf bu yere ait', 'The photo is of this place'),
  ('Yüz ya da plaka seçilmiyor', 'No faces or number plates can be made out'),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _OnayKartiState extends State<_OnayKarti> {
  late final Set<String> _secilen = {...widget.bekleyen.fotograflar};
  late final Future<Map<String, String>> _adlar = kasifAdlariYukle(
    widget.sunucu,
    'foto',
    widget.bekleyen.fotograflar,
  );
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;

  bool get _onaylanabilir =>
      _secilen.isNotEmpty &&
      _bakildi.length == onayKontrolleri.length &&
      widget.bekleyen.mekanId != null;

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.fotoKarar(
        widget.bekleyen.id,
        onay ? _secilen.toList() : const [],
      );
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ceviri.kaydedilemedi)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bekleyen;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                b.mekanAdi ?? ceviri.yerBelirtilmemis,
                style: yazi.titleMedium,
              ),
              if (b.not.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(b.not, style: yazi.bodyMedium),
              ],
              FutureBuilder<Map<String, String>>(
                future: _adlar,
                builder: (_, a) =>
                    KasifSatiri(ad: a.data?.values.firstOrNull, satir: 2),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final f in b.fotograflar)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 8),
                        child: _SecilebilirFoto(
                          yol: f,
                          sunucu: widget.sunucu,
                          secili: _secilen.contains(f),
                          degisti: (v) => setState(
                            () => v ? _secilen.add(f) : _secilen.remove(f),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              for (final (i, (tr, en)) in onayKontrolleri.indexed)
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _bakildi.contains(i),
                  onChanged: (v) => setState(
                    () => v == true ? _bakildi.add(i) : _bakildi.remove(i),
                  ),
                  title: Text(dil(tr, en)),
                ),
              if (b.mekanId == null)
                Text(
                  ceviri.buBildirimBirYereBagliDegil,
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: _gonderiliyor ? null : () => _karar(false),
                    child: Text(ceviri.reddet),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: _gonderiliyor || !_onaylanabilir
                        ? null
                        : () => _karar(true),
                    child: Text(ceviri.onayla),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecilebilirFoto extends StatelessWidget {
  const _SecilebilirFoto({
    required this.yol,
    required this.sunucu,
    required this.secili,
    required this.degisti,
  });

  final String yol;
  final Sunucu sunucu;
  final bool secili;
  final ValueChanged<bool> degisti;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => degisti(!secili),
      child: Stack(
        children: [
          SunucuFotografi(yol: yol, sunucu: sunucu, boyut: 120),
          PositionedDirectional(
            end: 4,
            top: 4,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: FotografYazisi.serit,
                shape: BoxShape.circle,
              ),
              child: Icon(
                secili ? Icons.check_circle : Icons.circle_outlined,
                color: secili ? GeceRenk.altinParlak : FotografYazisi.yaziRengi,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kapalı depodaki bir fotoğrafı imzalı adresle gösterir.
class SunucuFotografi extends StatefulWidget {
  const SunucuFotografi({
    super.key,
    required this.yol,
    required this.sunucu,
    this.boyut = 120,
  });

  final String yol;
  final Sunucu sunucu;
  final double boyut;

  @override
  State<SunucuFotografi> createState() => _SunucuFotografiState();
}

class _SunucuFotografiState extends State<SunucuFotografi> {
  late final Future<String> _adres = widget.sunucu.fotoAdresi(widget.yol);

  @override
  Widget build(BuildContext context) {
    final yer = SizedBox(
      width: widget.boyut,
      height: widget.boyut,
      child: const ColoredBox(color: Colors.black26),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: FutureBuilder<String>(
        future: _adres,
        builder: (context, s) => s.hasData
            ? Image.network(
                s.data!,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                width: widget.boyut,
                height: widget.boyut,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => yer,
              )
            : yer,
      ),
    );
  }
}

/// Yerin sayfasında, onaylanmış gezgin fotoğrafları.
class OnayliFotograflar extends StatefulWidget {
  const OnayliFotograflar({
    super.key,
    required this.mekanId,
    required this.sunucu,
    this.ugrandi = true,
  });

  final String mekanId;
  final Sunucu sunucu;

  /// Ayın kapağı için oyu yalnız o yere uğrayanlar verir.
  final bool ugrandi;

  @override
  State<OnayliFotograflar> createState() => _OnayliFotograflarState();
}

class _OnayliFotograflarState extends State<OnayliFotograflar> {
  late final Future<List<String>> _liste = widget.sunucu
      .mekanFotograflari(widget.mekanId)
      .catchError((Object _) => const <String>[]);
  late final Future<Map<String, (int, bool)>> _tesekkurler = _liste.then(
    (l) => tesekkurleriYukle(widget.sunucu, 'foto', l),
  );
  late final Future<Map<String, String>> _adlar = _liste.then(
    (l) => kasifAdlariYukle(widget.sunucu, 'foto', l),
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const [];
        if (l.isEmpty) {
          if (s.connectionState != ConnectionState.done) {
            return const SizedBox.shrink();
          }
          return Padding(
            key: const ValueKey('gezgin-fotografi-yok'),
            padding: const EdgeInsets.only(top: 20),
            child: Text(
              ceviri.henuzGezginFotografiYokYukaridakiFotograf,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: MolaRenk.metinIkincil),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dil('Gezginlerin fotoğrafları', "Travellers' photos"),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text(
                ceviri.ayinEnCokTesekkurAlanFotografi,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 8),
              FutureBuilder<(Map<String, (int, bool)>, Map<String, String>)>(
                future: (_tesekkurler, _adlar).wait,
                builder: (context, t) {
                  final (sayilar, adlar) =
                      t.data ??
                      (const <String, (int, bool)>{}, const <String, String>{});
                  return SizedBox(
                    // Ad satırı büyük yazıda da sığsın.
                    height:
                        150 +
                        (adlar.isEmpty
                            ? 0
                            : MediaQuery.textScalerOf(context).scale(20)),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        for (final y in l)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: Column(
                              children: [
                                SunucuFotografi(
                                  yol: y,
                                  sunucu: widget.sunucu,
                                  boyut: 110,
                                ),
                                if (adlar[y] case final ad?)
                                  SizedBox(
                                    width: 110,
                                    child: KasifSatiri(ad: ad),
                                  ),
                                TesekkurDugmesi(
                                  tur: 'foto',
                                  hedef: y,
                                  sunucu: widget.sunucu,
                                  sayi: sayilar[y]?.$1 ?? 0,
                                  benim: sayilar[y]?.$2 ?? false,
                                  kucuk: true,
                                  kapali: widget.ugrandi
                                      ? null
                                      : ceviri
                                            .burayaUgrayincaFotograflaraTesekkurEdebilirsin,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Yer sayfasının üstündeki büyük fotoğraf: bu ayın kapağı varsa gezgin
/// fotoğrafı, yoksa [yedek].
class AyinKapagi extends StatefulWidget {
  const AyinKapagi({
    super.key,
    required this.mekanId,
    required this.sunucu,
    required this.yedek,
    this.yaziYeri = _altSolYazi,
    this.duzen,
  });

  final String mekanId;
  final Sunucu sunucu;
  final Widget yedek;

  /// "Ayın kapağı" rozetinin duracağı yer.
  final FotografYazisiYeri yaziYeri;

  /// Yazıyı fotoğrafın dışına alan yerleşim; [yedek] de aynısını kullanır.
  final FotografDuzeni? duzen;

  static Widget _altSolYazi(Widget yazi) => PositionedDirectional(
    start: 10,
    end: 10,
    bottom: 12,
    child: Align(alignment: AlignmentDirectional.bottomStart, child: yazi),
  );

  @override
  State<AyinKapagi> createState() => _AyinKapagiState();
}

class _AyinKapagiState extends State<AyinKapagi> {
  late final Future<String?> _adres = _yukle();
  String? _kasif;

  Future<String?> _yukle() async {
    try {
      final y = await widget.sunucu.mekanKapagi(widget.mekanId);
      if (y == null) return null;
      final (adres, adlar) = await (
        widget.sunucu.fotoAdresi(y),
        kasifAdlariYukle(widget.sunucu, 'foto', [y]),
      ).wait;
      _kasif = adlar[y];
      return adres;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _adres,
      builder: (context, s) {
        final adres = s.data;
        if (adres == null) return widget.yedek;
        final yazi = _kasif == null
            ? ceviri.ayinKapagiGezginFotografi
            : ceviri.ayinKapagiKasif(_kasif!);
        return Image.network(
          adres,
          webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
          fit: BoxFit.cover,
          // Rozet yalnız gezgin fotoğrafı görününce çıkar; fotoğraf gelmezse
          // [yedek] kendi sahibinin adıyla durur, iki yazı üst üste binmez.
          frameBuilder: (context, resim, kare, hemen) {
            final geldi = kare != null || hemen;
            if (widget.duzen case final d?) {
              return d(resim, geldi ? yazi : null);
            }
            return Stack(
              fit: StackFit.expand,
              children: [
                resim,
                if (geldi) widget.yaziYeri(FotografYazisi(yazi)),
              ],
            );
          },
          errorBuilder: (_, _, _) => widget.yedek,
        );
      },
    );
  }
}

/// Bir kullanıcının önerdiği doğru nokta. Önce haritada bakılır, sonra
/// onaylanır; onaylanınca herkesin haritasında yer oraya taşınır.
class _DuzeltmeKarti extends StatefulWidget {
  const _DuzeltmeKarti({
    super.key,
    required this.duzeltme,
    required this.sunucu,
    required this.bitti,
  });

  final YerDuzeltmesi duzeltme;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_DuzeltmeKarti> createState() => _DuzeltmeKartiState();
}

class _DuzeltmeKartiState extends State<_DuzeltmeKarti> {
  bool _gonderiliyor = false;

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.yerDuzeltmeKarar(widget.duzeltme.id, onay);
      widget.bitti();
    } on Object {
      if (!mounted) return;
      setState(() => _gonderiliyor = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(ceviri.sunucuyaUlasilamadi)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final x = widget.duzeltme;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(x.mekanAdi, style: yazi.titleSmall),
          Text(
            [
              ceviri.p0Kayacak(mesafeYazisi(x.metre.toDouble())),
              if (x.kisi > 1) ceviri.p0KisiOnerdi(x.kisi),
            ].join(' · '),
          ),
          Wrap(
            spacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton(
                onPressed: () => unawaited(
                  launchUrl(
                    geoAdresi(x.yeni, ad: x.mekanAdi),
                    mode: LaunchMode.externalApplication,
                  ).catchError((Object _) => false),
                ),
                child: Text(ceviri.haritadaBak),
              ),
              OutlinedButton(
                onPressed: _gonderiliyor ? null : () => _karar(false),
                child: Text(ceviri.reddet),
              ),
              FilledButton(
                onPressed: _gonderiliyor ? null : () => _karar(true),
                child: Text(ceviri.onayla),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
