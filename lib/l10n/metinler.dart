import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'metinler_ar.dart';
import 'metinler_en.dart';
import 'metinler_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of Metinler
/// returned by `Metinler.of(context)`.
///
/// Applications need to include `Metinler.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/metinler.dart';
///
/// return MaterialApp(
///   localizationsDelegates: Metinler.localizationsDelegates,
///   supportedLocales: Metinler.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the Metinler.supportedLocales
/// property.
abstract class Metinler {
  Metinler(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static Metinler of(BuildContext context) {
    return Localizations.of<Metinler>(context, Metinler)!;
  }

  static const LocalizationsDelegate<Metinler> delegate = _MetinlerDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @yilinMolaSi0.
  ///
  /// In tr, this message translates to:
  /// **'Yılın MOLA\'sı: {p0}'**
  String yilinMolaSi0(Object p0);

  /// No description provided for @m0KmYurudum.
  ///
  /// In tr, this message translates to:
  /// **'{p0} km yürüdüm'**
  String m0KmYurudum(Object p0);

  /// No description provided for @m0YerKesfettim.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yer keşfettim'**
  String m0YerKesfettim(Object p0);

  /// No description provided for @enCokDolastigimSemt0.
  ///
  /// In tr, this message translates to:
  /// **'En çok dolaştığım semt: {p0}'**
  String enCokDolastigimSemt0(Object p0);

  /// No description provided for @ilkDuragim0.
  ///
  /// In tr, this message translates to:
  /// **'İlk durağım: {p0}'**
  String ilkDuragim0(Object p0);

  /// No description provided for @sut.
  ///
  /// In tr, this message translates to:
  /// **'süt'**
  String get sut;

  /// No description provided for @yumurta.
  ///
  /// In tr, this message translates to:
  /// **'yumurta'**
  String get yumurta;

  /// No description provided for @kuruyemis.
  ///
  /// In tr, this message translates to:
  /// **'kuruyemiş'**
  String get kuruyemis;

  /// No description provided for @yerFistigi.
  ///
  /// In tr, this message translates to:
  /// **'yer fıstığı'**
  String get yerFistigi;

  /// No description provided for @susam.
  ///
  /// In tr, this message translates to:
  /// **'susam'**
  String get susam;

  /// No description provided for @soya.
  ///
  /// In tr, this message translates to:
  /// **'soya'**
  String get soya;

  /// No description provided for @balik.
  ///
  /// In tr, this message translates to:
  /// **'balık'**
  String get balik;

  /// No description provided for @kabukluDenizUrunu.
  ///
  /// In tr, this message translates to:
  /// **'kabuklu deniz ürünü'**
  String get kabukluDenizUrunu;

  /// No description provided for @yumusakca.
  ///
  /// In tr, this message translates to:
  /// **'yumuşakça'**
  String get yumusakca;

  /// No description provided for @kereviz.
  ///
  /// In tr, this message translates to:
  /// **'kereviz'**
  String get kereviz;

  /// No description provided for @hardal.
  ///
  /// In tr, this message translates to:
  /// **'hardal'**
  String get hardal;

  /// No description provided for @sulfit.
  ///
  /// In tr, this message translates to:
  /// **'sülfit'**
  String get sulfit;

  /// No description provided for @aciBakla.
  ///
  /// In tr, this message translates to:
  /// **'acı bakla'**
  String get aciBakla;

  /// No description provided for @et.
  ///
  /// In tr, this message translates to:
  /// **'et'**
  String get et;

  /// No description provided for @tekerlekliSandalyeyeUygunTuvaletiVar.
  ///
  /// In tr, this message translates to:
  /// **' Tekerlekli sandalyeye uygun tuvaleti var.'**
  String get tekerlekliSandalyeyeUygunTuvaletiVar;

  /// No description provided for @girisiTekerlekliSandalyeyeUygun.
  ///
  /// In tr, this message translates to:
  /// **'Girişi tekerlekli sandalyeye uygun.'**
  String get girisiTekerlekliSandalyeyeUygun;

  /// No description provided for @girisiKismenUygunBirBasamakYa.
  ///
  /// In tr, this message translates to:
  /// **'Girişi kısmen uygun: bir basamak ya da dar bir geçiş olabilir.'**
  String get girisiKismenUygunBirBasamakYa;

  /// No description provided for @giristeBasamakVarTekerlekliSandalyeyleGirilemiyor.
  ///
  /// In tr, this message translates to:
  /// **'Girişte basamak var; tekerlekli sandalyeyle girilemiyor.'**
  String get giristeBasamakVarTekerlekliSandalyeyleGirilemiyor;

  /// No description provided for @openstreetmap.
  ///
  /// In tr, this message translates to:
  /// **'(OpenStreetMap)'**
  String get openstreetmap;

  /// No description provided for @umumiTuvalet.
  ///
  /// In tr, this message translates to:
  /// **'Umumi tuvalet'**
  String get umumiTuvalet;

  /// No description provided for @akuluSandalyeSarjNoktasi.
  ///
  /// In tr, this message translates to:
  /// **'Akülü sandalye şarj noktası'**
  String get akuluSandalyeSarjNoktasi;

  /// No description provided for @durak.
  ///
  /// In tr, this message translates to:
  /// **'Durak'**
  String get durak;

  /// No description provided for @havalimani.
  ///
  /// In tr, this message translates to:
  /// **'Havalimanı'**
  String get havalimani;

  /// No description provided for @otogar.
  ///
  /// In tr, this message translates to:
  /// **'Otogar'**
  String get otogar;

  /// No description provided for @minibusVeDolmusDuragi.
  ///
  /// In tr, this message translates to:
  /// **'Minibüs ve dolmuş durağı'**
  String get minibusVeDolmusDuragi;

  /// No description provided for @ucret0.
  ///
  /// In tr, this message translates to:
  /// **'Ücret: {p0}'**
  String ucret0(Object p0);

  /// No description provided for @ucretli.
  ///
  /// In tr, this message translates to:
  /// **'Ücretli'**
  String get ucretli;

  /// No description provided for @ucretsiz.
  ///
  /// In tr, this message translates to:
  /// **'Ücretsiz'**
  String get ucretsiz;

  /// No description provided for @ucretBilgisiYok.
  ///
  /// In tr, this message translates to:
  /// **'Ücret bilgisi yok'**
  String get ucretBilgisiYok;

  /// No description provided for @tekerlekliSandalyeyeUygun.
  ///
  /// In tr, this message translates to:
  /// **'Tekerlekli sandalyeye uygun'**
  String get tekerlekliSandalyeyeUygun;

  /// No description provided for @tekerlekliSandalyeyeKismenUygun.
  ///
  /// In tr, this message translates to:
  /// **'Tekerlekli sandalyeye kısmen uygun'**
  String get tekerlekliSandalyeyeKismenUygun;

  /// No description provided for @tekerlekliSandalyeyeUygunDegil.
  ///
  /// In tr, this message translates to:
  /// **'Tekerlekli sandalyeye uygun değil'**
  String get tekerlekliSandalyeyeUygunDegil;

  /// No description provided for @bebekBakimYeriVar.
  ///
  /// In tr, this message translates to:
  /// **'Bebek bakım yeri var'**
  String get bebekBakimYeriVar;

  /// No description provided for @herZamanAcik.
  ///
  /// In tr, this message translates to:
  /// **'Her zaman açık'**
  String get herZamanAcik;

  /// No description provided for @saatler0.
  ///
  /// In tr, this message translates to:
  /// **'Saatler: {p0}'**
  String saatler0(Object p0);

  /// No description provided for @sorumluKurum0.
  ///
  /// In tr, this message translates to:
  /// **'Sorumlu kurum: {p0}'**
  String sorumluKurum0(Object p0);

  /// No description provided for @kaynak0.
  ///
  /// In tr, this message translates to:
  /// **'Kaynak: {p0}'**
  String kaynak0(Object p0);

  /// No description provided for @m0Tuvalet.
  ///
  /// In tr, this message translates to:
  /// **'{p0} tuvalet'**
  String m0Tuvalet(int p0);

  /// No description provided for @hanlar.
  ///
  /// In tr, this message translates to:
  /// **'Hanlar'**
  String get hanlar;

  /// No description provided for @hamamlar.
  ///
  /// In tr, this message translates to:
  /// **'Hamamlar'**
  String get hamamlar;

  /// No description provided for @kiliseler.
  ///
  /// In tr, this message translates to:
  /// **'Kiliseler'**
  String get kiliseler;

  /// No description provided for @sinagoglar.
  ///
  /// In tr, this message translates to:
  /// **'Sinagoglar'**
  String get sinagoglar;

  /// No description provided for @camiler.
  ///
  /// In tr, this message translates to:
  /// **'Camiler'**
  String get camiler;

  /// No description provided for @kalelerVeSurlar.
  ///
  /// In tr, this message translates to:
  /// **'Kaleler ve surlar'**
  String get kalelerVeSurlar;

  /// No description provided for @cesmelerVeSebiller.
  ///
  /// In tr, this message translates to:
  /// **'Çeşmeler ve sebiller'**
  String get cesmelerVeSebiller;

  /// No description provided for @turbeler.
  ///
  /// In tr, this message translates to:
  /// **'Türbeler'**
  String get turbeler;

  /// No description provided for @konaklarVeKoskler.
  ///
  /// In tr, this message translates to:
  /// **'Konaklar ve köşkler'**
  String get konaklarVeKoskler;

  /// No description provided for @muzeler.
  ///
  /// In tr, this message translates to:
  /// **'Müzeler'**
  String get muzeler;

  /// No description provided for @carsilarVePazarlar.
  ///
  /// In tr, this message translates to:
  /// **'Çarşılar ve pazarlar'**
  String get carsilarVePazarlar;

  /// No description provided for @seyirNoktalari.
  ///
  /// In tr, this message translates to:
  /// **'Seyir noktaları'**
  String get seyirNoktalari;

  /// No description provided for @parklarVeDoga.
  ///
  /// In tr, this message translates to:
  /// **'Parklar ve doğa'**
  String get parklarVeDoga;

  /// No description provided for @sahneler.
  ///
  /// In tr, this message translates to:
  /// **'Sahneler'**
  String get sahneler;

  /// No description provided for @zanaatAtolyeleri.
  ///
  /// In tr, this message translates to:
  /// **'Zanaat atölyeleri'**
  String get zanaatAtolyeleri;

  /// No description provided for @lezzetDuraklari.
  ///
  /// In tr, this message translates to:
  /// **'Lezzet durakları'**
  String get lezzetDuraklari;

  /// No description provided for @m0OyEnAz1Gerekli.
  ///
  /// In tr, this message translates to:
  /// **'{p0} oy · en az {p1} gerekli · {p2} gün kaldı'**
  String m0OyEnAz1Gerekli(Object p0, Object p1, Object p2);

  /// No description provided for @suAnAcik.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get suAnAcik;

  /// No description provided for @suAnAcikKapanis0.
  ///
  /// In tr, this message translates to:
  /// **'Açık - kapanış {p0}'**
  String suAnAcikKapanis0(Object p0);

  /// No description provided for @sonGiris01DkKaldi.
  ///
  /// In tr, this message translates to:
  /// **'Son giriş {p0}, {p1} dk kaldı'**
  String sonGiris01DkKaldi(Object p0, Object p1);

  /// No description provided for @m0DkSonraKapaniyor.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk sonra kapanıyor'**
  String m0DkSonraKapaniyor(Object p0);

  /// No description provided for @girislerBittiKapanis0.
  ///
  /// In tr, this message translates to:
  /// **'Girişler bitti - kapanış {p0}'**
  String girislerBittiKapanis0(Object p0);

  /// No description provided for @kapaliAcilis0.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı - açılış {p0}'**
  String kapaliAcilis0(String p0);

  /// No description provided for @suAnKapali.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get suAnKapali;

  /// No description provided for @hikayesiniDinlemekIcinDokun.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyesini dinlemek için dokun.'**
  String get hikayesiniDinlemekIcinDokun;

  /// No description provided for @yakindakiHikayeler.
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki hikâyeler'**
  String get yakindakiHikayeler;

  /// No description provided for @birKulturNoktasinin50MetreYakinina.
  ///
  /// In tr, this message translates to:
  /// **'Bir kültür noktasının 50 metre yakınına gelince'**
  String get birKulturNoktasinin50MetreYakinina;

  /// No description provided for @varis.
  ///
  /// In tr, this message translates to:
  /// **'Varış'**
  String get varis;

  /// No description provided for @baskaBirHaritaUygulamasiylaGidilenHedefe.
  ///
  /// In tr, this message translates to:
  /// **'Başka bir harita uygulamasıyla gidilen hedefe varınca, bir kez'**
  String get baskaBirHaritaUygulamasiylaGidilenHedefe;

  /// No description provided for @karsilama.
  ///
  /// In tr, this message translates to:
  /// **'Karşılama'**
  String get karsilama;

  /// No description provided for @gitmekIstediginYerlerinSehrineGelinceYa.
  ///
  /// In tr, this message translates to:
  /// **'Gitmek istediğin yerlerin şehrine gelince ya da sevdiğin bir yerin semtine aylar sonra dönünce'**
  String get gitmekIstediginYerlerinSehrineGelinceYa;

  /// No description provided for @yuruyusOnerisi.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş önerisi'**
  String get yuruyusOnerisi;

  /// No description provided for @uzunSureAyniYerdeKalincaYakindaki.
  ///
  /// In tr, this message translates to:
  /// **'Uzun süre aynı yerde kalınca, yakındaki yerlerle bir kez'**
  String get uzunSureAyniYerdeKalincaYakindaki;

  /// No description provided for @m0Yanindasin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yanındasın'**
  String m0Yanindasin(Object p0);

  /// No description provided for @dinle.
  ///
  /// In tr, this message translates to:
  /// **'Dinle'**
  String get dinle;

  /// No description provided for @varmakUzeresin0.
  ///
  /// In tr, this message translates to:
  /// **'Varmak üzeresin: {p0}'**
  String varmakUzeresin0(Object p0);

  /// No description provided for @m1SaatSus.
  ///
  /// In tr, this message translates to:
  /// **'1 saat sus'**
  String get m1SaatSus;

  /// No description provided for @bugunSus.
  ///
  /// In tr, this message translates to:
  /// **'Bugün sus'**
  String get bugunSus;

  /// No description provided for @gunSonuOzeti.
  ///
  /// In tr, this message translates to:
  /// **'Gün sonu özeti'**
  String get gunSonuOzeti;

  /// No description provided for @aksamOGunYuruduysenYaDa.
  ///
  /// In tr, this message translates to:
  /// **'Akşam, o gün yürüdüysen ya da bir yer gezdiysen bir kez'**
  String get aksamOGunYuruduysenYaDa;

  /// No description provided for @hava.
  ///
  /// In tr, this message translates to:
  /// **'Hava'**
  String get hava;

  /// No description provided for @cikmadanOnceHavaNotuVeGezerken.
  ///
  /// In tr, this message translates to:
  /// **'Çıkmadan önce hava notu ve gezerken hava zorlaşınca öneri'**
  String get cikmadanOnceHavaNotuVeGezerken;

  /// No description provided for @sesKaydi.
  ///
  /// In tr, this message translates to:
  /// **'Ses kaydı'**
  String get sesKaydi;

  /// No description provided for @cihazinSesiyleOkunuyorSesKaydiYakinda.
  ///
  /// In tr, this message translates to:
  /// **'Cihazın sesiyle okunuyor; ses kaydı yakında'**
  String get cihazinSesiyleOkunuyorSesKaydiYakinda;

  /// No description provided for @m0Civari.
  ///
  /// In tr, this message translates to:
  /// **'{p0} civarı'**
  String m0Civari(Object p0);

  /// No description provided for @m01Arasi.
  ///
  /// In tr, this message translates to:
  /// **'{p0}-{p1} arası'**
  String m01Arasi(Object p0, Object p1);

  /// No description provided for @ve.
  ///
  /// In tr, this message translates to:
  /// **' ve '**
  String get ve;

  /// No description provided for @gunesCokGucluUv0Sapka.
  ///
  /// In tr, this message translates to:
  /// **'Güneş çok güçlü (UV {p0}). Şapka, güneş gözlüğü ve güneş kremi; öğle saatlerinde gölgeyi seç.'**
  String gunesCokGucluUv0Sapka(Object p0);

  /// No description provided for @gunesOrtaGucluUv0Sapka.
  ///
  /// In tr, this message translates to:
  /// **'Güneş orta-güçlü (UV {p0}). Şapka ve güneş kremi iyi olur.'**
  String gunesOrtaGucluUv0Sapka(Object p0);

  /// No description provided for @m0YagmurBekleniyorEnYuksekOlasilik.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yağmur bekleniyor, en yüksek olasılık %{p1} ({p2}). Şemsiye al.'**
  String m0YagmurBekleniyorEnYuksekOlasilik(Object p0, Object p1, Object p2);

  /// No description provided for @hissedilenSicaklik01CBugun.
  ///
  /// In tr, this message translates to:
  /// **'Hissedilen sıcaklık {p0}-{p1}°C. Bugün hava gezmeye çok uygun.'**
  String hissedilenSicaklik01CBugun(Object p0, Object p1);

  /// No description provided for @yarinCikmadanOnce.
  ///
  /// In tr, this message translates to:
  /// **'Yarın çıkmadan önce'**
  String get yarinCikmadanOnce;

  /// No description provided for @bugunCikmadanOnce.
  ///
  /// In tr, this message translates to:
  /// **'Bugün çıkmadan önce'**
  String get bugunCikmadanOnce;

  /// No description provided for @havaCokSicakHissedilen0C.
  ///
  /// In tr, this message translates to:
  /// **'Hava çok sıcak: hissedilen {p0}°C'**
  String havaCokSicakHissedilen0C(Object p0);

  /// No description provided for @havaSogukHissedilen0C.
  ///
  /// In tr, this message translates to:
  /// **'Hava soğuk: hissedilen {p0}°C'**
  String havaSogukHissedilen0C(Object p0);

  /// No description provided for @birSureGolgedeDinlenmekVeSu.
  ///
  /// In tr, this message translates to:
  /// **'Bir süre gölgede dinlenmek ve su içmek sana iyi gelecektir.'**
  String get birSureGolgedeDinlenmekVeSu;

  /// No description provided for @sicakBirYerdeKisaBirMola.
  ///
  /// In tr, this message translates to:
  /// **'Sıcak bir yerde kısa bir mola vermek sana iyi gelecektir.'**
  String get sicakBirYerdeKisaBirMola;

  /// No description provided for @icerisiSerin.
  ///
  /// In tr, this message translates to:
  /// **'içerisi serin'**
  String get icerisiSerin;

  /// No description provided for @icerisiSicak.
  ///
  /// In tr, this message translates to:
  /// **'içerisi sıcak'**
  String get icerisiSicak;

  /// No description provided for @oturupSogukBirSeyIcebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'oturup soğuk bir şey içebilirsin'**
  String get oturupSogukBirSeyIcebilirsin;

  /// No description provided for @oturupSicakBirSeyIcebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'oturup sıcak bir şey içebilirsin'**
  String get oturupSicakBirSeyIcebilirsin;

  /// No description provided for @m0DkOtede12Biraz.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk ötede {p1}, {p2}. Biraz dinlenmek sana iyi gelecektir.'**
  String m0DkOtede12Biraz(Object p0, Object p1, Object p2);

  /// No description provided for @hissedilen0C.
  ///
  /// In tr, this message translates to:
  /// **'hissedilen {p0}°C'**
  String hissedilen0C(Object p0);

  /// No description provided for @yagisOlasiligi0.
  ///
  /// In tr, this message translates to:
  /// **'yağış olasılığı %{p0}'**
  String yagisOlasiligi0(Object p0);

  /// No description provided for @ruzgar0KmSa.
  ///
  /// In tr, this message translates to:
  /// **'rüzgâr {p0} km/sa'**
  String ruzgar0KmSa(Object p0);

  /// No description provided for @buzlanmaOlabilir.
  ///
  /// In tr, this message translates to:
  /// **'buzlanma olabilir'**
  String get buzlanmaOlabilir;

  /// No description provided for @kesifIcinIyi.
  ///
  /// In tr, this message translates to:
  /// **'Keşif için iyi'**
  String get kesifIcinIyi;

  /// No description provided for @kesifSinirliIceridekiYerlerDahaRahat.
  ///
  /// In tr, this message translates to:
  /// **'Keşif sınırlı: içerideki yerler daha rahat'**
  String get kesifSinirliIceridekiYerlerDahaRahat;

  /// No description provided for @disariCikmamakSanaIyiGelecektir.
  ///
  /// In tr, this message translates to:
  /// **'Dışarı çıkmamak sana iyi gelecektir'**
  String get disariCikmamakSanaIyiGelecektir;

  /// No description provided for @m0MetreSonra1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} metre sonra {p1}'**
  String m0MetreSonra1(Object p0, Object p1);

  /// No description provided for @molaYuruyuste.
  ///
  /// In tr, this message translates to:
  /// **'MOLA yürüyüşte'**
  String get molaYuruyuste;

  /// No description provided for @yakindakiHikayeleriHaberVermekIcinKonumun.
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki hikâyeleri haber vermek için konumun izleniyor.'**
  String get yakindakiHikayeleriHaberVermekIcinKonumun;

  /// No description provided for @yuruyus.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş'**
  String get yuruyus;

  /// No description provided for @yokussuzDuzBirYol.
  ///
  /// In tr, this message translates to:
  /// **'Yokuşsuz, düz bir yol'**
  String get yokussuzDuzBirYol;

  /// No description provided for @m0DikYokusEnDikYerde.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dik yokuş (en dik yerde %{p1})'**
  String m0DikYokusEnDikYerde(Object p0, Object p1);

  /// No description provided for @toplam0MTirmanis.
  ///
  /// In tr, this message translates to:
  /// **'toplam {p0} m tırmanış'**
  String toplam0MTirmanis(Object p0);

  /// No description provided for @hafifYokus0.
  ///
  /// In tr, this message translates to:
  /// **'Hafif yokuş · {p0}'**
  String hafifYokus0(Object p0);

  /// No description provided for @mapboxOpenstreetmapKatkicilari.
  ///
  /// In tr, this message translates to:
  /// **'© Mapbox © OpenStreetMap katkıcıları'**
  String get mapboxOpenstreetmapKatkicilari;

  /// No description provided for @haritaAnahtariYokOpenstreetmapKatkicilari.
  ///
  /// In tr, this message translates to:
  /// **'Harita anahtarı yok · © OpenStreetMap katkıcıları'**
  String get haritaAnahtariYokOpenstreetmapKatkicilari;

  /// No description provided for @m1SaatSonra0OnundeBulusuyorsunuz.
  ///
  /// In tr, this message translates to:
  /// **'1 saat sonra {p0} önünde buluşuyorsunuz.'**
  String m1SaatSonra0OnundeBulusuyorsunuz(Object p0);

  /// No description provided for @birlikteYuruyus.
  ///
  /// In tr, this message translates to:
  /// **'Birlikte yürüyüş'**
  String get birlikteYuruyus;

  /// No description provided for @bugunBirYerSecmekYerine0.
  ///
  /// In tr, this message translates to:
  /// **'Bugün bir yer seçmek yerine {p0} yönüne yürü; {p1} dakikada {p2} MOLA yerinin önünden geçeceksin.'**
  String bugunBirYerSecmekYerine0(Object p0, Object p1, Object p2);

  /// No description provided for @bugunBirYerSecmekYerine02.
  ///
  /// In tr, this message translates to:
  /// **'Bugün bir yer seçmek yerine {p0} doğru yürü; {p1} dakikada {p2} MOLA yerinin önünden geçeceksin.'**
  String bugunBirYerSecmekYerine02(Object p0, Object p1, Object p2);

  /// No description provided for @m0Buradasin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} buradasın'**
  String m0Buradasin(Object p0);

  /// No description provided for @m0Yaninda1VarOnceParkta.
  ///
  /// In tr, this message translates to:
  /// **'{p0} Yanında {p1} var; önce parkta yürüyüp sonra burada dinlenebilirsin.'**
  String m0Yaninda1VarOnceParkta(Object p0, Object p1);

  /// No description provided for @kisaBirYuruyusIyiGelir.
  ///
  /// In tr, this message translates to:
  /// **'Kısa bir yürüyüş iyi gelir.'**
  String get kisaBirYuruyusIyiGelir;

  /// No description provided for @m0Kalkip10DakikaYurursenPuan.
  ///
  /// In tr, this message translates to:
  /// **'{p0} Kalkıp 10 dakika yürürsen puan kazanırsın.'**
  String m0Kalkip10DakikaYurursenPuan(Object p0);

  /// No description provided for @m0123DkOtede.
  ///
  /// In tr, this message translates to:
  /// **'{p0}{p1}: {p2}. {p3} dk ötede{p4}. {p5}'**
  String m0123DkOtede(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
    Object p5,
  );

  /// No description provided for @m01DkOtede2Var.
  ///
  /// In tr, this message translates to:
  /// **'{p0}{p1} dk ötede {p2} var{p3}. {p4}'**
  String m01DkOtede2Var(Object p0, Object p1, Object p2, Object p3, Object p4);

  /// No description provided for @m01DkOtede2Var2.
  ///
  /// In tr, this message translates to:
  /// **'{p0} {p1} dk ötede {p2} var{p3}. {p4}'**
  String m01DkOtede2Var2(Object p0, Object p1, Object p2, Object p3, Object p4);

  /// No description provided for @m0DkYurume.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk yürüme'**
  String m0DkYurume(Object p0);

  /// No description provided for @yaklasik0DkGezilir.
  ///
  /// In tr, this message translates to:
  /// **'yaklaşık {p0} dk gezilir'**
  String yaklasik0DkGezilir(Object p0);

  /// No description provided for @saatiBilinmiyorGidersenBizeYaz.
  ///
  /// In tr, this message translates to:
  /// **'saati bilinmiyor, gidersen bize yaz'**
  String get saatiBilinmiyorGidersenBizeYaz;

  /// No description provided for @yaninda0.
  ///
  /// In tr, this message translates to:
  /// **'yanında {p0}'**
  String yaninda0(Object p0);

  /// No description provided for @molaIle0YerineGidiyorumTahmini.
  ///
  /// In tr, this message translates to:
  /// **'MOLA ile {p0} yerine gidiyorum. Tahmini varışım {p1}.'**
  String molaIle0YerineGidiyorumTahmini(Object p0, Object p1);

  /// No description provided for @suAnBuradayim0.
  ///
  /// In tr, this message translates to:
  /// **'Şu an buradayım: {p0}'**
  String suAnBuradayim0(Object p0);

  /// No description provided for @gidecegimYer0.
  ///
  /// In tr, this message translates to:
  /// **'Gideceğim yer: {p0}'**
  String gidecegimYer0(Object p0);

  /// No description provided for @yolunCoguAydinlatilmisSokaklardanGeciyor0.
  ///
  /// In tr, this message translates to:
  /// **'Yolun çoğu aydınlatılmış sokaklardan geçiyor (%{p0})'**
  String yolunCoguAydinlatilmisSokaklardanGeciyor0(Object p0);

  /// No description provided for @yolun0KadariAydinlatmasizOlarakKayitli.
  ///
  /// In tr, this message translates to:
  /// **'Yolun %{p0} kadarı aydınlatmasız olarak kayıtlı'**
  String yolun0KadariAydinlatmasizOlarakKayitli(Object p0);

  /// No description provided for @yolunBirKismindaAydinlatmaBilinmiyorAydinlik.
  ///
  /// In tr, this message translates to:
  /// **'Yolun bir kısmında aydınlatma bilinmiyor; aydınlık kısım %{p0}'**
  String yolunBirKismindaAydinlatmaBilinmiyorAydinlik(Object p0);

  /// No description provided for @uzunZamandirUgramadin01Otende.
  ///
  /// In tr, this message translates to:
  /// **'Uzun zamandır uğramadın. {p0} {p1} ötende.'**
  String uzunZamandirUgramadin01Otende(Object p0, Object p1);

  /// No description provided for @hikayesiniDinliyorsun.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyesini dinliyorsun'**
  String get hikayesiniDinliyorsun;

  /// No description provided for @yolKaynagi.
  ///
  /// In tr, this message translates to:
  /// **'Yol: openrouteservice.org, HeiGIT · © OpenStreetMap katkıcıları'**
  String get yolKaynagi;

  /// No description provided for @m0Cevresi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} çevresi'**
  String m0Cevresi(Object p0);

  /// No description provided for @m01Yer.
  ///
  /// In tr, this message translates to:
  /// **'{p0} · {p1} yer'**
  String m01Yer(Object p0, Object p1);

  /// No description provided for @basamaksizDuzgunZeminliBirYol.
  ///
  /// In tr, this message translates to:
  /// **'Basamaksız, düzgün zeminli bir yol'**
  String get basamaksizDuzgunZeminliBirYol;

  /// No description provided for @basamaklarVar.
  ///
  /// In tr, this message translates to:
  /// **'basamaklar var'**
  String get basamaklarVar;

  /// No description provided for @m0MArnavutKaldirimi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} m Arnavut kaldırımı'**
  String m0MArnavutKaldirimi(Object p0);

  /// No description provided for @m0MToprakYaDaBozuk.
  ///
  /// In tr, this message translates to:
  /// **'{p0} m toprak ya da bozuk zemin'**
  String m0MToprakYaDaBozuk(Object p0);

  /// No description provided for @bugun0KisiBuradaydi.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {p0} kişi buradaydı'**
  String bugun0KisiBuradaydi(Object p0);

  /// No description provided for @konumunAraniyorSimdilik0YerleriGosteriliyor.
  ///
  /// In tr, this message translates to:
  /// **'Konumun aranıyor; şimdilik {p0} yerleri gösteriliyor.'**
  String konumunAraniyorSimdilik0YerleriGosteriliyor(Object p0);

  /// No description provided for @konumunAlinamadi0YerleriGosteriliyor.
  ///
  /// In tr, this message translates to:
  /// **'Konumun alınamadı; {p0} yerleri gösteriliyor.'**
  String konumunAlinamadi0YerleriGosteriliyor(Object p0);

  /// No description provided for @neGormekIstersin.
  ///
  /// In tr, this message translates to:
  /// **'Ne görmek istersin?'**
  String get neGormekIstersin;

  /// No description provided for @birdenFazlaSecebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'Birden fazla seçebilirsin.'**
  String get birdenFazlaSecebilirsin;

  /// No description provided for @goster.
  ///
  /// In tr, this message translates to:
  /// **'Göster'**
  String get goster;

  /// No description provided for @neKadarUzagaBakayim.
  ///
  /// In tr, this message translates to:
  /// **'Ne kadar uzağa bakayım?'**
  String get neKadarUzagaBakayim;

  /// No description provided for @buMesafedekiYerlerHaritadaGorunur.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesafedeki yerler haritada görünür.'**
  String get buMesafedekiYerlerHaritadaGorunur;

  /// No description provided for @cevremeDon.
  ///
  /// In tr, this message translates to:
  /// **'Çevreme dön'**
  String get cevremeDon;

  /// No description provided for @uzaktanGozAt.
  ///
  /// In tr, this message translates to:
  /// **'Uzaktan göz at'**
  String get uzaktanGozAt;

  /// No description provided for @molaHerZamanBulundugunYerinCevresini.
  ///
  /// In tr, this message translates to:
  /// **'MOLA her zaman bulunduğun yerin çevresini gösterir. Başka bir şehrin yerlerine buradan bakabilirsin.'**
  String get molaHerZamanBulundugunYerinCevresini;

  /// No description provided for @haritadaBirNoktaSec.
  ///
  /// In tr, this message translates to:
  /// **'Haritada bir nokta seç'**
  String get haritadaBirNoktaSec;

  /// No description provided for @sectiginYerKonumunSayilirCitOraya.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin yer konumun sayılır; çit oraya kurulur.'**
  String get sectiginYerKonumunSayilirCitOraya;

  /// No description provided for @sehirSayfasi.
  ///
  /// In tr, this message translates to:
  /// **'Şehir sayfası'**
  String get sehirSayfasi;

  /// No description provided for @kisaBirYuruyuseNeDersin.
  ///
  /// In tr, this message translates to:
  /// **'Kısa bir yürüyüşe ne dersin?'**
  String get kisaBirYuruyuseNeDersin;

  /// No description provided for @biriniSecipOradaBirazGezersen0.
  ///
  /// In tr, this message translates to:
  /// **'Birini seçip orada biraz gezersen {p0} puan kazanırsın.'**
  String biriniSecipOradaBirazGezersen0(Object p0);

  /// No description provided for @tamam1SaatYuruyusOnerisiGondermeyecegim.
  ///
  /// In tr, this message translates to:
  /// **'Tamam, 1 saat yürüyüş önerisi göndermeyeceğim.'**
  String get tamam1SaatYuruyusOnerisiGondermeyecegim;

  /// No description provided for @tamamBugunYuruyusOnerisiGondermeyecegim.
  ///
  /// In tr, this message translates to:
  /// **'Tamam, bugün yürüyüş önerisi göndermeyeceğim.'**
  String get tamamBugunYuruyusOnerisiGondermeyecegim;

  /// No description provided for @gideceklerinListesindekiYerlerBuSehirde.
  ///
  /// In tr, this message translates to:
  /// **'Gideceklerin listesindeki yerler bu şehirde.'**
  String get gideceklerinListesindekiYerlerBuSehirde;

  /// No description provided for @buSehriSanaSevdirenYerler.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehri sana sevdiren yerler'**
  String get buSehriSanaSevdirenYerler;

  /// No description provided for @sevdiklerinListesindekiYerlerBuSehirde.
  ///
  /// In tr, this message translates to:
  /// **'Sevdiklerin listesindeki yerler bu şehirde.'**
  String get sevdiklerinListesindekiYerlerBuSehirde;

  /// No description provided for @onceGideceklerinSonraSevdiklerin.
  ///
  /// In tr, this message translates to:
  /// **'Önce gideceklerin, sonra sevdiklerin.'**
  String get onceGideceklerinSonraSevdiklerin;

  /// No description provided for @listedenCikar.
  ///
  /// In tr, this message translates to:
  /// **'Listeden çıkar'**
  String get listedenCikar;

  /// No description provided for @sevdiklerim.
  ///
  /// In tr, this message translates to:
  /// **'Sevdiklerim'**
  String get sevdiklerim;

  /// No description provided for @henuzSevdiginBirYerYokBir.
  ///
  /// In tr, this message translates to:
  /// **'Henüz sevdiğin bir yer yok. Bir yerin sayfasında \"Sevdiklerime ekle\"ye dokunabilirsin.'**
  String get henuzSevdiginBirYerYokBir;

  /// No description provided for @gideceklerim.
  ///
  /// In tr, this message translates to:
  /// **'Gideceklerim'**
  String get gideceklerim;

  /// No description provided for @henuzYerYokBirYerinSayfasinda.
  ///
  /// In tr, this message translates to:
  /// **'Henüz yer yok. Bir yerin sayfasında \"Gitmek istiyorum\"a dokunursan o şehre gelince MOLA haber verir.'**
  String get henuzYerYokBirYerinSayfasinda;

  /// No description provided for @m0DkYurume1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk yürüme · {p1}'**
  String m0DkYurume1(Object p0, Object p1);

  /// No description provided for @buSehirdeSevdiginVeGitmekIstedigin.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde sevdiğin ve gitmek istediğin yerler var'**
  String get buSehirdeSevdiginVeGitmekIstedigin;

  /// No description provided for @buSehirdeGitmekIstediginYerlerVar.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde gitmek istediğin yerler var'**
  String get buSehirdeGitmekIstediginYerlerVar;

  /// No description provided for @buSehirdeSevdiginYerlerVar.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde sevdiğin yerler var'**
  String get buSehirdeSevdiginYerlerVar;

  /// No description provided for @yakindaEskiBirDostunVar.
  ///
  /// In tr, this message translates to:
  /// **'Yakında eski bir dostun var'**
  String get yakindaEskiBirDostunVar;

  /// No description provided for @ac.
  ///
  /// In tr, this message translates to:
  /// **'Aç'**
  String get ac;

  /// No description provided for @m0DamgaDefterinde1SetiTamamlandi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} damga defterinde \"{p1}\" seti tamamlandı: {p2} puan.'**
  String m0DamgaDefterinde1SetiTamamlandi(Object p0, Object p1, Object p2);

  /// No description provided for @m0BuMolaNasilGeldi.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: bu mola nasıl geldi?'**
  String m0BuMolaNasilGeldi(Object p0);

  /// No description provided for @kalkipYurudun0PuanKazandin.
  ///
  /// In tr, this message translates to:
  /// **'Kalkıp yürüdün: {p0} puan kazandın.'**
  String kalkipYurudun0PuanKazandin(Object p0);

  /// No description provided for @hemenKalktiginIcin0PuanDaha.
  ///
  /// In tr, this message translates to:
  /// **'Hemen kalktığın için {p0} puan daha.'**
  String hemenKalktiginIcin0PuanDaha(Object p0);

  /// No description provided for @m0Kesfedildi1PuanKazandin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} keşfedildi: {p1} puan kazandın.'**
  String m0Kesfedildi1PuanKazandin(Object p0, Object p1);

  /// No description provided for @m0Siradaki12DkOtede.
  ///
  /// In tr, this message translates to:
  /// **'{p0} Sıradaki: {p1}, {p2} dk ötede.'**
  String m0Siradaki12DkOtede(Object p0, Object p1, Object p2);

  /// No description provided for @gotur.
  ///
  /// In tr, this message translates to:
  /// **'Götür'**
  String get gotur;

  /// No description provided for @gununOzeti.
  ///
  /// In tr, this message translates to:
  /// **'Günün özeti'**
  String get gununOzeti;

  /// No description provided for @kartiGor.
  ///
  /// In tr, this message translates to:
  /// **'Kartı gör'**
  String get kartiGor;

  /// No description provided for @kaynakOpenstreetmapKatkicilari.
  ///
  /// In tr, this message translates to:
  /// **'Kaynak: OpenStreetMap katkıcıları'**
  String get kaynakOpenstreetmapKatkicilari;

  /// No description provided for @beniOrayaGotur.
  ///
  /// In tr, this message translates to:
  /// **'Beni oraya götür'**
  String get beniOrayaGotur;

  /// No description provided for @yakindakiYerler.
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki yerler'**
  String get yakindakiYerler;

  /// No description provided for @suAnCevrendeGosterilecekBirYer.
  ///
  /// In tr, this message translates to:
  /// **'Şu an çevrende gösterilecek bir yer yok.'**
  String get suAnCevrendeGosterilecekBirYer;

  /// No description provided for @haritadaki0YerEnYakindanUzaga.
  ///
  /// In tr, this message translates to:
  /// **'Haritadaki {p0} yer, en yakından uzağa.'**
  String haritadaki0YerEnYakindanUzaga(Object p0);

  /// No description provided for @birazDinlenmeyeNeDersin.
  ///
  /// In tr, this message translates to:
  /// **'Biraz dinlenmeye ne dersin?'**
  String get birazDinlenmeyeNeDersin;

  /// No description provided for @yakindakiAcikLokantaKafeVeParklar.
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki açık lokanta, kafe ve parklar.'**
  String get yakindakiAcikLokantaKafeVeParklar;

  /// No description provided for @dinleniyor0.
  ///
  /// In tr, this message translates to:
  /// **'Dinleniyor: {p0}'**
  String dinleniyor0(Object p0);

  /// No description provided for @duraklatildi0.
  ///
  /// In tr, this message translates to:
  /// **'Duraklatıldı: {p0}'**
  String duraklatildi0(Object p0);

  /// No description provided for @duraklat.
  ///
  /// In tr, this message translates to:
  /// **'Duraklat'**
  String get duraklat;

  /// No description provided for @surdur.
  ///
  /// In tr, this message translates to:
  /// **'Sürdür'**
  String get surdur;

  /// No description provided for @durdur.
  ///
  /// In tr, this message translates to:
  /// **'Durdur'**
  String get durdur;

  /// No description provided for @gununHatirasi.
  ///
  /// In tr, this message translates to:
  /// **'Günün hatırası'**
  String get gununHatirasi;

  /// No description provided for @paylas.
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get paylas;

  /// No description provided for @kmYurudun.
  ///
  /// In tr, this message translates to:
  /// **'km yürüdün'**
  String get kmYurudun;

  /// No description provided for @yerKesfettin.
  ///
  /// In tr, this message translates to:
  /// **'yer keşfettin'**
  String get yerKesfettin;

  /// No description provided for @puan.
  ///
  /// In tr, this message translates to:
  /// **'puan'**
  String get puan;

  /// No description provided for @ve0YerDaha.
  ///
  /// In tr, this message translates to:
  /// **'ve {p0} yer daha'**
  String ve0YerDaha(Object p0);

  /// No description provided for @bugunBedeniniYuruttunYarinBirMuhur.
  ///
  /// In tr, this message translates to:
  /// **'Bugün bedenini yürüttün; yarın bir mühür seni bekliyor.'**
  String get bugunBedeniniYuruttunYarinBirMuhur;

  /// No description provided for @sehrinNabzi.
  ///
  /// In tr, this message translates to:
  /// **'Şehrin nabzı'**
  String get sehrinNabzi;

  /// No description provided for @m0YakindaYeniNotVar.
  ///
  /// In tr, this message translates to:
  /// **'{p0}, yakında yeni not var'**
  String m0YakindaYeniNotVar(Object p0);

  /// No description provided for @sehreKatki.
  ///
  /// In tr, this message translates to:
  /// **'Şehre katkı'**
  String get sehreKatki;

  /// No description provided for @gonderdiklerinBaskaGezginlerinSehriDahaIyi.
  ///
  /// In tr, this message translates to:
  /// **'Gönderdiklerin başka gezginlerin şehri daha iyi tanımasına yardım eder. Fotoğraf, ses, yer ve şarkılar yayınlanmadan önce MOLA ekibi tarafından incelenir. Durumlarını Puanlarım > Katkılarım\'da görürsün.'**
  String get gonderdiklerinBaskaGezginlerinSehriDahaIyi;

  /// No description provided for @vazgec.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get vazgec;

  /// No description provided for @devam.
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get devam;

  /// No description provided for @katkilarim.
  ///
  /// In tr, this message translates to:
  /// **'Katkılarım'**
  String get katkilarim;

  /// No description provided for @m01OnayliKatkiYerelAnlatim.
  ///
  /// In tr, this message translates to:
  /// **'{p0} · {p1} onaylı katkı. Yerel anlatım doğrulaman iki kişi sayılır.'**
  String m01OnayliKatkiYerelAnlatim(Object p0, Object p1);

  /// No description provided for @m01OnayliKatki2Olmana.
  ///
  /// In tr, this message translates to:
  /// **'{p0} · {p1} onaylı katkı. {p2} olmana {p3} katkı kaldı.'**
  String m01OnayliKatki2Olmana(Object p0, Object p1, Object p2, Object p3);

  /// No description provided for @henuzBirKatkinYokSunlariGonderebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'Henüz bir katkın yok. Şunları gönderebilirsin:'**
  String get henuzBirKatkinYokSunlariGonderebilirsin;

  /// No description provided for @molaKulturPuani10Uzerinden0.
  ///
  /// In tr, this message translates to:
  /// **'MOLA kültür puanı 10 üzerinden {p0}'**
  String molaKulturPuani10Uzerinden0(Object p0);

  /// No description provided for @mola010.
  ///
  /// In tr, this message translates to:
  /// **'MOLA {p0}/10'**
  String mola010(Object p0);

  /// No description provided for @suAnZiyareteKapali.
  ///
  /// In tr, this message translates to:
  /// **'Şu an ziyarete kapalı'**
  String get suAnZiyareteKapali;

  /// No description provided for @tehlikeli.
  ///
  /// In tr, this message translates to:
  /// **'Tehlikeli'**
  String get tehlikeli;

  /// No description provided for @girmeHayatiTehlikeVar.
  ///
  /// In tr, this message translates to:
  /// **'Girme, hayatî tehlike var'**
  String get girmeHayatiTehlikeVar;

  /// No description provided for @nedeniBilinmiyor.
  ///
  /// In tr, this message translates to:
  /// **'Nedeni bilinmiyor.'**
  String get nedeniBilinmiyor;

  /// No description provided for @oyunGonderilemediInternetBaglantiniKontrolEt.
  ///
  /// In tr, this message translates to:
  /// **'Oyun gönderilemedi; internet bağlantını kontrol et.'**
  String get oyunGonderilemediInternetBaglantiniKontrolEt;

  /// No description provided for @yerOnerileri.
  ///
  /// In tr, this message translates to:
  /// **'Yer önerileri'**
  String get yerOnerileri;

  /// No description provided for @kasiflerinYakinindaOnerdigiYerlerHaritadaOlmali.
  ///
  /// In tr, this message translates to:
  /// **'Kâşiflerin yakınında önerdiği yerler. Haritada olmalı mı? Oyun karar vermez; MOLA ekibi Kültür Kriteri\'ne bakıp karar verirken oyları da görür.'**
  String get kasiflerinYakinindaOnerdigiYerlerHaritadaOlmali;

  /// No description provided for @onerilerYuklenemediInternetBaglantiniKontrolEt.
  ///
  /// In tr, this message translates to:
  /// **'Öneriler yüklenemedi; internet bağlantını kontrol et.'**
  String get onerilerYuklenemediInternetBaglantiniKontrolEt;

  /// No description provided for @yakinindaOylanacakOneriYokBiriMenudeki.
  ///
  /// In tr, this message translates to:
  /// **'Yakınında oylanacak öneri yok.\n\nBiri menüdeki \"Eksik yer bildir\" ile haritada olmayan bir yeri önerdiğinde, o yer burada çıkar. Yakındaki kâşifler \"Olmalı\" ya da \"Olmamalı\" diye oylar; yeterli oy alan öneri MOLA ekibine incelemeye gider.\n\nGezgin rotaları, yerel anlatımlar ve şehrin şarkısı için menüdeki \"Gezginlerin paylaşımları\"na bak.'**
  String get yakinindaOylanacakOneriYokBiriMenudeki;

  /// No description provided for @seninOnerin0Olmali1Olmamali.
  ///
  /// In tr, this message translates to:
  /// **'Senin önerin · {p0} olmalı, {p1} olmamalı'**
  String seninOnerin0Olmali1Olmamali(Object p0, Object p1);

  /// No description provided for @olmali0.
  ///
  /// In tr, this message translates to:
  /// **'Olmalı · {p0}'**
  String olmali0(Object p0);

  /// No description provided for @olmamali0.
  ///
  /// In tr, this message translates to:
  /// **'Olmamalı · {p0}'**
  String olmamali0(Object p0);

  /// No description provided for @yemek.
  ///
  /// In tr, this message translates to:
  /// **'Yemek'**
  String get yemek;

  /// No description provided for @erisim.
  ///
  /// In tr, this message translates to:
  /// **'Erişim'**
  String get erisim;

  /// No description provided for @iletisim.
  ///
  /// In tr, this message translates to:
  /// **'İletişim'**
  String get iletisim;

  /// No description provided for @yol.
  ///
  /// In tr, this message translates to:
  /// **'Yol'**
  String get yol;

  /// No description provided for @yardim.
  ///
  /// In tr, this message translates to:
  /// **'Yardım'**
  String get yardim;

  /// No description provided for @seninIcin.
  ///
  /// In tr, this message translates to:
  /// **'Senin için'**
  String get seninIcin;

  /// No description provided for @gosterKarti.
  ///
  /// In tr, this message translates to:
  /// **'Göster kartı'**
  String get gosterKarti;

  /// No description provided for @birCumleyeDokunEkraniKarsindakineGoster.
  ///
  /// In tr, this message translates to:
  /// **'Bir cümleye dokun, ekranı karşındakine göster.'**
  String get birCumleyeDokunEkraniKarsindakineGoster;

  /// No description provided for @kendiCumleniYaz.
  ///
  /// In tr, this message translates to:
  /// **'Kendi cümleni yaz'**
  String get kendiCumleniYaz;

  /// No description provided for @yazdiklarin.
  ///
  /// In tr, this message translates to:
  /// **'Yazdıkların'**
  String get yazdiklarin;

  /// No description provided for @kapat.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get kapat;

  /// No description provided for @rotam0.
  ///
  /// In tr, this message translates to:
  /// **'Rotam · {p0}'**
  String rotam0(Object p0);

  /// No description provided for @rotam.
  ///
  /// In tr, this message translates to:
  /// **'Rotam'**
  String get rotam;

  /// No description provided for @listelerim.
  ///
  /// In tr, this message translates to:
  /// **'Listelerim'**
  String get listelerim;

  /// No description provided for @listelerimSevdiklerimVeGideceklerim.
  ///
  /// In tr, this message translates to:
  /// **'Listelerim: Sevdiklerim ve Gideceklerim'**
  String get listelerimSevdiklerimVeGideceklerim;

  /// No description provided for @sehirDefterim.
  ///
  /// In tr, this message translates to:
  /// **'Şehir defterim'**
  String get sehirDefterim;

  /// No description provided for @konumum.
  ///
  /// In tr, this message translates to:
  /// **'Konumum'**
  String get konumum;

  /// No description provided for @tesekkurler0.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler · {p0}'**
  String tesekkurler0(Object p0);

  /// No description provided for @tesekkurler.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler'**
  String get tesekkurler;

  /// No description provided for @tesekkurEt.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkür et'**
  String get tesekkurEt;

  /// No description provided for @menuyeDon.
  ///
  /// In tr, this message translates to:
  /// **'Menüye dön'**
  String get menuyeDon;

  /// No description provided for @hassasiyetlerim.
  ///
  /// In tr, this message translates to:
  /// **'Hassasiyetlerim'**
  String get hassasiyetlerim;

  /// No description provided for @sectikleriniYerOnerirkenVeYemekleriGosterirken.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiklerini yer önerirken ve yemekleri gösterirken dikkate alırım. Bu bilgi yalnız bu telefonda kalır.'**
  String get sectikleriniYerOnerirkenVeYemekleriGosterirken;

  /// No description provided for @beslenme.
  ///
  /// In tr, this message translates to:
  /// **'Beslenme'**
  String get beslenme;

  /// No description provided for @herSey.
  ///
  /// In tr, this message translates to:
  /// **'Her şey'**
  String get herSey;

  /// No description provided for @alkolServisEdilenYerleriOnerme.
  ///
  /// In tr, this message translates to:
  /// **'Alkol servis edilen yerleri önerme'**
  String get alkolServisEdilenYerleriOnerme;

  /// No description provided for @meyhaneVeSarapEviGibiYerler.
  ///
  /// In tr, this message translates to:
  /// **'Meyhane ve şarap evi gibi yerler önerilere ve haberlere girmez; haritada görünmeye devam eder.'**
  String get meyhaneVeSarapEviGibiYerler;

  /// No description provided for @yuruyus2.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş'**
  String get yuruyus2;

  /// No description provided for @yokuslardanKacin.
  ///
  /// In tr, this message translates to:
  /// **'Yokuşlardan kaçın'**
  String get yokuslardanKacin;

  /// No description provided for @yolTarifindeBirkacYolArasindanEn.
  ///
  /// In tr, this message translates to:
  /// **'Yol tarifinde birkaç yol arasından en az tırmanılanı seçerim; çok uzarsa kısa yolda kalırım.'**
  String get yolTarifindeBirkacYolArasindanEn;

  /// No description provided for @basamaksizYol.
  ///
  /// In tr, this message translates to:
  /// **'Basamaksız yol'**
  String get basamaksizYol;

  /// No description provided for @yolTarifindeBasamaklardanVeBozukZeminden.
  ///
  /// In tr, this message translates to:
  /// **'Yol tarifinde basamaklardan ve bozuk zeminden kaçınan yolu seçerim.'**
  String get yolTarifindeBasamaklardanVeBozukZeminden;

  /// No description provided for @alerjenler.
  ///
  /// In tr, this message translates to:
  /// **'Alerjenler'**
  String get alerjenler;

  /// No description provided for @yemeklerVeAlerjenler.
  ///
  /// In tr, this message translates to:
  /// **'Yemekler ve alerjenler'**
  String get yemeklerVeAlerjenler;

  /// No description provided for @menuSikDegisiyorOGununYemekleri.
  ///
  /// In tr, this message translates to:
  /// **'Menü sık değişiyor; o günün yemekleri için mekâna sor.'**
  String get menuSikDegisiyorOGununYemekleri;

  /// No description provided for @hassasiyetleriniMenudenSecersenSanaGoreUyaririm.
  ///
  /// In tr, this message translates to:
  /// **'Hassasiyetlerini menüden seçersen sana göre uyarırım.'**
  String get hassasiyetleriniMenudenSecersenSanaGoreUyaririm;

  /// No description provided for @genelde.
  ///
  /// In tr, this message translates to:
  /// **'Genelde: '**
  String get genelde;

  /// No description provided for @bazen.
  ///
  /// In tr, this message translates to:
  /// **'Bazen: '**
  String get bazen;

  /// No description provided for @genelTarifindeBilinenBirAlerjenYok.
  ///
  /// In tr, this message translates to:
  /// **'Genel tarifinde bilinen bir alerjen yok'**
  String get genelTarifindeBilinenBirAlerjenYok;

  /// No description provided for @genelde0Icerir.
  ///
  /// In tr, this message translates to:
  /// **'Genelde {p0} içerir'**
  String genelde0Icerir(Object p0);

  /// No description provided for @bazen0IcerirMutlakaSor.
  ///
  /// In tr, this message translates to:
  /// **'Bazen {p0} içerir, mutlaka sor'**
  String bazen0IcerirMutlakaSor(Object p0);

  /// No description provided for @sectiklerineGeneldeUyar.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiklerine genelde uyar'**
  String get sectiklerineGeneldeUyar;

  /// No description provided for @puanlarinGuvenleKayitli.
  ///
  /// In tr, this message translates to:
  /// **'Puanların güvenle kayıtlı.'**
  String get puanlarinGuvenleKayitli;

  /// No description provided for @interneteBaglanincaPuanlarinKaydedilecek.
  ///
  /// In tr, this message translates to:
  /// **'İnternete bağlanınca puanların kaydedilecek.'**
  String get interneteBaglanincaPuanlarinKaydedilecek;

  /// No description provided for @puanlarim.
  ///
  /// In tr, this message translates to:
  /// **'Puanlarım'**
  String get puanlarim;

  /// No description provided for @puan0Yurudun.
  ///
  /// In tr, this message translates to:
  /// **'puan · {p0} yürüdün'**
  String puan0Yurudun(Object p0);

  /// No description provided for @her10MetreYuruyus1Puan.
  ///
  /// In tr, this message translates to:
  /// **'Her 10 metre yürüyüş 1 puan'**
  String get her10MetreYuruyus1Puan;

  /// No description provided for @ugradiginHerYeniYer0Puan.
  ///
  /// In tr, this message translates to:
  /// **'Uğradığın her yeni yer {p0} puan'**
  String ugradiginHerYeniYer0Puan(Object p0);

  /// No description provided for @uzunOturustanSonraKalkip10Dakika.
  ///
  /// In tr, this message translates to:
  /// **'Uzun oturuştan sonra kalkıp 10 dakika yürüyünce {p0} puan; 2. ve 3. saatte {p1}'**
  String uzunOturustanSonraKalkip10Dakika(Object p0, Object p1);

  /// No description provided for @haberdenSonraki10DakikadaKalkarsan0.
  ///
  /// In tr, this message translates to:
  /// **'Haberden sonraki 10 dakikada kalkarsan {p0} puan daha'**
  String haberdenSonraki10DakikadaKalkarsan0(Object p0);

  /// No description provided for @onerilenYeriSecipOradaGezince0.
  ///
  /// In tr, this message translates to:
  /// **'Önerilen yeri seçip orada gezince {p0} puan'**
  String onerilenYeriSecipOradaGezince0(Object p0);

  /// No description provided for @odullerYakindaPuanlarinMolaDostuYerlerde.
  ///
  /// In tr, this message translates to:
  /// **'Ödüller yakında: puanların MOLA dostu yerlerde hediye ve indirime dönüşecek.'**
  String get odullerYakindaPuanlarinMolaDostuYerlerde;

  /// No description provided for @sonKazandiklarin.
  ///
  /// In tr, this message translates to:
  /// **'Son kazandıkların'**
  String get sonKazandiklarin;

  /// No description provided for @kilon.
  ///
  /// In tr, this message translates to:
  /// **'Kilon'**
  String get kilon;

  /// No description provided for @istegeBagliYalnizBuTelefondaKalir.
  ///
  /// In tr, this message translates to:
  /// **'İsteğe bağlı. Yalnız bu telefonda kalır; boş bırakırsan {p0} kg sayarım.'**
  String istegeBagliYalnizBuTelefondaKalir(Object p0);

  /// No description provided for @temizle.
  ///
  /// In tr, this message translates to:
  /// **'Temizle'**
  String get temizle;

  /// No description provided for @kaydet.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get kaydet;

  /// No description provided for @bugun0YurudunYaklasik1Kalori.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {p0} yürüdün, yaklaşık {p1} kalori yaktın.'**
  String bugun0YurudunYaklasik1Kalori(Object p0, Object p1);

  /// No description provided for @ortalamaBirYuruyuseGoreTahmindir.
  ///
  /// In tr, this message translates to:
  /// **'Ortalama bir yürüyüşe göre tahmindir.'**
  String get ortalamaBirYuruyuseGoreTahmindir;

  /// No description provided for @kilonuGirersenTahminSanaGoreOlur.
  ///
  /// In tr, this message translates to:
  /// **'Kilonu girersen tahmin sana göre olur'**
  String get kilonuGirersenTahminSanaGoreOlur;

  /// No description provided for @kilo0KgDegistir.
  ///
  /// In tr, this message translates to:
  /// **'Kilo: {p0} kg · değiştir'**
  String kilo0KgDegistir(Object p0);

  /// No description provided for @buHafta01Gun.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta {p0}/{p1} gün'**
  String buHafta01Gun(Object p0, Object p1);

  /// No description provided for @enAz2KmYurudugunYa.
  ///
  /// In tr, this message translates to:
  /// **'En az 2 km yürüdüğün ya da bir yer gezdiğin günler sayılır. Hafta pazartesi baştan başlar.'**
  String get enAz2KmYurudugunYa;

  /// No description provided for @buBirDenemeOduluTestDoneminde.
  ///
  /// In tr, this message translates to:
  /// **'Bu bir deneme ödülü; test döneminde bir işletmede karşılığı yok. {p0} puan bakiyenden düşer, kazandığın toplam puan değişmez.'**
  String buBirDenemeOduluTestDoneminde(Object p0);

  /// No description provided for @al.
  ///
  /// In tr, this message translates to:
  /// **'Al'**
  String get al;

  /// No description provided for @kasadaBuKoduGoster.
  ///
  /// In tr, this message translates to:
  /// **'Kasada bu kodu göster'**
  String get kasadaBuKoduGoster;

  /// No description provided for @denemeKoduGercekKasadaQrOlacak.
  ///
  /// In tr, this message translates to:
  /// **'Deneme kodu: gerçek kasada QR olacak.'**
  String get denemeKoduGercekKasadaQrOlacak;

  /// No description provided for @tamam.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get tamam;

  /// No description provided for @puaninBuOduleYetmiyor.
  ///
  /// In tr, this message translates to:
  /// **'Puanın bu ödüle yetmiyor.'**
  String get puaninBuOduleYetmiyor;

  /// No description provided for @odulAlinamadi.
  ///
  /// In tr, this message translates to:
  /// **'Ödül alınamadı.'**
  String get odulAlinamadi;

  /// No description provided for @odullerDeneme.
  ///
  /// In tr, this message translates to:
  /// **'Ödüller (deneme)'**
  String get odullerDeneme;

  /// No description provided for @m0PuanHarcanabilir.
  ///
  /// In tr, this message translates to:
  /// **'{p0} puan harcanabilir'**
  String m0PuanHarcanabilir(Object p0);

  /// No description provided for @denemeDonemindeOdullerDenemedirMolaDostu.
  ///
  /// In tr, this message translates to:
  /// **'Deneme döneminde ödüller denemedir; MOLA dostu yerler katıldıkça gerçek hediye ve indirime dönüşecek.'**
  String get denemeDonemindeOdullerDenemedirMolaDostu;

  /// No description provided for @odullereSuAnUlasilamiyor.
  ///
  /// In tr, this message translates to:
  /// **'Ödüllere şu an ulaşılamıyor.'**
  String get odullereSuAnUlasilamiyor;

  /// No description provided for @m0Puan.
  ///
  /// In tr, this message translates to:
  /// **'{p0} puan'**
  String m0Puan(Object p0);

  /// No description provided for @aldiklarin.
  ///
  /// In tr, this message translates to:
  /// **'Aldıkların'**
  String get aldiklarin;

  /// No description provided for @yilinMolaSi02.
  ///
  /// In tr, this message translates to:
  /// **'Yılın MOLA\'sı: {p0}'**
  String yilinMolaSi02(Object p0);

  /// No description provided for @enCokDolastiginSemt0.
  ///
  /// In tr, this message translates to:
  /// **'En çok dolaştığın semt: {p0}'**
  String enCokDolastiginSemt0(Object p0);

  /// No description provided for @enSevdiginTur0.
  ///
  /// In tr, this message translates to:
  /// **'En sevdiğin tür: {p0}'**
  String enSevdiginTur0(Object p0);

  /// No description provided for @yilinIlkDuragi0.
  ///
  /// In tr, this message translates to:
  /// **'Yılın ilk durağı: {p0}'**
  String yilinIlkDuragi0(Object p0);

  /// No description provided for @sarkiAcilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Şarkı açılamadı.'**
  String get sarkiAcilamadi;

  /// No description provided for @telifBildirimi.
  ///
  /// In tr, this message translates to:
  /// **'Telif bildirimi'**
  String get telifBildirimi;

  /// No description provided for @m0BaskasinaAitBirEserYa.
  ///
  /// In tr, this message translates to:
  /// **'\"{p0}\" başkasına ait bir eser ya da kayıt mı? Bildirimin incelenir; iki bildirimde şarkı inceleme bitene kadar gizlenir.'**
  String m0BaskasinaAitBirEserYa(Object p0);

  /// No description provided for @bildir.
  ///
  /// In tr, this message translates to:
  /// **'Bildir'**
  String get bildir;

  /// No description provided for @bildiriminAlindi.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimin alındı.'**
  String get bildiriminAlindi;

  /// No description provided for @gonderilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Gönderilemedi.'**
  String get gonderilemedi;

  /// No description provided for @tesekkurlerSarkinIncelendiktenSonraOylamayaAcilir.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler. Şarkın incelendikten sonra oylamaya açılır.'**
  String get tesekkurlerSarkinIncelendiktenSonraOylamayaAcilir;

  /// No description provided for @sehrinSarkisi.
  ///
  /// In tr, this message translates to:
  /// **'Şehrin şarkısı'**
  String get sehrinSarkisi;

  /// No description provided for @gezginlerinKendiSarkilariYaDaKendi.
  ///
  /// In tr, this message translates to:
  /// **'Gezginlerin kendi şarkıları ya da kendi seslendirdikleri anonim eserler.'**
  String get gezginlerinKendiSarkilariYaDaKendi;

  /// No description provided for @henuzSarkiYok.
  ///
  /// In tr, this message translates to:
  /// **'Henüz şarkı yok.'**
  String get henuzSarkiYok;

  /// No description provided for @ozgun.
  ///
  /// In tr, this message translates to:
  /// **'özgün'**
  String get ozgun;

  /// No description provided for @anonimKendiSeslendirmesi.
  ///
  /// In tr, this message translates to:
  /// **'anonim, kendi seslendirmesi'**
  String get anonimKendiSeslendirmesi;

  /// No description provided for @oyVer.
  ///
  /// In tr, this message translates to:
  /// **'Oy ver'**
  String get oyVer;

  /// No description provided for @telifBildir.
  ///
  /// In tr, this message translates to:
  /// **'Telif bildir'**
  String get telifBildir;

  /// No description provided for @sarkiniGonder.
  ///
  /// In tr, this message translates to:
  /// **'Şarkını gönder'**
  String get sarkiniGonder;

  /// No description provided for @dosyaEnCok8MbOlabilir.
  ///
  /// In tr, this message translates to:
  /// **'Dosya en çok 8 MB olabilir.'**
  String get dosyaEnCok8MbOlabilir;

  /// No description provided for @addaUygunsuzBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Adda uygunsuz bir söz var.'**
  String get addaUygunsuzBirSozVar;

  /// No description provided for @eserinAdi.
  ///
  /// In tr, this message translates to:
  /// **'Eserin adı'**
  String get eserinAdi;

  /// No description provided for @gorunecekAd.
  ///
  /// In tr, this message translates to:
  /// **'Görünecek ad'**
  String get gorunecekAd;

  /// No description provided for @takmaAdDaOlabilir.
  ///
  /// In tr, this message translates to:
  /// **'Takma ad da olabilir.'**
  String get takmaAdDaOlabilir;

  /// No description provided for @kendiSarkim.
  ///
  /// In tr, this message translates to:
  /// **'Kendi şarkım'**
  String get kendiSarkim;

  /// No description provided for @anonimBirEseriBenSeslendirdim.
  ///
  /// In tr, this message translates to:
  /// **'Anonim bir eseri ben seslendirdim'**
  String get anonimBirEseriBenSeslendirdim;

  /// No description provided for @dosyaSecMp3M4a.
  ///
  /// In tr, this message translates to:
  /// **'Dosya seç (mp3, m4a)'**
  String get dosyaSecMp3M4a;

  /// No description provided for @eserVeKayitBanaAitYa.
  ///
  /// In tr, this message translates to:
  /// **'Eser ve kayıt bana ait ya da eser anonim. Başkasının düzenlemesini, müziğini ya da kaydını kullanmadım.'**
  String get eserVeKayitBanaAitYa;

  /// No description provided for @molaNinBuKaydiUygulamadaUcretsiz.
  ///
  /// In tr, this message translates to:
  /// **'MOLA\'nın bu kaydı uygulamada ücretsiz ve süresiz yayınlamasına izin veriyorum. Telif şikâyeti gelirse kayıt kaldırılabilir.'**
  String get molaNinBuKaydiUygulamadaUcretsiz;

  /// No description provided for @gonder.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get gonder;

  /// No description provided for @anonim.
  ///
  /// In tr, this message translates to:
  /// **'anonim'**
  String get anonim;

  /// No description provided for @m0TelifBildirimiyleGizlendi.
  ///
  /// In tr, this message translates to:
  /// **' · {p0} telif bildirimiyle gizlendi'**
  String m0TelifBildirimiyleGizlendi(Object p0);

  /// No description provided for @reddet.
  ///
  /// In tr, this message translates to:
  /// **'Reddet'**
  String get reddet;

  /// No description provided for @oylamayaAc.
  ///
  /// In tr, this message translates to:
  /// **'Oylamaya aç'**
  String get oylamayaAc;

  /// No description provided for @yoneticiKodu.
  ///
  /// In tr, this message translates to:
  /// **'Yönetici kodu'**
  String get yoneticiKodu;

  /// No description provided for @koduYaz.
  ///
  /// In tr, this message translates to:
  /// **'Kodu yaz'**
  String get koduYaz;

  /// No description provided for @gonder2.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get gonder2;

  /// No description provided for @buTelefonArtikYonetici.
  ///
  /// In tr, this message translates to:
  /// **'Bu telefon artık yönetici.'**
  String get buTelefonArtikYonetici;

  /// No description provided for @kodYanlis.
  ///
  /// In tr, this message translates to:
  /// **'Kod yanlış.'**
  String get kodYanlis;

  /// No description provided for @cokFazlaDenemeOlduBirSaat.
  ///
  /// In tr, this message translates to:
  /// **'Çok fazla deneme oldu; bir saat sonra yeniden dene.'**
  String get cokFazlaDenemeOlduBirSaat;

  /// No description provided for @sunucuyaUlasilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Sunucuya ulaşılamadı.'**
  String get sunucuyaUlasilamadi;

  /// No description provided for @kullanicilaraNotIstegeBagli.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcılara not (isteğe bağlı)'**
  String get kullanicilaraNotIstegeBagli;

  /// No description provided for @onayBekleyenler.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyenler'**
  String get onayBekleyenler;

  /// No description provided for @fotograflar.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraflar'**
  String get fotograflar;

  /// No description provided for @listeAlinamadi.
  ///
  /// In tr, this message translates to:
  /// **'Liste alınamadı.'**
  String get listeAlinamadi;

  /// No description provided for @onayBekleyenFotografYok.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyen fotoğraf yok.'**
  String get onayBekleyenFotografYok;

  /// No description provided for @sesler.
  ///
  /// In tr, this message translates to:
  /// **'Sesler'**
  String get sesler;

  /// No description provided for @onayBekleyenSesYok.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyen ses yok.'**
  String get onayBekleyenSesYok;

  /// No description provided for @sarkilar.
  ///
  /// In tr, this message translates to:
  /// **'Şarkılar'**
  String get sarkilar;

  /// No description provided for @onayBekleyenSarkiYok.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyen şarkı yok.'**
  String get onayBekleyenSarkiYok;

  /// No description provided for @gecenOneriler.
  ///
  /// In tr, this message translates to:
  /// **'Geçen öneriler'**
  String get gecenOneriler;

  /// No description provided for @kararBekleyenOneriYok.
  ///
  /// In tr, this message translates to:
  /// **'Karar bekleyen öneri yok.'**
  String get kararBekleyenOneriYok;

  /// No description provided for @yapiliyor.
  ///
  /// In tr, this message translates to:
  /// **'Yapılıyor'**
  String get yapiliyor;

  /// No description provided for @yapildi.
  ///
  /// In tr, this message translates to:
  /// **'Yapıldı'**
  String get yapildi;

  /// No description provided for @yapilmayacak.
  ///
  /// In tr, this message translates to:
  /// **'Yapılmayacak'**
  String get yapilmayacak;

  /// No description provided for @gizle.
  ///
  /// In tr, this message translates to:
  /// **'Gizle'**
  String get gizle;

  /// No description provided for @yerelAnlatimYerleri.
  ///
  /// In tr, this message translates to:
  /// **'Yerel anlatım yerleri'**
  String get yerelAnlatimYerleri;

  /// No description provided for @onayBekleyenYerYok.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyen yer yok.'**
  String get onayBekleyenYerYok;

  /// No description provided for @kaydedilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Kaydedilemedi.'**
  String get kaydedilemedi;

  /// No description provided for @onayla.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get onayla;

  /// No description provided for @yerBelirtilmemis.
  ///
  /// In tr, this message translates to:
  /// **'Yer belirtilmemiş'**
  String get yerBelirtilmemis;

  /// No description provided for @buBildirimBirYereBagliDegil.
  ///
  /// In tr, this message translates to:
  /// **'Bu bildirim bir yere bağlı değil; yalnız reddedilebilir.'**
  String get buBildirimBirYereBagliDegil;

  /// No description provided for @henuzGezginFotografiYokYukaridakiFotograf.
  ///
  /// In tr, this message translates to:
  /// **'Henüz gezgin fotoğrafı yok. Yukarıdan ekleyebilirsin; onaylanınca burada görünür, en çok teşekkür alan gelecek ay boyunca bu yerin kapağı olur.'**
  String get henuzGezginFotografiYokYukaridakiFotograf;

  /// No description provided for @ayinEnCokTesekkurAlanFotografi.
  ///
  /// In tr, this message translates to:
  /// **'Ayın en çok teşekkür alan fotoğrafı gelecek ay boyunca bu yerin kapağı olur, sahibi 100 puan kazanır.'**
  String get ayinEnCokTesekkurAlanFotografi;

  /// No description provided for @burayaUgrayincaFotograflaraTesekkurEdebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'Buraya uğrayınca fotoğraflara teşekkür edebilirsin.'**
  String get burayaUgrayincaFotograflaraTesekkurEdebilirsin;

  /// No description provided for @ayinKapagiGezginFotografi.
  ///
  /// In tr, this message translates to:
  /// **'Ayın kapağı · gezgin fotoğrafı'**
  String get ayinKapagiGezginFotografi;

  /// No description provided for @m500MetreCevrendeVeUgradiginYerlerde.
  ///
  /// In tr, this message translates to:
  /// **'500 metre çevrende ve uğradığın yerlerde henüz onaylı gezgin fotoğrafı yok. Bir yerin sayfasındaki \"Fotoğraf\" ile ekleyebilirsin; onaylanınca burada oylanır. Ayın en çok teşekkür alanı gelecek ay boyunca o yerin kapağı olur, sahibi 100 puan kazanır.'**
  String get m500MetreCevrendeVeUgradiginYerlerde;

  /// No description provided for @buSehirdeHenuzOnayliGezginFotografi.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde henüz onaylı gezgin fotoğrafı yok. Bir yerin sayfasındaki \"Fotoğraf\" ile ekleyebilirsin; onaylanınca burada oylanır. Ayın en çok teşekkür alanı gelecek ay boyunca o yerin kapağı olur, sahibi 100 puan kazanır.'**
  String get buSehirdeHenuzOnayliGezginFotografi;

  /// No description provided for @m500MetreCevrendekiVeUgradiginYerler.
  ///
  /// In tr, this message translates to:
  /// **'500 metre çevrendeki ve uğradığın yerler'**
  String get m500MetreCevrendekiVeUgradiginYerler;

  /// No description provided for @begendiginFotografaTesekkurEtAyinEn.
  ///
  /// In tr, this message translates to:
  /// **'Beğendiğin fotoğrafa teşekkür et. Ayın en çok teşekkür alan fotoğrafı gelecek ay boyunca o yerin kapağı olur, sahibi 100 puan kazanır.'**
  String get begendiginFotografaTesekkurEtAyinEn;

  /// No description provided for @buYereUgrayincaYaDaYakinindayken.
  ///
  /// In tr, this message translates to:
  /// **'Bu yere uğrayınca ya da yakınındayken fotoğraflarına teşekkür edebilirsin.'**
  String get buYereUgrayincaYaDaYakinindayken;

  /// No description provided for @yuruVeKesfet.
  ///
  /// In tr, this message translates to:
  /// **'Yürü ve keşfet'**
  String get yuruVeKesfet;

  /// No description provided for @molaCevrendekiTarihiVeKulturelYerleri.
  ///
  /// In tr, this message translates to:
  /// **'MOLA çevrendeki tarihî ve kültürel yerleri, hikâyesi olan esnafı haritada gösterir. Gerisini ekrana değil şehre bakarak, yürüyerek keşfedersin.'**
  String get molaCevrendekiTarihiVeKulturelYerleri;

  /// No description provided for @konumunCevrendekiYerleriBulmakVeYuruyusunu.
  ///
  /// In tr, this message translates to:
  /// **'Konumun çevrendeki yerleri bulmak ve yürüyüşünü puana çevirmek için telefonda kullanılır. Hava ve adres aramada yaklaşık konumun, yol tarifinde rotanın iki ucu ilgili servise gider; ayrıntısı menüdeki Gizlilik\'te.'**
  String get konumunCevrendekiYerleriBulmakVeYuruyusunu;

  /// No description provided for @herYerinBirHikayesiVarDinle.
  ///
  /// In tr, this message translates to:
  /// **'Her yerin bir hikâyesi var. Dinle\'ye dokun, telefonu cebine koy ve etrafına bak; sen durdurana kadar anlatmaya devam eder.'**
  String get herYerinBirHikayesiVarDinle;

  /// No description provided for @molaVer.
  ///
  /// In tr, this message translates to:
  /// **'Mola ver'**
  String get molaVer;

  /// No description provided for @yurudukceVeYeniYerlerKesfettikcePuan.
  ///
  /// In tr, this message translates to:
  /// **'Yürüdükçe ve yeni yerler keşfettikçe puan toplarsın. Puanların ileride MOLA dostu yerlerde hediye ve indirime dönüşecek.'**
  String get yurudukceVeYeniYerlerKesfettikcePuan;

  /// No description provided for @bildirimlerBirYereYaklastigindaYaDa.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler, bir yere yaklaştığında ya da uzun süre oturduğunda haber vermek için; gün içinde az gelir.'**
  String get bildirimlerBirYereYaklastigindaYaDa;

  /// No description provided for @gec.
  ///
  /// In tr, this message translates to:
  /// **'Geç'**
  String get gec;

  /// No description provided for @kesfetmeyeBasla.
  ///
  /// In tr, this message translates to:
  /// **'Keşfetmeye başla'**
  String get kesfetmeyeBasla;

  /// No description provided for @ileri.
  ///
  /// In tr, this message translates to:
  /// **'İleri'**
  String get ileri;

  /// No description provided for @tahmisKahvesiNe50MKaldi.
  ///
  /// In tr, this message translates to:
  /// **'Tahmis Kahvesi\'ne 50 m kaldı'**
  String get tahmisKahvesiNe50MKaldi;

  /// No description provided for @kesifPuani.
  ///
  /// In tr, this message translates to:
  /// **'keşif puanı'**
  String get kesifPuani;

  /// No description provided for @ayrintilar.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıntılar'**
  String get ayrintilar;

  /// No description provided for @birazDinlen.
  ///
  /// In tr, this message translates to:
  /// **'Biraz dinlen'**
  String get birazDinlen;

  /// No description provided for @yurumeMesafesindeIcerideDinlenebileceginYerler.
  ///
  /// In tr, this message translates to:
  /// **'Yürüme mesafesinde içeride dinlenebileceğin yerler'**
  String get yurumeMesafesindeIcerideDinlenebileceginYerler;

  /// No description provided for @suAn.
  ///
  /// In tr, this message translates to:
  /// **'Şu an'**
  String get suAn;

  /// No description provided for @havaTahminineSuAnUlasilamiyorInternet.
  ///
  /// In tr, this message translates to:
  /// **'Hava tahminine şu an ulaşılamıyor. İnternet gelince bu sayfayı yeniden açtığında güncellenir.'**
  String get havaTahminineSuAnUlasilamiyorInternet;

  /// No description provided for @kaynakOpenMeteo.
  ///
  /// In tr, this message translates to:
  /// **'Kaynak: Open-Meteo'**
  String get kaynakOpenMeteo;

  /// No description provided for @m0HenuzMuhurYok.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: henüz mühür yok'**
  String m0HenuzMuhurYok(Object p0);

  /// No description provided for @m0AltinMuhurHikayesiYerindeDinlendi.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: altın mühür, hikâyesi yerinde dinlendi'**
  String m0AltinMuhurHikayesiYerindeDinlendi(Object p0);

  /// No description provided for @m0Muhur.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: mühür'**
  String m0Muhur(Object p0);

  /// No description provided for @mikrofonIzniVerilmedi.
  ///
  /// In tr, this message translates to:
  /// **'Mikrofon izni verilmedi.'**
  String get mikrofonIzniVerilmedi;

  /// No description provided for @kayitCokKisaOldu.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt çok kısa oldu.'**
  String get kayitCokKisaOldu;

  /// No description provided for @tesekkurlerSesIncelendiktenSonraYerinSayfasinda.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler. Ses incelendikten sonra yerin sayfasında ve Akış\'ta yayınlanır.'**
  String get tesekkurlerSesIncelendiktenSonraYerinSayfasinda;

  /// No description provided for @m0KendiSesinleAnlat.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: kendi sesinle anlat'**
  String m0KendiSesinleAnlat(Object p0);

  /// No description provided for @buraninHikayesiniYaDaSeninBildigini.
  ///
  /// In tr, this message translates to:
  /// **'Buranın hikâyesini ya da senin bildiğini anlat; en çok 2 dakika. MOLA ekibi inceler; sorun yoksa anlatımın MOLA\'ya eklenir, yerin sayfasında ve Akış\'ta dinlenir, 100 puan kazanırsın. Kayıtta kendi adını, adresini ya da başka birinin bilgisini söyleme.'**
  String get buraninHikayesiniYaDaSeninBildigini;

  /// No description provided for @kaydiBaslat.
  ///
  /// In tr, this message translates to:
  /// **'Kaydı başlat'**
  String get kaydiBaslat;

  /// No description provided for @yenidenKaydet.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden kaydet'**
  String get yenidenKaydet;

  /// No description provided for @sesBenimMolaNinBuKaydi.
  ///
  /// In tr, this message translates to:
  /// **'Ses benim. MOLA\'nın bu kaydı yerin sayfasında ve Akış\'ta yayınlamasına izin veriyorum.'**
  String get sesBenimMolaNinBuKaydi;

  /// No description provided for @gezginlerinSesinden.
  ///
  /// In tr, this message translates to:
  /// **'Gezginlerin sesinden'**
  String get gezginlerinSesinden;

  /// No description provided for @anlatim0.
  ///
  /// In tr, this message translates to:
  /// **'Anlatım {p0}'**
  String anlatim0(Object p0);

  /// No description provided for @buYeriKendiSesinleAnlat.
  ///
  /// In tr, this message translates to:
  /// **'Bu yeri kendi sesinle anlat'**
  String get buYeriKendiSesinleAnlat;

  /// No description provided for @sesAcilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Ses açılamadı.'**
  String get sesAcilamadi;

  /// No description provided for @sevdiklerimde.
  ///
  /// In tr, this message translates to:
  /// **'Sevdiklerimde'**
  String get sevdiklerimde;

  /// No description provided for @sevdiklerimeEkle.
  ///
  /// In tr, this message translates to:
  /// **'Sevdiklerime ekle'**
  String get sevdiklerimeEkle;

  /// No description provided for @gideceklerimde.
  ///
  /// In tr, this message translates to:
  /// **'Gideceklerimde'**
  String get gideceklerimde;

  /// No description provided for @gitmekIstiyorum.
  ///
  /// In tr, this message translates to:
  /// **'Gitmek istiyorum'**
  String get gitmekIstiyorum;

  /// No description provided for @haritadaGor.
  ///
  /// In tr, this message translates to:
  /// **'Haritada gör'**
  String get haritadaGor;

  /// No description provided for @dahaFazla.
  ///
  /// In tr, this message translates to:
  /// **'Daha fazla'**
  String get dahaFazla;

  /// No description provided for @ugradinGeriAl.
  ///
  /// In tr, this message translates to:
  /// **'Uğradın · geri al'**
  String get ugradinGeriAl;

  /// No description provided for @ugradim.
  ///
  /// In tr, this message translates to:
  /// **'Uğradım'**
  String get ugradim;

  /// No description provided for @gitmekIstemiyorum.
  ///
  /// In tr, this message translates to:
  /// **'Gitmek istemiyorum'**
  String get gitmekIstemiyorum;

  /// No description provided for @rotamda.
  ///
  /// In tr, this message translates to:
  /// **'Rotamda'**
  String get rotamda;

  /// No description provided for @rotamaEkle.
  ///
  /// In tr, this message translates to:
  /// **'Rotama ekle'**
  String get rotamaEkle;

  /// No description provided for @kapali.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get kapali;

  /// No description provided for @acik.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get acik;

  /// No description provided for @acikKapanis0.
  ///
  /// In tr, this message translates to:
  /// **'Açık · kapanış {p0}'**
  String acikKapanis0(Object p0);

  /// No description provided for @kapanmakUzere.
  ///
  /// In tr, this message translates to:
  /// **'Kapanmak üzere'**
  String get kapanmakUzere;

  /// No description provided for @buradasin.
  ///
  /// In tr, this message translates to:
  /// **'Buradasın'**
  String get buradasin;

  /// No description provided for @m01Dk.
  ///
  /// In tr, this message translates to:
  /// **'{p0} · {p1} dk'**
  String m01Dk(Object p0, Object p1);

  /// No description provided for @m0DkGezi.
  ///
  /// In tr, this message translates to:
  /// **'~{p0} dk gezi'**
  String m0DkGezi(Object p0);

  /// No description provided for @saatBilgisiHenuzYokGidersenKapidaki.
  ///
  /// In tr, this message translates to:
  /// **'Saat bilgisi henüz yok. Gidersen kapıdaki saatleri bize bildir.'**
  String get saatBilgisiHenuzYokGidersenKapidaki;

  /// No description provided for @kapisiGosteriSaatlerineGoreAcilirProgramina.
  ///
  /// In tr, this message translates to:
  /// **'Kapısı gösteri saatlerine göre açılır; programına bak.'**
  String get kapisiGosteriSaatlerineGoreAcilirProgramina;

  /// No description provided for @saatler01.
  ///
  /// In tr, this message translates to:
  /// **'Saatler: {p0}, {p1}'**
  String saatler01(Object p0, Object p1);

  /// No description provided for @yaklasik0DkGezilirTahmini.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşık {p0} dk gezilir (tahmini)'**
  String yaklasik0DkGezilirTahmini(Object p0);

  /// No description provided for @yaklasik0DkGezilir2.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşık {p0} dk gezilir'**
  String yaklasik0DkGezilir2(Object p0);

  /// No description provided for @henuzDogrulanmadi.
  ///
  /// In tr, this message translates to:
  /// **'Henüz doğrulanmadı: '**
  String get henuzDogrulanmadi;

  /// No description provided for @acilisSaatleri.
  ///
  /// In tr, this message translates to:
  /// **'açılış saatleri'**
  String get acilisSaatleri;

  /// No description provided for @ucret.
  ///
  /// In tr, this message translates to:
  /// **'ücret'**
  String get ucret;

  /// No description provided for @erisim2.
  ///
  /// In tr, this message translates to:
  /// **'erişim'**
  String get erisim2;

  /// No description provided for @saatiBilinmeyenYerlerBuFiltredeGosterilmiyor.
  ///
  /// In tr, this message translates to:
  /// **'Saati bilinmeyen yerler bu filtrede gösterilmiyor.'**
  String get saatiBilinmeyenYerlerBuFiltredeGosterilmiyor;

  /// No description provided for @suAnOlmadiInternetiniKontrolEdip.
  ///
  /// In tr, this message translates to:
  /// **'Şu an olmadı, internetini kontrol edip yeniden dene.'**
  String get suAnOlmadiInternetiniKontrolEdip;

  /// No description provided for @m0RotaniTamamladinAfiyetleKeyifle.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: rotanı tamamladın. Afiyetle, keyifle.'**
  String m0RotaniTamamladinAfiyetleKeyifle(Object p0);

  /// No description provided for @m0TamamSiradakiDurak1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} tamam. Sıradaki durak: {p1}.'**
  String m0TamamSiradakiDurak1(Object p0, Object p1);

  /// No description provided for @varmakUzeresin01.
  ///
  /// In tr, this message translates to:
  /// **'Varmak üzeresin: {p0}. {p1}'**
  String varmakUzeresin01(Object p0, Object p1);

  /// No description provided for @haritaUygulamasiAcilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Harita uygulaması açılamadı.'**
  String get haritaUygulamasiAcilamadi;

  /// No description provided for @yereBak.
  ///
  /// In tr, this message translates to:
  /// **'Yere bak'**
  String get yereBak;

  /// No description provided for @m0YanindasinHikayesiniDinlemekIsterMisin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yanındasın. Hikâyesini dinlemek ister misin?'**
  String m0YanindasinHikayesiniDinlemekIsterMisin(Object p0);

  /// No description provided for @haritaYerleriListeOlarakDinlemekIcin.
  ///
  /// In tr, this message translates to:
  /// **'Harita. Yerleri liste olarak dinlemek için Yakındaki yerler düğmesini kullan.'**
  String get haritaYerleriListeOlarakDinlemekIcin;

  /// No description provided for @bulundugunYer.
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğun yer'**
  String get bulundugunYer;

  /// No description provided for @aradiginAdres.
  ///
  /// In tr, this message translates to:
  /// **'Aradığın adres'**
  String get aradiginAdres;

  /// No description provided for @sectiginNokta.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin nokta'**
  String get sectiginNokta;

  /// No description provided for @birYerAra.
  ///
  /// In tr, this message translates to:
  /// **'Bir yer ara'**
  String get birYerAra;

  /// No description provided for @birYerYaDaAdresAra.
  ///
  /// In tr, this message translates to:
  /// **'Bir yer ya da adres ara'**
  String get birYerYaDaAdresAra;

  /// No description provided for @aramayiKapat.
  ///
  /// In tr, this message translates to:
  /// **'Aramayı kapat'**
  String get aramayiKapat;

  /// No description provided for @aramayiTemizle.
  ///
  /// In tr, this message translates to:
  /// **'Aramayı temizle'**
  String get aramayiTemizle;

  /// No description provided for @molaYeri.
  ///
  /// In tr, this message translates to:
  /// **'MOLA yeri'**
  String get molaYeri;

  /// No description provided for @molaYeri0.
  ///
  /// In tr, this message translates to:
  /// **'MOLA yeri · {p0}'**
  String molaYeri0(Object p0);

  /// No description provided for @takipDurduSurdur.
  ///
  /// In tr, this message translates to:
  /// **'Takip durdu · Sürdür'**
  String get takipDurduSurdur;

  /// No description provided for @sectiginNokta2.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin nokta'**
  String get sectiginNokta2;

  /// No description provided for @cevrem.
  ///
  /// In tr, this message translates to:
  /// **'Çevrem'**
  String get cevrem;

  /// No description provided for @kategori.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get kategori;

  /// No description provided for @m0Filtre.
  ///
  /// In tr, this message translates to:
  /// **'{p0} filtre'**
  String m0Filtre(Object p0);

  /// No description provided for @eksikYeriNisangahinAltinaGetir.
  ///
  /// In tr, this message translates to:
  /// **'Eksik yeri nişangâhın altına getir.'**
  String get eksikYeriNisangahinAltinaGetir;

  /// No description provided for @haritayiKaydirNisangahiIstediginYereGetir.
  ///
  /// In tr, this message translates to:
  /// **'Haritayı kaydır, nişangâhı istediğin yere getir.'**
  String get haritayiKaydirNisangahiIstediginYereGetir;

  /// No description provided for @burasi.
  ///
  /// In tr, this message translates to:
  /// **'Burası'**
  String get burasi;

  /// No description provided for @burayiSec.
  ///
  /// In tr, this message translates to:
  /// **'Burayı seç'**
  String get burayiSec;

  /// No description provided for @buBolgeninYerleriHazirlaniyor.
  ///
  /// In tr, this message translates to:
  /// **'Bu bölgenin yerleri hazırlanıyor.'**
  String get buBolgeninYerleriHazirlaniyor;

  /// No description provided for @m0CevrendeSimdilikBirYerYok.
  ///
  /// In tr, this message translates to:
  /// **'{p0} çevrende şimdilik bir yer yok. Mesafeyi açabilirsin.'**
  String m0CevrendeSimdilikBirYerYok(Object p0);

  /// No description provided for @cevrendeSimdilikBirMolaYeriYok.
  ///
  /// In tr, this message translates to:
  /// **'Çevrende şimdilik bir MOLA yeri yok.'**
  String get cevrendeSimdilikBirMolaYeriYok;

  /// No description provided for @gozAt.
  ///
  /// In tr, this message translates to:
  /// **'Göz at'**
  String get gozAt;

  /// No description provided for @m0YerlerineUzaktanBakiyorsunKonumDugmesi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yerlerine uzaktan bakıyorsun. Konum düğmesi seni kendi çevrene döndürür.'**
  String m0YerlerineUzaktanBakiyorsunKonumDugmesi(Object p0);

  /// No description provided for @uzaktanBakiyorsun.
  ///
  /// In tr, this message translates to:
  /// **'Uzaktan bakıyorsun'**
  String get uzaktanBakiyorsun;

  /// No description provided for @konumAraniyor.
  ///
  /// In tr, this message translates to:
  /// **'Konum aranıyor'**
  String get konumAraniyor;

  /// No description provided for @konumYok.
  ///
  /// In tr, this message translates to:
  /// **'Konum yok'**
  String get konumYok;

  /// No description provided for @ac2.
  ///
  /// In tr, this message translates to:
  /// **'Aç'**
  String get ac2;

  /// No description provided for @izinVer.
  ///
  /// In tr, this message translates to:
  /// **'İzin ver'**
  String get izinVer;

  /// No description provided for @tekrarDene.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar dene'**
  String get tekrarDene;

  /// No description provided for @beniIzle.
  ///
  /// In tr, this message translates to:
  /// **'Beni izle'**
  String get beniIzle;

  /// No description provided for @konumumaDon.
  ///
  /// In tr, this message translates to:
  /// **'Konumuma dön'**
  String get konumumaDon;

  /// No description provided for @rotamDurak01.
  ///
  /// In tr, this message translates to:
  /// **'Rotam · durak {p0}/{p1}'**
  String rotamDurak01(Object p0, Object p1);

  /// No description provided for @kvkkAydinlatmaMetni.
  ///
  /// In tr, this message translates to:
  /// **'KVKK aydınlatma metni'**
  String get kvkkAydinlatmaMetni;

  /// No description provided for @simdi.
  ///
  /// In tr, this message translates to:
  /// **'şimdi'**
  String get simdi;

  /// No description provided for @m0DkOnce.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk önce'**
  String m0DkOnce(Object p0);

  /// No description provided for @m0SaOnce.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sa önce'**
  String m0SaOnce(Object p0);

  /// No description provided for @m0GunOnce.
  ///
  /// In tr, this message translates to:
  /// **'{p0} gün önce'**
  String m0GunOnce(Object p0);

  /// No description provided for @ikiNotArasindaBirDakikaOlmali.
  ///
  /// In tr, this message translates to:
  /// **'İki not arasında bir dakika olmalı.'**
  String get ikiNotArasindaBirDakikaOlmali;

  /// No description provided for @nottaUygunOlmayanBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Notta uygun olmayan bir söz var.'**
  String get nottaUygunOlmayanBirSozVar;

  /// No description provided for @notGonderilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Not gönderilemedi.'**
  String get notGonderilemedi;

  /// No description provided for @suAnOlmadiBirazSonraDene.
  ///
  /// In tr, this message translates to:
  /// **'Şu an olmadı, biraz sonra dene.'**
  String get suAnOlmadiBirazSonraDene;

  /// No description provided for @notBirakmakIcinBuSehirdeOlman.
  ///
  /// In tr, this message translates to:
  /// **'Not bırakmak için bu şehirde olman ve konumunun açık olması gerekir. Notları yine de okuyabilirsin.'**
  String get notBirakmakIcinBuSehirdeOlman;

  /// No description provided for @merhabaGezginBuradaSuAnNe.
  ///
  /// In tr, this message translates to:
  /// **'Merhaba gezgin, burada şu an ne oluyor?'**
  String get merhabaGezginBuradaSuAnNe;

  /// No description provided for @kisaBirNotYazCevredekilerGorsun.
  ///
  /// In tr, this message translates to:
  /// **'Kısa bir not yaz, çevredekiler görsün'**
  String get kisaBirNotYazCevredekilerGorsun;

  /// No description provided for @tamKonumunGosterilmezYalnizYerinAdi.
  ///
  /// In tr, this message translates to:
  /// **'Tam konumun gösterilmez, yalnız yerin adı görünür. Notlar en fazla 3 gün kalır. Yorum yok; Teşekkür ya da Doğru değil.'**
  String get tamKonumunGosterilmezYalnizYerinAdi;

  /// No description provided for @notlarSuAnYuklenemedi.
  ///
  /// In tr, this message translates to:
  /// **'Notlar şu an yüklenemedi.'**
  String get notlarSuAnYuklenemedi;

  /// No description provided for @buSehirdeSonUcGundeNot.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde son üç günde not yok. İlk notu sen bırak.'**
  String get buSehirdeSonUcGundeNot;

  /// No description provided for @gezginlerArtikDogruOlmadiginiSoyluyor.
  ///
  /// In tr, this message translates to:
  /// **'Gezginler artık doğru olmadığını söylüyor.'**
  String get gezginlerArtikDogruOlmadiginiSoyluyor;

  /// No description provided for @tesekkur0.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkür {p0}'**
  String tesekkur0(Object p0);

  /// No description provided for @tesekkur.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkür'**
  String get tesekkur;

  /// No description provided for @dogruDegil.
  ///
  /// In tr, this message translates to:
  /// **'Doğru değil'**
  String get dogruDegil;

  /// No description provided for @seninNotun0Tesekkur.
  ///
  /// In tr, this message translates to:
  /// **'Senin notun · {p0} teşekkür'**
  String seninNotun0Tesekkur(Object p0);

  /// No description provided for @seninNotun.
  ///
  /// In tr, this message translates to:
  /// **'Senin notun'**
  String get seninNotun;

  /// No description provided for @kucult.
  ///
  /// In tr, this message translates to:
  /// **'Küçült'**
  String get kucult;

  /// No description provided for @oZaman0.
  ///
  /// In tr, this message translates to:
  /// **'O zaman · {p0}'**
  String oZaman0(Object p0);

  /// No description provided for @oZaman.
  ///
  /// In tr, this message translates to:
  /// **'O zaman'**
  String get oZaman;

  /// No description provided for @simdi2.
  ///
  /// In tr, this message translates to:
  /// **'Şimdi'**
  String get simdi2;

  /// No description provided for @m0Yuzde1OZaman.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: yüzde {p1} o zaman'**
  String m0Yuzde1OZaman(Object p0, Object p1);

  /// No description provided for @gezginNotu.
  ///
  /// In tr, this message translates to:
  /// **'Gezgin notu'**
  String get gezginNotu;

  /// No description provided for @buYerinSarkisi.
  ///
  /// In tr, this message translates to:
  /// **'Bu yerin şarkısı'**
  String get buYerinSarkisi;

  /// No description provided for @menu.
  ///
  /// In tr, this message translates to:
  /// **'Menü'**
  String get menu;

  /// No description provided for @hava0DereceHissediliyorYuruyus1.
  ///
  /// In tr, this message translates to:
  /// **'Hava {p0} derece hissediliyor. Yürüyüş {p1}, bisiklet {p2}, keşif {p3}.'**
  String hava0DereceHissediliyorYuruyus1(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
  );

  /// No description provided for @m0Uzakta.
  ///
  /// In tr, this message translates to:
  /// **'{p0} uzakta'**
  String m0Uzakta(Object p0);

  /// No description provided for @suAnKapali2.
  ///
  /// In tr, this message translates to:
  /// **'şu an kapalı'**
  String get suAnKapali2;

  /// No description provided for @ugradin.
  ///
  /// In tr, this message translates to:
  /// **'uğradın'**
  String get ugradin;

  /// No description provided for @yaklasik0Dk.
  ///
  /// In tr, this message translates to:
  /// **'yaklaşık {p0} dk'**
  String yaklasik0Dk(Object p0);

  /// No description provided for @yaklasik0Sa.
  ///
  /// In tr, this message translates to:
  /// **'yaklaşık {p0} sa'**
  String yaklasik0Sa(Object p0);

  /// No description provided for @yaklasik0Sa1Dk.
  ///
  /// In tr, this message translates to:
  /// **'yaklaşık {p0} sa {p1} dk'**
  String yaklasik0Sa1Dk(Object p0, Object p1);

  /// No description provided for @m0RotalarimAEklendiVeRotam.
  ///
  /// In tr, this message translates to:
  /// **'\"{p0}\" Rotalarım\'a eklendi ve Rotam oldu.'**
  String m0RotalarimAEklendiVeRotam(Object p0);

  /// No description provided for @sehrinNabzi0.
  ///
  /// In tr, this message translates to:
  /// **'Şehrin nabzı · {p0}'**
  String sehrinNabzi0(Object p0);

  /// No description provided for @rota.
  ///
  /// In tr, this message translates to:
  /// **'Rota'**
  String get rota;

  /// No description provided for @yuruyus3.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş'**
  String get yuruyus3;

  /// No description provided for @anlatim.
  ///
  /// In tr, this message translates to:
  /// **'Anlatım'**
  String get anlatim;

  /// No description provided for @fotograf.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf'**
  String get fotograf;

  /// No description provided for @sarki.
  ///
  /// In tr, this message translates to:
  /// **'Şarkı'**
  String get sarki;

  /// No description provided for @oneri.
  ///
  /// In tr, this message translates to:
  /// **'Öneri'**
  String get oneri;

  /// No description provided for @molaIcinAklinaGelenBirFikri.
  ///
  /// In tr, this message translates to:
  /// **'MOLA için aklına gelen bir fikri öner; diğer gezginler oylasın.'**
  String get molaIcinAklinaGelenBirFikri;

  /// No description provided for @oneriKutusuMolaIcinOnerOyla.
  ///
  /// In tr, this message translates to:
  /// **'Öneri kutusu: MOLA için öner, oyla'**
  String get oneriKutusuMolaIcinOnerOyla;

  /// No description provided for @hosGeldinBuSehirdeSeni0.
  ///
  /// In tr, this message translates to:
  /// **'Hoş geldin. Bu şehirde seni {p0} yer bekliyor.'**
  String hosGeldinBuSehirdeSeni0(Object p0);

  /// No description provided for @tekrarHosGeldinBuSehirde0.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar hoş geldin. Bu şehirde {p0} yere uğradın.'**
  String tekrarHosGeldinBuSehirde0(Object p0);

  /// No description provided for @molaNinRotalari.
  ///
  /// In tr, this message translates to:
  /// **'MOLA\'nın rotaları'**
  String get molaNinRotalari;

  /// No description provided for @kaydir.
  ///
  /// In tr, this message translates to:
  /// **'kaydır →'**
  String get kaydir;

  /// No description provided for @m0DamgaDefterimMola1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} damga defterim (MOLA)\n{p1}'**
  String m0DamgaDefterimMola1(Object p0, Object p1);

  /// No description provided for @damgaDefterin.
  ///
  /// In tr, this message translates to:
  /// **'Damga defterin'**
  String get damgaDefterin;

  /// No description provided for @m01Set.
  ///
  /// In tr, this message translates to:
  /// **'{p0} / {p1} set'**
  String m01Set(Object p0, Object p1);

  /// No description provided for @birSimgeyeDokunSetAcilsinUgradigin.
  ///
  /// In tr, this message translates to:
  /// **'Bir simgeye dokun, set açılsın. Uğradığın her yer bir damga.'**
  String get birSimgeyeDokunSetAcilsinUgradigin;

  /// No description provided for @birSimgeyeDokunSetAcilsinTamamladigin.
  ///
  /// In tr, this message translates to:
  /// **'Bir simgeye dokun, set açılsın. Tamamladığın her set 200 puan.'**
  String get birSimgeyeDokunSetAcilsinTamamladigin;

  /// No description provided for @m01Damgadan2.
  ///
  /// In tr, this message translates to:
  /// **'{p0}: {p1} damgadan {p2}'**
  String m01Damgadan2(Object p0, Object p1, Object p2);

  /// No description provided for @tamamlandi.
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı'**
  String get tamamlandi;

  /// No description provided for @tarihi.
  ///
  /// In tr, this message translates to:
  /// **'tarihî'**
  String get tarihi;

  /// No description provided for @muze.
  ///
  /// In tr, this message translates to:
  /// **'müze'**
  String get muze;

  /// No description provided for @lezzet.
  ///
  /// In tr, this message translates to:
  /// **'lezzet'**
  String get lezzet;

  /// No description provided for @doga.
  ///
  /// In tr, this message translates to:
  /// **'doğa'**
  String get doga;

  /// No description provided for @seyir.
  ///
  /// In tr, this message translates to:
  /// **'seyir'**
  String get seyir;

  /// No description provided for @sahne.
  ///
  /// In tr, this message translates to:
  /// **'sahne'**
  String get sahne;

  /// No description provided for @carsi.
  ///
  /// In tr, this message translates to:
  /// **'çarşı'**
  String get carsi;

  /// No description provided for @zanaat.
  ///
  /// In tr, this message translates to:
  /// **'zanaat'**
  String get zanaat;

  /// No description provided for @yer.
  ///
  /// In tr, this message translates to:
  /// **'yer'**
  String get yer;

  /// No description provided for @suAnKapaliDurak0.
  ///
  /// In tr, this message translates to:
  /// **'Şu an kapalı durak: {p0}'**
  String suAnKapaliDurak0(Object p0);

  /// No description provided for @rotamaAl.
  ///
  /// In tr, this message translates to:
  /// **'Rotama al'**
  String get rotamaAl;

  /// No description provided for @m0YerDahaSeniBekliyor.
  ///
  /// In tr, this message translates to:
  /// **'+{p0} yer daha seni bekliyor'**
  String m0YerDahaSeniBekliyor(Object p0);

  /// No description provided for @indiriliyor0.
  ///
  /// In tr, this message translates to:
  /// **'İndiriliyor… %{p0}'**
  String indiriliyor0(Object p0);

  /// No description provided for @indirmeYarimKaldiBaglantiniKontrolEdip.
  ///
  /// In tr, this message translates to:
  /// **'İndirme yarım kaldı; bağlantını kontrol edip yeniden dene.'**
  String get indirmeYarimKaldiBaglantiniKontrolEdip;

  /// No description provided for @cevrimdisiHaritaInternetsizYerlerIcinTelefona.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimdışı harita: internetsiz yerler için telefona indir'**
  String get cevrimdisiHaritaInternetsizYerlerIcinTelefona;

  /// No description provided for @sil.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get sil;

  /// No description provided for @indir.
  ///
  /// In tr, this message translates to:
  /// **'İndir'**
  String get indir;

  /// No description provided for @buSehirdeHenuzBirYerGezmedin.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde henüz bir yer gezmedin; gezdiğin yerler burada birikir.'**
  String get buSehirdeHenuzBirYerGezmedin;

  /// No description provided for @m0Yerin1TanesiniGezdin2.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yerin {p1} tanesini gezdin{p2}'**
  String m0Yerin1TanesiniGezdin2(Object p0, Object p1, Object p2);

  /// No description provided for @rahatlik.
  ///
  /// In tr, this message translates to:
  /// **'Rahatlık'**
  String get rahatlik;

  /// No description provided for @puanYok.
  ///
  /// In tr, this message translates to:
  /// **'puan yok'**
  String get puanYok;

  /// No description provided for @sebekeSuyuIcinResmiBirAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Şebeke suyu için resmî bir açıklama bulamadık.'**
  String get sebekeSuyuIcinResmiBirAciklama;

  /// No description provided for @puanTuikNufusunaGoreBankTuvalet.
  ///
  /// In tr, this message translates to:
  /// **'Puan, TÜİK nüfusuna göre bank, tuvalet, içme suyu, çeşme, park ve engelli otoparkı sayısından çıkar. Sayılar OpenStreetMap\'te kayıtlı olanlardır ({p0}); kaydı eksik ilçe olduğundan düşük görünebilir. Suç verisi kullanılmaz.'**
  String puanTuikNufusunaGoreBankTuvalet(Object p0);

  /// No description provided for @paylasmakIcinRotamABuSehirden.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşmak için Rotam\'a bu şehirden en az iki yer ekle.'**
  String get paylasmakIcinRotamABuSehirden;

  /// No description provided for @rotanaBirAdVer.
  ///
  /// In tr, this message translates to:
  /// **'Rotana bir ad ver'**
  String get rotanaBirAdVer;

  /// No description provided for @ornekHanlarArasi.
  ///
  /// In tr, this message translates to:
  /// **'Örnek: Hanlar arası'**
  String get ornekHanlarArasi;

  /// No description provided for @rotanPaylasildiBaskasiYurudukcePuanKazanacaksin.
  ///
  /// In tr, this message translates to:
  /// **'Rotan paylaşıldı. Başkası yürüdükçe puan kazanacaksın.'**
  String get rotanPaylasildiBaskasiYurudukcePuanKazanacaksin;

  /// No description provided for @rotaAdindaUygunsuzBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Rota adında uygunsuz bir söz var.'**
  String get rotaAdindaUygunsuzBirSozVar;

  /// No description provided for @rotaPaylasilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Rota paylaşılamadı.'**
  String get rotaPaylasilamadi;

  /// No description provided for @molaRotasi0123.
  ///
  /// In tr, this message translates to:
  /// **'MOLA rotası: {p0} ({p1})\n{p2}\n{p3}'**
  String molaRotasi0123(Object p0, Object p1, Object p2, Object p3);

  /// No description provided for @tesekkurlerMolaEkibiBakacak.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler, MOLA ekibi bakacak.'**
  String get tesekkurlerMolaEkibiBakacak;

  /// No description provided for @sikayetGonderilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Şikâyet gönderilemedi.'**
  String get sikayetGonderilemedi;

  /// No description provided for @gezginlerinRotalari.
  ///
  /// In tr, this message translates to:
  /// **'Gezginlerin rotaları'**
  String get gezginlerinRotalari;

  /// No description provided for @rotamiPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Rotamı paylaş'**
  String get rotamiPaylas;

  /// No description provided for @enCokOyAlanRotalarOne.
  ///
  /// In tr, this message translates to:
  /// **'En çok oy alan rotalar öne çıkar. Rotanı başkası yürüdükçe sen puan kazanırsın.'**
  String get enCokOyAlanRotalarOne;

  /// No description provided for @rotalaraSuAnUlasilamiyor.
  ///
  /// In tr, this message translates to:
  /// **'Rotalara şu an ulaşılamıyor.'**
  String get rotalaraSuAnUlasilamiyor;

  /// No description provided for @buSehirdeHenuzPaylasilanRotaYok.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehirde henüz paylaşılan rota yok. İlk sen paylaş.'**
  String get buSehirdeHenuzPaylasilanRotaYok;

  /// No description provided for @m0Durak12KisiYurudu.
  ///
  /// In tr, this message translates to:
  /// **'{p0} durak · {p1} · {p2} kişi yürüdü'**
  String m0Durak12KisiYurudu(Object p0, Object p1, Object p2);

  /// No description provided for @rotayiAl.
  ///
  /// In tr, this message translates to:
  /// **'Rotayı al'**
  String get rotayiAl;

  /// No description provided for @birlikteYuru.
  ///
  /// In tr, this message translates to:
  /// **'Birlikte yürü'**
  String get birlikteYuru;

  /// No description provided for @sikayetEt.
  ///
  /// In tr, this message translates to:
  /// **'Şikâyet et'**
  String get sikayetEt;

  /// No description provided for @yalnizBuTelefondaTutulur.
  ///
  /// In tr, this message translates to:
  /// **'Yalnız bu telefonda tutulur.'**
  String get yalnizBuTelefondaTutulur;

  /// No description provided for @kulturVeTarih.
  ///
  /// In tr, this message translates to:
  /// **'Kültür ve tarih'**
  String get kulturVeTarih;

  /// No description provided for @deneyim.
  ///
  /// In tr, this message translates to:
  /// **'Deneyim'**
  String get deneyim;

  /// No description provided for @erisilebilirlik.
  ///
  /// In tr, this message translates to:
  /// **'Erişilebilirlik'**
  String get erisilebilirlik;

  /// No description provided for @fiyatinaDeger.
  ///
  /// In tr, this message translates to:
  /// **'Fiyatına değer'**
  String get fiyatinaDeger;

  /// No description provided for @lezzet2.
  ///
  /// In tr, this message translates to:
  /// **'Lezzet'**
  String get lezzet2;

  /// No description provided for @tesekkurlerDegerlendirmenKaydedildi.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler, değerlendirmen kaydedildi.'**
  String get tesekkurlerDegerlendirmenKaydedildi;

  /// No description provided for @degerlendirmekIcinBuYeriSon7.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirmek için bu yeri son 7 gün içinde ziyaret etmiş olmalısın.'**
  String get degerlendirmekIcinBuYeriSon7;

  /// No description provided for @bugunlukDegerlendirmeSiniriDolduYarinYeniden.
  ///
  /// In tr, this message translates to:
  /// **'Bugünlük değerlendirme sınırı doldu, yarın yeniden deneyebilirsin.'**
  String get bugunlukDegerlendirmeSiniriDolduYarinYeniden;

  /// No description provided for @suAnGonderilemediInternetGelinceYeniden.
  ///
  /// In tr, this message translates to:
  /// **'Şu an gönderilemedi, internet gelince yeniden dene.'**
  String get suAnGonderilemediInternetGelinceYeniden;

  /// No description provided for @ziyaretciDegerlendirmeleriSonZamanlardaDustuMola.
  ///
  /// In tr, this message translates to:
  /// **'Ziyaretçi değerlendirmeleri son zamanlarda düştü. MOLA bu yeri inceliyor; düzelmezse haritadan çıkacak.'**
  String get ziyaretciDegerlendirmeleriSonZamanlardaDustuMola;

  /// No description provided for @ziyaretciler0Kisi.
  ///
  /// In tr, this message translates to:
  /// **'Ziyaretçiler ({p0} kişi)'**
  String ziyaretciler0Kisi(Object p0);

  /// No description provided for @degerlendirmeniDegistir.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirmeni değiştir'**
  String get degerlendirmeniDegistir;

  /// No description provided for @burayiDegerlendir.
  ///
  /// In tr, this message translates to:
  /// **'Burayı değerlendir'**
  String get burayiDegerlendir;

  /// No description provided for @istediginBasliklariSecBosBiraktiklarinGonderilmez.
  ///
  /// In tr, this message translates to:
  /// **'İstediğin başlıkları seç; boş bıraktıkların gönderilmez.'**
  String get istediginBasliklariSecBosBiraktiklarinGonderilmez;

  /// No description provided for @buFotografAcilamadiBaskaBirTane.
  ///
  /// In tr, this message translates to:
  /// **'Bu fotoğraf açılamadı, başka bir tane dener misin?'**
  String get buFotografAcilamadiBaskaBirTane;

  /// No description provided for @eklenenFotograf0.
  ///
  /// In tr, this message translates to:
  /// **'Eklenen fotoğraf {p0}'**
  String eklenenFotograf0(Object p0);

  /// No description provided for @fotografiCikar.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğrafı çıkar'**
  String get fotografiCikar;

  /// No description provided for @fotografEkle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf ekle'**
  String get fotografEkle;

  /// No description provided for @fotografCek.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çek'**
  String get fotografCek;

  /// No description provided for @fotograflarBenimMolaYerinSayfasindaKullanabilir.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraflar benim; MOLA yerin sayfasında ve Akış\'ta kullanabilir.'**
  String get fotograflarBenimMolaYerinSayfasindaKullanabilir;

  /// No description provided for @fotografinKonumVeCihazBilgisiGonderilmeden.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğrafın konum ve cihaz bilgisi gönderilmeden silinir. Yüz ya da plaka görünen fotoğraflar kullanılmaz.'**
  String get fotografinKonumVeCihazBilgisiGonderilmeden;

  /// No description provided for @anlikNot01.
  ///
  /// In tr, this message translates to:
  /// **'Anlık not, {p0}: {p1}'**
  String anlikNot01(Object p0, Object p1);

  /// No description provided for @dogruDegil2.
  ///
  /// In tr, this message translates to:
  /// **'Doğru değil'**
  String get dogruDegil2;

  /// No description provided for @tumNotlar.
  ///
  /// In tr, this message translates to:
  /// **'Tüm notlar'**
  String get tumNotlar;

  /// No description provided for @sevdiklerimeEkleDersenAylarSonraYakinindan.
  ///
  /// In tr, this message translates to:
  /// **'\"Sevdiklerime ekle\" dersen aylar sonra yakınından geçince hatırlatırım. \"Gitmek istiyorum\" dersen o şehre gelince haber veririm.'**
  String get sevdiklerimeEkleDersenAylarSonraYakinindan;

  /// No description provided for @konumunBilinmiyorKonumGelinceSureyeGore.
  ///
  /// In tr, this message translates to:
  /// **'Konumun bilinmiyor; konum gelince süreye göre yer seçebilirim.'**
  String get konumunBilinmiyorKonumGelinceSureyeGore;

  /// No description provided for @kacDakikamVar.
  ///
  /// In tr, this message translates to:
  /// **'Kaç dakikam var?'**
  String get kacDakikamVar;

  /// No description provided for @yurumeGezmeVeBurayaDonusBu.
  ///
  /// In tr, this message translates to:
  /// **'Yürüme, gezme ve buraya dönüş bu süreye sığar.'**
  String get yurumeGezmeVeBurayaDonusBu;

  /// No description provided for @m0Dk.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dk'**
  String m0Dk(Object p0);

  /// No description provided for @m0Sa.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sa'**
  String m0Sa(Object p0);

  /// No description provided for @m0Sa1Dk.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sa {p1} dk'**
  String m0Sa1Dk(Object p0, Object p1);

  /// No description provided for @buSureyeSiganYakinBirYer.
  ///
  /// In tr, this message translates to:
  /// **'Bu süreye sığan yakın bir yer bulamadım; kısa bir yürüyüş de iyi gelir.'**
  String get buSureyeSiganYakinBirYer;

  /// No description provided for @m0DakikalikTur.
  ///
  /// In tr, this message translates to:
  /// **'{p0} dakikalık tur'**
  String m0DakikalikTur(Object p0);

  /// No description provided for @m0YerRotamDaDonusDahil.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yer Rotam\'da; dönüş dahil yaklaşık {p1} dk.'**
  String m0YerRotamDaDonusDahil(Object p0, Object p1);

  /// No description provided for @birYerinKartindakiRotamaEkleIle.
  ///
  /// In tr, this message translates to:
  /// **'Bir yerin kartındaki \"Rotama ekle\" ile durak ekle.'**
  String get birYerinKartindakiRotamaEkleIle;

  /// No description provided for @m0DurakSiralamakIcinBasiliTutup.
  ///
  /// In tr, this message translates to:
  /// **'{p0} durak. Sıralamak için basılı tutup sürükle.'**
  String m0DurakSiralamakIcinBasiliTutup(Object p0);

  /// No description provided for @rotadanCikar.
  ///
  /// In tr, this message translates to:
  /// **'Rotadan çıkar'**
  String get rotadanCikar;

  /// No description provided for @enKisaSirayaDiz.
  ///
  /// In tr, this message translates to:
  /// **'En kısa sıraya diz'**
  String get enKisaSirayaDiz;

  /// No description provided for @kayitli.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı'**
  String get kayitli;

  /// No description provided for @rotamaBasla.
  ///
  /// In tr, this message translates to:
  /// **'Rotama başla'**
  String get rotamaBasla;

  /// No description provided for @gitmekIstemediklerim.
  ///
  /// In tr, this message translates to:
  /// **'Gitmek istemediklerim'**
  String get gitmekIstemediklerim;

  /// No description provided for @buYerlerHaritadaGorunmezVeYanlarindan.
  ///
  /// In tr, this message translates to:
  /// **'Bu yerler haritada görünmez ve yanlarından geçerken ses çalmaz.'**
  String get buYerlerHaritadaGorunmezVeYanlarindan;

  /// No description provided for @haritadanKaldirdiginYerYok.
  ///
  /// In tr, this message translates to:
  /// **'Haritadan kaldırdığın yer yok.'**
  String get haritadanKaldirdiginYerYok;

  /// No description provided for @geriGetir.
  ///
  /// In tr, this message translates to:
  /// **'Geri getir'**
  String get geriGetir;

  /// No description provided for @tesekkurler3GezginBurayiBiliyorumDeyince.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler. 3 gezgin \"Burayı biliyorum\" deyince incelemeye gider.'**
  String get tesekkurler3GezginBurayiBiliyorumDeyince;

  /// No description provided for @metindeUygunsuzBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Metinde uygunsuz bir söz var.'**
  String get metindeUygunsuzBirSozVar;

  /// No description provided for @yerelAnlatimlar.
  ///
  /// In tr, this message translates to:
  /// **'Yerel anlatımlar'**
  String get yerelAnlatimlar;

  /// No description provided for @henuzAnlatilanBirYerYok.
  ///
  /// In tr, this message translates to:
  /// **'Henüz anlatılan bir yer yok.'**
  String get henuzAnlatilanBirYerYok;

  /// No description provided for @bulundugunYeriAnlat.
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğun yeri anlat'**
  String get bulundugunYeriAnlat;

  /// No description provided for @birYeriAnlatmakIcinOYerde.
  ///
  /// In tr, this message translates to:
  /// **'Bir yeri anlatmak için o yerde olman gerekiyor.'**
  String get birYeriAnlatmakIcinOYerde;

  /// No description provided for @inceleniyor.
  ///
  /// In tr, this message translates to:
  /// **'İnceleniyor'**
  String get inceleniyor;

  /// No description provided for @dogrulama01.
  ///
  /// In tr, this message translates to:
  /// **'Doğrulama: {p0}/{p1}'**
  String dogrulama01(Object p0, Object p1);

  /// No description provided for @burayiBiliyorum.
  ///
  /// In tr, this message translates to:
  /// **'Burayı biliyorum'**
  String get burayiBiliyorum;

  /// No description provided for @dogruladin.
  ///
  /// In tr, this message translates to:
  /// **'Doğruladın'**
  String get dogruladin;

  /// No description provided for @yerinAdi.
  ///
  /// In tr, this message translates to:
  /// **'Yerin adı'**
  String get yerinAdi;

  /// No description provided for @neAnlatilir.
  ///
  /// In tr, this message translates to:
  /// **'Ne anlatılır?'**
  String get neAnlatilir;

  /// No description provided for @konumSuAnkiYerindenAlinir.
  ///
  /// In tr, this message translates to:
  /// **'Konum şu anki yerinden alınır.'**
  String get konumSuAnkiYerindenAlinir;

  /// No description provided for @m0YonundeIlerle.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yönünde ilerle'**
  String m0YonundeIlerle(Object p0);

  /// No description provided for @tarifiBitir.
  ///
  /// In tr, this message translates to:
  /// **'Tarifi bitir'**
  String get tarifiBitir;

  /// No description provided for @m0Yaklasik1Dk2.
  ///
  /// In tr, this message translates to:
  /// **'{p0} · yaklaşık {p1} {p2}'**
  String m0Yaklasik1Dk2(Object p0, Object p1, Object p2);

  /// No description provided for @yolAraniyor.
  ///
  /// In tr, this message translates to:
  /// **'Yol aranıyor…'**
  String get yolAraniyor;

  /// No description provided for @konumunBilinmiyorYolKonumunGelinceCizilir.
  ///
  /// In tr, this message translates to:
  /// **'Konumun bilinmiyor; yol, konumun gelince çizilir.'**
  String get konumunBilinmiyorYolKonumunGelinceCizilir;

  /// No description provided for @kusUcusu0YurumekIcinUzun.
  ///
  /// In tr, this message translates to:
  /// **'Kuş uçuşu {p0} · yürümek için uzun bir yol'**
  String kusUcusu0YurumekIcinUzun(Object p0);

  /// No description provided for @kusUcusu0Yaklasik1Dk.
  ///
  /// In tr, this message translates to:
  /// **'Kuş uçuşu {p0} · yaklaşık {p1} yürüme'**
  String kusUcusu0Yaklasik1Dk(Object p0, Object p1);

  /// No description provided for @rota0.
  ///
  /// In tr, this message translates to:
  /// **'Rota: {p0}'**
  String rota0(Object p0);

  /// No description provided for @basamaksizYolSuAnBulunamadiBu.
  ///
  /// In tr, this message translates to:
  /// **'Basamaksız yol şu an bulunamadı; bu yolda basamak olabilir.'**
  String get basamaksizYolSuAnBulunamadiBu;

  /// No description provided for @rotayiKapat.
  ///
  /// In tr, this message translates to:
  /// **'Rotayı kapat'**
  String get rotayiKapat;

  /// No description provided for @yolaCik.
  ///
  /// In tr, this message translates to:
  /// **'Yola çık'**
  String get yolaCik;

  /// No description provided for @rotamiGonder.
  ///
  /// In tr, this message translates to:
  /// **'Rotamı gönder'**
  String get rotamiGonder;

  /// No description provided for @yolUstundeBirMolaYeriVar.
  ///
  /// In tr, this message translates to:
  /// **'Yol üstünde bir MOLA yeri var:'**
  String get yolUstundeBirMolaYeriVar;

  /// No description provided for @yolUstunde0MolaYeriVar.
  ///
  /// In tr, this message translates to:
  /// **'Yol üstünde {p0} MOLA yeri var:'**
  String yolUstunde0MolaYeriVar(Object p0);

  /// No description provided for @topluTasimaylaGit.
  ///
  /// In tr, this message translates to:
  /// **'Toplu taşımayla git'**
  String get topluTasimaylaGit;

  /// No description provided for @arabaylaGit.
  ///
  /// In tr, this message translates to:
  /// **'Arabayla git'**
  String get arabaylaGit;

  /// No description provided for @buDuragiAtla.
  ///
  /// In tr, this message translates to:
  /// **'Bu durağı atla'**
  String get buDuragiAtla;

  /// No description provided for @varincaMolaSanaHaberVerecek.
  ///
  /// In tr, this message translates to:
  /// **'Varınca MOLA sana haber verecek.'**
  String get varincaMolaSanaHaberVerecek;

  /// No description provided for @kusUcusu0.
  ///
  /// In tr, this message translates to:
  /// **'kuş uçuşu {p0}'**
  String kusUcusu0(Object p0);

  /// No description provided for @yolTarifi.
  ///
  /// In tr, this message translates to:
  /// **'Yol tarifi'**
  String get yolTarifi;

  /// No description provided for @adresiKapat.
  ///
  /// In tr, this message translates to:
  /// **'Adresi kapat'**
  String get adresiKapat;

  /// No description provided for @m0RotasiniPaylas.
  ///
  /// In tr, this message translates to:
  /// **'\"{p0}\" rotasını paylaş'**
  String m0RotasiniPaylas(Object p0);

  /// No description provided for @mesajlaGonder.
  ///
  /// In tr, this message translates to:
  /// **'Mesajla gönder'**
  String get mesajlaGonder;

  /// No description provided for @duraklarinAdlariBirMesajOlarakGider.
  ///
  /// In tr, this message translates to:
  /// **'Durakların adları bir mesaj olarak gider'**
  String get duraklarinAdlariBirMesajOlarakGider;

  /// No description provided for @molaRotam01.
  ///
  /// In tr, this message translates to:
  /// **'MOLA rotam: {p0}\n{p1}'**
  String molaRotam01(Object p0, Object p1);

  /// No description provided for @gezginlerlePaylas.
  ///
  /// In tr, this message translates to:
  /// **'Gezginlerle paylaş'**
  String get gezginlerlePaylas;

  /// No description provided for @sehrinNabzindaGorunurYuruyenOldukcaPuan.
  ///
  /// In tr, this message translates to:
  /// **'Şehrin nabzında görünür; yürüyen oldukça puan kazanırsın'**
  String get sehrinNabzindaGorunurYuruyenOldukcaPuan;

  /// No description provided for @m0Kaydedildi.
  ///
  /// In tr, this message translates to:
  /// **'\"{p0}\" kaydedildi.'**
  String m0Kaydedildi(Object p0);

  /// No description provided for @m0Silindi.
  ///
  /// In tr, this message translates to:
  /// **'\"{p0}\" silindi.'**
  String m0Silindi(Object p0);

  /// No description provided for @geriAl.
  ///
  /// In tr, this message translates to:
  /// **'Geri al'**
  String get geriAl;

  /// No description provided for @rotalarim.
  ///
  /// In tr, this message translates to:
  /// **'Rotalarım'**
  String get rotalarim;

  /// No description provided for @suAnkiRotan.
  ///
  /// In tr, this message translates to:
  /// **'Şu anki rotan'**
  String get suAnkiRotan;

  /// No description provided for @rotanBosBirYerinPenceresindekiRotama.
  ///
  /// In tr, this message translates to:
  /// **'Rotan boş. Bir yerin penceresindeki \"Rotama ekle\" ile durak ekle ya da aşağıdaki rotalardan birine başla.'**
  String get rotanBosBirYerinPenceresindekiRotama;

  /// No description provided for @m0Durak1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} durak · {p1}'**
  String m0Durak1(Object p0, Object p1);

  /// No description provided for @basla.
  ///
  /// In tr, this message translates to:
  /// **'Başla'**
  String get basla;

  /// No description provided for @duzenle.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get duzenle;

  /// No description provided for @kayitliRotalarin.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı rotaların'**
  String get kayitliRotalarin;

  /// No description provided for @henuzKayitliRotanYokRotaniKaydedebilir.
  ///
  /// In tr, this message translates to:
  /// **'Henüz kayıtlı rotan yok. Rotanı kaydedebilir ya da şehir sayfasındaki rotalardan birini alabilirsin.'**
  String get henuzKayitliRotanYokRotaniKaydedebilir;

  /// No description provided for @buRotaninYerleriArtikHaritadaYok.
  ///
  /// In tr, this message translates to:
  /// **'Bu rotanın yerleri artık haritada yok.'**
  String get buRotaninYerleriArtikHaritadaYok;

  /// No description provided for @sil2.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get sil2;

  /// No description provided for @yuruyusIptalEdildi.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş iptal edildi.'**
  String get yuruyusIptalEdildi;

  /// No description provided for @iptalEdilemedi.
  ///
  /// In tr, this message translates to:
  /// **'İptal edilemedi.'**
  String get iptalEdilemedi;

  /// No description provided for @yuruyusunAcildiKatilanlarSaatiVeBulusma.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüşün açıldı. Katılanlar saati ve buluşma yerini görür.'**
  String get yuruyusunAcildiKatilanlarSaatiVeBulusma;

  /// No description provided for @saatEnAz1SaatEn.
  ///
  /// In tr, this message translates to:
  /// **'Saat en az 1 saat, en çok 30 gün sonrası olabilir.'**
  String get saatEnAz1SaatEn;

  /// No description provided for @nottaUygunsuzBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Notta uygunsuz bir söz var.'**
  String get nottaUygunsuzBirSozVar;

  /// No description provided for @ayniAndaEnCok3Yuruyus.
  ///
  /// In tr, this message translates to:
  /// **'Aynı anda en çok 3 yürüyüş açabilirsin.'**
  String get ayniAndaEnCok3Yuruyus;

  /// No description provided for @yuruyusAcilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş açılamadı.'**
  String get yuruyusAcilamadi;

  /// No description provided for @yuruyusAc.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüş aç'**
  String get yuruyusAc;

  /// No description provided for @bulusmaYeriHerZamanBirMola.
  ///
  /// In tr, this message translates to:
  /// **'Buluşma yeri her zaman bir MOLA yeri. Canlı konum paylaşılmaz, kimin katıldığı görünmez.'**
  String get bulusmaYeriHerZamanBirMola;

  /// No description provided for @yuruyuslerYuklenemedi.
  ///
  /// In tr, this message translates to:
  /// **'Yürüyüşler yüklenemedi.'**
  String get yuruyuslerYuklenemedi;

  /// No description provided for @yaklasanYuruyusYokIlkiniSenAc.
  ///
  /// In tr, this message translates to:
  /// **'Yaklaşan yürüyüş yok. İlkini sen aç.'**
  String get yaklasanYuruyusYokIlkiniSenAc;

  /// No description provided for @bulusma0.
  ///
  /// In tr, this message translates to:
  /// **'Buluşma: {p0}'**
  String bulusma0(Object p0);

  /// No description provided for @m0KisiKatiliyor.
  ///
  /// In tr, this message translates to:
  /// **'{p0} kişi katılıyor'**
  String m0KisiKatiliyor(Object p0);

  /// No description provided for @m0KisiSevdi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} kişi sevdi'**
  String m0KisiSevdi(Object p0);

  /// No description provided for @iptalEt.
  ///
  /// In tr, this message translates to:
  /// **'İptal et'**
  String get iptalEt;

  /// No description provided for @katiliyorsun.
  ///
  /// In tr, this message translates to:
  /// **'Katılıyorsun'**
  String get katiliyorsun;

  /// No description provided for @katil.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get katil;

  /// No description provided for @bulusmaYeriMolaYeri.
  ///
  /// In tr, this message translates to:
  /// **'Buluşma yeri (MOLA yeri)'**
  String get bulusmaYeriMolaYeri;

  /// No description provided for @gunVeSaatSec.
  ///
  /// In tr, this message translates to:
  /// **'Gün ve saat seç'**
  String get gunVeSaatSec;

  /// No description provided for @kisaNotIstegeBagli.
  ///
  /// In tr, this message translates to:
  /// **'Kısa not (isteğe bağlı)'**
  String get kisaNotIstegeBagli;

  /// No description provided for @m10SaniyeGeri.
  ///
  /// In tr, this message translates to:
  /// **'10 saniye geri'**
  String get m10SaniyeGeri;

  /// No description provided for @yenidenDene.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden dene'**
  String get yenidenDene;

  /// No description provided for @m10SaniyeIleri.
  ///
  /// In tr, this message translates to:
  /// **'10 saniye ileri'**
  String get m10SaniyeIleri;

  /// No description provided for @sesAcilamadiInternetBaglantiniKontrolEdip.
  ///
  /// In tr, this message translates to:
  /// **'Ses açılamadı. İnternet bağlantını kontrol edip yeniden dene.'**
  String get sesAcilamadiInternetBaglantiniKontrolEdip;

  /// No description provided for @arkadaMuzikAcik.
  ///
  /// In tr, this message translates to:
  /// **'Arkada müzik açık'**
  String get arkadaMuzikAcik;

  /// No description provided for @arkadaMuzikKapali.
  ///
  /// In tr, this message translates to:
  /// **'Arkada müzik kapalı'**
  String get arkadaMuzikKapali;

  /// No description provided for @buCumledenDinlemekIcinDokun.
  ///
  /// In tr, this message translates to:
  /// **'Bu cümleden dinlemek için dokun'**
  String get buCumledenDinlemekIcinDokun;

  /// No description provided for @oyGonderilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Oy gönderilemedi.'**
  String get oyGonderilemedi;

  /// No description provided for @onerin30GunlukOylamayaAcildi.
  ///
  /// In tr, this message translates to:
  /// **'Önerin 30 günlük oylamaya açıldı.'**
  String get onerin30GunlukOylamayaAcildi;

  /// No description provided for @onerideUygunsuzBirSozVar.
  ///
  /// In tr, this message translates to:
  /// **'Öneride uygunsuz bir söz var.'**
  String get onerideUygunsuzBirSozVar;

  /// No description provided for @m30GundeEnCok3Oneri.
  ///
  /// In tr, this message translates to:
  /// **'30 günde en çok 3 öneri açabilirsin.'**
  String get m30GundeEnCok3Oneri;

  /// No description provided for @oneriGonderilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Öneri gönderilemedi.'**
  String get oneriGonderilemedi;

  /// No description provided for @oneriKutusu.
  ///
  /// In tr, this message translates to:
  /// **'Öneri kutusu'**
  String get oneriKutusu;

  /// No description provided for @oner.
  ///
  /// In tr, this message translates to:
  /// **'Öner'**
  String get oner;

  /// No description provided for @molaIleIlgiliNeIstersenOner.
  ///
  /// In tr, this message translates to:
  /// **'MOLA ile ilgili ne istersen öner. Önerin 30 gün oylanır; oy verenlerin üçte ikisi \"evet\" der ve yeterli oy gelirse MOLA ekibi değerlendirir.'**
  String get molaIleIlgiliNeIstersenOner;

  /// No description provided for @onerilerYuklenemediInternetGelinceAsagiCekip.
  ///
  /// In tr, this message translates to:
  /// **'Öneriler yüklenemedi. İnternet gelince aşağı çekip yenile.'**
  String get onerilerYuklenemediInternetGelinceAsagiCekip;

  /// No description provided for @henuzOneriYokIlkOneriyiSen.
  ///
  /// In tr, this message translates to:
  /// **'Henüz öneri yok. İlk öneriyi sen yap.'**
  String get henuzOneriYokIlkOneriyiSen;

  /// No description provided for @oylamada.
  ///
  /// In tr, this message translates to:
  /// **'Oylamada'**
  String get oylamada;

  /// No description provided for @sonuclananlar.
  ///
  /// In tr, this message translates to:
  /// **'Sonuçlananlar'**
  String get sonuclananlar;

  /// No description provided for @molaEkibi0.
  ///
  /// In tr, this message translates to:
  /// **'MOLA ekibi: {p0}'**
  String molaEkibi0(Object p0);

  /// No description provided for @seninOnerin0Evet1Hayir.
  ///
  /// In tr, this message translates to:
  /// **'Senin önerin · {p0} evet, {p1} hayır'**
  String seninOnerin0Evet1Hayir(Object p0, Object p1);

  /// No description provided for @evet0.
  ///
  /// In tr, this message translates to:
  /// **'Evet · {p0}'**
  String evet0(Object p0);

  /// No description provided for @hayir0.
  ///
  /// In tr, this message translates to:
  /// **'Hayır · {p0}'**
  String hayir0(Object p0);

  /// No description provided for @neOnerirsin.
  ///
  /// In tr, this message translates to:
  /// **'Ne önerirsin?'**
  String get neOnerirsin;

  /// No description provided for @kisacaOnerin.
  ///
  /// In tr, this message translates to:
  /// **'Kısaca önerin'**
  String get kisacaOnerin;

  /// No description provided for @bunuMuDemekIstedin.
  ///
  /// In tr, this message translates to:
  /// **'Bunu mu demek istedin?'**
  String get bunuMuDemekIstedin;

  /// No description provided for @evetDe.
  ///
  /// In tr, this message translates to:
  /// **'Evet de'**
  String get evetDe;

  /// No description provided for @birazAnlatIstegeBagli.
  ///
  /// In tr, this message translates to:
  /// **'Biraz anlat (isteğe bağlı)'**
  String get birazAnlatIstegeBagli;

  /// No description provided for @tarihiYer.
  ///
  /// In tr, this message translates to:
  /// **'Tarihi yer'**
  String get tarihiYer;

  /// No description provided for @muze2.
  ///
  /// In tr, this message translates to:
  /// **'Müze'**
  String get muze2;

  /// No description provided for @yemeIcme.
  ///
  /// In tr, this message translates to:
  /// **'Yeme içme'**
  String get yemeIcme;

  /// No description provided for @baska.
  ///
  /// In tr, this message translates to:
  /// **'Başka'**
  String get baska;

  /// No description provided for @eksikBirYerBildir.
  ///
  /// In tr, this message translates to:
  /// **'Eksik bir yer bildir'**
  String get eksikBirYerBildir;

  /// No description provided for @sectiginNoktadakiYerinAdiniYazVe.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin noktadaki yerin adını yaz ve ne tür bir yer olduğunu seç.'**
  String get sectiginNoktadakiYerinAdiniYazVe;

  /// No description provided for @notunIstegeBagli.
  ///
  /// In tr, this message translates to:
  /// **'Notun (isteğe bağlı)'**
  String get notunIstegeBagli;

  /// No description provided for @onceEnAzBirFotografEkle.
  ///
  /// In tr, this message translates to:
  /// **'Önce en az bir fotoğraf ekle.'**
  String get onceEnAzBirFotografEkle;

  /// No description provided for @fotograflariGondermekIcinKutuyuIsaretleYa.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğrafları göndermek için kutuyu işaretle ya da fotoğrafları çıkar.'**
  String get fotograflariGondermekIcinKutuyuIsaretleYa;

  /// No description provided for @tesekkurlerNotunMolaEkibineIletildi.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler, notun MOLA ekibine iletildi.'**
  String get tesekkurlerNotunMolaEkibineIletildi;

  /// No description provided for @buYerHakkinda.
  ///
  /// In tr, this message translates to:
  /// **'Bu yer hakkında'**
  String get buYerHakkinda;

  /// No description provided for @kulturelDegil.
  ///
  /// In tr, this message translates to:
  /// **'Kültürel değil'**
  String get kulturelDegil;

  /// No description provided for @bilgiYanlis.
  ///
  /// In tr, this message translates to:
  /// **'Bilgi yanlış'**
  String get bilgiYanlis;

  /// No description provided for @fotografPaylas.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf paylaş'**
  String get fotografPaylas;

  /// No description provided for @sehrinNabziKuresi.
  ///
  /// In tr, this message translates to:
  /// **'Şehrin nabzı küresi'**
  String get sehrinNabziKuresi;

  /// No description provided for @kucuk.
  ///
  /// In tr, this message translates to:
  /// **'Küçük'**
  String get kucuk;

  /// No description provided for @buyuk.
  ///
  /// In tr, this message translates to:
  /// **'Büyük'**
  String get buyuk;

  /// No description provided for @acilDurum112.
  ///
  /// In tr, this message translates to:
  /// **'Acil durum: 112'**
  String get acilDurum112;

  /// No description provided for @aramaEkrani112YaziliAcilirAramayi.
  ///
  /// In tr, this message translates to:
  /// **'Arama ekranı 112 yazılı açılır, aramayı sen başlatırsın'**
  String get aramaEkrani112YaziliAcilirAramayi;

  /// No description provided for @kadesKadinDestekUygulamasiYukluyseUygulama.
  ///
  /// In tr, this message translates to:
  /// **'KADES: Kadın Destek Uygulaması. Yüklüyse uygulama açılır, değilse indirme sayfası.'**
  String get kadesKadinDestekUygulamasiYukluyseUygulama;

  /// No description provided for @kadesKadinDestekUygulamasi.
  ///
  /// In tr, this message translates to:
  /// **'KADES, Kadın Destek Uygulaması'**
  String get kadesKadinDestekUygulamasi;

  /// No description provided for @kesif.
  ///
  /// In tr, this message translates to:
  /// **'Keşif'**
  String get kesif;

  /// No description provided for @kesfinVeMolaNinRotalari.
  ///
  /// In tr, this message translates to:
  /// **'Keşfin ve MOLA\'nın rotaları'**
  String get kesfinVeMolaNinRotalari;

  /// No description provided for @anlikNotlarRotalarYuruyuslerAnlatimlarSarki.
  ///
  /// In tr, this message translates to:
  /// **'Anlık notlar, rotalar, yürüyüşler, anlatımlar, şarkı'**
  String get anlikNotlarRotalarYuruyuslerAnlatimlarSarki;

  /// No description provided for @cikmadanOnceBilmenGerekenler.
  ///
  /// In tr, this message translates to:
  /// **'Çıkmadan önce bilmen gerekenler'**
  String get cikmadanOnceBilmenGerekenler;

  /// No description provided for @sureyeSiganYerleriSiraylaRotamA.
  ///
  /// In tr, this message translates to:
  /// **'Süreye sığan yerleri sırayla Rotam\'a koyarım'**
  String get sureyeSiganYerleriSiraylaRotamA;

  /// No description provided for @esnafaYaDaGorevliyeGostereceginHazir.
  ///
  /// In tr, this message translates to:
  /// **'Esnafa ya da görevliye göstereceğin hazır cümleler'**
  String get esnafaYaDaGorevliyeGostereceginHazir;

  /// No description provided for @topluluk.
  ///
  /// In tr, this message translates to:
  /// **'Topluluk'**
  String get topluluk;

  /// No description provided for @yerOnerileriniOyla.
  ///
  /// In tr, this message translates to:
  /// **'Yer önerilerini oyla'**
  String get yerOnerileriniOyla;

  /// No description provided for @eksikYerBildirimlerindeOnerilenYerler.
  ///
  /// In tr, this message translates to:
  /// **'Eksik yer bildirimlerinde önerilen yerler'**
  String get eksikYerBildirimlerindeOnerilenYerler;

  /// No description provided for @molaIcinOnerOnerileriOyla.
  ///
  /// In tr, this message translates to:
  /// **'MOLA için öner, önerileri oyla'**
  String get molaIcinOnerOnerileriOyla;

  /// No description provided for @eksikYerBildir.
  ///
  /// In tr, this message translates to:
  /// **'Eksik yer bildir'**
  String get eksikYerBildir;

  /// No description provided for @haritadaOlmasiGerekenBirYer.
  ///
  /// In tr, this message translates to:
  /// **'Haritada olması gereken bir yer'**
  String get haritadaOlmasiGerekenBirYer;

  /// No description provided for @benim.
  ///
  /// In tr, this message translates to:
  /// **'Benim'**
  String get benim;

  /// No description provided for @suAnkiRotanVeKaydettiginRotalar.
  ///
  /// In tr, this message translates to:
  /// **'Şu anki rotan ve kaydettiğin rotalar'**
  String get suAnkiRotanVeKaydettiginRotalar;

  /// No description provided for @gununHatirasi2.
  ///
  /// In tr, this message translates to:
  /// **'Günün hatırası'**
  String get gununHatirasi2;

  /// No description provided for @bugunUgradiginYerlerinKarti.
  ///
  /// In tr, this message translates to:
  /// **'Bugün uğradığın yerlerin kartı'**
  String get bugunUgradiginYerlerinKarti;

  /// No description provided for @gezdiginYerlerSemtSemtBulundugunSehir.
  ///
  /// In tr, this message translates to:
  /// **'Gezdiğin yerler semt semt; bulunduğun şehir önce'**
  String get gezdiginYerlerSemtSemtBulundugunSehir;

  /// No description provided for @sevdiklerimVeGideceklerim.
  ///
  /// In tr, this message translates to:
  /// **'Sevdiklerim ve Gideceklerim'**
  String get sevdiklerimVeGideceklerim;

  /// No description provided for @kaydettiginYerler.
  ///
  /// In tr, this message translates to:
  /// **'Kaydettiğin yerler'**
  String get kaydettiginYerler;

  /// No description provided for @alerjenleriniSecOnerilerdeDikkateAlalim.
  ///
  /// In tr, this message translates to:
  /// **'Alerjenlerini seç, önerilerde dikkate alalım'**
  String get alerjenleriniSecOnerilerdeDikkateAlalim;

  /// No description provided for @ayarlar.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get ayarlar;

  /// No description provided for @gorunum.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm'**
  String get gorunum;

  /// No description provided for @gunduz.
  ///
  /// In tr, this message translates to:
  /// **'Gündüz'**
  String get gunduz;

  /// No description provided for @gece.
  ///
  /// In tr, this message translates to:
  /// **'Gece'**
  String get gece;

  /// No description provided for @guneseGore.
  ///
  /// In tr, this message translates to:
  /// **'Güneşe göre'**
  String get guneseGore;

  /// No description provided for @okumaHizi.
  ///
  /// In tr, this message translates to:
  /// **'Okuma hızı'**
  String get okumaHizi;

  /// No description provided for @yavas.
  ///
  /// In tr, this message translates to:
  /// **'Yavaş'**
  String get yavas;

  /// No description provided for @normal.
  ///
  /// In tr, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @hizli.
  ///
  /// In tr, this message translates to:
  /// **'Hızlı'**
  String get hizli;

  /// No description provided for @dil.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get dil;

  /// No description provided for @muzekartImVar.
  ///
  /// In tr, this message translates to:
  /// **'Müzekart\'ım var'**
  String get muzekartImVar;

  /// No description provided for @gectigiYerlerdeUcretsizGirisiGosteririm.
  ///
  /// In tr, this message translates to:
  /// **'Geçtiği yerlerde ücretsiz girişi gösteririm'**
  String get gectigiYerlerdeUcretsizGirisiGosteririm;

  /// No description provided for @molaHaritaGorunumuDeneme.
  ///
  /// In tr, this message translates to:
  /// **'MOLA harita görünümü (deneme)'**
  String get molaHaritaGorunumuDeneme;

  /// No description provided for @openstreetmapIleCizilenKendiHaritamiz.
  ///
  /// In tr, this message translates to:
  /// **'OpenStreetMap ile çizilen kendi haritamız'**
  String get openstreetmapIleCizilenKendiHaritamiz;

  /// No description provided for @konumTakibiniSurdur.
  ///
  /// In tr, this message translates to:
  /// **'Konum takibini sürdür'**
  String get konumTakibiniSurdur;

  /// No description provided for @konumTakibiniDuraklat.
  ///
  /// In tr, this message translates to:
  /// **'Konum takibini duraklat'**
  String get konumTakibiniDuraklat;

  /// No description provided for @yakindakiYerleriYenidenHaberVeririm.
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki yerleri yeniden haber veririm'**
  String get yakindakiYerleriYenidenHaberVeririm;

  /// No description provided for @pilKorunurBuSiradaYakindakiYerleri.
  ///
  /// In tr, this message translates to:
  /// **'Pil korunur, bu sırada yakındaki yerleri haber veremem'**
  String get pilKorunurBuSiradaYakindakiYerleri;

  /// No description provided for @gizlilik.
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik'**
  String get gizlilik;

  /// No description provided for @konumunVeVerilerinNereyeGider.
  ///
  /// In tr, this message translates to:
  /// **'Konumun ve verilerin nereye gider'**
  String get konumunVeVerilerinNereyeGider;

  /// No description provided for @molaNedir.
  ///
  /// In tr, this message translates to:
  /// **'MOLA nedir?'**
  String get molaNedir;

  /// No description provided for @tanitimiYenidenGor.
  ///
  /// In tr, this message translates to:
  /// **'Tanıtımı yeniden gör'**
  String get tanitimiYenidenGor;

  /// No description provided for @denemeNotlarim.
  ///
  /// In tr, this message translates to:
  /// **'Deneme notlarım'**
  String get denemeNotlarim;

  /// No description provided for @bildirimlerinVeMolaOlcumu.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimlerin ve mola ölçümü'**
  String get bildirimlerinVeMolaOlcumu;

  /// No description provided for @denemeNotlariSilinsinMi.
  ///
  /// In tr, this message translates to:
  /// **'Deneme notları silinsin mi?'**
  String get denemeNotlariSilinsinMi;

  /// No description provided for @butunBildirimlerinVeMolaOlcumuBu.
  ///
  /// In tr, this message translates to:
  /// **'Bütün bildirimlerin ve mola ölçümü bu telefondan silinir. Geri alınamaz.'**
  String get butunBildirimlerinVeMolaOlcumuBu;

  /// No description provided for @notlariSil.
  ///
  /// In tr, this message translates to:
  /// **'Notları sil'**
  String get notlariSil;

  /// No description provided for @bildirimlerinIncelensinDiyeMolaEkibineDe.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimlerin incelensin diye MOLA ekibine de gider. Mola ölçümü yalnız bu telefonda durur; \"Gönder\"e dokununca paylaşacağın yeri sen seçersin.'**
  String get bildirimlerinIncelensinDiyeMolaEkibineDe;

  /// No description provided for @masaKalkisOlcumu.
  ///
  /// In tr, this message translates to:
  /// **'Masa kalkış ölçümü'**
  String get masaKalkisOlcumu;

  /// No description provided for @saatlikOturusHaberi.
  ///
  /// In tr, this message translates to:
  /// **'Saatlik oturuş haberi'**
  String get saatlikOturusHaberi;

  /// No description provided for @kalkipYuruyen.
  ///
  /// In tr, this message translates to:
  /// **'Kalkıp yürüyen'**
  String get kalkipYuruyen;

  /// No description provided for @gosterilenOneri.
  ///
  /// In tr, this message translates to:
  /// **'Gösterilen öneri'**
  String get gosterilenOneri;

  /// No description provided for @oneriyeGidilen.
  ///
  /// In tr, this message translates to:
  /// **'Öneriye gidilen'**
  String get oneriyeGidilen;

  /// No description provided for @bildirimlerin0.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimlerin ({p0})'**
  String bildirimlerin0(Object p0);

  /// No description provided for @henuzYokBirYerinSayfasindakiBu.
  ///
  /// In tr, this message translates to:
  /// **'Henüz yok. Bir yerin sayfasındaki \"Bu yer hakkında\" bölümünden ya da menüden \"Eksik yer bildir\" ile ekleyebilirsin.'**
  String get henuzYokBirYerinSayfasindakiBu;

  /// No description provided for @buNotuSil.
  ///
  /// In tr, this message translates to:
  /// **'Bu notu sil'**
  String get buNotuSil;

  /// No description provided for @verilerinSilinsinMi.
  ///
  /// In tr, this message translates to:
  /// **'Verilerin silinsin mi?'**
  String get verilerinSilinsinMi;

  /// No description provided for @sunucudakiPuanlarinUgradiginYerlerDegerlendirmelerinOylarin.
  ///
  /// In tr, this message translates to:
  /// **'Sunucudaki puanların, uğradığın yerler, değerlendirmelerin, kalplerin, oyların, bildirimlerin ve bildirim fotoğrafların silinir; adsız hesabın kapanır. Telefondaki puanların ve mola cevapların da sıfırlanır. Bu geri alınamaz.\n\nBu telefondaki listelerin (Sevdiklerin de), Hassasiyetlerim seçimlerin ve kilon kalır.'**
  String get sunucudakiPuanlarinUgradiginYerlerDegerlendirmelerinOylarin;

  /// No description provided for @kaydinSilindiYenidenKullanirsanYeniBir.
  ///
  /// In tr, this message translates to:
  /// **'Kaydın silindi. Yeniden kullanırsan yeni bir adsız hesap açılır.'**
  String get kaydinSilindiYenidenKullanirsanYeniBir;

  /// No description provided for @silinemediInternetiniKontrolEdipYenidenDener.
  ///
  /// In tr, this message translates to:
  /// **'Silinemedi; internetini kontrol edip yeniden dener misin?'**
  String get silinemediInternetiniKontrolEdipYenidenDener;

  /// No description provided for @konumunTelefondaIslenir.
  ///
  /// In tr, this message translates to:
  /// **'Konumun MOLA\'da saklanmaz'**
  String get konumunTelefondaIslenir;

  /// No description provided for @haritaGoruntusuInternettenGelir.
  ///
  /// In tr, this message translates to:
  /// **'Harita görüntüsü internetten gelir'**
  String get haritaGoruntusuInternettenGelir;

  /// No description provided for @haritaParcalariHaritaServisindenIndirilirBu.
  ///
  /// In tr, this message translates to:
  /// **'Harita parçaları harita servisinden indirilir. Bu yüzden servis, ekranda baktığın bölgeyi görebilir; kim olduğunu bilmez.'**
  String get haritaParcalariHaritaServisindenIndirilirBu;

  /// No description provided for @aramaVeYolTarifi.
  ///
  /// In tr, this message translates to:
  /// **'Arama ve yol tarifi'**
  String get aramaVeYolTarifi;

  /// No description provided for @birAdresAradigindaYazdiginKelimelerHarita.
  ///
  /// In tr, this message translates to:
  /// **'Bir adres aradığında yazdığın kelimeler ve yaklaşık bir kilometreye yuvarlanmış konum harita servisine (Mapbox) gider. Yürüyüş, bisiklet ve scooter tarifinde rotanın iki ucu OpenRouteService\'e, oradan yanıt gelmezse Mapbox\'a gider. Yokuş bilgisi için rota üzerindeki noktalar Open-Meteo\'ya gider. Araba ve toplu taşımada rota telefonunun harita uygulamasında açılır.'**
  String get birAdresAradigindaYazdiginKelimelerHarita;

  /// No description provided for @havaDurumu.
  ///
  /// In tr, this message translates to:
  /// **'Hava durumu'**
  String get havaDurumu;

  /// No description provided for @havaIcinYaklasikKonumunBirKilometre.
  ///
  /// In tr, this message translates to:
  /// **'Hava için yaklaşık konumun (bir kilometre kadar yuvarlanmış) Open-Meteo hava servisine gider. Kim olduğun gitmez.'**
  String get havaIcinYaklasikKonumunBirKilometre;

  /// No description provided for @listelerin.
  ///
  /// In tr, this message translates to:
  /// **'Listelerin'**
  String get listelerin;

  /// No description provided for @sevdiklerinGideceklerinSectiginAlerjenlerGirdiginKilo.
  ///
  /// In tr, this message translates to:
  /// **'Gideceklerin, seçtiğin alerjenler, girdiğin kilo ve \"Bu mola nasıl geldi?\" cevapların yalnız bu telefonda saklanır; uygulamayı silersen silinir. Kalbe dokunduğun yerler, kaç kişinin sevdiği görünsün diye adsız olarak sunucuya da yazılır.'**
  String get sevdiklerinGideceklerinSectiginAlerjenlerGirdiginKilo;

  /// No description provided for @puanlarinSunucudaSaklanir.
  ///
  /// In tr, this message translates to:
  /// **'Puanların sunucuda saklanır'**
  String get puanlarinSunucudaSaklanir;

  /// No description provided for @puanlarinKaybolmasinDiyeMolaSanaAdsiz.
  ///
  /// In tr, this message translates to:
  /// **'Puanların kaybolmasın diye MOLA sana adsız bir misafir hesap açar; adın, e-postan ve telefon numaran istenmez. Sunucuda her puanın türü ve miktarı, uğradığın yer, yürüdüğün mesafe ve günü tutulur.'**
  String get puanlarinKaybolmasinDiyeMolaSanaAdsiz;

  /// No description provided for @bugunBuradaydilar.
  ///
  /// In tr, this message translates to:
  /// **'Bugün buradaydılar'**
  String get bugunBuradaydilar;

  /// No description provided for @birYerdeBirkacDakikaDuruncaSunucuya.
  ///
  /// In tr, this message translates to:
  /// **'Bir yerde birkaç dakika durunca sunucuya yalnız yerin adı ve gün gider; konumun, saatin ve kim olduğun gitmez. Bu kayıtlar 7 gün sonra silinir. Başkalarına yalnız o gün en az 3 kişi uğradıysa sayı gösterilir.'**
  String get birYerdeBirkacDakikaDuruncaSunucuya;

  /// No description provided for @paylastiklarin.
  ///
  /// In tr, this message translates to:
  /// **'Paylaştıkların'**
  String get paylastiklarin;

  /// No description provided for @paylastiginRotaYerelAnlatimYeriFotograf.
  ///
  /// In tr, this message translates to:
  /// **'Paylaştığın rota, yerel anlatım yeri, fotoğraf, ses ya da şarkı adsız hesabınla sunucuda saklanır. Fotoğraf, ses, şarkı ve yerel yerler önce onaydan geçer. Hepsini Gizlilik\'teki \"Verilerimi sil\" ile silebilirsin.'**
  String get paylastiginRotaYerelAnlatimYeriFotograf;

  /// No description provided for @degerlendirmelerin.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirmelerin'**
  String get degerlendirmelerin;

  /// No description provided for @birYeriDegerlendirirsenSectiginBasliklarAdsiz.
  ///
  /// In tr, this message translates to:
  /// **'Bir yeri değerlendirirsen seçtiğin başlıklar adsız hesabınla sunucuda saklanır. Başkalarına yalnız en az 3 kişinin değerlendirmesinin özeti gösterilir; kimin ne dediği gösterilmez.'**
  String get birYeriDegerlendirirsenSectiginBasliklarAdsiz;

  /// No description provided for @uygulamayiSilersen.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı silersen'**
  String get uygulamayiSilersen;

  /// No description provided for @uygulamayiSilmekSunucudakiKaydiSilmezSunucudaki.
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı silmek sunucudaki kaydı silmez. Sunucudaki kaydını bu ekranın sonundaki \"Verilerimi sil\" düğmesiyle silebilirsin.'**
  String get uygulamayiSilmekSunucudakiKaydiSilmezSunucudaki;

  /// No description provided for @denemeNotlarin.
  ///
  /// In tr, this message translates to:
  /// **'Deneme notların'**
  String get denemeNotlarin;

  /// No description provided for @eksikYerOnerilerinVeYerlerHakkindaki.
  ///
  /// In tr, this message translates to:
  /// **'Eksik yer önerilerin ve yerler hakkındaki geri bildirimlerin, MOLA ekibi incelesin diye adsız hesabınla sunucuya gider; seçtiğin nokta ve yazdığın not da gider. \"Buradayım, yerini düzelt\" dersen yalnız o anki noktan gider. Önerdiğin yerin adı ve yaklaşık konumu yakındaki kâşiflere oylama için gösterilir; notun ve kim olduğun gösterilmez. Mola ölçümü telefonda kalır; onu yalnız sen \"Gönder\"e dokunursan paylaşırsın.'**
  String get eksikYerOnerilerinVeYerlerHakkindaki;

  /// No description provided for @bildirimdekiFotograflar.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimdeki fotoğraflar'**
  String get bildirimdekiFotograflar;

  /// No description provided for @bildirimeEklediginFotograflarTelefondaKucultulurKonum.
  ///
  /// In tr, this message translates to:
  /// **'Bildirime eklediğin fotoğraflar telefonda küçültülür; konum ve cihaz bilgisi silinir. Kapalı bir depoda durur, yalnız MOLA ekibi görür. İzin verdiysen ve ekip onaylarsa yerin sayfasında gösterilebilir; yüz ya da plaka görünen fotoğraflar yayımlanmaz.'**
  String get bildirimeEklediginFotograflarTelefondaKucultulurKonum;

  /// No description provided for @adsizHesapNumaran0.
  ///
  /// In tr, this message translates to:
  /// **'Adsız hesap numaran: {p0}'**
  String adsizHesapNumaran0(Object p0);

  /// No description provided for @verilerimiSil.
  ///
  /// In tr, this message translates to:
  /// **'Verilerimi sil'**
  String get verilerimiSil;

  /// No description provided for @m0Yuruyorsun.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yürüyorsun'**
  String m0Yuruyorsun(Object p0);

  /// No description provided for @birazOturupDinlenmeyeNeDersin.
  ///
  /// In tr, this message translates to:
  /// **'Biraz oturup dinlenmeye ne dersin?'**
  String get birazOturupDinlenmeyeNeDersin;

  /// No description provided for @yaninda0DaVar.
  ///
  /// In tr, this message translates to:
  /// **' Yanında {p0} da var.'**
  String yaninda0DaVar(Object p0);

  /// No description provided for @m01DkOtede2Var3.
  ///
  /// In tr, this message translates to:
  /// **'{p0} {p1} dk ötede {p2} var{p3}.{p4}'**
  String m01DkOtede2Var3(Object p0, Object p1, Object p2, Object p3, Object p4);

  /// No description provided for @m0BuradaGercekDunyayaDonVe.
  ///
  /// In tr, this message translates to:
  /// **'{p0} burada. Gerçek dünyaya dön ve keşfetmeye başla.'**
  String m0BuradaGercekDunyayaDonVe(Object p0);

  /// No description provided for @tarihiYerler.
  ///
  /// In tr, this message translates to:
  /// **'tarihî yerler'**
  String get tarihiYerler;

  /// No description provided for @muzeler2.
  ///
  /// In tr, this message translates to:
  /// **'müzeler'**
  String get muzeler2;

  /// No description provided for @yemeIcmeYerleri.
  ///
  /// In tr, this message translates to:
  /// **'yeme içme yerleri'**
  String get yemeIcmeYerleri;

  /// No description provided for @parklar.
  ///
  /// In tr, this message translates to:
  /// **'parklar'**
  String get parklar;

  /// No description provided for @seyirNoktalari2.
  ///
  /// In tr, this message translates to:
  /// **'seyir noktaları'**
  String get seyirNoktalari2;

  /// No description provided for @sahneler2.
  ///
  /// In tr, this message translates to:
  /// **'sahneler'**
  String get sahneler2;

  /// No description provided for @carsilar.
  ///
  /// In tr, this message translates to:
  /// **'çarşılar'**
  String get carsilar;

  /// No description provided for @zanaatAtolyeleri2.
  ///
  /// In tr, this message translates to:
  /// **'zanaat atölyeleri'**
  String get zanaatAtolyeleri2;

  /// No description provided for @buHafta0MolaninHicbiriDaha.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta {p0} molanın hiçbiri daha iyi gelmedi'**
  String buHafta0MolaninHicbiriDaha(Object p0);

  /// No description provided for @m0EnCok1.
  ///
  /// In tr, this message translates to:
  /// **'{p0}; en çok {p1}.'**
  String m0EnCok1(Object p0, Object p1);

  /// No description provided for @bugunkuMolanIyiGeldi.
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü molan iyi geldi.'**
  String get bugunkuMolanIyiGeldi;

  /// No description provided for @bugun0MolanIyiGeldi.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {p0} molan iyi geldi.'**
  String bugun0MolanIyiGeldi(Object p0);

  /// No description provided for @m0PuanKazandin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} puan kazandın'**
  String m0PuanKazandin(Object p0);

  /// No description provided for @m0Ve1.
  ///
  /// In tr, this message translates to:
  /// **'{p0} ve {p1}'**
  String m0Ve1(Object p0, Object p1);

  /// No description provided for @buHaftaninHedefiTamam.
  ///
  /// In tr, this message translates to:
  /// **'Bu haftanın hedefi tamam.'**
  String get buHaftaninHedefiTamam;

  /// No description provided for @buHafta01Gun2.
  ///
  /// In tr, this message translates to:
  /// **'Bu hafta {p0}/{p1} gün.'**
  String buHafta01Gun2(Object p0, Object p1);

  /// No description provided for @bugun012.
  ///
  /// In tr, this message translates to:
  /// **'Bugün {p0}.{p1} {p2}'**
  String bugun012(Object p0, Object p1, Object p2);

  /// No description provided for @digerYerler.
  ///
  /// In tr, this message translates to:
  /// **'Diğer yerler'**
  String get digerYerler;

  /// No description provided for @m0YerinHepsiTamam.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yerin hepsi tamam'**
  String m0YerinHepsiTamam(Object p0);

  /// No description provided for @m0Yerin1Tanesi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} yerin {p1} tanesi'**
  String m0Yerin1Tanesi(Object p0, Object p1);

  /// No description provided for @oncekiRotam.
  ///
  /// In tr, this message translates to:
  /// **'Önceki rotam'**
  String get oncekiRotam;

  /// No description provided for @rota2.
  ///
  /// In tr, this message translates to:
  /// **'Rota'**
  String get rota2;

  /// No description provided for @onerilenYuruyus0.
  ///
  /// In tr, this message translates to:
  /// **'Önerilen yürüyüş: {p0}'**
  String onerilenYuruyus0(Object p0);

  /// No description provided for @molaYuruyusu.
  ///
  /// In tr, this message translates to:
  /// **'Mola yürüyüşü'**
  String get molaYuruyusu;

  /// No description provided for @hemenKalktin.
  ///
  /// In tr, this message translates to:
  /// **'Hemen kalktın'**
  String get hemenKalktin;

  /// No description provided for @kesif0.
  ///
  /// In tr, this message translates to:
  /// **'Keşif: {p0}'**
  String kesif0(Object p0);

  /// No description provided for @damgaSeti0.
  ///
  /// In tr, this message translates to:
  /// **'Damga seti: {p0}'**
  String damgaSeti0(Object p0);

  /// No description provided for @buSurumSunucuyaBagliDegil.
  ///
  /// In tr, this message translates to:
  /// **'Bu sürüm sunucuya bağlı değil; verilerin yalnız bu telefonda durur ve uygulamayı silince silinir.'**
  String get buSurumSunucuyaBagliDegil;

  /// No description provided for @degerlendirmemiSil.
  ///
  /// In tr, this message translates to:
  /// **'Değerlendirmemi sil'**
  String get degerlendirmemiSil;

  /// No description provided for @onceYerinAdiniYaz.
  ///
  /// In tr, this message translates to:
  /// **'Önce yerin adını yaz.'**
  String get onceYerinAdiniYaz;

  /// No description provided for @telefonundan112yiAra.
  ///
  /// In tr, this message translates to:
  /// **'Telefonundan 112\'yi ara.'**
  String get telefonundan112yiAra;

  /// No description provided for @tekYeriTamam.
  ///
  /// In tr, this message translates to:
  /// **'Tek yeri tamam'**
  String get tekYeriTamam;

  /// No description provided for @hikayedeVikipediMaddesi0.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyede Vikipedi\'deki \"{p0}\" maddesinden yararlanıldı (CC BY-SA 4.0).'**
  String hikayedeVikipediMaddesi0(Object p0);

  /// No description provided for @hikayeninKaynaklari.
  ///
  /// In tr, this message translates to:
  /// **'Hikâyenin kaynakları:'**
  String get hikayeninKaynaklari;

  /// No description provided for @kiloAraligi.
  ///
  /// In tr, this message translates to:
  /// **'25 ile 300 kg arasında bir sayı yaz.'**
  String get kiloAraligi;

  /// No description provided for @oncekiCumle.
  ///
  /// In tr, this message translates to:
  /// **'Önceki cümle'**
  String get oncekiCumle;

  /// No description provided for @sonrakiCumle.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki cümle'**
  String get sonrakiCumle;

  /// No description provided for @m0HaritadanCikti.
  ///
  /// In tr, this message translates to:
  /// **'{p0} haritadan çıktı.'**
  String m0HaritadanCikti(Object p0);

  /// No description provided for @cevrimdisiHaritaSilinsinMi.
  ///
  /// In tr, this message translates to:
  /// **'Bu şehrin çevrimdışı haritası silinsin mi? İnternet yokken yeniden indirilemez.'**
  String get cevrimdisiHaritaSilinsinMi;

  /// No description provided for @paylasimlarYuklenemedi.
  ///
  /// In tr, this message translates to:
  /// **'Paylaşımlar yüklenemedi. İnternet bağlantını kontrol et.'**
  String get paylasimlarYuklenemedi;

  /// No description provided for @baziPaylasimlarYuklenemedi.
  ///
  /// In tr, this message translates to:
  /// **'Bazı paylaşımlar yüklenemedi.'**
  String get baziPaylasimlarYuklenemedi;

  /// No description provided for @yeniHesapSiniri.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yeni olduğu için bugünlük bu kadar. Yarın daha çok paylaşabilirsin.'**
  String get yeniHesapSiniri;

  /// No description provided for @bugunlukSinirDoldu.
  ///
  /// In tr, this message translates to:
  /// **'Bugünlük sınırın doldu. Yarın yeniden deneyebilirsin.'**
  String get bugunlukSinirDoldu;

  /// No description provided for @odulIcinHesapUygunDegil.
  ///
  /// In tr, this message translates to:
  /// **'Ödül almak için hesabın en az 7 günlük olmalı. Haftada en çok 3 ödül alabilirsin.'**
  String get odulIcinHesapUygunDegil;

  /// No description provided for @sikayetler.
  ///
  /// In tr, this message translates to:
  /// **'Şikâyetler'**
  String get sikayetler;

  /// No description provided for @sikayetYok.
  ///
  /// In tr, this message translates to:
  /// **'Bakılacak şikâyet yok.'**
  String get sikayetYok;

  /// No description provided for @sikayetKalsin.
  ///
  /// In tr, this message translates to:
  /// **'Kalsın'**
  String get sikayetKalsin;

  /// No description provided for @sikayetKaldir.
  ///
  /// In tr, this message translates to:
  /// **'Kaldır'**
  String get sikayetKaldir;

  /// No description provided for @sikayetKaldirilsinMi.
  ///
  /// In tr, this message translates to:
  /// **'Bu içerik kaldırılsın mı? Kimse göremez.'**
  String get sikayetKaldirilsinMi;

  /// No description provided for @sikayetGizlendi.
  ///
  /// In tr, this message translates to:
  /// **'Şikâyetle gizlendi'**
  String get sikayetGizlendi;

  /// No description provided for @yayinKorumasi.
  ///
  /// In tr, this message translates to:
  /// **'Yayın koruması'**
  String get yayinKorumasi;

  /// No description provided for @yayinKorumasiAcik.
  ///
  /// In tr, this message translates to:
  /// **'Açık: yeni hesapların oyu 3 gün sonra sayılır, ilk gün daha az paylaşabilirler.'**
  String get yayinKorumasiAcik;

  /// No description provided for @yayinKorumasiKapali.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı: deneme döneminde oy ve puan kısıtlanmaz. Uygulamayı yayına çıkarırken aç.'**
  String get yayinKorumasiKapali;

  /// No description provided for @yoneticiKoduKisa.
  ///
  /// In tr, this message translates to:
  /// **'Yönetici kodun kısa. En az 16 karakterlik bir kod, başkalarının denemeleri yüzünden beklemeni önler.'**
  String get yoneticiKoduKisa;

  /// No description provided for @saatiBilinmiyor.
  ///
  /// In tr, this message translates to:
  /// **'Saati bilinmiyor'**
  String get saatiBilinmiyor;

  /// No description provided for @ucretiBilinmiyor.
  ///
  /// In tr, this message translates to:
  /// **'Ücreti bilinmiyor'**
  String get ucretiBilinmiyor;

  /// No description provided for @fotograf0.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf: {p0}'**
  String fotograf0(Object p0);

  /// No description provided for @gezginlerden.
  ///
  /// In tr, this message translates to:
  /// **'Gezginlerden'**
  String get gezginlerden;

  /// No description provided for @notBirak.
  ///
  /// In tr, this message translates to:
  /// **'Not bırak'**
  String get notBirak;

  /// No description provided for @tumunuGor.
  ///
  /// In tr, this message translates to:
  /// **'Tümünü gör'**
  String get tumunuGor;

  /// No description provided for @yerNotuYok.
  ///
  /// In tr, this message translates to:
  /// **'Burası için henüz not yok.'**
  String get yerNotuYok;

  /// No description provided for @notlarYuklenemedi.
  ///
  /// In tr, this message translates to:
  /// **'Notlar yüklenemedi.'**
  String get notlarYuklenemedi;

  /// No description provided for @yerSesiGezginden.
  ///
  /// In tr, this message translates to:
  /// **'Bir gezgin anlatıyor'**
  String get yerSesiGezginden;

  /// No description provided for @fotografKisa.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf'**
  String get fotografKisa;

  /// No description provided for @bilgiYanlisAciklama.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sayfasında yanlış olan ne? Doğrusunu biliyorsan onu da yaz. Bunu yalnız MOLA ekibi görür.'**
  String bilgiYanlisAciklama(Object p0);

  /// No description provided for @kulturelDegilAciklama.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sence neden kültürel bir yer değil? Yazmak zorunda değilsin. Bunu yalnız MOLA ekibi görür.'**
  String kulturelDegilAciklama(Object p0);

  /// No description provided for @fotografPaylasAciklama.
  ///
  /// In tr, this message translates to:
  /// **'{p0} fotoğrafını öbür gezginlerle paylaş. MOLA ekibi onaylayınca yerin sayfasında ve Akış\'ta görünür, 100 puan kazanırsın. Ayın en çok teşekkür alan fotoğrafı gelecek ay boyunca bu yerin kapağı olur; seninki olursa 100 puan daha.'**
  String fotografPaylasAciklama(Object p0);

  /// No description provided for @yanlisOlanBilgi.
  ///
  /// In tr, this message translates to:
  /// **'Yanlış olan bilgi'**
  String get yanlisOlanBilgi;

  /// No description provided for @onceYanlisiYaz.
  ///
  /// In tr, this message translates to:
  /// **'Önce neyin yanlış olduğunu yaz.'**
  String get onceYanlisiYaz;

  /// No description provided for @fotografIncelenecek.
  ///
  /// In tr, this message translates to:
  /// **'Teşekkürler. Fotoğrafın incelendikten sonra yayınlanır.'**
  String get fotografIncelenecek;

  /// No description provided for @kasifAdin.
  ///
  /// In tr, this message translates to:
  /// **'Kâşif adın (isteğe bağlı)'**
  String get kasifAdin;

  /// No description provided for @kasifAdinAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Onaylanınca katkının altında \"Kâşif: adın\" yazar, herkes görür. Takma ad olabilir; boş bırakırsan adsız yayınlanır.'**
  String get kasifAdinAciklama;

  /// No description provided for @kasifAdiKurali.
  ///
  /// In tr, this message translates to:
  /// **'Ad 2-40 harf olmalı; bağlantı, @ ya da / içermemeli.'**
  String get kasifAdiKurali;

  /// No description provided for @kasif0.
  ///
  /// In tr, this message translates to:
  /// **'Kâşif: {p0}'**
  String kasif0(Object p0);

  /// No description provided for @katkiGittiAdYazilamadi.
  ///
  /// In tr, this message translates to:
  /// **'Gönderdiğin bize ulaştı ama adın yazılamadı; onaylanırsa adsız yayınlanır.'**
  String get katkiGittiAdYazilamadi;

  /// No description provided for @ayinKapagiKasif.
  ///
  /// In tr, this message translates to:
  /// **'Ayın kapağı · Kâşif: {p0}'**
  String ayinKapagiKasif(Object p0);

  /// No description provided for @buAyinSarkisi.
  ///
  /// In tr, this message translates to:
  /// **'Bu ayın şarkısı'**
  String get buAyinSarkisi;

  /// No description provided for @buAyinOylamasi.
  ///
  /// In tr, this message translates to:
  /// **'Bu ayın oylaması'**
  String get buAyinOylamasi;

  /// No description provided for @sarkiKazanirsa.
  ///
  /// In tr, this message translates to:
  /// **'Bu ay en çok oy alan şarkı {p0} boyunca şehrin şarkısı olur, gönderen 100 puan kazanır. Oylar her ay baştan sayılır.'**
  String sarkiKazanirsa(Object p0);

  /// No description provided for @sarkiGonderAciklama.
  ///
  /// In tr, this message translates to:
  /// **'MOLA ekibi inceler; sorun yoksa 100 puan kazanırsın ve şarkın oylamaya açılır. Bu ay en çok oyu alırsa {p0} boyunca adınla birlikte şehrin şarkısı olur ve 100 puan daha kazanırsın.'**
  String sarkiGonderAciklama(Object p0);

  /// No description provided for @yerelAnlatimAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Kitaplarda yazmayan ama buranın insanlarının bildiği yerler. Anlattığın yer onaylanırsa MOLA\'ya eklenir, istersen kâşifi olarak adın yazılır ve 100 puan kazanırsın. Doğruladığın yer onaylanırsa 20 puan.'**
  String get yerelAnlatimAciklama;

  /// No description provided for @yerelAnlatimSonucu.
  ///
  /// In tr, this message translates to:
  /// **'3 gezgin \"Burayı biliyorum\" deyince MOLA ekibi inceler. Sorun yoksa yer MOLA\'ya eklenir, şehrin sayfasında ve Akış\'ta görünür, 100 puan kazanırsın.'**
  String get yerelAnlatimSonucu;

  /// No description provided for @katkiFotograf.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf: Onaylanınca yerin sayfasında ve Akış\'ta görünür, 100 puan. Ayın en çok teşekkür alanı gelecek ay boyunca o yerin kapağı olur, 100 puan daha.'**
  String get katkiFotograf;

  /// No description provided for @katkiSes.
  ///
  /// In tr, this message translates to:
  /// **'Ses: Bir yeri kendi sesinle anlatırsın; onaylanınca MOLA\'ya eklenir, yerin sayfasında ve Akış\'ta herkes dinler. 100 puan.'**
  String get katkiSes;

  /// No description provided for @katkiYerelAnlatim.
  ///
  /// In tr, this message translates to:
  /// **'Yerel anlatım: Kitaplarda olmayan bir yeri anlatırsın; 3 kişi doğrulayıp onaylanınca MOLA\'ya eklenir. Sana 100, doğrulayana 20 puan.'**
  String get katkiYerelAnlatim;

  /// No description provided for @katkiSarki.
  ///
  /// In tr, this message translates to:
  /// **'Şarkı: Kendi şarkını ya da seslendirdiğin anonim bir eseri gönderirsin; onaylanınca oylamaya açılır, 100 puan. Ayın en çok oy alanı gelecek ay boyunca şehrin şarkısı olur, 100 puan daha.'**
  String get katkiSarki;

  /// No description provided for @katkiRota.
  ///
  /// In tr, this message translates to:
  /// **'Rota: Gezdiğin yerleri rota olarak paylaşırsın; biri rotanın yarısını yürüyünce 10 puan.'**
  String get katkiRota;

  /// No description provided for @konumundan.
  ///
  /// In tr, this message translates to:
  /// **'Konumundan'**
  String get konumundan;

  /// No description provided for @yolda.
  ///
  /// In tr, this message translates to:
  /// **'Yolda:'**
  String get yolda;

  /// No description provided for @varis0.
  ///
  /// In tr, this message translates to:
  /// **'varış {p0}'**
  String varis0(Object p0);

  /// No description provided for @duzYol.
  ///
  /// In tr, this message translates to:
  /// **'Düz yol'**
  String get duzYol;

  /// No description provided for @hafifYokus.
  ///
  /// In tr, this message translates to:
  /// **'Hafif yokuş'**
  String get hafifYokus;

  /// No description provided for @dikYokus.
  ///
  /// In tr, this message translates to:
  /// **'Dik yokuş'**
  String get dikYokus;

  /// No description provided for @yuzde0.
  ///
  /// In tr, this message translates to:
  /// **'%{p0}'**
  String yuzde0(Object p0);

  /// No description provided for @aydinlik.
  ///
  /// In tr, this message translates to:
  /// **'aydınlık'**
  String get aydinlik;

  /// No description provided for @enKisa.
  ///
  /// In tr, this message translates to:
  /// **'En kısa'**
  String get enKisa;

  /// No description provided for @enDuz.
  ///
  /// In tr, this message translates to:
  /// **'En düz'**
  String get enDuz;

  /// No description provided for @enAydinlik.
  ///
  /// In tr, this message translates to:
  /// **'En aydınlık'**
  String get enAydinlik;

  /// No description provided for @ardindan.
  ///
  /// In tr, this message translates to:
  /// **'Ardından'**
  String get ardindan;

  /// No description provided for @solaDon.
  ///
  /// In tr, this message translates to:
  /// **'Sola dön'**
  String get solaDon;

  /// No description provided for @sagaDon.
  ///
  /// In tr, this message translates to:
  /// **'Sağa dön'**
  String get sagaDon;

  /// No description provided for @hafifSolaDon.
  ///
  /// In tr, this message translates to:
  /// **'Hafif sola dön'**
  String get hafifSolaDon;

  /// No description provided for @hafifSagaDon.
  ///
  /// In tr, this message translates to:
  /// **'Hafif sağa dön'**
  String get hafifSagaDon;

  /// No description provided for @keskinSolaDon.
  ///
  /// In tr, this message translates to:
  /// **'Keskin sola dön'**
  String get keskinSolaDon;

  /// No description provided for @keskinSagaDon.
  ///
  /// In tr, this message translates to:
  /// **'Keskin sağa dön'**
  String get keskinSagaDon;

  /// No description provided for @geriDon.
  ///
  /// In tr, this message translates to:
  /// **'Geri dön'**
  String get geriDon;

  /// No description provided for @duzDevamEt.
  ///
  /// In tr, this message translates to:
  /// **'Düz devam et'**
  String get duzDevamEt;

  /// No description provided for @tarifSesiniKapat.
  ///
  /// In tr, this message translates to:
  /// **'Tarifin sesini kapat'**
  String get tarifSesiniKapat;

  /// No description provided for @tarifSesiniAc.
  ///
  /// In tr, this message translates to:
  /// **'Tarifin sesini aç'**
  String get tarifSesiniAc;

  /// No description provided for @yolAyrintilariniAc.
  ///
  /// In tr, this message translates to:
  /// **'Yol ayrıntılarını aç'**
  String get yolAyrintilariniAc;

  /// No description provided for @yolAyrintilariniKapat.
  ///
  /// In tr, this message translates to:
  /// **'Yol ayrıntılarını kapat'**
  String get yolAyrintilariniKapat;

  /// No description provided for @rotaninTamaminiGoster.
  ///
  /// In tr, this message translates to:
  /// **'Rotanın tamamını göster'**
  String get rotaninTamaminiGoster;

  /// No description provided for @m0BaskaUygulamadaAcilir.
  ///
  /// In tr, this message translates to:
  /// **'{p0}, başka harita uygulamasında açılır'**
  String m0BaskaUygulamadaAcilir(Object p0);

  /// No description provided for @yer0Yola1Uzakta.
  ///
  /// In tr, this message translates to:
  /// **'{p0}, yola {p1} uzakta'**
  String yer0Yola1Uzakta(Object p0, Object p1);

  /// No description provided for @hemenYaninda.
  ///
  /// In tr, this message translates to:
  /// **'Hemen yanında:'**
  String get hemenYaninda;

  /// No description provided for @vapuraBin.
  ///
  /// In tr, this message translates to:
  /// **'Vapura bin'**
  String get vapuraBin;

  /// No description provided for @m0VapurunaBin.
  ///
  /// In tr, this message translates to:
  /// **'{p0} vapuruna bin'**
  String m0VapurunaBin(Object p0);

  /// No description provided for @rotayaEkle.
  ///
  /// In tr, this message translates to:
  /// **'Rotaya ekle'**
  String get rotayaEkle;

  /// No description provided for @durak0.
  ///
  /// In tr, this message translates to:
  /// **'Durak: {p0}'**
  String durak0(Object p0);

  /// No description provided for @m0DuragaUgrayarak.
  ///
  /// In tr, this message translates to:
  /// **'{p0} durağa uğrayarak'**
  String m0DuragaUgrayarak(Object p0);

  /// No description provided for @duraginYol0.
  ///
  /// In tr, this message translates to:
  /// **'Durağın: {p0}'**
  String duraginYol0(Object p0);

  /// No description provided for @duragin.
  ///
  /// In tr, this message translates to:
  /// **'Durağın'**
  String get duragin;

  /// No description provided for @duragaUgrayanYolYok.
  ///
  /// In tr, this message translates to:
  /// **'Bu durağa uğrayan bir yol bulunamadı'**
  String get duragaUgrayanYolYok;

  /// No description provided for @haritaninHiziniGoster.
  ///
  /// In tr, this message translates to:
  /// **'Haritanın hızını göster'**
  String get haritaninHiziniGoster;

  /// No description provided for @haritaninHiziniGosterAciklama.
  ///
  /// In tr, this message translates to:
  /// **'Haritanın üstünde saniyede kaç kare çizildiği yazar'**
  String get haritaninHiziniGosterAciklama;

  /// No description provided for @haritayiKaydirHizOlculsun.
  ///
  /// In tr, this message translates to:
  /// **'Haritayı kaydır, hız ölçülsün'**
  String get haritayiKaydirHizOlculsun;

  /// No description provided for @m0KareSaniyeEnAz1M2Ms.
  ///
  /// In tr, this message translates to:
  /// **'{p0} kare/sn · en az {p1} · {p2} ms · bağlama {p3}'**
  String m0KareSaniyeEnAz1M2Ms(Object p0, Object p1, Object p2, Object p3);

  /// No description provided for @henuzPuanYokIlkPuaniSenVer.
  ///
  /// In tr, this message translates to:
  /// **'Henüz puan yok, ilk puanı sen ver.'**
  String get henuzPuanYokIlkPuaniSenVer;

  /// No description provided for @puan3KisiDegerlendirinceGorunur.
  ///
  /// In tr, this message translates to:
  /// **'Puan, 3 kişi değerlendirince görünür.'**
  String get puan3KisiDegerlendirinceGorunur;

  /// No description provided for @burayaGidinceDegerlendirebilirsin.
  ///
  /// In tr, this message translates to:
  /// **'Buraya gidince değerlendirebilirsin. Ziyaretinden sonra 7 gün süren var.'**
  String get burayaGidinceDegerlendirebilirsin;

  /// No description provided for @enAzVapur.
  ///
  /// In tr, this message translates to:
  /// **'En az vapur'**
  String get enAzVapur;

  /// No description provided for @yokusluYol.
  ///
  /// In tr, this message translates to:
  /// **'Yokuşlu'**
  String get yokusluYol;

  /// No description provided for @yolCizilemedi.
  ///
  /// In tr, this message translates to:
  /// **'Yol çizilemedi. Kesik çizgi yalnız yönü gösteriyor; biraz sonra yeniden dene.'**
  String get yolCizilemedi;

  /// No description provided for @hataKayitlari.
  ///
  /// In tr, this message translates to:
  /// **'Hata kayıtları'**
  String get hataKayitlari;

  /// No description provided for @hataYok.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı hata yok.'**
  String get hataYok;

  /// No description provided for @hatalariKopyala.
  ///
  /// In tr, this message translates to:
  /// **'Hepsini kopyala'**
  String get hatalariKopyala;

  /// No description provided for @m0Bank.
  ///
  /// In tr, this message translates to:
  /// **'{p0} bank'**
  String m0Bank(int p0);

  /// No description provided for @m0Merdiven.
  ///
  /// In tr, this message translates to:
  /// **'{p0} merdiven'**
  String m0Merdiven(int p0);

  /// No description provided for @ilki0Sonra.
  ///
  /// In tr, this message translates to:
  /// **'ilki {p0} sonra'**
  String ilki0Sonra(Object p0);

  /// No description provided for @uzaklik0Sonra.
  ///
  /// In tr, this message translates to:
  /// **'{p0} sonra'**
  String uzaklik0Sonra(Object p0);

  /// No description provided for @m0MCikis.
  ///
  /// In tr, this message translates to:
  /// **'{p0} m çıkış'**
  String m0MCikis(Object p0);

  /// No description provided for @enDik0Yuzde1Derece2.
  ///
  /// In tr, this message translates to:
  /// **'en dik {p0}, %{p1} ({p2}°)'**
  String enDik0Yuzde1Derece2(Object p0, Object p1, Object p2);

  /// No description provided for @km0De.
  ///
  /// In tr, this message translates to:
  /// **'{p0}. km\'de'**
  String km0De(Object p0);

  /// No description provided for @metre0De.
  ///
  /// In tr, this message translates to:
  /// **'{p0}. metrede'**
  String metre0De(Object p0);

  /// No description provided for @vapur0SeferSaatlerineBak.
  ///
  /// In tr, this message translates to:
  /// **'Vapur: {p0} (sefer saatlerine bak)'**
  String vapur0SeferSaatlerineBak(Object p0);

  /// No description provided for @vapurVarSeferSaatlerineBak.
  ///
  /// In tr, this message translates to:
  /// **'Vapur var (sefer saatlerine bak)'**
  String get vapurVarSeferSaatlerineBak;

  /// No description provided for @vapurBeklemesiSureyeEklenmedi.
  ///
  /// In tr, this message translates to:
  /// **'Vapuru bekleme süresi eklenmedi'**
  String get vapurBeklemesiSureyeEklenmedi;

  /// No description provided for @ayrintilarIcinDokun.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıntılar için dokun'**
  String get ayrintilarIcinDokun;

  /// No description provided for @m0IskelesindeIn.
  ///
  /// In tr, this message translates to:
  /// **'{p0} İskelesi\'nde in, yola devam et'**
  String m0IskelesindeIn(String p0);

  /// No description provided for @buradayimYeriniDuzelt.
  ///
  /// In tr, this message translates to:
  /// **'Buradayım, yerini düzelt'**
  String get buradayimYeriniDuzelt;

  /// No description provided for @buradayimGonder.
  ///
  /// In tr, this message translates to:
  /// **'Buradayım, gönder'**
  String get buradayimGonder;

  /// No description provided for @p0HaritadaSenden1UzaktaGorunuyor.
  ///
  /// In tr, this message translates to:
  /// **'{p0} haritada senden {p1} uzakta görünüyor. Şu an başındaysan bulunduğun noktayı doğru yer olarak önerebilirsin.\n\nYalnız bu nokta gönderilir. MOLA ekibi onaylamadan harita değişmez.'**
  String p0HaritadaSenden1UzaktaGorunuyor(Object p0, Object p1);

  /// No description provided for @yerDuzeltmeleri.
  ///
  /// In tr, this message translates to:
  /// **'Yer düzeltmeleri'**
  String get yerDuzeltmeleri;

  /// No description provided for @onayBekleyenDuzeltmeYok.
  ///
  /// In tr, this message translates to:
  /// **'Onay bekleyen yer düzeltmesi yok.'**
  String get onayBekleyenDuzeltmeYok;

  /// No description provided for @p0Kayacak.
  ///
  /// In tr, this message translates to:
  /// **'{p0} kayacak'**
  String p0Kayacak(Object p0);

  /// No description provided for @p0KisiOnerdi.
  ///
  /// In tr, this message translates to:
  /// **'{p0} kişi önerdi'**
  String p0KisiOnerdi(Object p0);

  /// No description provided for @haritadaBak.
  ///
  /// In tr, this message translates to:
  /// **'Haritada bak'**
  String get haritadaBak;
}

class _MetinlerDelegate extends LocalizationsDelegate<Metinler> {
  const _MetinlerDelegate();

  @override
  Future<Metinler> load(Locale locale) {
    return SynchronousFuture<Metinler>(lookupMetinler(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_MetinlerDelegate old) => false;
}

Metinler lookupMetinler(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return MetinlerAr();
    case 'en':
      return MetinlerEn();
    case 'tr':
      return MetinlerTr();
  }

  throw FlutterError(
    'Metinler.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
