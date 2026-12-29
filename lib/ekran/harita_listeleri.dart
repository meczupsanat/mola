part of 'harita_ekrani.dart';

/// Harita ekranının öneriler, listeler, hatıra ve puanlar (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaListeleri on _HaritaEkraniState {
  void _onerileriGoster() {
    final capa = _hareketsizlik.capa ?? _merkez;
    if (_oneriler.isEmpty || capa == null) return;
    _yerListesiGoster(
      kok: 'oneri',
      baslik: dil('Kısa bir yürüyüşe ne dersin?', 'How about a short walk?'),
      alt: dil(
        'Birini seçip orada biraz gezersen '
            '${HareketsizlikPuani.kesifPuani} puan kazanırsın.',
        'Pick one and spend a little time there to earn '
            '${HareketsizlikPuani.kesifPuani} points.',
      ),
      liste: _oneriler,
      capa: capa,
      alttakiler: [
        if (_sonOneriOturustan)
          Builder(
            builder: (ctx) => Wrap(
              spacing: 8,
              children: [
                for (final (yuk, yazi) in [
                  (susBirSaatYuku, dil('1 saat sus', 'Quiet for 1 hour')),
                  (susBugunYuku, dil('Bugün sus', 'Quiet for today')),
                ])
                  TextButton.icon(
                    key: ValueKey(yuk),
                    icon: const Icon(Icons.notifications_paused_outlined),
                    label: Text(yazi),
                    onPressed: () {
                      Navigator.pop(ctx);
                      _sus(yuk);
                    },
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// Hareketsizlik haberlerini bir süre susturur.
  void _sus(String yuk) {
    if (!_susma.uygula(yuk, _simdi()) || !mounted || !_onPlanda) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        key: const ValueKey('susma-haberi'),
        content: Text(
          yuk == susBirSaatYuku
              ? dil(
                  'Tamam, 1 saat yürüyüş önerisi göndermeyeceğim.',
                  'OK, no walk suggestions for an hour.',
                )
              : dil(
                  'Tamam, bugün yürüyüş önerisi göndermeyeceğim.',
                  'OK, no walk suggestions for the rest of today.',
                ),
        ),
      ),
    );
  }

  /// Radarındaki yerlerin şehrine gelince: o şehirdeki radar yerleri.
  void _radarListesiGoster() {
    final r = _radarKarsilama;
    final capa = _konum ?? _merkez;
    if (r == null || capa == null) return;
    _yerListesiGoster(
      kok: 'radar',
      // Türkçe ek şehir adına bağlı olduğu için Arapçası ayrı yazılır.
      baslik: dilAyari.value == Dil.ar
          ? 'ما يجذبك إلى ${r.$1.ad}'
          : dil(
              'Seni ${yonelmeEki(r.$1.ad)} çeken yerler',
              'What draws you to ${r.$1.ad}',
            ),
      alt: dil(
        'Gideceklerin listesindeki yerler bu şehirde.',
        'Places from your to-go list are in this city.',
      ),
      liste: r.$2,
      capa: capa,
    );
  }

  /// Aylar sonra yakınına dönülen sevilen yerlerin listesi.
  void _sevdiklerListesiGoster() {
    final r = _sevdiklerKarsilama;
    final capa = _konum ?? _merkez;
    if (r == null || capa == null) return;
    _yerListesiGoster(
      kok: 'sevdikler',
      baslik: dil(
        'Bu şehri sana sevdiren yerler',
        'The places that make you love this city',
      ),
      alt: dil(
        'Sevdiklerin listesindeki yerler bu şehirde.',
        'Places from your loved list are in this city.',
      ),
      liste: r.$2,
      capa: capa,
    );
  }

  /// Şehirde hem gidecekler hem sevilenler varsa ikisi bir listede.
  void _sehirListesiGoster() {
    final g = _radarKarsilama;
    final s = _sevdiklerKarsilama;
    final capa = _konum ?? _merkez;
    if (g == null || s == null || capa == null) return;
    _yerListesiGoster(
      kok: 'sehir-karsilama',
      baslik: dilAyari.value == Dil.ar
          ? 'ما يجذبك إلى ${g.$1.ad}'
          : dil(
              'Seni ${yonelmeEki(g.$1.ad)} çeken yerler',
              'What draws you to ${g.$1.ad}',
            ),
      alt: dil(
        'Önce gideceklerin, sonra sevdiklerin.',
        'First the places you want to visit, then the places you love.',
      ),
      liste: [...g.$2, ...s.$2],
      capa: capa,
    );
  }

  /// Favorilerim ve Radarım: kaydedilen yerler, yakından uzağa.
  void _listelerimiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final capa = _merkez;
          List<Mekan> sirala(Set<String> idler) {
            final l = [for (final id in idler) ?_mekanBul(id)];
            if (capa == null) {
              l.sort((a, b) => a.ad.compareTo(b.ad));
            } else {
              l.sort(
                (a, b) => metreArasi(
                  capa,
                  a.konum,
                ).compareTo(metreArasi(capa, b.konum)),
              );
            }
            return l;
          }

          Widget bolum({
            required String kok,
            required String baslik,
            required IconData ikon,
            required Color renk,
            required String bos,
            required List<Mekan> liste,
            required void Function(String id) cikar,
          }) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 4),
                child: Row(
                  children: [
                    Icon(ikon, color: renk, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$baslik (${liste.length})',
                        style: Theme.of(ctx).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
              if (liste.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Text(
                    bos,
                    style: TextStyle(color: MolaRenk.metinIkincil),
                  ),
                ),
              for (final m in liste)
                ListTile(
                  key: ValueKey('$kok-satir-${m.id}'),
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(
                    capa == null
                        ? turYazisi(m)
                        : '${mesafeYazisi(metreArasi(capa, m.konum))} · '
                              '${turYazisi(m)}',
                  ),
                  trailing: IconButton(
                    key: ValueKey('$kok-cikar-${m.id}'),
                    tooltip: dil('Listeden çıkar', 'Remove from list'),
                    icon: const Icon(Icons.close),
                    onPressed: () => cikar(m.id),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pineDokunuldu(
                      YakinMekan(
                        m,
                        capa == null ? -1 : metreArasi(capa, m.konum),
                      ),
                    );
                  },
                ),
            ],
          );

          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
              ),
              child: SingleChildScrollView(
                key: const ValueKey('listelerim'),
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    bolum(
                      kok: 'favori',
                      baslik: dil('Sevdiklerim', 'My favourites'),
                      ikon: Icons.favorite,
                      renk: MolaRenk.mercan,
                      bos: dil(
                        'Henüz sevdiğin bir yer yok. Bir yerin sayfasında '
                            '"Sevdiklerime ekle"ye dokunabilirsin.',
                        'No favourites yet. Tap "Add to favourites" on a place\'s page.',
                      ),
                      liste: sirala(widget.listelerim.favoriler),
                      cikar: widget.listelerim.favoriDegistir,
                    ),
                    bolum(
                      kok: 'radar',
                      baslik: dil('Gideceklerim', 'Places to go'),
                      ikon: Icons.radar,
                      renk: MolaRenk.zumrut,
                      bos: dil(
                        'Henüz yer yok. Bir yerin sayfasında "Gitmek istiyorum"a '
                            'dokunursan o şehre gelince MOLA haber verir.',
                        'No places yet. Tap "I want to go" on a place and MOLA will let you know when you reach that city.',
                      ),
                      liste: sirala(widget.listelerim.radar),
                      cikar: widget.listelerim.radarDegistir,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _yerListesiGoster({
    required String kok,
    required String baslik,
    required String alt,
    required List<Mekan> liste,
    required LatLng capa,
    List<Widget> alttakiler = const [],
  }) {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: SingleChildScrollView(
            child: Column(
              key: ValueKey('$kok-listesi'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(baslik, style: Theme.of(ctx).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(alt, style: TextStyle(color: MolaRenk.metinIkincil)),
                const SizedBox(height: 12),
                for (final m in liste)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      key: ValueKey('$kok-${m.id}'),
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        Navigator.pop(ctx);
                        _pineDokunuldu(
                          YakinMekan(m, metreArasi(capa, m.konum)),
                        );
                      },
                      child: CamKutu(
                        dolgu: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    m.ad,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    dil(
                                      '${yuruyusDakikasi(metreArasi(capa, m.konum))} '
                                          'dk yürüme · ${turYazisi(m)}',
                                      '${yuruyusDakikasi(metreArasi(capa, m.konum))} min walk · ${turYazisi(m)}',
                                    ),
                                    style: TextStyle(
                                      color: MolaRenk.metinIkincil,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  ZiyaretBilgisi(mekan: m),
                                  if (alerjenIpucu(
                                        m.id,
                                        widget.listelerim.hassasiyetler,
                                      )
                                      case final ipucu?)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Text(
                                        ipucu,
                                        style: TextStyle(
                                          color: MolaRenk.zumrut,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ...alttakiler,
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Günün hatıra kartı: bugün uğranan yerlerin mühürleri, yol ve puan.
  void _hatiraKartiniAc() {
    final simdi = _simdi();
    final bul = {for (final m in widget.mekanlar) m.id: m};
    final yerler = <(Mekan, DateTime?)>[
      for (final id in widget.listelerim.gunluk)
        if (widget.listelerim.ugramaZamani(id) case final z?
            when z.year == simdi.year &&
                z.month == simdi.month &&
                z.day == simdi.day)
          if (bul[id] case final m?) (m, z),
    ];
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => HatiraKartiSayfasi(
          gun: simdi,
          yerler: yerler,
          dinlendi: widget.listelerim.yerindeDinlendiMi,
          metre: _puanlar.bugunkuMetre,
          puan: _puanlar.bugunkuPuan,
          paylas: widget.resimPaylas ?? cihazdaResimPaylas,
        ),
      ),
    );
  }

  void _puanlariGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => PuanlarimSayfasi(
        puanlar: _puanlar,
        esitleyici: widget.esitleyici,
        seri: _seri,
        molaHisleri: _hisler,
        saat: _simdi,
        yilOzeti: yilOzeti(
          yil: _simdi().year,
          metre: _puanlar.yilinMetresi(_simdi().year),
          ugrananlar: widget.listelerim.ugrananlar,
          ugramaZamani: widget.listelerim.ugramaZamani,
          mekanBul: _mekanBul,
          semt: (id) => yerSemtleri[id],
        ),
      ),
    );
  }
}
