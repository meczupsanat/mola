import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mola/servis/mesafe.dart';
import 'package:mola/servis/vapur_hatlari.dart';

void main() {
  const yerler = {
    'Ayasofya': LatLng(41.00858, 28.98017),
    'Galata Kulesi': LatLng(41.0256, 28.9742),
    'Dolmabahçe': LatLng(41.0392, 29.0000),
    'Rumeli Hisarı': LatLng(41.0847, 29.0560),
    'Emirgan Korusu': LatLng(41.1086, 29.0540),
    'Beykoz': LatLng(41.1340, 29.0920),
    'Çamlıca': LatLng(41.01624, 29.06394),
    'Moda Sahnesi': LatLng(40.9840, 29.0265),
    'Anadolu Hisarı': LatLng(41.0820, 29.0670),
    'Aya Yorgi': LatLng(40.8475, 29.1180),
    'Kınalıada': LatLng(40.9090, 29.0500),
  };
  String hat(String a, String b) =>
      enUygunHatlar(yerler[a]!, yerler[b]!, hiz: 75).first.ad;

  test('karşıya en uygun vapur seçilir', () {
    expect(hat('Ayasofya', 'Çamlıca'), 'Eminönü - Üsküdar');
    expect(hat('Ayasofya', 'Moda Sahnesi'), 'Eminönü - Kadıköy');
    expect(hat('Galata Kulesi', 'Moda Sahnesi'), 'Karaköy - Kadıköy');
    expect(hat('Galata Kulesi', 'Çamlıca'), 'Karaköy - Üsküdar');
    expect(hat('Dolmabahçe', 'Çamlıca'), 'Beşiktaş - Üsküdar');
    expect(hat('Çamlıca', 'Dolmabahçe'), 'Üsküdar - Beşiktaş');
    expect(hat('Rumeli Hisarı', 'Anadolu Hisarı'), 'Aşiyan - Küçüksu');
    expect(hat('Emirgan Korusu', 'Beykoz'), 'İstinye - Çubuklu');
    expect(hat('Ayasofya', 'Aya Yorgi'), 'Kabataş - Büyükada');
    expect(hat('Aya Yorgi', 'Moda Sahnesi'), 'Büyükada - Kadıköy');
    expect(hat('Kınalıada', 'Aya Yorgi'), 'Kınalıada - Büyükada');
    expect(hat('Aya Yorgi', 'Kınalıada'), 'Büyükada - Kınalıada');
  });

  test('aynı karada vapur yok', () {
    expect(
      enUygunHatlar(yerler['Ayasofya']!, yerler['Galata Kulesi']!, hiz: 75),
      isEmpty,
    );
    expect(
      enUygunHatlar(yerler['Çamlıca']!, yerler['Moda Sahnesi']!, hiz: 75),
      isEmpty,
    );
  });

  test('her hat iki karayı bağlar; iskeleleri doğru yakada, çizgisi kopuk '
      'değil, hızı gerçekçi', () {
    var say = 0;
    for (final a in Kara.values) {
      for (final b in Kara.values) {
        for (final h in hatlar(a, b)) {
          say++;
          expect(karasi(h.cizgi.first), a, reason: '${h.ad} binişi');
          expect(karasi(h.cizgi.last), b, reason: '${h.ad} inişi');
          final kmSaat = h.metre / 1000 / (h.dakika / 60);
          expect(kmSaat, inInclusiveRange(4, 27), reason: h.ad);
          // Dolanan hat yok: kuş uçuşunun en çok iki buçuk katı.
          expect(
            h.metre,
            lessThan(2.5 * metreArasi(h.cizgi.first, h.cizgi.last)),
            reason: h.ad,
          );
        }
      }
    }
    expect(say, 2 * (11 + 4 + 8 + 6));
  });
}
