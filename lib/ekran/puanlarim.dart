import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../model/yil_ozeti.dart';
import '../durum/hareketsizlik_puani.dart';
import '../durum/puan_esitleyici.dart';
import '../durum/puanlar.dart';
import '../durum/mola_hissi.dart';
import '../durum/seri.dart';
import '../servis/kalori.dart';
import '../servis/mesafe.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'katkilar.dart';
import '../dil.dart';
import '../model/odul.dart' as od;
import '../servis/sunucu.dart';

/// Ekranda gösterilen toplam: sunucu yanıt verdiyse ve gönderilmeyi
/// bekleyen puan yoksa sunucudaki kayıt, yoksa telefondaki toplam.
int gosterilenToplam(Puanlar puanlar, PuanEsitleyici? esitleyici) {
  final s = esitleyici?.sunucuToplami;
  if (s == null || esitleyici!.bekleyenSayisi > 0) return puanlar.toplam;
  return s;
}

/// Toplamın altındaki küçük not; sunucu yoksa görünmez.
String? kayitYazisi(PuanEsitleyici? esitleyici) {
  if (esitleyici == null) return null;
  if (esitleyici.sunucuToplami != null && esitleyici.bekleyenSayisi == 0) {
    return ceviri.puanlarinGuvenleKayitli;
  }
  return ceviri.interneteBaglanincaPuanlarinKaydedilecek;
}

/// Puanlarım: toplam puan, nereden kazanıldığı ve gelecek ödüller.
class PuanlarimSayfasi extends StatelessWidget {
  const PuanlarimSayfasi({
    super.key,
    required this.puanlar,
    this.esitleyici,
    this.seri,
    this.molaHisleri,
    this.saat,
    this.yilOzeti,
  });
  final Puanlar puanlar;

  /// Yılın MOLA'sı; boşsa ya da bu yıl hiç yer yoksa bölüm görünmez.
  final YilOzeti? yilOzeti;

  /// Varsa toplam sunucudaki kayıttan gösterilir.
  final PuanEsitleyici? esitleyici;

  /// Haftada 5 gün hedefi; boşsa bölüm görünmez.
  final Seri? seri;

  /// "Bu mola nasıl geldi?" cevapları; cevap yoksa bölüm görünmez.
  final MolaHisleri? molaHisleri;
  final DateTime Function()? saat;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: Listenable.merge([puanlar, ?esitleyici]),
      builder: (context, _) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
          child: SingleChildScrollView(
            child: Column(
              key: const ValueKey('puanlarim-sayfasi'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AltinYazi(ceviri.puanlarim, stil: yazi.headlineSmall),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Icon(Icons.stars_rounded, color: MolaRenk.altin, size: 34),
                    const SizedBox(width: 8),
                    AltinYazi(
                      '${gosterilenToplam(puanlar, esitleyici)}',
                      metinAnahtari: const ValueKey('puan-toplami'),
                      stil: yazi.displaySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Dar telefonda taşmasın: yazı alt satıra geçer.
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          ceviri.puan0Yurudun(
                            mesafeYazisi(puanlar.yuruyusMetresi),
                          ),
                          style: TextStyle(color: MolaRenk.metinIkincil),
                        ),
                      ),
                    ),
                  ],
                ),
                if (kayitYazisi(esitleyici) case final k?) ...[
                  const SizedBox(height: 4),
                  Text(
                    k,
                    key: const ValueKey('puan-kayit-durumu'),
                    style: TextStyle(
                      color: MolaRenk.metinIkincil,
                      fontSize: 12.5,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                _BugunKutusu(puanlar: puanlar),
                if (seri case final s?) ...[
                  const SizedBox(height: 12),
                  ListenableBuilder(
                    listenable: s,
                    builder: (context, _) =>
                        _HaftaKutusu(seri: s, simdi: (saat ?? DateTime.now)()),
                  ),
                ],
                if (molaHisleri case final h?)
                  ListenableBuilder(
                    listenable: h,
                    builder: (context, _) {
                      final c = haftalikMolaCumlesi(
                        h.hafta((saat ?? DateTime.now)()),
                      );
                      if (c == null) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.self_improvement,
                              color: MolaRenk.altin,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                c,
                                key: const ValueKey('mola-hissi-ozeti'),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                const SizedBox(height: 14),
                _Kural(
                  ikon: Icons.directions_walk,
                  yazi: ceviri.her10MetreYuruyus1Puan,
                ),
                _Kural(
                  ikon: Icons.check_circle_outline,
                  yazi: ceviri.ugradiginHerYeniYer0Puan(Puanlar.ugramaPuani),
                ),
                _Kural(
                  ikon: Icons.directions_run,
                  yazi: ceviri.uzunOturustanSonraKalkip10Dakika(
                    HareketsizlikPuani.yuruyusPuanlari[0],
                    HareketsizlikPuani.yuruyusPuanlari[1],
                  ),
                ),
                _Kural(
                  ikon: Icons.bolt,
                  yazi: ceviri.haberdenSonraki10DakikadaKalkarsan0(
                    HareketsizlikPuani.hizliKalkisPuani,
                  ),
                ),
                _Kural(
                  ikon: Icons.explore_outlined,
                  yazi: ceviri.onerilenYeriSecipOradaGezince0(
                    HareketsizlikPuani.kesifPuani,
                  ),
                ),
                const SizedBox(height: 14),
                if (yilOzeti case final o? when !o.bos) ...[
                  _YilinMolasi(ozet: o),
                  const SizedBox(height: 14),
                ],
                if (esitleyici?.sunucu case final sv?) ...[
                  _TestOdulleri(sunucu: sv),
                  const SizedBox(height: 14),
                  Katkilarim(sunucu: sv),
                ] else
                  CamKutu(
                    dolgu: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(Icons.redeem, color: MolaRenk.bakir),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            ceviri.odullerYakindaPuanlarinMolaDostuYerlerde,
                            key: const ValueKey('oduller-yakinda'),
                            style: yazi.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (puanlar.kayitlar.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(ceviri.sonKazandiklarin, style: yazi.titleMedium),
                  const SizedBox(height: 6),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 220),
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        for (final k in puanlar.kayitlar)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(_ikon(k.tur), color: MolaRenk.altin),
                            title: Text(k.yazi),
                            trailing: Text(
                              '+${k.puan}',
                              style: TextStyle(
                                color: MolaRenk.altin,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static IconData _ikon(PuanTuru t) => switch (t) {
    PuanTuru.yuruyus => Icons.directions_walk,
    PuanTuru.ugrama => Icons.check_circle_outline,
    PuanTuru.oneri => Icons.local_cafe_outlined,
    PuanTuru.kalkis => Icons.directions_run,
    PuanTuru.hizliKalkis => Icons.bolt,
    PuanTuru.kesif => Icons.explore_outlined,
    PuanTuru.damgaSeti => Icons.verified_outlined,
  };
}

class _Kural extends StatelessWidget {
  const _Kural({required this.ikon, required this.yazi});
  final IconData ikon;
  final String yazi;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        Icon(ikon, size: 18, color: MolaRenk.zumrut),
        const SizedBox(width: 8),
        Expanded(
          child: Text(yazi, style: TextStyle(color: MolaRenk.metin)),
        ),
      ],
    ),
  );
}

/// Bugünün yürüyüşü ve yakılan enerjinin tahmini.
class _BugunKutusu extends StatelessWidget {
  const _BugunKutusu({required this.puanlar});

  final Puanlar puanlar;

  Future<void> _kiloSor(BuildContext context) async {
    final sonuc = await showDialog<String>(
      context: context,
      builder: (_) => DenetimliPencere(
        ilkler: [puanlar.kilo?.round().toString() ?? ''],
        kur: (ctx, d) => ListenableBuilder(
          // Yazdıkça uyarı ve Kaydet düğmesi güncellenir.
          listenable: d.first,
          builder: (ctx, _) => AlertDialog(
            title: Text(ceviri.kilon),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  key: const ValueKey('kilo-alani'),
                  controller: d.first,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    suffixText: 'kg',
                    errorText: _kiloHatasi(d.first.text),
                  ),
                  autofocus: true,
                ),
                const SizedBox(height: 8),
                Text(
                  ceviri.istegeBagliYalnizBuTelefondaKalir(
                    ortalamaKilo.round(),
                  ),
                  style: TextStyle(color: MolaRenk.metinIkincil),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, ''),
                child: Text(ceviri.temizle),
              ),
              TextButton(
                key: const ValueKey('kilo-kaydet'),
                // Aralık dışı sayı sessizce silinmesin: kutu uyarır.
                onPressed: _kiloHatasi(d.first.text) != null
                    ? null
                    : () => Navigator.pop(ctx, d.first.text),
                child: Text(ceviri.kaydet),
              ),
            ],
          ),
        ),
      ),
    );
    if (sonuc == null) return;
    puanlar.kiloAyarla(double.tryParse(sonuc.replaceAll(',', '.')));
  }

  /// Boş bırakılabilir; yazıldıysa 25 ile 300 kg arasında olmalı.
  static String? _kiloHatasi(String yazi) {
    final t = yazi.trim();
    if (t.isEmpty) return null;
    final k = double.tryParse(t.replaceAll(',', '.'));
    return k == null || k < 25 || k > 300 ? ceviri.kiloAraligi : null;
  }

  @override
  Widget build(BuildContext context) {
    final metre = puanlar.bugunkuMetre;
    final kcal = yakilanKalori(metre, kilo: puanlar.kilo);
    final yazi = Theme.of(context).textTheme;
    return CamKutu(
      dolgu: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_fire_department_outlined,
                color: MolaRenk.mercan,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  metre <= 0
                      ? dil(
                          'Bugün henüz yürümedin.',
                          "You haven't walked yet today.",
                        )
                      : ceviri.bugun0YurudunYaklasik1Kalori(
                          mesafeYazisi(metre),
                          kcal,
                        ),
                  key: const ValueKey('bugun-kalori'),
                  style: yazi.bodyLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            ceviri.ortalamaBirYuruyuseGoreTahmindir,
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              key: const ValueKey('kilo-gir'),
              onPressed: () => _kiloSor(context),
              child: Text(
                puanlar.kilo == null
                    ? ceviri.kilonuGirersenTahminSanaGoreOlur
                    : ceviri.kilo0KgDegistir(puanlar.kilo!.round()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Haftada 5 gün hedefi: pazartesiden pazara yedi nokta. Kaçırılan gün
/// için hiçbir uyarı yoktur.
class _HaftaKutusu extends StatelessWidget {
  const _HaftaKutusu({required this.seri, required this.simdi});

  final Seri seri;
  final DateTime simdi;

  static const _gunler = ['Pt', 'Sa', 'Ça', 'Pe', 'Cu', 'Ct', 'Pz'];
  static const _gunlerEn = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
  static const _gunlerAr = ['ن', 'ث', 'ر', 'خ', 'ج', 'س', 'ح'];

  @override
  Widget build(BuildContext context) {
    final hafta = seri.hafta(simdi);
    final sayi = hafta.where((g) => g).length;
    final tamam = sayi >= Seri.haftalikHedef;
    return CamKutu(
      key: const ValueKey('hafta-kutusu'),
      dolgu: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tamam
                ? dil(
                    'Bu haftanın hedefi tamam: $sayi gün',
                    'This week\'s goal is done: ${sayili(sayi, 'day')}',
                  )
                : ceviri.buHafta01Gun(sayi, Seri.haftalikHedef),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            ceviri.enAz2KmYurudugunYa,
            style: TextStyle(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                // Büyük yazıda gün adları sığmazsa küçülür, taşmaz.
                Expanded(
                  child: Column(
                    children: [
                      Icon(
                        hafta[i] ? Icons.circle : Icons.circle_outlined,
                        size: 18,
                        color: hafta[i]
                            ? MolaRenk.zumrut
                            : MolaRenk.metinIkincil,
                      ),
                      const SizedBox(height: 2),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          arapcaMi
                              ? _gunlerAr[i]
                              : (ingilizceMi ? _gunlerEn[i] : _gunler[i]),
                          maxLines: 1,
                          style: TextStyle(
                            color: MolaRenk.metinIkincil,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Test dönemi ödülleri: bakiye, deneme ödülleri ve alınan kodlar.
class _TestOdulleri extends StatefulWidget {
  const _TestOdulleri({required this.sunucu});
  final Sunucu sunucu;

  @override
  State<_TestOdulleri> createState() => _TestOdulleriState();
}

class _TestOdulleriState extends State<_TestOdulleri> {
  int? _bakiye;
  List<od.Odul> _oduller = const [];
  List<od.AlinanOdul> _alinan = const [];
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    try {
      final b = await widget.sunucu.bakiye();
      final o = await widget.sunucu.odulListesi();
      final a = await widget.sunucu.odullerim();
      if (!mounted) return;
      setState(() {
        _bakiye = b;
        _oduller = o;
        _alinan = a;
        _hata = false;
      });
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  Future<void> _al(od.Odul o) async {
    final tamam = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(o.ad),
        content: Text(ceviri.buBirDenemeOduluTestDoneminde(o.puan)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ceviri.vazgec),
          ),
          FilledButton(
            key: const ValueKey('odul-onay'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ceviri.al),
          ),
        ],
      ),
    );
    if (tamam != true) return;
    try {
      final kod = await widget.sunucu.odulAl(o.id);
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(ceviri.kasadaBuKoduGoster),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableText(
                kod,
                key: const ValueKey('odul-kodu'),
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 6,
                  color: MolaRenk.altin,
                ),
              ),
              const SizedBox(height: 8),
              Text(ceviri.denemeKoduGercekKasadaQrOlacak),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(ceviri.tamam),
            ),
          ],
        ),
      );
      await _yukle();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          content: Text(
            e is SunucuHatasi && e.mesaj.contains('yetmiyor')
                ? ceviri.puaninBuOduleYetmiyor
                : e is SunucuHatasi && e.mesaj.contains('uygun değil')
                ? ceviri.odulIcinHesapUygunDegil
                : ceviri.odulAlinamadi,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final b = _bakiye;
    return CamKutu(
      key: const ValueKey('test-odulleri'),
      dolgu: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.redeem, color: MolaRenk.bakir),
              const SizedBox(width: 10),
              Expanded(
                child: Text(ceviri.odullerDeneme, style: yazi.titleMedium),
              ),
            ],
          ),
          // Dar telefonda başlığı sıkıştırmasın: bakiye kendi satırında.
          if (b != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                ceviri.m0PuanHarcanabilir(b),
                key: const ValueKey('odul-bakiye'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          const SizedBox(height: 4),
          Text(
            ceviri.denemeDonemindeOdullerDenemedirMolaDostu,
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 8),
          if (_hata)
            Text(ceviri.odullereSuAnUlasilamiyor)
          else
            for (final o in _oduller)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Expanded(child: Text(o.ad)),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      key: ValueKey('odul-al-${o.id}'),
                      onPressed: b != null && b >= o.puan ? () => _al(o) : null,
                      child: Text(ceviri.m0Puan(o.puan)),
                    ),
                  ],
                ),
              ),
          if (_alinan.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(ceviri.aldiklarin, style: yazi.titleSmall),
            for (final a in _alinan)
              Text(
                '${a.ad} · ${a.kod}',
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
          ],
        ],
      ),
    );
  }
}

/// Yılın MOLA'sı: kişisel yıl özeti, istersen paylaşılır.
class _YilinMolasi extends StatelessWidget {
  const _YilinMolasi({required this.ozet});

  final YilOzeti ozet;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final o = ozet;
    return CamKutu(
      key: const ValueKey('yilin-molasi'),
      dolgu: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  ceviri.yilinMolaSi02(o.yil),
                  style: yazi.titleMedium,
                ),
              ),
              IconButton(
                key: const ValueKey('yil-paylas'),
                tooltip: ceviri.paylas,
                onPressed: () => SharePlus.instance.share(
                  ShareParams(text: o.paylasimMetni(), subject: 'MOLA'),
                ),
                icon: const Icon(Icons.share_outlined, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _Sayi(deger: o.kilometre, etiket: ceviri.kmYurudun),
              ),
              Expanded(
                child: _Sayi(
                  deger: '${o.yerler.length}',
                  etiket: ceviri.yerKesfettin,
                ),
              ),
            ],
          ),
          if (o.enSevilenSemt case final s?) ...[
            const SizedBox(height: 8),
            Text(ceviri.enCokDolastiginSemt0(s)),
          ],
          if (o.enSevilenTur case final t?)
            Text(ceviri.enSevdiginTur0(t.etiket)),
          if (o.ilkYer case final m?)
            Text(
              ceviri.yilinIlkDuragi0(m.ad),
              style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
            ),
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
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        deger,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: MolaRenk.altin,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      Text(
        etiket,
        style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 13),
      ),
    ],
  );
}
