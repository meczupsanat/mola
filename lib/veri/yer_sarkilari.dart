import '../dil.dart';
import '../model/mekan.dart';
import 'semtler.dart';

/// Bir yer ya da semt için söylenmiş, yazılmış şarkı. Ses çalınmaz; yalnız
/// adı, kimin olduğu ve kaynağı not olarak gösterilir, dinlemek isteyen
/// kendisi arar.
class YerSarkisi {
  const YerSarkisi({
    required this.ad,
    required this.kim,
    required this.not,
    required this.notEn,
    required this.kaynakAd,
    required this.kaynakAdres,
  });

  final String ad;
  final String kim;
  final String not;
  final String notEn;
  final String kaynakAd;
  final String kaynakAdres;

  String get aciklama => dil(not, notEn);
}

/// Yerin kimliğine göre şarkılar.
const Map<String, List<YerSarkisi>> yerSarkilari = {};

/// İlçeye göre şarkılar: o ilçedeki her yerde görünür.
const Map<String, List<YerSarkisi>> ilceSarkilari = {
  'Üsküdar': [
    YerSarkisi(
      ad: 'Üsküdar\'a Gider İken (Kâtibim)',
      kim: 'Anonim İstanbul türküsü',
      not:
          'Osmanlı döneminden kalma bir şehir ezgisi. Safiye Ayla (1949) ve '
          'Zeki Müren kayıtlarıyla tanındı; aynı ezgi Balkanlar\'da da '
          'söylenir.',
      notEn:
          'An Ottoman-era city tune, known from recordings by Safiye Ayla '
          '(1949) and Zeki Müren; the same melody is also sung in the Balkans.',
      kaynakAd: 'Vikipedi: Kâtibim',
      kaynakAdres: 'https://en.wikipedia.org/wiki/K%C3%A2tibim',
    ),
  ],
};

/// Yerin kendisi ve bulunduğu ilçe için şarkılar.
List<YerSarkisi> sarkilar(Mekan m) => [
  ...?yerSarkilari[m.id],
  ...?ilceSarkilari[yerSemtleri[m.id]?.$2],
];
