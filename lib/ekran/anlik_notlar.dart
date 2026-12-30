import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../durum/test_notlari.dart';
import '../model/anlik_not.dart';
import '../model/mekan.dart';
import '../model/pilot_bolge.dart';
import '../servis/anlik_yer.dart';
import '../servis/mesafe.dart';
import '../servis/sunucu.dart';
import '../tema.dart';
import '../veri/pilot_bolgeler.dart';
import 'bilesenler.dart';
import 'panel.dart';
import 'test_ekranlari.dart';
import 'yerel_sesler.dart';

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

/// Değer odaklı hızlı not başlatma ipuçları (TR/EN/AR).
List<String> anlikNotIpuclari() => arapcaMi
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
        dil('Güzel bir detay gördüm', 'Spotted a nice detail'),
      ];

enum _NotSirasi { yeni, yakin, faydali }

/// Notun bağlandığı MOLA yerini ada ya da 80 m yakınlığa göre bulur.
Mekan? notMekaniBul(AnlikNot n, List<Mekan> mekanlar) {
  for (final m in mekanlar) {
    if (m.ad == n.yerAdi) return m;
  }
  Mekan? enYakin;
  var enKisa = 80.0;
  for (final m in mekanlar) {
    final d = metreArasi(n.nokta, m.konum);
    if (d <= enKisa) {
      enKisa = d;
      enYakin = m;
    }
  }
  return enYakin;
}

String tesekkurOzetiYazisi(int toplam) => arapcaMi
    ? '$toplam شكر على ملاحظاتك'
    : dil('Notlarına $toplam teşekkür geldi', '$toplam thanks on your notes');

String yereGitYazisi() =>
    arapcaMi ? 'اذهب إلى هناك' : dil('Yere git', 'Take me there');

/// Nottaki yerin adı; sayfası açılabiliyorsa sonunda ok durur.
Widget notYerAdi(Text ad, VoidCallback? sayfayiAc) => sayfayiAc == null
    ? ad
    : Semantics(
        button: true,
        child: InkWell(
          onTap: sayfayiAc,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(child: ad),
                Icon(Icons.chevron_right, size: 16, color: MolaRenk.altin),
              ],
            ),
          ),
        ),
      );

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
    this.yereGit,
    this.rotaCiz,
  });

  final PilotBolge sehir;
  final Sunucu sunucu;
  final List<Mekan> mekanlar;
  final LatLng? konum;

  /// Karttaki yer adına dokununca yerin sayfası açılır.
  final ValueChanged<Mekan>? yereGit;

  /// "Yere git": haritada rota çizer (Müslüm, 30 Aralık 2026).
  final ValueChanged<Mekan>? rotaCiz;

  @override
  State<AnlikNotlar> createState() => _AnlikNotlarState();
}

class _AnlikNotlarState extends State<AnlikNotlar> {
  final _metin = TextEditingController();
  List<AnlikNot>? _notlar;
  _NotSirasi _sira = _NotSirasi.yeni;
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

  List<AnlikNot> _siraliNotlar(List<AnlikNot> ham) {
    final kopya = [...ham];
    switch (_sira) {
      case _NotSirasi.yeni:
        kopya.sort((a, b) => b.zaman.compareTo(a.zaman));
      case _NotSirasi.yakin:
        final k = widget.konum;
        if (k == null) {
          kopya.sort((a, b) => b.zaman.compareTo(a.zaman));
        } else {
          kopya.sort(
            (a, b) => metreArasi(k, a.nokta).compareTo(metreArasi(k, b.nokta)),
          );
        }
      case _NotSirasi.faydali:
        kopya.sort((a, b) {
          final fark = b.tesekkur.compareTo(a.tesekkur);
          return fark != 0 ? fark : b.zaman.compareTo(a.zaman);
        });
    }
    return kopya;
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
            : sinirMesaji(e) ?? ceviri.notGonderilemedi,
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
    final toplamTesekkur = notlar == null
        ? 0
        : notlar.where((n) => n.benim).fold<int>(0, (t, n) => t + n.tesekkur);
    final sirali = notlar == null ? null : _siraliNotlar(notlar);
    return Column(
      key: const ValueKey('anlik-notlar'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (toplamTesekkur > 0) ...[
          Container(
            key: const ValueKey('anlik-tesekkur-ozeti'),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: MolaRenk.zumrut.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: MolaRenk.zumrut.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.favorite_outline, size: 17, color: MolaRenk.zumrut),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    tesekkurOzetiYazisi(toplamTesekkur),
                    style: TextStyle(
                      color: MolaRenk.zumrut,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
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
                      _IpucuSatiri(
                        onSec: (s) => setState(() {
                          _metin.value = TextEditingValue(
                            text: s,
                            selection: TextSelection.collapsed(
                              offset: s.length,
                            ),
                          );
                        }),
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
        if (sirali != null && sirali.length >= 3) ...[
          const SizedBox(height: 10),
          Wrap(
            key: const ValueKey('anlik-siralama'),
            spacing: 6,
            runSpacing: 6,
            children: [
              ChoiceChip(
                key: const ValueKey('anlik-sirala-yeni'),
                visualDensity: VisualDensity.compact,
                label: Text(
                  arapcaMi ? 'الأحدث' : dil('En yeni', 'Newest'),
                  style: const TextStyle(fontSize: 12),
                ),
                selected: _sira == _NotSirasi.yeni,
                onSelected: (_) => setState(() => _sira = _NotSirasi.yeni),
              ),
              if (widget.konum != null)
                ChoiceChip(
                  key: const ValueKey('anlik-sirala-yakin'),
                  visualDensity: VisualDensity.compact,
                  label: Text(
                    arapcaMi ? 'الأقرب' : dil('Yakınımda', 'Nearby'),
                    style: const TextStyle(fontSize: 12),
                  ),
                  selected: _sira == _NotSirasi.yakin,
                  onSelected: (_) => setState(() => _sira = _NotSirasi.yakin),
                ),
              ChoiceChip(
                key: const ValueKey('anlik-sirala-faydali'),
                visualDensity: VisualDensity.compact,
                label: Text(
                  arapcaMi ? 'الأكثر فائدة' : dil('En faydalı', 'Most helpful'),
                  style: const TextStyle(fontSize: 12),
                ),
                selected: _sira == _NotSirasi.faydali,
                onSelected: (_) => setState(() => _sira = _NotSirasi.faydali),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        if (_hata)
          Text(
            ceviri.notlarSuAnYuklenemedi,
            style: TextStyle(color: MolaRenk.metinIkincil),
          )
        else if (sirali == null)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            ),
          )
        else if (sirali.isEmpty)
          Text(
            ceviri.buSehirdeSonUcGundeNot,
            key: const ValueKey('anlik-not-yok'),
            style: TextStyle(color: MolaRenk.metinIkincil),
          )
        else
          for (final n in sirali)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _NotKarti(
                not: n,
                tesekkur: () => _tepki(n, yanlis: false),
                yanlis: () => _tepki(n, yanlis: true),
                yereGit: () {
                  final cb = widget.yereGit;
                  if (cb == null) return null;
                  final m = notMekaniBul(n, widget.mekanlar);
                  return m == null ? null : () => cb(m);
                }(),
                rotaCiz: () {
                  final cb = widget.rotaCiz;
                  if (cb == null) return null;
                  final m = notMekaniBul(n, widget.mekanlar);
                  // Tehlikeli yere yol çizilmez.
                  return m == null || m.tehlikeli ? null : () => cb(m);
                }(),
              ),
            ),
      ],
    );
  }
}

/// Not bırakmak için yere en çok bu kadar uzak olunabilir (metre).
const yerNotuMetresi = 150.0;

/// Not bu yere mi ait: adı aynıdır ya da tam bu yerin noktasına yazılmıştır.
/// Yan yana duran başka yerin notu buraya karışmaz.
bool yerinNotuMu(AnlikNot n, Mekan mekan) =>
    n.yerAdi == mekan.ad || metreArasi(n.nokta, mekan.konum) <= 5;

/// Yer sayfasında görünecek tek not: en çok teşekkür alan, teşekkür yoksa ya
/// da eşitse en yenisi (Müslüm, 30 Aralık 2026). Solmuş not öne çıkmaz.
AnlikNot? oneCikanNot(List<AnlikNot> notlar) {
  AnlikNot? secilen;
  for (final n in notlar) {
    if (n.soldu) continue;
    if (secilen == null ||
        n.tesekkur > secilen.tesekkur ||
        (n.tesekkur == secilen.tesekkur && n.zaman.isAfter(secilen.zaman))) {
      secilen = n;
    }
  }
  return secilen;
}

/// "Gezginlerden": yer sayfasında tek bir not gösterir, öbürleri "Tümünü
/// gör" ile ayrı pencerede açılır. Orada olan ya da daha önce uğramış olan
/// not, fotoğraf ve sesi buradan paylaşır. Uzaktan bakan bölümü yalnız not
/// varsa ve düğmesiz görür (Müslüm, 30 Aralık 2026: "uzaktan bakan için
/// ekranda fazlalık").
class YerAnlikNotlari extends StatefulWidget {
  const YerAnlikNotlari({
    super.key,
    required this.mekan,
    required this.sunucu,
    required this.yakinda,
    this.testNotlari,
  });

  final Mekan mekan;
  final Sunucu sunucu;
  final bool yakinda;

  /// Fotoğraf paylaşmak için; yoksa fotoğraf düğmesi çıkmaz.
  final TestNotlari? testNotlari;

  @override
  State<YerAnlikNotlari> createState() => _YerAnlikNotlariState();
}

class _YerAnlikNotlariState extends State<YerAnlikNotlari> {
  PilotBolge? _sehir;
  List<AnlikNot>? _notlar;
  bool _hata = false;

  @override
  void initState() {
    super.initState();
    _sehir = bolgeBul(pilotBolgeler, widget.mekan.konum);
    _yukle();
  }

  Future<void> _yukle() async {
    final sehir = _sehir;
    if (sehir == null) return;
    if (_hata) setState(() => _hata = false);
    try {
      final tumu = await widget.sunucu.anlikNotlar(sehir.id);
      if (!mounted) return;
      setState(
        () => _notlar = [
          for (final n in tumu)
            if (yerinNotuMu(n, widget.mekan)) n,
        ]..sort((a, b) => b.zaman.compareTo(a.zaman)),
      );
    } catch (_) {
      if (mounted) setState(() => _hata = true);
    }
  }

  Future<void> _panelAc({required bool baslangictaYaz}) async {
    final sehir = _sehir;
    if (sehir == null) return;
    await molaPaneliAc<void>(
      context,
      builder: (ctx) => _YerNotlariPaneli(
        mekan: widget.mekan,
        sehir: sehir,
        sunucu: widget.sunucu,
        yakinda: widget.yakinda,
        ilkNotlar: _notlar ?? const <AnlikNot>[],
        baslangictaYaz: baslangictaYaz,
        onDegisti: (guncel) {
          if (mounted) {
            setState(() {
              _notlar = guncel;
              _hata = false;
            });
          }
        },
      ),
    );
  }

  Widget _govde(BuildContext context) {
    final soluk = TextStyle(color: MolaRenk.metinIkincil, fontSize: 13);
    final notlar = _notlar;
    if (notlar == null) {
      if (!_hata) {
        // Yüklenirken yer tutar; altındaki yazılar zıplamaz.
        return Text(' ', style: soluk);
      }
      return Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(ceviri.notlarYuklenemedi, style: soluk),
          TextButton(
            key: const ValueKey('yer-not-yenile'),
            onPressed: _yukle,
            child: Text(ceviri.yenidenDene),
          ),
        ],
      );
    }
    final n = oneCikanNot(notlar);
    if (n == null) {
      return Text(
        ceviri.yerNotuYok,
        key: const ValueKey('yer-not-yok'),
        style: soluk,
      );
    }
    return InkWell(
      key: ValueKey('yer-not-one-cikan-${n.id}'),
      onTap: () => _panelAc(baslangictaYaz: false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            n.metin,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(anlikNotZamani(n.zaman), style: soluk),
              if (n.tesekkur > 0) ...[
                const SizedBox(width: 10),
                Icon(
                  n.benimTesekkur ? Icons.favorite : Icons.favorite_border,
                  size: 14,
                  color: MolaRenk.altin,
                ),
                const SizedBox(width: 3),
                Text(
                  '${n.tesekkur}',
                  style: TextStyle(
                    color: MolaRenk.altin,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notVar = _sehir != null;
    final sayi = _notlar?.length ?? 0;
    if (!widget.yakinda && sayi == 0) return const SizedBox.shrink();
    final testNotlari = widget.testNotlari;
    Widget dugme(String anahtar, IconData ikon, String yazi, VoidCallback f) =>
        TextButton.icon(
          key: ValueKey(anahtar),
          onPressed: f,
          style: TextButton.styleFrom(
            foregroundColor: MolaRenk.altin,
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          icon: Icon(ikon, size: 18),
          label: Text(yazi),
        );
    return Padding(
      key: const ValueKey('yer-anlik-notlari'),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: CamKutu(
        dolgu: const EdgeInsets.fromLTRB(14, 8, 14, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    sayi > 0
                        ? '${ceviri.gezginlerden} · $sayi'
                        : ceviri.gezginlerden,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  if (sayi > 0)
                    TextButton(
                      key: const ValueKey('yer-not-tumu'),
                      onPressed: () => _panelAc(baslangictaYaz: false),
                      style: TextButton.styleFrom(
                        foregroundColor: MolaRenk.altin,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                      ),
                      child: Text(ceviri.tumunuGor),
                    )
                  else
                    const SizedBox(height: 34),
                ],
              ),
            ),
            if (notVar) _govde(context),
            const SizedBox(height: 4),
            if (widget.yakinda)
              Wrap(
                spacing: 4,
                children: [
                  if (notVar)
                    dugme(
                      'yer-not-ac',
                      Icons.edit_outlined,
                      ceviri.notBirak,
                      () => _panelAc(baslangictaYaz: true),
                    ),
                  if (testNotlari != null)
                    dugme(
                      'yer-foto-paylas',
                      Icons.add_a_photo_outlined,
                      ceviri.fotografKisa,
                      () => geriBildirimAc(
                        context,
                        testNotlari: testNotlari,
                        tur: GeriBildirimTuru.fotograf,
                        mekan: widget.mekan,
                      ),
                    ),
                  if (!kIsWeb)
                    dugme(
                      'yer-ses-anlat',
                      Icons.mic_none,
                      ceviri.sesKaydi,
                      () => sesKaydiAc(context, widget.mekan, widget.sunucu),
                    ),
                ],
              ),
            if (!widget.yakinda) const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}

class _YerNotlariPaneli extends StatefulWidget {
  const _YerNotlariPaneli({
    required this.mekan,
    required this.sehir,
    required this.sunucu,
    required this.yakinda,
    required this.ilkNotlar,
    required this.baslangictaYaz,
    required this.onDegisti,
  });

  final Mekan mekan;
  final PilotBolge sehir;
  final Sunucu sunucu;
  final bool yakinda;
  final List<AnlikNot> ilkNotlar;
  final bool baslangictaYaz;
  final ValueChanged<List<AnlikNot>> onDegisti;

  @override
  State<_YerNotlariPaneli> createState() => _YerNotlariPaneliState();
}

class _YerNotlariPaneliState extends State<_YerNotlariPaneli> {
  final _metin = TextEditingController();
  late List<AnlikNot> _notlar = [...widget.ilkNotlar];
  late bool _formAcik = widget.baslangictaYaz && widget.yakinda;
  bool _gonderiyor = false;

  /// Pencerenin içinde görünür; alttan çıkan haber pencerenin arkasında
  /// kalırdı.
  String? _mesaj;

  @override
  void dispose() {
    _metin.dispose();
    super.dispose();
  }

  void _soyle(String mesaj) {
    if (mounted) setState(() => _mesaj = mesaj);
  }

  Future<void> _yukle() async {
    try {
      final tumu = await widget.sunucu.anlikNotlar(widget.sehir.id);
      if (!mounted) return;
      final uygun = [
        for (final n in tumu)
          if (yerinNotuMu(n, widget.mekan)) n,
      ]..sort((a, b) => b.zaman.compareTo(a.zaman));
      setState(() => _notlar = uygun);
      widget.onDegisti(uygun);
    } catch (_) {
      // Mevcut liste korunur.
    }
  }

  Future<void> _paylas() async {
    final metin = _metin.text.trim();
    if (metin.isEmpty || _gonderiyor) return;
    setState(() {
      _gonderiyor = true;
      _mesaj = null;
    });
    try {
      await widget.sunucu.anlikNotYaz(
        sehir: widget.sehir.id,
        yerAdi: widget.mekan.ad,
        nokta: widget.mekan.konum,
        metin: metin,
      );
      _metin.clear();
      FocusManager.instance.primaryFocus?.unfocus();
      if (mounted) setState(() => _formAcik = false);
      await _yukle();
    } catch (e) {
      final s = '$e';
      _soyle(
        s.contains('Biraz bekle')
            ? ceviri.ikiNotArasindaBirDakikaOlmali
            : s.contains('uygunsuz')
            ? ceviri.nottaUygunOlmayanBirSozVar
            : sinirMesaji(e) ?? ceviri.notGonderilemedi,
      );
    } finally {
      if (mounted) setState(() => _gonderiyor = false);
    }
  }

  Future<void> _tepki(AnlikNot n, {required bool yanlis}) async {
    if (_mesaj != null) setState(() => _mesaj = null);
    try {
      final yeni = await widget.sunucu.anlikNotTepki(n.id, yanlis: yanlis);
      if (!mounted) return;
      final guncel = [
        for (final x in _notlar)
          x.id == n.id
              ? x.tepkiyle(
                  tesekkurEtti: yanlis ? null : yeni,
                  yanlisDedi: yanlis ? yeni : null,
                )
              : x,
      ];
      setState(() => _notlar = guncel);
      widget.onDegisti(guncel);
    } catch (_) {
      _soyle(ceviri.suAnOlmadiBirazSonraDene);
    }
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return ConstrainedBox(
      key: const ValueKey('yer-notlari-paneli'),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.78,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.mekan.ad,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: yazi.titleLarge,
                      ),
                      Text(
                        arapcaMi
                            ? 'ملاحظات لحظية · ${_notlar.length}'
                            : dil(
                                'Anlık notlar · ${_notlar.length}',
                                'Live notes · ${_notlar.length}',
                              ),
                        style: TextStyle(
                          color: MolaRenk.metinIkincil,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          if (_mesaj case final m?)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  m,
                  key: const ValueKey('yer-not-mesaj'),
                  style: TextStyle(color: MolaRenk.uyari),
                ),
              ),
            ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.fromLTRB(
                16,
                12,
                16,
                20 + MediaQuery.viewPaddingOf(context).bottom,
              ),
              children: [
                if (widget.yakinda) ...[
                  if (!_formAcik)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: OutlinedButton.icon(
                        key: const ValueKey('yer-not-form-ac'),
                        onPressed: () => setState(() => _formAcik = true),
                        icon: const Icon(Icons.bolt, size: 19),
                        label: Text(
                          arapcaMi
                              ? 'اترك ملاحظة من هنا'
                              : dil(
                                  'Buradan anlık not bırak',
                                  'Leave a live note here',
                                ),
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CamKutu(
                        dolgu: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextField(
                              key: const ValueKey('yer-not-alani'),
                              controller: _metin,
                              maxLength: anlikNotSinir,
                              minLines: 1,
                              maxLines: 3,
                              textCapitalization: TextCapitalization.sentences,
                              decoration: InputDecoration(
                                hintText:
                                    ceviri.kisaBirNotYazCevredekilerGorsun,
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                            if (_metin.text.isEmpty) ...[
                              const SizedBox(height: 6),
                              _IpucuSatiri(
                                onSec: (s) => setState(() {
                                  _metin.value = TextEditingValue(
                                    text: s,
                                    selection: TextSelection.collapsed(
                                      offset: s.length,
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 8),
                            ],
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () =>
                                      setState(() => _formAcik = false),
                                  child: Text(ceviri.vazgec),
                                ),
                                const SizedBox(width: 8),
                                FilledButton(
                                  key: const ValueKey('yer-not-paylas'),
                                  onPressed:
                                      _metin.text.trim().isEmpty || _gonderiyor
                                      ? null
                                      : _paylas,
                                  child: Text(ceviri.paylas),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
                if (_notlar.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      arapcaMi
                          ? 'لا توجد ملاحظات لحظية هنا بعد. شارك ملاحظة قيّمة مع المسافرين.'
                          : dil(
                              'Henüz buradan bir anlık not yok. Değerli bir gözlem paylaşabilirsin.',
                              'No live notes from here yet. Share a helpful observation.',
                            ),
                      style: TextStyle(color: MolaRenk.metinIkincil),
                    ),
                  )
                else
                  for (final n in _notlar)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _NotKarti(
                        not: n,
                        tesekkur: () => _tepki(n, yanlis: false),
                        yanlis: () => _tepki(n, yanlis: true),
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

class _IpucuSatiri extends StatelessWidget {
  const _IpucuSatiri({required this.onSec});
  final ValueChanged<String> onSec;

  @override
  Widget build(BuildContext context) {
    final ipuclari = anlikNotIpuclari();
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (var i = 0; i < ipuclari.length; i++)
          ActionChip(
            key: ValueKey('not-ipucu-$i'),
            visualDensity: VisualDensity.compact,
            label: Text(ipuclari[i], style: const TextStyle(fontSize: 12)),
            onPressed: () => onSec(ipuclari[i]),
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
    this.yereGit,
    this.rotaCiz,
  });

  final AnlikNot not;
  final VoidCallback tesekkur;
  final VoidCallback yanlis;
  final VoidCallback? yereGit;
  final VoidCallback? rotaCiz;

  @override
  Widget build(BuildContext context) {
    final n = not;
    final baslik = Text(
      buyukHarf(n.yerAdi),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: MolaRenk.altin,
        fontWeight: FontWeight.w700,
        fontSize: 11.5,
        letterSpacing: 0.8,
      ),
    );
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
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: notYerAdi(baslik, yereGit),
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
            Row(
              children: [
                Expanded(
                  child: !n.benim
                      ? Wrap(
                          spacing: 4,
                          children: [
                            TextButton.icon(
                              key: ValueKey('anlik-tesekkur-${n.id}'),
                              onPressed: tesekkur,
                              icon: Icon(
                                n.benimTesekkur
                                    ? Icons.favorite
                                    : Icons.favorite_border,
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
                      : Padding(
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
                ),
                if (rotaCiz != null)
                  TextButton(
                    key: ValueKey('anlik-yere-git-${n.id}'),
                    onPressed: rotaCiz,
                    style: TextButton.styleFrom(
                      foregroundColor: MolaRenk.altin,
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          yereGitYazisi(),
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        const Icon(Icons.directions_walk, size: 16),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
