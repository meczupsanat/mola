import 'package:flutter_test/flutter_test.dart';
import 'package:mola/durum/listelerim.dart';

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
}
