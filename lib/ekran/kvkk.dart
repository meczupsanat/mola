import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Veri sorumlusunun bilgileri (Müslüm, 24 Aralık 2026). Adres boşsa
/// ekranda o satır hiç görünmez; ad ve e-posta boşsa "henüz eklenmedi" yazar.
class VeriSorumlusu {
  static const ad = 'Müslüm KESİCİ';
  static const adres = '';
  static const eposta = 'destek@meczup.org';
}

/// KVKK (6698 sayılı Kanun) 10. madde kapsamındaki aydınlatma metni.
/// Metin uygulamanın bugün gerçekten yaptığını anlatır; bir veri akışı
/// değişirse burası da değişmeli. Yayından önce bir hukukçu gözden geçirmeli.
class KvkkEkrani extends StatelessWidget {
  const KvkkEkrani({super.key});

  static String _bos(String v) =>
      v.isEmpty ? dil('(henüz eklenmedi)', '(not yet added)') : v;

  static List<(String, String)> get bolumler => [
    (
      dil('1. Veri sorumlusu', '1. Data controller'),
      dil(
        'Kişisel verilerin, 6698 sayılı Kişisel Verilerin Korunması Kanunu '
            '("KVKK") uyarınca veri sorumlusu sıfatıyla aşağıdaki kişi '
            'tarafından işlenir.\n'
            'Ad ya da unvan: ${_bos(VeriSorumlusu.ad)}\n'
            '${VeriSorumlusu.adres.isEmpty ? '' : 'Adres: ${VeriSorumlusu.adres}\n'}'
            'E-posta: ${_bos(VeriSorumlusu.eposta)}',
        'Your personal data is processed by the following person as data '
            'controller under Turkish Law No. 6698 on the Protection of '
            'Personal Data ("KVKK").\n'
            'Name or title: ${_bos(VeriSorumlusu.ad)}\n'
            '${VeriSorumlusu.adres.isEmpty ? '' : 'Address: ${VeriSorumlusu.adres}\n'}'
            'Email: ${_bos(VeriSorumlusu.eposta)}',
      ),
    ),
    (
      dil('2. Hangi verileri işliyoruz', '2. What data we process'),
      dil(
        '• Kimlik: Adın, e-postan ve telefon numaran istenmez. MOLA sana '
            'rastgele bir numarayla adsız bir misafir hesap açar.\n'
            '• Uygulama kullanımı: Kazandığın her puanın türü ve miktarı, '
            'uğradığın yer, yürüdüğün mesafe ve günü; bir yerde durduğunda '
            'yerin adı ve gün; yerlere verdiğin değerlendirmeler; önerilen '
            'yerlere verdiğin oylar.\n'
            '• Bildirimler: Eksik yer ya da yanlış bilgi bildirirken seçtiğin '
            'tür, yer, haritada seçtiğin nokta, yazdığın not ve eklediğin '
            'en çok 3 fotoğraf. Fotoğrafların konum ve cihaz bilgisi '
            'gönderilmeden telefonda silinir.\n'
            '• Paylaşımlar: Paylaştığın rotanın adı ve durakları; rotalara, '
            'yerel anlatımlara verdiğin oylar ve şikâyetler.\n'
            '• Yerel anlatım yeri: Bir yeri anlattığında yazdığın ad ve '
            'metin ile o anki konumun (yerin konumu olarak).\n'
            '• Ses kaydı: Bir yeri kendi sesinle anlattığında kaydın ve '
            'süresi. Kayıt yalnız sen düğmeye bastığında başlar.\n'
            '• Şehrin şarkısı: Gönderdiğin şarkı dosyası, eserin adı ve '
            'görünmesini istediğin ad (takma ad olabilir).\n'
            '• Konum: Bulunduğun yerin koordinatları MOLA\'nın sunucusuna '
            'gönderilmez; yakındaki yerler telefonda hesaplanır. Tek istisna, '
            'kendin bir yerel anlatım yeri gönderdiğindir.',
        '• Identity: Your name, email and phone number are not asked for. '
            'MOLA opens an anonymous guest account with a random number.\n'
            '• App use: The type and amount of each point you earn, the place '
            'you visited, the distance you walked and the day; the place and '
            'day when you stop somewhere; your ratings of places; your votes '
            'on suggested places.\n'
            '• Reports: When you report a missing place or wrong information, '
            'the type, the place, the point you picked on the map, your note '
            'and up to 3 photos. Location and device details are removed from '
            'the photos on the phone before sending.\n'
            '• Sharing: The name and stops of a route you share; your votes '
            'and reports on routes and local accounts.\n'
            '• Local-account place: When you describe a place, the name and '
            'text you write and your location at that moment (as the place\'s '
            'location).\n'
            '• Voice recording: When you describe a place in your own voice, '
            'the recording and its length. Recording starts only when you '
            'press the button.\n'
            '• City song: The song file you send, its title and the name you '
            'want shown (can be a nickname).\n'
            '• Location: The coordinates of where you are are not sent to the '
            'MOLA server; nearby places are worked out on the phone. The only '
            'exception is when you send a local-account place yourself.',
      ),
    ),
    (
      dil('3. Telefonunda kalan veriler', '3. Data that stays on your phone'),
      dil(
        'Favorilerin, gideceklerin, Hassasiyetlerim\'de seçtiğin alerjen ve '
            'beslenme tercihleri, girdiğin kilo, "Bu mola nasıl geldi?" '
            'sorusuna verdiğin cevaplar ve test notların yalnız '
            'telefonunda saklanır; MOLA bunlara erişmez. Uygulamayı silersen '
            'bunlar da silinir.',
        'Your favourites, places to go, the allergens and diet preferences you pick '
            'in Sensitivities, the weight you enter, your answers to "How was '
            'this break?" and your test notes are '
            'kept only on your phone; MOLA cannot access them. If you delete '
            'the app, they are deleted too.',
      ),
    ),
    (
      dil('4. Amaçlar', '4. Purposes'),
      dil(
        '• Puanlarının ve keşiflerinin kaybolmaması,\n'
            '• "Bugün buradaydılar" sayısının ve değerlendirme özetlerinin '
            'gösterilmesi (en az 3 kişi olmadan gösterilmez),\n'
            '• Eksik ya da yanlış bilgilerin MOLA ekibince incelenip haritanın '
            'düzeltilmesi,\n'
            '• Kötüye kullanımın önlenmesi (örneğin bir hesap günde en çok 30 '
            'bildirim gönderebilir).',
        '• Keeping your points and discoveries from being lost,\n'
            '• Showing the "Here today" count and rating summaries (never '
            'shown with fewer than 3 people),\n'
            '• Letting the MOLA team review missing or wrong information and '
            'correct the map,\n'
            '• Preventing misuse (for example, an account can send at most 30 '
            'reports a day).',
      ),
    ),
    (
      dil('5. Hukuki sebepler', '5. Legal grounds'),
      dil(
        'Veriler KVKK\'nın 5. maddesinin 2. fıkrası uyarınca; uygulamanın '
            'sunduğu hizmetin yerine getirilmesi için gerekli olması (c bendi) '
            've temel hak ve özgürlüklerine zarar vermemek kaydıyla MOLA\'nın '
            'meşru menfaati (f bendi) sebebiyle işlenir. Bildirimlerin, '
            'değerlendirmelerin ve fotoğrafların gönderilmesi tamamen '
            'isteğe bağlıdır.',
        'Data is processed under Article 5(2) of the KVKK because it is '
            'necessary to provide the app\'s service (point c) and for MOLA\'s '
            'legitimate interest, provided it does not harm your fundamental '
            'rights and freedoms (point f). Sending reports, ratings and photos '
            'is entirely optional.',
      ),
    ),
    (
      dil('6. Fotoğraflar ve ses kayıtları', '6. Photos and recordings'),
      dil(
        'Bildirime eklediğin fotoğraflar kapalı bir depoda saklanır ve yalnız '
            'MOLA ekibi görür. Fotoğrafın sana ait olduğunu ve MOLA\'nın onu '
            'yerin sayfasında kullanabileceğini onaylarsan, ekip incelemesinden '
            'geçen fotoğraf o yerin sayfasında gösterilebilir. Yüz ya da '
            'araç plakası seçilebilen fotoğraflar yayımlanmaz. Başkasına ait '
            'ya da başkasını gösteren fotoğraf gönderme.\n\n'
            'Ses kayıtları da kapalı bir depoda saklanır. Sesin sana ait '
            'olduğunu ve MOLA\'nın onu yayınlayabileceğini onaylamadan kayıt '
            'gönderilemez. Ekip incelemesinden geçen kayıt yerin sayfasında '
            'herkesin dinleyebileceği şekilde yayınlanır. Sesinden '
            'tanınabileceğini unutma; kayıtta adını, adresini ya da başkasının '
            'bilgisini söyleme. Kaydını "Verilerimi sil" ile kaldırabilirsin.\n\n'
            'Şehrin şarkısı için gönderdiğin kayıt, eserin sana ait ya da '
            'anonim olduğunu ve MOLA\'ya yayın izni verdiğini beyan etmeden '
            'gönderilemez. Ekip onayından sonra şehrin sayfasında görünecek '
            'adınla oylamaya açılır. Telif bildirimi gelirse kayıt '
            'gizlenip yeniden incelenir.',
        'Photos you add to a report are kept in a closed store that only the '
            'MOLA team can see. If you confirm that the photo is yours and that '
            'MOLA may use it on the place page, a photo that passes the team\'s '
            'review may be shown on that place\'s page. Photos in which a face '
            'or a number plate can be made out are not published. Do not send '
            'photos that belong to someone else or show other people.\n\n'
            'Recordings are also kept in a closed store. A recording cannot be '
            'sent unless you confirm it is your voice and that MOLA may '
            'publish it. A recording that passes the team\'s review is '
            'published on the place page for anyone to hear. Remember that '
            'people may recognise your voice; do not say your name, address '
            'or anyone else\'s details. You can remove your recordings with '
            '"Delete my data".\n\n'
            'A song you send for the city song cannot be sent unless you '
            'declare that the work is yours or anonymous and give MOLA '
            'permission to publish it. After the team approves it, it opens '
            'for voting on the city page under the name you chose. If a '
            'copyright report comes in, it is hidden and reviewed again.',
      ),
    ),
    (
      dil('7. Kimlere aktarılır', '7. Who receives data'),
      dil(
        'MOLA, hizmeti sunmak için aşağıdaki hizmet sağlayıcılarla çalışır; '
            'bunlar verileri yalnız bu iş için işler:\n'
            '• Supabase (sunucu ve fotoğraf deposu; Avrupa\'daki sunucu): '
            'misafir hesap, puanlar, ziyaretler, değerlendirmeler, bildirimler '
            've fotoğraflar, paylaşılan rotalar, yerel anlatımlar ve ses '
            'kayıtları ve şarkılar.\n'
            '• Mapbox (ABD): harita görüntüleri için ekranda baktığın bölge; '
            'arama yaptığında yazdığın kelimeler.\n'
            '• OpenRouteService (Heidelberg, Almanya): yürüyüş tarifi '
            'istediğinde rotanın iki ucu.\n'
            '• Open-Meteo: hava durumu için yaklaşık bir kilometreye '
            'yuvarlanmış konum; yokuş bilgisi için rota üzerindeki noktalar.\n'
            '• GitHub (ABD): tiyatro programı dosyası indirilirken teknik '
            'bağlantı bilgisi.\n'
            'Bu sağlayıcıların bir kısmı yurt dışındadır; veriler bu nedenle '
            'KVKK\'nın 9. maddesine uygun olarak yurt dışına aktarılabilir. '
            'Kanunen yetkili kamu kurumlarının talebi halinde de aktarım '
            'yapılabilir. Veriler pazarlama ya da reklam için kimseyle '
            'paylaşılmaz, satılmaz.',
        'To provide the service, MOLA works with the following service '
            'providers, which process data only for this purpose:\n'
            '• Supabase (server and photo store; server in Europe): the guest '
            'account, points, visits, ratings, reports, photos, shared routes, '
            'local accounts, recordings and songs.\n'
            '• Mapbox (USA): the area you look at, for map images; the words '
            'you type when you search.\n'
            '• OpenRouteService (Heidelberg, Germany): the two ends of the '
            'route when you ask for walking directions.\n'
            '• Open-Meteo: your location rounded to about a kilometre for the '
            'weather; points along the route for slope information.\n'
            '• GitHub (USA): technical connection details when the theatre '
            'programme file is downloaded.\n'
            'Some of these providers are abroad, so data may be transferred '
            'abroad in line with Article 9 of the KVKK. Data may also be '
            'shared with public authorities when the law requires it. Data is '
            'never shared or sold for marketing or advertising.',
      ),
    ),
    (
      dil('8. Ne kadar saklanır', '8. How long it is kept'),
      dil(
        'Bir yerde durduğunda tutulan kayıtlar 7 gün sonra silinir. Diğer '
            'veriler, misafir hesabın kullanıldığı sürece ve ilgili mevzuatın '
            'öngördüğü süreler boyunca saklanır; süre bitince silinir ya da '
            'anonim hale getirilir.',
        'The records kept when you stop at a place are deleted after 7 days. '
            'Other data is kept as long as your guest account is used and for '
            'the periods required by law; after that it is deleted or made '
            'anonymous.',
      ),
    ),
    (
      dil('9. Toplama yöntemi', '9. How data is collected'),
      dil(
        'Veriler, uygulamayı kullanırken elektronik ortamda, uygulama '
            'üzerinden toplanır.',
        'Data is collected electronically through the app while you use it.',
      ),
    ),
    (
      dil('10. Hakların', '10. Your rights'),
      dil(
        'KVKK\'nın 11. maddesi uyarınca; verilerinin işlenip işlenmediğini '
            'öğrenme, işlenmişse bilgi isteme, işlenme amacını ve amaca uygun '
            'kullanılıp kullanılmadığını öğrenme, aktarıldığı üçüncü kişileri '
            'bilme, eksik ya da yanlış işlenmişse düzeltilmesini, silinmesini '
            'ya da yok edilmesini isteme, bu işlemlerin aktarılan üçüncü '
            'kişilere bildirilmesini isteme, yalnız otomatik sistemlerle '
            'analiz edilmesi sonucu aleyhine bir sonuç çıkmasına itiraz etme '
            've kanuna aykırı işleme nedeniyle zarara uğrarsan zararın '
            'giderilmesini isteme hakların vardır.\n'
            'Sunucudaki kaydını istediğin an Gizlilik ekranındaki "Verilerimi '
            'sil" düğmesiyle kendin silebilirsin. Diğer başvurularını '
            '${_bos(VeriSorumlusu.eposta)} adresine yazabilirsin. '
            'Başvurun en geç 30 gün içinde ücretsiz yanıtlanır. Hesabın '
            'adsız olduğu için, başvurunda uygulamanın Gizlilik ekranındaki '
            'hesap numaranı belirtmen kaydını bulmamızı sağlar.',
        'Under Article 11 of the KVKK, you have the right to learn whether '
            'your data is processed, to request information if it is, to learn '
            'the purpose of processing and whether it is used for that purpose, '
            'to know the third parties it is transferred to, to request '
            'correction if it is incomplete or wrong, to request its deletion '
            'or destruction, to request that these steps be notified to the '
            'third parties it was transferred to, to object to a result against '
            'you arising solely from automated analysis, and to claim '
            'compensation if you suffer damage from unlawful processing.\n'
            'You can delete your record on the server yourself at any time '
            'with the "Delete my data" button on the Privacy screen. You can '
            'write other requests to ${_bos(VeriSorumlusu.eposta)}. A request is '
            'answered free of charge within 30 days at the latest. Since your '
            'account is anonymous, giving the account number shown on the '
            'Privacy screen lets us find your record.',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(
        title: Text(dil('KVKK aydınlatma metni', 'Privacy notice (KVKK)')),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          32 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        children: [
          for (final (baslik, metin) in bolumler)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(baslik, style: yazi.titleMedium),
                  const SizedBox(height: 6),
                  SelectableText(
                    metin,
                    style: yazi.bodyMedium?.copyWith(
                      color: MolaRenk.metinIkincil,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
