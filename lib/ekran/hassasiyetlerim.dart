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
                  ceviri.hassasiyetlerim,
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  ceviri.sectikleriniYerOnerirkenVeYemekleriGosterirken,
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
                const SizedBox(height: 18),
                Text(ceviri.beslenme, style: yazi.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      key: const ValueKey('beslenme-hepsi'),
                      label: Text(ceviri.herSey),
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
                  title: Text(ceviri.alkolServisEdilenYerleriOnerme),
                  subtitle: Text(
                    ceviri.meyhaneVeSarapEviGibiYerler,
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
                const SizedBox(height: 10),
                Text(ceviri.yuruyus2, style: yazi.titleMedium),
                SwitchListTile(
                  key: const ValueKey('yokussuz'),
                  contentPadding: EdgeInsets.zero,
                  value: listelerim.yokussuz,
                  onChanged: listelerim.yokussuzDegistir,
                  title: Text(ceviri.yokuslardanKacin),
                  subtitle: Text(
                    ceviri.yolTarifindeBirkacYolArasindanEn,
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
                if (basamaksizVar)
                  SwitchListTile(
                    key: const ValueKey('basamaksiz'),
                    contentPadding: EdgeInsets.zero,
                    value: listelerim.basamaksiz,
                    onChanged: (v) async {
                      if (!v) {
                        listelerim.basamaksizDegistir(false);
                        return;
                      }
                      final onay = await showDialog<bool>(
                        context: ctx,
                        builder: (dCtx) => AlertDialog(
                          backgroundColor: MolaRenk.yuzey,
                          title: Text(ceviri.basamaksizYol),
                          content: Text(
                            arapcaMi
                                ? 'عند تفعيل هذا الخيار، يُرسل نوع المسار (بلا درجات) ونقطتا البداية والنهاية عبر خادم MOLA إلى OpenRouteService (ألمانيا) لتخطيط طريق مناسب. هل توافق وفق المادة 6 من قانون KVKK؟'
                                : dil(
                                    'Bu seçenek açıkken basamaksız rota profili (tekerlekli sandalye) ile rotanın başlangıç ve bitiş noktaları MOLA sunucusu üzerinden OpenRouteService (Almanya) servisine gönderilir. KVKK m.6 kapsamında bu işlem için açık rıza veriyor musun?',
                                    'When enabled, the step-free (wheelchair) routing profile and the start/end coordinates of your route are sent via the MOLA server to OpenRouteService (Germany). Do you give explicit consent under KVKK Art. 6?',
                                  ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(dCtx).pop(false),
                              child: Text(ceviri.vazgec),
                            ),
                            FilledButton(
                              key: const ValueKey('basamaksiz-onay'),
                              onPressed: () => Navigator.of(dCtx).pop(true),
                              child: Text(
                                arapcaMi
                                    ? 'أوافق'
                                    : dil('Onaylıyorum', 'I consent'),
                              ),
                            ),
                          ],
                        ),
                      );
                      if (onay == true) listelerim.basamaksizDegistir(true);
                    },
                    title: Text(ceviri.basamaksizYol),
                    subtitle: Text(
                      ceviri.yolTarifindeBasamaklardanVeBozukZeminden,
                      style: TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  ),
                const SizedBox(height: 10),
                Text(ceviri.alerjenler, style: yazi.titleMedium),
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
              Icon(Icons.restaurant_menu, color: MolaRenk.bakir),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ceviri.yemeklerVeAlerjenler,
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
                ceviri.menuSikDegisiyorOGununYemekleri,
                style: yazi.bodyMedium,
              ),
            ),
          if (h.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                ceviri.hassasiyetleriniMenudenSecersenSanaGoreUyaririm,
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
      if (y.genelde.isNotEmpty) ceviri.genelde + alerjenListesi(y.genelde),
      if (y.olabilir.isNotEmpty) ceviri.bazen + alerjenListesi(y.olabilir),
      if (y.genelde.isEmpty && y.olabilir.isEmpty)
        ceviri.genelTarifindeBilinenBirAlerjenYok,
    ].join(' · ');
    // Genelde ve bazen içerilenler ayrı satırda: biri öbürünü gizlemez.
    final uyarilar = <(String, Color, IconData)>[
      if (h.isNotEmpty && d.genelde.isNotEmpty)
        (
          ceviri.genelde0Icerir(alerjenListesi(d.genelde)),
          MolaRenk.uyari,
          Icons.warning_amber_rounded,
        ),
      if (h.isNotEmpty && d.olabilir.isNotEmpty)
        (
          ceviri.bazen0IcerirMutlakaSor(alerjenListesi(d.olabilir)),
          MolaRenk.altin,
          Icons.info_outline,
        ),
      if (h.isNotEmpty && d.genelde.isEmpty && d.olabilir.isEmpty)
        (
          ceviri.sectiklerineGeneldeUyar,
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
          Text(icerik, style: TextStyle(color: MolaRenk.metinIkincil)),
          for (final (yazi, renk, ikon) in uyarilar)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 2, end: 4),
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
