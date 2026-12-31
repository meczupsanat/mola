import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../model/alerjen.dart';
import '../model/kayitli_rota.dart';
import '../servis/liste_deposu.dart';
import '../servis/saat.dart';
import '../veri/yemek_turleri.dart';
import 'sevenler.dart';

/// Kullanıcının kişisel listeleri: Favorilerim, Radarımdakiler,
/// Gitmek İstemiyorum, Rotam (sıralı duraklar) ve uğranan yerler. Depo verilirse her değişiklik telefona yazılır ve
/// [yukle] ile geri okunur.
class Listelerim extends ChangeNotifier {
  Listelerim({this.depo});

  final ListeDeposu? depo;

  final Set<String> _favori = {};
  final Set<String> _radar = {};
  final Set<String> _istenmeyen = {};

  /// Uğranan yerler: dibinde birkaç dakika kalınan ya da elle işaretlenen.
  /// Bu yerler bir daha önerilmez, haritada soluk görünür.
  final Set<String> _ugranan = {};

  /// Uğranan yerlerin ilk uğrama zamanı. Gezi günlüğü bundan sıralanır;
  /// tarih tutulmaya başlanmadan önceki uğramalarda zaman yoktur.
  final Map<String, DateTime> _ugramaZamani = {};

  /// Hikâyesi yerinde, yerin yakınındayken sonuna kadar dinlenen yerler ve
  /// ilk dinlenme zamanı. Şehir defterinde gösterilir.
  final Map<String, DateTime> _yerindeDinlenen = {};

  bool yerindeDinlendiMi(String id) => _yerindeDinlenen.containsKey(id);
  Set<String> get yerindeDinlenenler => Set.unmodifiable(_yerindeDinlenen.keys);

  /// Hikâye yerinde sonuna kadar dinlendi; ilk kezse doğru döner.
  bool yerindeDinlendi(String id, {DateTime? zaman}) {
    if (_yerindeDinlenen.containsKey(id)) return false;
    _yerindeDinlenen[id] = zaman ?? uygulamaSaati();
    notifyListeners();
    return true;
  }

  /// Keşif puanı alınan yerler: türleri önerilerde iki kat öne çıkar.
  final Set<String> _kesfedilen = {};
  Set<String> get kesfedilenler => Set.unmodifiable(_kesfedilen);

  void kesfedildi(String id) {
    if (_kesfedilen.add(id)) notifyListeners();
  }

  /// [gun] içinde ilk kez uğranan yerlerin sayısı.
  int gunIcindeUgranan(DateTime gun) => _ugramaZamani.values
      .where(
        (z) => z.year == gun.year && z.month == gun.month && z.day == gun.day,
      )
      .length;

  bool ugradiMi(String id) => _ugranan.contains(id);
  Set<String> get ugrananlar => Set.unmodifiable(_ugranan);
  DateTime? ugramaZamani(String id) => _ugramaZamani[id];

  /// Gezi günlüğü: uğranan yerler, en yenisi önce. Tarihi olmayanlar sonda.
  List<String> get gunluk {
    final l = _ugranan.toList()
      ..sort((a, b) {
        final za = _ugramaZamani[a], zb = _ugramaZamani[b];
        if (za == null && zb == null) return a.compareTo(b);
        if (za == null) return 1;
        if (zb == null) return -1;
        return zb.compareTo(za);
      });
    return l;
  }

  /// Yere uğrandı; ilk kez uğrandıysa doğru döner.
  bool ugrandi(String id, {DateTime? zaman}) {
    if (!_ugranan.add(id)) return false;
    _ugramaZamani[id] = zaman ?? uygulamaSaati();
    notifyListeners();
    return true;
  }

  /// Elle "Uğradım" düğmesi: işaretler ya da işareti kaldırır.
  void ugramaDegistir(String id) {
    if (_ugranan.remove(id)) {
      _ugramaZamani.remove(id);
    } else {
      _ugranan.add(id);
      _ugramaZamani[id] = uygulamaSaati();
    }
    notifyListeners();
  }

  /// Önceden hazırlanan rotanın durakları, gidiş sırasıyla.
  final List<String> _rota = [];

  bool rotadaMi(String id) => _rota.contains(id);
  List<String> get rotam => List.unmodifiable(_rota);

  /// Rotada yoksa sona ekler, varsa çıkarır.
  void rotaDegistir(String id) {
    if (!_rota.remove(id)) _rota.add(id);
    notifyListeners();
  }

  /// Durakların yeni sırası (sürükleyerek ya da "en kısa sıra" ile).
  void rotaSirasi(List<String> sira) {
    _rota
      ..clear()
      ..addAll(sira);
    notifyListeners();
  }

  void rotayiTemizle() {
    _rota.clear();
    notifyListeners();
  }

  /// Rotalarım: ad verilip saklanan rotalar, en yeni önce.
  final List<KayitliRota> _kayitli = [];

  List<KayitliRota> get kayitliRotalar => List.unmodifiable(_kayitli);

  static bool _ayni(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Bu duraklar zaten kayıtlı bir rota mı.
  bool kayitliMi(List<String> duraklar) =>
      _kayitli.any((k) => _ayni(k.duraklar, duraklar));

  /// Durakları bu adla Rotalarım'a yazar; aynı adda rota varsa yenilenir.
  void rotaKaydet(String ad, List<String> duraklar) {
    final temiz = ad.trim();
    if (temiz.isEmpty || duraklar.isEmpty) return;
    _kayitli
      ..removeWhere((k) => k.ad == temiz)
      ..insert(
        0,
        KayitliRota(
          ad: temiz,
          duraklar: List.of(duraklar),
          kayit: uygulamaSaati(),
        ),
      );
    notifyListeners();
  }

  void kayitliRotaSil(String ad) {
    final once = _kayitli.length;
    _kayitli.removeWhere((k) => k.ad == ad);
    if (_kayitli.length != once) notifyListeners();
  }

  /// Rotam'da kayıtlı olmayan duraklar varsa kaybolmasın diye "Önceki
  /// rotam" adıyla saklanır.
  void _rotamiSakla() {
    if (_rota.isEmpty || kayitliMi(_rota)) return;
    final ad = ceviri.oncekiRotam;
    _kayitli
      ..removeWhere((k) => k.ad == ad)
      ..insert(
        0,
        KayitliRota(ad: ad, duraklar: List.of(_rota), kayit: uygulamaSaati()),
      );
  }

  /// Kayıtlı rotayı Rotam yapar.
  void kayitliRotayiAc(String ad) {
    for (final k in _kayitli) {
      if (k.ad != ad) continue;
      if (!_ayni(_rota, k.duraklar)) _rotamiSakla();
      _rota
        ..clear()
        ..addAll(k.duraklar.where((id) => !_istenmeyen.contains(id)));
      notifyListeners();
      return;
    }
  }

  /// Hazır ya da paylaşılan bir rotayı alır: Rotalarım'a ekler ve Rotam
  /// yapar. Önceki Rotam silinmez, Rotalarım'da kalır.
  void rotayiAl(String ad, List<String> duraklar) {
    if (duraklar.isEmpty) return;
    if (!_ayni(_rota, duraklar)) _rotamiSakla();
    final temiz = ad.trim().isEmpty ? ceviri.rota2 : ad.trim();
    _kayitli
      ..removeWhere((k) => k.ad == temiz || _ayni(k.duraklar, duraklar))
      ..insert(
        0,
        KayitliRota(
          ad: temiz,
          duraklar: List.of(duraklar),
          kayit: uygulamaSaati(),
        ),
      );
    _rota
      ..clear()
      ..addAll(duraklar.where((id) => !_istenmeyen.contains(id)));
    notifyListeners();
  }

  /// Seçilen alerjen hassasiyetleri; yalnız bu telefonda saklanır.
  final Set<Alerjen> _hassasiyet = {};

  Beslenme? _beslenme;
  bool _alkolsuz = false;

  /// Öneri ve yemek kartlarında dikkate alınanlar: seçilen alerjenler ve
  /// beslenme tercihinin kaçındıkları.
  Set<Alerjen> get hassasiyetler =>
      Set.unmodifiable({..._hassasiyet, ...?_beslenme?.kacinilan});

  /// Yalnız kullanıcının seçtiği alerjenler.
  Set<Alerjen> get seciliAlerjenler => Set.unmodifiable(_hassasiyet);

  void hassasiyetDegistir(Alerjen a) {
    if (!_hassasiyet.remove(a)) _hassasiyet.add(a);
    notifyListeners();
  }

  Beslenme? get beslenme => _beslenme;

  void beslenmeSec(Beslenme? b) {
    if (_beslenme == b) return;
    _beslenme = b;
    notifyListeners();
  }

  bool _yokussuz = false;
  bool _basamaksiz = false;

  /// "Basamaksız yol": yürüyüş yolu basamaksız ve düzgün zeminli seçilir
  /// (OpenRouteService tekerlekli sandalye profili).
  bool get basamaksiz => _basamaksiz;

  void basamaksizDegistir(bool v) {
    if (_basamaksiz == v) return;
    _basamaksiz = v;
    notifyListeners();
  }

  /// "Yokuşlardan kaçın": yürüyüş yolu en az tırmanılandan seçilir.
  bool get yokussuz => _yokussuz;

  void yokussuzDegistir(bool v) {
    if (_yokussuz == v) return;
    _yokussuz = v;
    notifyListeners();
  }

  /// "Alkol servis edilen yerleri önerme".
  bool get alkolsuz => _alkolsuz;

  void alkolsuzDegistir(bool v) {
    if (_alkolsuz == v) return;
    _alkolsuz = v;
    notifyListeners();
  }

  /// Önerilere ve haberlere girmeyecek yerler: istenmeyenler ve seçiliyse
  /// alkol servisi işinin merkezinde olan yerler. Haritada görünmeye
  /// devam ederler.
  Set<String> get onerilmeyecekler =>
      Set.unmodifiable({..._istenmeyen, if (_alkolsuz) ...alkolluYerler});

  bool favorideMi(String id) => _favori.contains(id);
  bool radardaMi(String id) => _radar.contains(id);

  /// Haritadan tamamen kaldırılan nokta mı?
  bool istenmiyorMu(String id) => _istenmeyen.contains(id);

  Set<String> get favoriler => Set.unmodifiable(_favori);
  Set<String> get radar => Set.unmodifiable(_radar);
  Set<String> get istenmeyenler => Set.unmodifiable(_istenmeyen);

  /// Kayıtlı listeleri depodan okur. Okuma bitmeden yapılan değişiklikler
  /// kaybolmasın diye okunanlar eldekilerle birleştirilir.
  Future<void> yukle() async {
    final d = depo;
    if (d == null) return;
    _okumaYok = false;
    final okunan = await d.oku();
    final birlestirilecek = _degisti;
    _favori.addAll(okunan['favori'] ?? const []);
    _radar.addAll(okunan['radar'] ?? const []);
    _istenmeyen.addAll(okunan['istenmeyen'] ?? const []);
    _ugranan.addAll(okunan['ugranan'] ?? const []);
    for (final satir in okunan['ugrama-zamani'] ?? const <String>[]) {
      final i = satir.indexOf('|');
      if (i <= 0) continue;
      final id = satir.substring(0, i);
      final z = DateTime.tryParse(satir.substring(i + 1));
      if (z != null && _ugranan.contains(id)) {
        _ugramaZamani.putIfAbsent(id, () => z);
      }
    }
    _kesfedilen.addAll(okunan['kesfedilen'] ?? const []);
    for (final satir in okunan['yerinde-dinlenen'] ?? const <String>[]) {
      final i = satir.indexOf('|');
      if (i <= 0) continue;
      final z = DateTime.tryParse(satir.substring(i + 1));
      if (z != null) {
        _yerindeDinlenen.putIfAbsent(satir.substring(0, i), () => z);
      }
    }
    for (final ad in okunan['hassasiyet'] ?? const <String>[]) {
      final a = Alerjen.adla(ad);
      if (a != null) _hassasiyet.add(a);
    }
    for (final ad in okunan['beslenme'] ?? const <String>[]) {
      _beslenme ??= Beslenme.adla(ad);
    }
    if ((okunan['alkolsuz'] ?? const <String>[]).contains('evet')) {
      _alkolsuz = true;
    }
    if ((okunan['yokussuz'] ?? const <String>[]).contains('evet')) {
      _yokussuz = true;
    }
    if ((okunan['basamaksiz'] ?? const <String>[]).contains('evet')) {
      _basamaksiz = true;
    }
    _radar.removeAll(_istenmeyen);
    for (final id in okunan['rota'] ?? const <String>[]) {
      if (!_rota.contains(id) && !_istenmeyen.contains(id)) _rota.add(id);
    }
    for (final satir in okunan['kayitli-rotalar'] ?? const <String>[]) {
      final k = KayitliRota.yazidan(satir);
      if (k != null && !_kayitli.any((x) => x.ad == k.ad)) _kayitli.add(k);
    }
    // Okunan zaten diskte; yalnız okumadan önce değişiklik olduysa yazılır.
    _yuklendi = true;
    if (birlestirilecek) _kaydet();
    super.notifyListeners();
  }

  bool _degisti = false;

  /// Okuma bitmeden yazılırsa diskteki listeler yarım hâliyle ezilir;
  /// okumadan önceki değişiklikler okuma bitince birleştirilip yazılır.
  bool _yuklendi = false;

  void _kaydet() {
    final d = depo;
    if (d == null) return;
    List<String> sirali(Set<String> s) => s.toList()..sort();
    d.yaz('favori', sirali(_favori));
    d.yaz('radar', sirali(_radar));
    d.yaz('istenmeyen', sirali(_istenmeyen));
    d.yaz('ugranan', sirali(_ugranan));
    d.yaz(
      'ugrama-zamani',
      [
        for (final e in _ugramaZamani.entries)
          '${e.key}|${e.value.toIso8601String()}',
      ]..sort(),
    );
    d.yaz('kesfedilen', sirali(_kesfedilen));
    d.yaz(
      'yerinde-dinlenen',
      [
        for (final e in _yerindeDinlenen.entries)
          '${e.key}|${e.value.toIso8601String()}',
      ]..sort(),
    );
    d.yaz('rota', List.of(_rota));
    d.yaz('kayitli-rotalar', [for (final k in _kayitli) k.yaziya()]);
    d.yaz('hassasiyet', [for (final a in _hassasiyet) a.name]..sort());
    d.yaz('beslenme', [?_beslenme?.name]);
    d.yaz('alkolsuz', [if (_alkolsuz) 'evet']);
    d.yaz('yokussuz', [if (_yokussuz) 'evet']);
    d.yaz('basamaksiz', [if (_basamaksiz) 'evet']);
  }

  @override
  void notifyListeners() {
    _degisti = true;
    if (_yuklendi || _okumaYok) _kaydet();
    super.notifyListeners();
  }

  /// yukle hiç çağrılmayan (depolu ama okunmayan) kullanımda eski davranış.
  bool _okumaYok = true;

  void favoriDegistir(String id) {
    if (!_favori.remove(id)) _favori.add(id);
    sevgiDeposu?.degistir(id, _favori.contains(id));
    notifyListeners();
  }

  void radarDegistir(String id) {
    if (!_radar.remove(id)) _radar.add(id);
    notifyListeners();
  }

  /// "Gitmek istemiyorum": nokta haritadan ve sesli tetikten çıkar.
  /// Radarda olan bir yer kaldırılınca radardan da çıkar.
  void istenmeyeneEkle(String id) {
    _istenmeyen.add(id);
    _radar.remove(id);
    _rota.remove(id);
    notifyListeners();
  }

  void geriGetir(String id) {
    if (_istenmeyen.remove(id)) notifyListeners();
  }
}
