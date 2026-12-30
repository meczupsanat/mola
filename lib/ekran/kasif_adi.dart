import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../servis/sunucu.dart';
import '../tema.dart';

/// Katkının altında görünecek ad ("Kâşif: …"). Müslüm, 31 Aralık 2026:
/// onaylanan katkının MOLA'ya ekleneceği ve kâşif olarak kişinin adının
/// geçeceği yazsın. Ad isteğe bağlıdır, takma ad olabilir; telefonda da
/// hatırlanır ki her seferinde yeniden yazılmasın.
const kasifAdiAnahtari = 'mola.kasif.adi';

/// Sunucunun kabul ettiği en uzun ad.
const enUzunKasifAdi = 40;

Future<String> _sakliAd() async {
  try {
    return (await SharedPreferences.getInstance()).getString(
          kasifAdiAnahtari,
        ) ??
        '';
  } on Object {
    return '';
  }
}

/// Yazılan adı sonraki katkı için telefonda saklar; boşsa siler.
Future<void> kasifAdiSakla(String ad) async {
  try {
    final a = await SharedPreferences.getInstance();
    ad.isEmpty
        ? await a.remove(kasifAdiAnahtari)
        : await a.setString(kasifAdiAnahtari, ad);
  } on Object {
    // Saklanamazsa bir dahaki sefere yeniden yazılır.
  }
}

/// Alandaki adın gönderilecek hâli.
String kasifAdiTemiz(String ad) => ad.trim().replaceAll(RegExp(r'\s+'), ' ');

/// Ad yazılmamışsa ya da kurala uyuyorsa null, uymuyorsa ne yapılacağı.
String? kasifAdiUyarisi(String ad) {
  final a = kasifAdiTemiz(ad);
  if (a.isEmpty) return null;
  final uygun =
      a.length >= 2 &&
      a.length <= enUzunKasifAdi &&
      !RegExp(r'[<>@/]|www\.|https?:', caseSensitive: false).hasMatch(a);
  return uygun ? null : ceviri.kasifAdiKurali;
}

/// Adı az önce gönderilen katkının altına yazar. Katkı zaten gitmiştir; ad
/// yazılamazsa false döner, katkı adsız yayınlanır.
Future<bool> kasifAdiYaz(
  Sunucu sunucu,
  String tur,
  List<String> hedefler,
  String ad,
) async {
  final a = kasifAdiTemiz(ad);
  if (a.isEmpty || hedefler.isEmpty) return true;
  try {
    await sunucu.kasifAdiYaz(tur, hedefler, a);
    return true;
  } on Object {
    return false;
  }
}

/// Katkıların adları; gelmezse (eski sunucu, internet yok) boş döner.
Future<Map<String, String>> kasifAdlariYukle(
  Sunucu sunucu,
  String tur,
  List<String> hedefler,
) async {
  if (hedefler.isEmpty) return const {};
  try {
    return await sunucu.kasifAdlari(tur, hedefler);
  } on Object {
    return const {};
  }
}

/// Gönderme pencerelerindeki isteğe bağlı ad alanı.
class KasifAdiAlani extends StatefulWidget {
  const KasifAdiAlani({super.key, required this.denetim});

  final TextEditingController denetim;

  @override
  State<KasifAdiAlani> createState() => _KasifAdiAlaniState();
}

class _KasifAdiAlaniState extends State<KasifAdiAlani> {
  @override
  void initState() {
    super.initState();
    _sakliAd().then((ad) {
      if (mounted && widget.denetim.text.isEmpty) widget.denetim.text = ad;
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.denetim,
    builder: (context, _) => TextField(
      key: const ValueKey('kasif-adi'),
      controller: widget.denetim,
      maxLength: enUzunKasifAdi,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        labelText: ceviri.kasifAdin,
        helperText: ceviri.kasifAdinAciklama,
        helperMaxLines: 4,
        errorText: kasifAdiUyarisi(widget.denetim.text),
        errorMaxLines: 3,
      ),
    ),
  );
}

/// "Kâşif: …" satırı; ad yoksa yer kaplamaz.
class KasifSatiri extends StatelessWidget {
  const KasifSatiri({super.key, required this.ad, this.satir = 1});

  final String? ad;
  final int satir;

  @override
  Widget build(BuildContext context) => switch (ad) {
    final a? when a.isNotEmpty => Text(
      ceviri.kasif0(a),
      maxLines: satir,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.bodySmall
          ?.copyWith(color: MolaRenk.metinIkincil),
    ),
    _ => const SizedBox.shrink(),
  };
}
