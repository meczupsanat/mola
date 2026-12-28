import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../servis/ors_yol.dart';
import '../model/alerjen.dart';
import '../servis/alerjen.dart';
import '../tema.dart';
import '../veri/yemekler.dart';
import 'panel.dart';

/// "Hassasiyetlerim": kullanıcı alerjenlerini seçer. Seçim yalnız bu
/// telefonda kalır; öneriler ve yemek kartları buna göre konuşur.
/// Basamaksız yol yalnız OpenRouteService anahtarı varken seçilebilir.
bool get basamaksizVar => OrsYolServisi.ortamAnahtari.isNotEmpty;

Future<void> hassasiyetleriAc(BuildContext context, Listelerim listelerim) {
  return molaPaneliAc<void>(
    context,
    backgroundColor: MolaRenk.yuzey,
    builder: (ctx) => SafeArea(
      child: ListenableBuilder(
        listenable: listelerim,
        builder: (ctx, _) {
          final secili = listelerim.seciliAlerjenler;
          final yazi = Theme.of(ctx).textTheme;
          return SingleChildScrollView(
            key: const ValueKey('hassasiyet-sayfasi'),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dil('Hassasiyetlerim', 'My sensitivities'),
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  dil(
                    'Seçtiklerini yer önerirken ve yemekleri gösterirken '
                        'dikkate alırım. Bu bilgi yalnız bu telefonda kalır.',
                    'I take these into account when suggesting places and '
                        'showing dishes. This stays on this phone only.',
                  ),
                  style: const TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 18),
                Text(dil('Beslenme', 'Diet'), style: yazi.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      key: const ValueKey('beslenme-hepsi'),
                      label: Text(dil('Her şey', 'Everything')),
                      selected: listelerim.beslenme == null,
                      onSelected: (_) => listelerim.beslenmeSec(null),
                    ),
                    for (final b in Beslenme.values)
                      ChoiceChip(
                        key: ValueKey('beslenme-${b.name}'),
                        label: Text(b.etiket),
                        selected: listelerim.beslenme == b,
                        onSelected: (_) => listelerim.beslenmeSec(b),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  key: const ValueKey('alkolsuz'),
                  contentPadding: EdgeInsets.zero,
                  value: listelerim.alkolsuz,
                  onChanged: listelerim.alkolsuzDegistir,
                  title: Text(
                    dil(
                      'Alkol servis edilen yerleri önerme',
                      'Don\'t suggest places that serve alcohol',
                    ),
                  ),
                  subtitle: Text(
                    dil(
                      'Meyhane ve şarap evi gibi yerler önerilere ve '
                          'haberlere girmez; haritada görünmeye devam eder.',
                      'Places like taverns and wine houses stay out of '
                          'suggestions and alerts; they still show on the map.',
                    ),
                    style: const TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
                const SizedBox(height: 10),
                Text(dil('Yürüyüş', 'Walking'), style: yazi.titleMedium),
                SwitchListTile(
                  key: const ValueKey('yokussuz'),
                  contentPadding: EdgeInsets.zero,
                  value: listelerim.yokussuz,
                  onChanged: listelerim.yokussuzDegistir,
                  title: Text(dil('Yokuşlardan kaçın', 'Avoid steep hills')),
                  subtitle: Text(
                    dil(
                      'Yol tarifinde birkaç yol arasından en az tırmanılanı '
                          'seçerim; çok uzarsa kısa yolda kalırım.',
                      'I pick the route with the least climbing among a '
                          'few options; if it gets much longer I keep the '
                          'short one.',
                    ),
                    style: const TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
                if (basamaksizVar)
                  SwitchListTile(
                    key: const ValueKey('basamaksiz'),
                    contentPadding: EdgeInsets.zero,
                    value: listelerim.basamaksiz,
                    onChanged: listelerim.basamaksizDegistir,
                    title: Text(dil('Basamaksız yol', 'Step-free route')),
                    subtitle: Text(
                      dil(
                        'Yol tarifinde basamaklardan ve bozuk zeminden '
                            'kaçınan yolu seçerim.',
                        'I pick a route that avoids steps and rough '
                            'surfaces.',
                      ),
                      style: const TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  ),
                const SizedBox(height: 10),
                Text(dil('Alerjenler', 'Allergens'), style: yazi.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final a in Alerjen.values)
                      if (a.secilebilir)
                        FilterChip(
                          key: ValueKey('hassasiyet-${a.name}'),
                          label: Text(a.etiket),
                          selected: secili.contains(a),
                          onSelected: (_) => listelerim.hassasiyetDegistir(a),
                        ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  dil(mutlakaSor, mutlakaSorEn),
                  style: Theme.of(ctx).textTheme.bodySmall
                      ?.copyWith(color: MolaRenk.metinIkincil),
                ),
              ],
            ),
          );
        },
      ),
    ),
  );
}

/// Yer kartındaki "Yemekler ve alerjenler" bölümü. Yemek bilgimiz yoksa ve
/// menü değişen bir yer de değilse hiç görünmez.
class YemekBolumu extends StatelessWidget {
  const YemekBolumu({
    super.key,
    required this.mekanId,
    required this.listelerim,
  });

  final String mekanId;
  final Listelerim listelerim;

  @override
  Widget build(BuildContext context) {
    final yemekler = yemekleri(mekanId);
    final degisen = menusuDegisenler.contains(mekanId);
    if (yemekler.isEmpty && !degisen) return const SizedBox.shrink();
    final yazi = Theme.of(context).textTheme;
    final h = listelerim.hassasiyetler;
    return Container(
      key: const ValueKey('yemek-bolumu'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MolaRenk.bakir.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.restaurant_menu, color: MolaRenk.bakir),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  dil('Yemekler ve alerjenler', 'Dishes and allergens'),
                  style: yazi.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final y in yemekler) _satir(y, h, yazi),
          if (degisen)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                dil(
                  'Menü sık değişiyor; o günün yemekleri için mekâna sor.',
                  'The menu changes often; ask about the day\'s dishes.',
                ),
                style: yazi.bodyMedium,
              ),
            ),
          if (h.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                dil(
                  'Hassasiyetlerini menüden seçersen sana göre uyarırım.',
                  'Pick your sensitivities in the menu and I will flag '
                      'dishes for you.',
                ),
                style: yazi.bodySmall?.copyWith(color: MolaRenk.altin),
              ),
            ),
          Text(
            dil(mutlakaSor, mutlakaSorEn),
            style: yazi.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            dil(
              alerjenKaynagi,
              'Allergen groups: Turkish Food Codex labelling regulation, '
              'Annex 1. Contents: the dish\'s usual recipe.',
            ),
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
        ],
      ),
    );
  }

  Widget _satir(Yemek y, Set<Alerjen> h, TextTheme yazi) {
    final d = yemekDikkat(y, h);
    final icerik = [
      if (y.genelde.isNotEmpty)
        dil('Genelde: ', 'Usually: ') + alerjenListesi(y.genelde),
      if (y.olabilir.isNotEmpty)
        dil('Bazen: ', 'Sometimes: ') + alerjenListesi(y.olabilir),
      if (y.genelde.isEmpty && y.olabilir.isEmpty)
        dil(
          'Genel tarifinde bilinen bir alerjen yok',
          'No known allergen in the usual recipe',
        ),
    ].join(' · ');
    // Genelde ve bazen içerilenler ayrı satırda: biri öbürünü gizlemez.
    final uyarilar = <(String, Color, IconData)>[
      if (h.isNotEmpty && d.genelde.isNotEmpty)
        (
          dil(
            'Genelde ${alerjenListesi(d.genelde)} içerir',
            'Usually contains ${alerjenListesi(d.genelde)}',
          ),
          MolaRenk.uyari,
          Icons.warning_amber_rounded,
        ),
      if (h.isNotEmpty && d.olabilir.isNotEmpty)
        (
          dil(
            'Bazen ${alerjenListesi(d.olabilir)} içerir, mutlaka sor',
            'Sometimes contains ${alerjenListesi(d.olabilir)}, be sure to ask',
          ),
          MolaRenk.altin,
          Icons.info_outline,
        ),
      if (h.isNotEmpty && d.genelde.isEmpty && d.olabilir.isEmpty)
        (
          dil('Seçtiklerine genelde uyar', 'Usually fits your picks'),
          MolaRenk.zumrut,
          Icons.check_circle_outline,
        ),
    ];
    return Padding(
      key: ValueKey('yemek-${y.id}'),
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(y.adi, style: const TextStyle(fontWeight: FontWeight.w700)),
          Text(icerik, style: const TextStyle(color: MolaRenk.metinIkincil)),
          for (final (yazi, renk, ikon) in uyarilar)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2, right: 4),
                  child: Icon(ikon, size: 16, color: renk),
                ),
                Expanded(
                  child: Text(yazi, style: TextStyle(color: renk)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
