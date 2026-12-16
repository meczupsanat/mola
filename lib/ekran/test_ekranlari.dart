import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../durum/test_notlari.dart';
import '../model/mekan.dart';
import '../tema.dart';

/// Test notlarını telefonun paylaş menüsüyle gönderir; testte sahtesi verilir.
typedef Paylasici = Future<void> Function(String metin);

Future<void> cihazdaPaylas(String metin) async {
  await SharePlus.instance.share(
    ShareParams(text: metin, subject: 'MOLA test notları'),
  );
}

/// Bir yer ya da eksik bir yer için kısa geri bildirim penceresi.
Future<bool> geriBildirimAc(
  BuildContext context, {
  required TestNotlari testNotlari,
  required GeriBildirimTuru tur,
  Mekan? mekan,
  LatLng? konum,
}) async {
  final adAlani = TextEditingController();
  final notAlani = TextEditingController();
  final eksik = tur == GeriBildirimTuru.eksikYer;
  final gonderildi = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: MolaRenk.yuzey,
      title: Text(eksik ? 'Eksik bir yer bildir' : tur.etiket),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eksik
                  ? 'Haritada olması gereken bir yer mi var? Adını yaz; '
                        'şu an baktığın nokta da notla birlikte kaydedilir.'
                  : '${mekan?.ad ?? 'Bu yer'} hakkında ne gördün? '
                        'Yazmak zorunda değilsin.',
              style: const TextStyle(color: MolaRenk.metinIkincil),
            ),
            const SizedBox(height: 12),
            if (eksik) ...[
              TextField(
                key: const ValueKey('eksik-yer-adi'),
                controller: adAlani,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Yerin adı'),
              ),
              const SizedBox(height: 8),
            ],
            TextField(
              key: const ValueKey('geri-bildirim-notu'),
              controller: notAlani,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Notun (isteğe bağlı)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          key: const ValueKey('geri-bildirim-kaydet'),
          onPressed: () {
            if (eksik && adAlani.text.trim().isEmpty) return;
            Navigator.of(ctx).pop(true);
          },
          child: const Text('Kaydet'),
        ),
      ],
    ),
  );
  if (gonderildi != true) return false;
  testNotlari.bildir(
    tur,
    mekanId: mekan?.id,
    mekanAdi: eksik ? adAlani.text.trim() : mekan?.ad,
    enlem: konum?.latitude ?? mekan?.konum.latitude,
    boylam: konum?.longitude ?? mekan?.konum.longitude,
    not: notAlani.text,
  );
  if (context.mounted) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(
        key: ValueKey('geri-bildirim-tamam'),
        content: Text('Teşekkürler, notun test notlarına eklendi.'),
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
          'Bu yer hakkında',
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
              label: const Text('Kültürel değil'),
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
              label: const Text('Bilgi yanlış'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Üst şeritteki menü: test notları, eksik yer, gizlilik, tanıtım.
Future<void> menuAc(
  BuildContext context, {
  required TestNotlari testNotlari,
  required LatLng? Function() bakilanNokta,
  required Paylasici paylas,
  VoidCallback? tanitimiAc,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: MolaRenk.yuzey,
    builder: (ctx) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            key: const ValueKey('menu-eksik-yer'),
            leading: const Icon(Icons.add_location_alt_outlined),
            title: const Text('Eksik yer bildir'),
            subtitle: const Text('Haritada olması gereken bir yer'),
            onTap: () {
              Navigator.of(ctx).pop();
              geriBildirimAc(
                context,
                testNotlari: testNotlari,
                tur: GeriBildirimTuru.eksikYer,
                konum: bakilanNokta(),
              );
            },
          ),
          ListTile(
            key: const ValueKey('menu-test-notlari'),
            leading: const Icon(Icons.fact_check_outlined),
            title: const Text('Test notlarım'),
            subtitle: const Text('Bildirimlerin ve mola ölçümü'),
            onTap: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TestNotlariEkrani(
                    testNotlari: testNotlari,
                    paylas: paylas,
                  ),
                ),
              );
            },
          ),
          ListTile(
            key: const ValueKey('menu-gizlilik'),
            leading: const Icon(Icons.lock_outline),
            title: const Text('Gizlilik'),
            subtitle: const Text('Konumun telefonundan çıkmıyor'),
            onTap: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const GizlilikEkrani()),
              );
            },
          ),
          if (tanitimiAc != null)
            ListTile(
              key: const ValueKey('menu-tanitim'),
              leading: const Icon(Icons.auto_stories_outlined),
              title: const Text('MOLA nedir?'),
              subtitle: const Text('Tanıtımı yeniden gör'),
              onTap: () {
                Navigator.of(ctx).pop();
                tanitimiAc();
              },
            ),
        ],
      ),
    ),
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
        title: const Text('Test notları silinsin mi?'),
        content: const Text(
          'Bütün bildirimlerin ve mola ölçümü bu telefondan silinir. '
          'Geri alınamaz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            key: const ValueKey('test-sifirla-evet'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (evet == true) testNotlari.sifirla();
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test notlarım'),
        actions: [
          IconButton(
            key: const ValueKey('test-sifirla'),
            tooltip: 'Notları sil',
            onPressed: () => _sifirla(context),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('test-gonder'),
        onPressed: () => paylas(testNotlari.disaAktar()),
        icon: const Icon(Icons.send),
        label: const Text('Gönder'),
      ),
      body: ListenableBuilder(
        listenable: testNotlari,
        builder: (context, _) {
          final kalkis = testNotlari.kalkisOrani;
          final oneri = testNotlari.oneriOrani;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
            children: [
              Text(
                'Bu notlar yalnız bu telefonda durur. "Gönder"e dokununca '
                'paylaşacağın yeri sen seçersin.',
                style: yazi.bodyMedium?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 18),
              Text('Masa kalkış ölçümü', style: yazi.titleMedium),
              const SizedBox(height: 8),
              _Satir(
                'Başlatılan mola',
                '${testNotlari.sayi(OlayTuru.molaBasladi)}',
              ),
              _Satir(
                'Masadan kalkış',
                '${testNotlari.sayi(OlayTuru.masadanKalkti)}'
                    '${kalkis == null ? '' : '  (%$kalkis)'}',
              ),
              _Satir(
                'Gösterilen öneri',
                '${testNotlari.sayi(OlayTuru.oneriGosterildi)}',
              ),
              _Satir(
                'Öneriye gidilen',
                '${testNotlari.sayi(OlayTuru.oneriyeGidildi)}'
                    '${oneri == null ? '' : '  (%$oneri)'}',
              ),
              const SizedBox(height: 22),
              Text(
                'Bildirimlerin (${testNotlari.bildirimler.length})',
                style: yazi.titleMedium,
              ),
              const SizedBox(height: 4),
              if (testNotlari.bildirimler.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Henüz yok. Bir yerin sayfasındaki "Bu yer hakkında" '
                    'bölümünden ya da menüden "Eksik yer bildir" ile '
                    'ekleyebilirsin.',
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
                    tooltip: 'Bu notu sil',
                    onPressed: () => testNotlari.bildirimSil(b),
                    icon: const Icon(Icons.close, size: 18),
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
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(ad)),
        Text(
          deger,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: MolaRenk.altin,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    ),
  );
}

class GizlilikEkrani extends StatelessWidget {
  const GizlilikEkrani({super.key});

  static const maddeler = <(IconData, String, String)>[
    (
      Icons.smartphone,
      'Konumun telefonundan çıkmıyor',
      'Nerede olduğun, çitin, yakındaki yerler ve bildirimler telefonda '
          "hesaplanır. MOLA'nın konumunu topladığı bir sunucusu yok.",
    ),
    (
      Icons.map_outlined,
      'Harita görüntüsü internetten gelir',
      'Harita parçaları harita servisinden indirilir. Bu yüzden servis, '
          'ekranda baktığın bölgeyi görebilir; kim olduğunu bilmez.',
    ),
    (
      Icons.search,
      'Arama ve yol tarifi',
      'Bir adres aradığında ya da yol tarifi istediğinde, yazdığın kelime '
          've rotanın iki ucu harita servisine gider. Araba ve toplu taşımada '
          'rota telefonunun harita uygulamasında açılır.',
    ),
    (
      Icons.favorite_border,
      'Listelerin ve puanların',
      'Favorilerin, radarın, uğradığın yerler ve puanların yalnız bu '
          'telefonda saklanır. Uygulamayı silersen onlar da silinir.',
    ),
    (
      Icons.fact_check_outlined,
      'Test notların',
      'Geri bildirimlerin ve mola ölçümü de telefonda durur. Yalnız sen '
          '"Gönder"e dokunup bir yer seçersen paylaşılır.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Gizlilik')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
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
        ],
      ),
    );
  }
}
