import 'dart:ui' as ui;
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Haritanın altındaki dalga biçimli bant: solda Rotam, ortada yükselen
/// yerde Şehrin nabzı, sağda Konumum (Müslüm, 27 Aralık 2026: "banner bir
/// dalga gibi olur, dalganın yüksek yeri şehrin nabzı olur"). Bant
/// ekranın dibine oturur ve telefonun alt çubuğunun arkasına uzanır, arada
/// boşluk kalmaz ("hiç boşluk kalmasına gerek yok"). Mapbox'ın logosu ve
/// (i) düğmesi bandın hemen üstünde durur.
/// Bandın üst kenarının biçimi. [koseAlcak] Müslüm'ün 27 Aralık'ta
/// gördüğü son hâl; ötekiler ona alternatif denemeler.
enum BantBicimi {
  koseAlcak,
  cemberli,
  kenaraDayali,
  sifirdan,
  serbest,
  tepe,
  damla,
}

/// Bandın yüzeyi. [saydam]: arkasındaki harita bulanık görünür.
/// [desenli]: sayfalardaki gibi koyu, ince altın yıldız desenli.
/// [saydamDesenli]: ikisi birden.
enum BantYuzeyi { saydam, desenli, saydamDesenli }

class AltBant extends StatelessWidget {
  const AltBant({
    super.key,
    required this.rotamAc,
    required this.rotamSayisi,
    required this.konumAc,
    required this.konumIpucu,
    required this.konumIkonu,
    required this.konumVurgulu,
    this.kure,
    this.listelerAc,
    this.defterAc,
    this.kureCapi = 56,
    this.altDolgu = 0,
    this.bicim = BantBicimi.koseAlcak,
    this.kalin = false,
    this.yuzey = BantYuzeyi.saydam,
    this.kucuk = false,
  });

  final VoidCallback rotamAc;
  final int rotamSayisi;
  final VoidCallback konumAc;
  final String konumIpucu;
  final IconData konumIkonu;

  /// Yol tarifinde harita serbest kaldıysa Konumum düğmesi öne çıkar.
  final bool konumVurgulu;

  /// Şehrin nabzı küresi; yoksa bant düz kalır.
  final Widget? kure;

  /// Dört simgeli bant (Müslüm, 28 Aralık 2026): solda Rotam ve
  /// Listelerim, sağda Şehir defterim ve Konumum.
  final VoidCallback? listelerAc;
  final VoidCallback? defterAc;
  final double kureCapi;

  /// Telefonun alt çubuğu kadar boşluk: bant onun arkasına da uzanır.
  final double altDolgu;

  /// Üst kenarın biçimi.
  final BantBicimi bicim;

  /// Kalın bant: önceki boy (62 dp), büyük simge ve yazı. Deneme için.
  final bool kalin;

  /// Bandın yüzeyi.
  final BantYuzeyi yuzey;

  /// Küçük bant: aynı biçim, orantılı olarak daha az yer kaplar (Müslüm:
  /// "daha az yer kaplamasını sağlayabilirsek eğer yapısını bozmadan").
  final bool kucuk;

  double get _yukseklik => kucuk
      ? kucukYukseklik
      : kalin
      ? 62
      : bicim == BantBicimi.cemberli
      ? 40
      : yukseklik;

  bool get _cemberli => bicim == BantBicimi.cemberli && !kalin;

  static const double yukseklik = 50;

  /// Uygulamadaki küçük bandın yüksekliği (Müslüm, 27 Aralık: yarı saydam,
  /// küçük düzen, yazılar telefonun çubuğuna yaslı).
  static const double kucukYukseklik = 38;

  @override
  Widget build(BuildContext context) {
    final tumsek = kure == null
        ? 0.0
        : kucuk
        // Kürenin üst kenarı dalganın tepesine değer (Müslüm: "Küreyi de
        // banner ın dalga çizgisine temas ettirebilirsin").
        ? kureCapi - _yukseklik
        : _cemberli
        // Küre telefonun çubuğuna değer, üstü bandın çizgisi olur.
        ? kureCapi - _yukseklik + 2
        : kureCapi *
              (kalin
                  ? 0.42
                  : bicim == BantBicimi.koseAlcak ||
                        bicim == BantBicimi.kenaraDayali ||
                        bicim == BantBicimi.sifirdan
                  ? 0.36
                  : 0.55);
    final saydam = yuzey != BantYuzeyi.desenli;
    final desen = yuzey != BantYuzeyi.saydam;
    final boya = _DalgaPainter(
      saydam: saydam,
      bicim: bicim,
      tumsek: tumsek,
      altDolgu: altDolgu,
      genislik: kure == null ? 0 : kureCapi + 56,
    );
    return SizedBox(
      key: const ValueKey('alt-bant'),
      height: _yukseklik + tumsek + altDolgu,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipPath(
              clipper: _BantKirpici(boya),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (saydam)
                    BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: CustomPaint(painter: boya),
                    )
                  else
                    CustomPaint(painter: boya),
                  if (desen) const GirihDeseni(aralik: 40, saydamlik: 0.16),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: altDolgu,
            height: _yukseklik,
            child: Row(
              // Çemberli biçimde yazılar telefonun alt çubuğuna yakın durur.
              // Küçük bantta yazılar telefonun çubuğuna yaslanır (Müslüm:
              // "tlf un kendi banner ile bizim yazı ve ikonlar arasında biraz
              // boşluk var o boşluk olmasa biraz avantaj sağlarız").
              crossAxisAlignment: _cemberli || kucuk
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _BantDugmesi(
                    kalin: kalin,
                    dibe: _cemberli,
                    kucuk: kucuk,
                    anahtar: ValueKey(rotamSayisi > 0 ? 'rotam' : 'bant-rotam'),
                    ikon: Icons.route,
                    renk: MolaRenk.altin,
                    rozet: rotamSayisi,
                    yazi: rotamSayisi > 0
                        ? dil('Rotam · $rotamSayisi', 'My route · $rotamSayisi')
                        : dil('Rotam', 'My route'),
                    onTap: rotamAc,
                  ),
                ),
                if (listelerAc case final ac?)
                  Expanded(
                    child: _BantDugmesi(
                      kalin: kalin,
                      dibe: _cemberli,
                      kucuk: kucuk,
                      anahtar: const ValueKey('bant-listelerim'),
                      ikon: Icons.favorite_border,
                      renk: MolaRenk.mercan,
                      yazi: dil('Listelerim', 'My lists'),
                      ipucu: dil(
                        'Listelerim: Sevdiklerim ve Gideceklerim',
                        'My lists: favourites and to-go',
                      ),
                      onTap: ac,
                    ),
                  ),
                SizedBox(width: kure == null ? 0 : kureCapi + 24),
                if (defterAc case final ac?)
                  Expanded(
                    child: _BantDugmesi(
                      kalin: kalin,
                      dibe: _cemberli,
                      kucuk: kucuk,
                      anahtar: const ValueKey('bant-defter'),
                      ikon: Icons.menu_book_outlined,
                      renk: MolaRenk.bakir,
                      yazi: dil('Şehir defterim', 'My city notebook'),
                      onTap: ac,
                    ),
                  ),
                Expanded(
                  child: _BantDugmesi(
                    kalin: kalin,
                    dibe: _cemberli,
                    kucuk: kucuk,
                    anahtar: const ValueKey('bant-konum'),
                    ikon: konumIkonu,
                    renk: konumVurgulu ? MolaRenk.altin : MolaRenk.zumrut,
                    yazi: dil('Konumum', 'My location'),
                    ipucu: konumIpucu,
                    onTap: konumAc,
                  ),
                ),
              ],
            ),
          ),
          if (kure != null)
            // Çemberli biçimde kürenin altı telefonun alt çubuğuna değer
            // (Müslüm: "rotam konumum yazısı ve ikonun alt kısmı tlf un
            // bannerına tam temas ederse"); ötekilerde küre bandın üstünden
            // taşar.
            _cemberli
                ? Positioned(
                    bottom: altDolgu,
                    left: 0,
                    right: 0,
                    child: Center(child: kure),
                  )
                : Positioned(
                    // Kürenin çevresinde 6 dp parıltı payı var; küçük bantta
                    // görünen çemberin tepesi dalga çizgisine değsin.
                    top: kucuk ? -6 : -4,
                    left: 0,
                    right: 0,
                    child: Center(child: kure),
                  ),
        ],
      ),
    );
  }
}

class _BantDugmesi extends StatelessWidget {
  const _BantDugmesi({
    this.kucuk = false,
    this.kalin = false,
    this.dibe = false,
    required this.anahtar,
    required this.ikon,
    required this.renk,
    required this.yazi,
    required this.onTap,
    this.ipucu,
    this.rozet = 0,
  });

  /// Küçük bantta yazı yok; Rotam'daki durak sayısı simgenin köşesinde.
  final int rozet;
  final Key anahtar;
  final IconData ikon;
  final Color renk;
  final String yazi;
  final String? ipucu;
  final VoidCallback onTap;
  final bool kalin;

  /// Yazı telefonun alt çubuğuna değecek kadar aşağıda.
  final bool dibe;

  /// Küçük bantta simge ve yazı da küçük.
  final bool kucuk;

  @override
  Widget build(BuildContext context) {
    if (kucuk) {
      // Küçük bantta yazı yok, simge bir tık büyük (Müslüm: "Yazıları
      // kaldırabilirsin bence ve böylece ikonlar bir tık büyüyebilir").
      // Ekran okuyucu adı söyler; uzun basınca adı görünür.
      return Tooltip(
        message: ipucu ?? yazi,
        child: Semantics(
          button: true,
          label: yazi,
          excludeSemantics: true,
          child: InkWell(
            key: anahtar,
            onTap: onTap,
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 4),
              child: Center(
                child: Badge(
                  isLabelVisible: rozet > 0,
                  label: Text('$rozet'),
                  backgroundColor: MolaRenk.altin,
                  textColor: MolaRenk.yuzey,
                  child: Icon(ikon, color: renk, size: 26),
                ),
              ),
            ),
          ),
        ),
      );
    }
    final dugme = InkWell(
      key: anahtar,
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      // Bant sabit yükseklikte; çok büyük yazıda yazı bandı taşırmasın.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.15,
        child: Padding(
          padding: kucuk
              ? const EdgeInsets.only(bottom: 1)
              : EdgeInsets.symmetric(vertical: kalin ? 4 : (dibe ? 1 : 2)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, color: renk, size: kalin ? 24 : (kucuk ? 18 : 20)),
              SizedBox(height: kalin ? 2 : 1),
              Text(
                yazi,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: kalin ? 12 : (kucuk ? 10 : 11),
                  fontWeight: FontWeight.w600,
                  color: MolaRenk.metin,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return ipucu == null ? dugme : Tooltip(message: ipucu, child: dugme);
  }
}

/// Bandın yüzeyi: yuvarlak köşeli koyu şerit, ortası dalga gibi yükselir;
/// üst kenarında bakırdan altına ince bir çizgi.
class _DalgaPainter extends CustomPainter {
  _DalgaPainter({
    this.saydam = true,
    required this.tumsek,
    required this.genislik,
    this.bicim = BantBicimi.koseAlcak,
    this.altDolgu = 0,
  });

  final double altDolgu;

  /// Yarı saydam mı, sayfalardaki gibi koyu mu.
  final bool saydam;

  final BantBicimi bicim;

  final double tumsek;
  final double genislik;

  /// Çemberli: köşeler telefonun çubuğuna doğru biraz iner, ortada bandın
  /// çizgisi kürenin çemberinin kendisi olur (Müslüm: "bizim ikonun üst
  /// kısmı bannerın çizgisi olsun").
  Path _cemberli(Size s) {
    final w = s.width;
    final ust = tumsek;
    final orta = w / 2;
    const koseYari = 14.0;
    final koseY = ust + 10; // en köşede üst kenar
    final yanY = ust - 1; // düğmelerin üstünde
    final kureR = (genislik - 56) / 2;
    final cR = kureR + 1;
    final cY = s.height - altDolgu - kureR;
    const aci = 0.42; // çembere yapıştığı yer, yaklaşık 24 derece
    final ax = orta - cR * math.cos(aci);
    final ay = cY - cR * math.sin(aci);
    final tx = math.sin(aci); // çemberin o noktadaki teğeti
    final ty = -math.cos(aci);
    return Path()
      ..moveTo(0, s.height)
      ..lineTo(0, koseY + koseYari)
      ..quadraticBezierTo(0, koseY, koseYari, koseY)
      ..cubicTo(w * 0.09, koseY, w * 0.11, yanY, w * 0.18, yanY)
      ..cubicTo(w * 0.27, yanY, ax - tx * 20, ay - ty * 20, ax, ay)
      ..arcTo(
        Rect.fromCircle(center: Offset(orta, cY), radius: cR),
        math.pi + aci,
        math.pi - 2 * aci,
        false,
      )
      ..cubicTo(
        w - ax + tx * 20,
        ay - ty * 20,
        w - w * 0.27,
        yanY,
        w - w * 0.18,
        yanY,
      )
      ..cubicTo(w - w * 0.11, yanY, w - w * 0.09, koseY, w - koseYari, koseY)
      ..quadraticBezierTo(w, koseY, w, koseY + koseYari)
      ..lineTo(w, s.height);
  }

  /// Son hâlin köşeleri ekranın en altından, sıfırdan yükselir (Müslüm:
  /// "sağ ve sol köşeyi sıfırdan yükselterek getir").
  Path _sifirdan(Size s) {
    final w = s.width;
    final u = tumsek;
    final orta = w / 2;
    final yari = genislik / 2;
    final taban = s.height - altDolgu; // telefonun alt çubuğunun üstü
    final ustY = u + 5; // yükselişin vardığı yer
    final yukselis = w * 0.15;
    final yol = Path()
      ..moveTo(0, s.height)
      ..lineTo(0, taban)
      ..cubicTo(yukselis * 0.5, taban, yukselis * 0.45, ustY, yukselis, ustY)
      ..cubicTo(
        w * 0.28,
        ustY,
        orta - yari - 34,
        u - 2,
        orta - yari * 0.95,
        u * 0.42,
      )
      ..cubicTo(orta - yari * 0.55, 0, orta - yari * 0.25, 0, orta, 0)
      ..cubicTo(
        orta + yari * 0.25,
        0,
        orta + yari * 0.55,
        0,
        orta + yari * 0.95,
        u * 0.42,
      )
      ..cubicTo(orta + yari + 34, u - 2, w - w * 0.28, ustY, w - yukselis, ustY)
      ..cubicTo(w - yukselis * 0.45, ustY, w - yukselis * 0.5, taban, w, taban)
      ..lineTo(w, s.height);
    return yol;
  }

  /// Alternatif biçimler: köşede düz yer yok; sol yarı çizilir, sağ yarı
  /// onun aynası olur.
  Path _alternatif(Size s) {
    final w = s.width;
    final u = tumsek;
    final orta = w / 2;
    final yari = genislik / 2;
    const r = 18.0;
    final y0 = u + 8;
    final bas = Offset(r, y0 - 3);
    // Her parça: kontrol 1, kontrol 2, bitiş.
    // Kürenin merkezi (bant kutusunda, küre üstten 4 dp yukarıda durur).
    final kureR = (genislik - 56) / 2;
    final merkezY = -4 + kureR;
    final List<List<Offset>> sol = switch (bicim) {
      // Uzun, akışkan bir dalga: köşeden hemen yükselmeye başlar.
      BantBicimi.serbest => [
        [
          Offset(w * 0.12, y0 - 6),
          Offset(w * 0.25, u * 0.85),
          Offset(orta - yari * 1.25, u * 0.45),
        ],
        [
          Offset(orta - yari * 0.85, u * 0.05),
          Offset(orta - yari * 0.45, 0),
          Offset(orta, 0),
        ],
      ],
      // Baştan sona tek bir kubbe.
      BantBicimi.tepe => [
        [
          Offset(w * 0.12, u * 0.55),
          Offset(orta - yari * 0.9, 0),
          Offset(orta, 0),
        ],
      ],
      // Beşik: hafif bir yamaç, sonra küreyi saran yuvarlak bir yuva.
      _ => [
        [
          Offset(w * 0.2, y0 - 4),
          Offset(orta - kureR - 30, u + 2),
          Offset(orta - kureR - 12, merkezY + 4),
        ],
        [
          Offset(orta - kureR - 8, merkezY - kureR * 0.75),
          Offset(orta - kureR * 0.6, merkezY - kureR - 9),
          Offset(orta, merkezY - kureR - 9),
        ],
      ],
    };
    Offset ayna(Offset o) => Offset(w - o.dx, o.dy);
    final yol = Path()
      ..moveTo(0, s.height)
      ..lineTo(0, y0 + r)
      ..quadraticBezierTo(0, y0, bas.dx, bas.dy);
    for (final p in sol) {
      yol.cubicTo(p[0].dx, p[0].dy, p[1].dx, p[1].dy, p[2].dx, p[2].dy);
    }
    // Sağ yarı: parçalar ters sırayla, aynada.
    for (var i = sol.length - 1; i >= 0; i--) {
      final onceki = i == 0 ? bas : sol[i - 1][2];
      final a = ayna(sol[i][1]);
      final b = ayna(sol[i][0]);
      final son = ayna(onceki);
      yol.cubicTo(a.dx, a.dy, b.dx, b.dy, son.dx, son.dy);
    }
    yol
      ..quadraticBezierTo(w, y0, w, y0 + r)
      ..lineTo(w, s.height);
    return yol;
  }

  /// Bandın üst kenarı (alt kenar açık); dolgu, çizgi ve kırpma bunu kullanır.
  Path kenarYolu(Size s) {
    final ust = tumsek;
    final orta = s.width / 2;
    final yari = genislik / 2;
    // Üst kenar köşelerde en alçakta; oradan ortadaki küreye doğru tek bir
    // yumuşak eğriyle yükselir (Müslüm: "köşeler aşağıda olsun").
    final w = s.width;
    // Kenara dayalı yedekte köşe yuvarlanmaz: bant ekranın kenarına tam
    // dayanır, arada boşluk kalmaz (Müslüm: "ekranın köşeleri ile bannerın
    // köşesi arasında boşluk olmasın").
    final koseYari = bicim == BantBicimi.kenaraDayali ? 0.0 : 14.0;
    final altY = tumsek > 0 ? ust + 6 : ust; // köşelerde üst kenar
    final kenar = Path()..moveTo(0, s.height);
    kenar
      ..lineTo(0, altY + koseYari)
      ..quadraticBezierTo(0, altY, koseYari, altY);
    if (tumsek > 0) {
      kenar
        ..cubicTo(
          w * 0.24,
          altY - 1,
          orta - yari - 34,
          ust - 2,
          orta - yari * 0.95,
          ust * 0.42,
        )
        ..cubicTo(orta - yari * 0.55, 0, orta - yari * 0.25, 0, orta, 0)
        ..cubicTo(
          orta + yari * 0.25,
          0,
          orta + yari * 0.55,
          0,
          orta + yari * 0.95,
          ust * 0.42,
        )
        ..cubicTo(
          orta + yari + 34,
          ust - 2,
          w - w * 0.24,
          altY - 1,
          w - koseYari,
          altY,
        );
    } else {
      kenar.lineTo(w - koseYari, altY);
    }
    kenar
      ..quadraticBezierTo(w, altY, w, altY + koseYari)
      ..lineTo(w, s.height);
    if (bicim != BantBicimi.koseAlcak &&
        bicim != BantBicimi.kenaraDayali &&
        tumsek > 0) {
      kenar
        ..reset()
        ..addPath(switch (bicim) {
          BantBicimi.sifirdan => _sifirdan(s),
          BantBicimi.cemberli => _cemberli(s),
          _ => _alternatif(s),
        }, Offset.zero);
    }
    return kenar;
  }

  @override
  void paint(Canvas c, Size s) {
    final kenar = kenarYolu(s);
    final yol = Path.from(kenar)..close();
    // Bant yarı saydam: arkasındaki harita bulanık görünür (Müslüm:
    // "bannerı transparan yap"). Bulanıklığı bandın kendisi verir.
    c.drawPath(
      yol,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            MolaRenk.yuzey.withValues(alpha: saydam ? 0.55 : 0.96),
            MolaRenk.zemin.withValues(alpha: saydam ? 0.7 : 0.98),
          ],
        ).createShader(Offset.zero & s),
    );
    c.drawPath(
      kenar,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..shader = LinearGradient(
          colors: [
            MolaRenk.bakir.withValues(alpha: 0.35),
            MolaRenk.altin,
            MolaRenk.bakir.withValues(alpha: 0.35),
          ],
        ).createShader(Offset.zero & s),
    );
  }

  @override
  bool shouldRepaint(_DalgaPainter e) =>
      e.tumsek != tumsek ||
      e.genislik != genislik ||
      e.bicim != bicim ||
      e.altDolgu != altDolgu ||
      e.saydam != saydam;
}

/// Bulanıklık yalnız bandın içinde kalsın diye bandın biçimiyle kırpar.
class _BantKirpici extends CustomClipper<Path> {
  _BantKirpici(this.boya);
  final _DalgaPainter boya;

  @override
  Path getClip(Size size) => Path.from(boya.kenarYolu(size))..close();

  @override
  bool shouldReclip(_BantKirpici eski) => boya.shouldRepaint(eski.boya);
}
