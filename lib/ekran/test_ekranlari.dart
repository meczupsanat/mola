import 'dart:async';

import '../durum/okuma_hizi.dart';

import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../durum/test_notlari.dart';
import '../model/mekan.dart';
import '../durum/gorunum.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'bildirim_fotograflari.dart';
import 'kasif_adi.dart';
import 'kvkk.dart';
import '../dil.dart';
import 'panel.dart';
import 'sehrin_nabzi_kuresi.dart';
import 'oneri_kutusu.dart';
import 'oneri_oylama.dart';
import 'onay_ekrani.dart';
import '../durum/yer_duzeltmeleri.dart';
import '../servis/hiz_olcer.dart';
import '../servis/saat.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../veri/muzekart.dart';
import '../harita/harita_gorunumu.dart';

/// Test notlarını telefonun paylaş menüsüyle gönderir; testte sahtesi verilir.
typedef Paylasici = Future<void> Function(String metin);

Future<void> cihazdaPaylas(String metin) async {
  await SharePlus.instance.share(ShareParams(text: metin, subject: 'MOLA'));
}

/// Eksik yer bildirirken seçilen türler.
List<(String, String)> get eksikYerTurleri => [
  ('tarihi', ceviri.tarihiYer),
  ('muze', ceviri.muze2),
  ('mola', ceviri.yemeIcme),
  ('baska', ceviri.baska),
];

/// Bir yer ya da eksik bir yer için kısa geri bildirim penceresi.
Future<bool> geriBildirimAc(
  BuildContext context, {
  required TestNotlari testNotlari,
  required GeriBildirimTuru tur,
  Mekan? mekan,
  LatLng? konum,
  FotoSecici? fotoSecici,
}) async {
  final eksik = tur == GeriBildirimTuru.eksikYer;
  final sonuc =
      await showDialog<(String, String, List<Uint8List>, bool, String)>(
        context: context,
        builder: (_) => _GeriBildirimPenceresi(
          tur: tur,
          eksik: eksik,
          mekan: mekan,
          fotoSecici: fotoSecici,
        ),
      );
  if (sonuc == null) return false;
  final (ad, not, fotolar, izin, kasif) = sonuc;
  if (fotolar.isNotEmpty && izin) unawaited(kasifAdiSakla(kasif));
  testNotlari.bildir(
    tur,
    mekanId: mekan?.id,
    mekanAdi: eksik ? ad : mekan?.ad,
    enlem: konum?.latitude ?? mekan?.konum.latitude,
    boylam: konum?.longitude ?? mekan?.konum.longitude,
    not: not,
    fotograflar: fotolar,
    fotoIzni: izin,
    kasifAdi: kasif,
  );
  if (!context.mounted) return true;
  final tesekkur = tur == GeriBildirimTuru.fotograf
      ? ceviri.fotografIncelenecek
      : ceviri.tesekkurlerNotunMolaEkibineIletildi;
  const anahtar = ValueKey('geri-bildirim-tamam');
  if (ModalRoute.of(context) is PopupRoute) {
    // Alttan çıkan haber yer penceresinin arkasında kalırdı.
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        key: anahtar,
        backgroundColor: MolaRenk.yuzey,
        content: Text(tesekkur),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(ceviri.tamam),
          ),
        ],
      ),
    );
  } else {
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(key: anahtar, content: Text(tesekkur)));
  }
  return true;
}

class _GeriBildirimPenceresi extends StatefulWidget {
  const _GeriBildirimPenceresi({
    required this.tur,
    required this.eksik,
    this.mekan,
    this.fotoSecici,
  });

  final GeriBildirimTuru tur;
  final bool eksik;
  final Mekan? mekan;
  final FotoSecici? fotoSecici;

  @override
  State<_GeriBildirimPenceresi> createState() => _GeriBildirimPenceresiState();
}

class _GeriBildirimPenceresiState extends State<_GeriBildirimPenceresi> {
  // Yalnız paylaşılan fotoğraf yayınlanır; hata bildirimine eklenen fotoğrafı
  // MOLA ekibi görür, yayın izni istenmez.
  late final _fotolar = FotoSecimi(
    izinGerek: widget.tur == GeriBildirimTuru.fotograf || widget.eksik,
  );
  // Uyarı pencerenin içinde yazılır; alttaki çubuk pencerenin arkasında
  // kalıp görünmezdi.
  final _uyari = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _uyari.dispose();
    _fotolar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eksik = widget.eksik;
    final tur = widget.tur;
    final yer = widget.mekan?.ad ?? '';
    final foto = tur == GeriBildirimTuru.fotograf;
    final yanlis = tur == GeriBildirimTuru.bilgiYanlis;
    return DenetimliPencere(
      ilkler: const ['', '', '', ''],
      kur: (ctx, d) {
        final kasifAlani = d[3];
        final adAlani = d[0];
        final notAlani = d[1];
        final turAlani = d[2];
        return AlertDialog(
          backgroundColor: MolaRenk.yuzey,
          title: Text(eksik ? ceviri.eksikBirYerBildir : tur.etiket),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eksik
                      ? ceviri.sectiginNoktadakiYerinAdiniYazVe
                      : switch (tur) {
                          GeriBildirimTuru.fotograf =>
                            ceviri.fotografPaylasAciklama(yer),
                          GeriBildirimTuru.kulturelDegil =>
                            ceviri.kulturelDegilAciklama(yer),
                          _ => ceviri.bilgiYanlisAciklama(yer),
                        },
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 12),
                if (eksik) ...[
                  TextField(
                    key: const ValueKey('eksik-yer-adi'),
                    controller: adAlani,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(labelText: ceviri.yerinAdi),
                  ),
                  const SizedBox(height: 12),
                  ListenableBuilder(
                    listenable: turAlani,
                    builder: (ctx, _) => Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        for (final (anahtar, etiket) in eksikYerTurleri)
                          ChoiceChip(
                            key: ValueKey('eksik-tur-$anahtar'),
                            label: Text(etiket),
                            selected: turAlani.text == etiket,
                            onSelected: (_) => turAlani.text = etiket,
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (!foto)
                  TextField(
                    key: const ValueKey('geri-bildirim-notu'),
                    controller: notAlani,
                    minLines: 2,
                    maxLines: 5,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: yanlis
                          ? ceviri.yanlisOlanBilgi
                          : ceviri.notunIstegeBagli,
                    ),
                  ),
                const SizedBox(height: 8),
                BildirimFotograflari(
                  secim: _fotolar,
                  secici: widget.fotoSecici ?? cihazdanFotoSec,
                ),
                // Yalnız yayınlanacak fotoğrafın altına ad yazılır.
                ListenableBuilder(
                  listenable: _fotolar,
                  builder: (_, _) =>
                      _fotolar.izinGerek && _fotolar.fotolar.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: KasifAdiAlani(denetim: kasifAlani),
                        )
                      : const SizedBox.shrink(),
                ),
                ValueListenableBuilder<String?>(
                  valueListenable: _uyari,
                  builder: (_, u, _) => u == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            u,
                            key: const ValueKey('geri-bildirim-uyari'),
                            style: TextStyle(color: MolaRenk.uyari),
                          ),
                        ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(ceviri.vazgec),
            ),
            FilledButton(
              key: const ValueKey('geri-bildirim-kaydet'),
              onPressed: () {
                if (eksik && adAlani.text.trim().isEmpty) {
                  _uyari.value = ceviri.onceYerinAdiniYaz;
                  return;
                }
                if (_fotolar.hazirlaniyor) return;
                if (yanlis &&
                    notAlani.text.trim().isEmpty &&
                    _fotolar.fotolar.isEmpty) {
                  _uyari.value = ceviri.onceYanlisiYaz;
                  return;
                }
                if (foto && _fotolar.fotolar.isEmpty) {
                  _uyari.value = ceviri.onceEnAzBirFotografEkle;
                  return;
                }
                if (!_fotolar.gonderilebilir) {
                  _uyari.value =
                      ceviri.fotograflariGondermekIcinKutuyuIsaretleYa;
                  return;
                }
                if (kasifAdiUyarisi(kasifAlani.text) case final u?) {
                  _uyari.value = u;
                  return;
                }
                final turu = turAlani.text;
                final not = notAlani.text.trim();
                Navigator.of(ctx).pop((
                  adAlani.text.trim(),
                  eksik && turu.isNotEmpty
                      ? (not.isEmpty ? '[$turu]' : '[$turu] $not')
                      : notAlani.text,
                  List<Uint8List>.of(_fotolar.fotolar),
                  _fotolar.izin,
                  kasifAdiTemiz(kasifAlani.text),
                ));
              },
              child: Text(ceviri.gonder),
            ),
          ],
        );
      },
    );
  }
}

/// "Buradayım, yerini düzelt": kullanıcı onaylarsa bulunduğu nokta MOLA
/// ekibine gider. Yeni konum basıldığı anda alınır.
Future<void> yerDuzeltAc(BuildContext context, Mekan mekan) async {
  final yeni = duzeltmeNoktasi(mekan, uygulamaSaati());
  final sunucu = uygulamaSunucusu;
  if (yeni == null || sunucu == null) return;
  final tamam = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      backgroundColor: MolaRenk.yuzey,
      title: Text(ceviri.buradayimYeriniDuzelt),
      content: SingleChildScrollView(
        child: Text(
          ceviri.p0HaritadaSenden1UzaktaGorunuyor(
            mekan.ad,
            mesafeYazisi(metreArasi(yeni, mekan.konum)),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          key: const ValueKey('yerini-duzelt-gonder'),
          onPressed: () => Navigator.pop(c, true),
          child: Text(ceviri.buradayimGonder),
        ),
      ],
    ),
  );
  if (tamam != true) return;
  var oldu = false;
  try {
    oldu = await sunucu.hazirla();
    if (oldu) {
      await sunucu.yerDuzeltOner(
        mekanId: mekan.id,
        mekanAdi: mekan.ad,
        yeni: yeni,
        eski: mekan.konum,
      );
    }
  } catch (_) {
    oldu = false;
  }
  if (!context.mounted) return;
  // Alttan çıkan haber yer penceresinin arkasında kalırdı.
  await showDialog<void>(
    context: context,
    builder: (c) => AlertDialog(
      key: const ValueKey('yerini-duzelt-sonuc'),
      backgroundColor: MolaRenk.yuzey,
      content: Text(
        oldu
            ? ceviri.tesekkurlerNotunMolaEkibineIletildi
            : ceviri.sunucuyaUlasilamadi,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text(ceviri.tamam),
        ),
      ],
    ),
  );
}

/// Yerin sayfasının sonundaki "Bu yer hakkında" bölümü.
class GeriBildirimBolumu extends StatelessWidget {
  const GeriBildirimBolumu({
    super.key,
    required this.mekan,
    required this.testNotlari,
    this.fotograf = true,
  });

  final Mekan mekan;
  final TestNotlari testNotlari;

  /// "Fotoğraf paylaş" düğmesi burada mı durur.
  final bool fotograf;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ceviri.buYerHakkinda,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(color: MolaRenk.metinIkincil),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            TextButton.icon(
              key: const ValueKey('bildir-kulturel-degil'),
              onPressed: () => geriBildirimAc(
                context,
                testNotlari: testNotlari,
                tur: GeriBildirimTuru.kulturelDegil,
                mekan: mekan,
              ),
              icon: const Icon(Icons.flag_outlined, size: 18),
              label: Text(ceviri.kulturelDegil),
            ),
            TextButton.icon(
              key: const ValueKey('bildir-bilgi-yanlis'),
              onPressed: () => geriBildirimAc(
                context,
                testNotlari: testNotlari,
                tur: GeriBildirimTuru.bilgiYanlis,
                mekan: mekan,
              ),
              icon: const Icon(Icons.edit_note, size: 18),
              label: Text(ceviri.bilgiYanlis),
            ),
            if (duzeltmeNoktasi(mekan, uygulamaSaati()) != null &&
                uygulamaSunucusu != null)
              TextButton.icon(
                key: const ValueKey('bildir-yerini-duzelt'),
                onPressed: () => yerDuzeltAc(context, mekan),
                icon: const Icon(Icons.edit_location_alt_outlined, size: 18),
                label: Text(ceviri.buradayimYeriniDuzelt),
              ),
            if (fotograf)
              TextButton.icon(
                key: const ValueKey('bildir-fotograf'),
                onPressed: () => geriBildirimAc(
                  context,
                  testNotlari: testNotlari,
                  tur: GeriBildirimTuru.fotograf,
                  mekan: mekan,
                ),
                icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                label: Text(ceviri.fotografPaylas),
              ),
          ],
        ),
      ],
    );
  }
}

/// Üst şeritteki menü: test notları, eksik yer, gizlilik, tanıtım.
/// Uygulamanın dilini seçtirir. Her dil kendi adıyla yazılır.
Future<void> _dilSec(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  builder: (ctx) => SafeArea(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (d, ad) in [
          (Dil.tr, 'Türkçe'),
          (Dil.en, 'English'),
          (Dil.ar, 'العربية'),
        ])
          ListTile(
            key: ValueKey('dil-${d.name}'),
            title: Text(ad),
            trailing: dilAyari.value == d ? const Icon(Icons.check) : null,
            onTap: () {
              Navigator.of(ctx).pop();
              dilAyari.sec(d);
            },
          ),
      ],
    ),
  ),
);

/// Şehrin nabzı küresinin görünümünü ve boyunu seçtirir; seçim hemen
/// haritaya yansır, önizleme sayfada döner.
Future<void> _kureSec(BuildContext context) => molaPaneliAc<void>(
  context,
  builder: (ctx) => ValueListenableBuilder<(KureGorunumu, bool, KureRengi)>(
    valueListenable: kureAyari,
    builder: (ctx, ayar, _) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          key: const ValueKey('kure-sayfasi'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              ceviri.sehrinNabziKuresi,
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Center(child: SehrinNabziKuresi(canli: false, onTap: () {})),
            const SizedBox(height: 16),
            if (acikKureler.length > 1) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  for (final g in acikKureler)
                    ChoiceChip(
                      key: ValueKey('kure-${g.name}'),
                      label: Text(g.ad),
                      selected: ayar.$1 == g,
                      onSelected: (_) => kureAyari.sec(gorunum: g),
                    ),
                ],
              ),
              const SizedBox(height: 14),
            ],
            // Seçili kürenin üç renk takımı, her biri küçük önizlemeyle.
            Wrap(
              spacing: 12,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final r in KureRengi.values)
                  InkWell(
                    key: ValueKey('kure-renk-${r.name}'),
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => kureAyari.sec(renk: r),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: ayar.$3 == r
                              ? MolaRenk.altin
                              : MolaRenk.altin.withValues(alpha: 0.2),
                          width: ayar.$3 == r ? 1.6 : 1,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IgnorePointer(
                            child: SehrinNabziKuresi(
                              canli: false,
                              onTap: () {},
                              cap: 34,
                              renk: r,
                            ),
                          ),
                          Text(r.ad, style: const TextStyle(fontSize: 11.5)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ChoiceChip(
                  key: const ValueKey('kure-kucuk'),
                  label: Text(ceviri.kucuk),
                  selected: !ayar.$2,
                  onSelected: (_) => kureAyari.sec(buyuk: false),
                ),
                ChoiceChip(
                  key: const ValueKey('kure-buyuk'),
                  label: Text(ceviri.buyuk),
                  selected: ayar.$2,
                  onSelected: (_) => kureAyari.sec(buyuk: true),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  ),
);

Future<void> menuAc(
  BuildContext context, {
  required TestNotlari testNotlari,
  required LatLng? Function() bakilanNokta,
  required Paylasici paylas,
  VoidCallback? tanitimiAc,
  VoidCallback? havaAc,
  VoidCallback? kacDakikamAc,
  VoidCallback? hassasiyetAc,
  VoidCallback? gosterKartiAc,
  VoidCallback? listelerimAc,
  VoidCallback? defterAc,
  VoidCallback? hatiraAc,
  VoidCallback? rotalarimAc,
  int? puan,
  VoidCallback? puanlarAc,
  int gizliSayisi = 0,
  VoidCallback? gizlenenlerAc,
  String? sehirAdi,
  VoidCallback? sehirAc,
  VoidCallback? paylasimlarAc,
  bool takipDuraklatildi = false,
  VoidCallback? takipDegistir,
  VoidCallback? geriDon,
  VoidCallback? eksikYerSec,
  bool yonetici = false,
  VoidCallback? onayAc,
  bool? denemeNotlariGoster,
}) {
  void isaretle() {
    if (geriDon != null) MenuDonusu.isaretle(geriDon);
  }

  return molaPaneliAc<void>(
    context,
    backgroundColor: MolaRenk.yuzey,
    // Menü baştan tam boyda açılır. İçerik kadar açılınca bir bölüme
    // dokunmak bütün pencereyi büyütüyor, arka desen her karede baştan
    // çiziliyordu; seçenekler takılarak geliyordu (Müslüm, 1 Ocak 2027).
    builder: (ctx) => SafeArea(
      child: SizedBox.expand(
        key: const ValueKey('menu-govdesi'),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: Material(
                  color: MolaRenk.uyari.withValues(alpha: 0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: MolaRenk.uyari.withValues(alpha: 0.25),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        key: const ValueKey('menu-112'),
                        dense: true,
                        leading: KabarikIkon(
                          ikon: Icons.emergency_outlined,
                          renk: MolaRenk.uyari,
                          boyut: 34,
                        ),
                        title: Text(ceviri.acilDurum112),
                        subtitle: Text(
                          ceviri.aramaEkrani112YaziliAcilirAramayi,
                        ),
                        onTap: () {
                          final haber = ScaffoldMessenger.maybeOf(ctx);
                          Navigator.of(ctx).pop();
                          // Arama açılamazsa (bilgisayarda, tablette) ne yapılacağı
                          // söylenir.
                          launchUrl(
                            Uri(scheme: 'tel', path: '112'),
                          ).catchError((Object _) => false).then((acildi) {
                            if (!acildi) {
                              haber?.showSnackBar(
                                SnackBar(
                                  content: Text(ceviri.telefonundan112yiAra),
                                ),
                              );
                            }
                          });
                        },
                      ),
                      Divider(
                        height: 1,
                        indent: 14,
                        endIndent: 14,
                        color: MolaRenk.uyari.withValues(alpha: 0.2),
                      ),
                      ListTile(
                        key: const ValueKey('menu-kades'),
                        dense: true,
                        leading: KabarikIkon(
                          ikon: Icons.shield_outlined,
                          renk: MolaRenk.uyari,
                          boyut: 34,
                        ),
                        // Yalnız "KADES"; tam adı ekran okuyucuda ve uzun basınca
                        // (Müslüm: "ismin tam açılımını yazma çok yer tutmuş").
                        title: Tooltip(
                          message:
                              ceviri.kadesKadinDestekUygulamasiYukluyseUygulama,
                          child: Semantics(
                            label: ceviri.kadesKadinDestekUygulamasi,
                            excludeSemantics: true,
                            child: const Text('KADES'),
                          ),
                        ),
                        trailing: Icon(
                          Icons.open_in_new,
                          color: MolaRenk.metinIkincil,
                        ),
                        onTap: () {
                          Navigator.of(ctx).pop();
                          kadesAc();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              MenuBolumu(
                anahtar: 'kesif',
                baslik: ceviri.kesif,
                children: [
                  if (sehirAc != null && sehirAdi != null)
                    ListTile(
                      key: const ValueKey('menu-sehir'),
                      leading: KabarikIkon(
                        ikon: Icons.location_city,
                        renk: MolaRenk.altin,
                        boyut: 36,
                      ),
                      title: Text(sehirAdi),
                      subtitle: Text(ceviri.kesfinVeMolaNinRotalari),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        sehirAc();
                      },
                    ),
                  if (paylasimlarAc != null)
                    ListTile(
                      key: const ValueKey('menu-paylasimlar'),
                      leading: KabarikIkon(
                        ikon: Icons.public,
                        renk: MolaRenk.altin,
                        boyut: 36,
                      ),
                      title: Text(ceviri.sehrinNabzi),
                      subtitle: Text(
                        ceviri.anlikNotlarRotalarYuruyuslerAnlatimlarSarki,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        paylasimlarAc();
                      },
                    ),
                  if (havaAc != null)
                    ListTile(
                      key: const ValueKey('menu-hava'),
                      leading: KabarikIkon(
                        ikon: Icons.wb_sunny_outlined,
                        renk: MolaRenk.altinParlak,
                        boyut: 36,
                      ),
                      title: Text(dil('Bugünün havası', "Today's weather")),
                      subtitle: Text(ceviri.cikmadanOnceBilmenGerekenler),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        havaAc();
                      },
                    ),
                  if (kacDakikamAc != null)
                    ListTile(
                      key: const ValueKey('menu-kac-dakikam'),
                      leading: KabarikIkon(
                        ikon: Icons.timer_outlined,
                        renk: MolaRenk.zumrut,
                        boyut: 36,
                      ),
                      title: Text(ceviri.kacDakikamVar),
                      subtitle: Text(ceviri.sureyeSiganYerleriSiraylaRotamA),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        kacDakikamAc();
                      },
                    ),
                  if (gosterKartiAc != null)
                    ListTile(
                      key: const ValueKey('menu-goster'),
                      leading: KabarikIkon(
                        ikon: Icons.record_voice_over_outlined,
                        renk: MolaRenk.erguvan,
                        boyut: 36,
                      ),
                      title: Text(ceviri.gosterKarti),
                      subtitle: Text(
                        ceviri.esnafaYaDaGorevliyeGostereceginHazir,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        gosterKartiAc();
                      },
                    ),
                ],
              ),
              // Topluluk: herkesin birlikte büyüttüğü bölüm (Gemini'nin
              // önerisi, Müslüm 28 Aralık 2026).
              MenuBolumu(
                anahtar: 'topluluk',
                baslik: ceviri.topluluk,
                children: [
                  if (uygulamaSunucusu case final sunucu?)
                    ListTile(
                      key: const ValueKey('menu-oylama'),
                      leading: KabarikIkon(
                        ikon: Icons.how_to_vote_outlined,
                        renk: MolaRenk.gok,
                        boyut: 36,
                      ),
                      title: Text(ceviri.yerOnerileriniOyla),
                      subtitle: Text(
                        ceviri.eksikYerBildirimlerindeOnerilenYerler,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        final k = bakilanNokta();
                        if (k == null) return;
                        isaretle();
                        molaSayfasiAc(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                OneriOylamaEkrani(sunucu: sunucu, konum: k),
                          ),
                        );
                      },
                    ),
                  if (uygulamaSunucusu case final sunucu?)
                    ListTile(
                      key: const ValueKey('menu-oneri-kutusu'),
                      leading: KabarikIkon(
                        ikon: Icons.lightbulb_outline,
                        renk: MolaRenk.altinParlak,
                        boyut: 36,
                      ),
                      title: Text(ceviri.oneriKutusu),
                      subtitle: Text(ceviri.molaIcinOnerOnerileriOyla),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        oneriKutusuAc(context, sunucu);
                      },
                    ),
                  ListTile(
                    key: const ValueKey('menu-eksik-yer'),
                    leading: KabarikIkon(
                      ikon: Icons.add_location_alt_outlined,
                      renk: MolaRenk.zumrut,
                      boyut: 36,
                    ),
                    title: Text(ceviri.eksikYerBildir),
                    subtitle: Text(ceviri.haritadaOlmasiGerekenBirYer),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      if (eksikYerSec != null) {
                        eksikYerSec();
                        return;
                      }
                      geriBildirimAc(
                        context,
                        testNotlari: testNotlari,
                        tur: GeriBildirimTuru.eksikYer,
                        konum: bakilanNokta(),
                      );
                    },
                  ),
                ],
              ),
              MenuBolumu(
                anahtar: 'benim',
                baslik: ceviri.benim,
                children: [
                  if (puanlarAc != null)
                    ListTile(
                      key: const ValueKey('puanlarim'),
                      leading: KabarikIkon(
                        ikon: Icons.stars_rounded,
                        renk: MolaRenk.altin,
                        boyut: 36,
                      ),
                      title: Text(ceviri.puanlarim),
                      subtitle: puan == null
                          ? null
                          : Text(
                              dil('$puan puan', sayili(puan, 'point')),
                              style: const TextStyle(
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        puanlarAc();
                      },
                    ),
                  if (rotalarimAc != null)
                    ListTile(
                      key: const ValueKey('menu-rotalarim'),
                      leading: KabarikIkon(
                        ikon: Icons.route,
                        renk: MolaRenk.zumrut,
                        boyut: 36,
                      ),
                      title: Text(ceviri.rotalarim),
                      subtitle: Text(ceviri.suAnkiRotanVeKaydettiginRotalar),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        rotalarimAc();
                      },
                    ),
                  // Günün hatıra kartı her an açılır; yalnız akşam özetinden
                  // değil (Gemini raporu).
                  if (hatiraAc != null)
                    ListTile(
                      key: const ValueKey('menu-hatira'),
                      leading: KabarikIkon(
                        ikon: Icons.photo_album_outlined,
                        renk: MolaRenk.bakir,
                        boyut: 36,
                      ),
                      title: Text(ceviri.gununHatirasi2),
                      subtitle: Text(ceviri.bugunUgradiginYerlerinKarti),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        hatiraAc();
                      },
                    ),
                  // Alt bant görünmüyorken (yol tarifinde) Şehir defterim ve
                  // Kaydettiğin yerler menüden açılır.
                  if (defterAc != null)
                    ListTile(
                      key: const ValueKey('menu-defter'),
                      leading: KabarikIkon(
                        ikon: Icons.menu_book_outlined,
                        renk: MolaRenk.altin,
                        boyut: 36,
                      ),
                      title: Text(ceviri.sehirDefterim),
                      subtitle: Text(
                        ceviri.gezdiginYerlerSemtSemtBulundugunSehir,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        defterAc();
                      },
                    ),
                  if (listelerimAc != null)
                    ListTile(
                      key: const ValueKey('menu-listelerim'),
                      leading: KabarikIkon(
                        ikon: Icons.favorite_border,
                        renk: MolaRenk.nar,
                        boyut: 36,
                      ),
                      title: Text(ceviri.sevdiklerimVeGideceklerim),
                      subtitle: Text(ceviri.kaydettiginYerler),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        listelerimAc();
                      },
                    ),
                  if (gizlenenlerAc != null && gizliSayisi > 0)
                    ListTile(
                      key: const ValueKey('gizlenenler'),
                      leading: Badge.count(
                        count: gizliSayisi,
                        backgroundColor: MolaRenk.nar,
                        textColor: MolaRenk.yuzey,
                        child: const Icon(Icons.visibility_off_outlined),
                      ),
                      title: Text(ceviri.gitmekIstemediklerim),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        gizlenenlerAc();
                      },
                    ),
                  if (hassasiyetAc != null)
                    ListTile(
                      key: const ValueKey('menu-hassasiyet'),
                      leading: KabarikIkon(
                        ikon: Icons.no_food_outlined,
                        renk: MolaRenk.bakir,
                        boyut: 36,
                      ),
                      title: Text(ceviri.hassasiyetlerim),
                      subtitle: Text(
                        ceviri.alerjenleriniSecOnerilerdeDikkateAlalim,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        hassasiyetAc();
                      },
                    ),
                ],
              ),
              MenuBolumu(
                anahtar: 'ayarlar',
                baslik: ceviri.ayarlar,
                children: [
                  // Gündüz, gece ya da güneşe göre (Müslüm, 28 Aralık 2026).
                  ValueListenableBuilder<Gorunum>(
                    valueListenable: gorunumAyari,
                    builder: (_, secili, _) => ListTile(
                      key: const ValueKey('menu-gorunum'),
                      leading: KabarikIkon(
                        ikon: Icons.brightness_6_outlined,
                        renk: MolaRenk.altin,
                        boyut: 36,
                      ),
                      title: Text(ceviri.gorunum),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: SegmentedButton<Gorunum>(
                          key: const ValueKey('gorunum-secimi'),
                          showSelectedIcon: false,
                          style: const ButtonStyle(
                            padding: WidgetStatePropertyAll(
                              EdgeInsets.symmetric(horizontal: 6),
                            ),
                          ),
                          segments: [
                            ButtonSegment(
                              value: Gorunum.gunduz,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.gunduz,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                            ButtonSegment(
                              value: Gorunum.gece,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.gece,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                            ButtonSegment(
                              value: Gorunum.gunese,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.guneseGore,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                          ],
                          selected: {secili},
                          onSelectionChanged: (s) => gorunumAyari.sec(s.first),
                        ),
                      ),
                    ),
                  ),
                  // Hikâyelerin okunma hızı (Gemini raporu, 29 Aralık 2026).
                  ValueListenableBuilder<OkumaHizi>(
                    valueListenable: okumaHiziAyari,
                    builder: (_, secili, _) => ListTile(
                      key: const ValueKey('menu-okuma-hizi'),
                      leading: KabarikIkon(
                        ikon: Icons.record_voice_over_outlined,
                        renk: MolaRenk.yaprak,
                        boyut: 36,
                      ),
                      title: Text(ceviri.okumaHizi),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: SegmentedButton<OkumaHizi>(
                          key: const ValueKey('okuma-hizi-secimi'),
                          showSelectedIcon: false,
                          style: const ButtonStyle(
                            padding: WidgetStatePropertyAll(
                              EdgeInsets.symmetric(horizontal: 6),
                            ),
                          ),
                          segments: [
                            ButtonSegment(
                              value: OkumaHizi.yavas,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.yavas,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                            ButtonSegment(
                              value: OkumaHizi.normal,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.normal,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                            ButtonSegment(
                              value: OkumaHizi.hizli,
                              label: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  ceviri.hizli,
                                  maxLines: 1,
                                  softWrap: false,
                                ),
                              ),
                            ),
                          ],
                          selected: {secili},
                          onSelectionChanged: (s) =>
                              okumaHiziAyari.sec(s.first),
                        ),
                      ),
                    ),
                  ),
                  // Kasmanın nerede olduğu sayıyla görülsün (Müslüm, 1 Ocak 2027).
                  ListenableBuilder(
                    listenable: hizOlcer,
                    builder: (_, _) => SwitchListTile(
                      key: const ValueKey('menu-hiz-olc'),
                      secondary: KabarikIkon(
                        ikon: Icons.speed_outlined,
                        renk: MolaRenk.gok,
                        boyut: 36,
                      ),
                      value: hizOlcer.acik,
                      onChanged: (_) => hizOlcer.degistir(),
                      title: Text(ceviri.haritaninHiziniGoster),
                      subtitle: Text(ceviri.haritaninHiziniGosterAciklama),
                    ),
                  ),
                  ListTile(
                    key: const ValueKey('menu-dil'),
                    leading: KabarikIkon(
                      ikon: Icons.translate,
                      renk: MolaRenk.gok,
                      boyut: 36,
                    ),
                    title: Text(ceviri.dil),
                    subtitle: Text(switch (dilAyari.value) {
                      Dil.tr => 'Türkçe',
                      Dil.en => 'English',
                      Dil.ar => 'العربية',
                    }),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      isaretle();
                      _dilSec(context);
                    },
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: muzekartAyari,
                    builder: (_, kartVar, _) => SwitchListTile(
                      key: const ValueKey('menu-muzekart'),
                      secondary: KabarikIkon(
                        ikon: Icons.card_membership_outlined,
                        renk: MolaRenk.bakir,
                        boyut: 36,
                      ),
                      title: Text(ceviri.muzekartImVar),
                      subtitle: Text(
                        ceviri.gectigiYerlerdeUcretsizGirisiGosteririm,
                      ),
                      value: kartVar,
                      onChanged: (v) => muzekartAyari.sec(v),
                    ),
                  ),
                  // Şehrin nabzı küresinin görünümü ve boyu (Müslüm, 27 Aralık).
                  ListTile(
                    key: const ValueKey('menu-kure'),
                    leading: KabarikIkon(
                      ikon: Icons.blur_circular,
                      renk: MolaRenk.altin,
                      boyut: 36,
                    ),
                    title: Text(ceviri.sehrinNabziKuresi),
                    subtitle: Text(
                      '${kureAyari.gorunum.ad} · ${kureAyari.renk.ad} · '
                      '${kureAyari.buyuk ? ceviri.buyuk : ceviri.kucuk}',
                    ),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      isaretle();
                      _kureSec(context);
                    },
                  ),
                  // Web'de üç boyutlu harita yok; anahtar orada bir şey yapmaz.
                  if (!kIsWeb)
                    ValueListenableBuilder<bool>(
                      valueListenable: haritaGorunumuAyari,
                      builder: (_, mola, _) => SwitchListTile(
                        key: const ValueKey('menu-harita-gorunumu'),
                        secondary: KabarikIkon(
                          ikon: Icons.map_outlined,
                          renk: MolaRenk.gok,
                          boyut: 36,
                        ),
                        title: Text(ceviri.molaHaritaGorunumuDeneme),
                        subtitle: Text(
                          ceviri.openstreetmapIleCizilenKendiHaritamiz,
                        ),
                        value: mola,
                        onChanged: (v) => haritaGorunumuAyari.sec(v),
                      ),
                    ),
                  if (takipDegistir != null)
                    ListTile(
                      key: const ValueKey('menu-takip'),
                      leading: KabarikIkon(
                        ikon: takipDuraklatildi
                            ? Icons.location_on_outlined
                            : Icons.location_disabled_outlined,
                        renk: MolaRenk.zumrut,
                        boyut: 36,
                      ),
                      title: Text(
                        takipDuraklatildi
                            ? ceviri.konumTakibiniSurdur
                            : ceviri.konumTakibiniDuraklat,
                      ),
                      subtitle: Text(
                        takipDuraklatildi
                            ? ceviri.yakindakiYerleriYenidenHaberVeririm
                            : ceviri.pilKorunurBuSiradaYakindakiYerleri,
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        takipDegistir();
                      },
                    ),
                  ListTile(
                    key: const ValueKey('menu-gizlilik'),
                    leading: KabarikIkon(
                      ikon: Icons.lock_outline,
                      renk: MolaRenk.metinIkincil,
                      boyut: 36,
                    ),
                    title: Text(ceviri.gizlilik),
                    subtitle: Text(ceviri.konumunVeVerilerinNereyeGider),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      isaretle();
                      molaSayfasiAc(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => GizlilikEkrani(),
                        ),
                      );
                    },
                  ),
                  if (tanitimiAc != null)
                    ListTile(
                      key: const ValueKey('menu-tanitim'),
                      leading: KabarikIkon(
                        ikon: Icons.auto_stories_outlined,
                        renk: MolaRenk.erguvan,
                        boyut: 36,
                      ),
                      title: Text(ceviri.molaNedir),
                      subtitle: Text(ceviri.tanitimiYenidenGor),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        tanitimiAc();
                      },
                    ),
                  // Yayın sürümünde yalnız yöneticiye görünür; geliştirme/testte açık.
                  if (denemeNotlariGoster ?? (yonetici || !kReleaseMode))
                    ListTile(
                      key: const ValueKey('menu-test-notlari'),
                      leading: KabarikIkon(
                        ikon: Icons.fact_check_outlined,
                        renk: MolaRenk.zumrut,
                        boyut: 36,
                      ),
                      title: Text(ceviri.denemeNotlarim),
                      subtitle: Text(ceviri.bildirimlerinVeMolaOlcumu),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        molaSayfasiAc(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) => TestNotlariEkrani(
                              testNotlari: testNotlari,
                              paylas: paylas,
                            ),
                          ),
                        );
                      },
                    ),
                  if (yonetici && onayAc != null)
                    ListTile(
                      key: const ValueKey('menu-onay'),
                      leading: KabarikIkon(
                        ikon: Icons.fact_check_outlined,
                        renk: MolaRenk.zumrut,
                        boyut: 36,
                      ),
                      title: Text(ceviri.onayBekleyenler),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        isaretle();
                        onayAc();
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Menüdeki bölüm: Keşif, Benim, Ayarlar. Başlığa dokununca içerik aşağı
/// doğru kayarak açılır, yeniden dokununca kapanır. Açık bırakılan bölüm
/// menü yeniden açılınca da açık gelir.
class MenuBolumu extends StatefulWidget {
  const MenuBolumu({
    super.key,
    required this.anahtar,
    required this.baslik,
    required this.children,
  });

  final String anahtar;
  final String baslik;
  final List<Widget> children;

  /// Bu oturumda açık bırakılan bölümler.
  static final Set<String> acikBolumler = {};

  @override
  State<MenuBolumu> createState() => _MenuBolumuState();
}

class _MenuBolumuState extends State<MenuBolumu> {
  late bool _acik = MenuBolumu.acikBolumler.contains(widget.anahtar);

  void _degistir() {
    setState(() => _acik = !_acik);
    if (_acik) {
      MenuBolumu.acikBolumler.add(widget.anahtar);
    } else {
      MenuBolumu.acikBolumler.remove(widget.anahtar);
    }
  }

  @override
  Widget build(BuildContext context) {
    final azHareket = MediaQuery.disableAnimationsOf(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 2),
          child: Material(
            color: _acik
                ? MolaRenk.altin.withValues(alpha: 0.10)
                : Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.45)),
            ),
            child: InkWell(
              key: ValueKey('menu-bolum-${widget.anahtar}'),
              borderRadius: BorderRadius.circular(14),
              onTap: _degistir,
              child: Semantics(
                button: true,
                expanded: _acik,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          buyukHarf(widget.baslik),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                color: MolaRenk.altin,
                                letterSpacing: 1.2,
                              ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: _acik ? 0.5 : 0,
                        duration: azHareket
                            ? Duration.zero
                            : const Duration(milliseconds: 220),
                        child: Icon(Icons.expand_more, color: MolaRenk.altin),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        ClipRect(
          child: AnimatedSize(
            duration: azHareket
                ? Duration.zero
                : const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _acik
                ? Column(
                    key: ValueKey('menu-bolum-${widget.anahtar}-icerik'),
                    mainAxisSize: MainAxisSize.min,
                    children: widget.children,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ),
      ],
    );
  }
}

/// KADES (Emniyet Genel Müdürlüğü'nün Kadın Destek Uygulaması): Android'de
/// yüklüyse uygulamanın kendisi açılır, ihbar düğmesine orada basılır.
/// Yüklü değilse ya da iPhone'da mağaza sayfası açılır.
Future<void> kadesAc() async {
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    final acildi = await const MethodChannel('mola/uygulama')
        .invokeMethod<bool>('ac', {'paket': 'tr.gov.egm.kades'})
        .catchError((Object _) => false);
    if (acildi == true) return;
    final magaza = await launchUrl(
      Uri.parse('market://details?id=tr.gov.egm.kades'),
      mode: LaunchMode.externalApplication,
    ).catchError((Object _) => false);
    if (magaza) return;
    await launchUrl(
      Uri.parse(
        'https://play.google.com/store/apps/details?id=tr.gov.egm.kades',
      ),
      mode: LaunchMode.externalApplication,
    );
    return;
  }
  await launchUrl(
    Uri.parse('https://apps.apple.com/tr/app/kades/id1360309770'),
    mode: LaunchMode.externalApplication,
  );
}

class TestNotlariEkrani extends StatelessWidget {
  const TestNotlariEkrani({
    super.key,
    required this.testNotlari,
    required this.paylas,
  });

  final TestNotlari testNotlari;
  final Paylasici paylas;

  Future<void> _sifirla(BuildContext context) async {
    final evet = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: MolaRenk.yuzey,
        title: Text(ceviri.denemeNotlariSilinsinMi),
        content: Text(ceviri.butunBildirimlerinVeMolaOlcumuBu),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ceviri.vazgec),
          ),
          FilledButton(
            key: const ValueKey('test-sifirla-evet'),
            style: tehlikeDugmeStili(),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ceviri.sil2),
          ),
        ],
      ),
    );
    if (evet == true) testNotlari.sifirla();
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(
        title: Text(ceviri.denemeNotlarim),
        actions: [
          IconButton(
            key: const ValueKey('test-sifirla'),
            tooltip: ceviri.notlariSil,
            onPressed: () => _sifirla(context),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('test-gonder'),
        onPressed: () => paylas(testNotlari.disaAktar()),
        icon: const Icon(Icons.send),
        label: Text(ceviri.gonder),
      ),
      body: ListenableBuilder(
        listenable: testNotlari,
        builder: (context, _) {
          final kalkis = testNotlari.kalkisOrani;
          final oneri = testNotlari.oneriOrani;
          return ListView(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              96 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            children: [
              Text(
                ceviri.bildirimlerinIncelensinDiyeMolaEkibineDe,
                style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 18),
              Text(ceviri.masaKalkisOlcumu, style: yazi.titleMedium),
              const SizedBox(height: 8),
              _Satir(
                ceviri.saatlikOturusHaberi,
                '${testNotlari.sayi(OlayTuru.oturusHaberi)}',
              ),
              _Satir(
                ceviri.kalkipYuruyen,
                '${testNotlari.sayi(OlayTuru.masadanKalkti)}'
                '${kalkis == null ? '' : '  (%$kalkis)'}',
              ),
              _Satir(
                ceviri.gosterilenOneri,
                '${testNotlari.sayi(OlayTuru.oneriGosterildi)}',
              ),
              _Satir(
                ceviri.oneriyeGidilen,
                '${testNotlari.oneriyeGidilen}'
                '${oneri == null ? '' : '  (%$oneri)'}',
              ),
              const SizedBox(height: 12),
              ListenableBuilder(
                listenable: hizOlcer,
                builder: (context, _) => SwitchListTile(
                  key: const ValueKey('hiz-olc'),
                  contentPadding: EdgeInsets.zero,
                  value: hizOlcer.acik,
                  onChanged: (_) => hizOlcer.degistir(),
                  title: Text(ceviri.haritaninHiziniGoster),
                  subtitle: Text(ceviri.haritaninHiziniGosterAciklama),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                ceviri.bildirimlerin0(testNotlari.bildirimler.length),
                style: yazi.titleMedium,
              ),
              const SizedBox(height: 4),
              if (testNotlari.bildirimler.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    ceviri.henuzYokBirYerinSayfasindakiBu,
                    style: yazi.bodyMedium?.copyWith(
                      color: MolaRenk.metinIkincil,
                    ),
                  ),
                ),
              for (final b in testNotlari.bildirimler)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${b.tur.etiket}: ${b.mekanAdi ?? 'konum'}'),
                  subtitle: b.not.isEmpty ? null : Text(b.not),
                  trailing: IconButton(
                    tooltip: ceviri.buNotuSil,
                    onPressed: () => testNotlari.bildirimSil(b),
                    icon: Icon(Icons.close, size: 18),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _Satir extends StatelessWidget {
  const _Satir(this.ad, this.deger);
  final String ad;
  final String deger;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(ad)),
        Text(
          deger,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: MolaRenk.altin,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    ),
  );
}

/// "Verilerimi sil": onay sorar, sunucudaki kaydı ve fotoğrafları siler,
/// telefondaki puanları sıfırlar.
Future<bool> verilerimiSilAc(BuildContext context, Sunucu sunucu) async {
  final evet = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: MolaRenk.yuzey,
      title: Text(ceviri.verilerinSilinsinMi),
      content: Text(
        ceviri.sunucudakiPuanlarinUgradiginYerlerDegerlendirmelerinOylarin,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(ceviri.vazgec),
        ),
        FilledButton(
          key: const ValueKey('verilerimi-sil-onay'),
          style: tehlikeDugmeStili(),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(ceviri.sil2),
        ),
      ],
    ),
  );
  if (evet != true) return false;
  var tamam = false;
  try {
    await sunucu.verilerimiSil();
    await telefondakiKaydiSifirla?.call();
    tamam = true;
  } catch (_) {
    tamam = false;
  }
  if (context.mounted) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        key: ValueKey(tamam ? 'verilerimi-sil-tamam' : 'verilerimi-sil-hata'),
        content: Text(
          tamam
              ? ceviri.kaydinSilindiYenidenKullanirsanYeniBir
              : ceviri.silinemediInternetiniKontrolEdipYenidenDener,
        ),
      ),
    );
  }
  return tamam;
}

class GizlilikEkrani extends StatelessWidget {
  const GizlilikEkrani({super.key});

  static List<(IconData, String, String)> get maddeler => [
    (
      Icons.smartphone,
      ceviri.konumunTelefondaIslenir,
      dil(
        'Nerede olduğun, çitin, yakındaki yerler ve bildirimler telefonda '
            "hesaplanır. Konumunun koordinatları MOLA'nın sunucusuna yalnız "
            'sen bir yerel anlatım yeri önerdiğinde, o yerin konumu olarak gider.',
        'Where you are, your fence, nearby places and notifications are worked out on the phone. Your location coordinates go to the MOLA server only when you suggest a local narrative place, as that place\'s location.',
      ),
    ),
    (
      Icons.map_outlined,
      ceviri.haritaGoruntusuInternettenGelir,
      ceviri.haritaParcalariHaritaServisindenIndirilirBu,
    ),
    (
      Icons.search,
      ceviri.aramaVeYolTarifi,
      ceviri.birAdresAradigindaYazdiginKelimelerHarita,
    ),
    (
      Icons.wb_sunny_outlined,
      ceviri.havaDurumu,
      ceviri.havaIcinYaklasikKonumunBirKilometre,
    ),
    (
      Icons.favorite_border,
      ceviri.listelerin,
      ceviri.sevdiklerinGideceklerinSectiginAlerjenlerGirdiginKilo,
    ),
    (
      Icons.cloud_outlined,
      ceviri.puanlarinSunucudaSaklanir,
      ceviri.puanlarinKaybolmasinDiyeMolaSanaAdsiz,
    ),
    (
      Icons.people_alt_outlined,
      ceviri.bugunBuradaydilar,
      ceviri.birYerdeBirkacDakikaDuruncaSunucuya,
    ),
    (
      Icons.ios_share,
      ceviri.paylastiklarin,
      ceviri.paylastiginRotaYerelAnlatimYeriFotograf,
    ),
    (
      Icons.rate_review_outlined,
      ceviri.degerlendirmelerin,
      ceviri.birYeriDegerlendirirsenSectiginBasliklarAdsiz,
    ),
    (
      Icons.delete_outline,
      ceviri.uygulamayiSilersen,
      uygulamaSunucusu == null
          ? ceviri.buSurumSunucuyaBagliDegil
          : ceviri.uygulamayiSilmekSunucudakiKaydiSilmezSunucudaki,
    ),
    (
      Icons.fact_check_outlined,
      ceviri.denemeNotlarin,
      ceviri.eksikYerOnerilerinVeYerlerHakkindaki,
    ),
    (
      Icons.photo_camera_outlined,
      ceviri.bildirimdekiFotograflar,
      ceviri.bildirimeEklediginFotograflarTelefondaKucultulurKonum,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(title: Text(ceviri.gizlilik)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          32 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        children: [
          for (final (ikon, baslik, metin) in maddeler)
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(ikon, color: MolaRenk.zumrut),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(baslik, style: yazi.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          metin,
                          style: yazi.bodyMedium?.copyWith(
                            color: MolaRenk.metinIkincil,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          if (uygulamaSunucusu?.oturum?.kullaniciId case final id?)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SelectableText(
                ceviri.adsizHesapNumaran0(id),
                key: const ValueKey('gizlilik-hesap-no'),
                style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
              ),
            ),
          OutlinedButton.icon(
            key: const ValueKey('gizlilik-kvkk'),
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute<void>(builder: (_) => const KvkkEkrani())),
            icon: const Icon(Icons.gavel_outlined),
            label: Text(ceviri.kvkkAydinlatmaMetni),
          ),
          if (uygulamaSunucusu case final sunucu?) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const ValueKey('gizlilik-verilerimi-sil'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              // Silindikten sonra eski hesap numarası ekranda kalmasın.
              onPressed: () async {
                if (await verilerimiSilAc(context, sunucu) && context.mounted) {
                  await Navigator.of(context).maybePop();
                }
              },
              icon: const Icon(Icons.delete_forever_outlined),
              label: Text(ceviri.verilerimiSil),
            ),
            const SizedBox(height: 24),
            _YonetimDugmeleri(sunucu: sunucu),
          ],
        ],
      ),
    );
  }
}

/// Gizlilik ekranının sonunda: yönetici kodu girişi ve (yöneticiyse) onay
/// ekranı. Kod girilmemiş telefonda yalnız soluk bir "Yönetici kodu" yazısı.
class _YonetimDugmeleri extends StatefulWidget {
  const _YonetimDugmeleri({required this.sunucu});

  final Sunucu sunucu;

  @override
  State<_YonetimDugmeleri> createState() => _YonetimDugmeleriState();
}

class _YonetimDugmeleriState extends State<_YonetimDugmeleri> {
  late Future<bool> _yonetici = widget.sunucu.yoneticiMi().catchError(
    (Object _) => false,
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _yonetici,
      builder: (context, s) {
        if (s.data == true) {
          return FilledButton.tonalIcon(
            key: const ValueKey('gizlilik-onay-ekrani'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => OnayEkrani(sunucu: widget.sunucu),
              ),
            ),
            icon: const Icon(Icons.fact_check_outlined),
            label: Text(ceviri.onayBekleyenler),
          );
        }
        return TextButton(
          key: const ValueKey('gizlilik-yonetici-kodu'),
          onPressed: () async {
            if (await yoneticiKoduAc(context, widget.sunucu)) {
              setState(() => _yonetici = Future.value(true));
            }
          },
          child: Text(
            ceviri.yoneticiKodu,
            style: TextStyle(color: MolaRenk.metinIkincil),
          ),
        );
      },
    );
  }
}
