import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/calisma_saatleri.dart';
import '../model/mekan.dart';

// Yer verisinin uzaktan güncellenmesi (Müslüm, 25 Aralık 2026: "öyle
// olması gerekiyorsa öyle yapalım"). Yer bilgileri APK'nın içinde; bir
// saati düzeltmek ya da yer eklemek için yeni APK gerekmesin diye uygulama
// açılışta depodaki düzeltme dosyasını uygular. Dosya bir önceki açılışta
// indirilip saklanır: açılış beklemez, internetsiz de çalışır. Yeni APK
// çıkınca dosyadaki düzeltmeler kaynağa işlenir ve dosyadan silinir.

const yerGuncellemeAdresi =
    'https://raw.githubusercontent.com/meczupsanat/mola/main/veri/yer_guncellemeleri.json';
const _saklamaAnahtari = 'yer_guncellemeleri';

/// Dosyanın biçimi; uygulama bilmediği sürümü uygulamaz.
const yerGuncellemeSurumu = 1;

/// Uzaktan gelen saatler: değer null ise saat bilgisi kaldırılır.
final Map<String, CalismaSaatleri?> uzakSaatler = {};

/// Uzaktan gelen ücret yazıları: değer null ise ücret bilgisi kaldırılır.
final Map<String, String?> uzakUcretler = {};

/// Uzaktan gelen ücret yazılarının İngilizcesi (İngilizce ve Arapçada).
final Map<String, String?> uzakUcretlerEn = {};

/// Düzeltme dosyası.
class YerGuncellemesi {
  const YerGuncellemesi({
    this.yerler = const {},
    this.yeni = const [],
    this.kaldir = const {},
    this.saatler = const {},
    this.ucretler = const {},
    this.ucretlerEn = const {},
  });

  /// Var olan yerlerin değişen alanları (ad, ozet, hikaye, not, kapali,
  /// kapaliNedeni, ucret, adres, enlem, boylam, kaynak).
  final Map<String, Map<String, dynamic>> yerler;
  final List<Mekan> yeni;
  final Set<String> kaldir;
  final Map<String, CalismaSaatleri?> saatler;
  final Map<String, String?> ucretler;
  final Map<String, String?> ucretlerEn;

  /// Bozuk ya da bilinmeyen sürümde null.
  static YerGuncellemesi? coz(String ham) {
    try {
      final j = jsonDecode(ham) as Map<String, dynamic>;
      if ((j['surum'] as num?)?.toInt() != yerGuncellemeSurumu) return null;
      final ucretler = <String, String?>{};
      final ucretlerEn = <String, String?>{};
      for (final e in ((j['ucretler'] as Map?) ?? const {}).entries) {
        final k = '${e.key}';
        final v = e.value;
        if (v == null) {
          ucretler[k] = null;
        } else if (v is String) {
          ucretler[k] = v;
        } else if (v is Map) {
          ucretler[k] = v['tr'] as String?;
          ucretlerEn[k] = v['en'] as String?;
        }
      }
      return YerGuncellemesi(
        yerler: {
          for (final e in ((j['yerler'] as Map?) ?? const {}).entries)
            '${e.key}': Map<String, dynamic>.from(e.value as Map),
        },
        yeni: [
          for (final y in (j['yeni'] as List?) ?? const [])
            ?_yeniMekan(Map<String, dynamic>.from(y as Map)),
        ],
        kaldir: {for (final k in (j['kaldir'] as List?) ?? const []) '$k'},
        saatler: {
          for (final e in ((j['saatler'] as Map?) ?? const {}).entries)
            '${e.key}': e.value == null
                ? null
                : saatleriCoz(Map<String, dynamic>.from(e.value as Map)),
        },
        ucretler: ucretler,
        ucretlerEn: ucretlerEn,
      );
    } catch (_) {
      return null;
    }
  }
}

Mekan? _yeniMekan(Map<String, dynamic> j) {
  try {
    final tur = MekanTuru.values.byName('${j['tur']}');
    return Mekan(
      id: '${j['id']}',
      ad: '${j['ad']}',
      tur: tur,
      konum: LatLng(
        (j['enlem'] as num).toDouble(),
        (j['boylam'] as num).toDouble(),
      ),
      ozet: '${j['ozet'] ?? ''}',
      hikaye: '${j['hikaye'] ?? ''}',
      kaynak: '${j['kaynak']}',
      not: j['not'] as String?,
      kapali: j['kapali'] == true,
      kapaliNedeni: j['kapaliNedeni'] as String?,
      ucret: j['ucret'] as String?,
      adres: j['adres'] as String?,
    );
  } catch (_) {
    return null;
  }
}

/// {"kis": {"hergun": ["09:00-17:00"], "kapali": [1]} ya da gün gün
/// {"1": ["09:00-17:00"]}, "yaz": ..., "kaynak", "dogrulandi", "not",
/// "tatilKapali": ["yilbasi", "ramazanBayrami", "kurbanBayrami", "resmi"],
/// "herZaman": true}.
CalismaSaatleri? saatleriCoz(Map<String, dynamic> j) {
  final kaynak = '${j['kaynak'] ?? ''}';
  final dogrulandi = '${j['dogrulandi'] ?? ''}';
  if (kaynak.isEmpty || dogrulandi.isEmpty) return null;
  if (j['herZaman'] == true) {
    return CalismaSaatleri.herZamanAcik(
      kaynak: kaynak,
      dogrulandi: dogrulandi,
      not: j['not'] as String?,
    );
  }
  Hafta? hafta(Object? h) {
    if (h is! Map) return null;
    List<Aralik> araliklar(Object? l) => [
      for (final a in (l as List? ?? const []))
        if ('$a'.split('-') case [final ac, final ka]) Aralik.saat(ac, ka),
    ];
    if (h.containsKey('hergun')) {
      return herGun(
        araliklar(h['hergun']),
        kapaliGunler: {
          for (final g in (h['kapali'] as List? ?? const []))
            (g as num).toInt(),
        },
      );
    }
    final sonuc = <int, List<Aralik>>{};
    for (final e in h.entries) {
      final g = int.tryParse('${e.key}');
      if (g != null) sonuc[g] = araliklar(e.value);
    }
    return sonuc;
  }

  final kis = hafta(j['kis']);
  if (kis == null) return null;
  return CalismaSaatleri(
    kis: kis,
    yaz: hafta(j['yaz']),
    yazIlkAy: (j['yazIlkAy'] as num?)?.toInt() ?? 4,
    yazSonAy: (j['yazSonAy'] as num?)?.toInt() ?? 9,
    kapaliTatiller: {
      for (final t in Tatil.values)
        if ((j['tatilKapali'] as List? ?? const []).contains(t.name)) t,
    },
    kaynak: kaynak,
    dogrulandi: dogrulandi,
    not: j['not'] as String?,
  );
}

Mekan _degistir(Mekan m, Map<String, dynamic> d) {
  String? metin(String k, String? eski) =>
      d.containsKey(k) ? d[k] as String? : eski;
  final enlem = (d['enlem'] as num?)?.toDouble();
  final boylam = (d['boylam'] as num?)?.toDouble();
  return Mekan(
    id: m.id,
    ad: metin('ad', m.ad) ?? m.ad,
    tur: m.tur,
    konum: enlem != null && boylam != null ? LatLng(enlem, boylam) : m.konum,
    ozet: metin('ozet', m.ozet) ?? m.ozet,
    hikaye: metin('hikaye', m.hikaye) ?? m.hikaye,
    kaynak: metin('kaynak', m.kaynak) ?? m.kaynak,
    puan: m.puan,
    sesYolu: m.sesYolu,
    not: metin('not', m.not),
    elleOnayli: m.elleOnayli,
    kamuTesisi: m.kamuTesisi,
    kapali: d.containsKey('kapali') ? d['kapali'] == true : m.kapali,
    kapaliNedeni: metin('kapaliNedeni', m.kapaliNedeni),
    tehlikeli: m.tehlikeli,
    gezmeSuresiDk: m.gezmeSuresiDk,
    ucret: metin('ucret', m.ucret),
    erisilebilirlik: m.erisilebilirlik,
    adres: metin('adres', m.adres),
  );
}

/// Düzeltmeleri yer listesine uygular; saat ve ücretleri ortak haritalara
/// yazar.
List<Mekan> guncellemeyiUygula(List<Mekan> taban, YerGuncellemesi g) {
  uzakSaatler
    ..clear()
    ..addAll(g.saatler);
  uzakUcretler
    ..clear()
    ..addAll(g.ucretler);
  uzakUcretlerEn
    ..clear()
    ..addAll(g.ucretlerEn);
  final varOlan = {for (final m in taban) m.id};
  return [
    for (final m in taban)
      if (!g.kaldir.contains(m.id))
        g.yerler[m.id] == null ? m : _degistir(m, g.yerler[m.id]!),
    for (final m in g.yeni)
      if (!varOlan.contains(m.id) && !g.kaldir.contains(m.id)) m,
  ];
}

/// Açılışta: saklı düzeltmeleri uygular (beklemeden), sonra arka planda
/// yenisini indirip bir sonraki açılış için saklar.
Future<List<Mekan>> yerGuncellemeleriniUygula(
  List<Mekan> taban, {
  http.Client? istemci,
}) async {
  var sonuc = taban;
  try {
    final p = await SharedPreferences.getInstance();
    final ham = p.getString(_saklamaAnahtari);
    if (ham != null) {
      final g = YerGuncellemesi.coz(ham);
      if (g != null) sonuc = guncellemeyiUygula(taban, g);
    }
    // Bir sonraki açılış için indir; açılışı bekletmez.
    () async {
      try {
        final y = await (istemci ?? http.Client())
            .get(Uri.parse(yerGuncellemeAdresi))
            .timeout(const Duration(seconds: 15));
        if (y.statusCode != 200) return;
        final yeni = utf8.decode(y.bodyBytes);
        if (YerGuncellemesi.coz(yeni) != null) {
          await p.setString(_saklamaAnahtari, yeni);
        }
      } catch (_) {}
    }();
  } catch (_) {}
  return sonuc;
}
