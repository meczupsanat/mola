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
import 'kvkk.dart';
import '../dil.dart';
import 'panel.dart';
import 'sehrin_nabzi_kuresi.dart';
import 'oneri_kutusu.dart';
import 'oneri_oylama.dart';
import 'onay_ekrani.dart';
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
  ('tarihi', dil('Tarihi yer', 'Historic site')),
  ('muze', dil('Müze', 'Museum')),
  ('mola', dil('Yeme içme', 'Food and drink')),
  ('baska', dil('Başka', 'Other')),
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
  final fotolar = FotoSecimi();
  final sonuc = await showDialog<(String, String)>(
    context: context,
    builder: (_) => DenetimliPencere(
      ilkler: const ['', '', ''],
      kur: (ctx, d) {
        final adAlani = d[0];
        final notAlani = d[1];
        final turAlani = d[2];
        return AlertDialog(
          backgroundColor: MolaRenk.yuzey,
          title: Text(
            eksik
                ? dil('Eksik bir yer bildir', 'Report a missing place')
                : tur.etiket,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eksik
                      ? dil(
                          'Seçtiğin noktadaki yerin adını yaz ve ne tür bir '
                              'yer olduğunu seç.',
                          'Write the name of the place at the spot you picked and choose what kind of place it is.',
                        )
                      : dil(
                          '${mekan?.ad ?? 'Bu yer'} hakkında ne gördün? '
                              'Yazmak zorunda değilsin.',
                          'What did you notice about ${mekan?.ad ?? 'this place'}? Writing is optional.',
                        ),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 12),
                if (eksik) ...[
                  TextField(
                    key: const ValueKey('eksik-yer-adi'),
                    controller: adAlani,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: dil('Yerin adı', 'Name of the place'),
                    ),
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
                TextField(
                  key: const ValueKey('geri-bildirim-notu'),
                  controller: notAlani,
                  minLines: 2,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: dil(
                      'Notun (isteğe bağlı)',
                      'Your note (optional)',
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                BildirimFotograflari(
                  secim: fotolar,
                  secici: fotoSecici ?? cihazdanFotoSec,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(dil('Vazgeç', 'Cancel')),
            ),
            FilledButton(
              key: const ValueKey('geri-bildirim-kaydet'),
              onPressed: () {
                if (eksik && adAlani.text.trim().isEmpty) return;
                if (fotolar.hazirlaniyor) return;
                if (tur == GeriBildirimTuru.fotograf &&
                    fotolar.fotolar.isEmpty) {
                  ScaffoldMessenger.maybeOf(ctx)?.showSnackBar(
                    SnackBar(
                      content: Text(
                        dil(
                          'Önce en az bir fotoğraf ekle.',
                          'Add at least one photo first.',
                        ),
                      ),
                    ),
                  );
                  return;
                }
                if (!fotolar.gonderilebilir) {
                  ScaffoldMessenger.maybeOf(ctx)?.showSnackBar(
                    SnackBar(
                      content: Text(
                        dil(
                          'Fotoğrafları göndermek için kutuyu işaretle '
                              'ya da fotoğrafları çıkar.',
                          'Tick the box to send the photos, or remove them.',
                        ),
                      ),
                    ),
                  );
                  return;
                }
                final turu = turAlani.text;
                final not = notAlani.text.trim();
                Navigator.of(ctx).pop((
                  adAlani.text.trim(),
                  eksik && turu.isNotEmpty
                      ? (not.isEmpty ? '[$turu]' : '[$turu] $not')
                      : notAlani.text,
                ));
              },
              child: Text(dil('Kaydet', 'Save')),
            ),
          ],
        );
      },
    ),
  );
  if (sonuc == null) return false;
  final (ad, not) = sonuc;
  testNotlari.bildir(
    tur,
    mekanId: mekan?.id,
    mekanAdi: eksik ? ad : mekan?.ad,
    enlem: konum?.latitude ?? mekan?.konum.latitude,
    boylam: konum?.longitude ?? mekan?.konum.longitude,
    not: not,
    fotograflar: List.of(fotolar.fotolar),
    fotoIzni: fotolar.izin,
  );
  if (context.mounted) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        key: ValueKey('geri-bildirim-tamam'),
        content: Text(
          dil(
            'Teşekkürler, notun MOLA ekibine iletildi.',
            'Thanks, your note was sent to the MOLA team.',
          ),
        ),
      ),
    );
  }
  return true;
}

/// Yerin sayfasının sonundaki "Bu yer hakkında" bölümü.
class GeriBildirimBolumu extends StatelessWidget {
  const GeriBildirimBolumu({
    super.key,
    required this.mekan,
    required this.testNotlari,
  });

  final Mekan mekan;
  final TestNotlari testNotlari;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          dil('Bu yer hakkında', 'About this place'),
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
              label: Text(dil('Kültürel değil', 'Not cultural')),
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
              label: Text(dil('Bilgi yanlış', 'Wrong info')),
            ),
            TextButton.icon(
              key: const ValueKey('bildir-fotograf'),
              onPressed: () => geriBildirimAc(
                context,
                testNotlari: testNotlari,
                tur: GeriBildirimTuru.fotograf,
                mekan: mekan,
              ),
              icon: const Icon(Icons.add_a_photo_outlined, size: 18),
              label: Text(dil('Fotoğraf paylaş', 'Share a photo')),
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
              dil('Şehrin nabzı küresi', 'City pulse orb'),
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Center(child: SehrinNabziKuresi(canli: false, onTap: () {})),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final g in KureGorunumu.values)
                  ChoiceChip(
                    key: ValueKey('kure-${g.name}'),
                    // Fener'in altında "Selçuklu yıldızı" yazar (Müslüm).
                    label: g.aciklama == null
                        ? Text(g.ad)
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(g.ad),
                              Text(
                                g.aciklama!,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: MolaRenk.metinIkincil,
                                ),
                              ),
                            ],
                          ),
                    selected: ayar.$1 == g,
                    onSelected: (_) => kureAyari.sec(gorunum: g),
                  ),
              ],
            ),
            const SizedBox(height: 14),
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
                  label: Text(dil('Küçük', 'Small')),
                  selected: !ayar.$2,
                  onSelected: (_) => kureAyari.sec(buyuk: false),
                ),
                ChoiceChip(
                  key: const ValueKey('kure-buyuk'),
                  label: Text(dil('Büyük', 'Large')),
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
}) {
  void isaretle() {
    if (geriDon != null) MenuDonusu.isaretle(geriDon);
  }

  return molaPaneliAc<void>(
    context,
    backgroundColor: MolaRenk.yuzey,
    builder: (ctx) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              key: const ValueKey('menu-112'),
              leading: KabarikIkon(
                ikon: Icons.emergency_outlined,
                renk: MolaRenk.uyari,
                boyut: 36,
              ),
              title: Text(dil('Acil durum: 112', 'Emergency: 112')),
              subtitle: Text(
                dil(
                  'Arama ekranı 112 yazılı açılır, aramayı sen başlatırsın',
                  'Opens the dialler with 112; you start the call',
                ),
              ),
              onTap: () {
                Navigator.of(ctx).pop();
                launchUrl(Uri(scheme: 'tel', path: '112'));
              },
            ),
            ListTile(
              key: const ValueKey('menu-kades'),
              leading: KabarikIkon(
                ikon: Icons.shield_outlined,
                renk: MolaRenk.uyari,
                boyut: 36,
              ),
              // Yalnız "KADES"; tam adı ekran okuyucuda ve uzun basınca
              // (Müslüm: "ismin tam açılımını yazma çok yer tutmuş").
              title: Tooltip(
                message: dil(
                  'KADES: Kadın Destek Uygulaması. Yüklüyse uygulama açılır, '
                      'değilse indirme sayfası.',
                  'KADES: women\'s support app. Opens the app if installed, '
                      'otherwise its store page.',
                ),
                child: Semantics(
                  label: dil(
                    'KADES, Kadın Destek Uygulaması',
                    'KADES, women\'s support app',
                  ),
                  excludeSemantics: true,
                  child: const Text('KADES'),
                ),
              ),
              trailing: Icon(Icons.open_in_new, color: MolaRenk.metinIkincil),
              onTap: () {
                Navigator.of(ctx).pop();
                kadesAc();
              },
            ),
            MenuBolumu(
              anahtar: 'kesif',
              baslik: dil('Keşif', 'Explore'),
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
                    subtitle: Text(
                      dil(
                        'Keşfin ve MOLA\'nın rotaları',
                        'Your exploring and MOLA routes',
                      ),
                    ),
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
                    title: Text(dil('Şehrin nabzı', 'City pulse')),
                    subtitle: Text(
                      dil(
                        'Anlık notlar, rotalar, yürüyüşler, anlatımlar, şarkı',
                        'Live notes, routes, walks, local stories, song',
                      ),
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
                    subtitle: Text(
                      dil(
                        'Çıkmadan önce bilmen gerekenler',
                        'What to know before you head out',
                      ),
                    ),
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
                    title: Text(
                      dil('Kaç dakikam var?', 'How much time do I have?'),
                    ),
                    subtitle: Text(
                      dil(
                        'Süreye sığan yerleri sırayla Rotam\'a koyarım',
                        'I put the places that fit in My route, in order',
                      ),
                    ),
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
                    title: Text(dil('Göster kartı', 'Show card')),
                    subtitle: Text(
                      dil(
                        'Esnafa ya da görevliye göstereceğin hazır cümleler',
                        'Ready sentences to show to staff or passers-by',
                      ),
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
              baslik: dil('Topluluk', 'Community'),
              children: [
                if (uygulamaSunucusu case final sunucu?)
                  ListTile(
                    key: const ValueKey('menu-oylama'),
                    leading: KabarikIkon(
                      ikon: Icons.how_to_vote_outlined,
                      renk: MolaRenk.gok,
                      boyut: 36,
                    ),
                    title: Text(
                      dil('Yer önerilerini oyla', 'Vote on suggestions'),
                    ),
                    subtitle: Text(
                      dil(
                        'Eksik yer bildirimlerinde önerilen yerler',
                        'Places suggested in missing-place reports',
                      ),
                    ),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      final k = bakilanNokta();
                      if (k == null) return;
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
                    title: Text(dil('Öneri kutusu', 'Suggestion box')),
                    subtitle: Text(
                      dil(
                        'MOLA için öner, önerileri oyla',
                        'Suggest for MOLA, vote on suggestions',
                      ),
                    ),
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
                  title: Text(
                    dil('Eksik yer bildir', 'Report a missing place'),
                  ),
                  subtitle: Text(
                    dil(
                      'Haritada olması gereken bir yer',
                      'A place that should be on the map',
                    ),
                  ),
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
              baslik: dil('Benim', 'Mine'),
              children: [
                if (puanlarAc != null)
                  ListTile(
                    key: const ValueKey('puanlarim'),
                    leading: KabarikIkon(
                      ikon: Icons.stars_rounded,
                      renk: MolaRenk.altin,
                      boyut: 36,
                    ),
                    title: Text(dil('Puanlarım', 'My points')),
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
                    title: Text(dil('Rotalarım', 'My routes')),
                    subtitle: Text(
                      dil(
                        'Şu anki rotan ve kaydettiğin rotalar',
                        'Your current route and the routes you saved',
                      ),
                    ),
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
                    title: Text(dil('Günün hatırası', 'Today\'s keepsake')),
                    subtitle: Text(
                      dil(
                        'Bugün uğradığın yerlerin kartı',
                        'A card of the places you visited today',
                      ),
                    ),
                    onTap: () {
                      Navigator.of(ctx).pop();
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
                    title: Text(dil('Şehir defterim', 'My city notebook')),
                    subtitle: Text(
                      dil(
                        'Gezdiğin yerler semt semt; bulunduğun şehir önce',
                        'Places you visited, by neighbourhood; this city first',
                      ),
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
                    title: Text(
                      dil(
                        'Sevdiklerim ve Gideceklerim',
                        'Favourites and places to go',
                      ),
                    ),
                    subtitle: Text(
                      dil('Kaydettiğin yerler', 'Places you saved'),
                    ),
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
                    title: Text(
                      dil(
                        'Gitmek istemediklerim',
                        'Places I don\'t want to go',
                      ),
                    ),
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
                    title: Text(dil('Hassasiyetlerim', 'My sensitivities')),
                    subtitle: Text(
                      dil(
                        'Alerjenlerini seç, önerilerde dikkate alalım',
                        'Pick your allergens so suggestions consider them',
                      ),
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
              baslik: dil('Ayarlar', 'Settings'),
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
                    title: Text(dil('Görünüm', 'Appearance')),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: SegmentedButton<Gorunum>(
                        key: const ValueKey('gorunum-secimi'),
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                            value: Gorunum.gunduz,
                            label: Text(dil('Gündüz', 'Day')),
                          ),
                          ButtonSegment(
                            value: Gorunum.gece,
                            label: Text(dil('Gece', 'Night')),
                          ),
                          ButtonSegment(
                            value: Gorunum.gunese,
                            label: Text(dil('Güneşe göre', 'By the sun')),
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
                    title: Text(dil('Okuma hızı', 'Reading speed')),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: SegmentedButton<OkumaHizi>(
                        key: const ValueKey('okuma-hizi-secimi'),
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(
                            value: OkumaHizi.yavas,
                            label: Text(dil('Yavaş', 'Slow')),
                          ),
                          ButtonSegment(
                            value: OkumaHizi.normal,
                            label: Text(dil('Normal', 'Normal')),
                          ),
                          ButtonSegment(
                            value: OkumaHizi.hizli,
                            label: Text(dil('Hızlı', 'Fast')),
                          ),
                        ],
                        selected: {secili},
                        onSelectionChanged: (s) => okumaHiziAyari.sec(s.first),
                      ),
                    ),
                  ),
                ),
                ListTile(
                  key: const ValueKey('menu-dil'),
                  leading: KabarikIkon(
                    ikon: Icons.translate,
                    renk: MolaRenk.gok,
                    boyut: 36,
                  ),
                  title: Text(dil('Dil', 'Language')),
                  subtitle: Text(switch (dilAyari.value) {
                    Dil.tr => 'Türkçe',
                    Dil.en => 'English',
                    Dil.ar => 'العربية',
                  }),
                  onTap: () {
                    Navigator.of(ctx).pop();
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
                    title: Text(dil('Müzekart\'ım var', 'I have a Müzekart')),
                    subtitle: Text(
                      dil(
                        'Geçtiği yerlerde ücretsiz girişi gösteririm',
                        'I show free entry where it is accepted',
                      ),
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
                  title: Text(dil('Şehrin nabzı küresi', 'City pulse orb')),
                  subtitle: Text(
                    '${kureAyari.gorunum.ad} · ${kureAyari.renk.ad} · '
                    '${kureAyari.buyuk ? dil('Büyük', 'Large') : dil('Küçük', 'Small')}',
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _kureSec(context);
                  },
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: haritaGorunumuAyari,
                  builder: (_, mola, _) => SwitchListTile(
                    key: const ValueKey('menu-harita-gorunumu'),
                    secondary: KabarikIkon(
                      ikon: Icons.map_outlined,
                      renk: MolaRenk.gok,
                      boyut: 36,
                    ),
                    title: Text(
                      dil(
                        'MOLA harita görünümü (deneme)',
                        'MOLA map style (trial)',
                      ),
                    ),
                    subtitle: Text(
                      dil(
                        'OpenStreetMap ile çizilen kendi haritamız',
                        'Our own map, drawn with OpenStreetMap',
                      ),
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
                          ? dil(
                              'Konum takibini sürdür',
                              'Resume location tracking',
                            )
                          : dil(
                              'Konum takibini duraklat',
                              'Pause location tracking',
                            ),
                    ),
                    subtitle: Text(
                      takipDuraklatildi
                          ? dil(
                              'Yakındaki yerleri yeniden haber veririm',
                              'I will tell you about nearby places again',
                            )
                          : dil(
                              'Pil korunur, bu sırada yakındaki yerleri haber veremem',
                              'Saves battery; no nearby alerts meanwhile',
                            ),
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
                  title: Text(dil('Gizlilik', 'Privacy')),
                  subtitle: Text(
                    dil(
                      'Konumun ve verilerin nereye gider',
                      'Where your location and data go',
                    ),
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    isaretle();
                    molaSayfasiAc(
                      context,
                      MaterialPageRoute<void>(builder: (_) => GizlilikEkrani()),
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
                    title: Text(dil('MOLA nedir?', 'What is MOLA?')),
                    subtitle: Text(
                      dil('Tanıtımı yeniden gör', 'See the intro again'),
                    ),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      tanitimiAc();
                    },
                  ),
                // Deneme döneminde herkese açık; yayında yalnız yöneticiye.
                ListTile(
                  key: const ValueKey('menu-test-notlari'),
                  leading: KabarikIkon(
                    ikon: Icons.fact_check_outlined,
                    renk: MolaRenk.zumrut,
                    boyut: 36,
                  ),
                  title: Text(dil('Deneme notlarım', 'My test notes')),
                  subtitle: Text(
                    dil(
                      'Bildirimlerin ve mola ölçümü',
                      'Your reports and the break measurement',
                    ),
                  ),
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
                    title: Text(dil('Onay bekleyenler', 'Awaiting approval')),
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
        title: Text(dil('Deneme notları silinsin mi?', 'Delete test notes?')),
        content: Text(
          dil(
            'Bütün bildirimlerin ve mola ölçümü bu telefondan silinir. '
                'Geri alınamaz.',
            'All your reports and the break measurement will be deleted from this phone. This cannot be undone.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(dil('Vazgeç', 'Cancel')),
          ),
          FilledButton(
            key: const ValueKey('test-sifirla-evet'),
            style: tehlikeDugmeStili(),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(dil('Sil', 'Delete')),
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
        title: Text(dil('Deneme notlarım', 'My test notes')),
        actions: [
          IconButton(
            key: const ValueKey('test-sifirla'),
            tooltip: dil('Notları sil', 'Delete notes'),
            onPressed: () => _sifirla(context),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('test-gonder'),
        onPressed: () => paylas(testNotlari.disaAktar()),
        icon: const Icon(Icons.send),
        label: Text(dil('Gönder', 'Send')),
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
                dil(
                  'Bildirimlerin incelensin diye MOLA ekibine de gider. Mola '
                      'ölçümü yalnız bu telefonda durur; "Gönder"e dokununca '
                      'paylaşacağın yeri sen seçersin.',
                  'Your reports also go to the MOLA team for review. The break measurement stays only on this phone; when you tap "Send", you choose where to share it.',
                ),
                style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 18),
              Text(
                dil('Masa kalkış ölçümü', 'Leaving the table'),
                style: yazi.titleMedium,
              ),
              const SizedBox(height: 8),
              _Satir(
                dil('Saatlik oturuş haberi', 'Hourly sitting notices'),
                '${testNotlari.sayi(OlayTuru.oturusHaberi)}',
              ),
              _Satir(
                dil('Kalkıp yürüyen', 'Got up and walked'),
                '${testNotlari.sayi(OlayTuru.masadanKalkti)}'
                '${kalkis == null ? '' : '  (%$kalkis)'}',
              ),
              _Satir(
                dil('Gösterilen öneri', 'Suggestions shown'),
                '${testNotlari.sayi(OlayTuru.oneriGosterildi)}',
              ),
              _Satir(
                dil('Öneriye gidilen', 'Suggestions followed'),
                '${testNotlari.oneriyeGidilen}'
                '${oneri == null ? '' : '  (%$oneri)'}',
              ),
              const SizedBox(height: 22),
              Text(
                dil(
                  'Bildirimlerin (${testNotlari.bildirimler.length})',
                  'Your reports (${testNotlari.bildirimler.length})',
                ),
                style: yazi.titleMedium,
              ),
              const SizedBox(height: 4),
              if (testNotlari.bildirimler.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    dil(
                      'Henüz yok. Bir yerin sayfasındaki "Bu yer hakkında" '
                          'bölümünden ya da menüden "Eksik yer bildir" ile '
                          'ekleyebilirsin.',
                      'None yet. You can add one from "About this place" on a place page, or with "Report a missing place" in the menu.',
                    ),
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
                    tooltip: dil('Bu notu sil', 'Delete this note'),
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
      title: Text(dil('Verilerin silinsin mi?', 'Delete your data?')),
      content: Text(
        dil(
          'Sunucudaki puanların, uğradığın yerler, değerlendirmelerin, '
              'oyların, bildirimlerin ve bildirim fotoğrafların silinir; '
              'adsız hesabın kapanır. Telefondaki puanların ve mola cevapların da sıfırlanır. '
              'Bu geri alınamaz.\n\nSevdiklerin, listelerin, Hassasiyetlerim '
              'seçimlerin ve kilon yalnız bu telefonda durur; onlar kalır.',
          'Your points on the server, the places you stopped at, your '
              'ratings, votes, reports and report photos are deleted, and '
              'your anonymous account is closed. Your points and break answers on the phone are '
              'reset too. This cannot be undone.\n\nYour favourites, lists, '
              'Sensitivities choices and weight stay only on this phone; they '
              'are kept.',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(dil('Vazgeç', 'Cancel')),
        ),
        FilledButton(
          key: const ValueKey('verilerimi-sil-onay'),
          style: tehlikeDugmeStili(),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(dil('Sil', 'Delete')),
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
              ? dil(
                  'Kaydın silindi. Yeniden kullanırsan yeni bir adsız hesap açılır.',
                  'Your record was deleted. If you use MOLA again, a new anonymous account is opened.',
                )
              : dil(
                  'Silinemedi; internetini kontrol edip yeniden dener misin?',
                  'It could not be deleted; could you check your internet and try again?',
                ),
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
      dil(
        'Konumun telefonda işlenir',
        'Your location is worked out on the phone',
      ),
      dil(
        'Nerede olduğun, çitin, yakındaki yerler ve bildirimler telefonda '
            "hesaplanır. Konumunun koordinatları MOLA'nın sunucusuna yalnız "
            'sen bir yerel anlatım yeri önerdiğinde, o yerin konumu olarak gider.',
        'Where you are, your fence, nearby places and notifications are worked out on the phone. Your location coordinates go to the MOLA server only when you suggest a local narrative place, as that place\'s location.',
      ),
    ),
    (
      Icons.map_outlined,
      dil(
        'Harita görüntüsü internetten gelir',
        'Map images come from the internet',
      ),
      dil(
        'Harita parçaları harita servisinden indirilir. Bu yüzden servis, '
            'ekranda baktığın bölgeyi görebilir; kim olduğunu bilmez.',
        'Map tiles are downloaded from the map service. So the service can see the area you are looking at; it does not know who you are.',
      ),
    ),
    (
      Icons.search,
      dil('Arama ve yol tarifi', 'Search and directions'),
      dil(
        'Bir adres aradığında yazdığın kelimeler harita servisine (Mapbox) '
            'gider. Yürüyüş tarifinde rotanın iki ucu OpenRouteService\'e, '
            'yokuş bilgisi için rota üzerindeki noktalar Open-Meteo\'ya gider. '
            'Araba ve toplu taşımada rota telefonunun harita uygulamasında açılır.',
        'When you search for an address, the words you type go to the map service (Mapbox). For walking directions, the two ends of the route go to OpenRouteService, and points along the route go to Open-Meteo for slope information. For cars and public transport, the route opens in your phone\'s maps app.',
      ),
    ),
    (
      Icons.wb_sunny_outlined,
      dil('Hava durumu', 'Weather'),
      dil(
        'Hava için yaklaşık konumun (bir kilometre kadar yuvarlanmış) Open-Meteo '
            'hava servisine gider. Kim olduğun gitmez.',
        'For the weather, your approximate location (rounded to about a kilometre) goes to the Open-Meteo weather service. Who you are does not.',
      ),
    ),
    (
      Icons.favorite_border,
      dil('Listelerin', 'Your lists'),
      dil(
        'Sevdiklerin, gideceklerin, seçtiğin alerjenler, girdiğin kilo ve '
            '"Bu mola nasıl geldi?" cevapların yalnız '
            'bu telefonda saklanır. Uygulamayı silersen onlar da silinir.',
        'Your favourites, places to go, the allergens you pick, the weight you enter and your answers to "How was this break?" are kept only on this phone. If you delete the app, they are deleted too.',
      ),
    ),
    (
      Icons.cloud_outlined,
      dil('Puanların sunucuda saklanır', 'Your points are kept on the server'),
      dil(
        'Puanların kaybolmasın diye MOLA sana adsız bir misafir hesap açar; '
            'adın, e-postan ve telefon numaran istenmez. Sunucuda her puanın '
            'türü ve miktarı, uğradığın yer, yürüdüğün mesafe ve günü tutulur.',
        'So your points are not lost, MOLA opens an anonymous guest account for you; it does not ask for your name, email or phone number. The server keeps the type and amount of each point, the place you visited, the distance you walked and the day.',
      ),
    ),
    (
      Icons.people_alt_outlined,
      dil('Bugün buradaydılar', 'Here today'),
      dil(
        'Bir yerde birkaç dakika durunca sunucuya yalnız yerin adı ve gün '
            'gider; konumun, saatin ve kim olduğun gitmez. Bu kayıtlar 7 gün '
            'sonra silinir. Başkalarına yalnız o gün en az 3 kişi uğradıysa '
            'sayı gösterilir.',
        'When you stay at a place for a few minutes, only the place and the day go to the server; not your location, the time or who you are. These records are deleted after 7 days. Others see only a count, and only if at least 3 people visited that day.',
      ),
    ),
    (
      Icons.ios_share,
      dil('Paylaştıkların', 'What you share'),
      dil(
        'Paylaştığın rota, yerel anlatım yeri, fotoğraf, ses ya da şarkı adsız '
            'hesabınla sunucuda saklanır. Fotoğraf, ses, şarkı ve yerel yerler '
            'önce onaydan geçer. Hepsini Gizlilik\'teki "Verilerimi sil" ile '
            'silebilirsin.',
        'Routes, local narrative places, photos, voices or songs you share are kept on the server with your anonymous account. Photos, voices, songs and local places are reviewed first. You can delete all of them with "Delete my data" in Privacy.',
      ),
    ),
    (
      Icons.rate_review_outlined,
      dil('Değerlendirmelerin', 'Your ratings'),
      dil(
        'Bir yeri değerlendirirsen seçtiğin başlıklar adsız hesabınla '
            'sunucuda saklanır. Başkalarına yalnız en az 3 kişinin '
            'değerlendirmesinin özeti gösterilir; kimin ne dediği gösterilmez.',
        'If you rate a place, the headings you pick are kept on the server with your anonymous account. Others see only a summary, and only once at least 3 people have rated it; nobody sees who said what.',
      ),
    ),
    (
      Icons.delete_outline,
      dil('Uygulamayı silersen', 'If you delete the app'),
      dil(
        'Uygulamayı silmek sunucudaki kaydı silmez. Sunucudaki kaydını bu '
            'ekranın sonundaki "Verilerimi sil" düğmesiyle silebilirsin.',
        'Deleting the app does not delete your record on the server. You can delete it with the "Delete my data" button at the end of this screen.',
      ),
    ),
    (
      Icons.fact_check_outlined,
      dil('Deneme notların', 'Your test notes'),
      dil(
        'Eksik yer önerilerin ve yerler hakkındaki geri bildirimlerin, MOLA '
            'ekibi incelesin diye adsız hesabınla sunucuya gider; seçtiğin '
            'nokta ve yazdığın not da gider. Önerdiğin yerin adı ve yaklaşık '
            'konumu yakındaki kâşiflere oylama için gösterilir; notun ve kim '
            'olduğun gösterilmez. Mola ölçümü telefonda kalır; onu yalnız sen '
            '"Gönder"e dokunursan paylaşırsın.',
        'Your missing-place suggestions and place reports go to the server with your anonymous account so the MOLA team can review them, including the point you picked and your note. The name and approximate location of a place you suggest are shown to nearby explorers for voting; your note and who you are are not. The break measurement stays on the phone; it is shared only if you tap "Send".',
      ),
    ),
    (
      Icons.photo_camera_outlined,
      dil('Bildirimdeki fotoğraflar', 'Photos in reports'),
      dil(
        'Bildirime eklediğin fotoğraflar telefonda küçültülür; konum ve cihaz '
            'bilgisi silinir. Kapalı bir depoda durur, yalnız MOLA ekibi görür. '
            'İzin verdiysen ve ekip onaylarsa yerin sayfasında gösterilebilir; '
            'yüz ya da plaka görünen fotoğraflar yayımlanmaz.',
        'Photos you add to a report are shrunk on the phone and their location and device details are removed. They sit in a closed store that only the MOLA team can see. If you gave permission and the team approves, they may be shown on the place page; photos showing faces or number plates are not published.',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(title: Text(dil('Gizlilik', 'Privacy'))),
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
                dil(
                  'Adsız hesap numaran: $id',
                  'Your anonymous account number: $id',
                ),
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
            label: Text(dil('KVKK aydınlatma metni', 'Privacy notice (KVKK)')),
          ),
          if (uygulamaSunucusu case final sunucu?) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const ValueKey('gizlilik-verilerimi-sil'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () => verilerimiSilAc(context, sunucu),
              icon: const Icon(Icons.delete_forever_outlined),
              label: Text(dil('Verilerimi sil', 'Delete my data')),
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
            label: Text(dil('Onay bekleyenler', 'Awaiting approval')),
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
            dil('Yönetici kodu', 'Admin code'),
            style: TextStyle(color: MolaRenk.metinIkincil),
          ),
        );
      },
    );
  }
}
