import 'dart:math' as m;

import 'package:latlong2/latlong.dart';

import '../dil.dart';

/// Yol tarifinde bir dönüş ya da hareket ("sola dön", "düz devam et").
class YolAdimi {
  const YolAdimi({
    required this.komut,
    required this.metre,
    required this.konum,
    this.tur = '',
    this.yon = '',
    this.yolAdi = '',
  });

  /// Mapbox'ın yazdığı cümle, ör. "Divanyolu Caddesi'ne sağdan dönün".
  final String komut;

  /// Bu adımdan bir sonrakine kadar yürünecek yol.
  final double metre;

  /// Dönüşün yapıldığı nokta.
  final LatLng konum;

  /// Mapbox'ın hareket türü: depart, turn, arrive...
  final String tur;

  /// left, right, slight left, straight...
  final String yon;

  /// Dönünce girilecek yolun adı, ör. "Divanyolu Caddesi"; adsızsa boş.
  final String yolAdi;

  bool get varisMi => tur == 'arrive';

  /// Bu adım vapurla geçiliyor.
  bool get vapurMu => tur == vapurTuru;

  static const vapurTuru = 'ferry';

  /// Yolun üstünde uğranacak durak; [yolAdi] durağın adıdır.
  bool get durakMi => tur == durakTuru;

  static const durakTuru = 'durak';

  /// Yolun adı büyük yazılıp altına "Sola dön" konabilecek hareketler.
  /// Dönel kavşakta kaçıncı çıkış olduğu önemlidir; orada Mapbox'ın cümlesi
  /// olduğu gibi kalır.
  bool get adiylaMi =>
      yolAdi.isNotEmpty &&
      !varisMi &&
      !tur.contains('round') &&
      tur != 'rotary' &&
      tur != 'exit rotary';
}

/// Vapur adımında söylenen cümle; servisler "... Feribot caddesine dönün"
/// diyordu.
String vapurKomutu(String hat) =>
    hat.isEmpty ? ceviri.vapuraBin : ceviri.m0VapurunaBin(hat);

/// Yol adı; servis "-" ya da boş verdiyse boş.
String yolAdiOku(Object? ad) {
  final s = (ad ?? '').toString().trim();
  return s == '-' ? '' : s;
}

/// "Ali Çebi Caddesi caddesine doğru" -> "Ali Çebi Caddesi'ne doğru".
///
/// Mapbox'ın Türkçe cümleleri her yol adının sonuna "caddesine" ekler; adı
/// zaten Caddesi, Sokağı ya da Bulvarı ile biten yolda söz iki kez geçiyordu
/// (Müslüm'ün ekran görüntüsü, 31 Aralık 2026).
String komutuDuzelt(String komut) {
  const kisaltma = {
    'Cd.': 'Caddesi',
    'Cad.': 'Caddesi',
    'Sk.': 'Sokağı',
    'Sok.': 'Sokağı',
    'Blv.': 'Bulvarı',
    'Bulv.': 'Bulvarı',
  };
  return komut.replaceAllMapped(
    RegExp(
      r'(Caddesi|Cadde|Cad\.|Cd\.|Sokağı|Sokak|Sok\.|Sk\.|Bulvarı|Bulvar|'
      r'Blv\.|Bulv\.|Yolu|Meydanı|Köprüsü|Geçidi|Çıkmazı|Yokuşu|Aralığı|'
      r'Kavşağı|Tüneli|Parkı)\s+(?:caddesi|cadde)(ne|nde|nden|ye|de|den|)'
      r'(?=[\s,.;]|$)',
    ),
    (m) {
      final ad = kisaltma[m[1]!] ?? m[1]!;
      final ek = m[2]!;
      if (ek.isEmpty) return ad;
      final sesli = ad.toLowerCase().split('').lastWhere('aeıioöuü'.contains);
      final kalin = 'aıou'.contains(sesli);
      final a = kalin ? 'a' : 'e';
      final sesliBiter = 'aeıioöuü'.contains(ad[ad.length - 1]);
      // "Cadde" yalın kalmış: Cadde'ye, Cadde'de. Öbür ünlüyle bitenler
      // iyelikli: Caddesi'ne, Sokağı'nda.
      final n = !sesliBiter ? '' : 'n';
      final yonelme = ek == 'ne' || ek == 'ye';
      if (ad == 'Cadde') {
        return "$ad'${yonelme ? 'ye' : (ek.endsWith('den') ? 'den' : 'de')}";
      }
      if (yonelme) return "$ad'$n$a";
      final d = n.isEmpty && 'fstkçşhp'.contains(ad[ad.length - 1]) ? 't' : 'd';
      return "$ad'$n$d$a${ek.endsWith('den') ? 'n' : ''}";
    },
  );
}

/// Mapbox Directions yanıtındaki adımları okur.
List<YolAdimi> adimlariOku(Map yol) {
  final bacaklar = yol['legs'];
  if (bacaklar is! List) return const [];
  final sonuc = <YolAdimi>[];
  for (final b in bacaklar) {
    if (b is! Map || b['steps'] is! List) continue;
    for (final a in b['steps'] as List) {
      if (a is! Map) continue;
      final h = a['maneuver'];
      if (h is! Map || h['location'] is! List) continue;
      final k = h['location'] as List;
      if (k.length < 2) continue;
      final vapur = a['mode'] == 'ferry';
      final ad = yolAdiOku(a['name']);
      sonuc.add(
        YolAdimi(
          komut: vapur
              ? vapurKomutu(ad)
              : komutuDuzelt((h['instruction'] ?? '').toString()),
          metre: (a['distance'] as num? ?? 0).toDouble(),
          konum: LatLng((k[1] as num).toDouble(), (k[0] as num).toDouble()),
          tur: vapur ? YolAdimi.vapurTuru : (h['type'] ?? '').toString(),
          yon: (h['modifier'] ?? '').toString(),
          yolAdi: ad,
        ),
      );
    }
  }
  return sonuc;
}

/// İki nokta arasındaki pusula açısı (0 kuzey, 90 doğu).
double yonAcisi(LatLng a, LatLng b) {
  final e1 = a.latitude * m.pi / 180;
  final e2 = b.latitude * m.pi / 180;
  final dl = (b.longitude - a.longitude) * m.pi / 180;
  final y = m.sin(dl) * m.cos(e2);
  final x = m.cos(e1) * m.sin(e2) - m.sin(e1) * m.cos(e2) * m.cos(dl);
  return (m.atan2(y, x) * 180 / m.pi + 360) % 360;
}

const _mesafe = Distance();

/// Yürüyüş sırasında hangi dönüşün sırada olduğunu izler ve neyin sesli
/// söyleneceğine karar verir. Her dönüş iki kez söylenir: yaklaşırken
/// (yaklaşık 120 m kala) ve dönüşün hemen önünde (25 m kala).
class YolTarifi {
  YolTarifi(this.adimlar);

  final List<YolAdimi> adimlar;

  /// Sıradaki dönüş; ilk adım (yola çıkış) geçilmiş sayılır.
  int _sira = 1;
  final _soylenenler = <String>{};
  double? _kalanMetre;

  /// Sıradaki dönüş noktasına şimdiye dek en çok ne kadar yaklaşıldı.
  double? _enYakin;

  /// Köşe kesilse de bu kadar yaklaşıp uzaklaşınca dönüş yapılmış sayılır.
  static const kesmeMesafesi = 40.0;
  static const uzaklasmaPayi = 10.0;

  static const uzakDuyuru = 120.0;
  static const yakinDuyuru = 25.0;

  /// Dönüş noktasına bu kadar yaklaşınca dönüş yapılmış sayılır.
  static const gecisMesafesi = 15.0;

  YolAdimi? get siradaki => _sira < adimlar.length ? adimlar[_sira] : null;

  /// Sıradakinden sonraki dönüş ("Ardından" şeridi); yoksa boş.
  YolAdimi? get sonraki =>
      _sira + 1 < adimlar.length ? adimlar[_sira + 1] : null;

  /// Hedefe yol boyunca kalan uzaklık: sıradaki dönüşe kalan ile sonraki
  /// adımların toplamı. Adım yoksa ya da konum gelmediyse boştur.
  double? get kalanYol {
    final k = _kalanMetre;
    if (k == null) return null;
    var toplam = k;
    for (var i = _sira; i < adimlar.length; i++) {
      toplam += adimlar[i].metre;
    }
    return toplam;
  }

  /// Sıradaki dönüşe kalan yol; konum gelmeden boştur.
  double? get kalanMetre => _kalanMetre;

  bool get bitti => _sira >= adimlar.length;

  /// Yeni konumda sırayı ilerletir; söylenecek cümle varsa onu döndürür.
  String? konum(LatLng k) {
    if (adimlar.isEmpty) return null;
    if (_sira == 1 && _soylenenler.isEmpty && adimlar.length > 1) {
      // Yola çıkarken ilk cümle hemen söylenir.
      _soylenenler.add('0');
      final ilk = adimlar.first.komut;
      final g = _guncelle(k);
      // İlk dönüş başlangıca çok yakınsa (15 m) o dönüş söylenir; yutulmaz.
      if (g != null && !adimlar[g].varisMi) {
        _soylenenler
          ..add('$g-yakin')
          ..add('$g-uzak');
        return adimlar[g].komut;
      }
      return ilk.isEmpty ? null : ilk;
    }
    final gecilen = _guncelle(k);
    // Konum seyrek geldiyse dönüş söylenmeden geçilmiş olabilir; o zaman
    // son geçilen dönüş yine de bir kez söylenir.
    if (gecilen != null &&
        !adimlar[gecilen].varisMi &&
        _soylenenler.add('$gecilen-yakin')) {
      _soylenenler.add('$gecilen-uzak');
      return adimlar[gecilen].komut;
    }
    final a = siradaki;
    final kalan = _kalanMetre;
    if (a == null || kalan == null) return null;
    if (kalan <= yakinDuyuru && _soylenenler.add('$_sira-yakin')) {
      _soylenenler.add('$_sira-uzak');
      return a.komut;
    }
    if (kalan <= uzakDuyuru &&
        kalan > yakinDuyuru * 2 &&
        _soylenenler.add('$_sira-uzak')) {
      return ceviri.m0MetreSonra1(_yuvarla(kalan), _kucukHarf(a.komut));
    }
    return null;
  }

  /// Sırayı ilerletir; bu konumda geçilen son dönüşün sırasını döndürür.
  int? _guncelle(LatLng k) {
    int? gecilen;
    // Paralel sokaktan yola sonraki bir dönüşte katılındıysa sıra o dönüşe
    // atlar; eski dönüşte takılı kalınmaz.
    final simdikiMesafe = _sira < adimlar.length
        ? _mesafe(k, adimlar[_sira].konum)
        : double.infinity;
    for (var j = _sira + 1; j < adimlar.length && j <= _sira + 3; j++) {
      if (adimlar[j].varisMi) break;
      final jMesafe = _mesafe(k, adimlar[j].konum);
      if (jMesafe <= kesmeMesafesi && jMesafe < simdikiMesafe) {
        _sira = j;
        _enYakin = null;
        break;
      }
    }
    // Dönüş noktasına çok yaklaşıldıysa ya da yakınından geçilip
    // uzaklaşılmaya başlandıysa (köşe kesildiyse) sıra ilerler.
    while (_sira < adimlar.length && !adimlar[_sira].varisMi) {
      final simdiki = _mesafe(k, adimlar[_sira].konum);
      final enYakin = _enYakin == null || simdiki < _enYakin!
          ? simdiki
          : _enYakin!;
      _enYakin = enYakin;
      final gecildi =
          enYakin <= kesmeMesafesi && simdiki > enYakin + uzaklasmaPayi;
      if (simdiki <= gecisMesafesi || gecildi) {
        gecilen = _sira;
        _sira++;
        _enYakin = null;
      } else {
        break;
      }
    }
    final a = siradaki;
    _kalanMetre = a == null ? null : _mesafe(k, a.konum);
    return gecilen;
  }

  static int _yuvarla(double metre) =>
      ((metre / 10).round() * 10).clamp(10, 990);

  static String _kucukHarf(String s) {
    if (s.isEmpty) return s;
    final ilk = s[0];
    final kucuk = ingilizceMi
        ? ilk.toLowerCase()
        : (ilk == 'I' ? 'ı' : (ilk == 'İ' ? 'i' : ilk.toLowerCase()));
    return kucuk + s.substring(1);
  }
}
