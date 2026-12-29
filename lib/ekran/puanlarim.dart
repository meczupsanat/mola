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
    return dil('Puanların güvenle kayıtlı.', 'Your points are saved.');
  }
  return dil(
    'İnternete bağlanınca puanların kaydedilecek.',
    'Your points will be saved when you are online.',
  );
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
                AltinYazi(
                  dil('Puanlarım', 'My points'),
                  stil: yazi.headlineSmall,
                ),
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
                          dil(
                            'puan · ${mesafeYazisi(puanlar.yuruyusMetresi)} yürüdün',
                            'points · you walked ${mesafeYazisi(puanlar.yuruyusMetresi)}',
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
                  yazi: dil(
                    'Her 10 metre yürüyüş 1 puan',
                    '1 point for every 10 metres walked',
                  ),
                ),
                _Kural(
                  ikon: Icons.check_circle_outline,
                  yazi: dil(
                    'Uğradığın her yeni yer ${Puanlar.ugramaPuani} puan',
                    '${Puanlar.ugramaPuani} points for each new place you visit',
                  ),
                ),
                _Kural(
                  ikon: Icons.directions_run,
                  yazi: dil(
                    'Uzun oturuştan sonra kalkıp 10 dakika yürüyünce '
                        '${HareketsizlikPuani.yuruyusPuanlari[0]} puan; '
                        '2. ve 3. saatte '
                        '${HareketsizlikPuani.yuruyusPuanlari[1]}',
                    '${HareketsizlikPuani.yuruyusPuanlari[0]} points for '
                        'getting up and walking 10 minutes after a long '
                        'sit; ${HareketsizlikPuani.yuruyusPuanlari[1]} '
                        'at the 2nd and 3rd hour',
                  ),
                ),
                _Kural(
                  ikon: Icons.bolt,
                  yazi: dil(
                    'Haberden sonraki 10 dakikada kalkarsan '
                        '${HareketsizlikPuani.hizliKalkisPuani} puan daha',
                    '${HareketsizlikPuani.hizliKalkisPuani} more if you '
                        'get up within 10 minutes',
                  ),
                ),
                _Kural(
                  ikon: Icons.explore_outlined,
                  yazi: dil(
                    'Önerilen yeri seçip orada gezince '
                        '${HareketsizlikPuani.kesifPuani} puan',
                    '${HareketsizlikPuani.kesifPuani} points for picking '
                        'a suggested place and exploring it',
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
                            dil(
                              'Ödüller yakında: puanların MOLA dostu yerlerde '
                                  'hediye ve indirime dönüşecek.',
                              'Rewards coming soon: your points will turn into gifts and discounts at MOLA dostu places.',
                            ),
                            key: const ValueKey('oduller-yakinda'),
                            style: yazi.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (puanlar.kayitlar.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    dil('Son kazandıkların', 'Recently earned'),
                    style: yazi.titleMedium,
                  ),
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
        kur: (ctx, d) => AlertDialog(
          title: Text(dil('Kilon', 'Your weight')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                key: const ValueKey('kilo-alani'),
                controller: d.first,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(suffixText: 'kg'),
                autofocus: true,
              ),
              const SizedBox(height: 8),
              Text(
                dil(
                  'İsteğe bağlı. Yalnız bu telefonda kalır; boş bırakırsan '
                      '${ortalamaKilo.round()} kg sayarım.',
                  'Optional. It stays on this phone; if empty I use '
                      '${ortalamaKilo.round()} kg.',
                ),
                style: TextStyle(color: MolaRenk.metinIkincil),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, ''),
              child: Text(dil('Temizle', 'Clear')),
            ),
            TextButton(
              key: const ValueKey('kilo-kaydet'),
              onPressed: () => Navigator.pop(ctx, d.first.text),
              child: Text(dil('Kaydet', 'Save')),
            ),
          ],
        ),
      ),
    );
    if (sonuc == null) return;
    puanlar.kiloAyarla(double.tryParse(sonuc.replaceAll(',', '.')));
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
                      : dil(
                          'Bugün ${mesafeYazisi(metre)} yürüdün, yaklaşık '
                              '$kcal kalori yaktın.',
                          'Today you walked ${mesafeYazisi(metre)} and burned '
                              'about $kcal calories.',
                        ),
                  key: const ValueKey('bugun-kalori'),
                  style: yazi.bodyLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            dil(
              'Ortalama bir yürüyüşe göre tahmindir.',
              'An estimate based on an average walk.',
            ),
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              key: const ValueKey('kilo-gir'),
              onPressed: () => _kiloSor(context),
              child: Text(
                puanlar.kilo == null
                    ? dil(
                        'Kilonu girersen tahmin sana göre olur',
                        'Add your weight for a closer estimate',
                      )
                    : dil(
                        'Kilo: ${puanlar.kilo!.round()} kg · değiştir',
                        'Weight: ${puanlar.kilo!.round()} kg · change',
                      ),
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
                : dil(
                    'Bu hafta $sayi/${Seri.haftalikHedef} gün',
                    'This week: $sayi/${Seri.haftalikHedef} days',
                  ),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            dil(
              'En az 2 km yürüdüğün ya da bir yer gezdiğin günler sayılır. '
                  'Hafta pazartesi baştan başlar.',
              'Days when you walk at least 2 km or visit a place count. '
                  'The week starts again on Monday.',
            ),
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
        content: Text(
          dil(
            'Bu bir deneme ödülü; test döneminde bir işletmede karşılığı '
                'yok. ${o.puan} puan bakiyenden düşer, kazandığın toplam '
                'puan değişmez.',
            'This is a trial reward; during testing it has no value at a '
                'business. ${o.puan} points come off your balance; your '
                'total earned points stay the same.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(dil('Vazgeç', 'Cancel')),
          ),
          FilledButton(
            key: const ValueKey('odul-onay'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(dil('Al', 'Get it')),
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
          title: Text(
            dil('Kasada bu kodu göster', 'Show this code at the till'),
          ),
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
              Text(
                dil(
                  'Deneme kodu: gerçek kasada QR olacak.',
                  'Trial code: at a real till this will be a QR code.',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(dil('Tamam', 'OK')),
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
                ? dil('Puanın bu ödüle yetmiyor.', 'Not enough points.')
                : dil('Ödül alınamadı.', 'Could not get the reward.'),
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
                child: Text(
                  dil('Ödüller (deneme)', 'Rewards (trial)'),
                  style: yazi.titleMedium,
                ),
              ),
            ],
          ),
          // Dar telefonda başlığı sıkıştırmasın: bakiye kendi satırında.
          if (b != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                dil('$b puan harcanabilir', '$b points to spend'),
                key: const ValueKey('odul-bakiye'),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          const SizedBox(height: 4),
          Text(
            dil(
              'Deneme döneminde ödüller denemedir; MOLA dostu yerler '
                  'katıldıkça gerçek hediye ve indirime dönüşecek.',
              'During testing, rewards are trials; they will become real '
                  'gifts and discounts as MOLA dostu places join.',
            ),
            style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 8),
          if (_hata)
            Text(
              dil(
                'Ödüllere şu an ulaşılamıyor.',
                'Rewards cannot be reached right now.',
              ),
            )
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
                      child: Text(dil('${o.puan} puan', '${o.puan} pts')),
                    ),
                  ],
                ),
              ),
          if (_alinan.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(dil('Aldıkların', 'Your rewards'), style: yazi.titleSmall),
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
                  dil('Yılın MOLA\'sı: ${o.yil}', 'Your ${o.yil} on MOLA'),
                  style: yazi.titleMedium,
                ),
              ),
              IconButton(
                key: const ValueKey('yil-paylas'),
                tooltip: dil('Paylaş', 'Share'),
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
                child: _Sayi(
                  deger: o.kilometre,
                  etiket: dil('km yürüdün', 'km walked'),
                ),
              ),
              Expanded(
                child: _Sayi(
                  deger: '${o.yerler.length}',
                  etiket: dil('yer keşfettin', 'places found'),
                ),
              ),
            ],
          ),
          if (o.enSevilenSemt case final s?) ...[
            const SizedBox(height: 8),
            Text(
              dil('En çok dolaştığın semt: $s', 'Where you wandered most: $s'),
            ),
          ],
          if (o.enSevilenTur case final t?)
            Text(
              dil(
                'En sevdiğin tür: ${t.etiket}',
                'Favourite kind: ${t.etiket}',
              ),
            ),
          if (o.ilkYer case final m?)
            Text(
              dil(
                'Yılın ilk durağı: ${m.ad}',
                'First stop of the year: ${m.ad}',
              ),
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
