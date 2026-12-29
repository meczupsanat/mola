import 'package:latlong2/latlong.dart';

import '../model/alerjen.dart';
import '../model/mekan.dart';
import 'alerjen.dart';
import '../veri/ozel_gunler.dart';
import 'gunes.dart';
import 'mesafe.dart';
import '../dil.dart';

/// Aynı yerde bu kadar kalınca MOLA kısa bir yürüyüş önerir; 2. ve 3.
/// katında yeniden hatırlatır. Doğru süre sahada denenerek ayarlanacak.
const hareketsizlikEsigi = Duration(hours: 1);

/// Bir oturuşta gönderilen en fazla öneri haberi; sonra o oturuşta susulur.
const enFazlaHareketsizlikHaberi = 3;

/// Bu çemberin içinde kalan kullanıcı "aynı yerde" sayılır.
const double yerindeCemberi = 100;

/// Bir yerin bu kadar yakınında [ugramaSuresi] kalınca oraya uğranmış sayılır.
const double ugramaMesafesi = 50;
const ugramaSuresi = Duration(minutes: 5);

/// Bir yerin bu kadar yakınında [bakmaSuresi] kalınca "yerinde yavaş bak"
/// haberi gelir.
const double bakmaMesafesi = 60;
const bakmaSuresi = Duration(minutes: 2);

/// Öneri bildiriminde aranan en uzak yer (yaklaşık 20 dk yürüme).
const double oneriMesafesi = 1500;

/// Aynı yerde ne kadar zamandır oturulduğunu izler.
class Hareketsizlik {
  LatLng? _capa;
  DateTime? _bas;
  int _verilenHaber = 0;

  /// Oturulan yer; kullanıcı [yerindeCemberi]'nin dışına çıkınca değişir.
  LatLng? get capa => _capa;

  Duration sure(DateTime simdi) =>
      _bas == null ? Duration.zero : simdi.difference(_bas!);

  /// Yeni konumu işler. Kullanıcı yerinden kalktıysa sayaç sıfırlanır.
  void konum(LatLng k, DateTime simdi) {
    final c = _capa;
    if (c == null || metreArasi(c, k) > yerindeCemberi) {
      _capa = k;
      _bas = simdi;
      _verilenHaber = 0;
    }
  }

  /// Oturuşu bitirir; sonraki konum yeni bir oturuş başlatır (ör. araca
  /// binince).
  void sifirla() {
    _capa = null;
    _bas = null;
    _verilenHaber = 0;
  }

  /// Oturuş 1., 2. ya da 3. saatini yeni doldurduysa o sırayı (1-3) döner;
  /// değilse null. Telefon uykudayken birden fazla eşik geçtiyse yalnız en
  /// sonuncusu için bir kez haber verilir. Üçüncüden sonra o oturuşta susar.
  int? haberSirasi(DateTime simdi, {Duration esik = hareketsizlikEsigi}) {
    if (_bas == null || _verilenHaber >= enFazlaHareketsizlikHaberi) {
      return null;
    }
    final dolan = sure(simdi).inMinutes ~/ esik.inMinutes;
    final sira = dolan > enFazlaHareketsizlikHaberi
        ? enFazlaHareketsizlikHaberi
        : dolan;
    if (sira <= _verilenHaber) return null;
    _verilenHaber = sira;
    return sira;
  }
}

/// Bir yerin dibinde birkaç dakika kalınca orayı "uğrandı" sayar.
class UgramaIzleyici {
  final Map<String, DateTime> _yaninda = {};

  /// Bu konumla uğrama süresini dolduran yerleri döner.
  List<Mekan> konum(LatLng k, DateTime simdi, Iterable<Mekan> mekanlar) {
    final yakin = {
      for (final m in mekanlar)
        if (metreArasi(k, m.konum) <= ugramaMesafesi) m.id: m,
    };
    _yaninda.removeWhere((id, _) => !yakin.containsKey(id));
    final dolan = <Mekan>[];
    for (final m in yakin.values) {
      final bas = _yaninda.putIfAbsent(m.id, () => simdi);
      if (simdi.difference(bas) >= ugramaSuresi) dolan.add(m);
    }
    return dolan;
  }
}

/// Bir yerin yanında iki dakika kalınca o yeri bir kez döner; kullanıcı
/// uzaklaşıp yeniden gelmedikçe aynı yer tekrar dönmez.
class YavasBakmaIzleyici {
  final Map<String, DateTime> _yaninda = {};
  final Set<String> _verilen = {};

  List<Mekan> konum(LatLng k, DateTime simdi, Iterable<Mekan> mekanlar) {
    final yakin = {
      for (final m in mekanlar)
        if (metreArasi(k, m.konum) <= bakmaMesafesi) m.id: m,
    };
    _yaninda.removeWhere((id, _) => !yakin.containsKey(id));
    _verilen.removeWhere((id) => !yakin.containsKey(id));
    final dolan = <Mekan>[];
    for (final m in yakin.values) {
      final bas = _yaninda.putIfAbsent(m.id, () => simdi);
      if (simdi.difference(bas) >= bakmaSuresi && _verilen.add(m.id)) {
        dolan.add(m);
      }
    }
    return dolan;
  }
}

/// Uzun oturuştan sonra önerilecek yerler: her türden en uygun biri,
/// en fazla üç tane, yakından uzağa. Kapalı, uğranmış ve istenmeyen yerler
/// önerilmez. Öne çıkanlar:
/// - kullanıcının sevdiği türler (favorileri, uğradıkları ve iki kat
///   ağırlıkla keşif puanı aldıkları),
/// - radarındaki yerler,
/// - bugün özel bir güne bağlı yerler ([oneCikan]),
/// - yağmurda ya da sert rüzgârda kapalı yerler, güzel havada açık hava,
/// - gün batımından önceki bir saatte seyir noktaları.
List<Mekan> hareketOnerileri(
  LatLng k,
  Iterable<Mekan> mekanlar, {
  Set<String> ugranan = const {},
  Set<String> istenmeyen = const {},
  Set<String> favori = const {},
  Set<String> radar = const {},
  Set<Alerjen> hassasiyet = const {},
  DateTime? simdi,
  double enUzak = oneriMesafesi,
  Set<String> kesfedilen = const {},
  Set<String> oneCikan = const {},
  OneriHavasi hava = OneriHavasi.bilinmiyor,
  Map<MekanTuru, int> iyiGelen = const {},
  bool yorgun = false,
}) {
  final tumu = mekanlar.toList();
  // "Daha yorgun" dendikten sonra öneriler yakına ve oturulacak yere kayar.
  if (yorgun && enUzak > yorgunMesafesi) enUzak = yorgunMesafesi;
  final sevilen = <MekanTuru, int>{};
  for (final m in tumu) {
    var agirlik = 0;
    if (favori.contains(m.id) || ugranan.contains(m.id)) agirlik++;
    if (kesfedilen.contains(m.id)) agirlik++;
    if (agirlik > 0) sevilen[m.tur] = (sevilen[m.tur] ?? 0) + agirlik;
  }
  // Molası iyi gelen türler iki kat ağırlıkla öne çıkar.
  for (final e in iyiGelen.entries) {
    sevilen[e.key] = (sevilen[e.key] ?? 0) + 2 * e.value;
  }
  final gunBatimiYakin = simdi != null && gunBatimiYakinMi(k, simdi);
  double skor(Mekan m) {
    var s = metreArasi(k, m.konum) / (1 + 0.25 * (sevilen[m.tur] ?? 0));
    if (radar.contains(m.id)) s *= 0.4;
    if (oneCikan.contains(m.id)) s *= 0.05;
    final acikHava = !m.tur.kapisiVarMi && m.tur != MekanTuru.tarihiAlan;
    switch (hava) {
      case OneriHavasi.kapali:
        if (m.tur.kapisiVarMi) s *= 0.5;
        if (acikHava) s *= 1.5;
      case OneriHavasi.guzel:
        if (acikHava) s *= 0.7;
      case OneriHavasi.bilinmiyor:
        break;
    }
    if (gunBatimiYakin && m.tur == MekanTuru.seyirNoktasi) s *= 0.3;
    if (yorgun && dinlenmeTurleriOneri.contains(m.tur)) s *= 0.6;
    return s;
  }

  final enIyi = <MekanTuru, Mekan>{};
  for (final m in tumu) {
    if (m.kapali || ugranan.contains(m.id) || istenmeyen.contains(m.id)) {
      continue;
    }
    if (simdi != null && !m.onerilirMi(simdi)) {
      continue;
    }
    // Seçtiğin alerjenleri bildiğimiz her yemeğinde genelde içeren yer
    // önerilmez; tek aday o olsa bile.
    if (mekanUyumu(m.id, hassasiyet) == MekanUyumu.hepsiIcerir) continue;
    final d = metreArasi(k, m.konum);
    // Oturduğun yerin kendisi öneri sayılmaz.
    if (d <= ugramaMesafesi || d > enUzak) continue;
    final eldeki = enIyi[m.tur];
    if (eldeki == null || _once(m, eldeki, skor, hassasiyet)) {
      enIyi[m.tur] = m;
    }
  }
  // Yeşil mola: MOLA noktasının eşi olan park ayrıca önerilmez, eşiyle
  // birlikte gelir; işletme öneride yerini korur.
  final isletme = enIyi[MekanTuru.molaNoktasi];
  final park = enIyi[MekanTuru.dogaAlani];
  if (isletme != null && park != null) {
    final es = yesilEs(isletme, tumu, simdi: simdi);
    if (es?.id == park.id) enIyi.remove(MekanTuru.dogaAlani);
  }
  final sirali = enIyi.values.toList()
    ..sort((a, b) => skor(a).compareTo(skor(b)));
  return sirali.take(enFazlaOneri).toList();
}

/// Yeşil mola eşleşmesinde bir MOLA noktasıyla park arasındaki en uzak
/// mesafe (yaklaşık 3 dk yürüme).
const double yesilEsMesafesi = 200;

/// Bir MOLA noktasının yanındaki park ya da doğa alanı: en yakın, açık,
/// [yesilEsMesafesi] içinde olan. Yalnız MOLA noktaları için aranır;
/// başka türde ya da yakında park yoksa null.
Mekan? yesilEs(Mekan isletme, Iterable<Mekan> mekanlar, {DateTime? simdi}) {
  if (isletme.tur != MekanTuru.molaNoktasi) return null;
  Mekan? enYakin;
  var enKisa = double.infinity;
  for (final m in mekanlar) {
    if (m.tur != MekanTuru.dogaAlani || m.kapali) continue;
    if (simdi != null && !m.onerilirMi(simdi)) continue;
    final d = metreArasi(isletme.konum, m.konum);
    if (d <= yesilEsMesafesi && d < enKisa) {
      enKisa = d;
      enYakin = m;
    }
  }
  return enYakin;
}

/// Önerilen yerlerdeki MOLA noktalarının yeşil eşleri, işletmenin
/// kimliğine göre.
Map<String, Mekan> yesilEsler(
  Iterable<Mekan> oneriler,
  Iterable<Mekan> mekanlar, {
  DateTime? simdi,
}) => {for (final o in oneriler) o.id: ?yesilEs(o, mekanlar, simdi: simdi)};

/// Önerilerde havanın etkisi.
enum OneriHavasi {
  /// Yağmur olasılığı yüksek ya da rüzgâr sert: önce kapalı yerler.
  kapali,

  /// Yağış yok, rüzgâr hafif: önce park ve seyir noktaları.
  guzel,
  bilinmiyor,
}

/// Saatlik tahminden önerinin havası.
OneriHavasi oneriHavasi({required int yagisOlasiligi, required double ruzgar}) {
  if (yagisOlasiligi >= 60 || ruzgar >= 40) return OneriHavasi.kapali;
  if (yagisOlasiligi <= 20 && ruzgar < 25) return OneriHavasi.guzel;
  return OneriHavasi.bilinmiyor;
}

/// Yorgunken önerilen en uzak yer (yaklaşık 7 dk yürüme).
const double yorgunMesafesi = 600;

/// Yorgunken öne çıkan, oturulacak yer türleri.
const dinlenmeTurleriOneri = {MekanTuru.molaNoktasi, MekanTuru.dogaAlani};

/// Bir seferde en çok bu kadar yer önerilir; her biri ayrı türden.
const int enFazlaOneri = 5;

/// Aynı türden iki yerden [a] öne mi geçer? Bildiğimiz bütün yemekleri
/// seçilen alerjenlerden birini içeren yer, uyan bir yer varsa geride kalır.
bool _once(
  Mekan a,
  Mekan b,
  double Function(Mekan) skor,
  Set<Alerjen> hassasiyet,
) {
  // Tam uyan yer, "içerebilir, sor" denecek yerin önüne geçer.
  final ua = mekanUyumu(a.id, hassasiyet) == MekanUyumu.sorulmali;
  final ub = mekanUyumu(b.id, hassasiyet) == MekanUyumu.sorulmali;
  if (ua != ub) return !ua;
  return skor(a) < skor(b);
}

/// "1 saattir", "2 saat 15 dakikadır", "45 dakikadır".
String sureYazisi(Duration d) {
  final s = d.inHours;
  final dk = d.inMinutes % 60;
  if (s == 0) return dil('$dk dakikadır', 'for ${sayili(dk, 'minute')}');
  if (dk < 5) return dil('$s saattir', s == 1 ? 'for an hour' : 'for $s hours');
  return dil(
    '$s saat $dk dakikadır',
    'for ${sayili(s, 'hour')} ${sayili(dk, 'minute')}',
  );
}

String oneriBasligi(Duration sure) => dil(
  '${sureYazisi(sure)} buradasın',
  'You\'ve been here ${sureYazisi(sure)}',
);

/// Öneri bildiriminin cümlesi. Öneri yoksa yalnız yürüyüş önerilir.
///
/// Öne çıkan yerin elle yazılmış özeti varsa cümle onunla açılır. [sira]
/// oturuşun kaçıncı haberi olduğunu söyler: her saat listedeki başka bir
/// yer öne çıkar, aynı cümle tekrar etmez.
///
/// Öne çıkan yer bugün özel bir güne bağlıysa cümle o günle açılır.
String oneriCumlesi(
  LatLng k,
  List<Mekan> oneriler, {
  int sira = 1,
  DateTime? simdi,
  Map<String, Mekan> yesil = const {},
}) {
  final govde = _oneriCumlesi(k, oneriler, sira: sira, simdi: simdi);
  if (oneriler.isEmpty) return govde;
  final one = oneriler[(sira - 1) % oneriler.length];
  final park = yesil[one.id];
  if (park == null) return govde;
  return dil(
    '$govde Yanında ${park.ad} var; önce parkta yürüyüp sonra burada '
        'dinlenebilirsin.',
    '$govde ${park.ad} is right next to it; walk in the park first, then '
        'rest here.',
  );
}

String _oneriCumlesi(
  LatLng k,
  List<Mekan> oneriler, {
  int sira = 1,
  DateTime? simdi,
}) {
  final giris = dil(
    'Kısa bir yürüyüş iyi gelir.',
    'A short walk will do you good.',
  );
  if (oneriler.isEmpty) {
    return dil(
      '$giris Kalkıp 10 dakika yürürsen puan kazanırsın.',
      '$giris Get up and walk for 10 minutes to earn points.',
    );
  }
  final one = oneriler[(sira - 1) % oneriler.length];
  final dk = yuruyusDakikasi(metreArasi(k, one.konum));
  final diger = oneriler.length - 1;
  final ek = diger > 0
      ? dil(
          ', yakınında $diger yer daha',
          ', and ${sayili(diger, 'more place')} nearby',
        )
      : '';
  final puan = dil(
    '${diger > 0 ? 'Birini seçip' : 'Gidip'} gezersen en çok puanı '
        'orada kazanırsın.',
    '${diger > 0 ? 'Pick one and explore it' : 'Go and explore it'} '
        'to earn the most points.',
  );
  final gun = simdi == null ? null : mekaninOzelGunu(one.id, simdi);
  final onSoz = gun == null ? '' : '${gun.yazi} ';
  final davet = one.davetCumlesi;
  if (davet != null) {
    return dil(
      '$onSoz${one.ad}: $davet. $dk dk ötede$ek. $puan',
      '$onSoz${one.ad}: $davet. $dk min away$ek. $puan',
    );
  }
  if (gun != null) {
    return dil(
      '$onSoz$dk dk ötede ${one.ad} var$ek. $puan',
      '$onSoz${one.ad} is $dk min away$ek. $puan',
    );
  }
  return dil(
    '$giris $dk dk ötede ${one.ad} var$ek. $puan',
    '$giris ${one.ad} is $dk min away$ek. $puan',
  );
}

/// Oturulan yerden önerilen yere gidip gezip dönmenin tahmini süresi (dk).
int oneriBeklenenDakika(LatLng capa, Mekan m) =>
    2 * yuruyusDakikasi(metreArasi(capa, m.konum)) + m.gezmeSuresi;

/// Önerilen bir yerin tek satırlık özeti: yürüme, gezme süresi, varsa ücret.
String oneriSatiri(
  LatLng k,
  Mekan m, {
  Set<Alerjen> hassasiyet = const {},
  Mekan? yesil,
}) {
  final dk = yuruyusDakikasi(metreArasi(k, m.konum));
  final parcalar = [
    dil('$dk dk yürüme', '$dk min walk'),
    dil(
      'yaklaşık ${m.gezmeSuresi} dk gezilir',
      'about ${m.gezmeSuresi} min to visit',
    ),
    if (m.ucretYazisi != null) m.ucretYazisi!,
    if (m.saatiBilinmeyenOnerilir)
      dil(
        'saati bilinmiyor, gidersen bize yaz',
        'hours unknown, tell us if you go',
      ),
    ?alerjenIpucu(m.id, hassasiyet),
    if (yesil != null) dil('yanında ${yesil.ad}', 'next to ${yesil.ad}'),
  ];
  return '${m.ad}: ${parcalar.join(' · ')}';
}
