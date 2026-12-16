import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../tema.dart';
import 'bilesenler.dart';

/// İlk açılışta bir kez gösterilen tanıtım; izinlerin nedenini önceden söyler.
class TanitimEkrani extends StatefulWidget {
  const TanitimEkrani({super.key, required this.bitti});

  final VoidCallback bitti;

  static const sayfalar = <(IconData, String, String)>[
    (
      Icons.explore_outlined,
      'Ekrana değil, şehre bak',
      'MOLA bulunduğun yerin çevresindeki tarihî ve kültürel yerleri, '
          'hikâyesi olan esnafı gösterir. Bir yere yaklaşınca sana haber verir, '
          'gerisini gerçek dünyada keşfedersin.',
    ),
    (
      Icons.my_location,
      'Konumun neden lazım',
      'Çevrendeki yerleri bulmak, yaklaştığında haber vermek ve yürüyüşünü '
          'puana çevirmek için konumunu kullanırız. Konumun telefonundan '
          'çıkmaz.',
    ),
    (
      Icons.notifications_none,
      'Bildirimler neden lazım',
      "Telefon cebindeyken \"Bayazhan'a 50 m kaldı\" ya da \"Uzun süredir "
          'oturuyorsun, 10 dk ötede bir han var" demek için. Gün içinde '
          'az ve yerinde gelir.',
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
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                key: const ValueKey('tanitim-gec'),
                onPressed: widget.bitti,
                child: const Text('Geç'),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 12),
              child: MolaAmblemi(boyut: 40),
            ),
            Expanded(
              child: PageView(
                controller: _sayfa,
                onPageChanged: (i) => setState(() => _no = i),
                children: [
                  for (final (ikon, baslik, metin) in TanitimEkrani.sayfalar)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(ikon, size: 72, color: MolaRenk.zumrut),
                          const SizedBox(height: 28),
                          Text(
                            baslik,
                            textAlign: TextAlign.center,
                            style: yazi.headlineSmall,
                          ),
                          const SizedBox(height: 14),
                          Text(
                            metin,
                            textAlign: TextAlign.center,
                            style: yazi.bodyLarge?.copyWith(
                              color: MolaRenk.metinIkincil,
                              height: 1.55,
                            ),
                          ),
                        ],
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
                      color: i == _no ? MolaRenk.altin : MolaRenk.yuzeyAcik,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  key: const ValueKey('tanitim-ileri'),
                  onPressed: _ileri,
                  child: Text(son ? 'Keşfetmeye başla' : 'İleri'),
                ),
              ),
            ),
          ],
        ),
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
