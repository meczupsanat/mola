import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../dil.dart';
import '../durum/listelerim.dart';
import '../model/alerjen.dart';
import '../tema.dart';
import 'bilesenler.dart';
import 'panel.dart';

/// Esnafa, görevliye ya da yoldan geçen birine gösterilen hazır cümle.
///
/// Karşıdaki kişi Türkçe okuyacağı için cümle her zaman Türkçe büyük yazılır;
/// uygulama başka dildeyse kullanıcının dilindeki hâli altında küçük durur.
class GosterCumlesi {
  const GosterCumlesi(this.tr, this.en, this.ar, {this.trArapIcin});
  final String tr;
  final String en;
  final String ar;

  /// Arapça kullanan biri gösterirken karşıdakine giden Türkçe başka
  /// olabilir (ör. yalnız İngilizce değil Arapça da sorulur).
  final String? trArapIcin;

  /// Ekranda büyük yazıyla karşıdakine gösterilen Türkçe.
  String get gosterilen => dilAyari.value == Dil.ar ? (trArapIcin ?? tr) : tr;

  /// Kullanıcının kendi dilindeki hâli; Türkçe açıksa boş.
  String? get kendiDili => switch (dilAyari.value) {
    Dil.tr => null,
    Dil.en => en,
    Dil.ar => ar,
  };

  String get liste => switch (dilAyari.value) {
    Dil.tr => tr,
    Dil.en => en,
    Dil.ar => ar,
  };
}

class GosterBolumu {
  const GosterBolumu(this.baslik, this.cumleler);
  final String baslik;
  final List<GosterCumlesi> cumleler;
}

String _alerjenTr(Alerjen a) => switch (a) {
  Alerjen.gluten => 'gluten',
  Alerjen.sut => 'süt',
  Alerjen.yumurta => 'yumurta',
  Alerjen.kuruyemis => 'kuruyemiş (fıstık, ceviz, fındık, badem)',
  Alerjen.yerFistigi => 'yer fıstığı',
  Alerjen.susam => 'susam ya da tahin',
  Alerjen.soya => 'soya',
  Alerjen.balik => 'balık',
  Alerjen.kabuklular => 'karides, yengeç gibi kabuklu deniz ürünü',
  Alerjen.yumusakcalar => 'midye, kalamar gibi yumuşakça',
  Alerjen.kereviz => 'kereviz',
  Alerjen.hardal => 'hardal',
  Alerjen.sulfit => 'sülfit',
  Alerjen.acibakla => 'acı bakla',
  Alerjen.et => 'et',
};

String _alerjenEn(Alerjen a) => switch (a) {
  Alerjen.gluten => 'gluten',
  Alerjen.sut => 'milk',
  Alerjen.yumurta => 'egg',
  Alerjen.kuruyemis => 'tree nuts (pistachio, walnut, hazelnut, almond)',
  Alerjen.yerFistigi => 'peanut',
  Alerjen.susam => 'sesame or tahini',
  Alerjen.soya => 'soy',
  Alerjen.balik => 'fish',
  Alerjen.kabuklular => 'shellfish such as shrimp or crab',
  Alerjen.yumusakcalar => 'molluscs such as mussels or squid',
  Alerjen.kereviz => 'celery',
  Alerjen.hardal => 'mustard',
  Alerjen.sulfit => 'sulphites',
  Alerjen.acibakla => 'lupin',
  Alerjen.et => 'meat',
};

String _alerjenAr(Alerjen a) => switch (a) {
  Alerjen.gluten => 'الغلوتين',
  Alerjen.sut => 'الحليب',
  Alerjen.yumurta => 'البيض',
  Alerjen.kuruyemis => 'المكسرات (الفستق، الجوز، البندق، اللوز)',
  Alerjen.yerFistigi => 'الفول السوداني',
  Alerjen.susam => 'السمسم أو الطحينة',
  Alerjen.soya => 'الصويا',
  Alerjen.balik => 'السمك',
  Alerjen.kabuklular => 'القشريات مثل الروبيان أو السلطعون',
  Alerjen.yumusakcalar => 'الرخويات مثل بلح البحر أو الحبار',
  Alerjen.kereviz => 'الكرفس',
  Alerjen.hardal => 'الخردل',
  Alerjen.sulfit => 'الكبريتيت',
  Alerjen.acibakla => 'الترمس',
  Alerjen.et => 'اللحم',
};

/// Seçili alerjenlerden tek bir alerji cümlesi.
GosterCumlesi? alerjiCumlesi(Iterable<Alerjen> secili) {
  final l = secili.where((a) => a.secilebilir).toList();
  if (l.isEmpty) return null;
  String birlestir(List<String> p, String ve) => p.length == 1
      ? p.single
      : '${p.sublist(0, p.length - 1).join(', ')} $ve ${p.last}';
  return GosterCumlesi(
    '${birlestir([for (final a in l) _alerjenTr(a)], 've')} alerjim var. '
        'Bunların içinde olmayan bir şey önerebilir misiniz?',
    'I am allergic to ${birlestir([for (final a in l) _alerjenEn(a)], 'and')}. '
        'Could you suggest something without them?',
    'لديّ حساسية من ${birlestir([for (final a in l) _alerjenAr(a)], 'و')}. '
        'هل يمكنكم اقتراح شيء لا يحتوي عليها؟',
  );
}

GosterCumlesi? beslenmeCumlesi(Beslenme? b) => switch (b) {
  null => null,
  Beslenme.vejetaryen => const GosterCumlesi(
    'Et, tavuk ve balık yemiyorum. Etsiz bir yemeğiniz var mı?',
    'I don\'t eat meat, chicken or fish. Do you have a meat-free dish?',
    'لا آكل اللحم أو الدجاج أو السمك. هل لديكم طبق بدون لحم؟',
  ),
  Beslenme.vegan => const GosterCumlesi(
    'Hayvansal hiçbir şey yemiyorum: et, süt, yumurta, bal da yok. '
        'Bana uygun bir şey var mı?',
    'I eat nothing from animals: no meat, dairy, eggs or honey. '
        'Is there something for me?',
    'لا آكل أي شيء من أصل حيواني: لا لحم ولا حليب ولا بيض ولا عسل. '
        'هل يوجد شيء يناسبني؟',
  ),
};

const List<GosterBolumu> _sabitBolumler = [
  GosterBolumu('Yemek', [
    GosterCumlesi('Bunun içinde ne var?', 'What is in this?', 'ما مكونات هذا؟'),
    GosterCumlesi(
      'Alkolsüz bir içecek alabilir miyim?',
      'Can I have a non-alcoholic drink?',
      'هل يمكنني الحصول على مشروب غير كحولي؟',
    ),
    GosterCumlesi(
      'Hesabı alabilir miyim?',
      'Could I have the bill, please?',
      'هل يمكنني الحصول على الفاتورة؟',
    ),
  ]),
  GosterBolumu('Erişim', [
    GosterCumlesi(
      'Tekerlekli sandalyeyle girebileceğim bir kapı var mı?',
      'Is there an entrance I can use with a wheelchair?',
      'هل يوجد مدخل يمكنني استخدامه بالكرسي المتحرك؟',
    ),
    GosterCumlesi('Asansör var mı?', 'Is there a lift?', 'هل يوجد مصعد؟'),
    GosterCumlesi(
      'Tuvalet nerede?',
      'Where is the toilet?',
      'أين دورة المياه؟',
    ),
    GosterCumlesi(
      'Biraz oturabileceğim bir yer var mı?',
      'Is there somewhere I can sit for a moment?',
      'هل يوجد مكان أجلس فيه قليلًا؟',
    ),
  ]),
  GosterBolumu('İletişim', [
    GosterCumlesi(
      'Konuşamıyorum. Yazarak anlaşabilir miyiz?',
      'I can\'t speak. Can we communicate in writing?',
      'لا أستطيع الكلام. هل يمكننا التفاهم بالكتابة؟',
    ),
    GosterCumlesi(
      'Duyamıyorum. Lütfen yazın ya da yüzüme bakarak yavaş konuşun.',
      'I can\'t hear. Please write, or speak slowly while facing me.',
      'لا أستطيع السمع. من فضلك اكتب أو تحدث ببطء وأنت تنظر إليّ.',
    ),
    GosterCumlesi(
      'Türkçe bilmiyorum. İngilizce konuşabilir misiniz?',
      'I don\'t speak Turkish. Do you speak English?',
      'لا أتكلم التركية. هل تتكلم العربية أو الإنجليزية؟',
      trArapIcin:
          'Türkçe bilmiyorum. Arapça ya da İngilizce konuşabilir misiniz?',
    ),
    GosterCumlesi(
      'Lütfen biraz yavaş ve basit anlatır mısınız?',
      'Could you explain it slowly and simply, please?',
      'هل يمكنك أن تشرح ببطء وببساطة من فضلك؟',
    ),
  ]),
  GosterBolumu('Yol', [
    GosterCumlesi(
      'Buraya nasıl gidebilirim?',
      'How can I get here?',
      'كيف يمكنني الوصول إلى هنا؟',
    ),
    GosterCumlesi(
      'En yakın durak nerede?',
      'Where is the nearest stop?',
      'أين أقرب موقف؟',
    ),
    GosterCumlesi(
      'Basamaksız bir yol var mı?',
      'Is there a way without steps?',
      'هل يوجد طريق بدون درجات؟',
    ),
  ]),
  GosterBolumu('Yardım', [
    GosterCumlesi(
      'Yardıma ihtiyacım var. Lütfen 112\'yi arar mısınız?',
      'I need help. Could you please call 112?',
      'أحتاج إلى مساعدة. هل يمكنك الاتصال بالرقم 112؟',
    ),
    GosterCumlesi(
      'Kayboldum. Bulunduğum yeri gösterebilir misiniz?',
      'I am lost. Could you show me where I am?',
      'لقد ضللت الطريق. هل يمكنك أن تريني أين أنا؟',
    ),
  ]),
];

String _bolumAdi(String tr) => switch (tr) {
  'Yemek' => ceviri.yemek,
  'Erişim' => ceviri.erisim,
  'İletişim' => ceviri.iletisim,
  'Yol' => ceviri.yol,
  'Yardım' => ceviri.yardim,
  _ => ceviri.seninIcin,
};

/// Hassasiyetlerim'deki seçimler en üstte, sonra sabit bölümler.
List<GosterBolumu> gosterBolumleri(Listelerim l) {
  final ozel = [
    ?alerjiCumlesi(l.seciliAlerjenler),
    ?beslenmeCumlesi(l.beslenme),
  ];
  return [
    if (ozel.isNotEmpty) GosterBolumu('Senin için', ozel),
    ..._sabitBolumler,
  ];
}

const _kendiAnahtar = 'goster_kendi';

Future<void> gosterKartlariniAc(BuildContext context, Listelerim l) {
  // Menüden açılır: geri tuşu menüye döner, dönüş işareti burada alınır.
  return molaSayfasiAc(
    context,
    MaterialPageRoute<void>(builder: (_) => _GosterListesi(listelerim: l)),
  );
}

class _GosterListesi extends StatefulWidget {
  const _GosterListesi({required this.listelerim});
  final Listelerim listelerim;

  @override
  State<_GosterListesi> createState() => _GosterListesiState();
}

class _GosterListesiState extends State<_GosterListesi> {
  final _yazi = TextEditingController();
  List<String> _kendi = const [];

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      setState(() => _kendi = p.getStringList(_kendiAnahtar) ?? const []);
    });
  }

  @override
  void dispose() {
    _yazi.dispose();
    super.dispose();
  }

  /// Yazılan bir cümle listeden çıkarılır.
  Future<void> _sil(String metin) async {
    final yeni = [..._kendi.where((k) => k != metin)];
    setState(() => _kendi = yeni);
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_kendiAnahtar, yeni);
  }

  Future<void> _kaydet(String metin) async {
    final yeni = [metin, ..._kendi.where((k) => k != metin)].take(10).toList();
    setState(() => _kendi = yeni);
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_kendiAnahtar, yeni);
  }

  void _goster(String buyuk, String? kucuk) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => _BuyukKart(buyuk: buyuk, kucuk: kucuk),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    final bolumler = gosterBolumleri(widget.listelerim);
    return DesenliSayfa(
      appBar: AppBar(title: Text(ceviri.gosterKarti)),
      body: ListView(
        key: const ValueKey('goster-listesi'),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(
            ceviri.birCumleyeDokunEkraniKarsindakineGoster,
            style: TextStyle(color: MolaRenk.metinIkincil),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('goster-yaz'),
            controller: _yazi,
            minLines: 1,
            maxLines: 4,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              labelText: ceviri.kendiCumleniYaz,
              suffixIcon: IconButton(
                tooltip: ceviri.goster,
                icon: const Icon(Icons.open_in_full),
                onPressed: () {
                  final m = _yazi.text.trim();
                  if (m.isEmpty) return;
                  _kaydet(m);
                  _goster(m, null);
                },
              ),
            ),
            onSubmitted: (m) {
              m = m.trim();
              if (m.isEmpty) return;
              _kaydet(m);
              _goster(m, null);
            },
          ),
          if (_kendi.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(ceviri.yazdiklarin, style: yazi.titleMedium),
            for (final k in _kendi)
              _Satir(
                metin: k,
                onTap: () => _goster(k, null),
                sil: () => _sil(k),
              ),
          ],
          for (final b in bolumler) ...[
            const SizedBox(height: 16),
            Text(_bolumAdi(b.baslik), style: yazi.titleMedium),
            for (final c in b.cumleler)
              _Satir(
                anahtar: ValueKey('goster-${c.tr.hashCode}'),
                metin: c.liste,
                onTap: () => _goster(c.gosterilen, c.kendiDili),
              ),
          ],
        ],
      ),
    );
  }
}

class _Satir extends StatelessWidget {
  const _Satir({
    required this.metin,
    required this.onTap,
    this.anahtar,
    this.sil,
  });
  final String metin;
  final VoidCallback onTap;
  final Key? anahtar;

  /// Kullanıcının yazdığı cümlede silme düğmesi.
  final VoidCallback? sil;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: MolaRenk.yuzey,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          key: anahtar,
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 12),
            child: Row(
              children: [
                Expanded(child: Text(metin)),
                if (sil != null)
                  IconButton(
                    tooltip: ceviri.sil,
                    onPressed: sil,
                    icon: Icon(Icons.close, size: 18, color: MolaRenk.metin),
                  ),
                Icon(Icons.open_in_full, size: 18, color: MolaRenk.altin),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Ekranın tamamında, karşıdakinin uzaktan okuyabileceği büyüklükte yazı.
class _BuyukKart extends StatelessWidget {
  const _BuyukKart({required this.buyuk, this.kucuk});
  final String buyuk;
  final String? kucuk;

  @override
  Widget build(BuildContext context) {
    // Kart zeminine göre telefonun üst çubuğu koyu ya da açık yazılır;
    // açık zeminde beyaz simgeler kaybolurdu.
    final acik = MolaRenk.metin.computeLuminance() > 0.5;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: acik ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: _kart(context),
    );
  }

  Widget _kart(BuildContext context) {
    return Scaffold(
      key: const ValueKey('goster-karti'),
      backgroundColor: MolaRenk.metin,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 64, 24, 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      buyuk,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        color: MolaRenk.zemin,
                        fontSize: 38,
                        height: 1.25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (kucuk != null) ...[
                      const SizedBox(height: 24),
                      Text(
                        kucuk!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: MolaRenk.zemin.withValues(alpha: 0.7),
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filled(
                tooltip: ceviri.kapat,
                style: IconButton.styleFrom(backgroundColor: MolaRenk.zemin),
                icon: Icon(Icons.close, color: MolaRenk.metin),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
