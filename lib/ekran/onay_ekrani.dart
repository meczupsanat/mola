import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Yönetici kodunu sorar; doğruysa bu telefon onay ekranını görür.
Future<bool> yoneticiKoduAc(BuildContext context, Sunucu sunucu) async {
  final alan = TextEditingController();
  final kod = await showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(dil('Yönetici kodu', 'Admin code')),
      content: TextField(
        key: const ValueKey('yonetici-kodu-alani'),
        controller: alan,
        obscureText: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          hintText: dil('Kodu yaz', 'Enter the code'),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: Text(dil('Vazgeç', 'Cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, alan.text),
          child: Text(dil('Gönder', 'Submit')),
        ),
      ],
    ),
  );
  alan.dispose();
  if (kod == null || kod.isEmpty || !context.mounted) return false;
  String mesaj;
  var oldu = false;
  try {
    oldu = await sunucu.yoneticiOl(kod);
    mesaj = oldu
        ? dil('Bu telefon artık yönetici.', 'This phone is now an admin.')
        : dil('Kod yanlış.', 'Wrong code.');
  } on SunucuHatasi catch (h) {
    mesaj = h.mesaj.contains('Çok fazla deneme')
        ? dil(
            'Çok fazla deneme oldu; bir saat sonra yeniden dene.',
            'Too many tries; try again in an hour.',
          )
        : dil('Sunucuya ulaşılamadı.', 'Could not reach the server.');
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }
  return oldu;
}

/// Yalnız yöneticinin gördüğü ekran: gönderenin izin verdiği bildirim
/// fotoğrafları burada onaylanır ya da reddedilir. Onaylanan fotoğraf yerin
/// sayfasında görünür ve gönderene 100 puan yazılır.
class OnayEkrani extends StatefulWidget {
  const OnayEkrani({super.key, required this.sunucu});

  final Sunucu sunucu;

  @override
  State<OnayEkrani> createState() => _OnayEkraniState();
}

class _OnayEkraniState extends State<OnayEkrani> {
  late Future<List<OnayBekleyen>> _liste = widget.sunucu
      .onayBekleyenFotograflar();

  void _yenile() =>
      setState(() => _liste = widget.sunucu.onayBekleyenFotograflar());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(dil('Onay bekleyenler', 'Awaiting approval'))),
      body: FutureBuilder<List<OnayBekleyen>>(
        future: _liste,
        builder: (context, s) {
          if (s.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (s.hasError) {
            return Center(
              child: Text(dil('Liste alınamadı.', 'Could not load the list.')),
            );
          }
          final l = s.data ?? const [];
          if (l.isEmpty) {
            return Center(
              child: Text(
                dil('Onay bekleyen bir şey yok.', 'Nothing is waiting.'),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final b in l)
                _OnayKarti(
                  key: ValueKey('onay-${b.id}'),
                  bekleyen: b,
                  sunucu: widget.sunucu,
                  bitti: _yenile,
                ),
            ],
          );
        },
      ),
    );
  }
}

class _OnayKarti extends StatefulWidget {
  const _OnayKarti({
    super.key,
    required this.bekleyen,
    required this.sunucu,
    required this.bitti,
  });

  final OnayBekleyen bekleyen;
  final Sunucu sunucu;
  final VoidCallback bitti;

  @override
  State<_OnayKarti> createState() => _OnayKartiState();
}

/// Onaydan önce bakılacaklar.
const onayKontrolleri = [
  ('Fotoğraf bu yere ait', 'The photo is of this place'),
  ('Yüz ya da plaka seçilmiyor', 'No faces or number plates can be made out'),
  ('Uygunsuz bir şey yok', 'Nothing inappropriate'),
];

class _OnayKartiState extends State<_OnayKarti> {
  late final Set<String> _secilen = {...widget.bekleyen.fotograflar};
  final Set<int> _bakildi = {};
  bool _gonderiliyor = false;

  bool get _onaylanabilir =>
      _secilen.isNotEmpty &&
      _bakildi.length == onayKontrolleri.length &&
      widget.bekleyen.mekanId != null;

  Future<void> _karar(bool onay) async {
    setState(() => _gonderiliyor = true);
    try {
      await widget.sunucu.fotoKarar(
        widget.bekleyen.id,
        onay ? _secilen.toList() : const [],
      );
      widget.bitti();
    } on Object {
      if (mounted) {
        setState(() => _gonderiliyor = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(dil('Kaydedilemedi.', 'Could not save.'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.bekleyen;
    final yazi = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: CamKutu(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                b.mekanAdi ?? dil('Yer belirtilmemiş', 'No place given'),
                style: yazi.titleMedium,
              ),
              if (b.not.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(b.not, style: yazi.bodyMedium),
              ],
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final f in b.fotograflar)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _SecilebilirFoto(
                          yol: f,
                          sunucu: widget.sunucu,
                          secili: _secilen.contains(f),
                          degisti: (v) => setState(
                            () => v ? _secilen.add(f) : _secilen.remove(f),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              for (final (i, (tr, en)) in onayKontrolleri.indexed)
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _bakildi.contains(i),
                  onChanged: (v) => setState(
                    () => v == true ? _bakildi.add(i) : _bakildi.remove(i),
                  ),
                  title: Text(dil(tr, en)),
                ),
              if (b.mekanId == null)
                Text(
                  dil(
                    'Bu bildirim bir yere bağlı değil; yalnız reddedilebilir.',
                    'This report is not tied to a place; it can only be rejected.',
                  ),
                  style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: _gonderiliyor ? null : () => _karar(false),
                    child: Text(dil('Reddet', 'Reject')),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: _gonderiliyor || !_onaylanabilir
                        ? null
                        : () => _karar(true),
                    child: Text(dil('Onayla', 'Approve')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SecilebilirFoto extends StatelessWidget {
  const _SecilebilirFoto({
    required this.yol,
    required this.sunucu,
    required this.secili,
    required this.degisti,
  });

  final String yol;
  final Sunucu sunucu;
  final bool secili;
  final ValueChanged<bool> degisti;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => degisti(!secili),
      child: Stack(
        children: [
          SunucuFotografi(yol: yol, sunucu: sunucu, boyut: 120),
          Positioned(
            right: 4,
            top: 4,
            child: Icon(
              secili ? Icons.check_circle : Icons.circle_outlined,
              color: secili ? MolaRenk.altin : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kapalı depodaki bir fotoğrafı imzalı adresle gösterir.
class SunucuFotografi extends StatefulWidget {
  const SunucuFotografi({
    super.key,
    required this.yol,
    required this.sunucu,
    this.boyut = 120,
  });

  final String yol;
  final Sunucu sunucu;
  final double boyut;

  @override
  State<SunucuFotografi> createState() => _SunucuFotografiState();
}

class _SunucuFotografiState extends State<SunucuFotografi> {
  late final Future<String> _adres = widget.sunucu.fotoAdresi(widget.yol);

  @override
  Widget build(BuildContext context) {
    final yer = SizedBox(
      width: widget.boyut,
      height: widget.boyut,
      child: const ColoredBox(color: Colors.black26),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: FutureBuilder<String>(
        future: _adres,
        builder: (context, s) => s.hasData
            ? Image.network(
                s.data!,
                width: widget.boyut,
                height: widget.boyut,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => yer,
              )
            : yer,
      ),
    );
  }
}

/// Yerin sayfasında, onaylanmış gezgin fotoğrafları.
class OnayliFotograflar extends StatefulWidget {
  const OnayliFotograflar({
    super.key,
    required this.mekanId,
    required this.sunucu,
  });

  final String mekanId;
  final Sunucu sunucu;

  @override
  State<OnayliFotograflar> createState() => _OnayliFotograflarState();
}

class _OnayliFotograflarState extends State<OnayliFotograflar> {
  late final Future<List<String>> _liste = widget.sunucu
      .mekanFotograflari(widget.mekanId)
      .catchError((Object _) => const <String>[]);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _liste,
      builder: (context, s) {
        final l = s.data ?? const [];
        if (l.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dil('Gezginlerin fotoğrafları', "Travellers' photos"),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final y in l)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: SunucuFotografi(
                          yol: y,
                          sunucu: widget.sunucu,
                          boyut: 110,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
