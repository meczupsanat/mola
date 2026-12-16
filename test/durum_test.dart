import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/listelerim.dart';
import 'package:mola/servis/liste_deposu.dart';
import 'package:mola/durum/mola_kontrol.dart';

void main() {
  test('favori ve radar ayrı ayrı açılıp kapanır', () {
    final l = Listelerim();
    var bildirim = 0;
    l.addListener(() => bildirim++);
    l.favoriDegistir('a');
    expect(l.favorideMi('a'), isTrue);
    expect(l.radardaMi('a'), isFalse);
    l.radarDegistir('a');
    l.favoriDegistir('a');
    expect(l.favorideMi('a'), isFalse);
    expect(l.radardaMi('a'), isTrue);
    expect(bildirim, 3);
  });

  test('gitmek istemiyorum radardan da çıkarır, geri getirilebilir', () {
    final l = Listelerim()..radarDegistir('a');
    l.istenmeyeneEkle('a');
    expect(l.istenmiyorMu('a'), isTrue);
    expect(l.radardaMi('a'), isFalse);
    expect(l.istenmeyenler, {'a'});
    l.geriGetir('a');
    expect(l.istenmiyorMu('a'), isFalse);
  });

  test('mola kontrolü biter, bitişi bir kez duyurur, sıfırlanır', () {
    var simdi = DateTime(2026);
    final m = MolaKontrol(saat: () => simdi);
    m.baslat(mekanAdi: 'Kale');
    expect(m.mekanAdi, 'Kale');
    expect(m.kalanOrani, 1);
    simdi = simdi.add(const Duration(minutes: 45));
    expect(m.bitti, isTrue);
    expect(m.bitisiAl(), isTrue);
    expect(m.bitisiAl(), isFalse);
    m.sifirla();
    expect(m.kalanYazisi, '45:00');
    expect(m.mekanAdi, isNull);
    m.dispose();
  });

  test('listeler depoya yazılır ve yeniden açılınca geri gelir', () async {
    final depo = BellekListeDeposu();
    Listelerim(depo: depo)
      ..favoriDegistir('kale')
      ..radarDegistir('bedesten')
      ..istenmeyeneEkle('muze');
    await Future<void>.delayed(Duration.zero);

    final yeni = Listelerim(depo: depo);
    await yeni.yukle();
    expect(yeni.favorideMi('kale'), isTrue);
    expect(yeni.radardaMi('bedesten'), isTrue);
    expect(yeni.istenmiyorMu('muze'), isTrue);

    yeni.geriGetir('muze');
    await Future<void>.delayed(Duration.zero);
    final ucuncu = Listelerim(depo: depo);
    await ucuncu.yukle();
    expect(ucuncu.istenmiyorMu('muze'), isFalse);
  });

  test('Rotam sırasıyla saklanır; istenmeyen yer rotadan düşer', () async {
    final depo = BellekListeDeposu();
    Listelerim(depo: depo)
      ..rotaDegistir('kale')
      ..rotaDegistir('bedesten')
      ..rotaDegistir('muze')
      ..rotaSirasi(['muze', 'kale', 'bedesten'])
      ..istenmeyeneEkle('kale');
    await Future<void>.delayed(Duration.zero);
    final yeni = Listelerim(depo: depo);
    await yeni.yukle();
    expect(yeni.rotam, ['muze', 'bedesten']);
  });

  test(
    'uğrama zamanları saklanır; eski tarihsiz uğramalar günlükte sonda',
    () async {
      final depo = BellekListeDeposu();
      await depo.yaz('ugranan', ['eski']);
      final l = Listelerim(depo: depo);
      await l.yukle();
      l
        ..ugrandi('kale', zaman: DateTime(2026, 12, 15, 9))
        ..ugrandi('bedesten', zaman: DateTime(2026, 12, 16, 11));
      await Future<void>.delayed(Duration.zero);
      final yeni = Listelerim(depo: depo);
      await yeni.yukle();
      expect(yeni.gunluk, ['bedesten', 'kale', 'eski']);
      expect(yeni.ugramaZamani('kale'), DateTime(2026, 12, 15, 9));
      expect(yeni.ugramaZamani('eski'), isNull);
      yeni.ugramaDegistir('kale');
      expect(yeni.ugramaZamani('kale'), isNull);
      expect(yeni.gunluk, ['bedesten', 'eski']);
    },
  );
}
