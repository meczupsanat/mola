import 'package:material_ui/material_ui.dart';
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../model/anlik_not.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/anlik_yer.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// "3 dk önce" biçimi.
String anlikNotZamani(DateTime zaman, {DateTime? simdi}) {
  final fark = (simdi ?? DateTime.now()).difference(zaman);
  if (fark.inMinutes < 1) return ceviri.simdi;
  if (fark.inMinutes < 60) {
    return ceviri.m0DkOnce(fark.inMinutes);
  }
  if (fark.inHours < 24) {
    return ceviri.m0SaOnce(fark.inHours);
  }
  return ceviri.m0GunOnce(fark.inDays);
}

/// Şehrin nabzı, "Şimdi": bulunduğun yerden kısa bir not bırak, şehirde
/// son üç günde bırakılan notları gör. Tam konum gösterilmez; not en yakın
/// MOLA yerine ya da semte bağlanır.
class AnlikNotlar extends StatefulWidget {
  const AnlikNotlar({
    super.key,
    required this.sehir,
    required this.sunucu,
    required this.mekanlar,
    this.konum,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final LatLng? konum;

  @override
  State<AnlikNotlar> createState() => _AnlikNotlarState();
}

class _AnlikNotlarState extends State<AnlikNotlar> {
  final _metin = TextEditingController();
  List<AnlikNot>? _notlar;
  bool _hata = false;
  bool _gonderiyor = false;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  @override
  void dispose() {
    _metin.dispose();
    super.dispose();
  }

  Future<void> _yukle() async {
    try {
      final l = await widget.sunucu.anlikNotlar(widget.sehir.id);
      if (mounted) {
        setState(() {
          _notlar = l;
          _hata = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  void _soyle(String mesaj) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
  }

  ({String ad, LatLng nokta})? get _yer {
    final k = widget.konum;
    if (k == null || !widget.sehir.iceriyorMu(k)) return null;
    return anlikNotYeri(k, widget.mekanlar, widget.sehir);
  }

  Future<void> _paylas() async {
    final yer = _yer;
    final metin = _metin.text.trim();
    if (yer == null || metin.isEmpty || _gonderiyor) return;
    setState(() => _gonderiyor = true);
    try {
      await widget.sunucu.anlikNotYaz(
        sehir: widget.sehir.id,
        yerAdi: yer.ad,
        nokta: yer.nokta,
        metin: metin,
      );
      _metin.clear();
      FocusManager.instance.primaryFocus?.unfocus();
      await _yukle();
    } catch (e) {
      final s = '$e';
      _soyle(
        s.contains('Biraz bekle')
            ? ceviri.ikiNotArasindaBirDakikaOlmali
            : s.contains('uygunsuz')
            ? ceviri.nottaUygunOlmayanBirSozVar
            : ceviri.notGonderilemedi,
      );
    } finally {
      if (mounted) setState(() => _gonderiyor = false);
    }
  }

  Future<void> _tepki(AnlikNot n, {required bool yanlis}) async {
    try {
      final yeni = await widget.sunucu.anlikNotTepki(n.id, yanlis: yanlis);
      if (!mounted) return;
      setState(() {
        _notlar = [
          for (final x in _notlar ?? const <AnlikNot>[])
            x.id == n.id
                ? x.tepkiyle(
                    tesekkurEtti: yanlis ? null : yeni,
                    yanlisDedi: yanlis ? yeni : null,
                  )
                : x,
        ];
      });
    } catch (_) {
      _soyle(ceviri.suAnOlmadiBirazSonraDene);
    }
  }

  @override
  Widget build(BuildContext context) {
    final yer = _yer;
    final notlar = _notlar;
    return Column(
      key: const ValueKey('anlik-notlar'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CamKutu(
          dolgu: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: yer == null
              ? Text(
                  ceviri.notBirakmakIcinBuSehirdeOlman,
                  style: TextStyle(color: MolaRenk.metinIkincil),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ceviri.merhabaGezginBuradaSuAnNe,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextField(
                      key: const ValueKey('anlik-not-metin'),
                      controller: _metin,
                      maxLength: anlikNotSinir,
                      minLines: 1,
                      maxLines: 3,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: ceviri.kisaBirNotYazCevredekilerGorsun,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    if (_metin.text.isEmpty) ...[
                      const SizedBox(height: 6),
                      Builder(
                        builder: (_) {
                          final ipuclari = arapcaMi
                              ? const [
                                  'هادئ ومريح الآن',
                                  'الإضاءة رائعة الآن',
                                  'الطابور قصير',
                                  'لاحظت تفصيلًا جميلًا',
                                ]
                              : [
                                  dil('Sakin ve huzurlu', 'Calm and peaceful'),
                                  dil('Işık harika', 'Great light right now'),
                                  dil('Sıra kısa', 'Short queue'),
                                  dil(
                                    'Güzel bir detay gördüm',
                                    'Spotted a nice detail',
                                  ),
                                ];
                          return Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (var i = 0; i < ipuclari.length; i++)
                                ActionChip(
                                  key: ValueKey('not-ipucu-$i'),
                                  visualDensity: VisualDensity.compact,
                                  label: Text(
                                    ipuclari[i],
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  onPressed: () => setState(() {
                                    _metin.value = TextEditingValue(
                                      text: ipuclari[i],
                                      selection: TextSelection.collapsed(
                                        offset: ipuclari[i].length,
                                      ),
                                    );
                                  }),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 6),
                    ],
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: MolaRenk.altin,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            yer.ad,
                            key: const ValueKey('anlik-not-yeri'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: MolaRenk.metinIkincil,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        FilledButton(
                          key: const ValueKey('anlik-not-paylas'),
                          onPressed: _metin.text.trim().isEmpty || _gonderiyor
                              ? null
                              : _paylas,
                          child: Text(ceviri.paylas),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 6),
        Text(
          ceviri.tamKonumunGosterilmezYalnizYerinAdi,
          style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
        ),
        const SizedBox(height: 12),
        if (_hata)
          Text(
            ceviri.notlarSuAnYuklenemedi,
            style: TextStyle(color: MolaRenk.metinIkincil),
          )
        else if (notlar == null)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          )
        else if (notlar.isEmpty)
          Text(
            ceviri.buSehirdeSonUcGundeNot,
            key: const ValueKey('anlik-not-yok'),
            style: TextStyle(color: MolaRenk.metinIkincil),
          )
        else
          for (final n in notlar)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _NotKarti(
                not: n,
                tesekkur: () => _tepki(n, yanlis: false),
                yanlis: () => _tepki(n, yanlis: true),
              ),
            ),
      ],
    );
  }
}

class _NotKarti extends StatelessWidget {
  const _NotKarti({
    required this.not,
    required this.tesekkur,
    required this.yanlis,
  });

  final AnlikNot not;
  final VoidCallback tesekkur;
  final VoidCallback yanlis;

  @override
  Widget build(BuildContext context) {
    final n = not;
    return Opacity(
      opacity: n.soldu ? 0.5 : 1,
      child: CamKutu(
        key: ValueKey('anlik-not-${n.id}'),
        dolgu: const EdgeInsets.fromLTRB(14, 10, 14, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    buyukHarf(n.yerAdi),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: MolaRenk.altin,
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Text(
                  anlikNotZamani(n.zaman),
                  style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(n.metin),
            if (n.soldu)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  ceviri.gezginlerArtikDogruOlmadiginiSoyluyor,
                  style: TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            if (!n.benim)
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    key: ValueKey('anlik-tesekkur-${n.id}'),
                    onPressed: tesekkur,
                    icon: Icon(
                      n.benimTesekkur ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                    ),
                    label: Text(
                      n.tesekkur > 0
                          ? ceviri.tesekkur0(n.tesekkur)
                          : ceviri.tesekkur,
                    ),
                  ),
                  TextButton.icon(
                    key: ValueKey('anlik-yanlis-${n.id}'),
                    onPressed: yanlis,
                    style: TextButton.styleFrom(
                      foregroundColor: n.benimYanlis
                          ? MolaRenk.nar
                          : MolaRenk.metinIkincil,
                    ),
                    icon: const Icon(
                      Icons.do_not_disturb_on_outlined,
                      size: 18,
                    ),
                    label: Text(ceviri.dogruDegil),
                  ),
                ],
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  n.tesekkur > 0
                      ? ceviri.seninNotun0Tesekkur(n.tesekkur)
                      : ceviri.seninNotun,
                  style: TextStyle(
                    color: MolaRenk.metinIkincil,
                    fontSize: 12.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
