import '../dil.dart';
import 'mekan.dart';

/// Şehir damga defteri (Müslüm, 25 Aralık 2026): uğranan her yer o şehrin
/// defterine bir damga basar. Damgalar konuya göre setlenir ("Hanlar",
/// "Camiler"); bir set, yerleri ya da en çok [setHedefi] damgayı
/// toplayınca tamamlanır. Kimseyle kıyaslanmaz.
class DamgaSeti {
  const DamgaSeti({
    required this.anahtar,
    required this.ad,
    required this.yerler,
    required this.damgalar,
  });

  final String anahtar;
  final String ad;

  /// Bu setteki bütün yerler.
  final List<Mekan> yerler;

  /// Uğranmış olanlar.
  final List<Mekan> damgalar;

  /// Seti bitirmek için gereken damga: kalabalık setlerde [setHedefi].
  int get hedef => yerler.length < setHedefi ? yerler.length : setHedefi;
  bool get tamam => damgalar.length >= hedef;
}

/// Kalabalık bir set (ör. İstanbul'un camileri) bu kadar damgayla biter.
const setHedefi = 10;

/// Üç yerden az olan konu set olmaz.
const enAzSetYeri = 3;

String _kucuk(String s) =>
    s.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

bool _kelimeVar(
  String ad,
  List<String> kokler, {
  List<String> sonlar = const [],
  List<String> haric = const [],
}) {
  final k = _kucuk(ad);
  for (final kelime in k.split(RegExp(r"[\s\-'’()]+"))) {
    if (haric.any(kelime.startsWith)) continue;
    for (final kok in kokler) {
      if (kelime.startsWith(kok)) return true;
    }
    // "Bayazhan", "Kürkçühan" gibi bitişik yazılanlar.
    for (final son in sonlar) {
      if (kelime.endsWith(son)) return true;
    }
  }
  return false;
}

/// Bir yerin hangi sete girdiği; uymuyorsa null. Bir yer tek sete girer.
String? damgaSetiAnahtari(Mekan m) {
  if (m.kapali) return null;
  switch (m.tur) {
    case MekanTuru.muze:
      return 'muzeler';
    case MekanTuru.carsiPazar:
      return 'carsilar';
    case MekanTuru.seyirNoktasi:
      return 'seyir';
    case MekanTuru.dogaAlani:
      return 'doga';
    case MekanTuru.sanatSahne:
      return 'sahneler';
    case MekanTuru.zanaatAtolyesi:
      return 'zanaat';
    case MekanTuru.molaNoktasi:
      return 'lezzet';
    case MekanTuru.tarihiAlan:
      final ad = m.ad;
      // Önce ibadet ve türbe: "Turhan Sultan Türbesi" han değildir.
      if (_kelimeVar(ad, ['kilise', 'church', 'surp', 'aya', 'katedral'])) {
        return 'kiliseler';
      }
      if (_kelimeVar(ad, ['sinagog', 'havra', 'havara'])) return 'sinagoglar';
      if (_kelimeVar(ad, ['cami', 'mescid', 'külliye'])) return 'camiler';
      if (_kelimeVar(ad, ['türbe', 'mezar'])) return 'turbeler';
      if (_kelimeVar(ad, ['hamam'])) return 'hamamlar';
      if (_kelimeVar(
        ad,
        ['han'],
        sonlar: ['han', 'hanı'],
        haric: ['hanım', 'hanedan'],
      )) {
        return 'hanlar';
      }
      if (_kelimeVar(ad, ['kale', 'sur', 'burç', 'hisar'])) return 'kaleler';
      if (_kelimeVar(ad, ['çeşme', 'sebil'])) return 'cesmeler';
      if (_kelimeVar(ad, ['köşk', 'konak', 'saray', 'yalı'])) {
        return 'konaklar';
      }
      return null;
  }
}

String damgaSetiAdi(String anahtar) => switch (anahtar) {
  'hanlar' => dil('Hanlar', 'Caravanserais'),
  'hamamlar' => dil('Hamamlar', 'Bathhouses'),
  'kiliseler' => dil('Kiliseler', 'Churches'),
  'sinagoglar' => dil('Sinagoglar', 'Synagogues'),
  'camiler' => dil('Camiler', 'Mosques'),
  'kaleler' => dil('Kaleler ve surlar', 'Castles and walls'),
  'cesmeler' => dil('Çeşmeler ve sebiller', 'Fountains'),
  'turbeler' => dil('Türbeler', 'Tombs'),
  'konaklar' => dil('Konaklar ve köşkler', 'Mansions'),
  'muzeler' => dil('Müzeler', 'Museums'),
  'carsilar' => dil('Çarşılar ve pazarlar', 'Bazaars and markets'),
  'seyir' => dil('Seyir noktaları', 'Viewpoints'),
  'doga' => dil('Parklar ve doğa', 'Parks and nature'),
  'sahneler' => dil('Sahneler', 'Stages'),
  'zanaat' => dil('Zanaat atölyeleri', 'Craft workshops'),
  'lezzet' => dil('Lezzet durakları', 'Food stops'),
  _ => anahtar,
};

/// Şehrin yerlerinden damga setleri: önce en çok ilerlenenler, sonra
/// kalabalık olanlar.
List<DamgaSeti> damgaSetleri(List<Mekan> mekanlar, Set<String> ugranan) {
  final gruplar = <String, List<Mekan>>{};
  for (final m in mekanlar) {
    final a = damgaSetiAnahtari(m);
    if (a == null) continue;
    (gruplar[a] ??= []).add(m);
  }
  final setler = [
    for (final e in gruplar.entries)
      if (e.value.length >= enAzSetYeri)
        DamgaSeti(
          anahtar: e.key,
          ad: damgaSetiAdi(e.key),
          yerler: e.value,
          damgalar: [
            for (final m in e.value)
              if (ugranan.contains(m.id)) m,
          ],
        ),
  ];
  double oran(DamgaSeti s) => s.damgalar.length / s.hedef;
  setler.sort((a, b) {
    final o = oran(b).compareTo(oran(a));
    return o != 0 ? o : b.yerler.length.compareTo(a.yerler.length);
  });
  return setler;
}
