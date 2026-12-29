import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/model/mekan.dart';
import 'package:mola/veri/pilot_mekanlar.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('merak uyandıran cümle tercih edilir', () {
    const metin =
        "Balat'ta küçük, tek minareli bir cami var: Hızır Çavuş Camii. "
        'Avlusu dar bir sokağa açılıyor ve kapısı çoğu zaman kapalı.\n\n'
        'Anlatılana göre ilk imamı kapının önündeki çınarı kendi eliyle dikti.';
    expect(hikayeKancasi(metin), startsWith('Anlatılana göre'));
  });

  test('kısaltma ve sıra sayısından cümle bölünmez', () {
    const metin =
        'Yapı, IV. Murad döneminde Prof. Dr. Semavi Eyice tarafından anlatılan '
        'bir avluyla birlikte büyütüldü ve bugün de ayakta duruyor.';
    expect(hikayeKancasi(metin), metin);
  });

  test('kanca yoksa uygun uzunluktaki ilk cümle seçilir', () {
    const metin =
        "Kısa. Kadıköy'de, Kurbağalıdere'nin yakınında bir kültür merkezi var. "
        'Salonlarında konser ve sergi yapılıyor.';
    expect(hikayeKancasi(metin), contains('Kurbağalıdere'));
  });

  test('kısa özetli yerde Türkçe davet hikâyeden bir cümleyle açılır', () {
    dilAyari.value = Dil.tr;
    final kisaOzetli = pilotMekanlar
        .where((m) => m.ozet.trim().length < 26 && m.uzunHikaye != null)
        .toList();
    expect(kisaOzetli, isNotEmpty);
    for (final m in kisaOzetli) {
      final d = m.davetCumlesi;
      expect(d, isNotNull, reason: m.id);
      expect(d!.length, inInclusiveRange(39, 170), reason: m.id);
    }
  });

  test('İngilizcede kısa özetli yer hikâyeden cümle almaz', () {
    dilAyari.value = Dil.en;
    final m = pilotMekanlar.firstWhere(
      (m) =>
          m.ozet.trim().length < 26 &&
          m.uzunHikaye != null &&
          m.ozetYazisi.trim().length < 26,
    );
    expect(m.davetCumlesi, isNull);
  });
}
