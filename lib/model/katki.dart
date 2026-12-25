import '../dil.dart';

/// Kullanıcının bir katkısı ve durumu ("Katkılarım").
class Katki {
  const Katki({
    required this.tur,
    required this.baslik,
    required this.durum,
    required this.zaman,
  });

  factory Katki.jsondan(Map<String, dynamic> j) => Katki(
    tur: '${j['tur']}',
    baslik: '${j['baslik'] ?? ''}',
    durum: '${j['durum'] ?? ''}',
    zaman: DateTime.tryParse('${j['zaman']}') ?? DateTime.now(),
  );

  /// foto, ses, yer, sarki, rota
  final String tur;
  final String baslik;
  final String durum;
  final DateTime zaman;

  /// Durumun herkesin anlayacağı adı (Türkçe, İngilizce).
  (String, String) get durumAdi => switch (durum) {
    'bekliyor' => ('İnceleniyor', 'Under review'),
    'onay' => ('İnceleniyor', 'Under review'),
    'dogrulama' => ('Doğrulama bekliyor', 'Awaiting confirmations'),
    'onaylandi' => ('Yayında', 'Published'),
    'oylamada' => ('Oylamada', 'Open for voting'),
    'yayinda' => ('Yayında', 'Published'),
    'reddedildi' => ('Kabul edilmedi', 'Not accepted'),
    'gizli' => ('Şikâyetle gizlendi', 'Hidden after reports'),
    _ => (durum, durum),
  };

  /// Türün adı (Türkçe, İngilizce).
  (String, String) get turAdi => switch (tur) {
    'foto' => ('Fotoğraf', 'Photo'),
    'ses' => ('Ses kaydı', 'Recording'),
    'yer' => ('Yerel anlatım yeri', 'Local-account place'),
    'sarki' => ('Şarkı', 'Song'),
    'rota' => ('Rota', 'Route'),
    _ => (tur, tur),
  };
}

/// Şehir bilgeleri (25 Aralık 2026): onaylı katkıyla unvan. Rozet yok.
enum Unvan {
  gezgin(0, 'Gezgin', 'Traveller'),
  kasif(5, 'Kâşif', 'Explorer'),
  bilge(20, 'Şehir bilgesi', 'City sage');

  const Unvan(this.esik, this._ad, this._adEn);

  /// Bu unvan için gereken onaylı katkı sayısı.
  final int esik;
  final String _ad;
  final String _adEn;
  String get ad => dil(_ad, _adEn);

  static Unvan icin(int onayli) => onayli >= bilge.esik
      ? bilge
      : onayli >= kasif.esik
      ? kasif
      : gezgin;

  /// Bir sonraki unvan; en üstteyse null.
  Unvan? get sonraki => switch (this) {
    gezgin => kasif,
    kasif => bilge,
    bilge => null,
  };
}
