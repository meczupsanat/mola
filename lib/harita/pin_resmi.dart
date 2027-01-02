import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../tema.dart';

/// Mapbox haritasına konan pin ve işaretlerin görünümü.
///
/// Mapbox pinleri Flutter bileşeni olarak değil, resim olarak çizer. Bu
/// sınıf uygulamadaki pinlerin aynısını bir tuvale çizip PNG verir; aynı
/// görünüm bir kez çizilir, anahtarıyla tekrar kullanılır.
class PinGorunumu {
  const PinGorunumu.mekan({
    required this.renk,
    required this.simge,
    this.secili = false,
    this.adet = 1,
    this.tamSayi = false,
    this.foto,
    this.fotoId,
  }) : tur = PinTuru.mekan,
       balonBaslik = null,
       balonMetin = null;

  /// Bulunduğun yer; [simge] ulaşım türü (yürüyen, bisikletli...).
  const PinGorunumu.konum({this.simge})
    : tur = PinTuru.konum,
      balonBaslik = null,
      balonMetin = null,
      renk = GeceRenk.zumrut,
      secili = false,
      adet = 1,
      tamSayi = false,
      foto = null,
      fotoId = null;

  /// Aranan adres ya da seçilen nokta gibi bakır renkli iğne.
  const PinGorunumu.igne({required this.simge})
    : tur = PinTuru.igne,
      balonBaslik = null,
      balonMetin = null,
      renk = GeceRenk.bakir,
      secili = false,
      adet = 1,
      tamSayi = false,
      foto = null,
      fotoId = null;

  /// Ulaşım, şarj ya da tuvalet: küçük, sade bir kare.
  const PinGorunumu.hizmet({required this.simge, required this.renk})
    : tur = PinTuru.hizmet,
      balonBaslik = null,
      balonMetin = null,
      secili = false,
      adet = 1,
      tamSayi = false,
      foto = null,
      fotoId = null;

  /// Şehrin nabzından anlık not balonu: üstte yerin adı, altında not,
  /// ucunda notun yerini gösteren parlak altın nokta. [acik] ise büyür ve
  /// notun tamamı görünür.
  const PinGorunumu.balon({
    required String this.balonBaslik,
    required String this.balonMetin,
    bool acik = false,
  }) : tur = PinTuru.balon,
       renk = GeceRenk.altin,
       simge = null,
       secili = acik,
       adet = 1,
       tamSayi = false,
       foto = null,
       fotoId = null;

  /// Rota seçerken yolun yanında duran ince süre şeridi: "12 dk · 1,1 km".
  /// Seçilmeyen yolda yalnız süre; seçili yolunki altın renklidir.
  const PinGorunumu.sure({
    required String this.balonBaslik,
    this.balonMetin,
    this.secili = false,
  }) : tur = PinTuru.sure,
       renk = GeceRenk.altin,
       simge = null,
       adet = 1,
       tamSayi = false,
       foto = null,
       fotoId = null;

  final PinTuru tur;
  final String? balonBaslik;
  final String? balonMetin;
  final Color renk;

  /// Pinler her görünümde gece renkleriyle çizilir: koyu pin zemininde
  /// parlak renk okunur.
  Color get _renk => geceKarsiligi(renk);
  final IconData? simge;
  final bool secili;
  final int adet;

  /// İlçe pininde sayı tam yazar ("36"). Öteki pinlerde 9'dan çoğu "9+"dır:
  /// yaklaştıkça değişen her sayı için resim baştan çizilmesin.
  final bool tamSayi;

  String get _adetYazisi => adet > 9 && !tamSayi ? '9+' : '$adet';

  /// Yerin küçük fotoğrafı; varsa simgenin yerine çizilir.
  final ui.Image? foto;

  /// Fotoğrafın ait olduğu yer; aynı görünüm tekrar çizilmesin diye
  /// anahtara girer.
  final String? fotoId;

  bool get _fotoluMu => foto != null && fotoId != null;

  /// Şarj noktası: kutusuz, yalnız şimşek.
  bool get _yalinMi =>
      tur == PinTuru.hizmet &&
      simge?.codePoint == Icons.electric_bolt.codePoint;

  String get anahtar => [
    'mola',
    tur.name,
    renk.toARGB32().toRadixString(16),
    simge?.codePoint ?? 0,
    if (secili) 's',
    if (adet > 1) _adetYazisi,
    if (_fotoluMu) 'f:$fotoId',
    if (tur == PinTuru.balon || tur == PinTuru.sure)
      '${Object.hash(balonBaslik, balonMetin)}',
  ].join('-');

  /// Mantıksal boyut (dp); resim [olcek] katı piksel olarak çizilir.
  Size get boyut => switch (tur) {
    // Tuval pinden biraz büyüktür: ışıltı, alt uç ve sayı rozeti kenardan
    // kesilmez, parmak rahat değer. Boş kenarı geniş tutulmaz; o kenar
    // yandaki grup adını gizletir ve haritaya boşuna yük olur.
    PinTuru.mekan =>
      _fotoluMu
          ? (secili ? const Size(92, 84) : const Size(70, 62))
          : (secili ? const Size(76, 70) : const Size(58, 50)),
    PinTuru.konum => simge == null ? const Size(48, 48) : const Size(38, 38),
    PinTuru.igne => const Size(44, 44),
    PinTuru.hizmet => _yalinMi ? const Size(28, 28) : const Size(30, 30),
    PinTuru.balon => _balonDuzeni().boyut,
    PinTuru.sure => _sureDuzeni().boyut,
  };

  static const _balonUc = 18.0;

  ({Size boyut, TextPainter baslik, TextPainter metin}) _balonDuzeni() {
    final enGenis = secili ? 220.0 : 160.0;
    final baslik = TextPainter(
      text: TextSpan(
        text: buyukHarf(balonBaslik ?? ''),
        style: TextStyle(
          color: GeceRenk.altin,
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
        ),
      ),
      maxLines: 1,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: enGenis);
    final metin = TextPainter(
      text: TextSpan(
        text: balonMetin ?? '',
        style: TextStyle(
          color: const Color(0xFFFBF4EA),
          fontSize: secili ? 13 : 11,
          height: 1.25,
        ),
      ),
      maxLines: secili ? 8 : 3,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: enGenis);
    final w = (baslik.width > metin.width ? baslik.width : metin.width) + 18;
    final h = baslik.height + metin.height + 14;
    return (
      boyut: Size(w < 60 ? 60 : w, h + _balonUc),
      baslik: baslik,
      metin: metin,
    );
  }

  /// Şeridin altındaki uç çizgiye değer; şerit yolun üstünde kalır.
  static const _sureUc = 9.0;

  /// Tek sıra, ince şerit: "13 dk · 902 m". Seçilmeyen yolda yalnız süre
  /// yazar (Müslüm, 1 Ocak 2027: iki satırlık kutular yolu kapatıyordu).
  ({Size boyut, TextPainter yazi}) _sureDuzeni() {
    final metin = [
      balonBaslik ?? '',
      if ((balonMetin ?? '').isNotEmpty) balonMetin!,
    ].join(' · ');
    final yazi = TextPainter(
      text: TextSpan(
        text: metin,
        style: TextStyle(
          fontFamily: molaGovdeYazisi,
          fontFamilyFallback: molaYaziYedegi,
          color: secili ? const Color(0xFF1A1208) : GeceRenk.metin,
          fontSize: 12.5,
          height: 1.2,
          fontWeight: secili ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      maxLines: 1,
      ellipsis: '…',
      textDirection: metin.contains(RegExp('[\u0600-\u06FF]'))
          ? TextDirection.rtl
          : TextDirection.ltr,
    )..layout(maxWidth: 190);
    return (
      boyut: Size(yazi.width + 16, yazi.height + 6 + _sureUc),
      yazi: yazi,
    );
  }

  void _sureCiz(Canvas c) {
    final d = _sureDuzeni();
    final w = d.boyut.width;
    final h = d.boyut.height - _sureUc;
    final sekil = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(1, 1, w - 2, h - 1),
          Radius.circular(h / 2),
        ),
      );
    final uc = Path()
      ..moveTo(w / 2 - 4, h - 1)
      ..lineTo(w / 2, h + _sureUc - 1)
      ..lineTo(w / 2 + 4, h - 1)
      ..close();
    final tam = Path.combine(PathOperation.union, sekil, uc);
    c.drawPath(
      tam,
      Paint()..color = secili ? GeceRenk.altinParlak : GeceRenk.zemin,
    );
    c.drawPath(
      tam,
      Paint()
        ..color = secili
            ? GeceRenk.zemin
            : GeceRenk.altin.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    d.yazi.paint(c, Offset((w - d.yazi.width) / 2, 3.5));
  }

  void _balonCiz(Canvas c) {
    final d = _balonDuzeni();
    final w = d.boyut.width;
    final h = d.boyut.height - _balonUc;
    final kutu = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.5, 0.5, w - 1, h - 1),
      const Radius.circular(11),
    );
    final orta = w / 2;
    final kuyruk = Path()
      ..moveTo(orta - 6, h - 1)
      ..lineTo(orta, h + 6)
      ..lineTo(orta + 6, h - 1)
      ..close();
    final zemin = Paint()
      ..shader = ui.Gradient.linear(Offset.zero, Offset(w, h), const [
        Color(0xF02A3D6A),
        Color(0xF03B2F45),
      ]);
    c.drawPath(
      Path()
        ..addRRect(kutu)
        ..addPath(kuyruk, Offset.zero),
      zemin,
    );
    final kenar = Paint()
      ..color = GeceRenk.altin.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    c.drawRRect(kutu, kenar);
    d.baslik.paint(c, const Offset(9, 6));
    d.metin.paint(c, Offset(9, 8 + d.baslik.height));
    // Notun yerini gösteren fener gibi parlayan altın nokta.
    final nokta = Offset(orta, d.boyut.height - 5);
    c.drawCircle(
      nokta,
      7,
      Paint()
        ..color = GeceRenk.altin.withValues(alpha: 0.45)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 4),
    );
    c.drawCircle(nokta, 4, Paint()..color = GeceRenk.altinParlak);
  }

  /// Resmin ham pikselleri (önceden çarpılmış RGBA).
  Future<({int en, int boy, Uint8List veri})> pikseller(double olcek) async {
    final kayit = ui.PictureRecorder();
    final tuval = Canvas(kayit);
    tuval.scale(olcek);
    ciz(tuval);
    final cizim = kayit.endRecording();
    final en = (boyut.width * olcek).ceil();
    final boy = (boyut.height * olcek).ceil();
    final resim = await cizim.toImage(en, boy);
    cizim.dispose();
    final veri = await resim.toByteData(format: ui.ImageByteFormat.rawRgba);
    resim.dispose();
    return (en: en, boy: boy, veri: veri!.buffer.asUint8List());
  }

  /// Resmi tuvale çizer; süre balonunu düz harita da böyle kullanır.
  void ciz(Canvas c) {
    switch (tur) {
      case PinTuru.mekan:
        _mekanCiz(c);
      case PinTuru.konum:
        _konumCiz(c);
      case PinTuru.igne:
        _simgeCiz(
          c,
          simge!,
          Offset(boyut.width / 2, boyut.height / 2),
          40,
          _renk,
        );
      case PinTuru.balon:
        _balonCiz(c);
      case PinTuru.sure:
        _sureCiz(c);
      case PinTuru.hizmet when _yalinMi:
        // Şarj noktası kompakt çerçeveli, gölgeli küçük rozet; altındaki
        // pinden net biçimde ayrılır.
        final kutu = RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 24, 24),
          const Radius.circular(7.5),
        );
        c.drawRRect(
          kutu.shift(const Offset(0, 1)),
          Paint()
            ..color = const Color(0x55000000)
            ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 3),
        );
        c.drawRRect(kutu, Paint()..color = GeceRenk.zemin);
        c.drawRRect(
          kutu,
          Paint()
            ..color = _renk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
        _simgeCiz(c, simge!, const Offset(14, 14), 16, _renk);
      case PinTuru.hizmet:
        final kutu = RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 2, 26, 26),
          const Radius.circular(8),
        );
        c.drawRRect(
          kutu.shift(const Offset(0, 1)),
          Paint()
            ..color = const Color(0x55000000)
            ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 3),
        );
        c.drawRRect(kutu, Paint()..color = GeceRenk.zemin);
        c.drawRRect(
          kutu,
          Paint()
            ..color = _renk
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
        _simgeCiz(c, simge!, const Offset(15, 15), 16, _renk);
    }
  }

  /// Pinin dış yarıçapı. 2 Ocak 2027'de altıda bir küçüldü ve iki kalın
  /// çerçeve yerine türün renginde tek ince çerçeve kaldı: pin küçülürken
  /// içindeki fotoğraf eskisinden biraz büyük (Müslüm'ün seçimi).
  static double yaricap({required bool fotolu, required bool secili}) =>
      fotolu ? (secili ? 27 : 22) : (secili ? 20 : 16);

  /// Çerçevenin dışındaki kıl kadar koyu çizgi: renk açık haritada, ör.
  /// yeşil pin yeşil parkta kaybolmasın.
  static const disCizgi = 0.7;

  /// Türün rengindeki çerçevenin kalınlığı.
  static const cerceve = 1.7;

  void _mekanCiz(Canvas c) {
    final fotolu = _fotoluMu;
    final dis = yaricap(fotolu: fotolu, secili: secili);
    // Alt uç (dis + 7) tuvalin tam altına değer; resim alttan bağlanır.
    final o = Offset(boyut.width / 2, boyut.height - dis - 7);
    // Işıltı
    c.drawCircle(
      o,
      dis + (secili ? 6 : 2),
      Paint()
        ..color = _renk.withValues(alpha: secili ? 0.55 : 0.3)
        ..maskFilter = ui.MaskFilter.blur(BlurStyle.normal, secili ? 8 : 4),
    );
    // Daire ve yere bastığı sivri uç tek parça.
    final sekil = Path.combine(
      PathOperation.union,
      Path()..addOval(Rect.fromCircle(center: o, radius: dis - disCizgi)),
      Path()
        ..moveTo(o.dx - 5.5, o.dy + dis - 3)
        ..lineTo(o.dx + 5.5, o.dy + dis - 3)
        ..lineTo(o.dx, o.dy + dis + 6)
        ..close(),
    );
    c.drawPath(
      sekil,
      Paint()
        ..color = GeceRenk.zemin
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = disCizgi * 2,
    );
    c.drawPath(sekil, Paint()..color = _renk);
    if (fotolu) {
      // Fotoğraf daireye ortadan kırpılır; çevresinde türün rengi kalır.
      final r = dis - disCizgi - cerceve;
      final f = foto!;
      final kenar = f.width < f.height ? f.width : f.height;
      final kaynak = Rect.fromCenter(
        center: Offset(f.width / 2, f.height / 2),
        width: kenar.toDouble(),
        height: kenar.toDouble(),
      );
      c.save();
      c.clipPath(Path()..addOval(Rect.fromCircle(center: o, radius: r)));
      c.drawImageRect(
        f,
        kaynak,
        Rect.fromCircle(center: o, radius: r),
        Paint()..filterQuality = FilterQuality.medium,
      );
      c.restore();
    } else if (simge != null) {
      _simgeCiz(c, simge!, o, secili ? 21 : 17, GeceRenk.zemin);
    }
    if (adet > 1) {
      final yazi = _adetYazisi;
      final ressam = TextPainter(
        text: TextSpan(
          text: yazi,
          style: TextStyle(
            fontFamily: molaGovdeYazisi,
            color: GeceRenk.zemin,
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final g = (ressam.width + 9).clamp(16.5, 30.0);
      final kutu = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(o.dx + dis - 2, o.dy - dis + 2),
          width: g,
          height: 16.5,
        ),
        const Radius.circular(8.25),
      );
      c.drawRRect(kutu, Paint()..color = GeceRenk.altin);
      c.drawRRect(
        kutu,
        Paint()
          ..color = GeceRenk.zemin
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3,
      );
      ressam.paint(
        c,
        kutu.center - Offset(ressam.width / 2, ressam.height / 2),
      );
    }
  }

  void _konumCiz(Canvas c) {
    final o = Offset(boyut.width / 2, boyut.height / 2);
    if (simge != null) {
      konumDairesiCiz(c, o, 14);
      _simgeCiz(c, simge!, o, 19, konumFiguruRengi);
      return;
    }
    const r = 9.0;
    c.drawCircle(
      o,
      r + 4,
      Paint()
        ..color = GeceRenk.zumrut.withValues(alpha: 0.45)
        ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 6),
    );
    c.drawCircle(o, r, Paint()..color = GeceRenk.zumrut);
    c.drawCircle(
      o,
      r,
      Paint()
        ..color = GeceRenk.metin
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  static void _simgeCiz(
    Canvas c,
    IconData simge,
    Offset orta,
    double boy,
    Color renk,
  ) {
    final ressam = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(simge.codePoint),
        style: TextStyle(
          fontFamily: simge.fontFamily,
          package: simge.fontPackage,
          fontSize: boy,
          height: 1,
          color: renk,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    ressam.paint(c, orta - Offset(ressam.width / 2, ressam.height / 2));
  }
}

/// Pinin çeşidi.
enum PinTuru { mekan, konum, igne, hizmet, balon, sure }

/// Rota varken konum işareti: düz konum noktası gibi zümrüt daire, tek
/// açık çerçeve; içine ulaşım figürü gelir. Altın çerçeveli koyu yer
/// pinlerinden rengiyle ayrılır (Müslüm, 1 Ocak 2027: Selçuklu yıldızı çok
/// yer tutuyordu).
void konumDairesiCiz(Canvas c, Offset o, double r) {
  c.drawCircle(
    o,
    r + 1,
    Paint()
      ..color = const Color(0x66000000)
      ..maskFilter = const ui.MaskFilter.blur(BlurStyle.normal, 3),
  );
  c.drawCircle(o, r, Paint()..color = GeceRenk.zumrut);
  c.drawCircle(
    o,
    r - 1,
    Paint()
      ..color = GeceRenk.metin
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2,
  );
}

/// Zümrüt dairenin içindeki figürün rengi.
const konumFiguruRengi = Color(0xFF04231B);
