// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'metinler.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class MetinlerEn extends Metinler {
  MetinlerEn([String locale = 'en']) : super(locale);

  @override
  String yilinMolaSi0(Object p0) {
    return 'My $p0 on MOLA';
  }

  @override
  String m0KmYurudum(Object p0) {
    return 'I walked $p0 km';
  }

  @override
  String m0YerKesfettim(Object p0) {
    return 'I discovered $p0 places';
  }

  @override
  String enCokDolastigimSemt0(Object p0) {
    return 'Where I wandered most: $p0';
  }

  @override
  String ilkDuragim0(Object p0) {
    return 'First stop: $p0';
  }

  @override
  String get sut => 'milk';

  @override
  String get yumurta => 'egg';

  @override
  String get kuruyemis => 'tree nuts';

  @override
  String get yerFistigi => 'peanut';

  @override
  String get susam => 'sesame';

  @override
  String get soya => 'soy';

  @override
  String get balik => 'fish';

  @override
  String get kabukluDenizUrunu => 'crustaceans';

  @override
  String get yumusakca => 'molluscs';

  @override
  String get kereviz => 'celery';

  @override
  String get hardal => 'mustard';

  @override
  String get sulfit => 'sulphites';

  @override
  String get aciBakla => 'lupin';

  @override
  String get et => 'meat';

  @override
  String get tekerlekliSandalyeyeUygunTuvaletiVar =>
      ' Has a wheelchair-accessible toilet.';

  @override
  String get girisiTekerlekliSandalyeyeUygun =>
      'Wheelchair-accessible entrance.';

  @override
  String get girisiKismenUygunBirBasamakYa =>
      'Partly accessible entrance: there may be a step or a narrow way in.';

  @override
  String get giristeBasamakVarTekerlekliSandalyeyleGirilemiyor =>
      'There are steps at the entrance; not wheelchair accessible.';

  @override
  String get openstreetmap => '(OpenStreetMap)';

  @override
  String get umumiTuvalet => 'Public toilet';

  @override
  String get akuluSandalyeSarjNoktasi => 'Wheelchair charging point';

  @override
  String get durak => 'Stop';

  @override
  String get havalimani => 'Airport';

  @override
  String get otogar => 'Bus terminal';

  @override
  String get minibusVeDolmusDuragi => 'Minibus stop';

  @override
  String ucret0(Object p0) {
    return 'Fee: $p0';
  }

  @override
  String get ucretli => 'Paid';

  @override
  String get ucretsiz => 'Free';

  @override
  String get ucretBilgisiYok => 'No fee information';

  @override
  String get tekerlekliSandalyeyeUygun => 'Wheelchair accessible';

  @override
  String get tekerlekliSandalyeyeKismenUygun => 'Partly wheelchair accessible';

  @override
  String get tekerlekliSandalyeyeUygunDegil => 'Not wheelchair accessible';

  @override
  String get bebekBakimYeriVar => 'Baby changing available';

  @override
  String get herZamanAcik => 'Open 24 hours';

  @override
  String saatler0(Object p0) {
    return 'Hours: $p0';
  }

  @override
  String sorumluKurum0(Object p0) {
    return 'Responsible body: $p0';
  }

  @override
  String kaynak0(Object p0) {
    return 'Source: $p0';
  }

  @override
  String m0Tuvalet(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 toilets',
      one: '1 toilet',
    );
    return '$_temp0';
  }

  @override
  String get hanlar => 'Caravanserais';

  @override
  String get hamamlar => 'Bathhouses';

  @override
  String get kiliseler => 'Churches';

  @override
  String get sinagoglar => 'Synagogues';

  @override
  String get camiler => 'Mosques';

  @override
  String get kalelerVeSurlar => 'Castles and walls';

  @override
  String get cesmelerVeSebiller => 'Fountains';

  @override
  String get turbeler => 'Tombs';

  @override
  String get konaklarVeKoskler => 'Mansions';

  @override
  String get muzeler => 'Museums';

  @override
  String get carsilarVePazarlar => 'Bazaars and markets';

  @override
  String get seyirNoktalari => 'Viewpoints';

  @override
  String get parklarVeDoga => 'Parks and nature';

  @override
  String get sahneler => 'Stages';

  @override
  String get zanaatAtolyeleri => 'Craft workshops';

  @override
  String get lezzetDuraklari => 'Food stops';

  @override
  String m0OyEnAz1Gerekli(Object p0, Object p1, Object p2) {
    return '$p0 votes · $p1 needed · $p2 days left';
  }

  @override
  String get suAnAcik => 'Open';

  @override
  String suAnAcikKapanis0(Object p0) {
    return 'Open - closes $p0';
  }

  @override
  String sonGiris01DkKaldi(Object p0, Object p1) {
    return 'Last entry $p0, $p1 min left';
  }

  @override
  String m0DkSonraKapaniyor(Object p0) {
    return 'Closes in $p0 min';
  }

  @override
  String girislerBittiKapanis0(Object p0) {
    return 'No more entry - closes $p0';
  }

  @override
  String kapaliAcilis0(String p0) {
    return 'Closed - opens $p0';
  }

  @override
  String get suAnKapali => 'Closed';

  @override
  String get hikayesiniDinlemekIcinDokun => 'Tap to hear its story.';

  @override
  String get yakindakiHikayeler => 'Nearby stories';

  @override
  String get birKulturNoktasinin50MetreYakinina =>
      'When you are within 50 metres of a cultural spot';

  @override
  String get varis => 'Arrival';

  @override
  String get baskaBirHaritaUygulamasiylaGidilenHedefe =>
      'Once, when you reach a destination you went to with another maps app';

  @override
  String get karsilama => 'Welcome';

  @override
  String get gitmekIstediginYerlerinSehrineGelinceYa =>
      'When you arrive in the city of places you want to visit, or return to a favourite neighbourhood months later';

  @override
  String get yuruyusOnerisi => 'Walk suggestion';

  @override
  String get uzunSureAyniYerdeKalincaYakindaki =>
      'Once, with nearby places, when you stay in one spot for a long time';

  @override
  String m0Yanindasin(Object p0) {
    return 'You are next to $p0';
  }

  @override
  String get dinle => 'Listen';

  @override
  String varmakUzeresin0(Object p0) {
    return 'Almost there: $p0';
  }

  @override
  String get m1SaatSus => 'Quiet for 1 hour';

  @override
  String get bugunSus => 'Quiet for today';

  @override
  String get gunSonuOzeti => 'End of day summary';

  @override
  String get aksamOGunYuruduysenYaDa =>
      'Once in the evening, if you walked or visited a place that day';

  @override
  String get hava => 'Weather';

  @override
  String get cikmadanOnceHavaNotuVeGezerken =>
      'A weather note before you head out, and a suggestion when the weather turns hard';

  @override
  String get sesKaydi => 'Audio recording';

  @override
  String get cihazinSesiyleOkunuyorSesKaydiYakinda =>
      'Read by your device; recording coming soon';

  @override
  String m0Civari(Object p0) {
    return 'around $p0';
  }

  @override
  String m01Arasi(Object p0, Object p1) {
    return 'between $p0 and $p1';
  }

  @override
  String get ve => ' and ';

  @override
  String gunesCokGucluUv0Sapka(Object p0) {
    return 'The sun is very strong (UV $p0). Hat, sunglasses and sunscreen; choose the shade around midday.';
  }

  @override
  String gunesOrtaGucluUv0Sapka(Object p0) {
    return 'The sun is moderate to strong (UV $p0). A hat and sunscreen are a good idea.';
  }

  @override
  String m0YagmurBekleniyorEnYuksekOlasilik(Object p0, Object p1, Object p2) {
    return 'Rain is likely $p0, up to $p1% ($p2). Take an umbrella.';
  }

  @override
  String hissedilenSicaklik01CBugun(Object p0, Object p1) {
    return 'Feels like $p0-$p1°C. A great day for exploring.';
  }

  @override
  String get yarinCikmadanOnce => 'Before you head out tomorrow';

  @override
  String get bugunCikmadanOnce => 'Before you head out today';

  @override
  String havaCokSicakHissedilen0C(Object p0) {
    return 'It is very hot: feels like $p0°C';
  }

  @override
  String havaSogukHissedilen0C(Object p0) {
    return 'It is cold: feels like $p0°C';
  }

  @override
  String get birSureGolgedeDinlenmekVeSu =>
      'Resting in the shade for a while and drinking water will do you good.';

  @override
  String get sicakBirYerdeKisaBirMola =>
      'A short break somewhere warm will do you good.';

  @override
  String get icerisiSerin => 'it is cool inside';

  @override
  String get icerisiSicak => 'it is warm inside';

  @override
  String get oturupSogukBirSeyIcebilirsin =>
      'you can sit down with a cold drink';

  @override
  String get oturupSicakBirSeyIcebilirsin =>
      'you can sit down with a hot drink';

  @override
  String m0DkOtede12Biraz(Object p0, Object p1, Object p2) {
    return '$p1 is $p0 min away and $p2. A little rest will do you good.';
  }

  @override
  String hissedilen0C(Object p0) {
    return 'feels like $p0°C';
  }

  @override
  String yagisOlasiligi0(Object p0) {
    return '$p0% chance of rain';
  }

  @override
  String ruzgar0KmSa(Object p0) {
    return 'wind $p0 km/h';
  }

  @override
  String get buzlanmaOlabilir => 'possible ice';

  @override
  String get kesifIcinIyi => 'Good for exploring';

  @override
  String get kesifSinirliIceridekiYerlerDahaRahat =>
      'Exploring is limited: indoor places are more comfortable';

  @override
  String get disariCikmamakSanaIyiGelecektir => 'Staying in will do you good';

  @override
  String m0MetreSonra1(Object p0, Object p1) {
    return 'In $p0 metres, $p1';
  }

  @override
  String get molaYuruyuste => 'MOLA is walking with you';

  @override
  String get yakindakiHikayeleriHaberVermekIcinKonumun =>
      'Your location is tracked to tell you about nearby stories.';

  @override
  String get yuruyus => 'Walk';

  @override
  String get yokussuzDuzBirYol => 'A flat route, no steep hills';

  @override
  String m0DikYokusEnDikYerde(Object p0, Object p1) {
    return '$p0 of steep uphill ($p1% at its steepest)';
  }

  @override
  String toplam0MTirmanis(Object p0) {
    return '$p0 m climb in total';
  }

  @override
  String hafifYokus0(Object p0) {
    return 'Gentle slopes · $p0';
  }

  @override
  String get mapboxOpenstreetmapKatkicilari =>
      '© Mapbox © OpenStreetMap contributors';

  @override
  String get haritaAnahtariYokOpenstreetmapKatkicilari =>
      'No map key · © OpenStreetMap contributors';

  @override
  String m1SaatSonra0OnundeBulusuyorsunuz(Object p0) {
    return 'You meet at $p0 in 1 hour.';
  }

  @override
  String get birlikteYuruyus => 'Walk together';

  @override
  String bugunBirYerSecmekYerine0(Object p0, Object p1, Object p2) {
    return 'Instead of picking a place today, walk towards $p0; in $p1 minutes you will pass $p2 MOLA places.';
  }

  @override
  String bugunBirYerSecmekYerine02(Object p0, Object p1, Object p2) {
    return 'Instead of picking a place today, head $p0; in $p1 minutes you will pass $p2 MOLA places.';
  }

  @override
  String m0Buradasin(Object p0) {
    return 'You\'ve been here $p0';
  }

  @override
  String m0Yaninda1VarOnceParkta(Object p0, Object p1) {
    return '$p0 $p1 is right next to it; walk in the park first, then rest here.';
  }

  @override
  String get kisaBirYuruyusIyiGelir => 'A short walk will do you good.';

  @override
  String m0Kalkip10DakikaYurursenPuan(Object p0) {
    return '$p0 Get up and walk for 10 minutes to earn points.';
  }

  @override
  String m0123DkOtede(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
    Object p5,
  ) {
    return '$p0$p1: $p2. $p3 min away$p4. $p5';
  }

  @override
  String m01DkOtede2Var(Object p0, Object p1, Object p2, Object p3, Object p4) {
    return '$p0$p2 is $p1 min away$p3. $p4';
  }

  @override
  String m01DkOtede2Var2(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
  ) {
    return '$p0 $p2 is $p1 min away$p3. $p4';
  }

  @override
  String m0DkYurume(Object p0) {
    return '$p0 min walk';
  }

  @override
  String yaklasik0DkGezilir(Object p0) {
    return 'about $p0 min to visit';
  }

  @override
  String get saatiBilinmiyorGidersenBizeYaz =>
      'hours unknown, tell us if you go';

  @override
  String yaninda0(Object p0) {
    return 'next to $p0';
  }

  @override
  String molaIle0YerineGidiyorumTahmini(Object p0, Object p1) {
    return 'I am heading to $p0 with MOLA. I expect to arrive at $p1.';
  }

  @override
  String suAnBuradayim0(Object p0) {
    return 'I am here now: $p0';
  }

  @override
  String gidecegimYer0(Object p0) {
    return 'Where I am going: $p0';
  }

  @override
  String yolunCoguAydinlatilmisSokaklardanGeciyor0(Object p0) {
    return 'Most of the way is on lit streets ($p0%)';
  }

  @override
  String yolun0KadariAydinlatmasizOlarakKayitli(Object p0) {
    return 'About $p0% of the way is recorded as unlit';
  }

  @override
  String yolunBirKismindaAydinlatmaBilinmiyorAydinlik(Object p0) {
    return 'Lighting is unknown on part of the way; $p0% is lit';
  }

  @override
  String uzunZamandirUgramadin01Otende(Object p0, Object p1) {
    return 'You haven\'t been by in a long time. $p0 is $p1 away.';
  }

  @override
  String get hikayesiniDinliyorsun => 'Listening to its story';

  @override
  String get yolKaynagi =>
      'Route: openrouteservice.org by HeiGIT · © OpenStreetMap contributors';

  @override
  String m0Cevresi(Object p0) {
    return '$p0 area';
  }

  @override
  String m01Yer(Object p0, Object p1) {
    return '$p0 · $p1 places';
  }

  @override
  String get basamaksizDuzgunZeminliBirYol =>
      'A step-free path with an even surface';

  @override
  String get basamaklarVar => 'there are steps';

  @override
  String m0MArnavutKaldirimi(Object p0) {
    return '$p0 m of cobblestones';
  }

  @override
  String m0MToprakYaDaBozuk(Object p0) {
    return '$p0 m of dirt or rough surface';
  }

  @override
  String bugun0KisiBuradaydi(Object p0) {
    return '$p0 people were here today';
  }

  @override
  String konumunAraniyorSimdilik0YerleriGosteriliyor(Object p0) {
    return 'Finding your location; showing $p0 places for now.';
  }

  @override
  String konumunAlinamadi0YerleriGosteriliyor(Object p0) {
    return 'Your location could not be found; showing $p0 places.';
  }

  @override
  String get neGormekIstersin => 'What would you like to see?';

  @override
  String get birdenFazlaSecebilirsin => 'You can pick more than one.';

  @override
  String get goster => 'Show';

  @override
  String get neKadarUzagaBakayim => 'How far should I look?';

  @override
  String get buMesafedekiYerlerHaritadaGorunur =>
      'Places within this distance show on the map.';

  @override
  String get cevremeDon => 'Back to around me';

  @override
  String get uzaktanGozAt => 'Look around from afar';

  @override
  String get molaHerZamanBulundugunYerinCevresini =>
      'MOLA always shows the area around where you are. You can look at the places of another city from here.';

  @override
  String get haritadaBirNoktaSec => 'Pick a point on the map';

  @override
  String get sectiginYerKonumunSayilirCitOraya =>
      'The place you pick counts as your location; the fence is set there.';

  @override
  String get sehirSayfasi => 'City page';

  @override
  String get kisaBirYuruyuseNeDersin => 'How about a short walk?';

  @override
  String biriniSecipOradaBirazGezersen0(Object p0) {
    return 'Pick one and spend a little time there to earn $p0 points.';
  }

  @override
  String get tamam1SaatYuruyusOnerisiGondermeyecegim =>
      'OK, no walk suggestions for an hour.';

  @override
  String get tamamBugunYuruyusOnerisiGondermeyecegim =>
      'OK, no walk suggestions for the rest of today.';

  @override
  String get gideceklerinListesindekiYerlerBuSehirde =>
      'Places from your to-go list are in this city.';

  @override
  String get buSehriSanaSevdirenYerler =>
      'The places that make you love this city';

  @override
  String get sevdiklerinListesindekiYerlerBuSehirde =>
      'Places from your loved list are in this city.';

  @override
  String get onceGideceklerinSonraSevdiklerin =>
      'First the places you want to visit, then the places you love.';

  @override
  String get listedenCikar => 'Remove from list';

  @override
  String get sevdiklerim => 'My favourites';

  @override
  String get henuzSevdiginBirYerYokBir =>
      'No favourites yet. Tap \"Add to favourites\" on a place\'s page.';

  @override
  String get gideceklerim => 'Places to go';

  @override
  String get henuzYerYokBirYerinSayfasinda =>
      'No places yet. Tap \"I want to go\" on a place and MOLA will let you know when you reach that city.';

  @override
  String m0DkYurume1(Object p0, Object p1) {
    return '$p0 min walk · $p1';
  }

  @override
  String get buSehirdeSevdiginVeGitmekIstedigin =>
      'There are places you love and places you want to visit in this city';

  @override
  String get buSehirdeGitmekIstediginYerlerVar =>
      'There are places you want to visit in this city';

  @override
  String get buSehirdeSevdiginYerlerVar =>
      'There are places you love in this city';

  @override
  String get yakindaEskiBirDostunVar => 'An old favourite is nearby';

  @override
  String get ac => 'Open';

  @override
  String m0DamgaDefterinde1SetiTamamlandi(Object p0, Object p1, Object p2) {
    return '\"$p1\" set complete in your $p0 stamp book: $p2 points.';
  }

  @override
  String m0BuMolaNasilGeldi(Object p0) {
    return '$p0: how was this break?';
  }

  @override
  String kalkipYurudun0PuanKazandin(Object p0) {
    return 'You got up and walked: you earned $p0 points.';
  }

  @override
  String hemenKalktiginIcin0PuanDaha(Object p0) {
    return '$p0 more points for getting up right away.';
  }

  @override
  String m0Kesfedildi1PuanKazandin(Object p0, Object p1) {
    return 'You explored $p0: you earned $p1 points.';
  }

  @override
  String m0Siradaki12DkOtede(Object p0, Object p1, Object p2) {
    return '$p0 Next: $p1, $p2 min away.';
  }

  @override
  String get gotur => 'Take me';

  @override
  String get gununOzeti => 'Your day';

  @override
  String get kartiGor => 'See card';

  @override
  String get kaynakOpenstreetmapKatkicilari =>
      'Source: OpenStreetMap contributors';

  @override
  String get beniOrayaGotur => 'Take me there';

  @override
  String get yakindakiYerler => 'Places nearby';

  @override
  String get suAnCevrendeGosterilecekBirYer =>
      'There are no places to show around you right now.';

  @override
  String haritadaki0YerEnYakindanUzaga(Object p0) {
    return '$p0 places on the map, nearest first.';
  }

  @override
  String get birazDinlenmeyeNeDersin => 'How about a rest?';

  @override
  String get yakindakiAcikLokantaKafeVeParklar =>
      'Open restaurants, cafés and parks nearby.';

  @override
  String dinleniyor0(Object p0) {
    return 'Playing: $p0';
  }

  @override
  String duraklatildi0(Object p0) {
    return 'Paused: $p0';
  }

  @override
  String get duraklat => 'Pause';

  @override
  String get surdur => 'Resume';

  @override
  String get durdur => 'Stop';

  @override
  String get gununHatirasi => 'Your day';

  @override
  String get paylas => 'Share';

  @override
  String get kmYurudun => 'km walked';

  @override
  String get yerKesfettin => 'places found';

  @override
  String get puan => 'points';

  @override
  String ve0YerDaha(Object p0) {
    return 'and $p0 more';
  }

  @override
  String get bugunBedeniniYuruttunYarinBirMuhur =>
      'You kept moving today; a stamp is waiting for you tomorrow.';

  @override
  String get sehrinNabzi => 'City pulse';

  @override
  String m0YakindaYeniNotVar(Object p0) {
    return '$p0, new notes nearby';
  }

  @override
  String get sehreKatki => 'Contributing to the city';

  @override
  String get gonderdiklerinBaskaGezginlerinSehriDahaIyi =>
      'What you send helps other travellers know the city better. Photos, recordings, places and songs are reviewed by the MOLA team before they are published. You can follow them in My points > My contributions.';

  @override
  String get vazgec => 'Cancel';

  @override
  String get devam => 'Continue';

  @override
  String get katkilarim => 'My contributions';

  @override
  String m01OnayliKatkiYerelAnlatim(Object p0, Object p1) {
    return '$p0 · $p1 approved contributions. Your local story confirmations count double.';
  }

  @override
  String m01OnayliKatki2Olmana(Object p0, Object p1, Object p2, Object p3) {
    return '$p0 · $p1 approved contributions. $p3 more to become $p2.';
  }

  @override
  String get henuzBirKatkinYokSunlariGonderebilirsin =>
      'No contributions yet. You can send:';

  @override
  String molaKulturPuani10Uzerinden0(Object p0) {
    return 'MOLA culture score $p0 out of 10';
  }

  @override
  String mola010(Object p0) {
    return 'MOLA $p0/10';
  }

  @override
  String get suAnZiyareteKapali => 'Closed to visitors right now';

  @override
  String get tehlikeli => 'Dangerous';

  @override
  String get girmeHayatiTehlikeVar => 'Do not enter: danger to life';

  @override
  String get nedeniBilinmiyor => 'Reason unknown.';

  @override
  String get oyunGonderilemediInternetBaglantiniKontrolEt =>
      'Your vote could not be sent; check your connection.';

  @override
  String get yerOnerileri => 'Place suggestions';

  @override
  String get kasiflerinYakinindaOnerdigiYerlerHaritadaOlmali =>
      'Places other explorers suggested near you. Should they be on the map? Your vote does not decide; the MOLA team sees the votes when it checks the Culture Criteria.';

  @override
  String get onerilerYuklenemediInternetBaglantiniKontrolEt =>
      'Suggestions could not be loaded; check your connection.';

  @override
  String get yakinindaOylanacakOneriYokBiriMenudeki =>
      'There are no suggestions to vote on near you.\n\nWhen someone suggests a missing place with \"Report a missing place\", it appears here for nearby explorers to vote on.\n\nFor explorers\' routes, local stories and the city song, see \"Explorers\' shares\" in the menu.';

  @override
  String seninOnerin0Olmali1Olmamali(Object p0, Object p1) {
    return 'Your suggestion · $p0 yes, $p1 no';
  }

  @override
  String olmali0(Object p0) {
    return 'Yes · $p0';
  }

  @override
  String olmamali0(Object p0) {
    return 'No · $p0';
  }

  @override
  String get yemek => 'Food';

  @override
  String get erisim => 'Access';

  @override
  String get iletisim => 'Communication';

  @override
  String get yol => 'Getting around';

  @override
  String get yardim => 'Help';

  @override
  String get seninIcin => 'For you';

  @override
  String get gosterKarti => 'Show card';

  @override
  String get birCumleyeDokunEkraniKarsindakineGoster =>
      'Tap a sentence and show the screen to the person in front of you.';

  @override
  String get kendiCumleniYaz => 'Write your own sentence';

  @override
  String get yazdiklarin => 'Your sentences';

  @override
  String get kapat => 'Close';

  @override
  String rotam0(Object p0) {
    return 'My route · $p0';
  }

  @override
  String get rotam => 'My route';

  @override
  String get listelerim => 'My lists';

  @override
  String get listelerimSevdiklerimVeGideceklerim =>
      'My lists: favourites and to-go';

  @override
  String get sehirDefterim => 'My city notebook';

  @override
  String get konumum => 'My location';

  @override
  String tesekkurler0(Object p0) {
    return 'Thanks · $p0';
  }

  @override
  String get tesekkurler => 'Thanks';

  @override
  String get tesekkurEt => 'Say thanks';

  @override
  String get menuyeDon => 'Back to menu';

  @override
  String get hassasiyetlerim => 'My sensitivities';

  @override
  String get sectikleriniYerOnerirkenVeYemekleriGosterirken =>
      'I take these into account when suggesting places and showing dishes. This stays on this phone only.';

  @override
  String get beslenme => 'Diet';

  @override
  String get herSey => 'Everything';

  @override
  String get alkolServisEdilenYerleriOnerme =>
      'Don\'t suggest places that serve alcohol';

  @override
  String get meyhaneVeSarapEviGibiYerler =>
      'Places like taverns and wine houses stay out of suggestions and alerts; they still show on the map.';

  @override
  String get yuruyus2 => 'Walking';

  @override
  String get yokuslardanKacin => 'Avoid steep hills';

  @override
  String get yolTarifindeBirkacYolArasindanEn =>
      'I pick the route with the least climbing among a few options; if it gets much longer I keep the short one.';

  @override
  String get basamaksizYol => 'Step-free route';

  @override
  String get yolTarifindeBasamaklardanVeBozukZeminden =>
      'I pick a route that avoids steps and rough surfaces.';

  @override
  String get alerjenler => 'Allergens';

  @override
  String get yemeklerVeAlerjenler => 'Dishes and allergens';

  @override
  String get menuSikDegisiyorOGununYemekleri =>
      'The menu changes often; ask about the day\'s dishes.';

  @override
  String get hassasiyetleriniMenudenSecersenSanaGoreUyaririm =>
      'Pick your sensitivities in the menu and I will flag dishes for you.';

  @override
  String get genelde => 'Usually: ';

  @override
  String get bazen => 'Sometimes: ';

  @override
  String get genelTarifindeBilinenBirAlerjenYok =>
      'No known allergen in the usual recipe';

  @override
  String genelde0Icerir(Object p0) {
    return 'Usually contains $p0';
  }

  @override
  String bazen0IcerirMutlakaSor(Object p0) {
    return 'Sometimes contains $p0, be sure to ask';
  }

  @override
  String get sectiklerineGeneldeUyar => 'Usually fits your picks';

  @override
  String get puanlarinGuvenleKayitli => 'Your points are saved.';

  @override
  String get interneteBaglanincaPuanlarinKaydedilecek =>
      'Your points will be saved when you are online.';

  @override
  String get puanlarim => 'My points';

  @override
  String puan0Yurudun(Object p0) {
    return 'points · you walked $p0';
  }

  @override
  String get her10MetreYuruyus1Puan => '1 point for every 10 metres walked';

  @override
  String ugradiginHerYeniYer0Puan(Object p0) {
    return '$p0 points for each new place you visit';
  }

  @override
  String uzunOturustanSonraKalkip10Dakika(Object p0, Object p1) {
    return '$p0 points for getting up and walking 10 minutes after a long sit; $p1 at the 2nd and 3rd hour';
  }

  @override
  String haberdenSonraki10DakikadaKalkarsan0(Object p0) {
    return '$p0 more if you get up within 10 minutes';
  }

  @override
  String onerilenYeriSecipOradaGezince0(Object p0) {
    return '$p0 points for picking a suggested place and exploring it';
  }

  @override
  String get odullerYakindaPuanlarinMolaDostuYerlerde =>
      'Rewards coming soon: your points will turn into gifts and discounts at MOLA dostu places.';

  @override
  String get sonKazandiklarin => 'Recently earned';

  @override
  String get kilon => 'Your weight';

  @override
  String istegeBagliYalnizBuTelefondaKalir(Object p0) {
    return 'Optional. It stays on this phone; if empty I use $p0 kg.';
  }

  @override
  String get temizle => 'Clear';

  @override
  String get kaydet => 'Save';

  @override
  String bugun0YurudunYaklasik1Kalori(Object p0, Object p1) {
    return 'Today you walked $p0 and burned about $p1 calories.';
  }

  @override
  String get ortalamaBirYuruyuseGoreTahmindir =>
      'An estimate based on an average walk.';

  @override
  String get kilonuGirersenTahminSanaGoreOlur =>
      'Add your weight for a closer estimate';

  @override
  String kilo0KgDegistir(Object p0) {
    return 'Weight: $p0 kg · change';
  }

  @override
  String buHafta01Gun(Object p0, Object p1) {
    return 'This week: $p0/$p1 days';
  }

  @override
  String get enAz2KmYurudugunYa =>
      'Days when you walk at least 2 km or visit a place count. The week starts again on Monday.';

  @override
  String buBirDenemeOduluTestDoneminde(Object p0) {
    return 'This is a trial reward; during testing it has no value at a business. $p0 points come off your balance; your total earned points stay the same.';
  }

  @override
  String get al => 'Get it';

  @override
  String get kasadaBuKoduGoster => 'Show this code at the till';

  @override
  String get denemeKoduGercekKasadaQrOlacak =>
      'Trial code: at a real till this will be a QR code.';

  @override
  String get tamam => 'OK';

  @override
  String get puaninBuOduleYetmiyor => 'Not enough points.';

  @override
  String get odulAlinamadi => 'Could not get the reward.';

  @override
  String get odullerDeneme => 'Rewards (trial)';

  @override
  String m0PuanHarcanabilir(Object p0) {
    return '$p0 points to spend';
  }

  @override
  String get denemeDonemindeOdullerDenemedirMolaDostu =>
      'During testing, rewards are trials; they will become real gifts and discounts as MOLA dostu places join.';

  @override
  String get odullereSuAnUlasilamiyor => 'Rewards cannot be reached right now.';

  @override
  String m0Puan(Object p0) {
    return '$p0 pts';
  }

  @override
  String get aldiklarin => 'Your rewards';

  @override
  String yilinMolaSi02(Object p0) {
    return 'Your $p0 on MOLA';
  }

  @override
  String enCokDolastiginSemt0(Object p0) {
    return 'Where you wandered most: $p0';
  }

  @override
  String enSevdiginTur0(Object p0) {
    return 'Favourite kind: $p0';
  }

  @override
  String yilinIlkDuragi0(Object p0) {
    return 'First stop of the year: $p0';
  }

  @override
  String get sarkiAcilamadi => 'Could not play the song.';

  @override
  String get telifBildirimi => 'Copyright report';

  @override
  String m0BaskasinaAitBirEserYa(Object p0) {
    return 'Is \"$p0\" someone else\'s work or recording? Your report will be reviewed; after two reports the song is hidden until the review ends.';
  }

  @override
  String get bildir => 'Report';

  @override
  String get bildiriminAlindi => 'Thanks, we got your report.';

  @override
  String get gonderilemedi => 'Could not send.';

  @override
  String get tesekkurlerSarkinIncelendiktenSonraOylamayaAcilir =>
      'Thanks. Your song will open for voting after review.';

  @override
  String get sehrinSarkisi => 'The city\'s song';

  @override
  String get gezginlerinKendiSarkilariYaDaKendi =>
      'Travellers\' own songs or anonymous pieces they perform themselves.';

  @override
  String get henuzSarkiYok => 'No songs yet.';

  @override
  String get ozgun => 'original';

  @override
  String get anonimKendiSeslendirmesi => 'anonymous, own performance';

  @override
  String get oyVer => 'Vote';

  @override
  String get telifBildir => 'Report copyright';

  @override
  String get sarkiniGonder => 'Send your song';

  @override
  String get dosyaEnCok8MbOlabilir => 'The file can be at most 8 MB.';

  @override
  String get addaUygunsuzBirSozVar => 'The name has an inappropriate word.';

  @override
  String get eserinAdi => 'Title';

  @override
  String get gorunecekAd => 'Name to show';

  @override
  String get takmaAdDaOlabilir => 'Can be a nickname.';

  @override
  String get kendiSarkim => 'My own song';

  @override
  String get anonimBirEseriBenSeslendirdim => 'I performed an anonymous piece';

  @override
  String get dosyaSecMp3M4a => 'Pick a file (mp3, m4a)';

  @override
  String get eserVeKayitBanaAitYa =>
      'The work and recording are mine, or the work is anonymous. I did not use anyone else\'s arrangement, music or recording.';

  @override
  String get molaNinBuKaydiUygulamadaUcretsiz =>
      'I allow MOLA to publish this recording in the app free of charge and with no time limit. It may be removed if a copyright complaint is made.';

  @override
  String get gonder => 'Send';

  @override
  String get anonim => 'anonymous';

  @override
  String m0TelifBildirimiyleGizlendi(Object p0) {
    return ' · hidden after $p0 copyright reports';
  }

  @override
  String get reddet => 'Reject';

  @override
  String get oylamayaAc => 'Open for voting';

  @override
  String get yoneticiKodu => 'Admin code';

  @override
  String get koduYaz => 'Enter the code';

  @override
  String get gonder2 => 'Submit';

  @override
  String get buTelefonArtikYonetici => 'This phone is now an admin.';

  @override
  String get kodYanlis => 'Wrong code.';

  @override
  String get cokFazlaDenemeOlduBirSaat =>
      'Too many tries; try again in an hour.';

  @override
  String get sunucuyaUlasilamadi => 'Could not reach the server.';

  @override
  String get kullanicilaraNotIstegeBagli => 'Note to users (optional)';

  @override
  String get onayBekleyenler => 'Awaiting approval';

  @override
  String get fotograflar => 'Photos';

  @override
  String get listeAlinamadi => 'Could not load the list.';

  @override
  String get onayBekleyenFotografYok => 'No photos waiting.';

  @override
  String get sesler => 'Recordings';

  @override
  String get onayBekleyenSesYok => 'No recordings waiting.';

  @override
  String get sarkilar => 'Songs';

  @override
  String get onayBekleyenSarkiYok => 'No songs waiting.';

  @override
  String get gecenOneriler => 'Passed suggestions';

  @override
  String get kararBekleyenOneriYok => 'No suggestions waiting for a decision.';

  @override
  String get yapiliyor => 'In progress';

  @override
  String get yapildi => 'Done';

  @override
  String get yapilmayacak => 'Will not be done';

  @override
  String get gizle => 'Hide';

  @override
  String get yerelAnlatimYerleri => 'Local-account places';

  @override
  String get onayBekleyenYerYok => 'No places waiting.';

  @override
  String get kaydedilemedi => 'Could not save.';

  @override
  String get onayla => 'Approve';

  @override
  String get yerBelirtilmemis => 'No place given';

  @override
  String get buBildirimBirYereBagliDegil =>
      'This report is not tied to a place; it can only be rejected.';

  @override
  String get henuzGezginFotografiYokYukaridakiFotograf =>
      'No traveller photos yet. You can add one above; once approved it shows here, and the most-thanked photo is this place\'s cover for all of next month.';

  @override
  String get ayinEnCokTesekkurAlanFotografi =>
      'The most-thanked photo of the month is this place\'s cover for all of next month and its owner earns 100 points.';

  @override
  String get burayaUgrayincaFotograflaraTesekkurEdebilirsin =>
      'You can thank photos once you have visited this place.';

  @override
  String get ayinKapagiGezginFotografi =>
      'Cover of the month · traveller photo';

  @override
  String get m500MetreCevrendeVeUgradiginYerlerde =>
      'No approved traveller photos within 500 m or at places you visited yet. Add one with \"Photo\" on a place\'s page; once approved it is voted on here. The most-thanked photo of the month is that place\'s cover for all of next month and its owner earns 100 points.';

  @override
  String get buSehirdeHenuzOnayliGezginFotografi =>
      'No approved traveller photos in this city yet. Add one with \"Photo\" on a place\'s page; once approved it is voted on here. The most-thanked photo of the month is that place\'s cover for all of next month and its owner earns 100 points.';

  @override
  String get m500MetreCevrendekiVeUgradiginYerler =>
      'Places within 500 m of you and places you visited';

  @override
  String get begendiginFotografaTesekkurEtAyinEn =>
      'Thank the photos you like. The most-thanked photo of the month is that place\'s cover for all of next month and its owner earns 100 points.';

  @override
  String get buYereUgrayincaYaDaYakinindayken =>
      'You can thank its photos once you have visited it or while you are nearby.';

  @override
  String get yuruVeKesfet => 'Walk and discover';

  @override
  String get molaCevrendekiTarihiVeKulturelYerleri =>
      'MOLA shows the historic and cultural places around you, and the craftspeople with a story. The rest you discover on foot, looking at the city rather than the screen.';

  @override
  String get konumunCevrendekiYerleriBulmakVeYuruyusunu =>
      'Your location is used on the phone to find places around you and turn your walks into points. For weather and address search your approximate location goes to that service, and for directions the two ends of the route; details are under Privacy in the menu.';

  @override
  String get herYerinBirHikayesiVarDinle =>
      'Every place has a story. Tap Listen, put your phone in your pocket and look around; it keeps telling until you stop it.';

  @override
  String get molaVer => 'Take a break';

  @override
  String get yurudukceVeYeniYerlerKesfettikcePuan =>
      'You collect points as you walk and discover new places. Later, your points will turn into gifts and discounts at partner places.';

  @override
  String get bildirimlerBirYereYaklastigindaYaDa =>
      'Notifications let you know when you are close to a place or have been sitting a long while; they come rarely.';

  @override
  String get gec => 'Skip';

  @override
  String get kesfetmeyeBasla => 'Start exploring';

  @override
  String get ileri => 'Next';

  @override
  String get tahmisKahvesiNe50MKaldi => 'Tahmis Kahvesi is 50 m away';

  @override
  String get kesifPuani => 'discovery points';

  @override
  String get ayrintilar => 'Details';

  @override
  String get birazDinlen => 'Take a short rest';

  @override
  String get yurumeMesafesindeIcerideDinlenebileceginYerler =>
      'Places within walking distance where you can rest indoors';

  @override
  String get suAn => 'Right now';

  @override
  String get havaTahminineSuAnUlasilamiyorInternet =>
      'The weather forecast cannot be reached right now. Open this page again once you are online.';

  @override
  String get kaynakOpenMeteo => 'Source: Open-Meteo';

  @override
  String m0HenuzMuhurYok(Object p0) {
    return '$p0: no stamp yet';
  }

  @override
  String m0AltinMuhurHikayesiYerindeDinlendi(Object p0) {
    return '$p0: gold stamp, story heard on the spot';
  }

  @override
  String m0Muhur(Object p0) {
    return '$p0: stamp';
  }

  @override
  String get mikrofonIzniVerilmedi => 'Microphone permission denied.';

  @override
  String get kayitCokKisaOldu => 'The recording is too short.';

  @override
  String get tesekkurlerSesIncelendiktenSonraYerinSayfasinda =>
      'Thanks. Your recording will appear on the place page and in the feed after review.';

  @override
  String m0KendiSesinleAnlat(Object p0) {
    return '$p0: tell it in your own voice';
  }

  @override
  String get buraninHikayesiniYaDaSeninBildigini =>
      'Tell the story of this place or what you know about it, up to 2 minutes. The MOLA team reviews it; if all is well your account is added to MOLA, can be heard on the place page and in the feed, and you earn 100 points. Do not say your name, address or anyone else\'s details in the recording.';

  @override
  String get kaydiBaslat => 'Start recording';

  @override
  String get yenidenKaydet => 'Record again';

  @override
  String get sesBenimMolaNinBuKaydi =>
      'This is my voice. I allow MOLA to publish this recording on the place page and in the feed.';

  @override
  String get gezginlerinSesinden => 'In travellers\' voices';

  @override
  String anlatim0(Object p0) {
    return 'Account $p0';
  }

  @override
  String get buYeriKendiSesinleAnlat => 'Tell this place in your voice';

  @override
  String get sesAcilamadi => 'Could not play.';

  @override
  String get sevdiklerimde => 'In favourites';

  @override
  String get sevdiklerimeEkle => 'Add to favourites';

  @override
  String get gideceklerimde => 'On my to-go list';

  @override
  String get gitmekIstiyorum => 'I want to go';

  @override
  String get haritadaGor => 'Show on map';

  @override
  String get dahaFazla => 'More';

  @override
  String get ugradinGeriAl => 'Visited · undo';

  @override
  String get ugradim => 'I was here';

  @override
  String get gitmekIstemiyorum => 'I don\'t want to go';

  @override
  String get rotamda => 'On my route';

  @override
  String get rotamaEkle => 'Add to route';

  @override
  String get kapali => 'Closed';

  @override
  String get acik => 'Open';

  @override
  String acikKapanis0(Object p0) {
    return 'Open · until $p0';
  }

  @override
  String get kapanmakUzere => 'Closing soon';

  @override
  String get buradasin => 'You are here';

  @override
  String m01Dk(Object p0, Object p1) {
    return '$p0 · $p1 min';
  }

  @override
  String m0DkGezi(Object p0) {
    return '~$p0 min visit';
  }

  @override
  String get saatBilgisiHenuzYokGidersenKapidaki =>
      'No opening hours yet. If you go, please tell us the hours on the door.';

  @override
  String get kapisiGosteriSaatlerineGoreAcilirProgramina =>
      'Open around show times; check its programme.';

  @override
  String saatler01(Object p0, Object p1) {
    return 'Hours: $p0, checked $p1';
  }

  @override
  String yaklasik0DkGezilirTahmini(Object p0) {
    return 'About $p0 min to visit (estimate)';
  }

  @override
  String yaklasik0DkGezilir2(Object p0) {
    return 'About $p0 min to visit';
  }

  @override
  String get henuzDogrulanmadi => 'Not verified yet: ';

  @override
  String get acilisSaatleri => 'opening hours';

  @override
  String get ucret => 'fee';

  @override
  String get erisim2 => 'access';

  @override
  String get saatiBilinmeyenYerlerBuFiltredeGosterilmiyor =>
      'Places with unknown hours are not shown in this filter.';

  @override
  String get suAnOlmadiInternetiniKontrolEdip =>
      'That did not work; check your connection and try again.';

  @override
  String m0RotaniTamamladinAfiyetleKeyifle(Object p0) {
    return '$p0: you finished your route. Enjoy.';
  }

  @override
  String m0TamamSiradakiDurak1(Object p0, Object p1) {
    return '$p0 done. Next stop: $p1.';
  }

  @override
  String varmakUzeresin01(Object p0, Object p1) {
    return 'Almost there: $p0. $p1';
  }

  @override
  String get haritaUygulamasiAcilamadi => 'The maps app could not be opened.';

  @override
  String get yereBak => 'Open';

  @override
  String m0YanindasinHikayesiniDinlemekIsterMisin(Object p0) {
    return 'You are next to $p0. Would you like to hear its story?';
  }

  @override
  String get haritaYerleriListeOlarakDinlemekIcin =>
      'Map. Use the Places nearby button to hear the places as a list.';

  @override
  String get bulundugunYer => 'Your location';

  @override
  String get aradiginAdres => 'The address you searched';

  @override
  String get sectiginNokta => 'The point you picked';

  @override
  String get birYerAra => 'Search for a place';

  @override
  String get birYerYaDaAdresAra => 'Search for a place or address';

  @override
  String get aramayiKapat => 'Close search';

  @override
  String get aramayiTemizle => 'Clear search';

  @override
  String get molaYeri => 'MOLA place';

  @override
  String molaYeri0(Object p0) {
    return 'MOLA place · $p0';
  }

  @override
  String get takipDurduSurdur => 'Paused · Resume';

  @override
  String get sectiginNokta2 => 'Picked point';

  @override
  String get cevrem => 'Around me';

  @override
  String get kategori => 'Category';

  @override
  String m0Filtre(Object p0) {
    return '$p0 filters';
  }

  @override
  String get eksikYeriNisangahinAltinaGetir =>
      'Bring the missing place under the crosshair.';

  @override
  String get haritayiKaydirNisangahiIstediginYereGetir =>
      'Move the map to bring the crosshair where you want.';

  @override
  String get burasi => 'Here';

  @override
  String get burayiSec => 'Pick this spot';

  @override
  String get buBolgeninYerleriHazirlaniyor =>
      'The places in this area are being prepared.';

  @override
  String m0CevrendeSimdilikBirYerYok(Object p0) {
    return 'No places within $p0 for now. You can widen the distance.';
  }

  @override
  String get cevrendeSimdilikBirMolaYeriYok =>
      'No MOLA places around you for now.';

  @override
  String get gozAt => 'Look around';

  @override
  String m0YerlerineUzaktanBakiyorsunKonumDugmesi(Object p0) {
    return 'You are looking at $p0 from afar. The location button brings you back to your own area.';
  }

  @override
  String get uzaktanBakiyorsun => 'Looking from afar';

  @override
  String get konumAraniyor => 'Finding location';

  @override
  String get konumYok => 'No location';

  @override
  String get ac2 => 'Turn on';

  @override
  String get izinVer => 'Allow';

  @override
  String get tekrarDene => 'Try again';

  @override
  String get beniIzle => 'Follow me';

  @override
  String get konumumaDon => 'Back to my location';

  @override
  String rotamDurak01(Object p0, Object p1) {
    return 'My route · stop $p0/$p1';
  }

  @override
  String get kvkkAydinlatmaMetni => 'Privacy notice (KVKK)';

  @override
  String get simdi => 'now';

  @override
  String m0DkOnce(Object p0) {
    return '$p0 min ago';
  }

  @override
  String m0SaOnce(Object p0) {
    return '$p0 h ago';
  }

  @override
  String m0GunOnce(Object p0) {
    return '$p0 d ago';
  }

  @override
  String get ikiNotArasindaBirDakikaOlmali =>
      'Wait a minute between two notes.';

  @override
  String get nottaUygunOlmayanBirSozVar =>
      'The note has an inappropriate word.';

  @override
  String get notGonderilemedi => 'The note could not be sent.';

  @override
  String get suAnOlmadiBirazSonraDene => 'That didn\'t work; try again soon.';

  @override
  String get notBirakmakIcinBuSehirdeOlman =>
      'To leave a note you need to be in this city with location on. You can still read the notes.';

  @override
  String get merhabaGezginBuradaSuAnNe =>
      'Hello traveller, what\'s happening here right now?';

  @override
  String get kisaBirNotYazCevredekilerGorsun =>
      'Write a short note for people nearby';

  @override
  String get tamKonumunGosterilmezYalnizYerinAdi =>
      'Your exact location is never shown, only the place name. Notes stay at most 3 days. No comments; Thanks or Not true.';

  @override
  String get notlarSuAnYuklenemedi => 'Notes could not be loaded.';

  @override
  String get buSehirdeSonUcGundeNot =>
      'No notes in this city in the last three days. Leave the first one.';

  @override
  String get gezginlerArtikDogruOlmadiginiSoyluyor =>
      'Travellers say this is no longer true.';

  @override
  String tesekkur0(Object p0) {
    return 'Thanks $p0';
  }

  @override
  String get tesekkur => 'Thanks';

  @override
  String get dogruDegil => 'Not true';

  @override
  String seninNotun0Tesekkur(Object p0) {
    return 'Your note · $p0 thanks';
  }

  @override
  String get seninNotun => 'Your note';

  @override
  String get kucult => 'Minimise';

  @override
  String oZaman0(Object p0) {
    return 'Back then · $p0';
  }

  @override
  String get oZaman => 'Back then';

  @override
  String get simdi2 => 'Now';

  @override
  String m0Yuzde1OZaman(Object p0, Object p1) {
    return '$p0: $p1 percent back then';
  }

  @override
  String get gezginNotu => 'Traveller\'s note';

  @override
  String get buYerinSarkisi => 'A song of this place';

  @override
  String get menu => 'Menu';

  @override
  String hava0DereceHissediliyorYuruyus1(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
  ) {
    return 'Feels like $p0 degrees. Walking $p1, cycling $p2, exploring $p3.';
  }

  @override
  String m0Uzakta(Object p0) {
    return '$p0 away';
  }

  @override
  String get suAnKapali2 => 'closed right now';

  @override
  String get ugradin => 'visited';

  @override
  String yaklasik0Dk(Object p0) {
    return 'about $p0 min';
  }

  @override
  String yaklasik0Sa(Object p0) {
    return 'about $p0 h';
  }

  @override
  String yaklasik0Sa1Dk(Object p0, Object p1) {
    return 'about $p0 h $p1 min';
  }

  @override
  String m0RotalarimAEklendiVeRotam(Object p0) {
    return '\"$p0\" is added to My routes and is now My route.';
  }

  @override
  String sehrinNabzi0(Object p0) {
    return 'City pulse · $p0';
  }

  @override
  String get rota => 'Routes';

  @override
  String get yuruyus3 => 'Walks';

  @override
  String get anlatim => 'Stories';

  @override
  String get fotograf => 'Photos';

  @override
  String get sarki => 'Song';

  @override
  String get oneri => 'Ideas';

  @override
  String get molaIcinAklinaGelenBirFikri =>
      'Suggest an idea for MOLA and let other travellers vote on it.';

  @override
  String get oneriKutusuMolaIcinOnerOyla => 'Suggestion box: suggest and vote';

  @override
  String hosGeldinBuSehirdeSeni0(Object p0) {
    return 'Welcome. $p0 places are waiting for you in this city.';
  }

  @override
  String tekrarHosGeldinBuSehirde0(Object p0) {
    return 'Welcome back. You have visited $p0 places in this city.';
  }

  @override
  String get molaNinRotalari => 'MOLA routes';

  @override
  String get kaydir => 'swipe →';

  @override
  String m0DamgaDefterimMola1(Object p0, Object p1) {
    return 'My $p0 stamp book (MOLA)\n$p1';
  }

  @override
  String get damgaDefterin => 'Your stamp book';

  @override
  String m01Set(Object p0, Object p1) {
    return '$p0 / $p1 sets';
  }

  @override
  String get birSimgeyeDokunSetAcilsinUgradigin =>
      'Tap an icon to open its set. Every place you visit is a stamp.';

  @override
  String get birSimgeyeDokunSetAcilsinTamamladigin =>
      'Tap an icon to open its set. Each set you finish is 200 points.';

  @override
  String m01Damgadan2(Object p0, Object p1, Object p2) {
    return '$p0: $p2 of $p1 stamps';
  }

  @override
  String get tamamlandi => 'Complete';

  @override
  String get tarihi => 'historic';

  @override
  String get muze => 'museum';

  @override
  String get lezzet => 'food';

  @override
  String get doga => 'nature';

  @override
  String get seyir => 'views';

  @override
  String get sahne => 'stage';

  @override
  String get carsi => 'bazaar';

  @override
  String get zanaat => 'craft';

  @override
  String get yer => 'places';

  @override
  String suAnKapaliDurak0(Object p0) {
    return 'Closed for now: $p0';
  }

  @override
  String get rotamaAl => 'Use as my route';

  @override
  String m0YerDahaSeniBekliyor(Object p0) {
    return '+$p0 more places to find';
  }

  @override
  String indiriliyor0(Object p0) {
    return 'Downloading… $p0%';
  }

  @override
  String get indirmeYarimKaldiBaglantiniKontrolEdip =>
      'The download stopped; check your connection and try again.';

  @override
  String get cevrimdisiHaritaInternetsizYerlerIcinTelefona =>
      'Offline map: download it for places without signal';

  @override
  String get sil => 'Remove';

  @override
  String get indir => 'Download';

  @override
  String get buSehirdeHenuzBirYerGezmedin =>
      'You haven\'t visited a place in this city yet; the places you visit will gather here.';

  @override
  String m0Yerin1TanesiniGezdin2(Object p0, Object p1, Object p2) {
    return 'You visited $p1 of $p0 places$p2';
  }

  @override
  String get rahatlik => 'Comfort';

  @override
  String get puanYok => 'no score';

  @override
  String get sebekeSuyuIcinResmiBirAciklama =>
      'We found no official statement on tap water.';

  @override
  String puanTuikNufusunaGoreBankTuvalet(Object p0) {
    return 'The score comes from the number of benches, toilets, drinking water points, fountains, parks and accessible parking per head of population. Counts are what is recorded in OpenStreetMap ($p0); a district with missing records may look worse than it is. No crime data is used.';
  }

  @override
  String get paylasmakIcinRotamABuSehirden =>
      'Add at least two places in this city to My route to share it.';

  @override
  String get rotanaBirAdVer => 'Name your route';

  @override
  String get ornekHanlarArasi => 'e.g. Between the inns';

  @override
  String get rotanPaylasildiBaskasiYurudukcePuanKazanacaksin =>
      'Your route is shared. You earn points as others walk it.';

  @override
  String get rotaAdindaUygunsuzBirSozVar =>
      'The route name has an inappropriate word.';

  @override
  String get rotaPaylasilamadi => 'The route could not be shared.';

  @override
  String molaRotasi0123(Object p0, Object p1, Object p2, Object p3) {
    return 'MOLA route: $p0 ($p1)\n$p2\n$p3';
  }

  @override
  String get tesekkurlerMolaEkibiBakacak =>
      'Thanks, the MOLA team will take a look.';

  @override
  String get sikayetGonderilemedi => 'Could not send the report.';

  @override
  String get gezginlerinRotalari => 'Travellers\' routes';

  @override
  String get rotamiPaylas => 'Share my route';

  @override
  String get enCokOyAlanRotalarOne =>
      'The most voted routes rise to the top. You earn points as others walk your route.';

  @override
  String get rotalaraSuAnUlasilamiyor => 'Routes cannot be reached right now.';

  @override
  String get buSehirdeHenuzPaylasilanRotaYok =>
      'No shared routes in this city yet. Be the first.';

  @override
  String m0Durak12KisiYurudu(Object p0, Object p1, Object p2) {
    return '$p0 stops · $p1 · walked by $p2';
  }

  @override
  String get rotayiAl => 'Take route';

  @override
  String get birlikteYuru => 'Walk together';

  @override
  String get sikayetEt => 'Report';

  @override
  String get yalnizBuTelefondaTutulur => 'Kept only on this phone.';

  @override
  String get kulturVeTarih => 'Culture and history';

  @override
  String get deneyim => 'Experience';

  @override
  String get erisilebilirlik => 'Accessibility';

  @override
  String get fiyatinaDeger => 'Value for money';

  @override
  String get lezzet2 => 'Taste';

  @override
  String get tesekkurlerDegerlendirmenKaydedildi =>
      'Thanks, your rating was saved.';

  @override
  String get degerlendirmekIcinBuYeriSon7 =>
      'You can rate this place within 7 days of visiting it.';

  @override
  String get bugunlukDegerlendirmeSiniriDolduYarinYeniden =>
      'You have reached today\'s rating limit; try again tomorrow.';

  @override
  String get suAnGonderilemediInternetGelinceYeniden =>
      'Could not send right now; try again when you are online.';

  @override
  String get ziyaretciDegerlendirmeleriSonZamanlardaDustuMola =>
      'Visitor ratings have dropped recently. MOLA is reviewing this place; if they do not improve, it will leave the map.';

  @override
  String ziyaretciler0Kisi(Object p0) {
    return 'Visitors ($p0 people)';
  }

  @override
  String get degerlendirmeniDegistir => 'Change your rating';

  @override
  String get burayiDegerlendir => 'Rate this place';

  @override
  String get istediginBasliklariSecBosBiraktiklarinGonderilmez =>
      'Pick the headings you like; empty ones are not sent.';

  @override
  String get buFotografAcilamadiBaskaBirTane =>
      'This photo could not be opened; could you try another one?';

  @override
  String eklenenFotograf0(Object p0) {
    return 'Added photo $p0';
  }

  @override
  String get fotografiCikar => 'Remove photo';

  @override
  String get fotografEkle => 'Add photo';

  @override
  String get fotografCek => 'Take photo';

  @override
  String get fotograflarBenimMolaYerinSayfasindaKullanabilir =>
      'These photos are mine; MOLA may use them on the place page and in the feed.';

  @override
  String get fotografinKonumVeCihazBilgisiGonderilmeden =>
      'Location and device details are removed before sending. Photos showing faces or number plates are not used.';

  @override
  String anlikNot01(Object p0, Object p1) {
    return 'Live note, $p0: $p1';
  }

  @override
  String get dogruDegil2 => 'Not right';

  @override
  String get tumNotlar => 'All notes';

  @override
  String get sevdiklerimeEkleDersenAylarSonraYakinindan =>
      'Add it to favourites and I will remind you when you pass nearby months later. Tap \"I want to go\" and I will let you know when you reach that city.';

  @override
  String get konumunBilinmiyorKonumGelinceSureyeGore =>
      'Your location is unknown; I can pick places once it comes.';

  @override
  String get kacDakikamVar => 'How much time do I have?';

  @override
  String get yurumeGezmeVeBurayaDonusBu =>
      'Walking, visiting and coming back here fit in this time.';

  @override
  String m0Dk(Object p0) {
    return '$p0 min';
  }

  @override
  String m0Sa(Object p0) {
    return '$p0 h';
  }

  @override
  String m0Sa1Dk(Object p0, Object p1) {
    return '$p0 h $p1 min';
  }

  @override
  String get buSureyeSiganYakinBirYer =>
      'I found no nearby place that fits this time; a short walk is good too.';

  @override
  String m0DakikalikTur(Object p0) {
    return '$p0-minute walk';
  }

  @override
  String m0YerRotamDaDonusDahil(Object p0, Object p1) {
    return '$p0 places in My route; about $p1 min with the way back.';
  }

  @override
  String get birYerinKartindakiRotamaEkleIle =>
      'Add stops with \"Add to my route\" on a place card.';

  @override
  String m0DurakSiralamakIcinBasiliTutup(Object p0) {
    return '$p0 stops. Press and hold to drag and reorder.';
  }

  @override
  String get rotadanCikar => 'Remove from route';

  @override
  String get enKisaSirayaDiz => 'Sort by shortest path';

  @override
  String get kayitli => 'Saved';

  @override
  String get rotamaBasla => 'Start my route';

  @override
  String get gitmekIstemediklerim => 'Places I don\'t want to go';

  @override
  String get buYerlerHaritadaGorunmezVeYanlarindan =>
      'These places are hidden on the map and no sound plays when you pass by.';

  @override
  String get haritadanKaldirdiginYerYok =>
      'You haven\'t removed any places from the map.';

  @override
  String get geriGetir => 'Bring back';

  @override
  String get tesekkurler3GezginBurayiBiliyorumDeyince =>
      'Thanks. Once 3 travellers confirm it, it goes for review.';

  @override
  String get metindeUygunsuzBirSozVar => 'The text has an inappropriate word.';

  @override
  String get yerelAnlatimlar => 'Local accounts';

  @override
  String get henuzAnlatilanBirYerYok => 'No places yet.';

  @override
  String get bulundugunYeriAnlat => 'Describe where you are';

  @override
  String get birYeriAnlatmakIcinOYerde =>
      'You need to be at the place to describe it.';

  @override
  String get inceleniyor => 'Under review';

  @override
  String dogrulama01(Object p0, Object p1) {
    return 'Confirmations: $p0/$p1';
  }

  @override
  String get burayiBiliyorum => 'I know this place';

  @override
  String get dogruladin => 'You confirmed';

  @override
  String get yerinAdi => 'Name of the place';

  @override
  String get neAnlatilir => 'What do people tell?';

  @override
  String get konumSuAnkiYerindenAlinir => 'Your current location is used.';

  @override
  String m0YonundeIlerle(Object p0) {
    return 'Head towards $p0';
  }

  @override
  String get tarifiBitir => 'End directions';

  @override
  String m0Yaklasik1Dk2(Object p0, Object p1, Object p2) {
    return '$p0 · about $p1 $p2';
  }

  @override
  String get yolAraniyor => 'Finding a route…';

  @override
  String get konumunBilinmiyorYolKonumunGelinceCizilir =>
      'Your location is unknown; the route appears once it arrives.';

  @override
  String kusUcusu0YurumekIcinUzun(Object p0) {
    return '$p0 as the crow flies · a long way to walk';
  }

  @override
  String kusUcusu0Yaklasik1Dk(Object p0, Object p1) {
    return '$p0 as the crow flies · about $p1 walk';
  }

  @override
  String rota0(Object p0) {
    return 'Route: $p0';
  }

  @override
  String get basamaksizYolSuAnBulunamadiBu =>
      'No step-free path could be found right now; this path may have steps.';

  @override
  String get rotayiKapat => 'Close route';

  @override
  String get yolaCik => 'Start';

  @override
  String get rotamiGonder => 'Send my route';

  @override
  String get yolUstundeBirMolaYeriVar => 'There is a MOLA place on the way:';

  @override
  String yolUstunde0MolaYeriVar(Object p0) {
    return 'There are $p0 MOLA places on the way:';
  }

  @override
  String get topluTasimaylaGit => 'Go by public transport';

  @override
  String get arabaylaGit => 'Go by car';

  @override
  String get buDuragiAtla => 'Skip this stop';

  @override
  String get varincaMolaSanaHaberVerecek =>
      'MOLA will let you know when you arrive.';

  @override
  String kusUcusu0(Object p0) {
    return '$p0 as the crow flies';
  }

  @override
  String get yolTarifi => 'Directions';

  @override
  String get adresiKapat => 'Close address';

  @override
  String m0RotasiniPaylas(Object p0) {
    return 'Share the route \"$p0\"';
  }

  @override
  String get mesajlaGonder => 'Send as a message';

  @override
  String get duraklarinAdlariBirMesajOlarakGider =>
      'The stop names go as a message';

  @override
  String molaRotam01(Object p0, Object p1) {
    return 'My MOLA route: $p0\n$p1';
  }

  @override
  String get gezginlerlePaylas => 'Share with travellers';

  @override
  String get sehrinNabzindaGorunurYuruyenOldukcaPuan =>
      'Shows in City pulse; you earn points as others walk it';

  @override
  String m0Kaydedildi(Object p0) {
    return '\"$p0\" is saved.';
  }

  @override
  String m0Silindi(Object p0) {
    return '\"$p0\" is deleted.';
  }

  @override
  String get geriAl => 'Undo';

  @override
  String get rotalarim => 'My routes';

  @override
  String get suAnkiRotan => 'Your current route';

  @override
  String get rotanBosBirYerinPenceresindekiRotama =>
      'Your route is empty. Add stops with \"Add to my route\" on a place, or start one of the routes below.';

  @override
  String m0Durak1(Object p0, Object p1) {
    return '$p0 stops · $p1';
  }

  @override
  String get basla => 'Start';

  @override
  String get duzenle => 'Edit';

  @override
  String get kayitliRotalarin => 'Your saved routes';

  @override
  String get henuzKayitliRotanYokRotaniKaydedebilir =>
      'No saved routes yet. Save your route, or take one of the routes on a city page.';

  @override
  String get buRotaninYerleriArtikHaritadaYok =>
      'This route\'s places are no longer on the map.';

  @override
  String get sil2 => 'Delete';

  @override
  String get yuruyusIptalEdildi => 'The walk was cancelled.';

  @override
  String get iptalEdilemedi => 'Could not cancel.';

  @override
  String get yuruyusunAcildiKatilanlarSaatiVeBulusma =>
      'Your walk is open. People who join see the time and meeting place.';

  @override
  String get saatEnAz1SaatEn =>
      'The time must be between 1 hour and 30 days from now.';

  @override
  String get nottaUygunsuzBirSozVar => 'The note has an inappropriate word.';

  @override
  String get ayniAndaEnCok3Yuruyus => 'You can have at most 3 open walks.';

  @override
  String get yuruyusAcilamadi => 'The walk could not be opened.';

  @override
  String get yuruyusAc => 'Open a walk';

  @override
  String get bulusmaYeriHerZamanBirMola =>
      'The meeting place is always a MOLA place. No live location is shared, and who joins is not shown.';

  @override
  String get yuruyuslerYuklenemedi => 'Walks could not load.';

  @override
  String get yaklasanYuruyusYokIlkiniSenAc =>
      'No upcoming walks. Open the first one.';

  @override
  String bulusma0(Object p0) {
    return 'Meet at: $p0';
  }

  @override
  String m0KisiKatiliyor(Object p0) {
    return '$p0 joining';
  }

  @override
  String m0KisiSevdi(Object p0) {
    return 'Loved by $p0';
  }

  @override
  String get iptalEt => 'Cancel';

  @override
  String get katiliyorsun => 'You\'re in';

  @override
  String get katil => 'Join';

  @override
  String get bulusmaYeriMolaYeri => 'Meeting place (a MOLA place)';

  @override
  String get gunVeSaatSec => 'Pick day and time';

  @override
  String get kisaNotIstegeBagli => 'Short note (optional)';

  @override
  String get m10SaniyeGeri => 'Back 10 seconds';

  @override
  String get yenidenDene => 'Try again';

  @override
  String get m10SaniyeIleri => 'Forward 10 seconds';

  @override
  String get sesAcilamadiInternetBaglantiniKontrolEdip =>
      'Audio could not be played. Check your internet connection and try again.';

  @override
  String get arkadaMuzikAcik => 'Background music on';

  @override
  String get arkadaMuzikKapali => 'Background music off';

  @override
  String get buCumledenDinlemekIcinDokun => 'Tap to listen from this sentence';

  @override
  String get oyGonderilemedi => 'Could not send the vote.';

  @override
  String get onerin30GunlukOylamayaAcildi =>
      'Your suggestion is open for a 30-day vote.';

  @override
  String get onerideUygunsuzBirSozVar =>
      'The suggestion has an inappropriate word.';

  @override
  String get m30GundeEnCok3Oneri =>
      'You can open at most 3 suggestions in 30 days.';

  @override
  String get oneriGonderilemedi => 'The suggestion could not be sent.';

  @override
  String get oneriKutusu => 'Suggestion box';

  @override
  String get oner => 'Suggest';

  @override
  String get molaIleIlgiliNeIstersenOner =>
      'Suggest anything about MOLA. Your suggestion is voted on for 30 days; if two thirds of voters say yes and enough people vote, the MOLA team reviews it.';

  @override
  String get onerilerYuklenemediInternetGelinceAsagiCekip =>
      'Suggestions could not load. Pull down to refresh when online.';

  @override
  String get henuzOneriYokIlkOneriyiSen =>
      'No suggestions yet. Make the first one.';

  @override
  String get oylamada => 'Voting';

  @override
  String get sonuclananlar => 'Decided';

  @override
  String molaEkibi0(Object p0) {
    return 'MOLA team: $p0';
  }

  @override
  String seninOnerin0Evet1Hayir(Object p0, Object p1) {
    return 'Your suggestion · $p0 yes, $p1 no';
  }

  @override
  String evet0(Object p0) {
    return 'Yes · $p0';
  }

  @override
  String hayir0(Object p0) {
    return 'No · $p0';
  }

  @override
  String get neOnerirsin => 'What do you suggest?';

  @override
  String get kisacaOnerin => 'Your suggestion in short';

  @override
  String get bunuMuDemekIstedin => 'Did you mean one of these?';

  @override
  String get evetDe => 'Vote yes';

  @override
  String get birazAnlatIstegeBagli => 'Tell a bit more (optional)';

  @override
  String get tarihiYer => 'Historic site';

  @override
  String get muze2 => 'Museum';

  @override
  String get yemeIcme => 'Food and drink';

  @override
  String get baska => 'Other';

  @override
  String get eksikBirYerBildir => 'Report a missing place';

  @override
  String get sectiginNoktadakiYerinAdiniYazVe =>
      'Write the name of the place at the spot you picked and choose what kind of place it is.';

  @override
  String get notunIstegeBagli => 'Your note (optional)';

  @override
  String get onceEnAzBirFotografEkle => 'Add at least one photo first.';

  @override
  String get fotograflariGondermekIcinKutuyuIsaretleYa =>
      'Tick the box to send the photos, or remove them.';

  @override
  String get tesekkurlerNotunMolaEkibineIletildi =>
      'Thanks, your note was sent to the MOLA team.';

  @override
  String get buYerHakkinda => 'About this place';

  @override
  String get kulturelDegil => 'Not cultural';

  @override
  String get bilgiYanlis => 'Wrong info';

  @override
  String get fotografPaylas => 'Share a photo';

  @override
  String get sehrinNabziKuresi => 'City pulse orb';

  @override
  String get kucuk => 'Small';

  @override
  String get buyuk => 'Large';

  @override
  String get acilDurum112 => 'Emergency: 112';

  @override
  String get aramaEkrani112YaziliAcilirAramayi =>
      'Opens the dialler with 112; you start the call';

  @override
  String get kadesKadinDestekUygulamasiYukluyseUygulama =>
      'KADES: women\'s support app. Opens the app if installed, otherwise its store page.';

  @override
  String get kadesKadinDestekUygulamasi => 'KADES, women\'s support app';

  @override
  String get kesif => 'Explore';

  @override
  String get kesfinVeMolaNinRotalari => 'Your exploring and MOLA routes';

  @override
  String get anlikNotlarRotalarYuruyuslerAnlatimlarSarki =>
      'Live notes, routes, walks, local stories, song';

  @override
  String get cikmadanOnceBilmenGerekenler => 'What to know before you head out';

  @override
  String get sureyeSiganYerleriSiraylaRotamA =>
      'I put the places that fit in My route, in order';

  @override
  String get esnafaYaDaGorevliyeGostereceginHazir =>
      'Ready sentences to show to staff or passers-by';

  @override
  String get topluluk => 'Community';

  @override
  String get yerOnerileriniOyla => 'Vote on suggestions';

  @override
  String get eksikYerBildirimlerindeOnerilenYerler =>
      'Places suggested in missing-place reports';

  @override
  String get molaIcinOnerOnerileriOyla =>
      'Suggest for MOLA, vote on suggestions';

  @override
  String get eksikYerBildir => 'Report a missing place';

  @override
  String get haritadaOlmasiGerekenBirYer => 'A place that should be on the map';

  @override
  String get benim => 'Mine';

  @override
  String get suAnkiRotanVeKaydettiginRotalar =>
      'Your current route and the routes you saved';

  @override
  String get gununHatirasi2 => 'Today\'s keepsake';

  @override
  String get bugunUgradiginYerlerinKarti =>
      'A card of the places you visited today';

  @override
  String get gezdiginYerlerSemtSemtBulundugunSehir =>
      'Places you visited, by neighbourhood; this city first';

  @override
  String get sevdiklerimVeGideceklerim => 'Favourites and places to go';

  @override
  String get kaydettiginYerler => 'Places you saved';

  @override
  String get alerjenleriniSecOnerilerdeDikkateAlalim =>
      'Pick your allergens so suggestions consider them';

  @override
  String get ayarlar => 'Settings';

  @override
  String get gorunum => 'Appearance';

  @override
  String get gunduz => 'Day';

  @override
  String get gece => 'Night';

  @override
  String get guneseGore => 'By the sun';

  @override
  String get okumaHizi => 'Reading speed';

  @override
  String get yavas => 'Slow';

  @override
  String get normal => 'Normal';

  @override
  String get hizli => 'Fast';

  @override
  String get dil => 'Language';

  @override
  String get muzekartImVar => 'I have a Müzekart';

  @override
  String get gectigiYerlerdeUcretsizGirisiGosteririm =>
      'I show free entry where it is accepted';

  @override
  String get molaHaritaGorunumuDeneme => 'MOLA map style (trial)';

  @override
  String get openstreetmapIleCizilenKendiHaritamiz =>
      'Our own map, drawn with OpenStreetMap';

  @override
  String get konumTakibiniSurdur => 'Resume location tracking';

  @override
  String get konumTakibiniDuraklat => 'Pause location tracking';

  @override
  String get yakindakiYerleriYenidenHaberVeririm =>
      'I will tell you about nearby places again';

  @override
  String get pilKorunurBuSiradaYakindakiYerleri =>
      'Saves battery; no nearby alerts meanwhile';

  @override
  String get gizlilik => 'Privacy';

  @override
  String get konumunVeVerilerinNereyeGider => 'Where your location and data go';

  @override
  String get molaNedir => 'What is MOLA?';

  @override
  String get tanitimiYenidenGor => 'See the intro again';

  @override
  String get denemeNotlarim => 'My test notes';

  @override
  String get bildirimlerinVeMolaOlcumu =>
      'Your reports and the break measurement';

  @override
  String get denemeNotlariSilinsinMi => 'Delete test notes?';

  @override
  String get butunBildirimlerinVeMolaOlcumuBu =>
      'All your reports and the break measurement will be deleted from this phone. This cannot be undone.';

  @override
  String get notlariSil => 'Delete notes';

  @override
  String get bildirimlerinIncelensinDiyeMolaEkibineDe =>
      'Your reports also go to the MOLA team for review. The break measurement stays only on this phone; when you tap \"Send\", you choose where to share it.';

  @override
  String get masaKalkisOlcumu => 'Leaving the table';

  @override
  String get saatlikOturusHaberi => 'Hourly sitting notices';

  @override
  String get kalkipYuruyen => 'Got up and walked';

  @override
  String get gosterilenOneri => 'Suggestions shown';

  @override
  String get oneriyeGidilen => 'Suggestions followed';

  @override
  String bildirimlerin0(Object p0) {
    return 'Your reports ($p0)';
  }

  @override
  String get henuzYokBirYerinSayfasindakiBu =>
      'None yet. You can add one from \"About this place\" on a place page, or with \"Report a missing place\" in the menu.';

  @override
  String get buNotuSil => 'Delete this note';

  @override
  String get verilerinSilinsinMi => 'Delete your data?';

  @override
  String get sunucudakiPuanlarinUgradiginYerlerDegerlendirmelerinOylarin =>
      'Your points on the server, the places you stopped at, your ratings, hearts, votes, reports and report photos are deleted, and your anonymous account is closed. Your points and break answers on the phone are reset too. This cannot be undone.\n\nThe lists on this phone (favourites included), your Sensitivities choices and weight are kept.';

  @override
  String get kaydinSilindiYenidenKullanirsanYeniBir =>
      'Your record was deleted. If you use MOLA again, a new anonymous account is opened.';

  @override
  String get silinemediInternetiniKontrolEdipYenidenDener =>
      'It could not be deleted; could you check your internet and try again?';

  @override
  String get konumunTelefondaIslenir => 'Your location is not stored by MOLA';

  @override
  String get haritaGoruntusuInternettenGelir =>
      'Map images come from the internet';

  @override
  String get haritaParcalariHaritaServisindenIndirilirBu =>
      'Map tiles are downloaded from the map service. So the service can see the area you are looking at; it does not know who you are.';

  @override
  String get aramaVeYolTarifi => 'Search and directions';

  @override
  String get birAdresAradigindaYazdiginKelimelerHarita =>
      'When you search for an address, the words you type and a location rounded to about a kilometre go to the map service (Mapbox). For walking, cycling and scooter directions, the two ends of the route go to OpenRouteService, or to Mapbox if it does not answer. Points along the route go to Open-Meteo for slope information. For cars and public transport, the route opens in your phone\'s maps app.';

  @override
  String get havaDurumu => 'Weather';

  @override
  String get havaIcinYaklasikKonumunBirKilometre =>
      'For the weather, your approximate location (rounded to about a kilometre) goes to the Open-Meteo weather service. Who you are does not.';

  @override
  String get listelerin => 'Your lists';

  @override
  String get sevdiklerinGideceklerinSectiginAlerjenlerGirdiginKilo =>
      'Your places to go, the allergens you pick, the weight you enter and your answers to \"How was this break?\" are kept only on this phone and go when you delete the app. Places you tap the heart on are also recorded anonymously on the server, to show how many people love them.';

  @override
  String get puanlarinSunucudaSaklanir => 'Your points are kept on the server';

  @override
  String get puanlarinKaybolmasinDiyeMolaSanaAdsiz =>
      'So your points are not lost, MOLA opens an anonymous guest account for you; it does not ask for your name, email or phone number. The server keeps the type and amount of each point, the place you visited, the distance you walked and the day.';

  @override
  String get bugunBuradaydilar => 'Here today';

  @override
  String get birYerdeBirkacDakikaDuruncaSunucuya =>
      'When you stay at a place for a few minutes, only the place and the day go to the server; not your location, the time or who you are. These records are deleted after 7 days. Others see only a count, and only if at least 3 people visited that day.';

  @override
  String get paylastiklarin => 'What you share';

  @override
  String get paylastiginRotaYerelAnlatimYeriFotograf =>
      'Routes, local narrative places, photos, voices or songs you share are kept on the server with your anonymous account. Photos, voices, songs and local places are reviewed first. You can delete all of them with \"Delete my data\" in Privacy.';

  @override
  String get degerlendirmelerin => 'Your ratings';

  @override
  String get birYeriDegerlendirirsenSectiginBasliklarAdsiz =>
      'If you rate a place, the headings you pick are kept on the server with your anonymous account. Others see only a summary, and only once at least 3 people have rated it; nobody sees who said what.';

  @override
  String get uygulamayiSilersen => 'If you delete the app';

  @override
  String get uygulamayiSilmekSunucudakiKaydiSilmezSunucudaki =>
      'Deleting the app does not delete your record on the server. You can delete it with the \"Delete my data\" button at the end of this screen.';

  @override
  String get denemeNotlarin => 'Your test notes';

  @override
  String get eksikYerOnerilerinVeYerlerHakkindaki =>
      'Your missing-place suggestions and place reports go to the server with your anonymous account so the MOLA team can review them, including the point you picked and your note. If you tap \"I\'m here, fix its location\", only the point where you are at that moment is sent. The name and approximate location of a place you suggest are shown to nearby explorers for voting; your note and who you are are not. The break measurement stays on the phone; it is shared only if you tap \"Send\".';

  @override
  String get bildirimdekiFotograflar => 'Photos in reports';

  @override
  String get bildirimeEklediginFotograflarTelefondaKucultulurKonum =>
      'Photos you add to a report are shrunk on the phone and their location and device details are removed. They sit in a closed store that only the MOLA team can see. If you gave permission and the team approves, they may be shown on the place page; photos showing faces or number plates are not published.';

  @override
  String adsizHesapNumaran0(Object p0) {
    return 'Your anonymous account number: $p0';
  }

  @override
  String get verilerimiSil => 'Delete my data';

  @override
  String m0Yuruyorsun(Object p0) {
    return 'You\'ve been walking for $p0';
  }

  @override
  String get birazOturupDinlenmeyeNeDersin =>
      'How about sitting down for a rest?';

  @override
  String yaninda0DaVar(Object p0) {
    return ' $p0 is right next to it.';
  }

  @override
  String m01DkOtede2Var3(
    Object p0,
    Object p1,
    Object p2,
    Object p3,
    Object p4,
  ) {
    return '$p0 $p2 is $p1 min away$p3.$p4';
  }

  @override
  String m0BuradaGercekDunyayaDonVe(Object p0) {
    return 'You have arrived at $p0. Look up and start exploring.';
  }

  @override
  String get tarihiYerler => 'historic sites';

  @override
  String get muzeler2 => 'museums';

  @override
  String get yemeIcmeYerleri => 'places to eat';

  @override
  String get parklar => 'parks';

  @override
  String get seyirNoktalari2 => 'viewpoints';

  @override
  String get sahneler2 => 'stages';

  @override
  String get carsilar => 'bazaars';

  @override
  String get zanaatAtolyeleri2 => 'craft workshops';

  @override
  String buHafta0MolaninHicbiriDaha(Object p0) {
    return 'None of your $p0 breaks this week left you feeling better';
  }

  @override
  String m0EnCok1(Object p0, Object p1) {
    return '$p0; most of all $p1.';
  }

  @override
  String get bugunkuMolanIyiGeldi => 'Today\'s break left you feeling better.';

  @override
  String bugun0MolanIyiGeldi(Object p0) {
    return '$p0 of today\'s breaks left you feeling better.';
  }

  @override
  String m0PuanKazandin(Object p0) {
    return 'you earned $p0 points';
  }

  @override
  String m0Ve1(Object p0, Object p1) {
    return '$p0 and $p1';
  }

  @override
  String get buHaftaninHedefiTamam => 'This week\'s goal is done.';

  @override
  String buHafta01Gun2(Object p0, Object p1) {
    return 'This week: $p0/$p1 days.';
  }

  @override
  String bugun012(Object p0, Object p1, Object p2) {
    return 'Today $p0.$p1 $p2';
  }

  @override
  String get digerYerler => 'Other places';

  @override
  String m0YerinHepsiTamam(Object p0) {
    return 'All $p0 places done';
  }

  @override
  String m0Yerin1Tanesi(Object p0, Object p1) {
    return '$p1 of $p0 places';
  }

  @override
  String get oncekiRotam => 'My previous route';

  @override
  String get rota2 => 'Route';

  @override
  String onerilenYuruyus0(Object p0) {
    return 'Suggested walk: $p0';
  }

  @override
  String get molaYuruyusu => 'Break walk';

  @override
  String get hemenKalktin => 'Quick start';

  @override
  String kesif0(Object p0) {
    return 'Explored: $p0';
  }

  @override
  String damgaSeti0(Object p0) {
    return 'Stamp set: $p0';
  }

  @override
  String get buSurumSunucuyaBagliDegil =>
      'This version is not connected to a server; your data stays only on this phone and is deleted when you delete the app.';

  @override
  String get degerlendirmemiSil => 'Delete my rating';

  @override
  String get onceYerinAdiniYaz => 'Please write the place\'s name first.';

  @override
  String get telefonundan112yiAra => 'Call 112 from your phone.';

  @override
  String get tekYeriTamam => 'Its one place is done';

  @override
  String hikayedeVikipediMaddesi0(Object p0) {
    return 'The story draws on the Wikipedia article \"$p0\" (CC BY-SA 4.0).';
  }

  @override
  String get hikayeninKaynaklari => 'Sources of the story:';

  @override
  String get kiloAraligi => 'Enter a number between 25 and 300 kg.';

  @override
  String get oncekiCumle => 'Previous sentence';

  @override
  String get sonrakiCumle => 'Next sentence';

  @override
  String m0HaritadanCikti(Object p0) {
    return '$p0 was removed from the map.';
  }

  @override
  String get cevrimdisiHaritaSilinsinMi =>
      'Delete this city\'s offline map? It can\'t be downloaded again without internet.';

  @override
  String get paylasimlarYuklenemedi =>
      'Couldn\'t load posts. Check your internet connection.';

  @override
  String get baziPaylasimlarYuklenemedi => 'Some posts couldn\'t be loaded.';

  @override
  String get yeniHesapSiniri =>
      'Your account is new, so that\'s all for today. You can share more tomorrow.';

  @override
  String get bugunlukSinirDoldu =>
      'You\'ve reached today\'s limit. You can try again tomorrow.';

  @override
  String get odulIcinHesapUygunDegil =>
      'Your account must be at least 7 days old to claim a reward. You can claim up to 3 a week.';

  @override
  String get sikayetler => 'Reports';

  @override
  String get sikayetYok => 'No reports to review.';

  @override
  String get sikayetKalsin => 'Keep';

  @override
  String get sikayetKaldir => 'Remove';

  @override
  String get sikayetKaldirilsinMi =>
      'Remove this? Nobody will be able to see it.';

  @override
  String get sikayetGizlendi => 'Hidden by reports';

  @override
  String get yayinKorumasi => 'Launch protection';

  @override
  String get yayinKorumasiAcik =>
      'On: votes from new accounts count after 3 days, and they can share less on their first day.';

  @override
  String get yayinKorumasiKapali =>
      'Off: votes and points are not limited during the trial. Turn it on when the app launches.';

  @override
  String get yoneticiKoduKisa =>
      'Your admin code is short. A code of at least 16 characters keeps other people\'s attempts from making you wait.';

  @override
  String get saatiBilinmiyor => 'Hours unknown';

  @override
  String get ucretiBilinmiyor => 'Fee unknown';

  @override
  String fotograf0(Object p0) {
    return 'Photo: $p0';
  }

  @override
  String get gezginlerden => 'From travellers';

  @override
  String get notBirak => 'Leave a note';

  @override
  String get tumunuGor => 'See all';

  @override
  String get yerNotuYok => 'No notes for this place yet.';

  @override
  String get notlarYuklenemedi => 'Notes couldn\'t be loaded.';

  @override
  String get yerSesiGezginden => 'Told by a traveller';

  @override
  String get fotografKisa => 'Photo';

  @override
  String bilgiYanlisAciklama(Object p0) {
    return 'What is wrong on the $p0 page? If you know the right answer, write that too. Only the MOLA team sees this.';
  }

  @override
  String kulturelDegilAciklama(Object p0) {
    return 'Why do you think $p0 is not a cultural place? Writing is optional. Only the MOLA team sees this.';
  }

  @override
  String fotografPaylasAciklama(Object p0) {
    return 'Share your photo of $p0 with other travellers. Once the MOLA team approves it, it appears on the place page and in the feed and you earn 100 points. The most-thanked photo of the month is this place\'s cover for all of next month; if it is yours, 100 more points.';
  }

  @override
  String get yanlisOlanBilgi => 'What is wrong';

  @override
  String get onceYanlisiYaz => 'First write what is wrong.';

  @override
  String get fotografIncelenecek =>
      'Thanks. Your photo will be published after review.';

  @override
  String get kasifAdin => 'Your explorer name (optional)';

  @override
  String get kasifAdinAciklama =>
      'Once approved, \"Explorer: your name\" is shown under your contribution for everyone. It can be a nickname; leave it empty to stay anonymous.';

  @override
  String get kasifAdiKurali =>
      'The name must be 2-40 letters, without links, @ or /.';

  @override
  String kasif0(Object p0) {
    return 'Explorer: $p0';
  }

  @override
  String get katkiGittiAdYazilamadi =>
      'We received it, but your name could not be saved; if approved it is published without a name.';

  @override
  String ayinKapagiKasif(Object p0) {
    return 'Cover of the month · Explorer: $p0';
  }

  @override
  String get buAyinSarkisi => 'Song of this month';

  @override
  String get buAyinOylamasi => 'This month\'s vote';

  @override
  String sarkiKazanirsa(Object p0) {
    return 'The song with the most votes this month is the city\'s song for all of $p0, and its sender earns 100 points. Votes start over each month.';
  }

  @override
  String sarkiGonderAciklama(Object p0) {
    return 'The MOLA team reviews it; if all is well you earn 100 points and your song opens for voting. If it gets the most votes this month, it is the city\'s song for all of $p0 with your name on it, and you earn 100 more points.';
  }

  @override
  String get yerelAnlatimAciklama =>
      'Places no book mentions but locals know. If the place you describe is approved it is added to MOLA, with your name as its explorer if you like, and you earn 100 points. 20 points for each place you confirm that gets approved.';

  @override
  String get yerelAnlatimSonucu =>
      'Once 3 travellers say \"I know this place\", the MOLA team reviews it. If all is well the place is added to MOLA, appears on the city page and in the feed, and you earn 100 points.';

  @override
  String get katkiFotograf =>
      'Photo: Once approved it appears on the place page and in the feed, 100 points. The most-thanked photo of the month is that place\'s cover for all of next month, 100 more points.';

  @override
  String get katkiSes =>
      'Voice: You tell a place in your own voice; once approved it is added to MOLA and anyone can listen on the place page and in the feed. 100 points.';

  @override
  String get katkiYerelAnlatim =>
      'Local account: You describe a place no book mentions; once 3 people confirm it and it is approved, it is added to MOLA. 100 points for you, 20 for each confirmer.';

  @override
  String get katkiSarki =>
      'Song: You send your own song or an anonymous piece you perform; once approved it opens for voting, 100 points. The most voted song of the month is the city\'s song for all of next month, 100 more points.';

  @override
  String get katkiRota =>
      'Route: You share the places you visited as a route; when someone walks half of it, 10 points.';

  @override
  String get konumundan => 'From your location';

  @override
  String get yolda => 'On the way:';

  @override
  String varis0(Object p0) {
    return 'arrive $p0';
  }

  @override
  String get duzYol => 'Flat route';

  @override
  String get hafifYokus => 'Gentle climb';

  @override
  String get dikYokus => 'Steep climb';

  @override
  String yuzde0(Object p0) {
    return '$p0%';
  }

  @override
  String get aydinlik => 'lit';

  @override
  String get enKisa => 'Shortest';

  @override
  String get enDuz => 'Flattest';

  @override
  String get enAydinlik => 'Best lit';

  @override
  String get ardindan => 'Then';

  @override
  String get solaDon => 'Turn left';

  @override
  String get sagaDon => 'Turn right';

  @override
  String get hafifSolaDon => 'Bear left';

  @override
  String get hafifSagaDon => 'Bear right';

  @override
  String get keskinSolaDon => 'Sharp left';

  @override
  String get keskinSagaDon => 'Sharp right';

  @override
  String get geriDon => 'Turn around';

  @override
  String get duzDevamEt => 'Go straight';

  @override
  String get tarifSesiniKapat => 'Mute directions';

  @override
  String get tarifSesiniAc => 'Unmute directions';

  @override
  String get yolAyrintilariniAc => 'Show route details';

  @override
  String get yolAyrintilariniKapat => 'Hide route details';

  @override
  String get rotaninTamaminiGoster => 'Show the whole route';

  @override
  String m0BaskaUygulamadaAcilir(Object p0) {
    return '$p0, opens in another maps app';
  }

  @override
  String yer0Yola1Uzakta(Object p0, Object p1) {
    return '$p0, $p1 from the route';
  }

  @override
  String get hemenYaninda => 'Right next to you:';

  @override
  String get vapuraBin => 'Take the ferry';

  @override
  String m0VapurunaBin(Object p0) {
    return 'Take the $p0 ferry';
  }

  @override
  String get rotayaEkle => 'Add stop';

  @override
  String durak0(Object p0) {
    return 'Stop: $p0';
  }

  @override
  String m0DuragaUgrayarak(Object p0) {
    return 'with $p0 stops';
  }

  @override
  String duraginYol0(Object p0) {
    return 'Your stop: $p0';
  }

  @override
  String get duragin => 'Your stop';

  @override
  String get duragaUgrayanYolYok => 'No route found through this stop';

  @override
  String get haritaninHiziniGoster => 'Show map speed';

  @override
  String get haritaninHiziniGosterAciklama =>
      'Shows frames per second over the map';

  @override
  String get haritayiKaydirHizOlculsun => 'Move the map to measure';

  @override
  String m0KareSaniyeEnAz1M2Ms(Object p0, Object p1, Object p2, Object p3) {
    return '$p0 fps · min $p1 · $p2 ms · mode $p3';
  }

  @override
  String get henuzPuanYokIlkPuaniSenVer =>
      'No rating yet. Be the first to rate.';

  @override
  String get puan3KisiDegerlendirinceGorunur =>
      'The rating appears once 3 people have rated.';

  @override
  String get burayaGidinceDegerlendirebilirsin =>
      'You can rate this place once you visit. You have 7 days after your visit.';

  @override
  String get enAzVapur => 'Least ferry';

  @override
  String get yokusluYol => 'Hilly';

  @override
  String get yolCizilemedi =>
      'The route could not be drawn. The dashed line only shows the direction; try again in a moment.';

  @override
  String get hataKayitlari => 'Error log';

  @override
  String get hataYok => 'No errors recorded.';

  @override
  String get hatalariKopyala => 'Copy all';

  @override
  String m0Bank(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 benches',
      one: '1 bench',
    );
    return '$_temp0';
  }

  @override
  String m0Merdiven(int p0) {
    String _temp0 = intl.Intl.pluralLogic(
      p0,
      locale: localeName,
      other: '$p0 staircases',
      one: '1 staircase',
    );
    return '$_temp0';
  }

  @override
  String ilki0Sonra(Object p0) {
    return 'the first after $p0';
  }

  @override
  String uzaklik0Sonra(Object p0) {
    return 'after $p0';
  }

  @override
  String m0MCikis(Object p0) {
    return '$p0 m climb';
  }

  @override
  String enDik0Yuzde1Derece2(Object p0, Object p1, Object p2) {
    return 'steepest $p0, $p1% ($p2°)';
  }

  @override
  String km0De(Object p0) {
    return 'in km $p0';
  }

  @override
  String metre0De(Object p0) {
    return 'at $p0 m';
  }

  @override
  String vapur0SeferSaatlerineBak(Object p0) {
    return 'Ferry: $p0 (check the timetable)';
  }

  @override
  String get vapurVarSeferSaatlerineBak =>
      'Includes a ferry (check the timetable)';

  @override
  String get vapurBeklemesiSureyeEklenmedi =>
      'Waiting for the ferry is not included in the time';

  @override
  String get ayrintilarIcinDokun => 'Tap for details';

  @override
  String m0IskelesindeIn(String p0) {
    return 'Get off at $p0 Pier and continue';
  }

  @override
  String get buradayimYeriniDuzelt => 'I\'m here, fix its location';

  @override
  String get buradayimGonder => 'I\'m here, send';

  @override
  String p0HaritadaSenden1UzaktaGorunuyor(Object p0, Object p1) {
    return '$p0 appears $p1 away from you on the map. If you are standing at it now, you can suggest this spot as the right location.\n\nOnly this spot is sent. The map does not change until the MOLA team approves it.';
  }

  @override
  String get yerDuzeltmeleri => 'Location fixes';

  @override
  String get onayBekleyenDuzeltmeYok => 'No location fixes waiting.';

  @override
  String p0Kayacak(Object p0) {
    return 'Moves $p0';
  }

  @override
  String p0KisiOnerdi(Object p0) {
    return '$p0 people suggested';
  }

  @override
  String get haritadaBak => 'See on map';
}
