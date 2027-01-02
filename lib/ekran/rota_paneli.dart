part of 'harita_ekrani.dart';

/// Rota ekranı (Müslüm'ün onayladığı ön izleme, 31 Aralık 2026).
///
/// Rota seçerken üstte hedef, altta kısa bir pencere; yoldayken üstte dönüş,
/// altta ince süre şeridi. Harita ikisinin arasında açık kalır: kutuların
/// boyu ekranda ölçülür, rota ve konum işareti o alana yerleştirilir.

/// "18:36"
String _saatDakika(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:'
    '${t.minute.toString().padLeft(2, '0')}';

/// Varış saati; bugün değilse günüyle: "yarın 02:10", "pazar 20:32". Bir
/// haftadan uzaksa tarih yazar (Müslüm, 1 Ocak 2027: 52 saatlik yolda yalnız
/// "20:32" yazıyordu).
String varisYazisi(DateTime simdi, Duration sure) {
  final v = simdi.add(sure);
  final gun = DateTime.utc(
    v.year,
    v.month,
    v.day,
  ).difference(DateTime.utc(simdi.year, simdi.month, simdi.day)).inDays;
  return switch (gun) {
    0 => _saatDakika(v),
    1 => '$yarinYazisi ${_saatDakika(v)}',
    < 7 => '${gunAdi(v.weekday)} ${_saatDakika(v)}',
    _ => hatiraTarihi(v),
  };
}

/// Şeritte yazan dakika; varış saati de bununla hesaplanır ki tutsun.
int _dakika(double saniye) => math.max(1, (saniye / 60).ceil());

/// Çocuğunun boyu değişince haber verir. Haber çizimden sonra gelir; ekran
/// onunla haritanın görünen alanını yeniden hesaplar.
class _BoyutBildiren extends SingleChildRenderObjectWidget {
  const _BoyutBildiren({required this.degisti, super.child});

  final ValueChanged<Size> degisti;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _BoyutCizimi(degisti);

  @override
  void updateRenderObject(BuildContext context, _BoyutCizimi cizim) =>
      cizim.degisti = degisti;
}

class _BoyutCizimi extends RenderProxyBox {
  _BoyutCizimi(this.degisti);

  ValueChanged<Size> degisti;
  Size? _son;

  @override
  void performLayout() {
    super.performLayout();
    if (_son == size) return;
    final yeni = _son = size;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (attached && _son == yeni) degisti(yeni);
    });
  }
}

/// Üstteki hedef kutusu: nereden, nereye ve kapat düğmesi.
class _RotaBasligi extends StatelessWidget {
  const _RotaBasligi({
    required this.hedef,
    required this.nereden,
    required this.ikon,
    required this.renk,
    required this.kapat,
    this.durakBilgisi,
  });

  final RotaHedefi hedef;
  final String nereden;
  final IconData ikon;
  final Color renk;
  final VoidCallback kapat;

  /// Rotam yürünüyorsa "Rotam · durak 2/5"; başlangıcın yerine yazar.
  final String? durakBilgisi;

  @override
  Widget build(BuildContext context) {
    return CamKutu(
      key: const ValueKey('rota-basligi'),
      dolgu: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: MolaRenk.zemin,
              border: Border.all(color: MolaRenk.altin, width: 2),
            ),
            child: Icon(ikon, size: 18, color: renk),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (durakBilgisi != null)
                  Text(
                    durakBilgisi!,
                    key: const ValueKey('durak-bilgisi'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: MolaRenk.altin, fontSize: 13),
                  )
                else
                  Text(
                    nereden,
                    style: TextStyle(
                      color: MolaRenk.metinIkincil,
                      fontSize: 13,
                    ),
                  ),
                Text(
                  hedef.ad,
                  key: const ValueKey('rota-hedefi'),
                  semanticsLabel: ceviri.rota0(hedef.ad),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontSize: 22, height: 1.15),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: ceviri.rotayiKapat,
            icon: const Icon(Icons.close),
            onPressed: kapat,
          ),
        ],
      ),
    );
  }
}

/// Alttaki pencerelerin ortak zemini: ekranın altına yapışık, üst köşeleri
/// yuvarlak. Harita kasmasın diye bulanıklık yok.
class _AltPencere extends StatelessWidget {
  const _AltPencere({
    super.key,
    required this.altPay,
    required this.child,
    this.tutamac,
  });

  /// Telefonun kendi düğmelerinin yüksekliği.
  final double altPay;
  final Widget child;
  final Widget? tutamac;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: MolaRenk.zemin,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: EdgeInsets.only(bottom: altPay),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [tutamac ?? const SizedBox(height: 8), child],
          ),
        ),
      ),
    );
  }
}

/// Rota seçerken alttaki pencere: ulaşım türleri, süre, yol bilgileri,
/// yoldaki MOLA yerleri ve "Yola çık". Bilgi çerçevesine dokununca ya da
/// pencere yukarı çekilince ayrıntı açılır: en dik yer, ilk bank, ilk
/// merdiven (Müslüm'ün onayladığı ön izleme, 2 Ocak 2027).
class _RotaKarti extends StatefulWidget {
  const _RotaKarti({
    required this.altPay,
    required this.enCok,
    required this.kusUcusu,
    required this.yol,
    required this.araniyor,
    this.ozellik,
    required this.ulasim,
    required this.ulasimSec,
    required this.dakika,
    required this.yolUstu,
    required this.durakMi,
    required this.yolUstuSec,
    required this.disHaritaya,
    required this.varisBekleniyor,
    required this.simdi,
    this.sonrakiDurak,
    this.uzunOneri = false,
    this.yolaCik,
    this.sayilar = bosSayilar,
    this.aydinlatma,
    this.rotamiGonder,
    this.kapaliUyari,
  });

  final double altPay;

  /// Düğmelerin üstündeki kısmın en çok yüksekliği; sığmayan kaydırılır.
  final double enCok;

  /// Akşam ve gece: yolun aydınlatma özeti; gündüz ya da bilinmiyorsa boş.
  final AydinlatmaOzeti? aydinlatma;

  /// Hedef şu an ziyarete kapalıysa nedeniyle birlikte uyarı.
  final String? kapaliUyari;

  /// Hedefi ve tahmini varış saatini birine gönderir.
  final VoidCallback? rotamiGonder;

  /// Yol boyunca oturacak yer ve tuvalet sayısı.
  final YolSayilari sayilar;

  /// Dönüş dönüş yol tarifini başlatır; yol bulunmadıysa boştur.
  final VoidCallback? yolaCik;

  /// Hedef uzak: önce toplu taşıma önerilir, yürüme yolu aranmadı.
  final bool uzunOneri;

  /// Şu anki durağı atlayıp sıradakine geçer; son duraksa boş.
  final VoidCallback? sonrakiDurak;

  /// Rotanın yakınından geçtiği MOLA yerleri, yoldaki sırasıyla.
  final List<YoldakiYer> yolUstu;
  final ValueChanged<Mekan> yolUstuSec;

  /// Yer bu rotaya durak olarak eklendi mi? Uzaklığı yerine "durağın" yazar.
  final bool Function(String mekanId) durakMi;

  /// Araba ve toplu taşıma; boşsa düğmeler görünmez.
  final ValueChanged<DisUlasim>? disHaritaya;

  /// Kullanıcı başka uygulamayla gidiyor; varınca MOLA haber verecek.
  final bool varisBekleniyor;

  /// Konum bilinmiyorsa null.
  final double? kusUcusu;
  final Yol? yol;
  final bool araniyor;

  /// Yolun ayırt edici yanı, ör. "En kısa".
  final String? ozellik;
  final UlasimTuru ulasim;

  /// Boşsa yol servisi yoktur; yalnız kuş uçuşu yürüyüş gösterilir.
  final ValueChanged<UlasimTuru>? ulasimSec;

  /// Bir türün süresi (dakika); bilinmiyorsa boş.
  final int? Function(UlasimTuru) dakika;
  final DateTime simdi;

  @override
  State<_RotaKarti> createState() => _RotaKartiState();
}

class _RotaKartiState extends State<_RotaKarti>
    with SingleTickerProviderStateMixin {
  bool _acik = false;

  /// Ayrıntının açıldığını ilk üç rotada küçük bir kıpırtı gösterir.
  late final AnimationController _kipirti = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  static const _kipirtiAnahtari = 'mola.rota.kipirti';
  bool _kipirdadi = false;

  @override
  void dispose() {
    _kipirti.dispose();
    super.dispose();
  }

  Future<void> _kipirdat() async {
    if (_kipirdadi) return;
    _kipirdadi = true;
    try {
      final p = await SharedPreferences.getInstance();
      final kac = p.getInt(_kipirtiAnahtari) ?? 0;
      if (kac >= 3 || !mounted || _acik) return;
      await p.setInt(_kipirtiAnahtari, kac + 1);
      if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
      await _kipirti.forward(from: 0);
    } catch (_) {
      // Ayar okunamazsa kıpırtı olmaz.
    }
  }

  /// Yolun bilinen bilgileri: kısa hâli tek sırada, uzunu ayrıntıda.
  /// Bilinmeyen ya da yolda olmayan yazılmaz.
  List<_YolBilgisi> get _bilgiler {
    final w = widget;
    final y = w.yol;
    if (y == null) return const [];
    final yk = y.yokus;
    final z = y.zemin;
    final a = w.aydinlatma;
    // Uzun yolda yalnız bizim şehirlerdekiler sayılır; eksik sayı yazılmaz.
    final s = y.metre <= enUzakRotaMetresi ? w.sayilar : bosSayilar;
    String? ilk(int kac, double? metre) => metre == null
        ? null
        : kac == 1
        ? ceviri.uzaklik0Sonra(mesafeYazisi(_onluk(metre)))
        : ceviri.ilki0Sonra(mesafeYazisi(_onluk(metre)));
    return [
      if (yk != null)
        _YolBilgisi(
          ad: 'yokus',
          ikon: yk.duzMu ? Icons.trending_flat : Icons.trending_up,
          kisa: yk.duzMu
              ? ceviri.duzYol
              : yk.dikYokusMetre >= 50
              ? ceviri.dikYokus
              : yk.hafifMi
              ? ceviri.hafifYokus
              : ceviri.yokusluYol,
          uzun: yk.duzMu ? null : _yokusAyrintisi(yk),
          renk: yk.duzMu ? MolaRenk.zumrut : MolaRenk.bakir,
        ),
      if (a != null)
        _YolBilgisi(
          ad: 'aydinlik',
          ikon: Icons.light_outlined,
          kisa:
              '${ceviri.yuzde0((a.aydinlik * 100).round())} ${ceviri.aydinlik}',
          acikYazi: a.yazi,
        ),
      if (s.oturma > 0)
        _YolBilgisi(
          ad: 'oturma',
          ikon: Icons.chair_alt_outlined,
          kisa: ceviri.m0Bank(s.oturma),
          uzun: ilk(s.oturma, s.ilkOturma),
        ),
      if (z != null && z.merdiven > 0)
        _YolBilgisi(
          ad: 'merdiven',
          ikon: Icons.stairs_outlined,
          kisa: ceviri.m0Merdiven(z.merdiven),
          uzun: ilk(z.merdiven, z.ilkMerdiven),
        ),
      if (s.tuvalet > 0)
        _YolBilgisi(
          ad: 'tuvalet',
          ikon: Icons.wc,
          kisa: ceviri.m0Tuvalet(s.tuvalet),
          uzun: ilk(s.tuvalet, s.ilkTuvalet),
        ),
      // Taş, toprak ya da bozuk zemin yalnız ayrıntıda yazar.
      if (z != null &&
          (z.temizMi || z.arnavutMetre >= 20 || z.bozukMetre >= 20))
        _YolBilgisi(
          ad: 'zemin',
          ikon: z.temizMi ? Icons.accessible : Icons.texture,
          acikYazi: z.temizMi
              ? z.yazi
              : YolZemini(
                  arnavutMetre: z.arnavutMetre,
                  bozukMetre: z.bozukMetre,
                ).yazi,
        ),
    ];
  }

  static double _onluk(double m) =>
      m < 1000 ? math.max(10, (m / 10).round() * 10) : m;

  /// "240 m çıkış · en dik 3. km'de, %7 (4°)"
  String _yokusAyrintisi(YokusOzeti yk) {
    final yer = yk.tepeYeri;
    return [
      ceviri.m0MCikis(yk.tirmanis.round()),
      if (yer != null && yk.tepeEgim >= 3)
        ceviri.enDik0Yuzde1Derece2(
          yer < 1000
              ? ceviri.metre0De(_onluk(yer).round())
              : ceviri.km0De(yer ~/ 1000 + 1),
          yk.tepeEgim.round(),
          (math.atan(yk.tepeEgim / 100) * 180 / math.pi).round(),
        ),
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final yazi = Theme.of(context).textTheme;
    final bilgiler = _bilgiler;
    final cekilir = bilgiler.isNotEmpty;
    if (cekilir) unawaited(_kipirdat());
    final acik = _acik && cekilir;
    void ac(bool v) {
      if (cekilir && _acik != v) setState(() => _acik = v);
    }

    return GestureDetector(
      onVerticalDragEnd: (d) {
        final h = d.primaryVelocity ?? 0;
        if (h.abs() > 80) ac(h < 0);
      },
      child: AnimatedBuilder(
        animation: _kipirti,
        builder: (_, c) => Transform.translate(
          // Bir kez hafifçe yükselip yerine oturur.
          offset: Offset(0, -12 * math.sin(_kipirti.value * math.pi)),
          child: c,
        ),
        child: _AltPencere(
          key: const ValueKey('rota-karti'),
          altPay: w.altPay,
          tutamac: Semantics(
            button: cekilir,
            label: !cekilir
                ? null
                : acik
                ? ceviri.yolAyrintilariniKapat
                : ceviri.yolAyrintilariniAc,
            child: InkWell(
              key: const ValueKey('rota-tutamac'),
              onTap: cekilir ? () => ac(!acik) : null,
              child: SizedBox(
                height: 22,
                child: Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: MolaRenk.altin.withValues(
                        alpha: cekilir ? 0.7 : 0.3,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Büyük yazıda pencere haritayı yutmasın: üst kısmı kayar,
              // düğmeler hep görünür.
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: w.enCok),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (w.ulasimSec != null || w.disHaritaya != null)
                        _turler(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: _ozet(yazi),
                      ),
                      ..._uyarilar(),
                      if (cekilir) _bilgiCercevesi(bilgiler, acik, ac),
                      if (w.yolUstu.isNotEmpty) _yoldakiler(),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: _dugmeler(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Çerçeve düğme gibi durur ki ayrıntının açıldığı anlaşılsın; oku kapalıyken
  /// yukarı, açıkken aşağı bakar.
  Widget _bilgiCercevesi(
    List<_YolBilgisi> bilgiler,
    bool acik,
    ValueChanged<bool> ac,
  ) {
    final buyuk = MediaQuery.textScalerOf(context).scale(1) > 1.2;
    final kisalar = [
      for (final b in bilgiler)
        if (b.kisa != null) b.kisaSatir(),
    ];
    final Widget icerik;
    if (acik) {
      icerik = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          for (final b in bilgiler) b.uzunSatir(),
          if (widget.yol?.vapurlar.isNotEmpty ?? false)
            Text(
              ceviri.vapurBeklemesiSureyeEklenmedi,
              style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
            ),
          Text(
            ceviri.yolKaynagi,
            key: const ValueKey('rota-kaynak'),
            style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 10.5),
          ),
        ],
      );
    } else if (kisalar.isEmpty) {
      icerik = Text(
        ceviri.ayrintilarIcinDokun,
        style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12.5),
      );
    } else if (buyuk || kisalar.length > 4) {
      // Küçültmek yerine ikinci sıraya geçer.
      icerik = Wrap(spacing: 14, runSpacing: 5, children: kisalar);
    } else {
      icerik = FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Row(spacing: 11, children: kisalar),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
      child: Semantics(
        button: true,
        expanded: acik,
        hint: acik ? ceviri.yolAyrintilariniKapat : ceviri.ayrintilarIcinDokun,
        child: Material(
          color: MolaRenk.altin.withValues(alpha: 0.07),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: MolaRenk.altin.withValues(alpha: 0.35)),
          ),
          child: InkWell(
            key: const ValueKey('rota-bilgileri'),
            customBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () => ac(!acik),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(9, 7, 5, 7),
              child: Row(
                crossAxisAlignment: acik
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  Expanded(child: icerik),
                  const SizedBox(width: 4),
                  Icon(
                    acik ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                    size: 20,
                    color: MolaRenk.altin,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _turler() {
    final w = widget;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            if (w.ulasimSec != null)
              for (final t in UlasimTuru.values)
                Expanded(
                  flex: 8,
                  child: _TurKutusu(
                    anahtar: ValueKey('ulasim-${t.name}'),
                    ikon: ulasimIkonu(t),
                    etiket: t.etiket,
                    dakika: w.uzunOneri ? null : w.dakika(t),
                    secili: !w.uzunOneri && w.ulasim == t,
                    onTap: () => w.ulasimSec!(t),
                  ),
                ),
            if (w.disHaritaya != null)
              for (final t in DisUlasim.values)
                Expanded(
                  flex: 5,
                  child: _TurKutusu(
                    anahtar: ValueKey('dis-${t.name}'),
                    ikon: t == DisUlasim.toplu
                        ? Icons.directions_bus
                        : Icons.directions_car,
                    etiket: ceviri.m0BaskaUygulamadaAcilir(t.etiket),
                    disarida: true,
                    onTap: () => w.disHaritaya!(t),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  /// Süre, uzunluk, özellik ve varış saati tek sırada. Dar ekranda biraz
  /// küçülür; yazı büyükse süre üstte, gerisi altında durur.
  Widget _ozet(TextTheme yazi) {
    final w = widget;
    final y = w.yol;
    final kus = w.kusUcusu;
    if (y != null) {
      return Semantics(
        label: ceviri.m0Yaklasik1Dk2(
          mesafeYazisi(y.metre),
          dakikaYazisi(y.dakika),
          w.ulasim.kisa,
        ),
        child: KeyedSubtree(
          key: const ValueKey('rota-bilgi'),
          child: _tekSira(yazi, y),
        ),
      );
    }
    final String bilgi;
    if (w.araniyor) {
      bilgi = ceviri.yolAraniyor;
    } else if (kus == null) {
      bilgi = ceviri.konumunBilinmiyorYolKonumunGelinceCizilir;
    } else if (w.uzunOneri) {
      bilgi = ceviri.kusUcusu0YurumekIcinUzun(mesafeYazisi(kus));
    } else {
      bilgi = ceviri.kusUcusu0Yaklasik1Dk(
        mesafeYazisi(kus),
        dakikaYazisi(yuruyusDakikasi(kus)),
      );
    }
    return Text(
      bilgi,
      key: const ValueKey('rota-bilgi'),
      style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 15),
    );
  }

  Widget _tekSira(TextTheme yazi, Yol y) {
    final sure = Text(
      dakikaYazisi(y.dakika),
      style: yazi.titleLarge?.copyWith(
        fontSize: 22,
        height: 1.15,
        color: MolaRenk.altin,
      ),
    );
    final gerisi = Text(
      [
        mesafeYazisi(y.metre),
        ?widget.ozellik,
        ceviri.varis0(varisYazisi(widget.simdi, Duration(minutes: y.dakika))),
      ].join(' · '),
      style: TextStyle(color: MolaRenk.metin, fontSize: 13.5),
    );
    if (MediaQuery.textScalerOf(context).scale(1) > 1.2) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [sure, gerisi],
      );
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [sure, const SizedBox(width: 8), gerisi],
      ),
    );
  }

  /// Gözden kaçmaması gereken satırlar; pencere kısayken de görünür.
  List<Widget> _uyarilar() {
    final w = widget;
    final y = w.yol;
    Widget pay(Widget c) =>
        Padding(padding: const EdgeInsets.fromLTRB(16, 4, 16, 0), child: c);
    return [
      if (w.kapaliUyari != null)
        pay(
          _satir(
            Icons.lock_outline,
            w.kapaliUyari!,
            MolaRenk.uyari,
            anahtar: const ValueKey('rota-kapali-uyari'),
          ),
        ),
      if (y?.basamaksizDogrulanamadi ?? false)
        pay(
          _satir(
            Icons.stairs,
            ceviri.basamaksizYolSuAnBulunamadiBu,
            MolaRenk.uyari,
            anahtar: const ValueKey('rota-basamak-uyari'),
          ),
        ),
      // Yol bulunamadıysa düz çizginin ne olduğu söylenir.
      if (y == null &&
          !w.araniyor &&
          !w.uzunOneri &&
          w.kusUcusu != null &&
          w.ulasimSec != null)
        pay(
          _satir(
            Icons.info_outline,
            ceviri.yolCizilemedi,
            MolaRenk.altin,
            anahtar: const ValueKey('yol-cizilemedi'),
          ),
        ),
      if (y != null && y.vapurlar.isNotEmpty)
        pay(
          _satir(
            Icons.directions_boat_outlined,
            switch (y.vapurlar.map((v) => v.ad).where((a) => a.isNotEmpty)) {
              final adlar when adlar.isNotEmpty =>
                ceviri.vapur0SeferSaatlerineBak(adlar.toSet().join(', ')),
              _ => ceviri.vapurVarSeferSaatlerineBak,
            },
            MolaRenk.gok,
            anahtar: const ValueKey('rota-vapur'),
          ),
        ),
      if (w.varisBekleniyor)
        pay(
          _satir(
            Icons.notifications_none,
            ceviri.varincaMolaSanaHaberVerecek,
            MolaRenk.metinIkincil,
            anahtar: const ValueKey('varis-bekleniyor'),
          ),
        ),
    ];
  }

  Widget _satir(IconData ikon, String metin, Color renk, {Key? anahtar}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Icon(ikon, size: 17, color: renk),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                metin,
                key: anahtar,
                style: TextStyle(color: renk, fontSize: 14),
              ),
            ),
          ],
        ),
      );

  Widget _yoldakiler() {
    final w = widget;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SingleChildScrollView(
        key: const ValueKey('yol-ustu'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Text(
              ceviri.yolda,
              semanticsLabel: w.yolUstu.length == 1
                  ? ceviri.yolUstundeBirMolaYeriVar
                  : ceviri.yolUstunde0MolaYeriVar(w.yolUstu.length),
              style: TextStyle(color: MolaRenk.altin),
            ),
            const SizedBox(width: 10),
            for (final (:mekan, :metre) in w.yolUstu)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ActionChip(
                  key: ValueKey('yol-ustu-${mekan.id}'),
                  visualDensity: VisualDensity.compact,
                  avatar: Icon(
                    turIkonu(mekan.tur),
                    size: 16,
                    color: turRengi(mekan.tur),
                  ),
                  // Adın yanında yolun çizgisine uzaklığı yazar.
                  label: Text.rich(
                    TextSpan(
                      text: mekan.ad,
                      children: [
                        TextSpan(
                          text: w.durakMi(mekan.id)
                              ? ' · ${ceviri.duragin.toLowerCase()}'
                              : ' · ${mesafeYazisi(metre)}',
                          style: TextStyle(
                            color: w.durakMi(mekan.id)
                                ? MolaRenk.altin
                                : MolaRenk.metinIkincil,
                          ),
                        ),
                      ],
                    ),
                    semanticsLabel: ceviri.yer0Yola1Uzakta(
                      mekan.ad,
                      mesafeYazisi(metre),
                    ),
                  ),
                  onPressed: () => w.yolUstuSec(mekan),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _dugmeler() {
    final w = widget;
    Widget yazi(String s) => FittedBox(fit: BoxFit.scaleDown, child: Text(s));
    final uzun = w.uzunOneri && w.disHaritaya != null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (w.sonrakiDurak != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const ValueKey('sonraki-durak'),
              onPressed: w.sonrakiDurak,
              icon: const Icon(Icons.skip_next),
              label: Text(ceviri.buDuragiAtla),
            ),
          ),
        Row(
          spacing: 8,
          children: [
            if (uzun) ...[
              Expanded(
                child: FilledButton.icon(
                  key: const ValueKey('uzun-toplu'),
                  style: _inceDugme,
                  onPressed: () => w.disHaritaya!(DisUlasim.toplu),
                  icon: const Icon(Icons.directions_bus, size: 18),
                  label: yazi(ceviri.topluTasimaylaGit),
                ),
              ),
              Expanded(
                child: OutlinedButton.icon(
                  key: const ValueKey('uzun-araba'),
                  style: _inceDugme,
                  onPressed: () => w.disHaritaya!(DisUlasim.araba),
                  icon: const Icon(Icons.directions_car, size: 18),
                  label: yazi(ceviri.arabaylaGit),
                ),
              ),
            ] else ...[
              if (w.yolaCik != null)
                Expanded(
                  child: FilledButton.icon(
                    key: const ValueKey('yola-cik'),
                    style: _inceDugme,
                    onPressed: w.yolaCik,
                    icon: const Icon(Icons.navigation, size: 18),
                    label: yazi(ceviri.yolaCik),
                  ),
                ),
              if (w.rotamiGonder != null)
                Expanded(
                  child: OutlinedButton.icon(
                    key: const ValueKey('rotami-gonder'),
                    style: _inceDugme,
                    onPressed: w.rotamiGonder,
                    icon: const Icon(Icons.send_outlined, size: 18),
                    label: yazi(ceviri.rotamiGonder),
                  ),
                ),
            ],
          ],
        ),
      ],
    );
  }
}

/// Bir ulaşım türü: simgesi ve süresi. Toplu taşıma ve araba başka
/// uygulamada açıldığı için onlarda süre yerine dışarı oku durur.
class _TurKutusu extends StatelessWidget {
  const _TurKutusu({
    required this.anahtar,
    required this.ikon,
    required this.etiket,
    required this.onTap,
    this.dakika,
    this.secili = false,
    this.disarida = false,
  });

  final Key anahtar;
  final IconData ikon;
  final String etiket;
  final int? dakika;
  final bool secili;
  final bool disarida;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = dakika;
    return Semantics(
      button: true,
      selected: secili,
      label: d == null ? etiket : '$etiket, ${dakikaYazisi(d)}',
      excludeSemantics: true,
      onTap: onTap,
      child: Tooltip(
        message: etiket,
        excludeFromSemantics: true,
        child: Material(
          color: secili
              ? MolaRenk.zumrut.withValues(alpha: 0.22)
              : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: secili
                  ? MolaRenk.zumrut
                  : MolaRenk.altin.withValues(alpha: 0.4),
            ),
          ),
          child: InkWell(
            key: anahtar,
            customBorder: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 42),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 3),
                  Icon(
                    ikon,
                    size: 18,
                    color: secili ? MolaRenk.zumrut : MolaRenk.metin,
                  ),
                  const SizedBox(height: 2),
                  if (disarida)
                    Icon(
                      Icons.open_in_new,
                      size: 14,
                      color: MolaRenk.metinIkincil,
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          d == null ? '–' : dakikaYazisi(d),
                          maxLines: 1,
                          softWrap: false,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.2,
                            fontWeight: secili
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: MolaRenk.metin,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tek bir yol bilgisi: sırada kısası, ayrıntıda uzunu yazar.
class _YolBilgisi {
  const _YolBilgisi({
    required this.ad,
    required this.ikon,
    this.kisa,
    this.uzun,
    this.acikYazi,
    this.renk,
  });

  /// Anahtarlarda geçen ad: bilgi-yokus, rota-yokus.
  final String ad;
  final IconData ikon;

  /// "4 bank"; boşsa yalnız ayrıntıda görünür.
  final String? kisa;

  /// Ayrıntıda kısanın ardına eklenen: "ilki 600 m sonra".
  final String? uzun;

  /// Ayrıntıda kısanın yerine geçen tam cümle.
  final String? acikYazi;

  /// Öne çıkan bilgi (yokuş) kendi renginde ve kalın yazılır.
  final Color? renk;

  Widget kisaSatir() => Row(
    key: ValueKey('bilgi-$ad'),
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(ikon, size: 15, color: renk ?? MolaRenk.metinIkincil),
      const SizedBox(width: 4),
      Flexible(
        child: Text(
          kisa!,
          style: TextStyle(
            fontSize: 12.5,
            color: renk ?? MolaRenk.metin,
            fontWeight: renk == null ? FontWeight.w400 : FontWeight.w600,
          ),
        ),
      ),
    ],
  );

  Widget uzunSatir() => Row(
    key: ValueKey(ad == 'aydinlik' ? 'rota-aydinlatma' : 'rota-$ad'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 1),
        child: Icon(ikon, size: 15, color: renk ?? MolaRenk.metinIkincil),
      ),
      const SizedBox(width: 6),
      Expanded(
        child: Text.rich(
          TextSpan(
            text: acikYazi ?? kisa,
            style: TextStyle(
              fontWeight: acikYazi == null ? FontWeight.w600 : FontWeight.w400,
              color: renk ?? MolaRenk.metin,
            ),
            children: [
              if (uzun != null)
                TextSpan(
                  text: ' · $uzun',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: MolaRenk.metin,
                  ),
                ),
            ],
          ),
          style: const TextStyle(fontSize: 12.5),
        ),
      ),
    ],
  );
}

/// "Sola dön", "Düz devam et", "Vapura bin"...
String hareketYazisi(YolAdimi a) => a.vapurMu
    ? ceviri.vapuraBin
    : a.durakMi
    ? ceviri.duragin
    : switch (a.yon) {
        'left' => ceviri.solaDon,
        'right' => ceviri.sagaDon,
        'slight left' => ceviri.hafifSolaDon,
        'slight right' => ceviri.hafifSagaDon,
        'sharp left' => ceviri.keskinSolaDon,
        'sharp right' => ceviri.keskinSagaDon,
        'uturn' => ceviri.geriDon,
        _ => ceviri.duzDevamEt,
      };

/// Sonraki dönüş bundan yakınsa "Ardından" şeridi çıkar; uzaktaki dönüşü
/// şimdiden söylemek kafa karıştırır.
const ardindanMetresi = 150.0;

/// Yoldayken üstte duran dönüş şeridi: kaç metre sonra, hangi yola, ne yana.
class _DonusSeridi extends StatelessWidget {
  const _DonusSeridi({required this.hedef, required this.tarif});

  final RotaHedefi hedef;
  final YolTarifi tarif;

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final a = tarif.siradaki;
    final kalan = tarif.kalanMetre;
    final sonraki = tarif.sonraki;
    final adiyla = a != null && a.adiylaMi;
    final baslik = a == null || (a.komut.isEmpty && !adiyla)
        ? ceviri.m0YonundeIlerle(hedef.ad)
        : adiyla
        ? a.yolAdi
        : a.komut;
    final ardindan = a != null && sonraki != null && a.metre <= ardindanMetresi;
    const kose = Radius.circular(20);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: MolaRenk.zemin,
            borderRadius: BorderRadiusDirectional.only(
              topStart: kose,
              topEnd: kose,
              bottomEnd: kose,
              bottomStart: ardindan ? Radius.zero : kose,
            ),
            border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.7)),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 14, 12),
            child: Row(
              children: [
                Icon(donusIkonu(a), color: MolaRenk.altin, size: 48),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (kalan != null)
                        Text(
                          mesafeYazisi(kalan),
                          key: const ValueKey('tarif-donuse-kalan'),
                          style: yazi.titleLarge?.copyWith(
                            color: MolaRenk.altin,
                            fontSize: 28,
                            height: 1.1,
                          ),
                        ),
                      Text(
                        baslik,
                        key: const ValueKey('tarif-komut'),
                        style: TextStyle(
                          fontSize: 18,
                          height: 1.25,
                          fontWeight: FontWeight.w600,
                          color: MolaRenk.metin,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (adiyla)
                        Text(
                          hareketYazisi(a),
                          key: const ValueKey('tarif-hareket'),
                          style: TextStyle(
                            fontSize: 14.5,
                            color: MolaRenk.metinIkincil,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (ardindan)
          DecoratedBox(
            key: const ValueKey('tarif-ardindan'),
            decoration: BoxDecoration(
              color: MolaRenk.yuzey,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(14),
              ),
              border: Border.all(color: MolaRenk.altin.withValues(alpha: 0.4)),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              child: MergeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ceviri.ardindan,
                      style: TextStyle(fontSize: 14, color: MolaRenk.metin),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      donusIkonu(sonraki),
                      size: 20,
                      color: MolaRenk.altin,
                      semanticLabel: sonraki.varisMi
                          ? hedef.ad
                          : hareketYazisi(sonraki),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Yoldayken alttaki ince şerit: kalan süre, kalan yol ve varış saati.
class _SureSeridi extends StatelessWidget {
  const _SureSeridi({
    required this.altPay,
    required this.ulasim,
    required this.kalan,
    required this.hedef,
    required this.yaninda,
    required this.yanindakiniAc,
    required this.dinle,
    required this.simdi,
    required this.bitir,
  });

  final double altPay;
  final UlasimTuru ulasim;
  final ({double metre, double saniye})? kalan;

  /// Gidilen yerin adı; sürenin üstünde yazar.
  final String hedef;

  /// Şu an yanından geçilen MOLA yeri; yoksa satır çıkmaz.
  final YakinMekan? yaninda;
  final ValueChanged<YakinMekan> yanindakiniAc;

  /// Yanındaki yerin hikâyesini okur.
  final ValueChanged<Mekan> dinle;
  final DateTime simdi;
  final VoidCallback bitir;

  @override
  Widget build(BuildContext context) {
    final k = kalan;
    return _AltPencere(
      key: const ValueKey('tarif-karti'),
      altPay: altPay,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 2, 12, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton.outlined(
                  key: const ValueKey('tarifi-bitir'),
                  tooltip: ceviri.tarifiBitir,
                  onPressed: bitir,
                  style: IconButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    foregroundColor: MolaRenk.metin,
                    side: BorderSide(
                      color: MolaRenk.altin.withValues(alpha: 0.6),
                    ),
                  ),
                  icon: const Icon(Icons.close),
                ),
                Expanded(
                  child: MergeSemantics(
                    child: Column(
                      key: const ValueKey('tarif-kalan'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          hedef,
                          key: const ValueKey('tarif-hedef'),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                            color: MolaRenk.metin,
                          ),
                        ),
                        if (k != null) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                ulasimIkonu(ulasim),
                                size: 22,
                                color: MolaRenk.zumrut,
                                semanticLabel: ulasim.etiket,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  dakikaYazisi(_dakika(k.saniye)),
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        fontSize: 26,
                                        height: 1.1,
                                        color: MolaRenk.altin,
                                      ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${mesafeYazisi(k.metre)} · ${ceviri.varis0(varisYazisi(simdi, Duration(minutes: _dakika(k.saniye))))}',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14.5,
                              color: MolaRenk.metin,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                // Süre ortada kalsın: solda kapat düğmesi kadar boşluk.
                const SizedBox(width: 48),
              ],
            ),
            if (yaninda case final y?) _yanindaSatiri(y),
          ],
        ),
      ),
    );
  }

  /// Dokununca yerin sayfası açılır.
  Widget _yanindaSatiri(YakinMekan y) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: InkWell(
      key: ValueKey('tarif-yakin-${y.mekan.id}'),
      borderRadius: BorderRadius.circular(12),
      onTap: () => yanindakiniAc(y),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(turIkonu(y.mekan.tur), size: 18, color: turRengi(y.mekan.tur)),
            const SizedBox(width: 8),
            Flexible(
              child: Text.rich(
                TextSpan(
                  text: '${ceviri.hemenYaninda} ',
                  style: TextStyle(color: MolaRenk.altin),
                  children: [
                    TextSpan(
                      text: y.mekan.ad,
                      style: TextStyle(color: MolaRenk.metin),
                    ),
                  ],
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Tehlikeli yer dinlemeye davet etmez.
            if (!y.mekan.tehlikeli)
              TextButton(
                key: const ValueKey('tarif-dinle'),
                onPressed: () => dinle(y.mekan),
                child: Text(ceviri.dinle),
              ),
          ],
        ),
      ),
    ),
  );
}

/// Haritadaki yolların süre balonu (iki harita motorunda da aynı resim).
class _SureBalonu extends StatelessWidget {
  const _SureBalonu({required this.gorunum});

  final PinGorunumu gorunum;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: gorunum.boyut, painter: _GorunumBoyayici(gorunum));
}

class _GorunumBoyayici extends CustomPainter {
  const _GorunumBoyayici(this.gorunum);

  final PinGorunumu gorunum;

  @override
  void paint(Canvas c, Size boyut) => gorunum.ciz(c);

  @override
  bool shouldRepaint(_GorunumBoyayici eski) =>
      eski.gorunum.anahtar != gorunum.anahtar;
}
