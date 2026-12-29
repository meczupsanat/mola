import 'package:material_ui/material_ui.dart';

/// Bir hikâyeyi dinletirken oynatıcının hâli.
enum SesDurumu { hazir, caliyor, duraklatildi, bitti, hata }

/// Cümle sonu; kısaltmalardan ve sıra sayılarından bölünmez.
final _parcaSonu = RegExp(
  r'(?<=[.!?…؟])'
  r'(?<!\b(?:Prof|Dr|Doç|Yrd|Av|Op|St|Hz|Mr|Mrs|Ms|vb|vs|bkz|yy|No|Sn|Alb|Gen|Org)\.)'
  r'(?<!(?:^|[^0-9])[0-9]{1,2}\.)'
  r'\s+',
);

/// Hikâye metnini cümlelere böler; eşzamanlı metin bu parçalarla yürür.
List<String> metniParcala(String metin) => metin
    .trim()
    .split(_parcaSonu)
    .where((p) => p.trim().isNotEmpty)
    .toList();

/// Sesli Kapsül ekranının konuştuğu oynatıcı.
///
/// İki gerçek hâli var: buluttaki ses kaydını akışla çalan [AkisSesKontrol]
/// ve kaydı henüz olmayan yerde metni cihazın sesiyle okuyan
/// [CihazSesiKontrol]. Testler kendi sahte hâlini yazar.
abstract class SesKontrol extends ChangeNotifier {
  SesKontrol(String metin) : parcalar = metniParcala(metin);

  final List<String> parcalar;

  /// Anlatımdan önce bir kez çalan ses imzası; yoksa doğrudan başlar.
  Future<void> Function()? acilis;

  /// Süren açılış sesini keser; kullanıcı açılış sırasında durdurabilsin.
  Future<void> Function()? acilisiKes;
  bool _acilisCalindi = false;

  bool _acilisSuruyor = false;
  bool _acilisKesildi = false;

  /// İlk oynatmada açılış sesini çalar, sonrakilerde hiçbir şey yapmaz.
  /// Açılış sürerken gelen ikinci dokunuşta ya da ekran kapandıysa false
  /// döner; o zaman çağıran anlatımı başlatmaz.
  @protected
  Future<bool> acilisiCal() async {
    if (_acilisSuruyor) return false;
    final a = acilis;
    if (!_acilisCalindi && a != null) {
      _acilisCalindi = true;
      _acilisSuruyor = true;
      try {
        // Açılış çalarken durdur düğmesi görünsün; ekran kurulurken
        // çağrılabildiği için bir sonraki adımda.
        await Future<void>.value();
        if (!_acilisKesildi) guncelle(durum: SesDurumu.caliyor);
        await a();
      } finally {
        _acilisSuruyor = false;
      }
      if (_acilisKesildi) {
        _acilisKesildi = false;
        return false;
      }
    }
    return !_kapandi;
  }

  /// Açılış sesi çalıyorsa keser ve true döner; anlatım başlamaz, bir
  /// sonraki dokunuşta açılışsız başlar.
  Future<bool> _acilistaysaKes() async {
    if (!_acilisSuruyor) return false;
    _acilisKesildi = true;
    guncelle(durum: SesDurumu.duraklatildi);
    await acilisiKes?.call();
    return true;
  }

  SesDurumu _durum = SesDurumu.hazir;
  int _okunanParca = 0;
  Duration _konum = Duration.zero;
  Duration? _sure;
  bool _kapandi = false;

  SesDurumu get durum => _durum;

  /// Şu an okunan cümlenin sırası.
  int get okunanParca => _okunanParca;
  Duration get konum => _konum;
  Duration? get sure => _sure;

  /// Ses kaydında 10 sn ileri ve geri gidilebilir; cihaz sesinde gidilemez.
  bool get ileriGeriVar;

  /// Ekranda gösterilecek kısa açıklama.
  String get kaynakYazisi;

  Future<void> oynat();
  Future<void> duraklat();
  Future<void> atla(Duration fark) async {}

  /// Metinde dokunulan cümleden okumaya başlar.
  Future<void> cumledenBasla(int sira) async {
    if (parcalar.isEmpty) return;
    if (_durum == SesDurumu.caliyor) await duraklat();
    guncelle(
      okunanParca: sira,
      durum: _durum == SesDurumu.bitti ? SesDurumu.duraklatildi : null,
    );
    await oynat();
  }

  /// Hata olduysa sesi baştan kurup bir kez daha dener.
  Future<void> yenidenDene() async {
    guncelle(durum: SesDurumu.hazir);
    await oynat();
  }

  Future<void> degistir() async {
    if (await _acilistaysaKes()) return;
    await (_durum == SesDurumu.caliyor ? duraklat() : oynat());
  }

  @protected
  void guncelle({
    SesDurumu? durum,
    int? okunanParca,
    Duration? konum,
    Duration? sure,
  }) {
    if (_kapandi) return;
    if (durum != null) _durum = durum;
    if (okunanParca != null && parcalar.isNotEmpty) {
      _okunanParca = okunanParca.clamp(0, parcalar.length - 1);
    }
    if (konum != null) _konum = konum;
    if (sure != null) _sure = sure;
    notifyListeners();
  }

  /// Kaydın neresinde olunduğuna göre okunan cümleyi tahmin eder.
  @protected
  int oranlaParca(Duration konum, Duration? sure) {
    if (sure == null || sure.inMilliseconds == 0 || parcalar.isEmpty) {
      return 0;
    }
    final oran = konum.inMilliseconds / sure.inMilliseconds;
    return (oran * parcalar.length).floor();
  }

  @override
  void dispose() {
    _kapandi = true;
    if (_acilisSuruyor) {
      _acilisKesildi = true;
      acilisiKes?.call();
    }
    super.dispose();
  }
}
