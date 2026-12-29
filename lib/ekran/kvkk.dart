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

  /// Arapça seçiliyse Arapça metin; yoksa dil().
  static String _uc(String tr, String en, String ar) =>
      arapcaMi ? ar : dil(tr, en);

  static String _bos(String v) => v.isEmpty
      ? _uc('(henüz eklenmedi)', '(not yet added)', '(لم يُضف بعد)')
      : v;

  static List<(String, String)> get bolumler => [
    (
      _uc('1. Veri sorumlusu', '1. Data controller', '1. المسؤول عن البيانات'),
      _uc(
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
        "تُعالَج بياناتك الشخصية من قِبل الشخص التالي بصفته المسؤول عن البيانات وفقًا للقانون التركي رقم 6698 لحماية البيانات الشخصية (KVKK).\nالاسم أو الصفة: ${_bos(VeriSorumlusu.ad)}\n${VeriSorumlusu.adres.isEmpty ? '' : 'العنوان: ${VeriSorumlusu.adres}\n'}البريد الإلكتروني: ${_bos(VeriSorumlusu.eposta)}",
      ),
    ),
    (
      _uc(
        '2. Hangi verileri işliyoruz',
        '2. What data we process',
        '2. البيانات التي نعالجها',
      ),
      _uc(
        '• Kimlik: Adın, e-postan ve telefon numaran istenmez. MOLA sana '
            'rastgele bir numarayla adsız bir misafir hesap açar.\n'
            '• Uygulama kullanımı: Kazandığın her puanın türü ve miktarı, '
            'uğradığın yer, yürüdüğün mesafe ve günü; bir yerde durduğunda '
            'yerin adı ve gün; yerlere verdiğin değerlendirmeler; önerilen '
            'yerlere ve öneri kutusuna verdiğin oylar; gönderdiğin teşekkürler; '
            'aldığın test ödülleri; günde kaç yol tarifi istediğin.\n'
            '• Topluluk içerikleri: Anlık notlar (en yakın yer ya da semt adıyla), '
            'birlikte yürüyüş buluşmaları (yer, saat ve not) ile öneri kutusu '
            'başlık ve açıklamaların.\n'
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
            '• Basamaksız yol tercihi: Açık rızanla açtığında, rotanın '
            'tekerlekli sandalye profiliyle hesaplanması gerektiği bilgisi.\n'
            '• Konum: Bulunduğun yerin koordinatları MOLA\'nın sunucusuna '
            'sürekli gönderilmez; yakındaki yerler telefonda hesaplanır. '
            'Dört istisna var: eksik yer bildirirken seçtiğin nokta, yerel '
            'anlatım yeri gönderdiğinde yerin konumu, anlık notta bağlanan '
            'yakın yerin noktası ve yürüyüş tarifi istediğinde rotanın iki ucu.',
        '• Identity: Your name, email and phone number are not asked for. '
            'MOLA opens an anonymous guest account with a random number.\n'
            '• App use: The type and amount of each point you earn, the place '
            'you visited, the distance you walked and the day; the place and '
            'day when you stop somewhere; your ratings of places; your votes '
            'on suggested places and the suggestion box; thanks you send; '
            'trial rewards you claim; how many walking routes you ask for in a day.\n'
            '• Community content: Live notes (linked to the nearest place or '
            'neighbourhood), group walk meetups (place, time and note), and '
            'suggestion-box titles and descriptions.\n'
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
            '• Step-free route preference: When turned on with your explicit '
            'consent, the fact that the route should be computed with the '
            'wheelchair profile.\n'
            '• Location: The coordinates of where you are are not continuously '
            'sent to the MOLA server; nearby places are worked out on the phone. '
            'There are four exceptions: the point you pick for a missing-place '
            'report, the place\'s location when you submit a local-account place, '
            'the nearest place linked to a live note, and the two ends of the '
            'route when you ask for walking directions.',
        '• الهوية: لا نطلب اسمك ولا بريدك الإلكتروني ولا رقم هاتفك. يفتح لك MOLA حساب ضيف مجهول الاسم برقم عشوائي.\n• استخدام التطبيق: نوع كل نقطة تكسبها ومقدارها، والمكان الذي زرته، والمسافة التي مشيتها واليوم؛ واسم المكان واليوم عندما تتوقف في مكان ما؛ وتقييماتك للأماكن؛ وأصواتك على الأماكن المقترحة وصندوق الاقتراحات؛ ورسائل الشكر التي ترسلها؛ والمكافآت التجريبية التي تستلمها؛ وعدد طلبات الطريق التي ترسلها في اليوم.\n• محتوى المجتمع: الملاحظات الفورية (مرتبطة بأقرب مكان أو حي)، ومسيرات المشي الجماعية (المكان والوقت والملاحظة)، وعناوين وأوصاف صندوق الاقتراحات.\n• البلاغات: عندما تبلّغ عن مكان ناقص أو معلومة خاطئة: النوع، والمكان، والنقطة التي اخترتها على الخريطة، والملاحظة التي تكتبها، وما يصل إلى 3 صور. تُحذف معلومات الموقع والجهاز من الصور على الهاتف قبل الإرسال.\n• المشاركات: اسم المسار الذي تشاركه ومحطاته؛ وأصواتك وشكاواك على المسارات والروايات المحلية.\n• مكان الرواية المحلية: عندما تصف مكانًا، الاسم والنص الذي تكتبه وموقعك في تلك اللحظة (بوصفه موقع المكان).\n• التسجيل الصوتي: عندما تصف مكانًا بصوتك، التسجيل ومدته. لا يبدأ التسجيل إلا عندما تضغط الزر.\n• أغنية المدينة: ملف الأغنية الذي ترسله، واسم العمل، والاسم الذي تريد أن يظهر (يمكن أن يكون اسمًا مستعارًا).\n• تفضيل الطريق بلا درجات: عند تفعيله بموافقتك الصريحة، يُرسل طلب حساب المسار بنمط الكرسي المتحرك.\n• الموقع: لا تُرسل إحداثيات مكان وجودك باستمرار إلى خادم MOLA؛ تُحسب الأماكن القريبة على الهاتف. وهناك أربعة استثناءات: النقطة التي تختارها في بلاغ المكان الناقص، وموقع المكان عند إرسال رواية محلية، ونقطة أقرب مكان مرتبط بملاحظة فورية، وطرفا الطريق عند طلب وصف طريق المشي.',
      ),
    ),
    (
      _uc(
        '3. Telefonunda kalan veriler',
        '3. Data that stays on your phone',
        '3. البيانات التي تبقى على هاتفك',
      ),
      _uc(
        'Sevdiklerin, gideceklerin, Hassasiyetlerim\'de seçtiğin alerjen ve '
            'beslenme tercihleri, girdiğin kilo, yürüyerek açtığın keşif izi '
            'kareleri, "Bu mola nasıl geldi?" sorusuna verdiğin cevaplar ve '
            'deneme notların yalnız telefonunda saklanır; MOLA bunlara erişmez. '
            'Uygulamayı silersen bunlar da silinir.',
        'Your favourites, places to go, the allergens and diet preferences you pick '
            'in Sensitivities, the weight you enter, the discovery trail squares '
            'you unlock on foot, your answers to "How was this break?" and your '
            'trial notes are kept only on your phone; MOLA cannot access them. '
            'If you delete the app, they are deleted too.',
        'الأماكن التي تحبها، والأماكن التي ستذهب إليها، ومسببات الحساسية وتفضيلات الطعام التي تختارها في «حساسياتي»، والوزن الذي تُدخله، ومربعات أثر الاستكشاف التي تفتحها سيرًا على الأقدام، وإجاباتك عن سؤال «كيف كانت هذه الاستراحة؟»، وملاحظات التجربة، تُحفظ على هاتفك فقط؛ ولا يصل إليها MOLA. إذا حذفت التطبيق حُذفت هي أيضًا.',
      ),
    ),
    (
      _uc('4. Amaçlar', '4. Purposes', '4. الأغراض'),
      _uc(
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
        '• ألّا تضيع نقاطك واكتشافاتك،\n• عرض عدد «كانوا هنا اليوم» وملخصات التقييمات (لا تُعرض إذا قلّ العدد عن 3 أشخاص)،\n• مراجعة فريق MOLA للمعلومات الناقصة أو الخاطئة وتصحيح الخريطة،\n• منع إساءة الاستخدام (مثلًا: يمكن للحساب الواحد إرسال 30 بلاغًا في اليوم على الأكثر).',
      ),
    ),
    (
      _uc('5. Hukuki sebepler', '5. Legal grounds', '5. الأسس القانونية'),
      _uc(
        'Veriler KVKK\'nın 5. maddesinin 2. fıkrası uyarınca; uygulamanın '
            'sunduğu hizmetin yerine getirilmesi için gerekli olması (c bendi) '
            've temel hak ve özgürlüklerine zarar vermemek kaydıyla MOLA\'nın '
            'meşru menfaati (f bendi) sebebiyle işlenir. "Basamaksız yol" '
            'seçeneğini açtığında ise sağlıkla ilişkili olabilen bu tercih '
            'KVKK\'nın 6. maddesi uyarınca yalnız açık rızanla işlenir. '
            'Bildirimlerin, değerlendirmelerin ve fotoğrafların gönderilmesi '
            'tamamen isteğe bağlıdır.',
        'Data is processed under Article 5(2) of the KVKK because it is '
            'necessary to provide the app\'s service (point c) and for MOLA\'s '
            'legitimate interest, provided it does not harm your fundamental '
            'rights and freedoms (point f). If you turn on "Step-free route", '
            'this preference — which may relate to health — is processed solely '
            'on your explicit consent under Article 6 of the KVKK. Sending '
            'reports, ratings and photos is entirely optional.',
        'تُعالَج البيانات وفقًا للفقرة الثانية من المادة 5 من قانون KVKK؛ لأنها ضرورية لتقديم خدمة التطبيق (البند ج)، وللمصلحة المشروعة لـ MOLA بشرط ألّا تضرّ بحقوقك وحرياتك الأساسية (البند و). وعند تفعيل خيار «طريق بلا درجات»، تُعالَج هذه التفضيلات التي قد تتعلّق بالصحة بموافقتك الصريحة فقط وفق المادة 6 من قانون KVKK. إرسال البلاغات والتقييمات والصور اختياري تمامًا.',
      ),
    ),
    (
      _uc(
        '6. Fotoğraflar ve ses kayıtları',
        '6. Photos and recordings',
        '6. الصور والتسجيلات الصوتية',
      ),
      _uc(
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
        'تُحفظ الصور التي تضيفها إلى البلاغ في مستودع مغلق لا يراه إلا فريق MOLA. إذا أكّدت أن الصورة لك وأن MOLA يمكنه استخدامها في صفحة المكان، فقد تُعرض الصورة التي تجتاز مراجعة الفريق في صفحة ذلك المكان. لا تُنشر الصور التي يمكن فيها تمييز وجه أو لوحة سيارة. لا ترسل صورًا تعود لغيرك أو تُظهر أشخاصًا آخرين.\n\nتُحفظ التسجيلات الصوتية أيضًا في مستودع مغلق. لا يمكن إرسال تسجيل ما لم تؤكد أنه بصوتك وأن MOLA يمكنه نشره. يُنشر التسجيل الذي يجتاز مراجعة الفريق في صفحة المكان ليسمعه الجميع. تذكّر أن الناس قد يعرفونك من صوتك؛ لا تذكر في التسجيل اسمك ولا عنوانك ولا معلومات غيرك. يمكنك إزالة تسجيلاتك بزر «احذف بياناتي».\n\nلا يمكن إرسال تسجيل لأغنية المدينة ما لم تُقرّ بأن العمل لك أو مجهول المؤلف، وبأنك تمنح MOLA إذن نشره. بعد موافقة الفريق يُفتح للتصويت في صفحة المدينة بالاسم الذي اخترته. إذا وصل بلاغ حقوق نشر يُخفى التسجيل ويُراجَع من جديد.',
      ),
    ),
    (
      _uc(
        '7. Kimlere aktarılır',
        '7. Who receives data',
        '7. من يتلقّى البيانات',
      ),
      _uc(
        'MOLA, hizmeti sunmak için aşağıdaki hizmet sağlayıcılarla çalışır; '
            'bunlar verileri yalnız bu iş için işler:\n'
            '• Supabase (sunucu ve fotoğraf deposu; Avrupa\'daki sunucu): '
            'misafir hesap, puanlar, ziyaretler, değerlendirmeler, bildirimler '
            've fotoğraflar, paylaşılan rotalar, anlık notlar, birlikte '
            'yürüyüşler, öneri kutusu, yerel anlatımlar ve ses kayıtları ve '
            'şarkılar; yürüyüş tarifi istediğinde rotanın iki ucu.\n'
            '• Mapbox (ABD): harita görüntüleri için ekranda baktığın bölge, '
            'harita yazılımının teknik kullanım ölçümleri ve arama yaptığında '
            'yazdığın kelimeler.\n'
            '• OpenRouteService (Heidelberg, Almanya): yürüyüş tarifi '
            'istediğinde MOLA\'nın sunucusu yalnız rotanın iki ucunu, hesabın '
            'olmadan gönderir. "Basamaksız yol" açıkken tekerlekli sandalye '
            'profili bilgisi de bu isteğe eklenir.\n'
            '• Open-Meteo: hava durumu için yaklaşık bir kilometreye '
            'yuvarlanmış konum; yokuş bilgisi için rota üzerindeki noktalar.\n'
            '• GitHub (ABD): tiyatro programı dosyası indirilirken teknik '
            'bağlantı bilgisi.\n'
            '• Wikimedia Commons ve Vikiveri (ABD): yer fotoğrafları ve '
            'bilgileri indirilirken teknik bağlantı bilgisi.\n'
            'Bu sağlayıcıların bir kısmı yurt dışındadır; veriler bu nedenle '
            'KVKK\'nın 9. maddesi kapsamındaki uygun güvencelere (standart '
            'sözleşme hükümleri) ya da ilgili istisnalara dayanılarak yurt '
            'dışına aktarılabilir. Kanunen yetkili kamu kurumlarının talebi '
            'halinde de aktarım yapılabilir. Veriler pazarlama ya da reklam '
            'için kimseyle paylaşılmaz, satılmaz.',
        'To provide the service, MOLA works with the following service '
            'providers, which process data only for this purpose:\n'
            '• Supabase (server and photo store; server in Europe): the guest '
            'account, points, visits, ratings, reports, photos, shared routes, '
            'live notes, group walks, suggestion box, local accounts, '
            'recordings and songs; the two ends of the route when you ask for '
            'walking directions.\n'
            '• Mapbox (USA): the area you look at for map images, technical '
            'telemetry from the map software, and the words you type when you '
            'search.\n'
            '• OpenRouteService (Heidelberg, Germany): when you ask for walking '
            'directions, the MOLA server sends only the two ends of the route, '
            'without your account. When "Step-free route" is enabled, the '
            'wheelchair profile flag is also included.\n'
            '• Open-Meteo: your location rounded to about a kilometre for the '
            'weather; points along the route for slope information.\n'
            '• GitHub (USA): technical connection details when the theatre '
            'programme file is downloaded.\n'
            '• Wikimedia Commons and Wikidata (USA): technical connection '
            'details when place photos and details are downloaded.\n'
            'Some of these providers are abroad, so data may be transferred '
            'abroad under appropriate safeguards (standard contractual clauses) '
            'or applicable exemptions under Article 9 of the KVKK. Data may '
            'also be shared with public authorities when the law requires it. '
            'Data is never shared or sold for marketing or advertising.',
        'يعمل MOLA لتقديم الخدمة مع مقدّمي الخدمات التاليين، ولا يعالجون البيانات إلا لهذا الغرض:\n• Supabase (الخادم ومستودع الصور؛ خادم في أوروبا): حساب الضيف، والنقاط، والزيارات، والتقييمات، والبلاغات والصور، والمسارات المشاركة، والملاحظات الفورية، ومسيرات المشي الجماعية، وصندوق الاقتراحات، والروايات المحلية والتسجيلات الصوتية، والأغاني؛ وطرفا الطريق عندما تطلب وصف طريق المشي.\n• Mapbox (الولايات المتحدة): المنطقة التي تنظر إليها على الشاشة لصور الخريطة، وقياسات الاستخدام التقنية لبرنامج الخريطة، والكلمات التي تكتبها عند البحث.\n• OpenRouteService (هايدلبرغ، ألمانيا): يرسل خادم MOLA إليه طرفي الطريق فقط عندما تطلب وصف طريق المشي، دون حسابك. وعند تفعيل «طريق بلا درجات» يُضاف نمط الكرسي المتحرك إلى الطلب.\n• Open-Meteo: موقع مقرَّب إلى نحو كيلومتر واحد لحالة الطقس؛ ونقاط على المسار لمعلومات المنحدرات.\n• GitHub (الولايات المتحدة): معلومات الاتصال التقنية عند تنزيل ملف برنامج المسرح.\n• Wikimedia Commons وويكي بيانات (الولايات المتحدة): معلومات الاتصال التقنية عند تنزيل صور الأماكن ومعلوماتها.\nبعض هؤلاء المقدّمين خارج تركيا؛ لذا قد تُنقل البيانات إلى الخارج استنادًا إلى الضمانات المناسبة (بنود العقد القياسية) أو الاستثناءات المقررة وفق المادة 9 من قانون KVKK. وقد تُنقل أيضًا عند طلب الجهات العامة المخوّلة قانونًا. لا تُشارَك البيانات مع أحد ولا تُباع للتسويق أو الإعلان.',
      ),
    ),
    (
      _uc('8. Ne kadar saklanır', '8. How long it is kept', '8. مدة الحفظ'),
      _uc(
        'Bir yerde durduğunda tutulan kayıtlar ve günlük yol tarifi sayısı 7 '
            'gün sonra silinir. Anlık notlar en fazla 3 gün (ve yer başına son '
            '50 notla sınırlı olarak) saklanır. Diğer veriler, misafir hesabın '
            'kullanıldığı sürece ve ilgili mevzuatın öngördüğü süreler boyunca '
            'saklanır; süre bitince silinir ya da anonim hale getirilir.',
        'The records kept when you stop at a place, and the daily count of '
            'walking routes, are deleted after 7 days. Live notes are kept for '
            'at most 3 days (and capped at the latest 50 per place). Other data '
            'is kept as long as your guest account is used and for the periods '
            'required by law; after that it is deleted or made anonymous.',
        'تُحذف السجلات التي تُحفظ عندما تتوقف في مكان ما بعد 7 أيام، وكذلك عدد طلبات الطريق اليومية. وتُحفظ الملاحظات الفورية لمدة لا تتجاوز 3 أيام (بحد أقصى آخر 50 ملاحظة لكل مكان). تُحفظ البيانات الأخرى ما دام حساب الضيف مستخدمًا وللمدد التي تنص عليها التشريعات؛ وعند انتهاء المدة تُحذف أو تُجعل مجهولة الهوية.',
      ),
    ),
    (
      _uc('9. Toplama yöntemi', '9. How data is collected', '9. طريقة الجمع'),
      _uc(
        'Veriler, uygulamayı kullanırken elektronik ortamda, uygulama '
            'üzerinden toplanır.',
        'Data is collected electronically through the app while you use it.',
        'تُجمع البيانات إلكترونيًا عبر التطبيق أثناء استخدامك له.',
      ),
    ),
    (
      _uc('10. Hakların', '10. Your rights', '10. حقوقك'),
      _uc(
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
        'وفقًا للمادة 11 من قانون KVKK، يحق لك: معرفة ما إذا كانت بياناتك تُعالَج، وطلب المعلومات إن كانت تُعالَج، ومعرفة غرض المعالجة وما إذا كانت تُستخدم وفق هذا الغرض، ومعرفة الأطراف الثالثة التي نُقلت إليها، وطلب تصحيحها إن كانت ناقصة أو خاطئة، وطلب حذفها أو إتلافها، وطلب إبلاغ الأطراف الثالثة التي نُقلت إليها بهذه الإجراءات، والاعتراض على نتيجة ضدك تنشأ عن التحليل بالأنظمة الآلية وحدها، والمطالبة بالتعويض إذا تضرّرت من معالجة مخالفة للقانون.\nيمكنك حذف سجلك على الخادم بنفسك في أي وقت بزر «احذف بياناتي» في شاشة الخصوصية. ويمكنك كتابة طلباتك الأخرى إلى ${_bos(VeriSorumlusu.eposta)}. يُجاب عن الطلب مجانًا خلال 30 يومًا على الأكثر. ولأن حسابك مجهول الاسم، فإن ذكر رقم حسابك الظاهر في شاشة الخصوصية في طلبك يساعدنا على إيجاد سجلك.',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final yazi = Theme.of(context).textTheme;
    return DesenliSayfa(
      appBar: AppBar(title: Text(ceviri.kvkkAydinlatmaMetni)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          32 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        children: [
          if (arapcaMi)
            Padding(
              key: const ValueKey('kvkk-ceviri-notu'),
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                'هذه ترجمة للتيسير؛ والنص التركي هو المرجع القانوني.',
                style: yazi.bodySmall?.copyWith(color: MolaRenk.metinIkincil),
              ),
            ),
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
