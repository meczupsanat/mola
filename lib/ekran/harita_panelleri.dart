part of 'harita_ekrani.dart';

/// Harita ekranının dinleme, şehir, defter, Rotam ve gizlenenler (harita_ekrani.dart'tan ayrıldı, 29 Aralık
/// 2026).
extension _HaritaPanelleri on _HaritaEkraniState {
  void _dinleneniAc() {
    final m = calanHikaye.mekan;
    if (m == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            SesliKapsulEkrani(mekan: m, bitince: () => _hikayeBitti(m)),
      ),
    );
  }

  void _dinle(Mekan m) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SesliKapsulEkrani(
          mekan: m,
          kendiliginBasla: true,
          bitince: () => _hikayeBitti(m),
        ),
      ),
    );
  }

  /// Rotam: durakları sürükleyerek sırala, çıkar, en kısa sıraya diz,
  /// başla.
  /// Şu an bakılan yerin şehri; şehir dışındaysa son seçilen şehir.
  PilotBolge get _gecerliSehir =>
      _gozAtilan ?? bolgeBul(_bolgeler, _merkez) ?? _bolge;

  void _sehriGoster(PilotBolge sehir, {bool yalnizPaylasimlar = false}) {
    // Şehrin nabzı, yer penceresi gibi alttan açılır ve aşağı yukarı kayar.
    if (yalnizPaylasimlar && widget.esitleyici?.sunucu != null) {
      molaPaneliAc<bool>(
        context,
        builder: (_) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          minChildSize: 0.25,
          maxChildSize: 1,
          builder: (ctx, kaydirma) => SehirEkrani(
            sehir: sehir,
            mekanlar: [
              for (final m in widget.mekanlar)
                if (sehir.iceriyorMu(m.konum)) m,
            ],
            rotalar: [
              for (final r in hazirRotalar)
                if (r.sehirId == sehir.id) r,
            ],
            listelerim: widget.listelerim,
            cevrimdisi: widget.cevrimdisi,
            sunucu: widget.esitleyici?.sunucu,
            konum: _konum,
            yalnizPaylasimlar: true,
            kaydirma: kaydirma,
            rotayiAl: () {
              if (mounted) _rotamiGoster();
            },
            yereGit: (m) {
              if (!mounted) return;
              final metre = _konum == null
                  ? -1.0
                  : metreArasi(_konum!, m.konum);
              _pineDokunuldu(YakinMekan(m, metre));
            },
          ),
        ),
      );
      return;
    }
    molaSayfasiAc(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => SehirEkrani(
          sehir: sehir,
          mekanlar: [
            for (final m in widget.mekanlar)
              if (sehir.iceriyorMu(m.konum)) m,
          ],
          rotalar: [
            for (final r in hazirRotalar)
              if (r.sehirId == sehir.id) r,
          ],
          listelerim: widget.listelerim,
          cevrimdisi: widget.cevrimdisi,
          sunucu: widget.esitleyici?.sunucu,
          konum: _konum,
          yalnizPaylasimlar: yalnizPaylasimlar,
          rotayiAl: () {
            if (mounted) _rotamiGoster();
          },
          yereGit: (m) {
            if (!mounted) return;
            final metre = _konum == null ? -1.0 : metreArasi(_konum!, m.konum);
            _pineDokunuldu(YakinMekan(m, metre));
          },
        ),
      ),
    );
  }

  void _defteriGoster() {
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => SehirDefteriEkrani(
          sehirler: _bolgeler,
          ilkSehir: _gecerliSehir,
          yerler: (sehir) => [
            for (final m in widget.mekanlar)
              if (sehir.iceriyorMu(m.konum)) m,
          ],
          listelerim: widget.listelerim,
        ),
      ),
    );
  }

  void _rotalarimiGoster() {
    molaSayfasiAc(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RotalarimEkrani(
          listelerim: widget.listelerim,
          yerBul: _mekanBul,
          rotamiAc: _rotamiGoster,
          basla: _rotamaBasla,
          sunucu: widget.esitleyici?.sunucu,
          sehirBul: (m) {
            final b = bolgeBul(_bolgeler, m.konum);
            return b == null ? null : (b.id, b.ad);
          },
        ),
      ),
    );
  }

  /// "Kaç dakikam var?": süre seçilir, sığan yerler sırayla Rotam olur.
  Future<void> _kacDakikam() async {
    final baslangic = _merkez;
    if (baslangic == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ceviri.konumunBilinmiyorKonumGelinceSureyeGore)),
      );
      return;
    }
    final dakika = await molaPaneliAc<int>(
      context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ceviri.kacDakikamVar,
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                ceviri.yurumeGezmeVeBurayaDonusBu,
                style: Theme.of(ctx).textTheme.bodySmall
                    ?.copyWith(color: MolaRenk.metinIkincil),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final d in kacDakikaSecenekleri)
                    ActionChip(
                      key: ValueKey('kac-dakika-$d'),
                      label: Text(
                        d < 60
                            ? ceviri.m0Dk(d)
                            : d % 60 == 0
                            ? ceviri.m0Sa(d ~/ 60)
                            : ceviri.m0Sa1Dk(d ~/ 60, d % 60),
                      ),
                      onPressed: () => Navigator.of(ctx).pop(d),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (dakika == null || !mounted) return;
    final duraklar = dakikaRotasi(
      baslangic,
      widget.mekanlar,
      dakika,
      simdi: uygulamaSaati(),
      ugranan: widget.listelerim.ugrananlar,
      istenmeyen: widget.listelerim.istenmeyenler,
      hassasiyet: widget.listelerim.hassasiyetler,
    );
    if (duraklar.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            key: const ValueKey('kac-dakika-bos'),
            content: Text(ceviri.buSureyeSiganYakinBirYer),
          ),
        );
      return;
    }
    widget.listelerim.rotayiAl(ceviri.m0DakikalikTur(dakika), [
      for (final m in duraklar) m.id,
    ]);
    final sure = dakikaRotasiSuresi(baslangic, duraklar, hedefDakika: dakika);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          key: const ValueKey('kac-dakika-hazir'),
          content: Text(ceviri.m0YerRotamDaDonusDahil(duraklar.length, sure)),
        ),
      );
    _rotamiGoster();
  }

  void _rotamiGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final duraklar = [
            for (final id in widget.listelerim.rotam) ?_mekanBul(id),
          ];
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ListTile(
                    title: Text(
                      ceviri.rotam,
                      style: Theme.of(ctx).textTheme.titleLarge,
                    ),
                    subtitle: Text(
                      duraklar.isEmpty
                          ? ceviri.birYerinKartindakiRotamaEkleIle
                          : ceviri.m0DurakSiralamakIcinBasiliTutup(
                              duraklar.length,
                            ),
                    ),
                  ),
                  Flexible(
                    child: ReorderableListView(
                      shrinkWrap: true,
                      buildDefaultDragHandles: true,
                      onReorderItem: (eski, yeni) {
                        final sira = [for (final m in duraklar) m.id];
                        sira.insert(yeni, sira.removeAt(eski));
                        widget.listelerim.rotaSirasi(sira);
                      },
                      children: [
                        for (var i = 0; i < duraklar.length; i++)
                          ListTile(
                            key: ValueKey('rotam-${duraklar[i].id}'),
                            leading: CircleAvatar(
                              radius: 14,
                              backgroundColor: MolaRenk.altin,
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  color: MolaRenk.altinUstu,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            title: Text(duraklar[i].ad),
                            subtitle: Text(turYazisi(duraklar[i])),
                            trailing: IconButton(
                              key: ValueKey('rotadan-cikar-${duraklar[i].id}'),
                              tooltip: ceviri.rotadanCikar,
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => widget.listelerim.rotaDegistir(
                                duraklar[i].id,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (duraklar.length > 1)
                    TextButton.icon(
                      key: const ValueKey('rota-sirala'),
                      onPressed: () => widget.listelerim.rotaSirasi([
                        for (final m in enKisaSira(_merkez, duraklar)) m.id,
                      ]),
                      icon: const Icon(Icons.route),
                      label: Text(ceviri.enKisaSirayaDiz),
                    ),
                  if (duraklar.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              key: const ValueKey('rotam-kaydet'),
                              onPressed:
                                  widget.listelerim.kayitliMi(
                                    widget.listelerim.rotam,
                                  )
                                  ? null
                                  : () async {
                                      final ad = await rotaAdiSor(ctx);
                                      if (ad == null) return;
                                      widget.listelerim.rotaKaydet(
                                        ad,
                                        widget.listelerim.rotam,
                                      );
                                    },
                              icon: const Icon(Icons.bookmark_add_outlined),
                              label: Text(
                                widget.listelerim.kayitliMi(
                                      widget.listelerim.rotam,
                                    )
                                    ? ceviri.kayitli
                                    : ceviri.kaydet,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              key: const ValueKey('rotam-paylas'),
                              onPressed: () {
                                final sehir = bolgeBul(
                                  _bolgeler,
                                  duraklar.first.konum,
                                );
                                String ad = ceviri.rotam;
                                for (final k
                                    in widget.listelerim.kayitliRotalar) {
                                  if (k.duraklar.join() ==
                                      widget.listelerim.rotam.join()) {
                                    ad = k.ad;
                                  }
                                }
                                rotaPaylasmaPaneli(
                                  ctx,
                                  ad: ad,
                                  duraklar: duraklar,
                                  sunucu: widget.esitleyici?.sunucu,
                                  sehirId: sehir?.id,
                                  sehirAdi: sehir?.ad,
                                );
                              },
                              icon: const Icon(Icons.ios_share),
                              label: Text(ceviri.paylas),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (duraklar.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: FilledButton.icon(
                        key: const ValueKey('rotama-basla'),
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          _rotamaBasla();
                        },
                        icon: const Icon(Icons.flag),
                        label: Text(ceviri.rotamaBasla),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _gizlenenleriGoster() {
    molaPaneliAc<void>(
      context,
      builder: (ctx) => ListenableBuilder(
        listenable: widget.listelerim,
        builder: (ctx, _) {
          final gizli = widget.mekanlar
              .where((m) => widget.listelerim.istenmiyorMu(m.id))
              .toList();
          return ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            children: [
              ListTile(
                title: Text(
                  ceviri.gitmekIstemediklerim,
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                subtitle: Text(ceviri.buYerlerHaritadaGorunmezVeYanlarindan),
              ),
              if (gizli.isEmpty)
                ListTile(title: Text(ceviri.haritadanKaldirdiginYerYok)),
              for (final m in gizli)
                ListTile(
                  leading: Icon(turIkonu(m.tur), color: turRengi(m.tur)),
                  title: Text(m.ad),
                  subtitle: Text(turYazisi(m)),
                  trailing: TextButton(
                    key: ValueKey('geri-getir-${m.id}'),
                    onPressed: () => widget.listelerim.geriGetir(m.id),
                    child: Text(ceviri.geriGetir),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
