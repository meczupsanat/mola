import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../tema.dart';
import 'bilesenler.dart';
import '../dil.dart';

/// Tanıtımın bir sahnesi: üstte uygulamanın kendi parçalarından çizilmiş
/// küçük bir görüntü, altında başlık, açıklama ve varsa izin notu.
class TanitimSahnesi {
  const TanitimSahnesi({
    required this.gorsel,
    required this.baslik,
    required this.metin,
    this.not,
    this.notSimgesi,
  });

  final Widget Function() gorsel;
  final String baslik;
  final String metin;

  /// Telefon izin istemeden önce nedenini söyleyen kısa satır.
  final String? not;
  final IconData? notSimgesi;
}

/// İlk açılışta bir kez gösterilen tanıtım: MOLA'nın ne yaptığını üç
/// sahnede gösterir, konum ve bildirim izninin nedenini önceden söyler.
class TanitimEkrani extends StatefulWidget {
  const TanitimEkrani({super.key, required this.bitti});

  final VoidCallback bitti;

  static List<TanitimSahnesi> get sayfalar => [
    TanitimSahnesi(
      gorsel: () => const _HaritaGorseli(),
      baslik: dil('Yürü ve keşfet', 'Walk and discover'),
      metin: dil(
        'MOLA çevrendeki tarihî ve kültürel yerleri, hikâyesi olan esnafı '
            'haritada gösterir. Gerisini ekrana değil şehre bakarak, '
            'yürüyerek keşfedersin.',
        'MOLA shows the historic and cultural places around you, and the '
            'craftspeople with a story. The rest you discover on foot, '
            'looking at the city rather than the screen.',
      ),
      not: dil(
        'Konumun çevrendeki yerleri bulmak ve yürüyüşünü puana çevirmek '
            'için telefonda kullanılır. Hava ve yol tarifi için yaklaşık '
            'konumun ilgili servise gider; ayrıntısı menüdeki Gizlilik\'te.',
        'Your location is used on the phone to find places around you and '
            'turn your walks into points. For weather and directions your '
            'approximate location goes to that service; details are under '
            'Privacy in the menu.',
      ),
      notSimgesi: Icons.my_location,
    ),
    TanitimSahnesi(
      gorsel: () => const _DinleGorseli(),
      baslik: dil('Dinle', 'Listen'),
      metin: dil(
        'Her yerin bir hikâyesi var. Dinle\'ye dokun, telefonu cebine koy '
            've etrafına bak; sen durdurana kadar anlatmaya devam eder.',
        'Every place has a story. Tap Listen, put your phone in your '
            'pocket and look around; it keeps telling until you stop it.',
      ),
    ),
    TanitimSahnesi(
      gorsel: () => const _MolaGorseli(),
      baslik: dil('Mola ver', 'Take a break'),
      metin: dil(
        'Yürüdükçe ve yeni yerler keşfettikçe puan toplarsın. Puanların '
            'ileride MOLA dostu yerlerde hediye ve indirime dönüşecek.',
        'You collect points as you walk and discover new places. Later, '
            'your points will turn into gifts and discounts at partner '
            'places.',
      ),
      not: dil(
        'Bildirimler, bir yere yaklaştığında ya da uzun süre oturduğunda '
            'haber vermek için; gün içinde az gelir.',
        'Notifications let you know when you are close to a place or '
            'have been sitting a long while; they come rarely.',
      ),
      notSimgesi: Icons.notifications_none,
    ),
  ];

  @override
  State<TanitimEkrani> createState() => _TanitimEkraniState();
}

class _TanitimEkraniState extends State<TanitimEkrani> {
  final _sayfa = PageController();
  int _no = 0;

  @override
  void dispose() {
    _sayfa.dispose();
    super.dispose();
  }

  void _ileri() {
    if (_no == TanitimEkrani.sayfalar.length - 1) {
      widget.bitti();
      return;
    }
    _sayfa.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final son = _no == TanitimEkrani.sayfalar.length - 1;
    return DesenliSayfa(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20, top: 4),
                  child: MolaAmblemi(boyut: 36),
                ),
                const Spacer(),
                TextButton(
                  key: const ValueKey('tanitim-gec'),
                  onPressed: widget.bitti,
                  child: Text(dil('Geç', 'Skip')),
                ),
              ],
            ),
            Expanded(
              child: PageView(
                controller: _sayfa,
                onPageChanged: (i) => setState(() => _no = i),
                children: [
                  for (final s in TanitimEkrani.sayfalar)
                    LayoutBuilder(
                      builder: (context, alan) => SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: alan.maxHeight,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 8),
                              s.gorsel(),
                              const SizedBox(height: 28),
                              AltinYazi(
                                s.baslik,
                                stil: yazi.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                s.metin,
                                textAlign: TextAlign.center,
                                style: yazi.bodyLarge?.copyWith(
                                  color: MolaRenk.metin,
                                  height: 1.5,
                                ),
                              ),
                              if (s.not != null) ...[
                                const SizedBox(height: 16),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      s.notSimgesi ?? Icons.info_outline,
                                      size: 16,
                                      color: MolaRenk.altin,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        s.not!,
                                        style: yazi.bodySmall?.copyWith(
                                          color: MolaRenk.metinIkincil,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < TanitimEkrani.sayfalar.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _no ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      gradient: i == _no ? altinMetal : null,
                      color: i == _no ? null : MolaRenk.yuzeyAcik,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  key: const ValueKey('tanitim-ileri'),
                  onPressed: _ileri,
                  child: Text(
                    son
                        ? dil('Keşfetmeye başla', 'Start exploring')
                        : dil('İleri', 'Next'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sahne görsellerinin ortak çerçevesi: logodaki gibi geçişli petrol
/// laciverdi, ince altın kenar ve hafif gölge.
class _Cerceve extends StatelessWidget {
  const _Cerceve({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 220,
      decoration: BoxDecoration(
        gradient: zeminGecisi,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: MolaRenk.altin.withValues(alpha: 0.45),
          width: 1.2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x99000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

/// Fotoğraflı pinin tanıtımdaki küçük hâli.
class _FotoPin extends StatelessWidget {
  const _FotoPin({required this.resim, this.boy = 46});
  final String resim;
  final double boy;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: boy,
          height: boy,
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: altinMetal,
            boxShadow: [
              BoxShadow(
                color: MolaRenk.altin.withValues(alpha: 0.5),
                blurRadius: 10,
              ),
            ],
          ),
          child: ClipOval(child: Image.asset(resim, fit: BoxFit.cover)),
        ),
        CustomPaint(size: const Size(10, 7), painter: _Uc()),
      ],
    );
  }
}

class _Uc extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    c.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(s.width, 0)
        ..lineTo(s.width / 2, s.height)
        ..close(),
      Paint()..color = MolaRenk.altinSoluk,
    );
  }

  @override
  bool shouldRepaint(_Uc eski) => false;
}

/// Sokaklar ve altın, noktalı bir yürüyüş yolu.
class _SokakBoyayici extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final sokak = Paint()
      ..color = MolaRenk.metin.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    c.drawPath(
      Path()
        ..moveTo(-10, s.height * 0.7)
        ..quadraticBezierTo(
          s.width * 0.4,
          s.height * 0.55,
          s.width + 10,
          s.height * 0.8,
        ),
      sokak,
    );
    c.drawPath(
      Path()
        ..moveTo(s.width * 0.3, -10)
        ..quadraticBezierTo(
          s.width * 0.45,
          s.height * 0.5,
          s.width * 0.35,
          s.height + 10,
        ),
      sokak,
    );
    c.drawLine(
      Offset(s.width * 0.7, -10),
      Offset(s.width * 0.8, s.height + 10),
      sokak,
    );
    final yol = Paint()
      ..color = MolaRenk.altinParlak
      ..style = PaintingStyle.fill;
    final noktalar = [
      Offset(s.width * 0.2, s.height * 0.86),
      Offset(s.width * 0.28, s.height * 0.78),
      Offset(s.width * 0.36, s.height * 0.71),
      Offset(s.width * 0.44, s.height * 0.66),
      Offset(s.width * 0.52, s.height * 0.6),
      Offset(s.width * 0.6, s.height * 0.53),
      Offset(s.width * 0.66, s.height * 0.45),
    ];
    for (final n in noktalar) {
      c.drawCircle(n, 2.6, yol);
    }
  }

  @override
  bool shouldRepaint(_SokakBoyayici eski) => false;
}

class _HaritaGorseli extends StatelessWidget {
  const _HaritaGorseli();

  @override
  Widget build(BuildContext context) {
    return _Cerceve(
      child: Stack(
        children: [
          const Positioned.fill(child: GirihDeseni(aralik: 48, saydamlik: 0.1)),
          Positioned.fill(child: CustomPaint(painter: _SokakBoyayici())),
          const Positioned(
            left: 158,
            top: 30,
            child: _FotoPin(resim: 'assets/eski_foto/sultanahmet-camii.jpg'),
          ),
          const Positioned(
            left: 34,
            top: 44,
            child: _FotoPin(resim: 'assets/eski_foto/yeni-cami.jpg', boy: 40),
          ),
          const Positioned(
            left: 208,
            top: 112,
            child: _FotoPin(
              resim: 'assets/eski_foto/suleymaniye-camii.jpg',
              boy: 38,
            ),
          ),
          // Bulunduğun yer.
          Positioned(
            left: 50,
            top: 182,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: MolaRenk.zumrut,
                border: Border.all(color: MolaRenk.metin, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: MolaRenk.zumrut.withValues(alpha: 0.6),
                    blurRadius: 10,
                    spreadRadius: 3,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DinleGorseli extends StatelessWidget {
  const _DinleGorseli();

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return _Cerceve(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/eski_foto/yeni-cami.jpg', fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00000000), Color(0xF003192A)],
                stops: [0.25, 1],
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 16,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Yeni Cami',
                        style: yazi.titleLarge?.copyWith(
                          color: MolaRenk.metin,
                          shadows: const [
                            Shadow(blurRadius: 8, color: Color(0xCC000000)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _SesDalgasi(),
                    ],
                  ),
                ),
                Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: altinMetal,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x99000000),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.headphones,
                    color: Color(0xFF2A1808),
                    size: 26,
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

/// Anlatımın sürdüğünü gösteren altın çubuklar.
class _SesDalgasi extends StatelessWidget {
  const _SesDalgasi();

  @override
  Widget build(BuildContext context) {
    const boylar = [8.0, 16, 24, 14, 20, 28, 18, 10, 22, 14, 8, 18, 12];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (final b in boylar)
          Container(
            width: 4,
            height: b.toDouble(),
            margin: const EdgeInsets.only(right: 4),
            decoration: BoxDecoration(
              gradient: altinMetal,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }
}

class _MolaGorseli extends StatelessWidget {
  const _MolaGorseli();

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return _Cerceve(
      child: Stack(
        children: [
          const Positioned.fill(child: GirihDeseni(aralik: 48, saydamlik: 0.1)),
          // Yaklaşınca gelen tek bildirim.
          Positioned(
            left: 16,
            right: 16,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: MolaRenk.yuzeyAcik.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: MolaRenk.altin.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                children: [
                  const MolaAmblemi(boyut: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      dil(
                        'Tahmis Kahvesi\'ne 50 m kaldı',
                        'Tahmis Kahvesi is 50 m away',
                      ),
                      style: yazi.bodyMedium?.copyWith(color: MolaRenk.metin),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bakır mola noktası pini.
          Positioned(
            left: 40,
            top: 104,
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MolaRenk.bakir,
                    border: Border.all(color: MolaRenk.altinParlak, width: 2.5),
                    boxShadow: [
                      BoxShadow(
                        color: MolaRenk.bakir.withValues(alpha: 0.6),
                        blurRadius: 14,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.local_cafe,
                    color: MolaRenk.zemin,
                    size: 26,
                  ),
                ),
                CustomPaint(size: const Size(10, 7), painter: _Uc()),
              ],
            ),
          ),
          Positioned(
            right: 24,
            top: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AltinYazi(
                  '+300',
                  stil: yazi.displaySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  dil('keşif puanı', 'discovery points'),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Tanıtımın görülüp görülmediği.
abstract class TanitimDeposu {
  Future<bool> goruldu();
  Future<void> isaretle();
}

class CihazTanitimDeposu implements TanitimDeposu {
  static const _anahtar = 'mola.tanitim';

  @override
  Future<bool> goruldu() async =>
      (await SharedPreferences.getInstance()).getBool(_anahtar) ?? false;

  @override
  Future<void> isaretle() async =>
      (await SharedPreferences.getInstance()).setBool(_anahtar, true);
}

class BellekTanitimDeposu implements TanitimDeposu {
  BellekTanitimDeposu({this.gorulduMu = false});
  bool gorulduMu;

  @override
  Future<bool> goruldu() async => gorulduMu;

  @override
  Future<void> isaretle() async => gorulduMu = true;
}
