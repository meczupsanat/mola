import 'dart:math' as math;

import 'package:flutter/widgets.dart' show EdgeInsets, Offset, Rect, Size;
import 'package:latlong2/latlong.dart';

import '../dil.dart';
import '../harita/kamera_boslugu.dart';
import 'kumeleme.dart';
import 'yol_sade.dart';

/// Haritanın baktığı yer ve yakınlık (256 piksellik karo ölçeği).
typedef KademeKamerasi = ({LatLng merkez, double yakinlik});

/// Bir grubu bir kademe açan en az ve en çok yakınlaşma.
const _enAzAdim = 1.0;
const _enCokAdim = 3.0;

/// İlçenin açıldığı ya da [_enCokAdim]'da dağılmayan grubun son sınırı.
const _sonAdim = 4.0;

/// Üst üste binen yerler ayrı durduğu hâlde bu kadar yakın pinler birleşir.
const _semtAraligi = 56.0;
const _komsuIlceAraligi = 42.0;

/// Fotoğrafsız yer, uzaktayken bu kadar yakınındaki fotoğraflı pine katılır.
const _fotografsizAraligi = 80.0;

/// Yer bulamayan grup adı en çok bu kadar kayar.
const _ilceKaymasi = 104.0;
const _semtKaymasi = 64.0;

/// Pinin kutusu ve altındaki iki satırlık yazı (ekran pikseli).
const _pinEni = 54.0;
const _pinBoyu = 58.0;
const _yaziSatiri = 14.0;
const _satirHarfi = 24;

/// Haritadaki yerleri hep aynı sırayla açar: il, ilçe, semt, sokak
/// (Müslüm, 2 Ocak 2027: "İl - ilçe - semt - sokak vs gibi mantıklı bir
/// süsleme oturtalım").
///
/// - Uzaktan bütün il tek pindir.
/// - Sonra her ilçe kendi adıyla kendi pininde durur. İlçe, yerleri ekrana
///   sığacak kadar yaklaşınca semtlerine ayrılır; büyük ilçe erken, küçük
///   ilçe geç açılır.
/// - Semt de aynı kuralla yerlerine ayrılır. Ekranda iç içe geçen semtler
///   "Karagöz çevresi" diye tek pinde durur.
/// - Sokakta yerler tek tektir.
///
/// Kademe yalnız yakınlığa bağlıdır: dokununca da, iki parmakla açıp
/// kapatınca da aynı pinler çıkar, uzaklaşınca aynı sırayla toplanır.
///
/// [ogeler] önem sırasıyladır; her grubun pininde ilk yeri durur. Fotoğraflı
/// yerler öndedir, fotoğrafsızlar uzaktayken yanlarındaki gruba sayılır ve
/// yaklaşınca çıkar. Yakınında grup yoksa kendi pinleriyle görünürler:
/// haritada boşluk kalmaz, hiçbir yer eksilmez.
class Kademeler<T> {
  Kademeler(
    List<T> ogeler, {
    required this.konum,
    required this.semt,
    required this.fotoMu,
    required this.ekran,
    required this.bosluk,
    required this.il,
    required this.acilis,
    this.egim = _duz,
  }) {
    for (final (i, o) in ogeler.indexed) {
      final p = konum(o);
      _yerler.add(_Yer(o, i, p, _dunya(p), fotoMu(o)));
    }
    final ilceler = <String, List<_Yer<T>>>{};
    for (final y in _yerler) {
      final ad = semt(y.oge)?.$2;
      ad == null ? _sahipsiz.add(y) : (ilceler[ad] ??= []).add(y);
    }
    for (final e in ilceler.entries) {
      final semtler = <String, List<_Yer<T>>>{};
      final semtsiz = <_Yer<T>>[];
      for (final y in e.value) {
        final ad = semt(y.oge)?.$1;
        ad == null ? semtsiz.add(y) : (semtler[ad] ??= []).add(y);
      }
      _ilceler.add(
        _Ilce(
          _Bolum(
            e.key,
            e.key,
            e.value,
            // Açılış görünümü hep ilçe kademesidir; çok küçük ilçe de tek
            // dokunuşta açılacak ölçekte açılır.
            _sigma(e.value.map((y) => y.konum)).clamp(
              acilis.yakinlik + 0.35,
              math.min(13.5, acilis.yakinlik + 3.8),
            ),
          ),
          [
            for (final s in semtler.entries)
              _Bolum(
                semtAdi(s.key),
                e.key,
                s.value,
                math.min(15, _sigma(s.value.map((y) => y.konum)) - 0.9),
              ),
          ],
          semtsiz,
        ),
      );
    }
  }

  final LatLng Function(T) konum;
  final (String?, String?)? Function(T) semt;
  final bool Function(T) fotoMu;
  final Size ekran;

  /// Ekranın üstündeki arama çubuğu, altındaki bant ve kenar payları.
  final EdgeInsets bosluk;

  /// İlin adı ve açılış görünümü.
  final String il;
  final KademeKamerasi acilis;

  /// Kameranın o yakınlıktaki eğimi (derece); eğik haritada pinler dikine
  /// sıkışır.
  final double Function(double yakinlik) egim;

  final _yerler = <_Yer<T>>[];
  final _sahipsiz = <_Yer<T>>[];
  final _ilceler = <_Ilce<T>>[];

  static double _duz(double _) => 0;

  double _sigma(Iterable<LatLng> l) =>
      sigdirmaKamerasi(kutuKoseleri(l), ekran, bosluk)?.yakinlik ?? 17;

  /// [yakinlik]ta haritadaki gruplar, önem sırasıyla.
  List<Kume<T>> kumele(double yakinlik) {
    if (_yerler.length > 1 && yakinlik < acilis.yakinlik - 1.25) {
      return [
        _Grup<T>(
          GrupKademesi.il,
          [..._yerler],
          _orta(_yerler),
          [il],
        ).kume(1, 1),
      ];
    }
    final olcek = 256 * math.pow(2, yakinlik).toDouble();
    final dikey = math.cos(egim(yakinlik) * math.pi / 180);
    final ilceler = <_Grup<T>>[];
    final semtler = <_Grup<T>>[];
    final tekler = [..._sahipsiz];
    for (final i in _ilceler) {
      // Ölçek kayan noktalıdır; tam sınırda da açık sayılır.
      if (yakinlik < i.bolum.acilma - 0.05) {
        ilceler.add(_Grup.bolum(GrupKademesi.ilce, i.bolum));
        continue;
      }
      tekler.addAll(i.semtsiz);
      for (final s in i.semtler) {
        if (s.yerler.length == 1 || yakinlik >= s.acilma - 0.05) {
          tekler.addAll(s.yerler);
        } else {
          semtler.add(_Grup.bolum(GrupKademesi.semt, s));
        }
      }
    }
    final birlesik = _semtleriBirlestir(semtler, olcek);
    final yerler = <_Grup<T>>[];
    for (final g in _yerleriTopla(tekler, birlesik, olcek, yakinlik)) {
      // Sokaktan uzakta birkaç yeri toplayan pin de adsız kalmaz: öndeki
      // yerin semtini (semti yoksa ilçesini) yazar.
      final ad = g.yerler.length < 2 || yakinlik >= 15 ? null : _yerAdi(g);
      ad == null ? yerler.add(g) : birlesik.add(ad);
    }

    final konanSemtler = _semtleriYerlestir(birlesik, yerler, olcek, dikey);
    final dolu = <Rect>[
      for (final y in yerler) ..._kutular(y, y.ekranda(olcek, dikey)),
      for (final g in konanSemtler)
        ..._kutular(g, g.ekranda(olcek, dikey) + g.kayma),
    ];
    // Açılışta bütün ilçeler ekranda kalır; kayan pin kenardan taşmaz.
    final cerceve = (yakinlik - acilis.yakinlik).abs() < 0.3
        ? _acilisCercevesi(olcek, dikey)
        : null;
    final sonuc = [
      ..._ilceleriYerlestir(ilceler, dolu, olcek, dikey, cerceve),
      ...konanSemtler,
      ...yerler,
    ]..sort((a, b) => a.yerler.first.sira.compareTo(b.yerler.first.sira));
    return [for (final g in sonuc) g.kume(olcek, dikey)];
  }

  _Grup<T>? _yerAdi(_Grup<T> g) {
    final adlar = <String>{
      for (final y in g.yerler)
        if (semt(y.oge) case final s? when s.$1 != null || s.$2 != null)
          s.$1 == null ? s.$2! : semtAdi(s.$1!),
    };
    if (adlar.isEmpty) return null;
    return _Grup<T>(GrupKademesi.semt, g.yerler, g.orta, [
      ...adlar,
    ], semt(g.yerler.first.oge)?.$2);
  }

  /// Ekranda iç içe geçen semtler önemli olanın adıyla birleşir.
  List<_Grup<T>> _semtleriBirlestir(List<_Grup<T>> semtler, double olcek) {
    semtler.sort((a, b) => a.yerler.first.sira.compareTo(b.yerler.first.sira));
    final sonuc = <_Grup<T>>[];
    for (final g in semtler) {
      _Grup<T>? yakin;
      var enYakin = _semtAraligi;
      for (final s in sonuc) {
        final d = (s.yer - g.yer).distance * olcek;
        // Başka ilçenin semti ancak pinler üst üste binince katılır.
        if (s.ilce != g.ilce && d >= _komsuIlceAraligi) continue;
        if (d < enYakin) {
          enYakin = d;
          yakin = s;
        }
      }
      yakin == null ? sonuc.add(g) : yakin.kat(g.yerler, g.adlar);
    }
    return sonuc;
  }

  List<_Grup<T>> _yerleriTopla(
    List<_Yer<T>> tekler,
    List<_Grup<T>> semtler,
    double olcek,
    double yakinlik,
  ) {
    final sokakta = yakinlik >= 15;
    final acikta = <_Yer<T>>[];
    for (final y in tekler) {
      _Grup<T>? yakin;
      var enYakin = !y.foto && !sokakta ? _fotografsizAraligi : 44.0;
      for (final s in semtler) {
        final d = (s.yer - y.yer).distance * olcek;
        if (d < enYakin) {
          enYakin = d;
          yakin = s;
        }
      }
      yakin == null ? acikta.add(y) : yakin.kat([y], const ['']);
    }
    acikta.sort(
      (a, b) => a.foto != b.foto ? (a.foto ? -1 : 1) : a.sira.compareTo(b.sira),
    );
    final aralik = sokakta ? 40.0 : 48.0;
    final sonuc = <_Grup<T>>[];
    // Herkesi herkesle ölçmemek için pinler karelere ayrılır.
    final kare = _fotografsizAraligi / olcek;
    final kareler = <(int, int), List<_Grup<T>>>{};
    for (final y in acikta) {
      final kx = (y.yer.dx / kare).floor(), ky = (y.yer.dy / kare).floor();
      _Grup<T>? yakin;
      var enYakin = double.infinity;
      for (var i = kx - 1; i <= kx + 1; i++) {
        for (var j = ky - 1; j <= ky + 1; j++) {
          for (final g in kareler[(i, j)] ?? const []) {
            final sinir = !y.foto && !sokakta && g.yerler.first.foto
                ? _fotografsizAraligi
                : aralik;
            final d = (g.yer - y.yer).distance * olcek;
            if (d < sinir && d < enYakin) {
              enYakin = d;
              yakin = g;
            }
          }
        }
      }
      if (yakin != null) {
        yakin.kat([y], const []);
        continue;
      }
      final g = _Grup<T>(GrupKademesi.yer, [y], y, []);
      sonuc.add(g);
      (kareler[(kx, ky)] ??= []).add(g);
    }
    return sonuc;
  }

  Rect _acilisCercevesi(double olcek, double dikey) {
    final o = _dunya(acilis.merkez);
    return Rect.fromLTRB(
      o.dx * olcek - ekran.width / 2 + 4,
      o.dy * olcek * dikey - ekran.height / 2 + bosluk.top - 40,
      o.dx * olcek + ekran.width / 2 - 4,
      o.dy * olcek * dikey + ekran.height / 2 - bosluk.bottom + 30,
    );
  }

  /// Ne ad ada ne de ad pine biner (Müslüm, 2 Ocak 2027). Semt pini en yakın
  /// boşluğa kayar; yer yoksa yanındaki semte katılır. O da yoksa adının
  /// altında kalan pinler ona sayılır ve hepsi yeniden yerleşir; her turda pin
  /// azaldığı için sonunda çakışma kalmaz.
  List<_Grup<T>> _semtleriYerlestir(
    List<_Grup<T>> semtler,
    List<_Grup<T>> yerler,
    double olcek,
    double dikey,
  ) {
    var kalan = semtler;
    while (true) {
      final konan = <_Grup<T>>[];
      final dolu = <(Rect, _Grup<T>)>[
        for (final y in yerler)
          for (final k in _kutular(y, y.ekranda(olcek, dikey))) (k, y),
      ];
      var degisti = false;
      for (final g in kalan) {
        final p = g.ekranda(olcek, dikey);
        final yakindakiler = [
          for (final d in dolu)
            if ((d.$1.center - p).distance < _ilceKaymasi + 160) d,
        ];
        final kutular = [for (final d in yakindakiler) d.$1];
        var c = _bosYer(g, p, kutular, _semtKaymasi, adim: 7, yon: 16);
        if (c == null) {
          _Grup<T>? yakin;
          // Uzaktaki büyük semt komşusuna katılmaz, kendi adıyla kalır.
          var enYakin = g.yerler.length > 8 ? 80.0 : 130.0;
          for (final s in konan) {
            if (s.ilce != g.ilce) continue;
            final d = (s.ekranda(olcek, dikey) - p).distance;
            if (d < enYakin) {
              enYakin = d;
              yakin = s;
            }
          }
          if (yakin != null) {
            yakin.kat(g.yerler, g.adlar);
            degisti = true;
            continue;
          }
        }
        if (c == null) {
          c = _enAzOrten(g, p, kutular);
          final ortulen = {
            for (final d in yakindakiler)
              if (_kutular(g, c).any(d.$1.overlaps)) d.$2,
          };
          degisti = true;
          final semt = ortulen.where(konan.contains).firstOrNull;
          if (semt != null) {
            semt.kat(g.yerler, g.adlar);
            continue;
          }
          for (final y in ortulen) {
            g.kat(y.yerler, const ['']);
            yerler.remove(y);
          }
        }
        g.kayma = c - p;
        dolu.addAll([for (final k in _kutular(g, c)) (k, g)]);
        konan.add(g);
      }
      if (!degisti) return konan;
      kalan = konan;
    }
  }

  /// Her ilçe kendi pininde durur. Yakın ilçelerin adları üst üste binmesin
  /// diye biri yana kayar: birkaç sıra denenir, sonra pinler yer değiştirerek
  /// ve boşalan yere yaklaşarak asıl yerlerine en yakın düzene gelir.
  /// Açılıştan uzakta yer bulamayan ilçe yanındakine katılır.
  List<_Grup<T>> _ilceleriYerlestir(
    List<_Grup<T>> ilceler,
    List<Rect> sabit,
    double olcek,
    double dikey,
    Rect? cerceve, [
    int tur = 0,
  ]) {
    if (ilceler.isEmpty) return ilceler;
    final n = ilceler.length;
    final asil = [for (final g in ilceler) g.ekranda(olcek, dikey)];
    final yakinSabit = [
      for (final p in asil)
        [
          for (final r in sabit)
            if ((r.center - p).distance < _ilceKaymasi + 130) r,
        ],
    ];
    final sikisik = [
      for (final p in asil)
        asil.fold<double>(0, (t, q) => t + 1 / (20 + (q - p).distance)),
    ];
    final siralar = <int Function(int, int)>[
      (a, b) => sikisik[b].compareTo(sikisik[a]),
      (a, b) => sikisik[a].compareTo(sikisik[b]),
      (a, b) => asil[a].dx.compareTo(asil[b].dx),
      (a, b) => asil[b].dx.compareTo(asil[a].dx),
      (a, b) => asil[a].dy.compareTo(asil[b].dy),
      (a, b) => asil[b].dy.compareTo(asil[a].dy),
    ];
    final tam = [for (var i = 0; i < n; i++) i];
    double uzaklik(List<Offset?> y) {
      var t = 0.0;
      for (var i = 0; i < n; i++) {
        final q = y[i];
        t += q == null ? 100000 : (q - asil[i]).distanceSquared;
      }
      return t;
    }

    List<Rect> dolu(List<Offset?> y, int haric, [int haric2 = -1]) => [
      ...yakinSabit[haric],
      for (var k = 0; k < n; k++)
        if (k != haric && k != haric2)
          if (y[k] case final q?)
            if ((q - asil[haric]).distance < _ilceKaymasi + 130)
              ..._kutular(ilceler[k], q),
    ];
    Offset? yerBul(List<Offset?> y, int i) => _bosYer(
      ilceler[i],
      asil[i],
      dolu(y, i),
      _ilceKaymasi,
      adim: 4,
      yon: 24,
      cerceve: cerceve,
    );

    List<Offset?>? enIyi;
    var enIyiPuan = double.infinity;
    for (final s in siralar) {
      var dizi = [...tam]..sort(s);
      for (var deneme = 0; deneme < (cerceve == null ? 1 : 5); deneme++) {
        final y = List<Offset?>.filled(n, null);
        for (final i in dizi) {
          y[i] = yerBul(y, i);
        }
        final p = uzaklik(y);
        if (p < enIyiPuan) {
          enIyiPuan = p;
          enIyi = y;
        }
        // Yer bulamayan ilçe sıranın başına geçer ve bir daha denenir.
        final kalan = [
          for (final i in dizi)
            if (y[i] == null) i,
        ];
        if (kalan.isEmpty) break;
        dizi = [
          ...kalan,
          for (final i in dizi)
            if (y[i] != null) i,
        ];
      }
    }
    final yer = enIyi!;
    for (var t = 0; t < 6; t++) {
      var degisti = false;
      for (var i = 0; i < n; i++) {
        for (var k = i + 1; k < n; k++) {
          final a = yer[i], b = yer[k];
          if (a == null || b == null) continue;
          final simdi =
              (a - asil[i]).distanceSquared + (b - asil[k]).distanceSquared;
          final takas =
              (b - asil[i]).distanceSquared + (a - asil[k]).distanceSquared;
          if (takas > simdi - 1) continue;
          if (_bosMu(ilceler[i], b, dolu(yer, i, k)) &&
              _bosMu(ilceler[k], a, [
                ...dolu(yer, k, i),
                ..._kutular(ilceler[i], b),
              ])) {
            yer[i] = b;
            yer[k] = a;
            degisti = true;
          }
        }
      }
      for (var i = 0; i < n; i++) {
        final y = yerBul(yer, i);
        final eski = yer[i];
        if (y == null) continue;
        if (eski == null ||
            (y - asil[i]).distance < (eski - asil[i]).distance - 1) {
          yer[i] = y;
          degisti = true;
        }
      }
      if (!degisti) break;
    }

    final sonuc = <_Grup<T>>[];
    for (var i = 0; i < n; i++) {
      if (yer[i] case final y?) {
        ilceler[i].kayma = y - asil[i];
        sonuc.add(ilceler[i]);
      }
    }
    if (sonuc.length == n) return sonuc;
    final konan = sonuc.length;
    for (var i = 0; i < n; i++) {
      if (yer[i] != null) continue;
      _Grup<T>? yakin;
      var enYakin = double.infinity;
      for (final g in sonuc.take(konan)) {
        final d = (g.ekranda(olcek, dikey) - asil[i]).distance;
        if (d < enYakin) {
          enYakin = d;
          yakin = g;
        }
      }
      yakin == null
          ? sonuc.add(ilceler[i])
          : yakin.kat(ilceler[i].yerler, ilceler[i].adlar);
    }
    // Birleşince adlar uzar; kalanlar bir daha yerleşir.
    return tur < 4
        ? _ilceleriYerlestir(sonuc, sabit, olcek, dikey, cerceve, tur + 1)
        : sonuc;
  }

  /// Boş yer yoksa öteki pinleri ve adları en az örten yer.
  static Offset _enAzOrten(_Grup<Object?> g, Offset p, List<Rect> dolu) {
    var enIyi = p;
    var enAz = double.infinity;
    for (var r = 0.0; r <= _semtKaymasi; r += 14) {
      for (var a = 0; a < (r == 0 ? 1 : 16); a++) {
        final t = a * math.pi / 8;
        final c = p + Offset(r * math.cos(t), r * math.sin(t));
        // Kaymanın da bedeli var: az farkla uzağa gidilmez.
        var alan = r * 2;
        for (final k in _kutular(g, c)) {
          for (final d in dolu) {
            if (!k.overlaps(d)) continue;
            final o = k.intersect(d);
            alan += o.width * o.height;
          }
        }
        if (alan < enAz) {
          enAz = alan;
          enIyi = c;
        }
      }
    }
    return enIyi;
  }

  static bool _bosMu(_Grup<Object?> g, Offset p, List<Rect> dolu) {
    final k = _kutular(g, p);
    return !dolu.any((d) => k.any(d.overlaps));
  }

  static Offset? _bosYer(
    _Grup<Object?> g,
    Offset p,
    List<Rect> dolu,
    double enCok, {
    required double adim,
    required int yon,
    Rect? cerceve,
  }) {
    // Zaten ekranın dışındaki ilçe içeri çekilmez.
    final icinde = cerceve != null && cerceve.contains(p) ? cerceve : null;
    final k = _kutular(g, Offset.zero);
    for (var r = 0.0; r <= enCok; r += adim) {
      aday:
      for (var a = 0; a < (r == 0 ? 1 : yon); a++) {
        final t = a * 2 * math.pi / yon;
        final x = p.dx + r * math.cos(t), y = p.dy + r * math.sin(t);
        for (final b in k) {
          final sol = b.left + x, sag = b.right + x;
          if (icinde != null &&
              (sol < icinde.left ||
                  sag > icinde.right ||
                  y < icinde.top ||
                  y > icinde.bottom)) {
            continue aday;
          }
          final ust = b.top + y, alt = b.bottom + y;
          for (final d in dolu) {
            if (sol < d.right &&
                d.left < sag &&
                ust < d.bottom &&
                d.top < alt) {
              continue aday;
            }
          }
        }
        final c = Offset(x, y);
        return c;
      }
    }
    return null;
  }

  static List<Rect> _kutular(_Grup<Object?> g, Offset p) {
    final pin = Rect.fromLTWH(
      p.dx - _pinEni / 2,
      p.dy - _pinBoyu,
      _pinEni,
      _pinBoyu,
    );
    final ad = g.etiketAdi;
    if (ad == null) return [pin];
    // İlçe pininde yalnız ad yazar (sayısı pinin köşesinde), semtte altında
    // kaç yer olduğu da; uzun ad iki satıra bölünür.
    final uzun = ad.length > _satirHarfi;
    final satir = (uzun ? 2 : 1) + (g.kademe == GrupKademesi.semt ? 1 : 0);
    final en = math.max(uzun ? _satirHarfi : ad.length, 7) * 6.4;
    final boy = satir * _yaziSatiri + 2;
    return [pin, Rect.fromLTWH(p.dx - en / 2, p.dy + 2, en, boy)];
  }

  /// [k] grubuna dokununca gidilecek görünüm: bir kademe yakını. Yerler en
  /// yakında da ayrılmıyorsa (ör. kale ve içindeki müze) boş döner, seçim
  /// listesi açılır.
  ///
  /// Kademede grup tek kalacaksa (ör. bütün yerleri aynı semtte olan ilçe)
  /// harita bir sonraki kademeye kadar yaklaşır; dokunuş boşa gitmez.
  KademeKamerasi? dokununca(Kume<T> k, double yakinlik) {
    if (k.kademe == GrupKademesi.il) return acilis;
    final yerler = [for (final u in k.uyeler) konum(u)];
    if (yakinlik >= 16.5 || ayrilmazMi(yerler)) return null;
    final ilceMi = k.kademe == GrupKademesi.ilce;
    final enCok = ilceMi ? _sonAdim : _enCokAdim;
    final son = math.min(
      17.0,
      yakinlik + (k.uyeler.length <= 12 || ilceMi ? _sonAdim : _enCokAdim),
    );
    var z = math.min(
      17.0,
      math.max(
        yakinlik + (ilceMi ? 0.3 : _enAzAdim),
        math.min(_sigma(yerler), yakinlik + enCok),
      ),
    );
    // İlçenin bütünü ekranda kalsın; iç içe semtler ise iyice ayrılana dek
    // açılır, yoksa aynı grup birkaç dokunuş daha karşıya çıkar. Komşu
    // semtlerle birleşme de hesaba girsin diye bütün haritaya bakılır.
    final uyeler = k.uyeler.toSet();
    bool dagildiMi(double z) {
      final parcalar = [
        for (final g in kumele(z))
          if (g.uyeler.any(uyeler.contains)) g.uyeler.length,
      ];
      return ilceMi || k.uyeler.length <= 12
          ? parcalar.length > 1
          : parcalar.every((n) => n <= k.uyeler.length * 0.45);
    }

    while (z < son && !dagildiMi(z)) {
      z = math.min(son, z + 0.3);
    }
    return (merkez: _ortala(yerler, k.konum ?? konum(k.bas), z), yakinlik: z);
  }

  /// Yerler sığıyorsa ortaları, sığmıyorsa dokunulan pinin çevresi; ekran
  /// grubun dışındaki boşluğa taşmaz.
  LatLng _ortala(List<LatLng> yerler, LatLng pin, double z) {
    final olcek = 256 * math.pow(2, z).toDouble();
    final n = [for (final y in yerler) _dunya(y) * olcek];
    final p = _dunya(pin) * olcek;
    double orta(double Function(Offset) eksen, double yer) {
      final a = n.map(eksen).reduce(math.min),
          b = n.map(eksen).reduce(math.max);
      return b - a <= yer
          ? (a + b) / 2
          : eksen(p).clamp(a + yer / 2, b - yer / 2);
    }

    final x = orta((o) => o.dx, ekran.width - bosluk.horizontal);
    final y = orta((o) => o.dy, ekran.height - bosluk.vertical);
    return _yeryuzu(
      Offset(
        (x - (bosluk.left - bosluk.right) / 2) / olcek,
        (y - (bosluk.top - bosluk.bottom) / 2) / olcek,
      ),
    );
  }
}

/// Bölümün ortasındaki yer: pin denize ya da boş araziye düşmez.
_Yer<T> _orta<T>(List<_Yer<T>> l) {
  final x = [for (final y in l) y.yer.dx]..sort();
  final y = [for (final y in l) y.yer.dy]..sort();
  final o = Offset(x[x.length ~/ 2], y[y.length ~/ 2]);
  return l.reduce(
    (a, b) => (b.yer - o).distance < (a.yer - o).distance ? b : a,
  );
}

/// Web Mercator'da 0-1 arası kare.
Offset _dunya(LatLng p) {
  final s = math.sin(p.latitude.clamp(-85.05, 85.05) * math.pi / 180);
  return Offset(
    (p.longitude + 180) / 360,
    0.5 - math.log((1 + s) / (1 - s)) / (4 * math.pi),
  );
}

LatLng _yeryuzu(Offset o) => LatLng(
  (2 * math.atan(math.exp((0.5 - o.dy) * 2 * math.pi)) - math.pi / 2) *
      180 /
      math.pi,
  o.dx * 360 - 180,
);

class _Yer<T> {
  const _Yer(this.oge, this.sira, this.konum, this.yer, this.foto);
  final T oge;
  final int sira;
  final LatLng konum;
  final Offset yer;
  final bool foto;
}

/// Bir ilçe ya da semt ve kendi içine açıldığı yakınlık.
class _Bolum<T> {
  _Bolum(this.ad, this.ilce, this.yerler, this.acilma) : orta = _orta(yerler);
  final String ad;
  final String ilce;
  final List<_Yer<T>> yerler;
  final double acilma;
  final _Yer<T> orta;
}

class _Ilce<T> {
  const _Ilce(this.bolum, this.semtler, this.semtsiz);
  final _Bolum<T> bolum;
  final List<_Bolum<T>> semtler;
  final List<_Yer<T>> semtsiz;
}

class _Grup<T> {
  _Grup(this.kademe, this.yerler, this.orta, this.adlar, [this.ilce]);
  _Grup.bolum(this.kademe, _Bolum<T> b)
    : yerler = [...b.yerler],
      orta = b.orta,
      adlar = [b.ad],
      ilce = b.ilce;

  final GrupKademesi kademe;
  final List<_Yer<T>> yerler;
  final _Yer<T> orta;
  final List<String> adlar;
  final String? ilce;
  Offset kayma = Offset.zero;
  bool _karisik = false;

  Offset get yer => orta.yer;
  Offset ekranda(double olcek, double dikey) =>
      Offset(yer.dx * olcek, yer.dy * olcek * dikey);

  String? get etiketAdi => adlar.isEmpty ? null : grupAdi(adlar);

  void kat(List<_Yer<T>> y, List<String> a) {
    yerler.addAll(y);
    adlar.addAll(a);
    _karisik = true;
  }

  Kume<T> kume(double olcek, double dikey) {
    if (_karisik) yerler.sort((a, b) => a.sira.compareTo(b.sira));
    final kaydi = kayma.distance > 1;
    return Kume(
      yerler.first.oge,
      [for (final y in yerler) y.oge],
      kademe: kademe,
      adlar: adlar,
      konum: kaydi
          ? _yeryuzu(yer + Offset(kayma.dx / olcek, kayma.dy / (olcek * dikey)))
          : orta.konum,
      // Az kayan pin zaten yerinin üstündedir; bağ çizgisi gerekmez.
      bagliYer: kayma.distance > 14 ? orta.konum : null,
    );
  }
}

/// "Karagöz Mahallesi" haritada "Karagöz" diye yazılır.
String semtAdi(String ad) =>
    ad.replaceFirst(RegExp(r'\s+(Mahallesi|Mah\.?)$'), '');

/// Grubun adı: "Fatih", birkaç semt bir aradaysa "Karagöz çevresi".
String grupAdi(List<String> adlar) =>
    adlar.length > 1 ? ceviri.m0Cevresi(adlar.first) : adlar.first;

/// Grup pininin altındaki yazı: ilçenin adı ("Silifke"), ilde ve semtte
/// altında kaç yer olduğu da. İlçenin sayısı pinin köşesindedir; sokaktaki pinlerin
/// altında yazı yoktur.
String? grupEtiketi(Kume<Object?> k) {
  if (k.adlar.isEmpty) return null;
  final ad = grupAdi(k.adlar);
  return k.kademe == GrupKademesi.ilce
      ? ad
      : ceviri.m01Yer(ad, k.uyeler.length).replaceFirst(' · ', '\n');
}

/// Ekran okuyucunun okuduğu: her kademede ad ve kaç yer olduğu.
String? grupOkunusu(Kume<Object?> k) => k.adlar.isEmpty
    ? null
    : ceviri
          .m01Yer(grupAdi(k.adlar), k.uyeler.length)
          .replaceFirst(' · ', ', ');

/// Yerler en yakın ölçekte de üst üste mi kalıyor (ör. kale ve içindeki
/// müze)? Öyleyse yaklaşmak boşunadır, seçim listesi hemen açılır.
bool ayrilmazMi(List<LatLng> uyeler) =>
    kumele(uyeler, (p) => p, yakinlik: 17).length == 1;
