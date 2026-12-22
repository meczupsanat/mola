import 'package:flutter_test/flutter_test.dart';
import 'package:mola/dil.dart';
import 'package:mola/veri/arapca.dart';
import 'package:mola/veri/pilot_mekanlar.dart';
import 'package:mola/veri/pilot_mekanlar_en.dart';

void main() {
  tearDown(() => dilAyari.value = Dil.tr);

  test('Arapçada sabit metin tablodan gelir', () {
    dilAyari.value = Dil.ar;
    expect(dil('Kaydet', 'Save'), 'حفظ');
    expect(arapcaMi, isTrue);
    expect(ingilizceMi, isTrue, reason: 'yer hikâyeleri İngilizce gösterilir');
  });

  test('Arapçada değişkenli metin şablona yerleşir', () {
    dilAyari.value = Dil.ar;
    expect(dil('${12} puan', '12 points'), '12 نقطة');
    expect(
      dil('Son giriş 16:30, ${20} dk kaldı', 'Last entry 16:30'),
      'آخر دخول 16:30، بقي 20 دقيقة',
    );
  });

  test('bu haftanın yeni cümleleri Arapça', () {
    dilAyari.value = Dil.ar;
    expect(dil('Yere bak', 'Open'), 'انظر إلى المكان');
    expect(
      dil(
        'Giriş 5 dk ötede Kale var, yakınında 2 yer daha. Yanında Park da var.',
        'x',
      ),
      startsWith('Giriş على بعد 5 دقيقة يوجد Kale'),
    );
    expect(
      dil(
        'Ö Yanında Park var; önce parkta yürüyüp sonra burada dinlenebilirsin.',
        'x',
      ),
      'Ö بجانبه Park؛ تمشَّ في الحديقة أولًا ثم استرح هنا.',
    );
  });

  test('Çevirisi olmayan metin İngilizce kalır', () {
    dilAyari.value = Dil.ar;
    expect(dil('Böyle bir metin yok', 'No such text'), 'No such text');
  });

  test('Türkçe ve İngilizce değişmez', () {
    expect(dil('Kaydet', 'Save'), 'Kaydet');
    dilAyari.value = Dil.en;
    expect(dil('Kaydet', 'Save'), 'Save');
    expect(arapcaMi, isFalse);
  });

  test('şablonlarda Türkçe ve Arapça yer tutucular aynı', () {
    final yer = RegExp(r'\{\d\}');
    for (final e in arapcaSablonlar.entries) {
      final tr = yer.allMatches(e.key).map((m) => m[0]).toSet();
      final ar = yer.allMatches(e.value).map((m) => m[0]).toSet();
      expect(ar, tr, reason: e.key);
    }
  });

  test('Arapçada her yerin özeti Arapça', () {
    dilAyari.value = Dil.ar;
    final eksik = [
      for (final m in pilotMekanlar)
        if (mekanCevirileri[m.id] != null &&
            !arapcaOzetler.containsKey(mekanCevirileri[m.id]!.ozet))
          m.id,
    ];
    expect(eksik, isEmpty);
    final cami = pilotMekanlar.firstWhere(
      (m) => mekanCevirileri[m.id]?.ozet == 'Mosque.',
    );
    expect(cami.ozetYazisi, 'مسجد.');
    expect(cami.hikayeYazisi, 'مسجد.$osmHikayeEkiAr');
  });
}
