import 'dart:ui' as ui;
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../harita/pin_resmi.dart';
import '../model/mekan.dart';
import '../model/mekan_fotografi.dart';
import '../servis/foto_servisi.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import '../veri/yemek_turleri.dart';
import '../dil.dart';

Color turRengi(MekanTuru t) => switch (t) {
  MekanTuru.tarihiAlan => MolaRenk.zumrut,
  MekanTuru.muze => MolaRenk.altin,
  MekanTuru.molaNoktasi => MolaRenk.bakir,
  MekanTuru.dogaAlani => MolaRenk.yaprak,
  MekanTuru.seyirNoktasi => MolaRenk.gok,
  MekanTuru.sanatSahne => MolaRenk.erguvan,
  MekanTuru.carsiPazar => MolaRenk.altinSoluk,
  MekanTuru.zanaatAtolyesi => MolaRenk.nar,
};

IconData turIkonu(MekanTuru t) => switch (t) {
  MekanTuru.tarihiAlan => Icons.account_balance,
  MekanTuru.muze => Icons.museum_outlined,
  MekanTuru.molaNoktasi => Icons.restaurant,
  MekanTuru.dogaAlani => Icons.park_outlined,
  MekanTuru.seyirNoktasi => Icons.landscape_outlined,
  MekanTuru.sanatSahne => Icons.theater_comedy_outlined,
  MekanTuru.carsiPazar => Icons.storefront_outlined,
  MekanTuru.zanaatAtolyesi => Icons.handyman_outlined,
};

/// Pinde yerin kendi türünü anlatan simge: cami, kilise, han, hamam,
/// sarnıç, kebapçı... Adından çıkarılır; bulunamazsa genel tür simgesi.
IconData mekanSimgesi(Mekan m) {
  // Türkçe küçük harf: "İskele" "i̇skele" olmasın, "ISPARTA" "ısparta" olsun.
  final ad = m.ad.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();
  bool var_(List<String> kelimeler) => kelimeler.any(ad.contains);
  if (m.tur == MekanTuru.muze) {
    if (var_(['hamam'])) return Icons.hot_tub;
    if (var_(['mutfak', 'peynir', 'sabun'])) return Icons.restaurant_menu;
    if (var_(['oyun', 'oyuncak'])) return Icons.toys_outlined;
    if (var_(['para'])) return Icons.payments_outlined;
    if (var_(['mozaik', 'arkeoloji', 'cam eser'])) return Icons.museum;
    return Icons.museum_outlined;
  }
  // Yeme içmede yerin yazan türüne bakılır; bilinmeyende çatal bıçak.
  // Fincan yalnız gerçekten kahveci ve kafe olanda çıkar (Müslüm, 31 Aralık
  // 2026: "pinlerin hepsi içme ikonu, yeme ikonu hiç yok").
  if (m.tur == MekanTuru.molaNoktasi) {
    final tur = (yemekTurleri[m.id]?.$1 ?? '')
        .replaceAll('İ', 'i')
        .toLowerCase();
    bool biri(List<String> k) => k.any(tur.contains) || (tur == '' && var_(k));
    if (biri(['baklava', 'katmer', 'tatlı', 'pastane', 'şeker', 'muhallebi'])) {
      return Icons.cake_outlined;
    }
    if (biri(['dondurma'])) return Icons.icecream_outlined;
    if (biri(['fırın', 'börek'])) return Icons.bakery_dining_outlined;
    if (biri(['kahve', 'kafe', 'cafe', 'çay'])) return Icons.coffee;
    if (biri(['boza', 'şerbet', 'turşu'])) return Icons.local_drink_outlined;
    if (biri(['şarap', 'meyhane'])) return Icons.wine_bar_outlined;
    if (biri(['müze', 'mutfak merkezi'])) return Icons.museum_outlined;
    return Icons.restaurant;
  }
  if (var_(['sinagog', 'havra'])) return Icons.synagogue;
  if (var_(['kilise', 'kariye'])) return Icons.church;
  if (var_(['cami', 'mescid', 'ayasofya'])) return Icons.mosque;
  if (var_(['kale', 'kastel', 'sur '])) return Icons.castle;
  if (var_(['hamam'])) return Icons.hot_tub;
  if (var_(['sarnıç', 'su kemeri', 'çeşme'])) return Icons.water_drop_outlined;
  if (var_(['han', 'bedesten', 'çarşı', 'pazar'])) return Icons.storefront;
  if (var_(['saray', 'konak', 'kona'])) return Icons.villa_outlined;
  if (var_(['medrese', 'mektep', 'okul', 'kütüphane'])) {
    return Icons.local_library_outlined;
  }
  if (var_(['abide', 'sütun', 'meydan'])) return Icons.account_balance;
  if (var_(['gar'])) return Icons.train_outlined;
  return turIkonu(m.tur);
}

/// Sunucu "sınır doldu" dediyse kullanıcıya gösterilecek yazı; başka bir
/// hataysa null.
String? sinirMesaji(Object hata) {
  if (hata is! SunucuHatasi) return null;
  if (hata.mesaj.contains('İlk gün')) return ceviri.yeniHesapSiniri;
  if (hata.mesaj.contains('sınır')) return ceviri.bugunlukSinirDoldu;
  return null;
}

/// Sunucuya ulaşılamadığında "yok" demek yerine gösterilen satır.
class YuklenemediSatiri extends StatelessWidget {
  const YuklenemediSatiri({super.key, required this.yenidenDene, this.mesaj});

  final VoidCallback yenidenDene;

  /// Boşsa "Paylaşımlar yüklenemedi…" yazar.
  final String? mesaj;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        mesaj ?? ceviri.paylasimlarYuklenemedi,
        style: TextStyle(color: MolaRenk.metinIkincil),
      ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        key: const ValueKey('yeniden-yukle'),
        onPressed: yenidenDene,
        icon: const Icon(Icons.refresh, size: 19),
        label: Text(ceviri.yenidenDene),
      ),
    ],
  );
}

/// Haritanın üstünde duran, arkasını hafifçe bulanıklaştıran cam yüzey.
class CamKutu extends StatelessWidget {
  const CamKutu({
    super.key,
    required this.child,
    this.yaricap = 18,
    this.dolgu = const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    this.bulanik = false,
  });

  final Widget child;
  final double yaricap;
  final EdgeInsetsGeometry dolgu;

  /// Bulanıklık orta seviye telefonlarda haritayı kaydırırken yorar. Sürekli
  /// ekranda duran küçük haplarda kapatılır; yerine koyu, düz bir zemin gelir.
  final bool bulanik;

  @override
  Widget build(BuildContext context) {
    // Kayan listelerin içinde bulanıklık her karede yeniden hesaplanır ve
    // telefonu kasar; arkada zaten düz bir sayfa var, düz zemin yeter.
    if (!bulanik || Scrollable.maybeOf(context) != null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: MolaRenk.zemin.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(yaricap),
          border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.4)),
        ),
        child: Padding(padding: dolgu, child: child),
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(yaricap),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: MolaRenk.zemin.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(yaricap),
            border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.28)),
          ),
          child: Padding(padding: dolgu, child: child),
        ),
      ),
    );
  }
}

/// Madalyon biçimli pin: türün renginde daire, altın kenar, ortada ikon.
/// Seçili olan büyür ve çevresine ışık düşer.
class MolaPini extends StatelessWidget {
  const MolaPini({
    super.key,
    required this.tur,
    this.secili = false,
    this.adet = 1,
    this.simge,
    this.foto,
  });

  final MekanTuru tur;

  /// Yerin küçük fotoğrafı; varsa simgenin yerine görünür.
  final ui.Image? foto;

  /// Yerin kendi simgesi ([mekanSimgesi]); boşsa tür simgesi.
  final IconData? simge;
  final bool secili;

  /// Bu pinde toplanan yer sayısı; 1'den büyükse köşede yazar.
  final int adet;

  @override
  Widget build(BuildContext context) {
    final renk = turRengi(tur);
    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedScale(
        scale: secili ? 1.25 : 1,
        alignment: Alignment.bottomCenter,
        duration: const Duration(milliseconds: 200),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: foto != null ? 52 : 38,
                  height: foto != null ? 52 : 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MolaRenk.zemin,
                    border: Border.all(color: MolaRenk.altin, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: renk.withValues(alpha: secili ? 0.75 : 0.35),
                        blurRadius: secili ? 18 : 8,
                        spreadRadius: secili ? 3 : 0,
                      ),
                    ],
                  ),
                  child: Center(
                    child: foto != null
                        ? Container(
                            width: 44,
                            height: 44,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: renk,
                            ),
                            child: ClipOval(
                              child: RawImage(
                                key: const ValueKey('pin-foto'),
                                image: foto,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                        : Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: renk,
                            ),
                            child: Icon(
                              simge ?? turIkonu(tur),
                              size: 16,
                              color: MolaRenk.altinUstu,
                            ),
                          ),
                  ),
                ),
                if (adet > 1)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      key: const ValueKey('pin-adet'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      constraints: const BoxConstraints(minWidth: 18),
                      decoration: BoxDecoration(
                        color: MolaRenk.altin,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(color: MolaRenk.zemin, width: 1.5),
                      ),
                      child: Text(
                        '$adet',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: MolaRenk.altinUstu,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            CustomPaint(
              size: const Size(10, 6),
              painter: _UcBoyayici(MolaRenk.altin),
            ),
          ],
        ),
      ),
    );
  }
}

class _UcBoyayici extends CustomPainter {
  _UcBoyayici(this.renk);
  final Color renk;

  @override
  void paint(Canvas canvas, Size size) {
    final yol = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(yol, Paint()..color = renk);
  }

  @override
  bool shouldRepaint(_UcBoyayici eski) => eski.renk != renk;
}

/// Kullanıcının konumu: ortada parlak nokta, çevresinde nabız gibi
/// genişleyen halka. Testlerde [canli] kapalıdır.
class NabizNokta extends StatefulWidget {
  const NabizNokta({super.key, this.canli = true, this.simge});
  final bool canli;

  /// Rota varken nokta yerine ulaşım simgesi (yürüyen, bisiklet, scooter).
  final IconData? simge;

  @override
  State<NabizNokta> createState() => _NabizNoktaState();
}

class _NabizNoktaState extends State<NabizNokta>
    with SingleTickerProviderStateMixin {
  late final _kontrol = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Telefonda "animasyonları kaldır" açıksa nabız durur, nokta sabit kalır.
    final dur = MediaQuery.disableAnimationsOf(context);
    if (widget.canli && !dur) {
      if (!_kontrol.isAnimating) _kontrol.repeat();
    } else {
      _kontrol.stop();
    }
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _kontrol,
      builder: (context, _) {
        final t = widget.canli && _kontrol.isAnimating ? _kontrol.value : 0.45;
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 16 + 40 * t,
              height: 16 + 40 * t,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MolaRenk.zumrut.withValues(alpha: 0.35 * (1 - t)),
              ),
            ),
            if (widget.simge == null)
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: MolaRenk.zumrut,
                  border: Border.all(color: MolaRenk.metin, width: 3),
                  boxShadow: [
                    BoxShadow(color: MolaRenk.zumrut, blurRadius: 10),
                  ],
                ),
              )
            else
              CustomPaint(
                size: const Size.square(28),
                painter: const _DaireBoyayici(),
                child: SizedBox.square(
                  dimension: 28,
                  child: Icon(
                    widget.simge,
                    key: const ValueKey('konum-simgesi'),
                    size: 19,
                    color: konumFiguruRengi,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _DaireBoyayici extends CustomPainter {
  const _DaireBoyayici();

  @override
  void paint(Canvas c, Size boyut) =>
      konumDairesiCiz(c, boyut.center(Offset.zero), boyut.width / 2);

  @override
  bool shouldRepaint(_DaireBoyayici eski) => false;
}

/// "MOLA" yazısı: altın, geniş aralıklı, tırnaklı.
class MolaAmblemi extends StatelessWidget {
  const MolaAmblemi({super.key, this.boyut = 26});
  final double boyut;

  @override
  Widget build(BuildContext context) {
    return Text(
      'MOLA',
      style: TextStyle(
        fontFamily: molaBaslikYazisi,
        fontFamilyFallback: molaYaziYedegi,
        fontWeight: FontWeight.w700,
        fontSize: boyut,
        letterSpacing: boyut * 0.28,
        color: MolaRenk.altin,
      ),
    );
  }
}

/// MOLA Kültür Puanı rozeti (10 üzerinden).
class PuanRozeti extends StatelessWidget {
  const PuanRozeti({super.key, required this.puan});
  final int puan;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MolaRenk.altin),
        color: MolaRenk.altin.withValues(alpha: 0.12),
      ),
      child: Semantics(
        label: ceviri.molaKulturPuani10Uzerinden0(puan),
        excludeSemantics: true,
        child: AltinYazi(
          ceviri.mola010(puan),
          stil: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

/// Görsel gelene kadar üst alanı dolduran süs: türünün renginden gece
/// zümrüdüne inen ışık, ortada ince altın çerçeveli madalyon.
class TurKahramani extends StatelessWidget {
  const TurKahramani({super.key, required this.tur});
  final MekanTuru tur;

  @override
  Widget build(BuildContext context) {
    final renk = turRengi(tur);
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.2),
              radius: 1.1,
              colors: [Color.lerp(renk, MolaRenk.zemin, 0.55)!, MolaRenk.zemin],
            ),
          ),
        ),
        // Sağ alttan vuran ılık bakır ışık.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0.9, 0.9),
              radius: 0.9,
              colors: [
                MolaRenk.bakir.withValues(alpha: 0.28),
                MolaRenk.bakir.withValues(alpha: 0),
              ],
            ),
          ),
        ),
        const GirihDeseni(),
        Center(
          child: Container(
            width: 132,
            height: 132,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: MolaRenk.altin.withValues(alpha: 0.8),
                width: 1.5,
              ),
            ),
            child: Center(
              child: Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: MolaRenk.zemin.withValues(alpha: 0.55),
                  border: Border.all(
                    color: MolaRenk.altin.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(turIkonu(tur), size: 54, color: MolaRenk.altin),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// İnce altın çizgili sekiz köşeli yıldız deseni (Selçuklu, Osmanlı
/// süslemesinden). Arka planlara doku verir; çok soluk çizilir.
class GirihDeseni extends StatelessWidget {
  const GirihDeseni({super.key, this.aralik = 64, this.saydamlik = 0.13});

  final double aralik;
  final double saydamlik;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _GirihBoyayici(
          aralik,
          MolaRenk.altin.withValues(alpha: saydamlik),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _GirihBoyayici extends CustomPainter {
  _GirihBoyayici(this.aralik, this.renk);
  final double aralik;
  final Color renk;

  @override
  void paint(Canvas canvas, Size size) {
    // Desen kutunun kenarında kesilir; dışarı taşmaz.
    canvas.clipRect(Offset.zero & size);
    final kalem = Paint()
      ..color = renk
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final r = aralik * 0.36;
    for (var y = 0.0; y < size.height + aralik; y += aralik) {
      for (var x = 0.0; x < size.width + aralik; x += aralik) {
        final m = Offset(x, y);
        // İki kare: biri düz, biri 45° dönük; üst üste sekiz köşeli yıldız.
        canvas.drawRect(
          Rect.fromCenter(center: m, width: r * 2, height: r * 2),
          kalem,
        );
        final elmas = Path()
          ..moveTo(m.dx, m.dy - r * 1.414)
          ..lineTo(m.dx + r * 1.414, m.dy)
          ..lineTo(m.dx, m.dy + r * 1.414)
          ..lineTo(m.dx - r * 1.414, m.dy)
          ..close();
        canvas.drawPath(elmas, kalem);
        // Yıldızları birbirine bağlayan çizgiler.
        canvas.drawLine(
          Offset(x + r * 1.414, y),
          Offset(x + aralik - r * 1.414, y),
          kalem,
        );
        canvas.drawLine(
          Offset(x, y + r * 1.414),
          Offset(x, y + aralik - r * 1.414),
          kalem,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_GirihBoyayici eski) =>
      eski.aralik != aralik || eski.renk != renk;
}

/// Kapalı bir yerin panelde ve detayda görünen uyarısı.
class KapaliUyarisi extends StatelessWidget {
  const KapaliUyarisi({super.key, required this.mekan});

  final Mekan mekan;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final neden = mekan.kapaliNedeniYazisi;
    return Container(
      key: const ValueKey('kapali-uyarisi'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: MolaRenk.mercan.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MolaRenk.mercan.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            mekan.tehlikeli ? Icons.warning_amber_rounded : Icons.lock_clock,
            size: 20,
            color: MolaRenk.mercan,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mekan.tehlikeli
                      ? ceviri.girmeHayatiTehlikeVar
                      : ceviri.suAnZiyareteKapali,
                  style: yazi.titleSmall?.copyWith(
                    color: MolaRenk.mercan,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  neden ?? ceviri.nedeniBilinmiyor,
                  style: yazi.bodyMedium?.copyWith(color: MolaRenk.metin),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Pencere açıkken yazı alanlarını tutar, kapanınca kendisi temizler.
class DenetimliPencere extends StatefulWidget {
  const DenetimliPencere({super.key, required this.ilkler, required this.kur});

  /// Her alanın ilk yazısı; alan sayısı da bu kadardır.
  final List<String> ilkler;
  final Widget Function(BuildContext, List<TextEditingController>) kur;

  @override
  State<DenetimliPencere> createState() => _DenetimliPencereState();
}

class _DenetimliPencereState extends State<DenetimliPencere> {
  late final _denetimler = [
    for (final t in widget.ilkler) TextEditingController(text: t),
  ];

  @override
  void dispose() {
    for (final d in _denetimler) {
      d.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.kur(context, _denetimler);
}

/// Önizleme ve testte ağa çıkmadan gösterilen yer fotoğrafı ve resmi;
/// "O zaman ve şimdi" sürgüsü de bunları kullanır.
MekanFotografi? get onizlemeYerFotografi =>
    MekanFotografKutusu.onizlemeFotografi;
ImageProvider? get onizlemeYerResmi => MekanFotografKutusu.onizlemeResmi;

/// Fotoğrafın üstüne yazılan kısa yazı: sahibinin adı ve lisansı, "Şimdi",
/// "Ayın kapağı". Fotoğraf ne kadar açık renkli olursa olsun okunsun diye
/// koyu bir şeridin üstünde durur; gece ve gündüz görünümünde aynıdır.
class FotografYazisi extends StatelessWidget {
  const FotografYazisi(this.yazi, {super.key, this.boyut = 12, this.kalinlik})
    : satir = 1,
      yon = null;

  /// Fotoğrafı çekenin adı, lisansı ve kaynağı. Dar ekranda ve büyük yazıda
  /// alt satıra iner; Latin harfli olduğu için Arapçada da soldan yazılır.
  const FotografYazisi.kunye(this.yazi, {super.key})
    : boyut = 10.5,
      kalinlik = null,
      satir = 3,
      yon = TextDirection.ltr;

  /// Şerit bembeyaz fotoğrafta bile yazıyla en az 7:1 karşıtlık bırakır.
  static const Color serit = Color(0xB3000000);
  static const Color yaziRengi = Color(0xFFFFFFFF);

  final String yazi;
  final double boyut;
  final FontWeight? kalinlik;
  final int satir;
  final TextDirection? yon;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: serit,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      child: Text(
        yazi,
        maxLines: satir,
        overflow: TextOverflow.ellipsis,
        textDirection: yon,
        style: TextStyle(
          fontSize: boyut,
          height: 1.25,
          fontWeight: kalinlik,
          color: yaziRengi,
        ),
      ),
    ),
  );
}

/// [yazi] bu genişliğe, en çok [satir] satırda ve hiçbir sözcüğü bölünmeden
/// sığar mı? Kişinin yazı boyutu ayarı hesaba katılır.
bool yaziSigar(
  BuildContext context,
  String yazi,
  double genislik, {
  TextStyle? stil,
  int satir = 2,
}) {
  if (genislik <= 0) return false;
  final olcen = TextPainter(
    text: TextSpan(
      text: yazi,
      style: DefaultTextStyle.of(context).style.merge(stil),
    ),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: satir,
  )..layout(maxWidth: genislik);
  final sigar = !olcen.didExceedMaxLines && olcen.minIntrinsicWidth <= genislik;
  olcen.dispose();
  return sigar;
}

/// Yan yana iki düğme. Yazılardan biri kendi yarısına iki satırda da
/// sığmazsa (küçük telefon, büyük yazı) düğmeler alt alta geçer; yazı
/// kesilmez, sözcük ortadan bölünmez.
class DugmeCifti extends StatelessWidget {
  const DugmeCifti({
    super.key,
    required this.yazilar,
    required this.ilk,
    required this.ikinci,
    this.ara = 10,
  });

  /// İki düğmenin yazıları; yalnız ölçmek için.
  final (String, String) yazilar;
  final Widget ilk;
  final Widget ikinci;
  final double ara;

  /// Düğmenin yazı dışındaki eni: kenar boşlukları, simge ve arası.
  static const double _pay = 66;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final stil =
        tema.filledButtonTheme.style?.textStyle?.resolve(const {}) ??
        tema.textTheme.labelLarge;
    return LayoutBuilder(
      builder: (context, k) {
        final en = (k.maxWidth - ara) / 2 - _pay;
        final yanYana =
            yaziSigar(context, yazilar.$1, en, stil: stil) &&
            yaziSigar(context, yazilar.$2, en, stil: stil);
        if (yanYana) {
          return Row(
            children: [
              Expanded(child: ilk),
              SizedBox(width: ara),
              Expanded(child: ikinci),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [ilk, const SizedBox(height: 8), ikinci],
        );
      },
    );
  }
}

/// Fotoğrafın üstünde duran geri düğmesi: açık renkli fotoğrafta da seçilsin
/// diye ok, [FotografYazisi] ile aynı koyulukta bir yuvarlağın içindedir.
class FotografGeriDugmesi extends StatelessWidget {
  const FotografGeriDugmesi({super.key});

  /// Geri gidilecek sayfa yoksa düğme de yoktur.
  static Widget? varsa(BuildContext context) =>
      (ModalRoute.canPopOf(context) ?? false)
      ? const FotografGeriDugmesi()
      : null;

  @override
  Widget build(BuildContext context) => Center(
    child: BackButton(
      style: IconButton.styleFrom(
        foregroundColor: FotografYazisi.yaziRengi,
        backgroundColor: FotografYazisi.serit,
        fixedSize: const Size.square(40),
        minimumSize: const Size.square(40),
        padding: EdgeInsets.zero,
        // Görünen yuvarlak 40, dokunma alanı 48 piksel.
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    ),
  );
}

/// Fotoğrafın üstündeki yazıyı Stack içinde yerine koyar; sayfanın
/// düğmeleriyle ve başlığıyla çakışmayacak köşeyi o sayfa seçer.
typedef FotografYazisiYeri = Widget Function(Widget yazi);

/// Fotoğrafı ve sahibinin yazısını birlikte yerleştirir. Verilirse yazı
/// fotoğrafın üstüne konmaz; fotoğraf henüz yoksa yazı boştur.
typedef FotografDuzeni = Widget Function(Widget resim, String? yazi);

/// Tarihî ve kültürel bir yerin Wikimedia fotoğrafı, altında yazarı ve
/// lisansıyla. Fotoğraf yoksa ya da yüklenemezse [yedek] görünür.
class MekanFotografKutusu extends StatelessWidget {
  const MekanFotografKutusu({
    super.key,
    required this.mekan,
    this.yedek = const SizedBox.shrink(),
    this.dolgu = false,
    this.yukseklik = 170,
    this.yaziYeri = altSagYazi,
    this.duzen,
    this.karanlikGolge = false,
  });

  final Mekan mekan;
  final Widget yedek;

  /// Fotoğrafı çekenin adının duracağı yer.
  final FotografYazisiYeri yaziYeri;

  /// Yazıyı fotoğrafın dışına alan yerleşim; [yaziYeri] yerine geçer.
  final FotografDuzeni? duzen;

  static Widget altSagYazi(Widget yazi) => PositionedDirectional(
    start: 8,
    end: 8,
    bottom: 6,
    child: Align(alignment: AlignmentDirectional.bottomEnd, child: yazi),
  );

  /// Alt karartma geçişi gündüz modunda da koyu lacivert kalır (açık yazı için).
  final bool karanlikGolge;

  /// Üst alanın tamamını kaplar (detay ekranının başlığı gibi).
  final bool dolgu;
  final double yukseklik;

  /// Önizleme görüntüleri için: ağa çıkmadan gösterilecek fotoğraf.
  @visibleForTesting
  static MekanFotografi? onizlemeFotografi;
  @visibleForTesting
  static ImageProvider? onizlemeResmi;

  @override
  Widget build(BuildContext context) {
    final onizleme = onizlemeFotografi;
    final servis = FotoServisi.ortak;
    final fotografsiz = duzen?.call(yedek, null) ?? yedek;
    // İşletmelerin fotoğrafı izinleri olmadan gösterilmez.
    if (mekan.tur.isletmeMi) return fotografsiz;
    if (onizleme == null && !servis.varMi(mekan)) return fotografsiz;
    return FutureBuilder<MekanFotografi?>(
      future: onizleme != null ? Future.value(onizleme) : servis.getir(mekan),
      initialData: onizleme,
      builder: (context, durum) {
        final foto = durum.data;
        if (foto == null) return fotografsiz;
        final resim = Image(
          image:
              onizlemeResmi ??
              ResizeImage.resizeIfNeeded(
                1080,
                null,
                NetworkImage(
                  foto.adres,
                  headers: const {'User-Agent': wikimediaKimligi},
                  // Web'de izin başlığı olmayan sunucunun resmi de görünsün.
                  webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                ),
              ),
          fit: BoxFit.cover,
          width: double.infinity,
          height: dolgu ? double.infinity : yukseklik,
          semanticLabel: mekan.ad,
          frameBuilder: (context, child, kare, hemen) => AnimatedOpacity(
            opacity: kare == null ? 0 : 1,
            duration: const Duration(milliseconds: 400),
            child: child,
          ),
          errorBuilder: (_, _, _) => yedek,
        );
        final golge = Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0x00000000),
                    (karanlikGolge ? GeceRenk.zemin : MolaRenk.zemin)
                        .withValues(alpha: dolgu ? 0.85 : 0.55),
                  ],
                  stops: const [0.45, 1],
                ),
              ),
            ),
          ),
        );
        final d = duzen;
        final icerik = Stack(
          fit: dolgu ? StackFit.expand : StackFit.loose,
          children: [
            if (dolgu) Positioned.fill(child: yedek),
            resim,
            // Gölge üstteki yazı içindir; üstü boş fotoğraf kararmaz.
            if (d == null) ...[
              golge,
              yaziYeri(FotografYazisi.kunye(foto.kunye)),
            ],
          ],
        );
        if (d != null) return d(icerik, ceviri.fotograf0(foto.kunye));
        if (dolgu) return icerik;
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(height: yukseklik, child: icerik),
          ),
        );
      },
    );
  }
}

/// Pencerelerin ve sayfaların zeminindeki ızgaralı desen.
///
/// Desen üstte belirgindir, sol üstten hafif bakır bir ışık alır ve
/// sayfanın sonuna doğru yavaş yavaş silikleşerek kaybolur; yazının
/// arkasında okumayı zorlaştırmaz. Haritaya konmaz.
class DesenliUst extends StatelessWidget {
  const DesenliUst({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(decoration: BoxDecoration(gradient: zeminGecisi)),
        ),
        Positioned.fill(
          key: const ValueKey('desenli-ust'),
          // Üstteki içerik kıpırdadıkça desen yeniden çizilmesin.
          child: RepaintBoundary(
            child: IgnorePointer(
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (r) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFFFFF),
                    Color(0x99FFFFFF),
                    Color(0x33FFFFFF),
                    Color(0x00FFFFFF),
                  ],
                  stops: [0, 0.3, 0.65, 1],
                ).createShader(r),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(-0.9, -1),
                          radius: 1.3,
                          colors: [
                            MolaRenk.bakir.withValues(alpha: 0.16),
                            MolaRenk.bakir.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                    // Sağdan hafif çam yeşili ışık; logodaki kuşların
                    // arkasındaki geçişli yeşil gibi.
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(1, -0.2),
                          radius: 1.1,
                          colors: [
                            MolaRenk.camParlak.withValues(alpha: 0.45),
                            MolaRenk.cam.withValues(alpha: 0.15),
                            MolaRenk.cam.withValues(alpha: 0),
                          ],
                          stops: const [0, 0.5, 1],
                        ),
                      ),
                    ),
                    const GirihDeseni(aralik: 56, saydamlik: 0.2),
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

/// Üstü ızgaralı desenli sayfa; [Scaffold] yerine kullanılır.
class DesenliSayfa extends StatelessWidget {
  const DesenliSayfa({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    // Desen ve geçişli zemin başlık çubuğunun arkasından başlar; çubuk
    // saydam olur, sayfada ek bir çizgi kalmaz.
    final tema = Theme.of(context);
    return DesenliUst(
      child: Theme(
        data: tema.copyWith(
          appBarTheme: tema.appBarTheme.copyWith(
            backgroundColor: const Color(0x00000000),
            surfaceTintColor: const Color(0x00000000),
            scrolledUnderElevation: 0,
          ),
        ),
        child: Scaffold(
          appBar: appBar,
          backgroundColor: backgroundColor ?? const Color(0x00000000),
          floatingActionButton: floatingActionButton,
          bottomNavigationBar: bottomNavigationBar,
          body: body,
        ),
      ),
    );
  }
}

/// Logodaki gibi üç boyutlu, parlak altın yazı: altında koyu bir gölge,
/// üstünde ışıktan bakıra inen altın.
class AltinYazi extends StatelessWidget {
  const AltinYazi(this.yazi, {super.key, this.stil, this.metinAnahtari});

  final String yazi;
  final TextStyle? stil;
  final Key? metinAnahtari;

  @override
  Widget build(BuildContext context) {
    final s = DefaultTextStyle.of(context).style.merge(stil);
    // Gündüzün açık zemininde parlak altın okunmaz; koyu bakır yazılır.
    if (etkinPalet.gunduz) {
      return Text(
        yazi,
        key: metinAnahtari,
        style: s.copyWith(color: MolaRenk.altin),
      );
    }
    return Stack(
      children: [
        // Gölge katmanı: yazı yüzeyden kabarık dursun. Büyük yazı ayarında
        // ön yazıyla aynı büyür; ekran okuyucu yalnız ön yazıyı okur.
        Transform.translate(
          offset: const Offset(0, 1.6),
          child: ExcludeSemantics(
            child: RichText(
              textScaler: MediaQuery.textScalerOf(context),
              textAlign:
                  DefaultTextStyle.of(context).textAlign ?? TextAlign.start,
              softWrap: DefaultTextStyle.of(context).softWrap,
              overflow: DefaultTextStyle.of(context).overflow,
              maxLines: DefaultTextStyle.of(context).maxLines,
              text: TextSpan(
                text: yazi,
                style: s.copyWith(
                  color: const Color(0xE6000000),
                  shadows: const [
                    Shadow(color: Color(0x99000000), blurRadius: 4),
                  ],
                ),
              ),
            ),
          ),
        ),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (r) => altinMetal.createShader(r),
          child: Text(
            yazi,
            key: metinAnahtari,
            style: s.copyWith(color: const Color(0xFFFFFFFF)),
          ),
        ),
      ],
    );
  }
}

/// Kabarık ikon: ışık sol üstten vurur, kenarlar alta doğru gölgeye
/// kıvrılır, ortası öne çıkar; ikon kendi renginde hafifçe parlar.
class KabarikIkon extends StatelessWidget {
  const KabarikIkon({
    super.key,
    required this.ikon,
    required this.renk,
    this.boyut = 34,
    this.yuvarlak = false,
    this.altin = false,
    this.secili = false,
  });

  final IconData ikon;
  final Color renk;
  final double boyut;
  final bool yuvarlak;

  /// Tamamlanmış bir şey için sıcak, altın tonlu zemin.
  final bool altin;

  /// Seçiliyken altın kenar.
  final bool secili;

  @override
  Widget build(BuildContext context) {
    final r = yuvarlak ? boyut / 2 : boyut * 0.32;
    return Container(
      width: boyut,
      height: boyut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          // Gündüzde kabarık düğme açık parşömenden.
          colors: switch ((altin, etkinPalet.gunduz)) {
            (true, false) => const [Color(0xFF5A4528), Color(0xFF2A1F12)],
            (false, false) => const [Color(0xFF2C3F6E), Color(0xFF141F3C)],
            (true, true) => const [Color(0xFFFBEBCB), Color(0xFFE8CF9E)],
            (false, true) => const [Color(0xFFFFFDF7), Color(0xFFE6DAC2)],
          },
        ),
        border: secili
            ? Border.all(color: MolaRenk.altinParlak, width: 1.5)
            : null,
        boxShadow: [
          BoxShadow(
            color: etkinPalet.gunduz
                ? const Color(0x33503A1A)
                : const Color(0x88000000),
            offset: const Offset(2, 3),
            blurRadius: 6,
          ),
          const BoxShadow(
            color: Color(0x0FFFFFFF),
            offset: Offset(-1, -1),
            blurRadius: 3,
          ),
        ],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(r),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x22FFFFFF), Color(0x00FFFFFF), Color(0x33000000)],
          stops: [0, 0.45, 1],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        ikon,
        size: boyut * 0.58,
        color: renk,
        shadows: etkinPalet.gunduz
            ? [Shadow(color: renk.withValues(alpha: 0.25), blurRadius: 4)]
            : [
                const Shadow(color: Color(0x99000000), offset: Offset(0, 1)),
                Shadow(color: renk.withValues(alpha: 0.55), blurRadius: 6),
              ],
      ),
    );
  }
}
