// Arapça ekran metinleri. Anahtar Türkçe metindir; dil() önce burada arar,
// bulamazsa şablonlara, sonra İngilizceye düşer. Arapça bilen biri
// kontrol etmeden yayına çıkmamalı (21 Aralık 2026).

/// Sabit metinler: Türkçe → Arapça.
const Map<String, String> arapcaMetinler = {
  'Dik ve derin bir düden: yalnız eğitimli ve donanımlı mağaracılar, ekiple girebilir. Ağustos 2001\'de ani bir sel, bin metreden derinde bir mağaracının canını aldı. Ağzına yaklaşma, içine girme.': 'هوة عميقة شديدة الانحدار: لا يدخلها إلا مستكشفو كهوف مدربون ومجهزون ضمن فريق. في أغسطس 2001 أودى سيل مفاجئ بحياة مستكشف على عمق يزيد على ألف متر. ابتعد عن الفتحة ولا تدخل.',
  'Dik ve derin bir düden: yalnız eğitimli ve donanımlı mağaracılar, ekiple girebilir. Hemen yakınındaki Peynirlikönü\'nde 2001\'de ani bir sel bir mağaracının canını aldı. Ağzına yaklaşma, içine girme.': 'هوة عميقة شديدة الانحدار: لا يدخلها إلا مستكشفو كهوف مدربون ومجهزون ضمن فريق. في عام 2001 أودى سيل مفاجئ بحياة مستكشف في هوة بينيرلي أونو المجاورة. ابتعد عن الفتحة ولا تدخل.',
  'Tiyatro bölümü restorasyon nedeniyle ziyarete kapalı.':
      'قسم المسرح مغلق أمام الزوار بسبب الترميم.',
  'Kabartmalara dik ve tehlikeli bir kaya inişiyle ulaşılıyor. Tek başına gitme.':
      'الوصول إلى النقوش يكون عبر نزول صخري شديد الانحدار وخطِر. لا تذهب وحدك.',
  'Görünüm': 'المظهر',
  'Bugün uğradığın yerlerin kartı': 'بطاقة الأماكن التي زرتها اليوم',
  'Gece tonları': 'ألوان الليل',
  'Gündüz tonları': 'ألوان النهار',
  'Gün batımı': 'الغروب',
  'Selçuklu yıldızı': 'النجمة السلجوقية',
  'Topluluk': 'المجتمع',
  'Listelerim': 'قوائمي',
  'Listelerim: Sevdiklerim ve Gideceklerim': 'قوائمي: المفضلة وما أريد زيارته',
  'Kategori': 'الفئة',
  'Açık': 'مفتوح',
  'Saati bilinmeyen yerler bu filtrede gösterilmiyor.':
      'الأماكن غير المعروفة مواعيدها لا تظهر في هذا المرشّح.',
  'Gündüz': 'نهاري',
  'Gece': 'ليلي',
  'Güneşe göre': 'حسب الشمس',
  'Yere bak': 'انظر إلى المكان',
  'Puanların güvenle kayıtlı.': 'نقاطك محفوظة بأمان.',
  'İnternete bağlanınca puanların kaydedilecek.':
      'ستُحفظ نقاطك عند الاتصال بالإنترنت.',
  'Dil': 'اللغة',
  'Yer önerilerini oyla': 'صوّت على اقتراحات الأماكن',
  'Yakındaki kâşiflerin önerdiği yerler': 'أماكن اقترحها مستكشفون بالقرب منك',
  'Yer önerileri': 'اقتراحات الأماكن',
  'Yakınında oylanacak öneri yok.': 'لا توجد اقتراحات للتصويت بالقرب منك.',
  'Öneriler yüklenemedi; internet bağlantını kontrol et.':
      'تعذّر تحميل الاقتراحات؛ تحقّق من اتصالك بالإنترنت.',
  'Oyun gönderilemedi; internet bağlantını kontrol et.':
      'تعذّر إرسال صوتك؛ تحقّق من اتصالك بالإنترنت.',
  'Bugün buradaydılar': 'كانوا هنا اليوم',
  'Gezgin notu': 'ملاحظة رحّالة',
  'Müzekart\'ım var': 'لدي بطاقة المتاحف (Müzekart)',
  'Geçtiği yerlerde ücretsiz girişi gösteririm':
      'أُظهر الدخول المجاني حيث تُقبل البطاقة',
  'Müzekart ile ücretsiz giriş': 'دخول مجاني ببطاقة المتاحف',
  'Müzekart geçerli': 'تُقبل بطاقة المتاحف',
  'Harem ve Aya İrini hariç': 'باستثناء الحرملك وآيا إيريني',
  'Selamlık hariç': 'باستثناء السلاملك',
  // MOLA mührü, semt sayfaları ve hatıra kartı.
  'Diğer yerler': 'أماكن أخرى',
  'kuzeye': 'الشمال',
  'kuzeydoğuya': 'الشمال الشرقي',
  'doğuya': 'الشرق',
  'güneydoğuya': 'الجنوب الشرقي',
  'güneye': 'الجنوب',
  'güneybatıya': 'الجنوب الغربي',
  'batıya': 'الغرب',
  'kuzeybatıya': 'الشمال الغربي',
  'Günün hatırası': 'ذكرى اليوم',
  'Kartı gör': 'اعرض البطاقة',
  'Paylaş': 'مشاركة',
  'km yürüdün': 'كم مشيتها',
  'yer keşfettin': 'أماكن اكتشفتها',
  'puan': 'نقطة',
  'Bugün bedenini yürüttün; yarın bir mühür seni bekliyor.':
      'حرّكت جسدك اليوم؛ ختمٌ ينتظرك غدًا.',
  'süt': 'حليب',
  'yumurta': 'بيض',
  'kuruyemiş': 'مكسرات',
  'yer fıstığı': 'فول سوداني',
  'susam': 'سمسم',
  'soya': 'صويا',
  'balık': 'سمك',
  'kabuklu deniz ürünü': 'قشريات',
  'yumuşakça': 'رخويات',
  'kereviz': 'كرفس',
  'hardal': 'خردل',
  'sülfit': 'كبريتيت',
  'acı bakla': 'ترمس',
  'Şu an açık': 'مفتوح الآن',
  'Şu an kapalı': 'مغلق الآن',
  'O zaman': 'في الماضي',
  'Kaç dakikam var?': 'كم دقيقة لديّ؟',
  'Süreye sığan yerleri sırayla Rotam\'a koyarım':
      'أضع الأماكن التي تتسع لها المدة في مساري بالترتيب',
  'Yürüme, gezme ve buraya dönüş bu süreye sığar.':
      'المشي والزيارة والعودة إلى هنا تتسع لهذه المدة.',
  'Konumun bilinmiyor; konum gelince süreye göre yer seçebilirim.':
      'موقعك غير معروف؛ يمكنني اختيار الأماكن حسب المدة عندما يصل الموقع.',
  'Bu süreye sığan yakın bir yer bulamadım; kısa bir yürüyüş de iyi gelir.':
      'لم أجد مكانًا قريبًا يتسع لهذه المدة؛ والمشي القصير مفيد أيضًا.',
  'Okuma hızı': 'سرعة القراءة',
  'Yavaş': 'بطيئة',
  'Normal': 'عادية',
  'Hızlı': 'سريعة',
  'saati bilinmiyor, gidersen bize yaz': 'المواعيد غير معروفة، أخبرنا إن ذهبت',
  'Konumun bilinmiyor; yol, konumun gelince çizilir.':
      'موقعك غير معروف؛ سيظهر المسار عند وصوله.',
  'Hikâyesini dinlemek için dokun.': 'المس للاستماع إلى قصته.',
  'Yakındaki hikâyeler': 'قصص قريبة',
  'Bir kültür noktasının 50 metre yakınına gelince':
      'عندما تقترب 50 مترًا من معلم ثقافي',
  'Varış': 'الوصول',
  'Başka bir harita uygulamasıyla gidilen hedefe varınca, bir kez':
      'مرة واحدة، عند وصولك إلى وجهة ذهبت إليها بتطبيق خرائط آخر',
  'Karşılama': 'الترحيب',
  'Gitmek istediğin yerlerin şehrine gelince ya da sevdiğin bir yerin semtine aylar sonra dönünce': 'عند وصولك إلى مدينة الأماكن على قائمة الأماكن التي تريد زيارتها، أو عودتك إلى حي مكان مفضل بعد أشهر',
  'Yürüyüş önerisi': 'اقتراح مشي',
  'Uzun süre aynı yerde kalınca, yakındaki yerlerle bir kez':
      'مرة واحدة مع أماكن قريبة، عندما تبقى طويلًا في المكان نفسه',
  '1 saat sus': 'إيقاف لمدة ساعة',
  'Bugün sus': 'إيقاف لليوم',
  'Gün sonu özeti': 'ملخص نهاية اليوم',
  'Akşam, o gün yürüdüysen ya da bir yer gezdiysen bir kez':
      'مرة واحدة مساءً، إذا مشيت أو زرت مكانًا في ذلك اليوم',
  'Hava': 'الطقس',
  'Çıkmadan önce hava notu ve gezerken hava zorlaşınca öneri':
      'ملاحظة عن الطقس قبل خروجك، واقتراح عندما يصعب الطقس أثناء التجول',
  'Ses kaydı': 'تسجيل صوتي',
  'Cihazın sesiyle okunuyor; ses kaydı yakında':
      'يُقرأ بصوت جهازك؛ التسجيل الصوتي قريبًا',
  ' ve ': ' و',
  'Yarın çıkmadan önce': 'قبل خروجك غدًا',
  'Bugün çıkmadan önce': 'قبل خروجك اليوم',
  'Bir süre gölgede dinlenmek ve su içmek sana iyi gelecektir.':
      'الراحة في الظل قليلًا وشرب الماء سيفيدانك.',
  'Sıcak bir yerde kısa bir mola vermek sana iyi gelecektir.':
      'استراحة قصيرة في مكان دافئ ستفيدك.',
  'içerisi serin': 'الداخل بارد',
  'içerisi sıcak': 'الداخل دافئ',
  'oturup soğuk bir şey içebilirsin': 'يمكنك الجلوس وتناول مشروب بارد',
  'oturup sıcak bir şey içebilirsin': 'يمكنك الجلوس وتناول مشروب ساخن',
  'buzlanma olabilir': 'قد يتكون جليد',
  'Keşif için iyi': 'مناسب للاستكشاف',
  'Keşif sınırlı: içerideki yerler daha rahat':
      'الاستكشاف محدود: الأماكن الداخلية أكثر راحة',
  'Dışarı çıkmamak sana iyi gelecektir': 'البقاء في الداخل سيفيدك',
  'MOLA yürüyüşte': 'MOLA يمشي معك',
  'Yakındaki hikâyeleri haber vermek için konumun izleniyor.':
      'يُتابَع موقعك لإخبارك بالقصص القريبة.',
  'Yürüyüş': 'مشي',
  '© Mapbox © OpenStreetMap katkıcıları': '© Mapbox © مساهمو OpenStreetMap',
  'Harita anahtarı yok · © OpenStreetMap katkıcıları':
      'لا يوجد مفتاح خريطة · © مساهمو OpenStreetMap',
  'Kısa bir yürüyüş iyi gelir.': 'المشي القصير مفيد.',
  'Şu an ziyarete kapalı': 'مغلق أمام الزوار الآن',
  'Nedeni bilinmiyor.': 'السبب غير معروف.',
  'Menüye dön': 'العودة إلى القائمة',
  'Hassasiyetlerim': 'حساسياتي',
  'Seçtiklerini yer önerirken ve yemekleri gösterirken dikkate alırım. Bu bilgi yalnız bu telefonda kalır.': 'آخذ اختياراتك بعين الاعتبار عند اقتراح الأماكن وعرض الأطباق. تبقى هذه المعلومات على هذا الهاتف فقط.',
  'Yemekler ve alerjenler': 'الأطباق ومسببات الحساسية',
  'Menü sık değişiyor; o günün yemekleri için mekâna sor.':
      'القائمة تتغير كثيرًا؛ اسأل المكان عن أطباق اليوم.',
  'Hassasiyetlerini menüden seçersen sana göre uyarırım.':
      'إذا اخترت حساسياتك من القائمة فسأنبهك بحسبها.',
  'Genelde: ': 'عادةً: ',
  'Bazen: ': 'أحيانًا: ',
  'Genel tarifinde bilinen bir alerjen yok':
      'لا يوجد مسبب حساسية معروف في وصفته المعتادة',
  'Seçtiklerine genelde uyar': 'يناسب اختياراتك عادةً',
  'Puanlarım': 'نقاطي',
  'Her 10 metre yürüyüş 1 puan': 'نقطة واحدة لكل 10 أمتار مشي',
  'Ödüller yakında: puanların MOLA dostu yerlerde hediye ve indirime dönüşecek.': 'المكافآت قريبًا: ستتحول نقاطك إلى هدايا وخصومات في نقاط الاستراحة الشريكة.',
  'Son kazandıkların': 'آخر ما كسبته',
  'Kilon': 'وزنك',
  'Temizle': 'مسح',
  'Kaydet': 'حفظ',
  'Bugün henüz yürümedin.': 'لم تمشِ بعد اليوم.',
  'Kilonu girersen tahmin sana göre olur': 'أدخل وزنك ليكون التقدير أدق',
  'En az 2 km yürüdüğün ya da bir yer gezdiğin günler sayılır. Hafta pazartesi baştan başlar.': 'تُحسب الأيام التي تمشي فيها 2 كم على الأقل أو تزور فيها مكانًا. يبدأ الأسبوع من جديد يوم الاثنين.',
  'Ekrana değil, şehre bak': 'انظر إلى المدينة لا إلى الشاشة',
  'MOLA bulunduğun yerin çevresindeki tarihî ve kültürel yerleri, hikâyesi olan esnafı gösterir. Bir yere yaklaşınca sana haber verir, gerisini gerçek dünyada keşfedersin.': 'يعرض MOLA الأماكن التاريخية والثقافية من حولك، والحرفيين والمطاعم التي لها قصة. ينبهك عندما تقترب من مكان، والباقي تكتشفه في العالم الحقيقي.',
  'Konumun neden lazım': 'لماذا نحتاج موقعك',
  'Çevrendeki yerleri bulmak, yaklaştığında haber vermek ve yürüyüşünü puana çevirmek için konumunu kullanırız. Konumun telefonundan çıkmaz.': 'نستخدم موقعك للعثور على الأماكن من حولك، وتنبيهك عند اقترابك، وتحويل مشيك إلى نقاط. لا يغادر موقعك هاتفك.',
  'Bildirimler neden lazım': 'لماذا نحتاج الإشعارات',
  'Telefon cebindeyken "Bayazhan\'a 50 m kaldı" ya da "Uzun süredir oturuyorsun, 10 dk ötede bir han var" demek için. Gün içinde az ve yerinde gelir.': 'لنقول لك وهاتفك في جيبك: "بقي 50 م إلى بيازخان" أو "أنت جالس منذ مدة، يوجد خان على بعد 10 دقائق". تأتي قليلًا وفي وقتها.',
  'Geç': 'تخطي',
  'Keşfetmeye başla': 'ابدأ الاستكشاف',
  'İleri': 'التالي',
  'Kapat': 'إغلاق',
  'Beni oraya götür': 'خذني إلى هناك',
  'Rotamda': 'في مساري',
  'Rotama ekle': 'أضف إلى مساري',
  'Dinle': 'استمع',
  'Detayları gör': 'عرض التفاصيل',
  'Sevdiklerimde': 'في المفضلة',
  'Sevdiklerime ekle': 'أضف إلى المفضلة',
  'Gideceklerimde': 'في قائمة أماكني القادمة',
  '"Sevdiklerime ekle" dersen aylar sonra yakınından geçince hatırlatırım. "Gitmek istiyorum" dersen o şehre gelince haber veririm.': 'إذا أضفته إلى المفضلة فسأذكّرك عندما تمر بقربه بعد أشهر. وإذا اخترت "أريد الذهاب" فسأخبرك عند وصولك إلى تلك المدينة.',
  'Gitmek istiyorum': 'أريد الذهاب',
  'Uğradın': 'زرته',
  'Uğradım': 'كنت هنا',
  'Gitmek istemiyorum': 'لا أريد الذهاب',
  'Kapısı gösteri saatlerine göre açılır; programına bak.':
      'يُفتح بحسب مواعيد العروض؛ راجع برنامجه.',
  'Saat bilgisi henüz yok. Gidersen kapıdaki saatleri bize bildir.': 'لا تتوفر ساعات العمل بعد. إذا زرت المكان، أخبرنا بالساعات المكتوبة على الباب.',
  'Açılış saatleri henüz doğrulanmadı.': 'لم يُتحقق بعد من ساعات العمل.',
  'Ücret ve erişim bilgisi henüz doğrulanmadı.':
      'لم يُتحقق بعد من الرسوم ومعلومات الوصول.',
  'Ücret bilgisi henüz doğrulanmadı.': 'لم يُتحقق بعد من الرسوم.',
  'Erişim bilgisi henüz doğrulanmadı.': 'لم يُتحقق بعد من معلومات الوصول.',
  'Bu şehirde gitmek istediğin yerler var': 'في هذه المدينة أماكن تريد زيارتها',
  'Göster': 'عرض',
  'Yakında eski bir dostun var': 'مكان مفضل قديم قريب منك',
  'Aç': 'تشغيل',
  'Götür': 'خذني',
  'Günün özeti': 'يومك',
  'Biraz dinlenmeye ne dersin?': 'ما رأيك في استراحة قصيرة؟',
  'Yakındaki açık lokanta, kafe ve parklar.':
      'مطاعم ومقاهٍ وحدائق مفتوحة قريبة.',
  'Ayrıntılar': 'التفاصيل',
  'Biraz dinlen': 'استرح قليلًا',
  'Yürüme mesafesinde içeride dinlenebileceğin yerler':
      'أماكن على مسافة مشي يمكنك الاستراحة فيها في الداخل',
  'Şu an': 'الآن',
  'Hava tahminine şu an ulaşılamıyor.': 'تعذر الوصول إلى توقعات الطقس الآن.',
  'Kısa bir yürüyüşe ne dersin?': 'ما رأيك في مشي قصير؟',
  'Tamam, 1 saat yürüyüş önerisi göndermeyeceğim.':
      'حسنًا، لن أرسل اقتراحات مشي لمدة ساعة.',
  'Tamam, bugün yürüyüş önerisi göndermeyeceğim.':
      'حسنًا، لن أرسل اقتراحات مشي اليوم.',
  'Gideceklerin listesindeki yerler bu şehirde.':
      'أماكن من قائمتك موجودة في هذه المدينة.',
  'Listeden çıkar': 'إزالة من القائمة',
  'Sevdiklerim': 'مفضلاتي',
  'Henüz sevdiğin bir yer yok. Bir yerin sayfasında "Sevdiklerime ekle"ye dokunabilirsin.':
      'لا توجد مفضلات بعد. يمكنك لمس "أضف إلى المفضلة" في صفحة أي مكان.',
  'Gideceklerim': 'أماكن أريد زيارتها',
  'Henüz yer yok. Bir yerin sayfasında "Gitmek istiyorum"a dokunursan o şehre gelince MOLA haber verir.': 'لا أماكن بعد. إذا لمست "أريد الذهاب" في صفحة مكان، سيخبرك MOLA عند وصولك إلى تلك المدينة.',
  'Harita uygulaması açılamadı.': 'تعذر فتح تطبيق الخرائط.',
  'Ne görmek istersin?': 'ماذا تريد أن ترى؟',
  'Çitin genişliği': 'حجم السياج',
  'Bu mesafedeki yerler haritada görünür.':
      'تظهر على الخريطة الأماكن ضمن هذه المسافة.',
  'Çevreme dön': 'العودة إلى ما حولي',
  'Uzaktan göz at': 'تصفح عن بعد',
  'MOLA her zaman bulunduğun yerin çevresini gösterir. Başka bir şehrin yerlerine buradan bakabilirsin.':
      'يعرض MOLA دائمًا ما حول موقعك. يمكنك من هنا تصفح أماكن مدينة أخرى.',
  'Haritada bir nokta seç': 'اختر نقطة على الخريطة',
  'Seçtiğin yer konumun sayılır; çit oraya kurulur.':
      'يُعد المكان الذي تختاره موقعك؛ ويُقام السياج هناك.',
  'Şehir sayfası': 'صفحة المدينة',
  'Rotam': 'مساري',
  'Bir yerin kartındaki "Rotama ekle" ile durak ekle.':
      'أضف محطات عبر "أضف إلى مساري" في بطاقة المكان.',
  'Rotadan çıkar': 'إزالة من المسار',
  'En kısa sıraya diz': 'رتب حسب أقصر طريق',
  'Rotama başla': 'ابدأ مساري',
  'Gitmek istemediklerim': 'أماكن لا أريد الذهاب إليها',
  'Bu yerler haritada görünmez ve yanlarından geçerken ses çalmaz.':
      'هذه الأماكن لا تظهر على الخريطة ولا يُشغَّل صوت عند مرورك بجانبها.',
  'Haritadan kaldırdığın yer yok.': 'لم تُزل أي مكان من الخريطة.',
  'Geri getir': 'إعادة',
  'Bulunduğun yer': 'موقعك',
  'Aradığın adres': 'العنوان الذي بحثت عنه',
  'Seçtiğin nokta': 'النقطة المختارة',
  'Bir yer ara': 'ابحث عن مكان',
  'Bir yer ya da adres ara': 'ابحث عن مكان أو عنوان',
  'Aramayı kapat': 'إغلاق البحث',
  'Aramayı temizle': 'مسح البحث',
  'MOLA yeri': 'مكان MOLA',
  'Takip durdu · Sürdür': 'التتبع متوقف · استئناف',
  'Çevrem': 'ما حولي',
  'Filtre': 'تصفية',
  'Eksik yeri nişangâhın altına getir.': 'ضع المكان الناقص تحت علامة التصويب.',
  'Haritayı kaydır, nişangâhı istediğin yere getir.':
      'حرّك الخريطة لتضع علامة التصويب حيث تريد.',
  'Vazgeç': 'إلغاء',
  'Burası': 'هنا',
  'Burayı seç': 'اختر هذا المكان',
  'Bu bölgenin yerleri hazırlanıyor.': 'يجري تجهيز أماكن هذه المنطقة.',
  'Çevrende şimdilik bir MOLA yeri yok.': 'لا يوجد مكان MOLA حولك حاليًا.',
  'Göz at': 'تصفح',
  'İzin ver': 'السماح',
  'Tekrar dene': 'أعد المحاولة',
  'Beni izle': 'تتبعني',
  'Konumuma dön': 'العودة إلى موقعي',
  'Menü': 'القائمة',
  'şu an kapalı': 'مغلق الآن',
  'uğradın': 'زرته',
  'Rotam değişsin mi?': 'هل تريد استبدال مساري؟',
  'Değiştir': 'استبدال',
  'MOLA\'nın rotaları': 'مسارات MOLA',
  'Şehir defterim': 'دفتر مدينتي',
  'Yalnız bu telefonda tutulur.': 'يُحفظ على هذا الهاتف فقط.',
  'Yakında: diğer gezginlerin paylaştığı rotalar, yerlerin puanları ve yorumları.':
      'قريبًا: مسارات يشاركها رحالة آخرون، وتقييمات الأماكن ومراجعاتها.',
  'Keşfin': 'استكشافك',
  'Rotama al': 'اجعله مساري',
  'Tarihi kayıtlı değil': 'لا يوجد تاريخ مسجل',
  'Hikâyesini yerinde dinledin': 'استمعت إلى قصته في مكانه',
  'İndirme yarım kaldı. İnternet bağlantını kontrol edip yeniden dene.':
      'توقف التنزيل. تحقق من اتصالك بالإنترنت وأعد المحاولة.',
  'İnternetin zayıf olduğu yerler için haritayı telefona indir. Wi-Fi\'deyken indirmen iyi olur.': 'نزّل الخريطة إلى هاتفك للأماكن ذات الإشارة الضعيفة. يُفضل التنزيل عبر Wi-Fi.',
  'Çevrimdışı harita': 'خريطة دون اتصال',
  'Yol tarifi ve adres arama yine internet ister; yola çıkmadan açtığın rota internetsiz de sürer.': 'الاتجاهات والبحث عن العناوين يحتاجان إلى الإنترنت؛ أما المسار الذي تفتحه قبل انطلاقك فيستمر دون إنترنت.',
  'Telefondan sil': 'حذف من الهاتف',
  'İndir': 'تنزيل',
  'Bu şehirde henüz bir yer gezmedin; gezdiğin yerler burada birikir.':
      'لم تزر أي مكان في هذه المدينة بعد؛ ستتجمع هنا الأماكن التي تزورها.',
  'Hemen yanında:': 'بجانبك تمامًا:',
  'Tarifi bitir': 'إنهاء الاتجاهات',
  'Yol aranıyor…': 'جارٍ البحث عن طريق…',
  'Rotayı kapat': 'إغلاق المسار',
  'Yola çık': 'انطلق',
  'Yol üstünde bir MOLA yeri var:': 'يوجد مكان MOLA على الطريق:',
  'Toplu taşımayla git': 'اذهب بالمواصلات العامة',
  'Arabayla git': 'اذهب بالسيارة',
  'Uzun yol için:': 'للمسافات الطويلة:',
  'Bu durağı atla': 'تخطَّ هذه المحطة',
  'Varınca MOLA sana haber verecek.': 'سينبهك MOLA عند وصولك.',
  'Yol tarifi': 'الاتجاهات',
  'Adresi kapat': 'إغلاق العنوان',
  '10 saniye geri': 'رجوع 10 ثوانٍ',
  'Yeniden dene': 'أعد المحاولة',
  'Durdur': 'إيقاف',
  '10 saniye ileri': 'تقديم 10 ثوانٍ',
  'Ses açılamadı. İnternet bağlantını kontrol edip yeniden dene.':
      'تعذر تشغيل الصوت. تحقق من اتصالك بالإنترنت وأعد المحاولة.',
  'Bu cümleden dinlemek için dokun': 'المس للاستماع من هذه الجملة',
  'MOLA test notları': 'ملاحظات اختبار MOLA',
  'Tarihi yer': 'موقع تاريخي',
  'Müze': 'متحف',
  'Yeme içme': 'طعام وشراب',
  'Acil durum: 112': 'الطوارئ: 112',
  'Arama ekranı 112 yazılı açılır, aramayı sen başlatırsın':
      'تُفتح شاشة الاتصال وعليها 112، وأنت من يبدأ المكالمة',
  'Rotamı gönder': 'أرسل مساري',
  'Göster kartı': 'بطاقة العرض',
  'Genelde sakin (tahmini): namaz vakitlerinin arası. Cuma öğlesi çok kalabalık olur.':
      'هادئ عادةً (تقديري): بين أوقات الصلاة. ظهر الجمعة مزدحم جدًا.',
  'Genelde sakin (tahmini): hafta içi açılıştan sonraki ilk saat. Hafta sonu öğleden sonra kalabalık olur.': 'هادئ عادةً (تقديري): الساعة الأولى بعد الافتتاح في أيام الأسبوع. بعد ظهر عطلة نهاية الأسبوع مزدحم.',
  'Genelde sakin (tahmini): hafta içi sabah. Cumartesi en kalabalık gündür.':
      'هادئ عادةً (تقديري): صباح أيام الأسبوع. السبت أكثر الأيام ازدحامًا.',
  'Genelde sakin (tahmini): hafta içi sabah ve öğle. Hafta sonu kalabalık olur.':
      'هادئ عادةً (تقديري): صباح وظهر أيام الأسبوع. عطلة نهاية الأسبوع مزدحمة.',
  'Genelde sakin (tahmini): hafta içi sabah. Gün batımında kalabalık olur.':
      'هادئ عادةً (تقديري): صباح أيام الأسبوع. وقت الغروب مزدحم.',
  'Genelde sakin (tahmini): yemek saatlerinin dışı; öğle 12–14 ve akşam 19–21 kalabalık olur.': 'هادئ عادةً (تقديري): خارج أوقات الطعام؛ من 12 إلى 2 ظهرًا ومن 7 إلى 9 مساءً مزدحم.',
  'MOLA harita görünümü (deneme)': 'مظهر خريطة MOLA (تجريبي)',
  'OpenStreetMap ile çizilen kendi haritamız':
      'خريطتنا الخاصة المرسومة ببيانات OpenStreetMap',
  'Ziyaretçi değerlendirmeleri son zamanlarda düştü. MOLA bu yeri inceliyor; düzelmezse haritadan çıkacak.': 'انخفضت تقييمات الزوار مؤخرًا. تراجع MOLA هذا المكان؛ وإن لم تتحسن فسيُزال من الخريطة.',
  'Esnafa ya da görevliye göstereceğin hazır cümleler':
      'جمل جاهزة تعرضها على البائع أو الموظف',
  'Bir cümleye dokun, ekranı karşındakine göster.':
      'المس جملة واعرض الشاشة على من أمامك.',
  'Kendi cümleni yaz': 'اكتب جملتك',
  'Yazdıkların': 'جملك',
  'Yemek': 'الطعام',
  'Erişim': 'الوصول',
  'İletişim': 'التواصل',
  'Yol': 'الطريق',
  'Yardım': 'المساعدة',
  'Senin için': 'لك',
  'Ulaşım': 'المواصلات',
  'Şarj': 'الشحن',
  'Tuvalet': 'دورات المياه',
  'Yakındaki yerler': 'أماكن قريبة',
  'Havalimanı': 'المطار',
  'Otogar': 'محطة الحافلات',
  'Minibüs ve dolmuş durağı': 'موقف الحافلات الصغيرة',
  'Umumi tuvalet': 'دورة مياه عامة',
  'Ücretli': 'مدفوع',
  'Ücretsiz': 'مجاني',
  'Ücret bilgisi yok': 'لا توجد معلومات عن الرسوم',
  'Tekerlekli sandalyeye uygun': 'مناسب للكراسي المتحركة',
  'Tekerlekli sandalyeye kısmen uygun': 'مناسب جزئيًا للكراسي المتحركة',
  'Tekerlekli sandalyeye uygun değil': 'غير مناسب للكراسي المتحركة',
  'Bebek bakım yeri var': 'يوجد مكان لتغيير حفاضات الأطفال',
  'Her zaman açık': 'مفتوح دائمًا',
  'Kaynak: OpenStreetMap katkıcıları': 'المصدر: المساهمون في OpenStreetMap',
  'Girişi tekerlekli sandalyeye uygun.': 'المدخل مناسب للكراسي المتحركة.',
  'Girişi kısmen uygun: bir basamak ya da dar bir geçiş olabilir.':
      'المدخل مناسب جزئيًا: قد توجد درجة أو ممر ضيق.',
  'Girişte basamak var; tekerlekli sandalyeyle girilemiyor.':
      'توجد درجات عند المدخل؛ لا يمكن الدخول بكرسي متحرك.',
  ' Tekerlekli sandalyeye uygun tuvaleti var.':
      ' توجد دورة مياه مناسبة للكراسي المتحركة.',
  'Şu an çevrende gösterilecek bir yer yok.': 'لا توجد أماكن لعرضها حولك الآن.',
  'Yokuşlardan kaçın': 'تجنّب المنحدرات الشديدة',
  'Yol tarifinde birkaç yol arasından en az tırmanılanı seçerim; çok uzarsa kısa yolda kalırım.': 'أختار من بين عدة طرق الطريق الأقل صعودًا؛ وإن طال كثيرًا أبقى على الطريق الأقصر.',
  'Yokuşsuz, düz bir yol': 'طريق مستوٍ بلا منحدرات شديدة',
  'Beslenme': 'النظام الغذائي',
  'Her şey': 'كل شيء',
  'Vejetaryen': 'نباتي',
  'Vegan': 'نباتي صرف',
  'Alkol servis edilen yerleri önerme': 'لا تقترح الأماكن التي تقدّم الكحول',
  'Meyhane ve şarap evi gibi yerler önerilere ve haberlere girmez; haritada görünmeye devam eder.': 'لا تدخل أماكن مثل الحانات وبيوت النبيذ في الاقتراحات والتنبيهات، وتبقى ظاهرة على الخريطة.',
  'Alerjenler': 'مسببات الحساسية',
  'Et ve tavuk': 'اللحوم والدواجن',
  'et': 'لحم',
  'Tarihî kahvehane': 'مقهى تاريخي',
  'Kebapçı ve baklavacı': 'مطعم كباب وبقلاوة',
  'Restoran': 'مطعم',
  'Baklavacı': 'محل بقلاوة',
  'Kebapçı': 'مطعم كباب',
  'Esnaf lokantası': 'مطعم شعبي',
  'Et lokantası': 'مطعم لحوم مشوية',
  'Lahmacuncu': 'مطعم لحم بعجين',
  'Lokanta': 'مطعم',
  'Ciğerci': 'مطعم كبدة مشوية',
  'Mutfak merkezi': 'مركز طهي',
  'Katmerci': 'محل قطمر',
  'Şarap evi': 'بيت نبيذ',
  'Balık lokantası': 'مطعم أسماك',
  'Fırın': 'مخبز',
  'Pideci': 'محل بيدا',
  'Pastane': 'محل حلويات',
  'Meyhane': 'حانة تقليدية',
  'Dürümcü': 'محل لفائف',
  'Yöresel ürün dükkânı': 'محل منتجات محلية',
  'Çorbacı': 'محل حساء',
  'Yoğurtçu': 'محل لبن',
  'Karsambaççı': 'محل حلوى الثلج',
  'Dönerci': 'محل دونر',
  'Kıyı kahvesi': 'مقهى على الشاطئ',
  'Nohut dürümü': 'لفافة حمص',
  'Tarsus çöreği': 'كعك طرسوس بالسمسم',
  'Tarmer çorbası': 'حساء الطرمر',
  'Silifke yoğurdu': 'لبن سيليفكي',
  'Karsambaç': 'ثلج بالقطر',
  'Paskalya çöreği': 'خبز عيد الفصح',
  'Kahve kavurucu': 'محمصة قهوة',
  'Bozacı': 'محل بوزا',
  'İçerideki karanlık koridorda çukurlar var; dikkatli yürü.':
      'توجد حفر في الممر المظلم بالداخل؛ انتبه لخطواتك.',
  'Askerî bölgenin içinde; ziyarete kapalı.':
      'داخل منطقة عسكرية؛ مغلقة أمام الزوار.',
  'OpenStreetMap\'te girişe kapalı diye kayıtlı; dışarıdan bakılabilir.':
      'مسجّل على OpenStreetMap بأنه مغلق أمام الدخول؛ يمكن رؤيته من الخارج.',
  'Adaya düzenli şehir hatları vapuru yok; gitmeden önce ulaşımı sor.':
      'لا توجد عبّارة عامة منتظمة إلى الجزيرة؛ اسأل عن المواصلات قبل الذهاب.',
  'Okul eğitime kapalı; ziyaret koşulları doğrulanmadı.':
      'المدرسة متوقفة عن التعليم؛ ولم تتأكد شروط الزيارة.',
  'Özel arazinin içinde; dışarıdan görülebilir.':
      'يقع في أرض خاصة؛ يمكن رؤيته من الخارج.',
  'Özel mülk ve harap; yalnız dışarıdan bak.':
      'ملكية خاصة وخربة؛ انظر من الخارج فقط.',
  'Kazı alanı; içeri girilip girilmediği doğrulanmadı.':
      'موقع تنقيب؛ لم يتأكد السماح بدخول الزوار.',
  'Pasaport kontrolünden sonra; yalnız dış hat yolcuları gezebilir.':
      'بعد مراقبة الجوازات؛ لا يزوره إلا المسافرون دوليًا.',
  'Tarihî lokanta': 'مطعم تاريخي',
  'Köfteci': 'مطعم كفتة',
  'Kuru fasulyeci': 'مطعم فاصولياء',
  'Büryancı': 'مطعم بوريان',
  'Şekerci': 'محل سكاكر',
  'Google Haritalar\'da kalıcı olarak kapalı görünüyor (31 Aralık 2026).':
      'يظهر مغلقًا نهائيًا على خرائط جوجل (31 ديسمبر 2026).',
  'Google Haritalar\'da geçici olarak kapalı görünüyor; nedeni açıklanmamış (31 Aralık 2026).':
      'يظهر مغلقًا مؤقتًا على خرائط جوجل؛ لم يُذكر السبب (31 ديسمبر 2026).',
  'Google Haritalar\'da ve Yandex\'te kapalı görünüyor; nedeni açıklanmamış (31 Aralık 2026).':
      'يظهر مغلقًا على خرائط جوجل وياندكس؛ لم يُذكر السبب (31 ديسمبر 2026).',
  'Çiftler ve aileler için: kadın ve erkek bölümü ayrı değil. Yer ayırtmak gerekiyor.':
      'للأزواج والعائلات: لا توجد أقسام منفصلة للنساء والرجال. الحجز ضروري.',
  'PTT Müzesi onarım için geçici olarak kapalı görünüyor; bina postane olarak çalışıyor.':
      'يبدو أن متحف البريد مغلق مؤقتًا للترميم؛ والمبنى يعمل مكتب بريد.',
  'Yalnız cumartesi ve pazar gezilir; hafta içi ofis.':
      'يمكن زيارته يومي السبت والأحد فقط؛ وهو مكتب في أيام الأسبوع.',
  'Bina onarım ve deprem güçlendirmesine giriyor, kitaplar taşınacak (Eylül 2026); gitmeden önce açık mı diye sor.': 'المبنى مقبل على الترميم والتقوية ضد الزلازل وستُنقل الكتب (سبتمبر 2026)؛ اسأل إن كان مفتوحًا قبل الذهاب.',
  'Okul depreme karşı güçlendirme için boşaltıldı; içi gezilmiyor, dışarıdan görülüyor.': 'أُخليت المدرسة لتقويتها ضد الزلازل؛ لا يمكن زيارتها من الداخل، بل تُرى من الخارج.',
  'Girişi yapının dış cephesinde değil, iç avluda: merdivenlerden çık, sağdaki yapıya doğru yaklaşık 50 metre yürü.': 'المدخل ليس في الواجهة الخارجية بل في الفناء الداخلي: اصعد الدرج وامشِ نحو 50 مترًا باتجاه المبنى الذي على اليمين.',
  'Girişi iç avluda: merdivenlerden çık, sağdaki yapıya doğru yaklaşık 50 metre yürü; Panorama Müzesi\'nin girişine dönükken 20 metre solda. Rezervasyon yalnız telefonla.': 'المدخل في الفناء الداخلي: اصعد الدرج وامشِ نحو 50 مترًا باتجاه المبنى الذي على اليمين؛ وعندما تواجه مدخل متحف البانوراما يكون على بعد 20 مترًا إلى يسارك. الحجز بالهاتف فقط.',
  'Çiğbörekçi': 'محل تشي بورك',
  'Girit mutfağı': 'مطبخ كريتي',
  'Rum meyhanesi': 'حانة رومية',
  'Ermeni mutfağı': 'مطبخ أرمني',
  'Hatay mutfağı': 'مطبخ هاتاي',
  'Gürcü mutfağı': 'مطبخ جورجي',
  'Hint mutfağı': 'مطبخ هندي',
  'Tay mutfağı': 'مطبخ تايلاندي',
  'İtalyan mutfağı': 'مطبخ إيطالي',
  'Kahve': 'مقهى',
  'Yeni Anadolu mutfağı': 'مطبخ أناضولي حديث',
  'Antep ev mutfağı': 'مطبخ عنتابي منزلي',
  'Beyrancı ve paçacı': 'محل بيران وكوارع',
  'Kerebiççi': 'محل كرابيج',
  'Akdeniz mutfağı': 'مطبخ متوسطي',
  'Belediye gastronomi konağı': 'قصر فن الطهو البلدي',
  'Dondurmacı ve cezeryeci': 'محل مثلجات وجزرية',
  'Humusçu': 'مطعم حمص',
  'Tantunici': 'مطعم طنطوني',
  'Şekerci ve tatlıcı': 'محل سكاكر وحلويات',
  'Muhallebici': 'محل حلويات الحليب',
  'Simit fırını': 'مخبز سميت',
  'Karadeniz lokantası': 'مطعم من البحر الأسود',
  'Kasap ve ocakbaşı': 'جزارة ومشويات',
  'Dondurmacı': 'محل مثلجات',
  'Yöresel lokanta': 'مطعم أطباق محلية',
  'Osmanlı mutfağı': 'مطبخ عثماني',
  'Tatlıcı': 'محل حلويات',
  'Turşucu': 'محل مخللات',
  'Fırın ve pastane': 'مخبز وحلويات',
  'Cağ kebapçı': 'محل كباب جاغ',
  'Rus lokantası': 'مطعم روسي',
  'Börekçi': 'محل بوريك',
  'Kahveci': 'محل قهوة',
  'Sosyal tesis': 'منشأة اجتماعية بلدية',
  'Çay bahçesi': 'حديقة شاي',
  'Başka': 'أخرى',
  'Eksik bir yer bildir': 'أبلغ عن مكان ناقص',
  'Seçtiğin noktadaki yerin adını yaz ve ne tür bir yer olduğunu seç.':
      'اكتب اسم المكان في النقطة التي اخترتها واختر نوعه.',
  'Yerin adı': 'اسم المكان',
  'Notun (isteğe bağlı)': 'ملاحظتك (اختيارية)',
  'Teşekkürler, notun MOLA ekibine iletildi.':
      'شكرًا، أُرسلت ملاحظتك إلى فريق MOLA.',
  'Bu yer hakkında': 'عن هذا المكان',
  'Kültürel değil': 'ليس ثقافيًا',
  'Bilgi yanlış': 'معلومة خاطئة',
  'Keşfin ve MOLA\'nın rotaları': 'استكشافك ومسارات MOLA',
  'Sevdiklerim ve Gideceklerim': 'المفضلة وأماكن أريد زيارتها',
  'Kaydettiğin yerler': 'الأماكن التي حفظتها',
  'Alerjenlerini seç, önerilerde dikkate alalım':
      'اختر مسببات الحساسية لديك لنراعيها في الاقتراحات',
  'Bugünün havası': 'طقس اليوم',
  'Çıkmadan önce bilmen gerekenler': 'ما تحتاج معرفته قبل خروجك',
  'Konum takibini sürdür': 'استئناف تتبع الموقع',
  'Konum takibini duraklat': 'إيقاف تتبع الموقع مؤقتًا',
  'Yakındaki yerleri yeniden haber veririm':
      'سأنبهك إلى الأماكن القريبة مجددًا',
  'Pil korunur, bu sırada yakındaki yerleri haber veremem':
      'يوفر البطارية؛ لن أنبهك إلى الأماكن القريبة خلال ذلك',
  'Eksik yer bildir': 'أبلغ عن مكان ناقص',
  'Haritada olması gereken bir yer': 'مكان يجب أن يكون على الخريطة',
  'Deneme notlarım': 'ملاحظات اختباري',
  'Bildirimlerin ve mola ölçümü': 'بلاغاتك وقياس الاستراحة',
  'Gizlilik': 'الخصوصية',
  'Detaylar': 'التفاصيل',
  'Buradasın': 'أنت هنا',
  'Kaynak: Open-Meteo': 'المصدر: Open-Meteo',
  'Harita. Yerleri liste olarak dinlemek için Yakındaki yerler düğmesini kullan.':
      'خريطة. لسماع الأماكن كقائمة استخدم زر الأماكن القريبة.',
  'Uzaktan bakıyorsun': 'أنت تنظر من بعيد',
  'Konum aranıyor': 'جارٍ تحديد الموقع',
  'Konum yok': 'لا يوجد موقع',
  'Kapalı': 'مغلق',
  'Fotoğrafları göndermek için kutuyu işaretle ya da fotoğrafları çıkar.':
      'لإرسال الصور ضع علامة في المربع أو أزل الصور.',
  'Gezginlerin paylaşımları': 'مشاركات المستكشفين',
  'Rotalar, yerel anlatımlar, şehrin şarkısı; oyla ve paylaş':
      'مسارات، حكايات محلية، أغنية المدينة؛ صوّت وشارك',
  'Eksik yer bildirimlerinde önerilen yerler':
      'الأماكن المقترحة في بلاغات الأماكن الناقصة',
  'Verilerin silinsin mi?': 'هل تريد حذف بياناتك؟',
  'Kaydın silindi. Yeniden kullanırsan yeni bir adsız hesap açılır.':
      'حُذف سجلك. إذا استخدمت التطبيق مجددًا يُفتح حساب مجهول جديد.',
  'Silinemedi; internetini kontrol edip yeniden dener misin?':
      'تعذّر الحذف؛ هل تتحقق من اتصالك بالإنترنت وتحاول مجددًا؟',
  'Değerlendirmelerin': 'تقييماتك',
  'Bildirimdeki fotoğraflar': 'صور البلاغ',
  'KVKK aydınlatma metni': 'نص الإفصاح وفق قانون حماية البيانات الشخصية (KVKK)',
  'Verilerimi sil': 'احذف بياناتي',
  'Onay bekleyenler': 'بانتظار الموافقة',
  'Yönetici kodu': 'رمز المشرف',
  'Ortalama bir yürüyüşe göre tahmindir.': 'تقدير مبني على مشي متوسط.',
  'Al': 'احصل عليه',
  'Kasada bu kodu göster': 'أظهر هذا الرمز عند الصندوق',
  'Deneme kodu: gerçek kasada QR olacak.':
      'رمز تجريبي: سيكون رمز QR عند الصندوق الحقيقي.',
  'Tamam': 'حسنًا',
  'Puanın bu ödüle yetmiyor.': 'نقاطك لا تكفي لهذه المكافأة.',
  'Ödül alınamadı.': 'تعذّر الحصول على المكافأة.',
  'Ödüller (deneme)': 'المكافآت (تجريبية)',
  'Deneme döneminde ödüller denemedir; MOLA dostu yerler katıldıkça gerçek hediye ve indirime dönüşecek.': 'المكافآت تجريبية في فترة الاختبار؛ ستتحول إلى هدايا وخصومات حقيقية مع انضمام أماكن أصدقاء MOLA.',
  'Ödüllere şu an ulaşılamıyor.': 'تعذّر الوصول إلى المكافآت الآن.',
  'Aldıkların': 'ما حصلت عليه',
  'Yürü ve keşfet': 'امشِ واستكشف',
  'Mola ver': 'خذ استراحة',
  'Tahmis Kahvesi\'ne 50 m kaldı': 'بقي 50 م إلى مقهى تحميس',
  'keşif puanı': 'نقاط الاستكشاف',
  'Sunucudaki puanların, uğradığın yerler, değerlendirmelerin, oyların, bildirimlerin ve bildirim fotoğrafların silinir; adsız hesabın kapanır. Telefondaki puanların ve mola cevapların da sıfırlanır. Bu geri alınamaz.\n\nSevdiklerin, listelerin, Hassasiyetlerim seçimlerin ve kilon yalnız bu telefonda durur; onlar kalır.': 'تُحذف نقاطك على الخادم والأماكن التي زرتها وتقييماتك وأصواتك وبلاغاتك وصور بلاغاتك؛ ويُغلق حسابك المجهول. وتُصفَّر أيضًا نقاطك وإجابات الاستراحة على الهاتف. لا يمكن التراجع عن ذلك.\n\nمفضلاتك وقوائمك واختياراتك في حساسياتي ووزنك محفوظة على هذا الهاتف فقط؛ وتبقى كما هي.',
  'Bir adres aradığında yazdığın kelimeler harita servisine (Mapbox) gider. Yürüyüş tarifinde rotanın iki ucu OpenRouteService\'e, yokuş bilgisi için rota üzerindeki noktalar Open-Meteo\'ya gider. Araba ve toplu taşımada rota telefonunun harita uygulamasında açılır.': 'عندما تبحث عن عنوان تذهب الكلمات التي تكتبها إلى خدمة الخرائط (Mapbox). في اتجاهات المشي يذهب طرفا المسار إلى OpenRouteService، وتذهب نقاط على المسار إلى Open-Meteo لمعرفة المنحدرات. للسيارة والنقل العام يُفتح المسار في تطبيق الخرائط على هاتفك.',
  'Sevdiklerin, gideceklerin, seçtiğin alerjenler, girdiğin kilo ve "Bu mola nasıl geldi?" cevapların yalnız bu telefonda saklanır. Uygulamayı silersen onlar da silinir.': 'تُحفظ مفضلاتك وقائمة الأماكن التي تريد زيارتها ومسببات الحساسية التي تختارها والوزن الذي تدخله وإجاباتك عن "كيف كانت هذه الاستراحة؟" على هذا الهاتف فقط. إذا حذفت التطبيق تُحذف هي أيضًا.',
  'Bir yerde birkaç dakika durunca sunucuya yalnız yerin adı ve gün gider; konumun, saatin ve kim olduğun gitmez. Bu kayıtlar 7 gün sonra silinir. Başkalarına yalnız o gün en az 3 kişi uğradıysa sayı gösterilir.': 'عندما تبقى في مكان بضع دقائق يذهب إلى الخادم اسم المكان واليوم فقط؛ لا يذهب موقعك ولا الساعة ولا هويتك. تُحذف هذه السجلات بعد 7 أيام. ولا يُعرض العدد للآخرين إلا إذا زار المكان 3 أشخاص على الأقل في ذلك اليوم.',
  'Bir yeri değerlendirirsen seçtiğin başlıklar adsız hesabınla sunucuda saklanır. Başkalarına yalnız en az 3 kişinin değerlendirmesinin özeti gösterilir; kimin ne dediği gösterilmez.': 'إذا قيّمت مكانًا تُحفظ العناوين التي تختارها على الخادم مع حسابك المجهول. لا يُعرض للآخرين إلا ملخص تقييمات 3 أشخاص على الأقل؛ ولا يُعرض من قال ماذا.',
  'Uygulamayı silmek sunucudaki kaydı silmez. Sunucudaki kaydını bu ekranın sonundaki "Verilerimi sil" düğmesiyle silebilirsin.': 'حذف التطبيق لا يحذف سجلك على الخادم. يمكنك حذف سجلك على الخادم بزر "احذف بياناتي" في آخر هذه الشاشة.',
  'Bildirime eklediğin fotoğraflar telefonda küçültülür; konum ve cihaz bilgisi silinir. Kapalı bir depoda durur, yalnız MOLA ekibi görür. İzin verdiysen ve ekip onaylarsa yerin sayfasında gösterilebilir; yüz ya da plaka görünen fotoğraflar yayımlanmaz.': 'تُصغَّر الصور التي تضيفها إلى البلاغ على الهاتف؛ وتُحذف معلومات الموقع والجهاز. تُحفظ في مستودع مغلق ولا يراها إلا فريق MOLA. إذا أذنت ووافق الفريق قد تُعرض في صفحة المكان؛ ولا تُنشر الصور التي تظهر فيها وجوه أو لوحات سيارات.',
  'MOLA çevrendeki tarihî ve kültürel yerleri, hikâyesi olan esnafı haritada gösterir. Gerisini ekrana değil şehre bakarak, yürüyerek keşfedersin.': 'يعرض MOLA على الخريطة الأماكن التاريخية والثقافية من حولك، والحرفيين الذين لديهم حكاية. والباقي تكتشفه مشيًا، ناظرًا إلى المدينة لا إلى الشاشة.',
  'Her yerin bir hikâyesi var. Dinle\'ye dokun, telefonu cebine koy ve etrafına bak; sen durdurana kadar anlatmaya devam eder.': 'لكل مكان حكاية. المس زر استمع، وضع الهاتف في جيبك وانظر حولك؛ يواصل السرد حتى توقفه أنت.',
  'Yürüdükçe ve yeni yerler keşfettikçe puan toplarsın. Puanların ileride MOLA dostu yerlerde hediye ve indirime dönüşecek.': 'كلما مشيت واكتشفت أماكن جديدة جمعت نقاطًا. ستتحول نقاطك لاحقًا إلى هدايا وخصومات في أماكن أصدقاء MOLA.',
  'Bildirimler, bir yere yaklaştığında ya da uzun süre oturduğunda haber vermek için; gün içinde az gelir.': 'الإشعارات لتنبيهك عندما تقترب من مكان أو تجلس طويلًا؛ وتأتي قليلة خلال اليوم.',
  'Ne kadar uzağa bakayım?': 'إلى أي مدى أبحث؟',
  'Akülü sandalye şarjı': 'شحن الكراسي المتحركة الكهربائية',
  'Hava tahminine şu an ulaşılamıyor. İnternet gelince bu sayfayı yeniden açtığında güncellenir.': 'تعذّر الوصول إلى توقعات الطقس الآن. افتح هذه الصفحة مجددًا عند عودة الإنترنت لتتحدث.',
  'Henüz doğrulanmadı: ': 'لم يُتحقق بعد: ',
  'açılış saatleri': 'ساعات العمل',
  'ücret': 'الرسوم',
  'erişim': 'إمكانية الوصول',
  'Bu şehirde sevdiğin yerler var': 'في هذه المدينة أماكن تحبها',
  'Bu şehri sana sevdiren yerler': 'أماكن جعلتك تحب هذه المدينة',
  'Sevdiklerin listesindeki yerler bu şehirde.':
      'أماكن من مفضلتك موجودة في هذه المدينة.',
  'Bu şehirde sevdiğin ve gitmek istediğin yerler var':
      'في هذه المدينة أماكن تحبها وأماكن تريد زيارتها',
  'Önce gideceklerin, sonra sevdiklerin.':
      'أولًا الأماكن التي تريد زيارتها، ثم الأماكن التي تحبها.',
  'Konumun ve verilerin nereye gider': 'إلى أين يذهب موقعك وبياناتك',
  'Konumun telefonda işlenir': 'يُعالَج موقعك على الهاتف',
  'MOLA nedir?': 'ما هو MOLA؟',
  'Tanıtımı yeniden gör': 'شاهد التعريف مجددًا',
  'Deneme notları silinsin mi?': 'هل تريد حذف ملاحظات الاختبار؟',
  'Bütün bildirimlerin ve mola ölçümü bu telefondan silinir. Geri alınamaz.': 'ستُحذف جميع بلاغاتك وقياس الاستراحة من هذا الهاتف. لا يمكن التراجع عن ذلك.',
  'Sil': 'حذف',
  'Notları sil': 'حذف الملاحظات',
  'Gönder': 'إرسال',
  'Bildirimlerin incelensin diye MOLA ekibine de gider. Mola ölçümü yalnız bu telefonda durur; "Gönder"e dokununca paylaşacağın yeri sen seçersin.': 'تصل بلاغاتك أيضًا إلى فريق MOLA لمراجعتها. يبقى قياس الاستراحة على هذا الهاتف فقط؛ عند لمس "إرسال" تختار أنت مكان مشاركته.',
  'Masa kalkış ölçümü': 'قياس القيام عن الطاولة',
  'Saatlik oturuş haberi': 'تنبيهات الجلوس كل ساعة',
  'Kalkıp yürüyen': 'قام ومشى',
  'Gösterilen öneri': 'الاقتراحات المعروضة',
  'Öneriye gidilen': 'الاقتراحات المتبعة',
  'Henüz yok. Bir yerin sayfasındaki "Bu yer hakkında" bölümünden ya da menüden "Eksik yer bildir" ile ekleyebilirsin.': 'لا شيء بعد. يمكنك الإضافة من قسم "عن هذا المكان" في صفحة المكان، أو عبر "أبلغ عن مكان ناقص" في القائمة.',
  'Bu notu sil': 'حذف هذه الملاحظة',
  'Nerede olduğun, çitin, yakındaki yerler ve bildirimler telefonda hesaplanır. Konumunun koordinatları MOLA\'nın sunucusuna yalnız sen bir yerel anlatım yeri önerdiğinde, o yerin konumu olarak gider.': 'تُحسب على الهاتف أين أنت وسياجك والأماكن القريبة والإشعارات. لا تُرسَل إحداثيات موقعك إلى خادم MOLA إلا عندما تقترح مكانًا من الحكايات المحلية، بوصفها موقع ذلك المكان.',
  'Paylaştıkların': 'ما تشاركه',
  'Paylaştığın rota, yerel anlatım yeri, fotoğraf, ses ya da şarkı adsız hesabınla sunucuda saklanır. Fotoğraf, ses, şarkı ve yerel yerler önce onaydan geçer. Hepsini Gizlilik\'teki "Verilerimi sil" ile silebilirsin.': 'تُحفَظ المسارات وأماكن الحكايات المحلية والصور والأصوات والأغاني التي تشاركها على الخادم مع حسابك المجهول. تُراجَع الصور والأصوات والأغاني والأماكن المحلية أولًا. يمكنك حذفها كلها عبر "احذف بياناتي" في الخصوصية.',
  'Konumun çevrendeki yerleri bulmak ve yürüyüşünü puana çevirmek için telefonda kullanılır. Hava ve yol tarifi için yaklaşık konumun ilgili servise gider; ayrıntısı menüdeki Gizlilik\'te.': 'يُستخدم موقعك على الهاتف للعثور على الأماكن من حولك وتحويل مشيك إلى نقاط. للطقس والاتجاهات يذهب موقعك التقريبي إلى تلك الخدمة؛ التفاصيل في الخصوصية ضمن القائمة.',
  'Harita görüntüsü internetten gelir': 'صور الخريطة تأتي من الإنترنت',
  'Harita parçaları harita servisinden indirilir. Bu yüzden servis, ekranda baktığın bölgeyi görebilir; kim olduğunu bilmez.': 'تُنزَّل أجزاء الخريطة من خدمة الخرائط. لذلك قد ترى الخدمة المنطقة التي تنظر إليها؛ لكنها لا تعرف من أنت.',
  'Arama ve yol tarifi': 'البحث والاتجاهات',
  'Bir adres aradığında ya da yol tarifi istediğinde, yazdığın kelime ve rotanın iki ucu harita servisine gider. Araba ve toplu taşımada rota telefonunun harita uygulamasında açılır.': 'عندما تبحث عن عنوان أو تطلب اتجاهات، تذهب الكلمات التي تكتبها وطرفا المسار إلى خدمة الخرائط. أما مسارات السيارة والمواصلات العامة فتُفتح في تطبيق الخرائط على هاتفك.',
  'Hava durumu': 'حالة الطقس',
  'Hava için yaklaşık konumun (bir kilometre kadar yuvarlanmış) Open-Meteo hava servisine gider. Kim olduğun gitmez.': 'لمعرفة الطقس يذهب موقعك التقريبي (مقربًا إلى نحو كيلومتر) إلى خدمة الطقس Open-Meteo. لا تُرسَل هويتك.',
  'Listelerin': 'قوائمك',
  'Sevdiklerin, gideceklerin, seçtiğin alerjenler ve girdiğin kilo yalnız bu telefonda saklanır. Uygulamayı silersen onlar da silinir.': 'تُحفظ مفضلاتك وقائمة الأماكن التي تريد زيارتها ومسببات الحساسية التي اخترتها والوزن الذي أدخلته على هذا الهاتف فقط. إذا حذفت التطبيق تُحذف أيضًا.',
  'Puanların sunucuda saklanır': 'نقاطك محفوظة على الخادم',
  'Puanların kaybolmasın diye MOLA sana adsız bir misafir hesap açar; adın, e-postan ve telefon numaran istenmez. Sunucuda her puanın türü ve miktarı, uğradığın yer, yürüdüğün mesafe ve günü tutulur.': 'كي لا تضيع نقاطك يفتح لك MOLA حساب ضيف بلا اسم؛ لا يُطلب اسمك ولا بريدك الإلكتروني ولا رقم هاتفك. يحفظ الخادم نوع كل نقطة وعددها، والمكان الذي زرته، والمسافة التي مشيتها، واليوم.',
  'Uygulamayı silersen': 'إذا حذفت التطبيق',
  'Uygulamayı silmek sunucudaki puan kaydını şimdilik silmez. Kayıt adsızdır ve yeni kurulumda yeni bir misafir hesap açılır.': 'حذف التطبيق لا يحذف سجل نقاطك على الخادم حاليًا. السجل بلا اسم، وعند التثبيت من جديد يُفتح حساب ضيف جديد.',
  'Deneme notların': 'ملاحظات اختبارك',
  'Eksik yer önerilerin ve yerler hakkındaki geri bildirimlerin, MOLA ekibi incelesin diye adsız hesabınla sunucuya gider; seçtiğin nokta ve yazdığın not da gider. Önerdiğin yerin adı ve yaklaşık konumu yakındaki kâşiflere oylama için gösterilir; notun ve kim olduğun gösterilmez. Mola ölçümü telefonda kalır; onu yalnız sen "Gönder"e dokunursan paylaşırsın.': 'تُرسل اقتراحاتك للأماكن الناقصة وبلاغاتك عن الأماكن إلى الخادم بحسابك المجهول كي يراجعها فريق MOLA، ومعها النقطة التي اخترتها وملاحظتك. يُعرض اسم المكان الذي تقترحه وموقعه التقريبي على المستكشفين القريبين للتصويت؛ ولا تُعرض ملاحظتك ولا هويتك. يبقى قياس الاستراحة على الهاتف؛ لا يُشارَك إلا إذا لمست "إرسال".',
  'Biraz oturup dinlenmeye ne dersin?': 'ما رأيك في الجلوس للاستراحة قليلًا؟',
  'Bu haftanın hedefi tamam.': 'اكتمل هدف هذا الأسبوع.',
  'Mola yürüyüşü': 'مشي الاستراحة',
  'Hemen kalktın': 'قمت فورًا',
  // Yer türleri, alerjenler, yol türleri ve diğer etiketler.
  'yürüme': 'مشيًا',
  'bisiklet': 'بالدراجة',
  'scooter': 'بالسكوتر',
  'Gluten (buğday, arpa, bulgur)': 'الغلوتين (القمح، الشعير، البرغل)',
  'Süt ve süt ürünleri': 'الحليب ومشتقاته',
  'Yumurta': 'البيض',
  'Kuruyemiş (Antep fıstığı, ceviz, fındık, badem)':
      'المكسرات (الفستق الحلبي، الجوز، البندق، اللوز)',
  'Yer fıstığı': 'الفول السوداني',
  'Susam ve tahin': 'السمسم والطحينة',
  'Soya': 'الصويا',
  'Balık': 'السمك',
  'Kabuklu deniz ürünleri': 'القشريات',
  'Yumuşakçalar (midye, kalamar)': 'الرخويات (بلح البحر، الحبار)',
  'Kereviz': 'الكرفس',
  'Hardal': 'الخردل',
  'Sülfit': 'الكبريتيت',
  'Acı bakla (lüpen)': 'الترمس',
  'Tarihî alan': 'موقع تاريخي',
  'Park ve doğa': 'حديقة وطبيعة',
  'Seyir noktası': 'نقطة مشاهدة',
  'Sanat ve sahne': 'فن ومسرح',
  'Çarşı ve pazar': 'سوق وبازار',
  'Zanaat atölyesi': 'ورشة حرفية',
  'Yürüyerek': 'سيرًا على الأقدام',
  'Bisikletle': 'بالدراجة',
  'Scooterla': 'بالسكوتر',
  'Toplu taşıma': 'المواصلات العامة',
  'Araba': 'سيارة',
  'İyi': 'جيد',
  'Sınırlı': 'محدود',
  'Kötü': 'سيئ',
  'Bu yer kültürel değil': 'هذا المكان ليس ثقافيًا',
  'Eksik yer': 'مكان ناقص',
  // Hazır rotalar ve şehirler.
  'Hanlar ve bedestenler': 'الخانات والبدستانات',
  'Kaleden çarşıya inen yol: kervanların konakladığı hanlar, bakırcıların çekiç sesi ve sonunda bir Tahmis kahvesi.': 'الطريق النازل من القلعة إلى السوق: خانات نزلت فيها القوافل، وصوت مطارق النحاسين، وفي الختام قهوة في تحميس.',
  'Sultanahmet\'in kalbi': 'قلب السلطان أحمد',
  'Ayasofya\'dan Küçük Ayasofya\'ya: iki sarnıç, Hipodrom ve Sultanahmet Camii birbirine birkaç dakikalık yürüyüşte.': 'من آيا صوفيا إلى آيا صوفيا الصغرى: صهريجان، وميدان السباق، ومسجد السلطان أحمد، كلها على بعد دقائق قليلة سيرًا.',
  'Höyükten sahile': 'من التل إلى الشاطئ',
  'Dokuz bin yıllık Yumuktepe\'den sahildeki iki müzeye, oradan Atatürk Evi\'ne ve hemen yanındaki Atatürk Parkı\'na.': 'من يوموك تبه البالغ عمره تسعة آلاف عام إلى المتحفين على الشاطئ، ومنهما إلى بيت أتاتورك والحديقة المجاورة له.',
  'Eski Mersin\'in sokakları': 'شوارع مرسين القديمة',
  'Opera binasından Arap Kilisesi\'ne, Ulu Cami\'den Uray Caddesi\'ndeki Sen Antuan\'a: birkaç sokak içinde şehrin bütün yüzleri.': 'من دار الأوبرا إلى كنيسة العرب، ومن الجامع الكبير إلى كنيسة القديس أنطونيوس في شارع أوراي: كل وجوه المدينة في بضعة شوارع.',
  'Gaziantep': 'غازي عنتاب',
  'İstanbul': 'إسطنبول',
  'Mersin': 'مرسين',
  'İslahiye\'den Karkamış\'a, Rumkale\'den Yesemek\'e bütün il':
      'المحافظة كلها، من إصلاحية إلى كركميش ومن روم قلعة إلى يسمك',
  'UNESCO Yaratıcı Şehirler Ağı\'nda 2015\'ten beri gastronomi şehri. Kale, hanlar ve bakırcılar çarşısı Kültür Yolu üzerinde yan yana.': 'مدينة فن الطهي في شبكة اليونسكو للمدن المبدعة منذ عام 2015. القلعة والخانات وسوق النحاسين متجاورة على طريق الثقافة.',
  'Silivri\'den Şile\'ye bütün şehir ve Adalar':
      'المدينة كلها من سيليفري إلى شيله، والجزر',
  'İstanbul\'un Tarihi Alanları 1985\'ten beri UNESCO Dünya Mirası Listesi\'nde. Silivri Kalesi\'nden Yedikule\'ye, Moda İskelesi\'nden Adalar\'a ve Şile Feneri\'ne uzanan bir kültür haritası.': 'المناطق التاريخية في إسطنبول مدرجة في قائمة التراث العالمي لليونسكو منذ عام 1985. خريطة ثقافية تمتد من قلعة سيليفري إلى يدي قله، ومن رصيف مودا إلى جزر الأميرات ومنارة شيله.',
  'Şehir merkezi': 'وسط المدينة',
  'Şehrin ortasında dokuz bin yıllık Yumuktepe Höyüğü, sahile yakın müzeler ve Uray Caddesi\'nin 19. yüzyıl kiliseleri.': 'تل يوموك تبه البالغ عمره تسعة آلاف عام وسط المدينة، ومتاحف قرب الشاطئ، وكنائس شارع أوراي من القرن التاسع عشر.',
  'Keşif': 'استكشاف',
  'Benim': 'الخاص بي',
  'Ayarlar': 'الإعدادات',
  'KADES: Kadın Destek Uygulaması': 'KADES: تطبيق دعم المرأة',
  'Yüklüyse Emniyet\'in uygulaması hemen açılır; değilse indirme sayfası':
      'إن كان تطبيق الشرطة مثبتًا يُفتح فورًا، وإلا تُفتح صفحة تنزيله',
  'Teşekkürler': 'شكرًا',
  'Teşekkür et': 'قل شكرًا',
  'Ayın kapağı · gezgin fotoğrafı': 'غلاف الشهر · صورة مسافر',
  'Ayın en çok teşekkür alan fotoğrafı gelecek ay bu yerin kapağı olur.':
      'الصورة الأكثر شكرًا هذا الشهر تصبح غلاف هذا المكان في الشهر القادم.',
  'Buraya uğrayınca fotoğraflara teşekkür edebilirsin.':
      'يمكنك شكر الصور بعد زيارة هذا المكان.',
  'Damga defterin': 'دفتر أختامك',
  'Uğradığın her yer bir damga. Tamamladığın her set 200 puan.':
      'كل مكان تزوره ختم. كل مجموعة تكملها تمنحك 200 نقطة.',
  'Hanlar': 'الخانات',
  'Hamamlar': 'الحمّامات',
  'Kiliseler': 'الكنائس',
  'Sinagoglar': 'المعابد اليهودية',
  'Camiler': 'المساجد',
  'Kaleler ve surlar': 'القلاع والأسوار',
  'Çeşmeler ve sebiller': 'النوافير والسبل',
  'Türbeler': 'الأضرحة',
  'Konaklar ve köşkler': 'القصور والبيوت التاريخية',
  'Müzeler': 'المتاحف',
  'Çarşılar ve pazarlar': 'الأسواق',
  'Seyir noktaları': 'نقاط المشاهدة',
  'Parklar ve doğa': 'الحدائق والطبيعة',
  'Sahneler': 'المسارح',
  'Zanaat atölyeleri': 'ورش الحرف',
  'Lezzet durakları': 'محطات المذاق',
  'Gezgin': 'مسافر',
  'Kâşif': 'مستكشف',
  'Şehir bilgesi': 'حكيم المدينة',
  'Öneri kutusu': 'صندوق الاقتراحات',
  'MOLA için öner, önerileri oyla': 'اقترح لـ MOLA وصوّت على الاقتراحات',
  'Öneri kutusu: MOLA için öner, oyla': 'صندوق الاقتراحات: اقترح وصوّت',
  'Öner': 'اقترح',
  'Oylamada': 'قيد التصويت',
  'Sonuçlananlar': 'المحسومة',
  'Ne önerirsin?': 'ماذا تقترح؟',
  'Kısaca önerin': 'اقتراحك باختصار',
  'Bunu mu demek istedin?': 'هل تقصد أحد هذه؟',
  'Evet de': 'صوّت بنعم',
  'Biraz anlat (isteğe bağlı)': 'احكِ قليلًا (اختياري)',
  'Oylamaya aç': 'افتح للتصويت',
  'Önerin 30 günlük oylamaya açıldı.': 'فُتح اقتراحك للتصويت لمدة 30 يومًا.',
  'Henüz öneri yok. İlk öneriyi sen yap.':
      'لا توجد اقتراحات بعد. كن أول من يقترح.',
  'Geçti, MOLA ekibi değerlendiriyor': 'نجح، وفريق MOLA يدرسه',
  'Geçmedi': 'لم ينجح',
  'Yapılıyor': 'قيد التنفيذ',
  'Yapıldı': 'تم',
  'Yapılmayacak': 'لن يُنفَّذ',
  '30 günde en çok 3 öneri açabilirsin.':
      'يمكنك فتح 3 اقتراحات كحد أقصى خلال 30 يومًا.',
  'Öneride uygunsuz bir söz var.': 'في الاقتراح كلمة غير لائقة.',
  'Öneri gönderilemedi.': 'تعذّر إرسال الاقتراح.',
  'Oy gönderilemedi.': 'تعذّر إرسال الصوت.',
  'MOLA ile ilgili ne istersen öner. Önerin 30 gün oylanır; oy verenlerin üçte ikisi "evet" der ve yeterli oy gelirse MOLA ekibi değerlendirir.': 'اقترح أي شيء يخص MOLA. يُصوَّت على اقتراحك 30 يومًا؛ وإذا قال ثلثا المصوّتين نعم وكانت الأصوات كافية يدرسه فريق MOLA.',
  'Birlikte yürüyüş': 'نمشي معًا',
  'Birlikte yürü': 'امشوا معًا',
  'Fotoğraf paylaş': 'شارك صورة',
  'Önce en az bir fotoğraf ekle.': 'أضف صورة واحدة على الأقل أولًا.',
  'Henüz gezgin fotoğrafı yok. Yukarıdaki "Fotoğraf paylaş" ile ekleyebilirsin; onaylanınca burada görünür, en çok teşekkür alan gelecek ay bu yerin kapağı olur.': 'لا توجد صور من الرحالة بعد. أضف صورة عبر «شارك صورة» في الأعلى؛ تظهر هنا بعد الموافقة، والصورة الأكثر شكرًا تصبح غلاف هذا المكان في الشهر التالي.',
  'Katıldın. Yürüyüşten 1 saat önce hatırlatırım.':
      'انضممت. سأذكّرك قبل المشية بساعة.',
  'Yürüyüş aç': 'افتح مشية',
  'Buluşma yeri her zaman bir MOLA yeri. Canlı konum paylaşılmaz, kimin katıldığı görünmez.': 'مكان اللقاء دائمًا مكان من MOLA. لا يُشارَك الموقع المباشر، ولا يظهر من ينضم.',
  'Yaklaşan yürüyüş yok. İlkini sen aç.': 'لا توجد مشيات قادمة. افتح أولها.',
  'Yürüyüşler yüklenemedi.': 'تعذّر تحميل المشيات.',
  'Katıl': 'انضم',
  'Katılıyorsun': 'أنت منضم',
  'İptal et': 'إلغاء',
  'Şikâyet et': 'إبلاغ',
  'Buluşma yeri (MOLA yeri)': 'مكان اللقاء (مكان من MOLA)',
  'Gün ve saat seç': 'اختر اليوم والساعة',
  'Kısa not (isteğe bağlı)': 'ملاحظة قصيرة (اختياري)',
  'Yürüyüşün açıldı. Katılanlar saati ve buluşma yerini görür.':
      'فُتحت مشيتك. يرى المنضمون الوقت ومكان اللقاء.',
  'Saat en az 1 saat, en çok 30 gün sonrası olabilir.':
      'يجب أن يكون الموعد بعد ساعة على الأقل وخلال 30 يومًا.',
  'Notta uygunsuz bir söz var.': 'في الملاحظة كلمة غير لائقة.',
  'Aynı anda en çok 3 yürüyüş açabilirsin.':
      'يمكنك فتح 3 مشيات كحد أقصى في وقت واحد.',
  'Yürüyüş açılamadı.': 'تعذّر فتح المشية.',
  'Yürüyüş iptal edildi.': 'أُلغيت المشية.',
  'İptal edilemedi.': 'تعذّر الإلغاء.',
  'Şimdi': 'الآن',
  'Rotalar': 'المسارات',
  'Yürüyüşler': 'المشي الجماعي',
  'Anlatımlar': 'الحكايات المحلية',
  'Şarkı ve öneri': 'الأغنية والاقتراحات',
  'kaydır →': 'اسحب ←',
  'tarihî': 'تاريخي',
  'müze': 'متحف',
  'lezzet': 'مذاق',
  'doğa': 'طبيعة',
  'seyir': 'إطلالة',
  'sahne': 'مسرح',
  'çarşı': 'سوق',
  'zanaat': 'حِرفة',
  'yer': 'مكان',
  'Rahatlık': 'الراحة',
  'puan yok': 'لا تقييم',
  'Şehrin nabzı': 'نبض المدينة',
  'şimdi': 'الآن',
  'İki not arasında bir dakika olmalı.': 'يجب أن تمر دقيقة بين ملاحظتين.',
  'Notta uygun olmayan bir söz var.': 'في الملاحظة كلمة غير لائقة.',
  'Not gönderilemedi.': 'تعذّر إرسال الملاحظة.',
  'Şu an olmadı, biraz sonra dene.': 'لم ينجح ذلك الآن، حاول بعد قليل.',
  'Not bırakmak için bu şehirde olman ve konumunun açık olması gerekir. Notları yine de okuyabilirsin.': 'لترك ملاحظة يجب أن تكون في هذه المدينة وأن يكون موقعك مفعّلًا. يمكنك قراءة الملاحظات على أي حال.',
  'Merhaba gezgin, burada şu an ne oluyor?':
      'مرحبًا أيها المسافر، ماذا يحدث هنا الآن؟',
  'Kısa bir not yaz, çevredekiler görsün': 'اكتب ملاحظة قصيرة يراها من حولك',
  'Tam konumun gösterilmez, yalnız yerin adı görünür. Notlar en fazla 3 gün kalır. Yorum yok; Teşekkür ya da Doğru değil.': 'لا يظهر موقعك الدقيق، بل اسم المكان فقط. تبقى الملاحظات 3 أيام على الأكثر. لا تعليقات؛ شكرًا أو غير صحيح.',
  'Notlar şu an yüklenemedi.': 'تعذّر تحميل الملاحظات الآن.',
  'Bu şehirde son üç günde not yok. İlk notu sen bırak.':
      'لا ملاحظات في هذه المدينة خلال الأيام الثلاثة الماضية. اترك أول ملاحظة.',
  'Gezginler artık doğru olmadığını söylüyor.':
      'يقول المسافرون إنها لم تعد صحيحة.',
  'Teşekkür': 'شكرًا',
  'Doğru değil': 'غير صحيح',
  'Örnek: Hanlar arası': 'مثال: بين الخانات',
  'Mesajla gönder': 'أرسل كرسالة',
  'Durakların adları bir mesaj olarak gider': 'تُرسل أسماء المحطات في رسالة',
  'Gezginlerle paylaş': 'شارك مع الرحالة',
  'Geri al': 'تراجع',
  'Rotalarım': 'مساراتي',
  'Şu anki rotan': 'مسارك الحالي',
  'Rotan boş. Bir yerin penceresindeki "Rotama ekle" ile durak ekle ya da aşağıdaki rotalardan birine başla.': 'مسارك فارغ. أضف محطات من زر "أضف إلى مساري" في نافذة أي مكان، أو ابدأ أحد المسارات أدناه.',
  'Başla': 'ابدأ',
  'Düzenle': 'عدّل',
  'Kayıtlı rotaların': 'مساراتك المحفوظة',
  'Henüz kayıtlı rotan yok. Rotanı kaydedebilir ya da şehir sayfasındaki rotalardan birini alabilirsin.': 'لا توجد مسارات محفوظة بعد. يمكنك حفظ مسارك أو أخذ أحد مسارات صفحة المدينة.',
  'Bu rotanın yerleri artık haritada yok.':
      'أماكن هذا المسار لم تعد على الخريطة.',
  'Önceki rotam': 'مساري السابق',
  'Rota': 'مسار',
  'Kayıtlı': 'محفوظ',
  'Şu anki rotan ve kaydettiğin rotalar': 'مسارك الحالي والمسارات التي حفظتها',
  'Rotana bir ad ver': 'سمِّ مسارك',
  'Rotan paylaşıldı. Başkası yürüdükçe puan kazanacaksın.':
      'تمت مشاركة مسارك. ستكسب نقاطًا كلما مشى فيه غيرك.',
  'Rota adında uygunsuz bir söz var.': 'في اسم المسار كلمة غير لائقة.',
  'Rota paylaşılamadı.': 'تعذرت مشاركة المسار.',
  'Şehrin nabzında görünür; yürüyen oldukça puan kazanırsın':
      'يظهر في نبض المدينة؛ تكسب نقاطًا كلما مشى فيه أحد',
  'Bilgileri OpenStreetMap\'ten; hâlâ açık olduğunu gitmeden önce doğrula.':
      'معلوماته من OpenStreetMap؛ تأكد قبل الذهاب أنه ما زال مفتوحًا.',
  'Anlatım': 'حكاية',
  'Fotoğraf': 'صور',
  'Şarkı': 'أغنية',
  'Birden fazla seçebilirsin.': 'يمكنك اختيار أكثر من واحد.',
  'Bu şehirde henüz onaylı gezgin fotoğrafı yok. Bir yerin sayfasındaki "Fotoğraf paylaş" ile ekleyebilirsin; onaylanınca burada görünür ve oylanır.': 'لا توجد بعد صور معتمدة للمسافرين في هذه المدينة. يمكنك إضافة صورة من "شارك صورة" في صفحة أي مكان؛ وبعد اعتمادها تظهر هنا ويُصوَّت عليها.',
  'Beğendiğin fotoğrafa teşekkür et. Ayın en çok teşekkür alan fotoğrafı gelecek ay o yerin kapağı olur.': 'اشكر الصور التي تعجبك. الصورة الأكثر شكرًا في الشهر تصبح غلاف ذلك المكان في الشهر التالي.',
  'Bu yere uğrayınca fotoğraflarına teşekkür edebilirsin.':
      'يمكنك شكر صور هذا المكان بعد أن تزوره.',
  '500 metre çevrende ve uğradığın yerlerde henüz onaylı gezgin fotoğrafı yok. Bir yerin sayfasındaki "Fotoğraf paylaş" ile ekleyebilirsin; onaylanınca burada görünür ve oylanır.': 'لا توجد بعد صور معتمدة للمسافرين ضمن 500 متر منك أو في الأماكن التي زرتها. يمكنك إضافة صورة من "شارك صورة" في صفحة أي مكان؛ وبعد اعتمادها تظهر هنا ويُصوَّت عليها.',
  '1 km çevrendeki ve uğradığın yerler':
      'الأماكن ضمن 1 كم منك والأماكن التي زرتها',
  'Bu yere uğrayınca ya da yakınındayken fotoğraflarına teşekkür edebilirsin.':
      'يمكنك شكر صور هذا المكان بعد زيارته أو وأنت بقربه.',
  'Öneri': 'اقتراح',
  'MOLA için aklına gelen bir fikri öner; diğer gezginler oylasın.':
      'اقترح فكرة لـ MOLA ودع المسافرين الآخرين يصوتون عليها.',
  'Şehrin nabzı küresi': 'كرة نبض المدينة',
  'Fener': 'فانوس',
  'İnci': 'لؤلؤة',
  'Sıvı cam': 'زجاج سائل',
  'Küçük': 'صغير',
  'Büyük': 'كبير',
  'Konumum': 'موقعي',
  'Senin notun': 'ملاحظتك',
  'Tüm notlar': 'كل الملاحظات',
  'Şu an olmadı, internetini kontrol edip yeniden dene.':
      'لم ينجح ذلك الآن، تحقق من اتصالك وحاول مرة أخرى.',
  'Daha az göster': 'عرض أقل',
  'Çevrimdışı harita: internetsiz yerler için telefona indir':
      'خريطة بلا إنترنت: نزّلها إلى الهاتف للأماكن بلا تغطية',
  'İndirme yarım kaldı; bağlantını kontrol edip yeniden dene.':
      'توقف التنزيل؛ تحقق من اتصالك وحاول مجددًا.',
  'Anlık notlar, rotalar, yürüyüşler, anlatımlar, şarkı':
      'ملاحظات فورية، مسارات، مشي جماعي، حكايات، أغنية',
  'Gezdiğin yerler semt semt; bulunduğun şehir önce':
      'الأماكن التي زرتها حيًّا حيًّا؛ مدينتك الحالية أولًا',
  'Bir simgeye dokun, set açılsın. Uğradığın her yer bir damga.':
      'المس رمزًا لتفتح مجموعته. كل مكان تزوره ختم.',
  'Bir simgeye dokun, set açılsın. Tamamladığın her set 200 puan.':
      'المس رمزًا لتفتح مجموعته. كل مجموعة تكملها 200 نقطة.',
  // Gemini raporu sonrası eklenenler (28 Aralık).
  'tarihî yerler': 'الأماكن التاريخية',
  'müzeler': 'المتاحف',
  'yeme içme yerleri': 'أماكن الطعام والشراب',
  'parklar': 'الحدائق',
  'seyir noktaları': 'نقاط المشاهدة',
  'sahneler': 'المسارح',
  'çarşılar': 'الأسواق',
  'zanaat atölyeleri': 'ورش الحرف',
  'Bugünkü molan iyi geldi.': 'كانت استراحتك اليوم مفيدة.',
  'Bu fotoğraf açılamadı, başka bir tane dener misin?':
      'تعذّر فتح هذه الصورة، هل تجرّب صورة أخرى؟',
  'Fotoğrafı çıkar': 'إزالة الصورة',
  'Fotoğraf ekle': 'إضافة صورة',
  'Fotoğraf çek': 'التقاط صورة',
  'Fotoğraflar benim; MOLA yerin sayfasında kullanabilir.':
      'الصور لي؛ يمكن لـ MOLA استخدامها في صفحة المكان.',
  'Fotoğrafın konum ve cihaz bilgisi gönderilmeden silinir. Yüz ya da plaka görünen fotoğraflar kullanılmaz.': 'تُحذف معلومات الموقع والجهاز من الصورة قبل إرسالها. لا تُستخدم الصور التي تظهر فيها وجوه أو لوحات سيارات.',
  'Teşekkürler, MOLA ekibi bakacak.': 'شكرًا، سيراجع فريق MOLA الأمر.',
  'Şikâyet gönderilemedi.': 'تعذّر إرسال الشكوى.',
  'Kültür ve tarih': 'الثقافة والتاريخ',
  'Deneyim': 'التجربة',
  'Erişilebilirlik': 'سهولة الوصول',
  'Fiyatına değer': 'يستحق سعره',
  'Lezzet': 'المذاق',
  'Teşekkürler, değerlendirmen kaydedildi.': 'شكرًا، حُفظ تقييمك.',
  'Değerlendirmek için bu yeri son 7 gün içinde ziyaret etmiş olmalısın.':
      'لتقييم هذا المكان يجب أن تكون قد زرته خلال الأيام السبعة الأخيرة.',
  'Bugünlük değerlendirme sınırı doldu, yarın yeniden deneyebilirsin.':
      'بلغت حد التقييمات لليوم، يمكنك المحاولة غدًا.',
  'Şu an gönderilemedi, internet gelince yeniden dene.':
      'تعذّر الإرسال الآن، أعد المحاولة عند عودة الإنترنت.',
  'Değerlendirmeni değiştir': 'غيّر تقييمك',
  'Burayı değerlendir': 'قيّم هذا المكان',
  'İstediğin başlıkları seç; boş bıraktıkların gönderilmez.':
      'اختر العناوين التي تريدها؛ ما تتركه فارغًا لا يُرسل.',
  'Duraklat': 'إيقاف مؤقت',
  'Sürdür': 'متابعة',
  'Bu yerin şarkısı': 'أغنية هذا المكان',
  'Basamaksız yol şu an bulunamadı; bu yolda basamak olabilir.':
      'تعذّر العثور على طريق بلا درجات الآن؛ قد توجد درجات في هذا الطريق.',
  'Basamaksız yol': 'طريق بلا درجات',
  'Yol tarifinde basamaklardan ve bozuk zeminden kaçınan yolu seçerim.':
      'أختار في الإرشاد الطريق الذي يتجنب الدرجات والأرضية الوعرة.',
  'Şehre katkı': 'المساهمة في المدينة',
  'Gönderdiklerin başka gezginlerin şehri daha iyi tanımasına yardım eder. Fotoğraf, ses, yer ve şarkılar yayınlanmadan önce MOLA ekibi tarafından incelenir. Durumlarını Puanlarım > Katkılarım\'da görürsün.': 'ما ترسله يساعد الرحالة الآخرين على معرفة المدينة أكثر. يراجع فريق MOLA الصور والأصوات والأماكن والأغاني قبل نشرها. ترى حالتها في نقاطي > مساهماتي.',
  'Devam': 'متابعة',
  'Katkılarım': 'مساهماتي',
  'Henüz bir katkın yok. Şunları gönderebilirsin:':
      'لا مساهمات لك بعد. يمكنك إرسال ما يلي:',
  'Küçült': 'تصغير',
  'Haritada gör': 'عرض على الخريطة',
  'Daha fazla': 'المزيد',
  'Uğradın · geri al': 'زرته · تراجع',
  'Kapanmak üzere': 'على وشك الإغلاق',
  'Öneriler yüklenemedi. İnternet gelince aşağı çekip yenile.':
      'تعذّر تحميل الاقتراحات. اسحب للأسفل للتحديث عند عودة الإنترنت.',
  'Kâşiflerin yakınında önerdiği yerler. Haritada olmalı mı? Oyun karar vermez; MOLA ekibi Kültür Kriteri\'ne bakıp karar verirken oyları da görür.': 'أماكن اقترحها المستكشفون قربك. هل يجب أن تكون على الخريطة؟ تصويتك لا يحسم الأمر؛ يطّلع فريق MOLA على الأصوات عند القرار وفق معيار الثقافة.',
  'Yakınında oylanacak öneri yok.\n\nBiri menüdeki "Eksik yer bildir" ile haritada olmayan bir yeri önerdiğinde, o yer burada çıkar. Yakındaki kâşifler "Olmalı" ya da "Olmamalı" diye oylar; yeterli oy alan öneri MOLA ekibine incelemeye gider.\n\nGezgin rotaları, yerel anlatımlar ve şehrin şarkısı için menüdeki "Gezginlerin paylaşımları"na bak.': 'لا توجد اقتراحات للتصويت قربك.\n\nعندما يقترح أحدهم مكانًا غير موجود على الخريطة عبر "أبلغ عن مكان ناقص" في القائمة، يظهر هنا. يصوّت المستكشفون القريبون بـ "يجب" أو "لا يجب"؛ والاقتراح الذي ينال أصواتًا كافية يُرسل إلى فريق MOLA للمراجعة.\n\nلمسارات الرحالة والحكايات المحلية وأغنية المدينة انظر "مشاركات الرحالة" في القائمة.',
  'Tamamlandı': 'اكتمل',
  'Şebeke suyu için resmî bir açıklama bulamadık.':
      'لم نجد بيانًا رسميًا عن مياه الشبكة.',
  'Paylaşmak için Rotam\'a bu şehirden en az iki yer ekle.':
      'للمشاركة أضف إلى مساري مكانين على الأقل من هذه المدينة.',
  'Gezginlerin rotaları': 'مسارات الرحالة',
  'Rotamı paylaş': 'شارك مساري',
  'En çok oy alan rotalar öne çıkar. Rotanı başkası yürüdükçe sen puan kazanırsın.':
      'تتقدم المسارات الأكثر تصويتًا. كلما مشى غيرك مسارك كسبت نقاطًا.',
  'Rotalara şu an ulaşılamıyor.': 'لا يمكن الوصول إلى المسارات الآن.',
  'Bu şehirde henüz paylaşılan rota yok. İlk sen paylaş.':
      'لا توجد مسارات مشتركة في هذه المدينة بعد. كن أول من يشارك.',
  'Rotayı al': 'خذ المسار',
  '500 metre çevrendeki ve uğradığın yerler':
      'الأماكن ضمن 500 متر حولك والتي زرتها',
  'Şarkı açılamadı.': 'تعذّر فتح الأغنية.',
  'Telif bildirimi': 'بلاغ حقوق نشر',
  'Bildir': 'أبلغ',
  'Bildirimin alındı.': 'وصل بلاغك.',
  'Gönderilemedi.': 'تعذّر الإرسال.',
  'Teşekkürler. Şarkın incelendikten sonra oylamaya açılır.':
      'شكرًا. تُفتح أغنيتك للتصويت بعد مراجعتها.',
  'Şehrin şarkısı': 'أغنية المدينة',
  'Gezginlerin kendi şarkıları ya da kendi seslendirdikleri anonim eserler. En çok oy alan şehrin şarkısı olur.': 'أغانٍ كتبها الرحالة أو أعمال شعبية غنّوها بأنفسهم. الأغنية الأكثر تصويتًا تصبح أغنية المدينة.',
  'Henüz şarkı yok.': 'لا أغاني بعد.',
  'özgün': 'أصلية',
  'anonim, kendi seslendirmesi': 'شعبية، بصوته',
  'Oy ver': 'صوّت',
  'Telif bildir': 'أبلغ عن حقوق نشر',
  'Şarkını gönder': 'أرسل أغنيتك',
  'Dosya en çok 8 MB olabilir.': 'يجب ألا يتجاوز حجم الملف 8 ميغابايت.',
  'Adda uygunsuz bir söz var.': 'في الاسم كلمة غير لائقة.',
  'Bu hafta için sınır doldu.': 'بلغت حد هذا الأسبوع.',
  'Eserin adı': 'اسم العمل',
  'Görünecek ad': 'الاسم الظاهر',
  'Takma ad da olabilir.': 'يمكن أن يكون اسمًا مستعارًا.',
  'Kendi şarkım': 'أغنيتي',
  'Anonim bir eseri ben seslendirdim': 'غنّيت عملًا شعبيًا',
  'Dosya seç (mp3, m4a)': 'اختر ملفًا (mp3، m4a)',
  'Eser ve kayıt bana ait ya da eser anonim. Başkasının düzenlemesini, müziğini ya da kaydını kullanmadım.': 'العمل والتسجيل لي أو العمل شعبي. لم أستخدم توزيع أو موسيقى أو تسجيل شخص آخر.',
  'MOLA\'nın bu kaydı uygulamada ücretsiz ve süresiz yayınlamasına izin veriyorum. Telif şikâyeti gelirse kayıt kaldırılabilir.': 'أسمح لـ MOLA بنشر هذا التسجيل في التطبيق مجانًا وبلا مدة. قد يُزال التسجيل إذا وصلت شكوى حقوق نشر.',
  'anonim': 'شعبية',
  'Reddet': 'رفض',
  'Arkada müzik açık': 'الموسيقى في الخلفية تعمل',
  'Arkada müzik kapalı': 'الموسيقى في الخلفية متوقفة',
  'KADES: Kadın Destek Uygulaması. Yüklüyse uygulama açılır, değilse indirme sayfası.': 'KADES: تطبيق دعم المرأة. إن كان مثبتًا يُفتح التطبيق، وإلا صفحة التنزيل.',
  'KADES, Kadın Destek Uygulaması': 'KADES، تطبيق دعم المرأة',
  'Teşekkürler. 3 gezgin "Burayı biliyorum" deyince incelemeye gider.':
      'شكرًا. حين يقول 3 رحالة "أعرف هذا المكان" يذهب إلى المراجعة.',
  'Metinde uygunsuz bir söz var.': 'في النص كلمة غير لائقة.',
  'Bugün için sınır doldu.': 'بلغت حد اليوم.',
  'Kaydedilemedi.': 'تعذّر الحفظ.',
  'Yerel anlatımlar': 'حكايات محلية',
  'Kitaplarda yazmayan ama buranın insanlarının bildiği yerler. Bir yeri anlatırsan ve onaylanırsa 100 puan, doğruladığın yer onaylanırsa 20 puan kazanırsın.': 'أماكن لا تذكرها الكتب لكن يعرفها أهل المكان. إن وصفت مكانًا ووُوفق عليه تكسب 100 نقطة، وإن وُوفق على مكان أكّدته تكسب 20 نقطة.',
  'Henüz anlatılan bir yer yok.': 'لم يُوصف أي مكان بعد.',
  'Bulunduğun yeri anlat': 'صف المكان الذي أنت فيه',
  'Bir yeri anlatmak için o yerde olman gerekiyor.':
      'لوصف مكان يجب أن تكون فيه.',
  'İnceleniyor': 'قيد المراجعة',
  'Burayı biliyorum': 'أعرف هذا المكان',
  'Doğruladın': 'أكّدته',
  'Ne anlatılır?': 'ماذا يُوصف؟',
  'Konum şu anki yerinden alınır.': 'يُؤخذ الموقع من مكانك الحالي.',
  'Mikrofon izni verilmedi.': 'لم يُمنح إذن الميكروفون.',
  'Kayıt çok kısa oldu.': 'التسجيل قصير جدًا.',
  'Teşekkürler. Ses incelendikten sonra yerin sayfasında yayınlanır.':
      'شكرًا. يُنشر الصوت في صفحة المكان بعد مراجعته.',
  'Buranın hikâyesini ya da senin bildiğini anlat; en çok 2 dakika. Onaylanırsa 100 puan kazanırsın. Kendi adını, adresini ya da başka birinin bilgisini söyleme.': 'احكِ قصة هذا المكان أو ما تعرفه عنه؛ دقيقتان على الأكثر. إن وُوفق عليه تكسب 100 نقطة. لا تذكر اسمك أو عنوانك أو معلومات شخص آخر.',
  'Kaydı başlat': 'ابدأ التسجيل',
  'Yeniden kaydet': 'سجّل من جديد',
  'Ses benim. MOLA\'nın bu kaydı yerin sayfasında yayınlamasına izin veriyorum.':
      'الصوت صوتي. أسمح لـ MOLA بنشر هذا التسجيل في صفحة المكان.',
  'Gezginlerin sesinden': 'بأصوات الرحالة',
  'Bu yeri kendi sesinle anlat': 'احكِ عن هذا المكان بصوتك',
  'Ses açılamadı.': 'تعذّر فتح الصوت.',
  'Onayla': 'موافقة',
  'Akülü sandalye şarj noktası': 'نقطة شحن الكراسي الكهربائية',
  'Durak': 'محطة',
  '(OpenStreetMap)': '(OpenStreetMap)',
  'Hikâyesini dinliyorsun': 'تستمع إلى حكايته',
  'Basamaksız, düzgün zeminli bir yol': 'طريق بلا درجات وأرضيته مستوية',
  'basamaklar var': 'توجد درجات',
};

/// Değişken içeren metinler: {0}, {1}… Türkçe metindeki değerlerdir.
const Map<String, String> arapcaSablonlar = {
  '{0} dk': '{0} دقيقة',
  '{0} sa': '{0} ساعة',
  '{0} sa {1} dk': '{0} ساعة و{1} دقيقة',
  '{0}: yüzde {1} o zaman': '{0}: {1} بالمئة من الماضي',
  '{0} dakikalık tur': 'جولة {0} دقيقة',
  '{0} yer Rotam\'da; dönüş dahil yaklaşık {1} dk.':
      '{0} أماكن في مساري؛ نحو {1} دقيقة مع العودة.',
  '{0} filtre': '{0} مرشحات',
  'Şu an kapalı durak: {0}': 'محطة مغلقة الآن: {0}',
  '"{0}" rotasını paylaş': 'شارك مسار "{0}"',
  '"{0}" kaydedildi.': 'تم حفظ "{0}".',
  '"{0}" silindi.': 'تم حذف "{0}".',
  '"{0}" Rotalarım\'a eklendi ve Rotam oldu.':
      'أُضيف "{0}" إلى مساراتي وصار مساري.',
  'Hoş geldin. Bu şehirde seni {0} yer bekliyor.':
      'أهلًا بك. في هذه المدينة {0} مكانًا بانتظارك.',
  'Tekrar hoş geldin. Bu şehirde {0} yere uğradın.':
      'أهلًا بعودتك. زرت {0} مكانًا في هذه المدينة.',
  'Anlık not, {0}: {1}': 'ملاحظة حية، {0}: {1}',
  '{0}, yakında yeni not var': '{0}، توجد ملاحظات جديدة قريبة',
  '1 saat sonra {0} önünde buluşuyorsunuz.': 'تلتقون بعد ساعة عند {0}.',
  '{0} damga defterinde "{1}" seti tamamlandı: {2} puan.':
      'اكتملت مجموعة "{1}" في دفتر أختام {0}: {2} نقطة.',
  'Damga seti: {0}': 'مجموعة أختام: {0}',
  'Yılın MOLA\'sı: {0}': 'عامك مع MOLA: {0}',
  'En çok dolaştığın semt: {0}': 'أكثر حيّ تجولت فيه: {0}',
  'En sevdiğin tür: {0}': 'نوعك المفضل: {0}',
  'Yılın ilk durağı: {0}': 'أول محطة في العام: {0}',
  'Buluşma: {0}': 'اللقاء: {0}',
  'Rota: {0}': 'المسار: {0}',
  '{0} kişi katılıyor': '{0} ينضمون',
  '{0} oy · en az {1} gerekli · {2} gün kaldı':
      '{0} صوت · المطلوب {1} على الأقل · بقي {2} يوم',
  'Evet · {0}': 'نعم · {0}',
  'Hayır · {0}': 'لا · {0}',
  'Senin önerin · {0} evet, {1} hayır': 'اقتراحك · {0} نعم، {1} لا',
  'MOLA ekibi: {0}': 'فريق MOLA: {0}',
  '{0} · {1} onaylı katkı. {2} olmana {3} katkı kaldı.':
      '{0} · {1} مساهمة معتمدة. بقي {3} لتصبح {2}.',
  '{0} · {1} onaylı katkı. Yerel anlatım doğrulaman iki kişi sayılır.':
      '{0} · {1} مساهمة معتمدة. تأكيدك للحكايات المحلية يُحسب مرتين.',
  '{0} set tamamlandı. Uğradığın her yer bir damga.':
      'اكتملت {0} مجموعات. كل مكان تزوره ختم.',
  '{0} setin hepsini gör': 'اعرض كل المجموعات ({0})',
  '{0} damga defterim (MOLA)': 'دفتر أختامي في {0} (MOLA)',
  'Teşekkürler · {0}': 'شكرًا · {0}',
  'Paylaşımların için {0} gezgin teşekkür etti.':
      'شكرك {0} من المسافرين على مشاركاتك.',
  'Yolun çoğu aydınlatılmış sokaklardan geçiyor (%{0})':
      'معظم الطريق في شوارع مضاءة ({0}٪)',
  'Yolun %{0} kadarı aydınlatmasız olarak kayıtlı':
      'نحو {0}٪ من الطريق مسجل بلا إضاءة',
  'Yolun bir kısmında aydınlatma bilinmiyor; aydınlık kısım %{0}':
      'الإضاءة غير معروفة في جزء من الطريق؛ الجزء المضاء {0}٪',
  'Haritadaki {0} yer, en yakından uzağa.':
      '{0} مكانًا على الخريطة، من الأقرب إلى الأبعد.',
  'Ücret: {0}': 'الرسوم: {0}',
  'Saatler: {0}': 'الساعات: {0}',
  'Yol boyunca {0}': 'على طول الطريق: {0}',
  '{0} oturacak yer': '{0} أماكن للجلوس',
  '{0} tuvalet': '{0} دورات مياه',
  'Olmalı · {0}': 'نعم · {0}',
  'Olmamalı · {0}': 'لا · {0}',
  'Senin önerin · {0} olmalı, {1} olmamalı': 'اقتراحك · {0} نعم، {1} لا',
  'Bugün {0} kişi buradaydı': 'كان هنا اليوم {0} أشخاص',
  'O zaman · {0}': 'في ذلك الزمن · {0}',
  'Müzekart ile ücretsiz giriş ({0})': 'دخول مجاني ببطاقة المتاحف ({0})',
  'Müzekart geçerli ({0})': 'تُقبل بطاقة المتاحف ({0})',
  '{0} Yanında {1} var; önce parkta yürüyüp sonra burada dinlenebilirsin.':
      '{0} بجانبه {1}؛ تمشَّ في الحديقة أولًا ثم استرح هنا.',
  '{0}{1}: {2}. {3} dk ötede{4}. {5}': '{0}{1}: {2}. على بعد {3} دقيقة{4}. {5}',
  '{0}{1} dk ötede {2} var{3}. {4}': '{0}على بعد {1} دقيقة يوجد {2}{3}. {4}',
  '{0} {1} dk ötede {2} var{3}.{4}': '{0} على بعد {1} دقيقة يوجد {2}{3}.{4}',
  'Bugün bir yer seçmek yerine {0} yönüne yürü; {1} dakikada {2} MOLA yerinin önünden geçeceksin.': 'بدل اختيار مكان اليوم، امشِ باتجاه {0}؛ ستمر خلال {1} دقيقة بـ{2} من أماكن MOLA.',
  'Bugün bir yer seçmek yerine {0} doğru yürü; {1} dakikada {2} MOLA yerinin önünden geçeceksin.': 'بدل اختيار مكان اليوم، امشِ نحو {0}؛ ستمر خلال {1} دقيقة بـ{2} من أماكن MOLA.',
  // MOLA mührü, semt sayfaları, yeşil mola ve hatıra kartı.
  '{0} yerin {1} tanesi': '{1} من {0} أماكن',
  '{0} yerin hepsi tamam': 'اكتملت الأماكن الـ{0} كلها',
  '+{0} yer daha seni bekliyor': '+{0} أماكن أخرى بانتظارك',
  've {0} yer daha': 'و{0} أماكن أخرى',
  '{0}: henüz mühür yok': '{0}: لا ختم بعد',
  '{0}: altın mühür, hikâyesi yerinde dinlendi':
      '{0}: ختم ذهبي، استُمعت قصته في المكان',
  '{0}: mühür': '{0}: ختم',
  'yanında {0}': 'بجانب {0}',
  ' Yanında {0} da var.': ' وبجانبه {0} أيضًا.',
  'Bugün MOLA ile {0} km yürüdüm.': 'مشيت اليوم {0} كم مع MOLA.',
  'Bugün MOLA ile {0} km yürüdüm ve {1} yer keşfettim.':
      'مشيت اليوم {0} كم مع MOLA واكتشفت {1} أماكن.',
  'Son giriş {0}, {1} dk kaldı': 'آخر دخول {0}، بقي {1} دقيقة',
  '{0} dk sonra kapanıyor': 'يغلق بعد {0} دقيقة',
  'Girişler bitti · kapanış {0}': 'انتهى الدخول · يغلق {0}',
  'Gerçek dünyaya geri dön ve keşfetmeye başla. Çevrende {0} MOLA yeri seni bekliyor.':
      'عد إلى العالم الحقيقي وابدأ الاستكشاف. {0} من أماكن MOLA تنتظرك حولك.',
  '{0} yanındasın': 'أنت بجانب {0}',
  'Varmak üzeresin: {0}': 'أوشكت على الوصول: {0}',
  '{0} genelde sana uyar, yine de sor': '{0} يناسبك عادةً، لكن اسأل مع ذلك',
  '{0} civarı': 'نحو {0}',
  '{0}-{1} arası': 'بين {0} و{1}',
  'Güneş çok güçlü (UV {0}). Şapka, güneş gözlüğü ve güneş kremi; öğle saatlerinde gölgeyi seç.': 'الشمس قوية جدًا (UV {0}). قبعة ونظارة شمسية وواقٍ من الشمس؛ اختر الظل وقت الظهيرة.',
  'Güneş orta-güçlü (UV {0}). Şapka ve güneş kremi iyi olur.':
      'الشمس متوسطة القوة (UV {0}). القبعة والواقي من الشمس فكرة جيدة.',
  '{0} yağmur bekleniyor, en yüksek olasılık %{1} ({2}). Şemsiye al.':
      'يُتوقع مطر {0}، وأعلى احتمال {1}% ({2}). خذ مظلة.',
  'Hissedilen sıcaklık {0}-{1}°C. Bugün hava gezmeye çok uygun.':
      'الحرارة المحسوسة {0}-{1}°م. الطقس اليوم مناسب جدًا للتجول.',
  'Hava çok sıcak: hissedilen {0}°C': 'الطقس حار جدًا: المحسوسة {0}°م',
  'Hava soğuk: hissedilen {0}°C': 'الطقس بارد: المحسوسة {0}°م',
  '{0} dk ötede {1}, {2}. Biraz dinlenmek sana iyi gelecektir.':
      'على بعد {0} دقيقة {1}، {2}. استراحة قصيرة ستفيدك.',
  'hissedilen {0}°C': 'المحسوسة {0}°م',
  'yağış olasılığı %{0}': 'احتمال الهطول {0}%',
  'rüzgâr {0} km/sa': 'الرياح {0} كم/س',
  '{0} metre sonra {1}': 'بعد {0} متر {1}',
  '{0} dakikadır': 'منذ {0} دقيقة',
  '{0} saattir': 'منذ {0} ساعة',
  '{0} saat {1} dakikadır': 'منذ {0} ساعة و{1} دقيقة',
  '{0} buradasın': 'أنت هنا {0}',
  '{0} Kalkıp 10 dakika yürürsen puan kazanırsın.':
      '{0} إذا قمت ومشيت 10 دقائق تكسب نقاطًا.',
  ', yakınında {0} yer daha': '، وقربه {0} أماكن أخرى',
  '{0} {1} dk ötede {2} var{3}. {4}': '{0} على بعد {1} دقيقة يوجد {2}{3}. {4}',
  '{0} {1} dk ötede {2} var{3}.': '{0} على بعد {1} دقيقة يوجد {2}{3}.',
  '{0} dk yürüme': '{0} دقيقة مشيًا',
  'yaklaşık {0} dk gezilir': 'تستغرق زيارته نحو {0} دقيقة',
  'Listendeki {0} ve {1} yer daha seni bekliyor.':
      '{0} و{1} أماكن أخرى من قائمتك تنتظرك.',
  'Gitmek istediğin {0} yer, sevdiğin {1} yer seni bekliyor.':
      '{0} أماكن تريد زيارتها و{1} أماكن تحبها بانتظارك.',
  '{0} · {1} yer': '{0} · {1} أماكن',
  '{0} ve {1} yer daha seni bekliyor.': '{0} و{1} أماكن أخرى تنتظرك.',
  '{0} seni bekliyor.': '{0} بانتظارك.',
  'Uzun zamandır uğramadın. {0} {1} ötende.':
      'لم تزره منذ مدة طويلة. {0} على بعد {1} منك.',
  'MOLA {0}/10': 'MOLA {0}/10',
  'MOLA kültür puanı 10 üzerinden {0}': 'تقييم MOLA الثقافي {0} من 10',
  'Genelde {0} içerir': 'يحتوي عادةً على {0}',
  'Bazen {0} içerir': 'قد يحتوي أحيانًا على {0}',
  'puan · {0} yürüdün': 'نقطة · مشيت {0}',
  'Uğradığın her yeni yer {0} puan': '{0} نقطة لكل مكان جديد تزوره',
  'Uzun oturuştan sonra kalkıp 10 dakika yürüyünce {0} puan; 2. ve 3. saatte {1}': '{0} نقطة عندما تقوم وتمشي 10 دقائق بعد جلوس طويل؛ و{1} في الساعتين الثانية والثالثة',
  'Haberden sonraki 10 dakikada kalkarsan {0} puan daha':
      '{0} نقطة إضافية إذا قمت خلال 10 دقائق من التنبيه',
  'Önerilen yeri seçip orada gezince {0} puan':
      '{0} نقطة عندما تختار المكان المقترح وتتجول فيه',
  'İsteğe bağlı. Yalnız bu telefonda kalır; boş bırakırsan {0} kg sayarım.':
      'اختياري. يبقى على هذا الهاتف فقط؛ إذا تركته فارغًا أحسبه {0} كغ.',
  'Bugün {0} yürüdün, yaklaşık {1} kalori yaktın.':
      'مشيت اليوم {0}، وحرقت نحو {1} سعرة حرارية.',
  'Tahmindir. Kaynak: {0}.': 'تقدير. المصدر: {0}.',
  'Kilo: {0} kg · değiştir': 'الوزن: {0} كغ · تغيير',
  'Bu haftanın hedefi tamam: {0} gün': 'اكتمل هدف هذا الأسبوع: {0} أيام',
  'Bu hafta {0}/{1} gün': 'هذا الأسبوع {0}/{1} أيام',
  '{0} · {1} dk yürüme': '{0} · {1} دقيقة مشيًا',
  'Saatler: {0}, {1}': 'الساعات: {0}، {1}',
  'Yaklaşık {0} dk gezilir (tahmini)': 'تستغرق زيارته نحو {0} دقيقة (تقديري)',
  'Yaklaşık {0} dk gezilir': 'تستغرق زيارته نحو {0} دقيقة',
  'Kalkıp yürüdün: {0} puan kazandın.': 'قمت ومشيت: كسبت {0} نقطة.',
  'Hemen kalktığın için {0} puan daha.': '{0} نقطة إضافية لأنك قمت فورًا.',
  '{0} keşfedildi: {1} puan kazandın.': 'اكتشفت {0}: كسبت {1} نقطة.',
  '{0} Sıradaki: {1}, {2} dk ötede.': '{0} التالي: {1}، على بعد {2} دقيقة.',
  'Tahmin: Open-Meteo. Eşikler: {0}': 'التوقعات: Open-Meteo. العتبات: {0}',
  'Birini seçip orada biraz gezersen {0} puan kazanırsın.':
      'إذا اخترت واحدًا وتجولت فيه قليلًا تكسب {0} نقطة.',
  '{0} dk yürüme · {1}': '{0} دقيقة مشيًا · {1}',
  '{0}: rotanı tamamladın. Afiyetle, keyifle.': '{0}: أكملت مسارك. هنيئًا لك.',
  '{0} tamam. Sıradaki durak: {1}.': 'انتهى {0}. المحطة التالية: {1}.',
  'Varmak üzeresin: {0}. {1}': 'أوشكت على الوصول: {0}. {1}',
  'Konumun aranıyor; şimdilik {0} yerleri gösteriliyor.':
      'جارٍ تحديد موقعك؛ تُعرض حاليًا أماكن {0}.',
  'Telefonunun konumu kapalı; {0} yerleri gösteriliyor.':
      'خدمة الموقع في هاتفك مغلقة؛ تُعرض أماكن {0}.',
  'MOLA\'nın konum izni yok; {0} yerleri gösteriliyor.':
      'لا يملك MOLA إذن الموقع؛ تُعرض أماكن {0}.',
  'Konumun alınamadı; {0} yerleri gösteriliyor.':
      'تعذر الحصول على موقعك؛ تُعرض أماكن {0}.',
  '{0} yanındasın. Hikâyesini dinlemek ister misin?':
      'أنت بجانب {0}. هل تريد الاستماع إلى قصته؟',
  '{0} durak. Sıralamak için basılı tutup sürükle.':
      '{0} محطات. اضغط مطولًا واسحب لإعادة الترتيب.',
  'Burada {0} yer var': 'يوجد هنا {0} أماكن',
  'MOLA yeri · {0}': 'مكان MOLA · {0}',
  'Rotam · {0}': 'مساري · {0}',
  '{0} çevrende şimdilik bir yer yok. Mesafeyi açabilirsin.':
      'لا يوجد حاليًا مكان ضمن {0} حولك. يمكنك توسيع المسافة.',
  '{0} yerlerine uzaktan bakıyorsun. Konum düğmesi seni kendi çevrene döndürür.':
      'أنت تتصفح أماكن {0} عن بعد. زر الموقع يعيدك إلى ما حولك.',
  'Rotam · durak {0}/{1}': 'مساري · المحطة {0}/{1}',
  'Hava {0} derece hissediliyor. Yürüyüş {1}, bisiklet {2}, keşif {3}.':
      'الحرارة المحسوسة {0} درجة. المشي {1}، الدراجة {2}، الاستكشاف {3}.',
  '{0} uzakta': 'على بعد {0}',
  'yanında {0} yer daha': 'وبجانبه {0} أماكن أخرى',
  'yaklaşık {0} dk': 'نحو {0} دقيقة',
  'yaklaşık {0} sa': 'نحو {0} ساعة',
  'yaklaşık {0} sa {1} dk': 'نحو {0} ساعة و{1} دقيقة',
  'Rotam\'daki {0} durak bu rotanın duraklarıyla değişecek.':
      'ستُستبدل المحطات الـ{0} في مساري بمحطات هذا المسار.',
  '{0} yerden {1} tanesine uğradın': 'زرت {1} من {0} أماكن',
  '{0} durak · {1} yürüyüş · {2}': '{0} محطات · {1} مشي · {2}',
  '{0} durak · {1} yürüyüş, gezmelerle birlikte {2}':
      '{0} محطات · {1} مشي، {2} مع الزيارات',
  '{0} duraktan {1} tanesine uğradın.': 'زرت {1} من {0} محطات.',
  'İndiriliyor… %{0}': 'جارٍ التنزيل… {0}%',
  'Harita telefonda ({0}). İnternet olmadan da açılır.':
      'الخريطة على الهاتف ({0}). تفتح دون إنترنت أيضًا.',
  ' · {0} hikâyeyi yerinde dinledin': ' · استمعت إلى {0} قصص في أماكنها',
  'Kaynak: {0}': 'المصدر: {0}',
  '{0} yönünde ilerle': 'تقدم باتجاه {0}',
  '{0} · {1} kaldı': '{0} · بقي {1}',
  '{0} · yaklaşık {1} dk {2}': '{0} · نحو {1} دقيقة {2}',
  'Kuş uçuşu {0} · yürümek için uzun bir yol':
      '{0} في خط مستقيم · طريق طويل للمشي',
  'Kuş uçuşu {0} · yaklaşık {1} dk yürüme':
      '{0} في خط مستقيم · نحو {1} دقيقة مشيًا',
  'Yol üstünde {0} MOLA yeri var:': 'يوجد {0} من أماكن MOLA على الطريق:',
  'Bu yol {0} için uzun. Daha hızlı:': 'هذا الطريق طويل لـ{0}. أسرع:',
  'kuş uçuşu {0}': '{0} في خط مستقيم',
  '{0} puan': '{0} نقطة',
  'Bildirimlerin ({0})': 'بلاغاتك ({0})',
  '{0} yürüyorsun': 'تمشي منذ {0}',
  '{0} burada. Gerçek dünyaya dön ve keşfetmeye başla.':
      '{0} هنا. عد إلى العالم الحقيقي وابدأ الاستكشاف.',
  '{0} km yürüdün': 'مشيت {0} كم',
  '{0} yer keşfettin': 'اكتشفت {0} أماكن',
  '{0} puan kazandın': 'كسبت {0} نقطة',
  'Bu hafta {0}/{1} gün.': 'هذا الأسبوع {0}/{1} أيام.',
  'Bugün {0}. {1}': 'اليوم {0}. {1}',
  'Önerilen yürüyüş: {0}': 'المشي المقترح: {0}',
  'Keşif: {0}': 'الاستكشاف: {0}',
  '{0} yerin {1} tanesini gezdin{2}': 'زرت {1} من {0} أماكن{2}',
  'Şehrin nabzı · {0}': 'نبض المدينة · {0}',
  '{0} dk önce': 'قبل {0} دقيقة',
  '{0} sa önce': 'قبل {0} ساعة',
  '{0} gün önce': 'قبل {0} يوم',
  'Teşekkür {0}': 'شكرًا {0}',
  'Senin notun · {0} teşekkür': 'ملاحظتك · {0} شكر',
  '{0} / {1} set': '{0} / {1} مجموعة',
  'Çevrimdışı harita telefonda · {0}': 'الخريطة بلا إنترنت على الهاتف · {0}',
  'Keşfin: {0} yerden {1} tanesine uğradın': 'استكشافك: زرت {1} من {0} مكانًا',
  // Gemini raporu sonrası eklenenler (28 Aralık).
  'Bu hafta {0} molanın hiçbiri daha iyi gelmedi':
      'هذا الأسبوع لم تكن أي من استراحاتك الـ{0} أفضل',
  'Bugün {0} molan iyi geldi.': 'كانت {0} من استراحاتك اليوم مفيدة.',
  'Eklenen fotoğraf {0}': 'الصورة المضافة {0}',
  'Ziyaretçiler ({0} kişi)': 'الزوار ({0} شخص)',
  'Dinleniyor: {0}': 'يُستمع إليه: {0}',
  'Duraklatıldı: {0}': 'متوقف مؤقتًا: {0}',
  '{0}: bu mola nasıl geldi?': '{0}: كيف كانت هذه الاستراحة؟',
  'Bazen {0} içerir, mutlaka sor': 'يحتوي أحيانًا على {0}، اسأل دائمًا',
  'Açık · kapanış {0}': 'مفتوح · يغلق {0}',
  '{0} · {1} dk': '{0} · {1} د',
  '~{0} dk gezi': '~{0} د زيارة',
  'Bu bir deneme ödülü; test döneminde bir işletmede karşılığı yok. {0} puan bakiyenden düşer, kazandığın toplam puan değişmez.': 'هذه جائزة تجريبية؛ ليس لها مقابل في أي متجر خلال فترة التجربة. تُخصم {0} نقطة من رصيدك، ولا يتغير مجموع النقاط التي كسبتها.',
  '{0} puan harcanabilir': '{0} نقطة قابلة للصرف',
  '{0} durak · {1}': '{0} محطات · {1}',
  '{0}: {1} damgadan {2}': '{0}: {2} من {1} أختام',
  'Puan, TÜİK nüfusuna göre bank, tuvalet, içme suyu, çeşme, park ve engelli otoparkı sayısından çıkar. Sayılar OpenStreetMap\'te kayıtlı olanlardır ({0}); kaydı eksik ilçe olduğundan düşük görünebilir. Suç verisi kullanılmaz.': 'تُحسب الدرجة من عدد المقاعد ودورات المياه ومياه الشرب والنوافير والحدائق ومواقف ذوي الإعاقة نسبةً إلى عدد السكان حسب هيئة الإحصاء التركية. الأعداد هي المسجلة في OpenStreetMap ({0})؛ وقد تبدو منخفضة لأن بعض الأحياء غير مسجلة كاملة. لا تُستخدم بيانات الجريمة.',
  '{0} durak · {1} · {2} kişi yürüdü': '{0} محطات · {1} · مشى {2} شخص',
  '"{0}" başkasına ait bir eser ya da kayıt mı? Bildirimin incelenir; iki bildirimde şarkı inceleme bitene kadar gizlenir.': 'هل "{0}" عمل أو تسجيل يخص شخصًا آخر؟ سيُراجع بلاغك؛ وبعد بلاغين تُخفى الأغنية حتى تنتهي المراجعة.',
  ' · {0} telif bildirimiyle gizlendi': ' · أُخفيت ببلاغات حقوق نشر عددها {0}',
  'Adsız hesap numaran: {0}': 'رقم حسابك المجهول: {0}',
  'Doğrulama: {0}/{1}': 'التأكيد: {0}/{1}',
  '{0}: kendi sesinle anlat': '{0}: احكِ بصوتك',
  'Anlatım {0}': 'حكاية {0}',
  'Yeri: {0}': 'المكان: {0}',
  'Sorumlu kurum: {0}': 'الجهة المسؤولة: {0}',
  '{0} km yürüdüm': 'مشيت {0} كم',
  '{0} yer keşfettim': 'اكتشفت {0} مكانًا',
  'En çok dolaştığım semt: {0}': 'الحي الذي تجولت فيه أكثر: {0}',
  'İlk durağım: {0}': 'محطتي الأولى: {0}',
  '{0}: {1} içerebilir, mutlaka sor': '{0}: قد يحتوي على {1}، اسأل دائمًا',
  'MOLA ile {0} yerine gidiyorum. Tahmini varışım {1}.':
      'أنا في طريقي إلى {0} مع MOLA. وقت وصولي المتوقع {1}.',
  'Şu an buradayım: {0}': 'أنا هنا الآن: {0}',
  'Gideceğim yer: {0}': 'المكان الذي سأذهب إليه: {0}',
  '{0} m Arnavut kaldırımı': '{0} م من الحجارة المرصوفة',
  '{0} m toprak ya da bozuk zemin': '{0} م تراب أو أرضية وعرة',
  '{0} dik yokuş (en dik yerde %{1})': '{0} منحدر شديد (أشد ميل %{1})',
  'toplam {0} m tırmanış': 'صعود إجمالي {0} م',
  'Hafif yokuş · {0}': 'منحدر خفيف · {0}',
};

/// Yer özetleri: İngilizce özet → Arapça. Aynı özeti taşıyan bütün yerler
/// (ör. "Mosque.") tek satırla çevrilir.
const Map<String, String> arapcaOzetler = {
  'A museum with a full-size copy of the Pink House in Thessaloniki where Atatürk was born.': 'متحف يضم نسخة مطابقة للبيت الوردي في سالونيك حيث ولد أتاتورك.',
  'A full-size copy in Büyükçekmece of Turkey\'s first parliament building in Ankara.': 'نسخة مطابقة في بويوك تشكمجه لمبنى أول برلمان تركي في أنقرة.',
  'A three-sided cut-stone fountain built by Mimar Sinan together with the bridge in 1566.': 'سبيل من الحجر المنحوت بثلاث واجهات، بناه معمار سنان مع الجسر سنة 1566.',
  'A park at the foot of Mimar Sinan\'s bridge, between the lake and the sea.': 'حديقة عند جسر معمار سنان، بين البحيرة والبحر.',
  'Nearly 1,500 preserved sea creatures collected over half a century by the fisherman Kenan Balcı.': 'نحو 1500 كائن بحري محنّط جمعها الصياد كنعان بالجي في نصف قرن.',
  'A small museum that brings together objects from days gone by.': 'متحف صغير يجمع مقتنيات من أيام زمان.',
  'Statues of famous people and buildings, all made of chocolate.': 'تماثيل لشخصيات ومبانٍ مشهورة، كلها من الشوكولاتة.',
  'A three-storey museum house built around the belongings of families who came to Silivri in the 1923 population exchange.': 'بيت متحف من ثلاثة طوابق يعرض مقتنيات عائلات وصلت إلى سيليفري في التبادل السكاني سنة 1923.',
  'Cameras, film equipment and photographs of old Turkish cinema in a historic mansion.': 'كاميرات ومعدات تصوير وصور من السينما التركية القديمة في قصر تاريخي.',
  'A stone bridge by Mimar Sinan dated 1568, with 32 arches and 333 metres long.': 'جسر حجري لمعمار سنان من سنة 1568، له 32 قوسًا وطوله 333 مترًا.',
  'A house furnished in memory of Atatürk on the Ambarlı shore, with a small model of the first parliament.': 'بيت مفروش في ذكرى أتاتورك على ساحل أمبارلي، ومعه مجسم صغير لأول برلمان.',
  'A municipal culture centre near the seafront.': 'مركز ثقافي بلدي قريب من الكورنيش.',
  'The district\'s stage, with a 700-seat theatre and a library of 55,000 books.': 'مسرح المنطقة، بقاعة من 700 مقعد ومكتبة فيها 55 ألف كتاب.',
  'A culture centre in central Avcılar named after the musician Barış Manço.': 'مركز ثقافي في وسط أوجلار يحمل اسم الموسيقي باريش مانتشو.',
  'A culture centre in Esenyurt named after the poet Nâzım Hikmet.': 'مركز ثقافي في أسنيورت يحمل اسم الشاعر ناظم حكمت.',
  'The fish market where Istanbul\'s catch comes ashore, open day and night.': 'سوق السمك الذي يصل إليه صيد إسطنبول، مفتوح ليلًا ونهارًا.',
  'A municipal café right by the sea on the promenade.': 'مقهى بلدي على البحر مباشرة على الكورنيش.',
  'A municipal tea garden facing the sea on the promenade.': 'حديقة شاي بلدية مقابل البحر على الكورنيش.',
  'A seaside municipal café in Celaliye looking over the Sea of Marmara.': 'مقهى بلدي على شاطئ جلالية يطل على بحر مرمرة.',
  'A municipal café among the pines in Celaliye.': 'مقهى بلدي بين أشجار الصنوبر في جلالية.',
  'A municipal café at the water\'s edge by the Mimarsinan pier.': 'مقهى بلدي على حافة الماء قرب رصيف معمار سنان.',
  'A municipal café in Sinanoba named after the musician and writer Zülfü Livaneli.': 'مقهى بلدي في سنان أوبا يحمل اسم الفنان والكاتب زولفو ليفانلي.',
  'An Istanbul Municipality restaurant among trees on the Avcılar shore, with a sea view.': 'مطعم لبلدية إسطنبول بين الأشجار على ساحل أوجلار، بإطلالة على البحر.',
  'An Istanbul Municipality café at the edge of Yakuplu City Forest.': 'مقهى لبلدية إسطنبول عند غابة ياكوبلو الحضرية.',
  'A fish restaurant that began in 1947 in a wooden hut on the Mimarsinan shore.': 'مطعم سمك بدأ سنة 1947 في كوخ خشبي على ساحل معمار سنان.',
  'The town shop of a family that has made Silivri yoghurt since 1940.': 'متجر عائلة تصنع لبن سيليفري منذ سنة 1940.',
  'A köfte house that Osman Yılmazkaya started from a street cart in the 1970s.': 'مطعم كفتة بدأه عثمان يلماز قايا من عربة في الشارع في السبعينيات.',
  'A Büyükçekmece shop that has sold nothing but köfte in bread since 1992.': 'محل في بويوك تشكمجة لا يبيع إلا الكفتة داخل الخبز منذ سنة 1992.',
  'A shop in the Silivri market that has grilled Tekirdağ köfte since 1984.': 'محل في سوق سيليفري يشوي كفتة تكيرداغ منذ سنة 1984.',
  'One of the two old tradesmen\'s restaurants on Silivri\'s market square.': 'أحد مطعمين قديمين للحرفيين في ساحة سوق سيليفري.',
  'The old restaurant next to Uluşar in the Silivri market, with many regulars.': 'المطعم القديم المجاور لأولوشار في سوق سيليفري، وله زبائن دائمون كثيرون.',
  'The seafront walk of Büyükçekmece for walks and events beside the sea.': 'ممشى بويوك تشكمجه البحري الممتد بجانب البحر.',
  'Do not enter, danger to life: Türkiye\'s deepest known cave at 1,429 metres. A caver died here in 2001.': 'لا تدخل، خطر على الحياة: أعمق كهف معروف في تركيا بعمق 1429 مترًا. توفي هنا مستكشف كهوف عام 2001.',
  'Do not enter, danger to life: a 1,196-metre-deep sinkhole that only equipped cavers can descend.': 'لا تدخل، خطر على الحياة: هوة عمقها 1196 مترًا لا ينزلها إلا مستكشفو كهوف مجهزون.',
  'A butcher-grill in the side street facing the castle, cooking külbastı and kıyma since 1985.':
      'جزار ومشواة في الزقاق المقابل للقلعة، يطهو الكولباستي والكيما منذ 1985.',
  'A kebab house on the north side of the castle, open since 1996.':
      'مطعم كباب على الجانب الشمالي من القلعة، مفتوح منذ 1996.',
  'A baklava shop on Atatürk Boulevard, run by the fourth generation.':
      'محل بقلاوة في شارع أتاتورك، يديره الجيل الرابع.',
  'A baklava shop founded by Ali Boztoprak in 1920; Atatürk gave him his handkerchief.':
      'محل بقلاوة أسسه علي بوزتوبراك عام 1920، وأهداه أتاتورك منديله.',
  'The mansion where Atatürk stayed eleven days with Latife Hanım in 1925.':
      'القصر الذي أقام فيه أتاتورك أحد عشر يومًا مع لطيفة هانم عام 1925.',
  'Park.': 'حديقة.',
  'A city theatre stage.': 'مسرح المدينة.',
  'Arts centre.': 'مركز فني.',
  'Congress and arts centre.': 'مركز مؤتمرات وفنون.',
  'Ruin.': 'أطلال.',
  'Tomb.': 'ضريح.',
  'Grove.': 'غابة.',
  'Stage.': 'مسرح.',
  'Bazaar.': 'سوق.',
  'Bridge.': 'جسر.',
  'Castle.': 'قلعة.',
  'Church.': 'كنيسة.',
  'Mosque.': 'مسجد.',
  'Museum.': 'متحف.',
  'Mansion.': 'قصر.',
  'Aqueduct.': 'قناة مياه.',
  'Fountain.': 'سبيل ماء.',
  'Monument.': 'نصب تذكاري.',
  'City gate.': 'بوابة المدينة.',
  'City wall.': 'سور المدينة.',
  'Synagogue.': 'كنيس.',
  'Viewpoint.': 'نقطة مشاهدة.',
  'Nature area.': 'منطقة طبيعية.',
  'Market place.': 'ساحة سوق.',
  'Fortification.': 'تحصين.',
  'Historic site.': 'موقع تاريخي.',
  'Cultural centre.': 'مركز ثقافي.',
  'Place of worship.': 'دار عبادة.',
  'Historic building.': 'مبنى تاريخي.',
  'A 20th-century han.': 'خان من القرن العشرين.',
  'Archaeological site.': 'موقع أثري.',
  'A park dating from 2023.': 'حديقة يعود إلى عام 2023.',
  'A church dating from 473.': 'كنيسة يعود إلى عام 473.',
  'A church dating from 559.': 'كنيسة يعود إلى عام 559.',
  'A castle dating from 1393.': 'قلعة يعود إلى عام 1393.',
  'A church dating from 1281.': 'كنيسة يعود إلى عام 1281.',
  'A church dating from 1334.': 'كنيسة يعود إلى عام 1334.',
  'A church dating from 1569.': 'كنيسة يعود إلى عام 1569.',
  'A church dating from 1811.': 'كنيسة يعود إلى عام 1811.',
  'A church dating from 1836.': 'كنيسة يعود إلى عام 1836.',
  'A church dating from 1846.': 'كنيسة يعود إلى عام 1846.',
  'A church dating from 1851.': 'كنيسة يعود إلى عام 1851.',
  'A church dating from 1858.': 'كنيسة يعود إلى عام 1858.',
  'A church dating from 1861.': 'كنيسة يعود إلى عام 1861.',
  'A church dating from 1880.': 'كنيسة يعود إلى عام 1880.',
  'A church dating from 1962.': 'كنيسة يعود إلى عام 1962.',
  'A mosque dating from 1059.': 'مسجد يعود إلى عام 1059.',
  'A mosque dating from 1450.': 'مسجد يعود إلى عام 1450.',
  'A mosque dating from 1452.': 'مسجد يعود إلى عام 1452.',
  'A mosque dating from 1586.': 'مسجد يعود إلى عام 1586.',
  'A mosque dating from 1650.': 'مسجد يعود إلى عام 1650.',
  'A mosque dating from 1652.': 'مسجد يعود إلى عام 1652.',
  'A mosque dating from 1745.': 'مسجد يعود إلى عام 1745.',
  'A mosque dating from 1769.': 'مسجد يعود إلى عام 1769.',
  'A mosque dating from 1855.': 'مسجد يعود إلى عام 1855.',
  'A mosque dating from 1898.': 'مسجد يعود إلى عام 1898.',
  'A mosque dating from 1917.': 'مسجد يعود إلى عام 1917.',
  'A mosque dating from 2015.': 'مسجد يعود إلى عام 2015.',
  'A mosque dating from 2019.': 'مسجد يعود إلى عام 2019.',
  'A mosque dating from 2024.': 'مسجد يعود إلى عام 2024.',
  'A city gate dating from 450.': 'بوابة المدينة يعود إلى عام 450.',
  'A fountain dating from 1728.': 'سبيل ماء يعود إلى عام 1728.',
  'A fountain dating from 1844.': 'سبيل ماء يعود إلى عام 1844.',
  'A fountain dating from 1898.': 'سبيل ماء يعود إلى عام 1898.',
  'A monument dating from 1092.': 'نصب تذكاري يعود إلى عام 1092.',
  'A city gate dating from 1478.': 'بوابة المدينة يعود إلى عام 1478.',
  'A nature area dating from 2013.': 'منطقة طبيعية يعود إلى عام 2013.',
  'Bridge. Architect: Mimar Sinan.': 'جسر. المعماري: Mimar Sinan.',
  'Mosque. Architect: Mimar Sinan.': 'مسجد. المعماري: Mimar Sinan.',
  'A historic site dating from 1921.': 'موقع تاريخي يعود إلى عام 1921.',
  'Aqueduct. Architect: Mimar Sinan.': 'قناة مياه. المعماري: Mimar Sinan.',
  'A pide restaurant open since 1966.': 'مطعم بيدا مفتوح منذ عام 1966.',
  'A historic building dating from 1450.': 'مبنى تاريخي يعود إلى عام 1450.',
  'A historic building dating from 1610.': 'مبنى تاريخي يعود إلى عام 1610.',
  'A historic building dating from 1856.': 'مبنى تاريخي يعود إلى عام 1856.',
  'A historic building dating from 1897.': 'مبنى تاريخي يعود إلى عام 1897.',
  'A archaeological site dating from 150.': 'موقع أثري يعود إلى عام 150.',
  'A wine house in Moda, open since 1914.':
      'حانة نبيذ في مودا، مفتوحة منذ عام 1914.',
  'A tea garden; an open-air place to rest.':
      'حديقة شاي؛ مكان في الهواء الطلق للاستراحة.',
  'A bakery in Kireçburnu, baking since 1957.':
      'مخبز في كيرتشبورنو يخبز منذ عام 1957.',
  'A neighbourhood patisserie open since 1974.':
      'حلواني حي مفتوح منذ عام 1974.',
  'Atatürk\'s summer pavilion built over the sea.':
      'جناح أتاتورك الصيفي المبني فوق البحر.',
  'A costume museum in a mansion in Büyükçekmece.':
      'متحف أزياء في قصر في بيوك تشكمجة.',
  'A tomb shrine dedicated to Hızır, in Toroslar.':
      'مقام مُكرَّس للخضر في طوروسلار.',
  'Historic building. Architect: Ahmed Kemaleddin.':
      'مبنى تاريخي. المعماري: Ahmed Kemaleddin.',
  'A large two-minaret mosque north of Atatürk Park.':
      'مسجد كبير بمئذنتين شمال حديقة أتاتورك.',
  'A historic library next to an 18th-century masjid.':
      'مكتبة تاريخية بجانب مسجد صغير من القرن الثامن عشر.',
  'A tower dating from 1348.': 'برج يعود إلى عام 1348.',
  'The Valide Sultan Mosque in Eminönü, begun in 1597.':
      'مسجد السلطانة الوالدة في أمينونو، بدأ بناؤه عام 1597.',
  'A aqueduct dating from 1564. Architect: Mimar Sinan.':
      'قناة مياه يعود إلى عام 1564. المعماري: Mimar Sinan.',
  'A restaurant dating from 1901, known for its turquoise-tiled rooms above the Spice Bazaar.': 'مطعم يعود إلى عام 1901، معروف بقاعاته المكسوّة بالقاشاني الفيروزي فوق السوق المصرية.',
  'A restaurant in Üsküdar run by the same family since 1933, known for its slow-cooked dishes.': 'مطعم في أسكودار تديره العائلة نفسها منذ عام 1933، معروف بأطباقه المطهوّة ببطء.',
  'A restaurant in Kadıköy Market cooking Ottoman dishes since 1919.':
      'مطعم في سوق قاضي كوي يطهو الأطباق العثمانية منذ عام 1919.',
  'A restaurant opened in 1888 with the permission of Abdülhamid II, in Beyoğlu since 1958.': 'مطعم افتُتح عام 1888 بإذن من السلطان عبد الحميد الثاني، وهو في بيوغلو منذ عام 1958.',
  'A shop on Divanyolu making köfte and bean salad since 1920.':
      'محل في شارع الديوان يقدّم الكفتة وسلطة الفاصولياء منذ عام 1920.',
  'A köfte shop opened in Sirkeci in 1893 by Mehmet Saltuk, who came from Plovdiv.': 'محل كفتة في سيركجي افتتحه عام 1893 محمد سالتوك القادم من فيليبه (بلوفديف).',
  'A restaurant cooking white beans opposite the Süleymaniye Mosque since 1924.':
      'مطعم يطهو الفاصولياء البيضاء مقابل جامع السليمانية منذ عام 1924.',
  'A family restaurant in Kadınlar Pazarı serving Siirt-style büryan, with roots going back to 1892.': 'مطعم عائلي في سوق النساء يقدّم البوريان على طريقة سعرد، وتعود جذوره إلى عام 1892.',
  'The Kadıköy shop, opened in 1945, of a family that has made sweets since 1807.':
      'محل قاضي كوي، المفتوح عام 1945، لعائلة تصنع الحلوى منذ عام 1807.',
  'A confectioner opened in 1777, still in its original place.':
      'محل سكاكر افتُتح عام 1777 وما زال في مكانه الأول.',
  'A shop making sweets in Beyoğlu\'s Fish Market since 1926.':
      'محل يصنع السكاكر في سوق السمك في بيوغلو منذ عام 1926.',
  'A small family shop in Bebek making marzipan since 1904.':
      'محل عائلي صغير في بيبك يصنع عجينة اللوز منذ عام 1904.',
  'The Kadıköy patisserie of Baylan, a name from 1923; opened in 1961 and known for its Coupe Grillée.': 'محل حلويات بايلان في قاضي كوي، الاسم الذي يعود إلى عام 1923؛ افتُتح عام 1961 ويشتهر بحلوى كوب غرييه.',
  'A Beyoğlu patisserie known for its profiteroles since 1944.':
      'محل حلويات في بيوغلو معروف بالبروفيترول منذ عام 1944.',
  'A restaurant that began in Fatih in 1950 and has been in Nişantaşı since 2000.':
      'مطعم بدأ في الفاتح عام 1950 وهو في نيشانتاشي منذ عام 2000.',
  'A restaurant in Gümüşsuyu cooking Russian home dishes since 1943.':
      'مطعم في غوموش صويو يطهو الأطباق الروسية المنزلية منذ عام 1943.',
  'Russian cooking in the old hall of Rejans, founded by White Russians, in Olivya Passage.': 'مطبخ روسي في القاعة القديمة لمطعم ريجانس الذي أسسه الروس البيض، في ممر أوليفيا.',
  'A baklava shop opened in Istanbul in 1949 by the Güllü family of Gaziantep.':
      'محل بقلاوة افتتحته في إسطنبول عام 1949 عائلة غوللو من غازي عنتاب.',
  'A shop making börek in Sarıyer since 1895.':
      'محل يصنع البوريك في صارير منذ عام 1895.',
  'Thick-foamed Turkish coffee since 1967 in a narrow passage off İstiklal Avenue.': 'قهوة تركية كثيفة الرغوة منذ عام 1967 في ممر ضيق متفرّع من شارع الاستقلال.',
  'A meyhane opened in Balat by Captain Asteri in 1890.':
      'حانة تقليدية افتتحها القبطان أستيري في بلاط عام 1890.',
  'A confectioner in Küçükpazar run by the same family since 1865.':
      'محل سكاكر في كوتشوك بازار تديره العائلة نفسها منذ عام 1865.',
  'A coffeehouse by the Kanlıca pier, open since 1870 and known for its yoghurt with icing sugar.': 'مقهى بجوار رصيف كانليجا مفتوح منذ عام 1870، معروف باللبن المرشوش بالسكر الناعم.',
  'The Kadıköy Market bakery of a family that began as simit makers in Balat in 1836.':
      'مخبز في سوق قاضي كوي لعائلة بدأت بصنع السميت في بلاط عام 1836.',
  'The shop in the original neighbourhood of a confectioner founded in Bahçekapı in 1864.':
      'محل في الحي الأول لصانع سكاكر تأسس في بهجه قابي عام 1864.',
  'A confectioner founded in 1883 by the composer and oud player Cemil Bey and still run by his family.': 'محل سكاكر أسسه عام 1883 الملحن وعازف العود جميل بك، وما زالت عائلته تديره.',
  'A museum in the Yeşil Ev mansion telling the stories of Turkish brands more than a hundred years old.':
      'متحف في قصر يشيل إيف يروي قصص علامات تجارية تركية تجاوز عمرها مئة عام.',
  'A twin-domed building on the Büyükada shore, a hotel since the early 1900s.':
      'مبنى ذو قبتين على شاطئ بويوك أدا، وهو فندق منذ أوائل القرن العشرين.',
  'The symbol of the city: a tower on a small islet off Üsküdar.':
      'رمز المدينة: برج على جزيرة صغيرة قبالة أسكودار.',
  'A 27-metre clock tower that Abdülhamid II had built in front of Dolmabahçe Palace in the 1890s.': 'برج ساعة بارتفاع 27 مترًا بناه عبد الحميد الثاني أمام قصر دولمه بهجه في تسعينيات القرن التاسع عشر.',
  'The bridge joining Karaköy and Eminönü across the Golden Horn, known for its anglers.':
      'جسر يصل بين كاراكوي وأمينونو فوق القرن الذهبي، ومعروف بصيّاديه.',
  'A Greek school founded in 1454, seen from afar in its red-brick building above Fener.': 'مدرسة رومية تأسست عام 1454، تُرى من بعيد بمبناها من الطوب الأحمر فوق حي فنر.',
  'The synagogue in Balat of Jews who came from Yambol in Bulgaria.':
      'كنيس في بلاط ليهود قدموا من مدينة يامبول في بلغاريا.',
  'An arts centre in the factory that once made fezzes and uniforms for the Ottoman army.':
      'مركز فنون في المصنع الذي كان يصنع الطرابيش والبزّات للجيش العثماني.',
  'An ornate arcade from 1876 on İstiklal Avenue, known for its meyhanes.':
      'ممر مزخرف من عام 1876 في شارع الاستقلال، معروف بحاناته.',
  'A working hammam behind Galatasaray, with a history going back to the 15th century.':
      'حمّام ما زال يعمل خلف غلطة سراي ويعود تاريخه إلى القرن الخامس عشر.',
  'A working double hammam built for Nurbanu Sultan in 1584 and attributed to Sinan.': 'حمّام مزدوج ما زال يعمل، بُني لنوربانو سلطان عام 1584 ويُنسب إلى المعمار سنان.',
  'A double hammam Sinan built for Hürrem Sultan opposite Hagia Sophia in 1556-1557.': 'حمّام مزدوج بناه سنان لخُرَّم سلطان مقابل آيا صوفيا بين عامي 1556 و1557.',
  'The hammam of the Süleymaniye complex, built by Sinan in 1557.':
      'حمّام مجمّع السليمانية، بناه المعمار سنان عام 1557.',
  'A single-domed hammam in Tophane built by Sinan for sailors.':
      'حمّام بقبة واحدة في طوبخانة بناه سنان للبحّارة.',
  'A hammam Barbarossa Hayreddin Pasha commissioned from Sinan, above a Byzantine cistern.': 'حمّام كلّف به بربروس خير الدين باشا المعمار سنان، وتحته خزّان ماء بيزنطي.',
  'The four-towered barracks where Florence Nightingale nursed the wounded in the Crimean War.':
      'ثكنة بأربعة أبراج عالجت فيها فلورنس نايتنغيل الجرحى في حرب القرم.',
  'A pavilion built for Mehmed the Conqueror in 1472, famous for its tiled entrance.':
      'جناح بُني لمحمد الفاتح عام 1472، مشهور بمدخله المكسوّ بالقاشاني.',
  'A small car-free street of wooden houses between Hagia Sophia and Topkapı Palace.':
      'شارع صغير للمشاة فيه بيوت خشبية بين آيا صوفيا وقصر طوب قابي.',
  'Vedat Tek\'s first building, finished in 1909: the largest post office in Türkiye.':
      'أول أعمال المعمار ودات تك، اكتمل عام 1909، وهو أكبر مبنى بريد في تركيا.',
  'The 1840 tomb on Divanyolu where Mahmud II, Abdülaziz and Abdülhamid II lie.': 'ضريح من عام 1840 في شارع الديوان يرقد فيه محمود الثاني وعبد العزيز وعبد الحميد الثاني.',
  'Istanbul\'s largest Mevlevi lodge, where Itrî, Dede Efendi and Şeyh Galip were trained.':
      'أكبر تكية مولوية في إسطنبول، تخرّج فيها عطري ودده أفندي والشيخ غالب.',
  'The curving stairs on Bankalar Street built by the Camondo banking family.':
      'الدرج المتعرّج في شارع البنوك الذي بنته عائلة كاموندو المصرفية.',
  'Istanbul\'s first Art Nouveau building, made for Jean Botter, tailor to Abdülhamid II.': 'أول مبنى من طراز الفن الجديد في إسطنبول، بُني لجان بوتر خيّاط عبد الحميد الثاني.',
  'A courtyard building at Tünel from 1831, once the Russian embassy and later home to artists.': 'مبنى بفناء في تونيل من عام 1831، كان سفارة روسية ثم صار مسكنًا للفنانين.',
  'A 1910 apartment building on İstiklal Avenue where the poet Mehmet Âkif Ersoy spent his last days.': 'عمارة من عام 1910 في شارع الاستقلال أمضى فيها الشاعر محمد عاكف أرصوي أيامه الأخيرة.',
  'The world\'s second-oldest underground line after London, running since 1875.':
      'ثاني أقدم خط تحت الأرض في العالم بعد لندن، يعمل منذ عام 1875.',
  'A wide forest north of the city, full of old dams that once supplied its water.':
      'غابة واسعة شمال المدينة، مليئة بسدود قديمة كانت تمدّها بالماء.',
  'A shrine on the Rumeli Kavağı road where people hoping to marry leave tinsel.':
      'ضريح على طريق روملي كفاغي يترك فيه الراغبون في الزواج خيوطًا لامعة.',
  'A cave used by people hundreds of thousands of years ago, holding some of Europe\'s oldest human traces.': 'مغارة استخدمها البشر قبل مئات آلاف السنين، وفيها بعض أقدم آثار الإنسان في أوروبا.',
  'A wooded park facing the Bosphorus between Kuzguncuk and Sultantepe.':
      'حديقة مشجّرة تطل على البوسفور بين كوزغونجوك وسلطان تبه.',
  'A 35-hectare grove between Koşuyolu and Altunizade, kept in its natural state.': 'بستان مساحته 35 هكتارًا بين قوشويولو وألتوني زاده، محفوظ على حاله الطبيعية.',
  'A house museum in Cihangir with the typewriter, hat and letters of the writer Orhan Kemal.': 'بيت متحف في جيهانغير يضم الآلة الكاتبة والقبعة ورسائل الكاتب أورهان كمال.',
  'A 19th-century arcade off İstiklal Avenue with tea tables in its courtyard.': 'ممر من القرن التاسع عشر متفرّع من شارع الاستقلال تُشرب في فنائه أكواب الشاي.',
  'One of Beyoğlu\'s oldest and largest arcades, built between 1901 and 1908.':
      'من أقدم ممرات بيوغلو وأكبرها، بُني بين عامي 1901 و1908.',
  'A brick mansion on the hill of Cerrahpaşa, now a cultural centre.':
      'قصر من الطوب على تلة جراح باشا، وهو اليوم مركز ثقافي.',
  'The oldest large monument in the city, set up at Delphi in 479 BC.':
      'أقدم نصب كبير في المدينة، أُقيم في دلفي عام 479 قبل الميلاد.',
  'The surviving piece of the point from which all road distances were measured in Byzantium.':
      'ما بقي من النقطة التي كانت تُقاس منها مسافات الطرق كلها في بيزنطة.',
  'A red-brick mansion at Rumelihisarı called "haunted" because its upper floors stood unfinished.': 'قصر من الطوب الأحمر في روملي حصار سُمّي «المسكون» لأن طوابقه العليا بقيت غير مكتملة.',
  'A han from 1659-1660 at Çemberlitaş, part of the Köprülü complex.':
      'خان من عامي 1659-1660 في تشمبرلي طاش، من مجمّع كوبرولو.',
  'A tobacco factory opened in 1884 where thousands of women worked; now a university.':
      'مصنع تبغ افتُتح عام 1884 وعملت فيه آلاف النساء، وهو اليوم جامعة.',
  'A cross-shaped arcade in Karaköy from 1860.':
      'ممر على شكل صليب في كاراكوي من عام 1860.',
  'A red-painted Bosphorus mansion in Kandilli from 1850.':
      'قصر على البوسفور مطلي بالأحمر في قنديللي من عام 1850.',
  'One of the best-known buildings on the Bosphorus, with two pointed towers on the Çengelköy shore.':
      'من أشهر مباني البوسفور ببرجيه المدبّبين على شاطئ تشنغل كوي.',
  'The 18th-century water distribution building that gave Taksim its name; now the Republic Museum.': 'مبنى توزيع المياه من القرن الثامن عشر الذي أعطى تقسيم اسمها، وهو اليوم متحف الجمهورية.',
  'A clock tower built for Sultan Abdülmecid, now standing in the middle of Galataport.':
      'برج ساعة بُني للسلطان عبد المجيد، ويقف اليوم وسط غلطة بورت.',
  'The dungeons of the Blachernae Palace, built against the city walls.':
      'زنازين قصر بلاخرنا الملاصقة لأسوار المدينة.',
  'The first public library founded by the state, in 1884.':
      'أول مكتبة عامة أسستها الدولة عام 1884.',
  'A museum on Sultanahmet Square telling 1,700 years of Hagia Sophia with light and sound.': 'متحف في ميدان السلطان أحمد يروي 1700 عام من تاريخ آيا صوفيا بالضوء والصوت.',
  'The marbling workshop of Hikmet Barutçugil, a Living Human Treasure, in a mansion from the 1830s.': 'ورشة فن الإبرو لحكمت باروتشوغيل، أحد الكنوز البشرية الحية، في قصر من ثلاثينيات القرن التاسع عشر.',
  'A bakery founded in Beşiktaş Market in 1893 and known for its biscuits.':
      'مخبز تأسس في سوق بشكتاش عام 1893 ومعروف ببسكويته.',
  'A restaurant in Kadıköy Market that keeps Anatolia\'s forgotten dishes alive.':
      'مطعم في سوق قاضي كوي يحيي أطباق الأناضول المنسية.',
  'The first Istanbul shop of a family of kebab makers that began in Gaziantep in 1912.':
      'أول محل في إسطنبول لعائلة كباب بدأت في غازي عنتاب عام 1912.',
  'A small shop that has made syrupy sponge rolls with apricot marmalade for three generations.':
      'محل صغير يصنع منذ ثلاثة أجيال لفائف الكعك بالقطر ومربى المشمش.',
  'A coffee roaster on Hasırcılar Street that has roasted over a wood fire since 1890.':
      'محمصة قهوة في شارع حصرجيلر تحمّص على نار الحطب منذ عام 1890.',
  'A pickle shop founded in 1913 and remembered from the film Neşeli Günler.':
      'محل مخللات تأسس عام 1913 واشتهر بظهوره في فيلم «أيام سعيدة» التركي.',
  'A family shop that has made pickles in Kadıköy Market since 1935.':
      'محل عائلي يصنع المخللات في سوق قاضي كوي منذ عام 1935.',
  'A tradesmen\'s eatery in Karaköy named after 1952, the year Türkiye joined NATO.':
      'مطعم شعبي في كاراكوي سُمّي على عام 1952 حين انضمت تركيا إلى الناتو.',
  'An old high-ceilinged meyhane in Yedikule from the end of the 19th century.':
      'حانة قديمة عالية السقف في يديكوله من أواخر القرن التاسع عشر.',
  'An ice cream shop run by the same family since 1970, part of every Yeşilköy stroll.':
      'محل مثلجات تديره العائلة نفسها منذ عام 1970 ويرافق نزهات يشيل كوي.',
  'A milk pudding shop founded in 1915 that makes clotted cream from its own buffaloes\' milk.':
      'محل حلويات حليب تأسس عام 1915 ويصنع القشطة من حليب جواميسه.',
  'A restaurant that brings recipes of the Ottoman palace kitchen to today\'s table.':
      'مطعم ينقل وصفات مطبخ القصر العثماني إلى مائدة اليوم.',
  'A small shop in Sirkeci that cooks Erzurum\'s cağ kebab over a wood fire.':
      'محل صغير في سيركجي يشوي كباب «جاغ» الأرضرومي على نار الحطب.',
  'A neighbourhood bakery working on Kuzguncuk\'s main street since 1929.':
      'مخبز الحي في الشارع الرئيسي لكوزغونجوك منذ عام 1929.',
  'A milk pudding shop in Kurtuluş making kazandibi and tavuk göğsü since 1965.':
      'محل حلويات حليب في كورتولوش منذ عام 1965.',
  'A Black Sea restaurant whose name means "I am here" in the Laz language.':
      'مطعم من منطقة البحر الأسود يعني اسمه «أنا هنا» باللغة اللازية.',
  'A tea garden on the Bosphorus shore beneath a giant plane tree hundreds of years old.':
      'حديقة شاي على شاطئ البوسفور تحت شجرة دُلب عملاقة عمرها مئات السنين.',
  'A small neighbourhood bakery that has made simit in Cihangir since 1920.':
      'مخبز صغير يصنع السميت في جيهانغير منذ عام 1920.',
  'A 5th-century church in the mountains of Mut, from the ancient city of Coropissus.':
      'كنيسة من القرن الخامس في جبال موت، من مدينة كوروبيسوس القديمة.',
  'The shop of a family from Eskişehir making the çiğbörek of the Crimean Tatars in Şehremini.':
      'محل لعائلة من أسكي شهير يعدّ فطيرة «تشي بورك» لتتار القرم في شهرميني.',
  'A restaurant that brings Crete\'s table of herbs, seafood and olive oil to a garden in Ahırkapı.': 'مطعم ينقل مائدة كريت من الأعشاب والمأكولات البحرية وزيت الزيتون إلى حديقته في آهر قابي.',
  'A Rum meyhane of old Tatavla, opened by Despina Kanlı in 1946.':
      'حانة رومية في حي تاتافلا القديم افتتحتها ديسبينا كانلي عام 1946.',
  'A restaurant in Cihangir cooking the home dishes of Istanbul\'s Armenians.':
      'مطعم في جيهانغير يطبخ الأطباق المنزلية لأرمن إسطنبول.',
  'A restaurant bringing the cooking of Antakya to Asmalımescit, with most ingredients from Hatay.':
      'مطعم ينقل مطبخ أنطاكية إلى أصمالي مسجد ومعظم مكوناته من هاتاي.',
  'A small eatery in Hasanpaşa baking the boat-shaped cheese khachapuri of the Georgians.':
      'مطعم صغير في حسن باشا يخبز «خاتشابوري» الجورجي بالجبن على شكل قارب.',
  'An Indian restaurant in Sultanahmet cooking the tandoor dishes of northern India.':
      'مطعم هندي في السلطان أحمد يطبخ أطباق التنّور من شمال الهند.',
  'A Thai restaurant in Pera run by the Thai chef Khun Nuch.':
      'مطعم تايلاندي في بيرا تديره الطاهية التايلاندية خون نوتش.',
  'A small place baking pizza in a wood oven in Pera, the old quarter of the Italians.':
      'مطعم صغير يخبز البيتزا في فرن حطب في بيرا، حي الإيطاليين القديم.',
  'A café in Galatasaray with walls covered in Ara Güler\'s photographs of Istanbul.':
      'مقهى في غلطة سراي تكسو جدرانه صور إسطنبول بعدسة آرا غولر.',
  'A Michelin-starred restaurant interpreting Anatolian recipes with today\'s techniques.':
      'مطعم حائز نجمة ميشلان يعيد تقديم وصفات الأناضول بتقنيات اليوم.',
  'A restaurant in a courtyard mansion cooking Antep recipes left by four women of one family.': 'مطعم في قصر ذي فناء حجري يطبخ وصفات عنتاب الموروثة عن أربع نساء من عائلة واحدة.',
  'The shop of an Antep family that has rolled out katmer for four generations, since 1926.':
      'محل لعائلة عنتابية تفرد «القطمر» منذ أربعة أجيال، منذ عام 1926.',
  'A restaurant opened by Sakıp Çadır in 1972 and known for its beyran and trotter soup.':
      'مطعم افتتحه ساقب تشادر عام 1972 ومعروف بحساء البيران والكوارع.',
  'A dessert shop that has made Mersin\'s foam-topped kerebiç since 1961.':
      'محل حلويات يصنع «الكرابيج» المغطّى بالرغوة في مرسين منذ عام 1961.',
  'A kebab house cooking Tarsus kebab, which has protected geographical status, over a wood fire.':
      'محل كباب يشوي على الحطب كباب طرسوس المسجّل بمؤشر جغرافي.',
  'A restaurant keeping up Mersin\'s port-city table in an old stone building.':
      'مطعم يواصل مائدة مرسين المينائية في مبنى حجري قديم.',
  'A soup house for beyran and paça that grew out of the shop Mustafa Ramazan Dertli opened in the old market in 1970.': 'مطعم لحساء البيران والكوارع نشأ من محل افتتحه مصطفى رمضان درتلي في السوق عام 1970.',
  'A baklava shop founded in 1993 by the brothers Coşkun and İbrahim Koçak, who rose from apprenticeship.': 'محل بقلاوة أسسه عام 1993 الأخوان جوشكون وإبراهيم كوتشاك بعد سنوات من التدرّب.',
  'A small shop in the market that has been rolling chickpea wraps since 1977.':
      'محل صغير في السوق يلفّ ساندويتش الحمص منذ عام 1977.',
  'A chickpea wrap shop near Ömeriye Mosque that grew from fifteen square metres to four floors.': 'محل لفائف الحمص قرب جامع العمرية كبر من خمسة عشر متراً مربعاً إلى أربعة طوابق.',
  'A liver grill dating from 1968 that is open only in the first hours of the morning.':
      'مشوى كبدة منذ عام 1968 لا يفتح إلا في ساعات الصباح الأولى.',
  'A ten-square-metre shop at the entrance of Mecidiye Han, run by the same family since 1890.': 'دكان مساحته عشرة أمتار مربعة عند مدخل خان المجيدية تديره العائلة نفسها منذ عام 1890.',
  'A shop that has baked the bite-sized lahmacun of Tarsus since 1975.':
      'محل يخبز لحم بعجين طرسوس الصغير منذ عام 1975.',
  'A confectioner that has made cezerye, Mersin\'s carrot sweet, since 1963.':
      'محل حلويات يصنع الجزرية، حلوى الجزر في مرسين، منذ عام 1963.',
  'An old cezerye maker in Mersin\'s market whose sign reads 1934.':
      'صانع جزرية قديم في سوق مرسين تحمل لافتته عام 1934.',
  'A patisserie that has made Tarsus buns and wafers since 1950.':
      'محل حلويات يصنع كعك طرسوس والويفر منذ عام 1950.',
  'A soup shop in Mersin that cooks tarmer, a soup hard to find elsewhere.':
      'محل حساء في مرسين يطبخ حساء الطرمر النادر في غيره.',
  'A market shop where you can buy Silifke yoghurt, which even has its own folk song.':
      'دكان في السوق يبيع لبن سيليفكي الذي له أغنية شعبية باسمه.',
  'A place in Çamlıyayla that sells karsambaç, a highland treat made with snow.':
      'مكان في تشاملي يايلا يبيع الكرسمباتش، حلوى الثلج الجبلية.',
  'A fish restaurant in a wooden mansion, run by the same family since 1927.':
      'مطعم سمك في قصر خشبي تديره العائلة نفسها منذ عام 1927.',
  'A fish restaurant in Kireçburnu that grew out of a barber\'s garden in 1920.':
      'مطعم سمك في كيريتش بورنو نشأ من حديقة حلّاق عام 1920.',
  'A meyhane that the fisherman Agop İnciyan opened in Kumkapı in 1938.':
      'حانة افتتحها الصياد آغوب إنجيان في قوم قابي عام 1938.',
  'A poets\' meyhane opened in the Beyoğlu fish market in the first years of the Republic.': 'حانة الشعراء التي فُتحت في سوق السمك في بي أوغلو في السنوات الأولى للجمهورية.',
  'A small shop beside the Grand Bazaar that has carved döner in the same spot since 1969.':
      'محل صغير بجانب البازار الكبير يقطّع الدونر في المكان نفسه منذ عام 1969.',
  'A bakery at the gate of the Grand Bazaar whose name means "uncle" in Armenian.':
      'مخبز حلويات عند باب البازار الكبير يعني اسمه «الخال» بالأرمنية.',
  'A lahmacun shop opened in Kadıköy in 1980 by Halil Dörtok of Urfa, who gave up tailoring for it.': 'محل لحم بعجين افتتحه خليل دورتوك من أورفة في قاضي كوي عام 1980 بعدما ترك الخياطة.',
  'Döner that Asım Usta has been carving in Beşiktaş Market for decades.':
      'دونر يقطّعه المعلّم عاصم في سوق بشكتاش منذ عقود.',
  'A tiny pickle shop in the Beyoğlu fish market with walls lined with jars.':
      'محل مخللات صغير في سوق السمك في بي أوغلو جدرانه مغطاة بالمرطبانات.',
  'An eatery in Taksim that opened in 1950 as a milk pudding shop.':
      'مطعم شعبي في تقسيم فُتح عام 1950 محلاً للمهلبية.',
  'A waterside café in Yeniköy where fishermen and neighbours have met since 1965.':
      'مقهى على شاطئ يني كوي يلتقي فيه الصيادون وأهل الحي منذ عام 1965.',
  'A shop in Kantarcılar selling halva, Turkish delight and sweets since the early 1900s.': 'محل في قنطارجيلر يبيع الحلاوة والحلقوم والسكاكر منذ أوائل القرن العشرين.',
  'The patisserie of Fehmi Yıldıran, who learned from Greek masters and is known for his Easter bread.': 'محل حلويات فهمي يلدران الذي تعلّم على أيدي معلّمين روم واشتهر بخبز عيد الفصح.',
  'A neighbourhood patisserie open at the top of Cihangir since 1950.':
      'محل حلويات الحي عند مدخل جيهانغير منذ عام 1950.',
  'An ancient settlement in the Roman province of Europa, on the road between Byzantion and Heraclea.': 'مستوطنة قديمة في مقاطعة أوروبا الرومانية، على الطريق بين بيزنطة وهيراقليا.',
  'A six-column monument built in the sea off Süreyya Beach in 1946 and now on dry land.': 'نصب بستة أعمدة بُني في البحر قبالة شاطئ ثريا عام 1946 وأصبح اليوم على اليابسة.',
  'A watchtower built around 1778 by Baron de Tott for Cezayirli Gazi Hasan Pasha.': 'برج مراقبة بناه البارون دو توت نحو عام 1778 للقبطان باشا جزايرلي غازي حسن.',
  'A 14th-century Genoese castle, repaired in the reign of Mahmud II.':
      'قلعة بناها الجنويون في القرن الرابع عشر ورُممت في عهد محمود الثاني.',
  'A monument showing Mustafa Kemal Atatürk beside Salvador Allende, the overthrown president of Chile.': 'نصب يُظهر مصطفى كمال أتاتورك إلى جانب سلفادور أليندي، رئيس تشيلي المخلوع.',
  'A castle on the hill where the Riva stream meets the Black Sea, guarding the river mouth and the coast.': 'قلعة على التل الذي يصب عنده نهر ريفا في البحر الأسود، تحرس مصب النهر والساحل.',
  'The remains of a 6th-century summer and hunting palace of the Byzantine emperors.':
      'بقايا قصر صيفي وقصر صيد للأباطرة البيزنطيين من القرن السادس.',
  'The remains of an Ottoman bath house in Kartal.':
      'بقايا حمّام عثماني في كارتال.',
  'A show centre that has hosted concerts and plays since 1991.':
      'مركز عروض يستضيف الحفلات والمسرحيات منذ عام 1991.',
  'A listed village mosque built in 1925 for people who came with the population exchange.':
      'مسجد قرية مسجّل بُني عام 1925 لمن قدموا مع التبادل السكاني.',
  'A monastery thought to date from the 9th century, and the seminary that opened here in 1844.': 'دير يُعتقد أنه يعود إلى القرن التاسع، والمدرسة اللاهوتية التي افتُتحت فيه عام 1844.',
  'A mosque commissioned in 1913 by Fatma Zehra Hanım, who bred silkworms.':
      'مسجد أمرت ببنائه عام 1913 فاطمة زهراء هانم التي كانت تربي دود القز.',
  'A mosque from the early 1800s on the Beykoz shore, also known as Beykoz Central Mosque.': 'مسجد من أوائل القرن التاسع عشر على ساحل بيكوز، يُعرف أيضًا بمسجد بيكوز المركزي.',
  'A 1910s mosque that architect Kemaleddin built beside Bostancı station.': 'مسجد من العقد الثاني من القرن العشرين بناه المعمار كمال الدين بجوار محطة بوستانجي.',
  'The 1914 church of Polonezköy, a village founded by Polish settlers.': 'كنيسة تعود إلى عام 1914 في بولونيز كوي، القرية التي أسسها مهاجرون بولنديون.',
  'Pendik\'s first mosque; its construction began in 1908.':
      'أول مسجد في بنديك؛ بدأ بناؤه عام 1908.',
  'A mosque commissioned in 1902 by Süleyman Sırrı Efendi, a chief judge under Abdülhamid II.': 'مسجد أمر ببنائه عام 1902 سليمان سري أفندي، أحد قضاة العسكر في عهد عبد الحميد الثاني.',
  'A synagogue built in 1953 for Jewish families who spent their summers on Heybeliada.':
      'كنيس بُني عام 1953 للعائلات اليهودية التي كانت تقضي الصيف في هيبلي أضه.',
  'A mosque that remains of the Rufai lodge founded in 1818 by Sheikh Muhammed Maarifî.':
      'مسجد باقٍ من التكية الرفاعية التي أسسها الشيخ محمد معارفي عام 1818.',
  'A cemevi founded in 1993, its architecture drawn from Seljuk buildings and Anatolian dervish lodges.':
      'بيت جمع تأسس عام 1993، تستلهم عمارته الأبنية السلجوقية وتكايا الأناضول.',
  'A pine-covered headland with an old mill at the northern tip of Heybeliada.': 'رأس تغطيه أشجار الصنوبر وفيه طاحونة قديمة في الطرف الشمالي من هيبلي أضه.',
  'A broad meadow ringed with plane trees, a picnic ground since Ottoman times.':
      'مرج واسع تحيط به أشجار الدلب، وهو متنزه منذ العهد العثماني.',
  'A large grove above the centre of Beykoz, looking over the Bosphorus.':
      'غابة واسعة فوق مركز بيكوز تطل على البوسفور.',
  'Istanbul\'s first and largest nature park, named after the Polish village founded in 1842.': 'أول وأكبر محمية طبيعية في إسطنبول، سُميت على اسم القرية البولندية التي تأسست عام 1842.',
  'The ruin of a Byzantine castle in the village of Binkılıç, Çatalca.':
      'أطلال قلعة بيزنطية في قرية بينكيليتش في تشاتالجا.',
  'A castle that British ambassador Henry Bulwer built on the island he bought in 1858.': 'قلعة بناها السفير البريطاني هنري بولوير على الجزيرة التي اشتراها عام 1858.',
  'The remains of a bridge of the Byzantine water line from Thrace to Constantinople.':
      'بقايا إحدى قناطر خط المياه البيزنطي الممتد من تراقيا إلى القسطنطينية.',
  'The remains of the old Greek church of Gümüşdere village.':
      'بقايا الكنيسة اليونانية القديمة في قرية غوموش دره.',
  'The remains of an old bath house in the centre of Şile.':
      'بقايا حمّام قديم في وسط شيله.',
  'One of the bridges of the Byzantine water line from Thrace to Constantinople.':
      'إحدى قناطر خط المياه البيزنطي الممتد من تراقيا إلى القسطنطينية.',
  'The grandest bridge of the Byzantine water line that carried water from Thrace to Constantinople.': 'أفخم قناطر خط المياه البيزنطي الذي كان ينقل المياه من تراقيا إلى القسطنطينية.',
  'The excavation site of an old church in Tuzla.':
      'موقع تنقيب عن كنيسة قديمة في توزلا.',
  'Bostancı station on the old suburban line running east from Haydarpaşa.':
      'محطة بوستانجي على خط الضواحي القديم الممتد شرقًا من حيدر باشا.',
  'A bridge in İmrahor, Arnavutköy, recorded as dating from the Roman period.':
      'جسر في حي إمراهور بأرناؤوط كوي مسجّل على أنه من العصر الروماني.',
  'A culture and art centre made from old fuel silos on the Bosphorus shore.':
      'مركز ثقافي وفني أُنشئ في صوامع وقود قديمة على ساحل البوسفور.',
  'An old stone tower in Uskumruköy, linked by name to the Roman poet Ovid.':
      'برج حجري قديم في أوسكومروكوي يحمل اسم الشاعر الروماني أوفيد.',
  'A water tower in Kilyos that regulated the pressure of the old water line.':
      'برج مياه في كيليوس كان ينظم ضغط خط المياه القديم.',
  'The remains of an old bath house in Uskumruköy.':
      'بقايا حمّام قديم في أوسكومروكوي.',
  'A monument to Russian prisoners of war who died on Heybeliada.':
      'نصب تذكاري لأسرى الحرب الروس الذين ماتوا في هيبلي أضه.',
  'The mansion, now a ruin, where Leon Trotsky lived in exile between 1929 and 1933.': 'القصر، وهو خرب اليوم، الذي عاش فيه ليون تروتسكي في المنفى بين عامي 1929 و1933.',
  'A small lighthouse on the Ağva shore, facing the Black Sea.':
      'منارة صغيرة على ساحل آغفا تطل على البحر الأسود.',
  'An excavation on the Marmara shore with a 6th-century bath and a three-aisled church.': 'موقع تنقيب على ساحل مرمرة فيه حمّام من القرن السادس وكنيسة بثلاثة أروقة.',
  'The old mill that gave Değirmenburnu, Mill Point, its name.':
      'الطاحونة القديمة التي أعطت رأس الطاحونة (ديغيرمن بورنو) اسمه.',
  'A museum in the hall where the Yassıada trials were held after the 1960 coup.':
      'متحف في القاعة التي جرت فيها محاكمات ياسي أضه بعد انقلاب 1960.',
  'Old underground cells on Yassıada, an island of exile in Byzantine times.':
      'زنازين قديمة تحت الأرض في ياسي أضه، جزيرة المنفى في العصر البيزنطي.',
  'A museum named after the painter and journalist Fikret Otyam.':
      'متحف يحمل اسم الرسام والصحفي فكرت أوتيام.',
  'The first pumping station, from 1883, that sent water from Lake Terkos to Istanbul; now a museum.': 'أول محطة ضخ، من عام 1883، كانت ترسل مياه بحيرة تركوس إلى إسطنبول؛ وهي اليوم متحف.',
  'A museum in the international departures area of Istanbul Airport, showing works from Türkiye\'s museums.':
      'متحف في منطقة المغادرة الدولية بمطار إسطنبول يعرض قطعًا من متاحف تركيا.',
  'A museum in Çekmeköy displaying old and new toys.':
      'متحف في تشيكمه كوي يعرض ألعابًا قديمة وحديثة.',
  'Ataşehir Municipality\'s museum of games and play.':
      'متحف بلدية آتاشهير المخصص لثقافة اللعب.',
  'A museum for children set up by Ataşehir Municipality.':
      'متحف للأطفال أنشأته بلدية آتاشهير.',
  'A museum of digital art shows made with light and projection.':
      'متحف لعروض الفن الرقمي بالضوء والإسقاط.',
  'A Greek Orthodox church built in 1856, the seat of the Metropolis of the Princes\' Islands.':
      'كنيسة أرثوذكسية يونانية بُنيت عام 1856، وهي مقر مطرانية جزر الأميرات.',
  'An Armenian church opened in 1776 and rebuilt in 1857.':
      'كنيسة أرمنية افتُتحت عام 1776 وأعيد بناؤها عام 1857.',
  'A glass terrace reaching out over the Black Sea at Karaburun.':
      'شرفة زجاجية تمتد فوق البحر الأسود في كارابورون.',
  'A Roman altar on the legendary clashing rocks at Rumelifeneri.':
      'مذبح روماني فوق الصخور المتصادمة الأسطورية في روملي فنري.',
  'The ruin of an old church facing the Black Sea on the Evcik shore.':
      'أطلال كنيسة قديمة تطل على البحر الأسود على ساحل إفجيك.',
  'A mosque commissioned in 1588 by Canfeda Hatun, who served the mother of Murad III.': 'مسجد أمرت ببنائه عام 1588 جانفدا خاتون التي كانت في خدمة والدة مراد الثالث.',
  'A mosque built on Büyükada in 1892.': 'مسجد بُني في بويوك أضه عام 1892.',
  'An Ottoman-era mosque in İncirköy, Beykoz.':
      'مسجد من العهد العثماني في إنجيركوي ببيكوز.',
  'A working lighthouse that Sultan Abdülmecid had French engineers build in 1859.':
      'منارة عاملة أمر السلطان عبد المجيد مهندسين فرنسيين ببنائها عام 1859.',
  'A lighthouse first lit in 1856 that watches the Black Sea mouth of the Bosphorus with Rumeli Feneri.': 'منارة أُضيئت عام 1856 تحرس مع منارة روملي مدخل البوسفور من البحر الأسود.',
  'Türkiye\'s tallest lighthouse, first lit in 1856, with the tomb of Sarı Saltuk inside.':
      'أعلى منارة في تركيا، أُضيئت عام 1856 وفي داخلها ضريح صاري صالتوق.',
  'A church on Büyükada\'s highest hill, climbed by tens of thousands on 23 April to make a wish.': 'كنيسة على أعلى تلال بويوك أضه يصعد إليها عشرات الآلاف في 23 نيسان لتمنّي أمنية.',
  'A Greek Orthodox monastery among the pines on Büyükada\'s Hill of Jesus.':
      'دير أرثوذكسي يوناني بين أشجار الصنوبر على تل عيسى في بويوك أضه.',
  'A bath house that has stood in Kartal market since 1807.':
      'حمّام قائم في سوق كارتال منذ عام 1807.',
  'An old bath house near the shore in the centre of Beykoz.':
      'حمّام قديم قرب الساحل في مركز بيكوز.',
  'The tiled pier building that has welcomed visitors to Büyükada since 1915.':
      'مبنى الرصيف المزيّن بالقاشاني الذي يستقبل زوار بويوك أضه منذ عام 1915.',
  'A fifty-hectare botanical garden split into islands inside a motorway junction.':
      'حديقة نباتية مساحتها خمسون هكتارًا موزعة على جزر داخل تقاطع طرق سريعة.',
  'A waterfall near the wooded village of Hacıllı in Şile.':
      'شلال قرب قرية حاجيلي المشجّرة في شيله.',
  'A waterfall on the Kuzuludere stream in the northern forests of Çatalca.':
      'شلال على جدول قوزولودره في غابات تشاتالجا الشمالية.',
  'A boza shop run by the fourth generation since 1876.':
      'محل بوظة يديره الجيل الرابع منذ عام 1876.',
  'An Ottoman village fountain with a basin, from 1895.':
      'سبيل قرية عثماني بحوض، من عام 1895.',
  'Early 16th century; its current use is not recorded.':
      'أوائل القرن السادس عشر؛ استخدامه الحالي غير مسجل.',
  'A fish restaurant on the Moda shore, open since 1928.':
      'مطعم سمك على شاطئ مودا، مفتوح منذ عام 1928.',
  'Once the Greek church of Saint George; a mosque today.':
      'كانت كنيسة القديس جاورجيوس اليونانية؛ واليوم مسجد.',
  'A mosque and madrasa built by Mufti Emin Efendi in 1884.':
      'مسجد ومدرسة بناهما المفتي أمين أفندي عام 1884.',
  'A small place in Bey Mahallesi making Antep-style lahmacun.':
      'مكان صغير في حي بيه يصنع اللحم بعجين على الطريقة العنتابية.',
  'Mesopotamian, Hittite and Arabian works in the building of Osman Hamdi Bey\'s School of Fine Arts.': 'أعمال من بلاد الرافدين والحيثيين وشبه الجزيرة العربية في مبنى مدرسة الفنون الجميلة التي أسسها عثمان حمدي بك.',
  'A tower built by the Genoese in 1348, a museum since 2020.':
      'برج بناه الجنويون عام 1348، وهو متحف منذ 2020.',
  'An aqueduct finished by Mimar Sinan in 1563 that turns through 90 degrees.':
      'قناة مياه أتمها المعمار سنان عام 1563 وتنعطف بزاوية 90 درجة.',
  'The first aqueduct of the Halkalı water system, with two tiers and 20 arches.':
      'أول قناة في شبكة مياه هالقالي، من طابقين وعشرين قوسًا.',
  'The tomb of Mustafa III and his son Selim III beside the Laleli Mosque.':
      'ضريح مصطفى الثالث وابنه سليم الثالث بجوار جامع لاله لي.',
  'The tomb of Selim II, finished by Mimar Sinan in 1577 and known for its tiles.':
      'ضريح سليم الثاني الذي أتمه المعمار سنان عام 1577، المشهور ببلاطه.',
  'A church in Ayvansaray known since 1334, once briefly the seat of the Patriarchate.':
      'كنيسة في أيوان سراي معروفة منذ 1334، كانت لفترة مقرًا للبطريركية.',
  'The Vlach Sarai church in Balat, seat of the Patriarchate in 1587-1597, burned in 1974.': 'كنيسة فلاخ سراي في بلاط، مقر البطريركية بين 1587 و1597، احترقت عام 1974.',
  'The Aya Yorgi church of 1836 in Edirnekapı, beside the Mihrimah Sultan Mosque.':
      'كنيسة آيا يورغي المبنية عام 1836 في أدرنة قابي بجوار جامع مهرماه سلطان.',
  'The historic fountain of Yoğurtçu Park in Kadıköy.':
      'النافورة التاريخية في حديقة يوغورتجو في قاضي كوي.',
  'The fountain of a primary school built in 1792 by Naz-perver Afife Hanım, a senior lady of Selim III\'s palace.': 'نافورة كُتّاب للأطفال بنته عام 1792 ناز برور عفيفة هانم، إحدى سيدات قصر سليم الثالث.',
  'The historic fountain said to have given Esenyurt its old name, Bağlarçeşme.':
      'نافورة تاريخية يُقال إنها أعطت إسنيورت اسمها القديم باغلارتشيشمه.',
  'Beyoğlu\'s oldest dated fountain, built in 1524-25 by a Jewish man named Yasef.':
      'أقدم نافورة مؤرخة في بيوغلو، بناها رجل يهودي اسمه يسف عام 1524-1525.',
  'An Ottoman fountain built in 1538-39, also known as the Mahmud Ağa Fountain.':
      'نافورة عثمانية بُنيت عام 1538-1539، وتُعرف أيضًا بنافورة محمود آغا.',
  'An Ottoman fountain built in 1622-23, also known as the Gedik Abdi Kaptan Fountain.': 'نافورة عثمانية بُنيت عام 1622-1623، وتُعرف أيضًا بنافورة غديك عبدي قبطان.',
  'A late 19th-century Bosphorus estate, used as the Presidential residence since 1985.': 'قصر على البوسفور من أواخر القرن التاسع عشر، يُستخدم مقرًا رئاسيًا منذ عام 1985.',
  'An arts centre founded in 1991 that gives free training in theatre and writing.':
      'مركز فني تأسس عام 1991 يقدم تعليمًا مجانيًا في المسرح والكتابة.',
  'Constantinople\'s ancient harbour where Egyptian grain was unloaded; 37 shipwrecks were found in the dig.': 'ميناء القسطنطينية القديم حيث كانت تُفرغ حبوب مصر؛ عُثر في الحفريات على 37 سفينة غارقة.',
  'A long defensive wall built in the late 5th century, 64 km west of Constantinople.': 'سور دفاعي طويل بُني في أواخر القرن الخامس على بعد 64 كم غرب القسطنطينية.',
  'A medium-sized mound standing inside the village, on the Sakçagözü plain.':
      'تلّ أثري متوسط الحجم يقع داخل القرية في سهل ساكجاغوزو.',
  'An Orthodox church built in 1870 by Christians who came from Syria and Lebanon.':
      'كنيسة أرثوذكسية بناها عام 1870 مسيحيون قدموا من سوريا ولبنان.',
  'Mehmed the Conqueror\'s mosque; rebuilt under Mustafa III.':
      'مسجد محمد الفاتح؛ أُعيد بناؤه في عهد مصطفى الثالث.',
  'The hill that was the sacred site of Doliche and Jupiter.':
      'التل الذي كان الموقع المقدس لدوليخه وجوبيتر.',
  'A 15th-century han; the page gives no further information.':
      'خان من القرن الخامس عشر؛ لا تذكر الصفحة معلومات أخرى.',
  'A 16th-century bathhouse; its current use is not recorded.':
      'حمام من القرن السادس عشر؛ استخدامه الحالي غير مسجل.',
  'A 16th-century masjid also known as the Hacı Hamza Masjid.':
      'مسجد صغير من القرن السادس عشر يُعرف أيضًا بمسجد الحاج حمزة.',
  'A 17th-century han; the page gives no further information.':
      'خان من القرن السابع عشر؛ لا تذكر الصفحة معلومات أخرى.',
  'A tomb shrine in Yenişehir, also known as Mikdad el-Esved.':
      'مقام في يني شهير يُعرف أيضًا بمقام المقداد بن الأسود.',
  'A 16th-century underground water structure unique to Antep.':
      'منشأة مياه تحت الأرض من القرن السادس عشر خاصة بعنتاب.',
  'An 18th-century Ottoman mosque, also known as Cami\'u\'n-Nur.':
      'مسجد عثماني من القرن الثامن عشر يُعرف أيضًا بجامع النور.',
  'A Baroque imperial mosque built by Mustafa III in 1760-1764.':
      'مسجد سلطاني على الطراز الباروكي بناه مصطفى الثالث بين 1760 و1764.',
  'A Sinan mosque built above shops, known for its İznik tiles.':
      'مسجد لسنان مبني فوق المحلات، مشهور ببلاط إزنيق.',
  'Remains of a Roman and Byzantine harbour just off the shore.':
      'بقايا ميناء روماني وبيزنطي قرب الشاطئ.',
  'The 1845 church of the saint who gave Yeşilköy its old name.':
      'كنيسة عام 1845 للقديس الذي أعطى يشيل كوي اسمها القديم.',
  'Traditional houses on a cobbled street; no recorded history.':
      'بيوت تقليدية في شارع مرصوف بالحجارة؛ لا تاريخ مسجلًا لها.',
  'A 6th-century underground cistern known for its Medusa heads.':
      'صهريج تحت الأرض من القرن السادس مشهور برأسي ميدوسا.',
  'A column from the time of Constantine, wrapped in iron hoops.':
      'عمود من عهد قسطنطين ملفوف بأطواق حديدية.',
  'A historic building dating from 1564. Architect: Mimar Sinan.':
      'مبنى تاريخي يعود إلى عام 1564. المعماري: Mimar Sinan.',
  'A bathhouse from 1727; most of it has turned into shops today.':
      'حمام من عام 1727؛ تحول معظمه اليوم إلى محلات.',
  'A church dating from 1833. Architect: Konstantis Yolasığmazis.':
      'كنيسة يعود إلى عام 1833. المعماري: Konstantis Yolasığmazis.',
  'A lighthouse built by the French in 1880 and repaired in 1955.':
      'منارة بناها الفرنسيون عام 1880 ورُممت عام 1955.',
  'A long-standing restaurant known for the kebab named after it.':
      'مطعم عريق مشهور بالكباب الذي يحمل اسمه.',
  'A mosque in the middle of Kadıköy market, first built in 1612.':
      'مسجد وسط سوق قاضي كوي، بُني أول مرة عام 1612.',
  'A 17th-century mosque; the source gives no further information.':
      'مسجد من القرن السابع عشر؛ لا يذكر المصدر معلومات أخرى.',
  'A factory founded in 1853, from Mersin\'s age of cotton and oil.':
      'مصنع تأسس عام 1853، من عصر القطن والزيت في مرسين.',
  'A long-standing Beyoğlu tavern with its own encyclopedia entry.':
      'حانة عريقة في بيوغلو لها مدخل في الموسوعة.',
  'A restaurant in the bazaar making baklava and kebab since 1887.':
      'مطعم في السوق يصنع البقلاوة والكباب منذ عام 1887.',
  'Early 1900s, restored in 2004; its current use is not recorded.':
      'أوائل القرن العشرين، رُمم عام 2004؛ استخدامه الحالي غير مسجل.',
  'A liver kebab shop in Derekenarı making Antep-style liver kebab.':
      'محل كباب كبدة في ديره كناري يصنع كباب الكبدة على طريقة عنتاب.',
  'A mansion built by Master Ligor in 1900-1905; under restoration.':
      'قصر بناه المعلم ليغور بين 1900 و1905؛ قيد الترميم.',
  'A pier designed by Vedat Tek in 1916-17, now a library and café.':
      'رصيف صممه وداد تك في 1916-1917، واليوم مكتبة ومقهى.',
  'An 18th-century mosque; the source gives no further information.':
      'مسجد من القرن الثامن عشر؛ لا يذكر المصدر معلومات أخرى.',
  'An Ottoman-era market place in Mersin\'s historic bazaar quarter.':
      'ساحة سوق من العهد العثماني في حي الأسواق التاريخي بمرسين.',
  'The Istanbul head of the Anatolian railway, on the water\'s edge.':
      'محطة رأس سكة حديد الأناضول في إسطنبول، على حافة الماء.',
  'The complex\'s single-domed building; its purpose is not certain.':
      'مبنى المجمع ذو القبة الواحدة؛ وظيفته غير مؤكدة.',
  'A church built by Maronite Christians that later became a mosque.':
      'كنيسة بناها المسيحيون الموارنة ثم تحولت إلى مسجد.',
  'A monument to those who lost their lives in the defence of Antep.':
      'نصب لمن فقدوا حياتهم في الدفاع عن عنتاب.',
  'A roughly hewn 15-metre stone monument beside the old Roman road.':
      'نصب حجري منحوت بخشونة بارتفاع 15 مترًا بجانب الطريق الروماني القديم.',
  'Mersin\'s city memory in a bay-windowed house about 150 years old.':
      'ذاكرة مدينة مرسين في بيت ذي شرفات بارزة عمره نحو 150 عامًا.',
  'The dome Justinian built in 532, about fifteen hundred years old.':
      'القبة التي بناها جستنيان عام 532، عمرها نحو ألف وخمسمئة عام.',
  'The opera, theatre and concert venue on Taksim, reopened in 2021.':
      'دار الأوبرا والمسرح والحفلات في تقسيم، أُعيد افتتاحها عام 2021.',
  'A covered 19th-century market street named after its coppersmiths.':
      'شارع سوق مسقوف من القرن التاسع عشر سُمي باسم النحاسين.',
  'A mosque dating from 2021. Architect: Şefik Birkiye;Selim Dalaman.':
      'مسجد يعود إلى عام 2021. المعماري: Şefik Birkiye;Selim Dalaman.',
  "A tradesmen's restaurant serving everyday home-style dishes.":
      'مطعم شعبي يقدم أطباقًا منزلية يومية.',
  'A municipal social facility; affordable and municipally inspected.':
      'منشأة اجتماعية بلدية؛ بأسعار معقولة وتحت رقابة البلدية.',
  'A historic building dating from 1906. Architect: Raimondo D\'Aronco.':
      'مبنى تاريخي يعود إلى عام 1906. المعماري: Raimondo D\'Aronco.',
  'A museum in Bey Mahallesi showing toys from the 1700s to the 1990s.': 'متحف في حي بيه يعرض ألعابًا من القرن الثامن عشر حتى تسعينيات القرن العشرين.',
  'A shop known for its katmer filled with pistachio and kaymak.':
      'محل معروف بالكاتمر المحشو بالفستق والقشطة.',
  'The 1932 factory building that gave the city its first electricity.':
      'مبنى المصنع الذي يعود إلى عام 1932 وأمد المدينة بأول كهرباء.',
  'The church of the 12th-century Pantokrator Monastery, now a mosque.':
      'كنيسة دير البانتوكراتور من القرن الثاني عشر، واليوم مسجد.',
  'The only structure left standing from the ancient city of Anchiale.':
      'البناء الوحيد الباقي من مدينة أنخيالي القديمة.',
  'Turkey\'s fourth naval museum, right next to the Archaeology Museum.':
      'رابع متحف بحري في تركيا، بجانب متحف الآثار مباشرة.',
  'A 4th-century Roman aqueduct running through the middle of the city.':
      'قناة مياه رومانية من القرن الرابع تمر وسط المدينة.',
  'A staging inn on the Rumelia road, most likely built by Mimar Sinan.':
      'خان استراحة على طريق الروملي، بناه على الأرجح المعمار سنان.',
  'Mersin\'s stage centre with a 1,500-seat main hall and a ballet hall.':
      'مركز المسرح في مرسين بقاعة رئيسية تتسع لـ1500 مقعد وقاعة باليه.',
  'The largest historic han in Istanbul, with city views from its roof.':
      'أكبر خان تاريخي في إسطنبول، يطل سطحه على المدينة.',
  'A Cilician harbour city with a colonnaded street and an ancient port.':
      'مدينة ميناء قيليقية بشارع ذي أعمدة وميناء قديم.',
  'A Hellenistic tomb attributed to Aratus, poet and astronomer of Soli.':
      'ضريح هلنستي يُنسب إلى أراتوس، شاعر سولي وفلكيها.',
  'A mound north of the city, built up from layers of an old settlement.':
      'تل شمال المدينة تكوّن من طبقات مستوطنة قديمة.',
  'A seaside park running 1.2 km between the harbour and the old marina.':
      'حديقة ساحلية تمتد 1.2 كم بين الميناء والمرسى القديم.',
  'The hill above the Golden Horn, home to Pierre Loti\'s favourite café.':
      'التل المطل على القرن الذهبي، وفيه مقهى بيير لوتي المفضل.',
  'A 19th-century church on Uray Street, built under Abdülmecid\'s decree.':
      'كنيسة من القرن التاسع عشر في شارع أوراي، بُنيت بفرمان من عبد المجيد.',
  'A Roman temple uncovered in Doliche in excavations that began in 2015.':
      'معبد روماني كُشف عنه في دوليخه في حفريات بدأت عام 2015.',
  'A complex Sinan built for Mihrimah Sultan, just inside the land walls.':
      'مجمع بناه سنان للسلطانة مهرماه، داخل الأسوار البرية مباشرة.',
  'A shop on Tahmis Street where coffee has been roasted since the 1870s.':
      'محل في شارع تحميس تُحمَّص فيه القهوة منذ سبعينيات القرن التاسع عشر.',
  'A 14th-century mosque north of the castle, linked to the Mamluk period.':
      'مسجد من القرن الرابع عشر شمال القلعة، مرتبط بالعهد المملوكي.',
  'A building in Balat turned from a church into a mosque under Murad III.':
      'مبنى في بلاط تحول من كنيسة إلى مسجد في عهد مراد الثالث.',
  'A mound inside the city, settled from the Neolithic to Byzantine times.':
      'تل داخل المدينة سُكن من العصر الحجري الحديث حتى العهد البيزنطي.',
  'A museum showing the mosaics recovered from the ancient city of Zeugma.':
      'متحف يعرض الفسيفساء المستخرجة من مدينة زيوغما القديمة.',
  'Wall remains are all that is left of an Armenian school opened in 1880.':
      'بقايا جدران هي كل ما تبقى من مدرسة أرمنية افتُتحت عام 1880.',
  'A 5th-century Byzantine cistern also known as the Cistern of Philoxenos.':
      'صهريج بيزنطي من القرن الخامس يُعرف أيضًا بصهريج فيلوكسينوس.',
  'A double hamam built by Mahmud I in 1741 to fund Hagia Sophia\'s library.':
      'حمام مزدوج بناه محمود الأول عام 1741 لتمويل مكتبة آيا صوفيا.',
  'A kebab shop behind the Zeugma Museum, known for its küşleme since 1972.':
      'محل كباب خلف متحف زيوغما، مشهور بالكوشلمه منذ عام 1972.',
  'An opera and ballet stage in the building opened as the Halkevi in 1946.':
      'مسرح أوبرا وباليه في المبنى الذي افتُتح دارًا للشعب عام 1946.',
  'Ruins of a settlement from the Hellenistic, Roman and Byzantine periods.':
      'أطلال مستوطنة من العصور الهلنستية والرومانية والبيزنطية.',
  'The booksellers\' arcade between the Grand Bazaar and the Beyazıt Mosque.':
      'رواق باعة الكتب بين السوق الكبير ومسجد بايزيد.',
  'A historic railway station with a clock tower, opened on 3 November 1890.':
      'محطة قطار تاريخية ببرج ساعة، افتُتحت في 3 نوفمبر 1890.',
  'A kastel in Sam village, one of Antep\'s own underground water structures.':
      'كاستل في قرية سام، إحدى منشآت المياه تحت الأرض الخاصة بعنتاب.',
  'A private museum of ancient glass, opened as Turkey\'s first glass museum.':
      'متحف خاص للزجاج القديم، افتُتح أول متحف للزجاج في تركيا.',
  'An underground prayer room carved into the rock, with a kastel beside it.':
      'مصلى تحت الأرض منحوت في الصخر، وبجانبه كاستل.',
  'Designed in 1927 as a produce market, today a stage of the City Theatres.':
      'صُمم عام 1927 سوقًا للخضار، واليوم مسرح من مسارح المدينة.',
  'Istanbul\'s oldest public park, opened from Topkapı Palace\'s outer garden.':
      'أقدم حديقة عامة في إسطنبول، فُتحت من الحديقة الخارجية لقصر طوب قابي.',
  'A historic 17th-century coffeehouse where people still drink coffee today.':
      'مقهى تاريخي من القرن السابع عشر لا يزال الناس يشربون فيه القهوة اليوم.',
  'A primary school from the late 19th century, next to the Bekir Bey Mosque.':
      'مدرسة ابتدائية من أواخر القرن التاسع عشر بجانب مسجد بكير بيه.',
  'A 6th-century church dedicated to Saints Sergius and Bacchus, now a mosque.':
      'كنيسة من القرن السادس مكرسة للقديسين سرجيوس وباخوس، واليوم مسجد.',
  'The 16th-century bathhouse of the complex; its current use is not recorded.':
      'حمام المجمع من القرن السادس عشر؛ استخدامه الحالي غير مسجل.',
  'A late 19th-century han with two courtyards; its facade was rebuilt in 1985.':
      'خان من أواخر القرن التاسع عشر بفناءين؛ أُعيد بناء واجهته عام 1985.',
  'An Ottoman-period mosque in Çiftlikköy, with its graveyard and inscriptions.':
      'مسجد من العهد العثماني في تشيفتليك كوي، بمقبرته ونقوشه.',
  'A aqueduct dating from 1762. Architect: Hassa Başmimarı Kayserili Mehmed Ağa.': 'قناة مياه يعود إلى عام 1762. المعماري: Hassa Başmimarı Kayserili Mehmed Ağa.',
  'A museum of more than 40,000 works in Pargalı İbrahim Pasha\'s palace of 1524.':
      'متحف يضم أكثر من 40 ألف قطعة في قصر بارغالي إبراهيم باشا من عام 1524.',
  'An old quarry about 500 years old at the foot of the castle; today a cool café serving menengiç coffee.': 'مقلع حجارة قديم عمره نحو 500 عام عند سفح القلعة؛ اليوم مقهى بارد تُقدَّم فيه قهوة المنينغيتش.',
  'A 16th-century Ottoman mosque, also known as Yaycıoğlu and Şehreküstü Mosque.': 'مسجد عثماني من القرن السادس عشر، يُعرف أيضًا بمسجد يايجي أوغلو ومسجد شهركوستو.',
  'A 16th-century Ottoman mosque, also known as Gami Bey Mosque.':
      'مسجد عثماني من القرن السادس عشر، يُعرف أيضًا بمسجد غامي بك.',
  'A mosque from the Ottoman period; it was damaged in the earthquake of 6 February 2023.':
      'مسجد من العصر العثماني؛ تضرّر في زلزال 6 فبراير 2023.',
  'A 17th-century Ottoman mosque, also known as Handaniye and Handaliye.':
      'مسجد عثماني من القرن السابع عشر، يُعرف أيضًا بالهندانية والهندالية.',
  'Built in 1586 as a small masjid and turned into a mosque in 1621; its minaret collapsed in the 2023 earthquake.': 'بُني عام 1586 مسجدًا صغيرًا وتحوّل إلى جامع عام 1621؛ انهارت مئذنته في زلزال 2023.',
  'A 16th-century Ottoman masjid; it was damaged in the earthquake of 6 February 2023.':
      'مسجد عثماني صغير من القرن السادس عشر؛ تضرّر في زلزال 6 فبراير 2023.',
  'A two-storey travellers\' inn built in 1890 by the Kürkçüyan family, according to its inscription.':
      'خان للمسافرين من طابقين بنته عائلة كوركجيان عام 1890 بحسب نقشه.',
  'A two-storey han thought to have been built between 1757 and 1785; the Kaleoğlu Cave is on its ground floor.': 'خان من طابقين يُعتقد أنه بُني بين 1757 و1785؛ في طابقه الأرضي مغارة قالة أوغلو.',
  'A large caravanserai with three monumental gates, built over 25 years and finished in 1885.':
      'خان كبير بثلاث بوابات ضخمة، استغرق بناؤه 25 عامًا واكتمل عام 1885.',
  'One of the historic hans around the castle; it still stands after restoration.':
      'أحد الخانات التاريخية حول القلعة؛ لا يزال قائمًا بعد الترميم.',
  'A historic fountain at the foot of the castle in Tabakhane, in the shade of a 150-year-old mulberry tree.': 'سبيل تاريخي عند سفح القلعة في حي الدباغة، في ظل شجرة توت عمرها 150 عامًا.',
  'A two-storey travellers\' inn built in 1800–1801, according to the inscription over its gate.':
      'خان للمسافرين من طابقين بُني عام 1800–1801 بحسب النقش فوق بوابته.',
  'A 16th-century stone bathhouse that still works as a hamam today.':
      'حمّام حجري من القرن السادس عشر لا يزال يعمل حمّامًا حتى اليوم.',
  'A bathhouse built between 1543 and 1557, named after the tanners, and still in use today.': 'حمّام بُني بين 1543 و1557، سُمّي باسم الدبّاغين، ولا يزال يعمل حتى اليوم.',
  'A neighbourhood mosque built in 1673 for Şeyh Ramazan, whose wall clock now stands in a museum.':
      'مسجد حيّ بُني عام 1673 لشيخ رمضان، وانتقلت ساعته الجدارية إلى المتحف.',
  'An 18th-century mosque bearing the name of Darendeli Hüseyin Paşa, who also built the Zincirli Bedesten.': 'مسجد من القرن الثامن عشر يحمل اسم دارندلي حسين باشا الذي بنى أيضاً سوق زنجيرلي المسقوف.',
  'A school building completed in 1886 that gave college education to girls from Antep and the region.':
      'مبنى مدرسة اكتمل عام 1886 وقدّم تعليماً جامعياً لبنات عنتاب والمنطقة.',
  'A domed church in Nizip with a Greek-cross plan, dated to the 6th or 7th century.': 'كنيسة ذات قبة في نزيب على مخطط الصليب اليوناني، تعود إلى القرن السادس أو السابع.',
  'A soap works in the market of Nizip, a town known for its soap houses, now derelict.':
      'معمل صابون في سوق نزيب المعروفة بمصابنها، وهو مهجور اليوم.',
  'A Roman bridge over the Karasu stream in Araban, dated to the 2nd century.':
      'جسر روماني على جدول قره صو في أربان، يعود إلى القرن الثاني.',
  'A 2nd to 3rd century monumental tomb at ancient Sugga, where Roman roads crossed.': 'ضريح أثري من القرنين الثاني والثالث في سوغا القديمة، حيث تتقاطع الطرق الرومانية.',
  'A Roman-period monumental tomb in Araban, rising on corner piers with Corinthian capitals.': 'ضريح أثري من العهد الروماني في أربان، يرتفع على دعامات ركنية بتيجان كورنثية.',
  'One of the canopy-shaped Roman-period monumental tombs typical of Araban.':
      'أحد الأضرحة الرومانية ذات الشكل المظلّي التي تتميز بها أربان.',
  'A six-arched stone bridge over the Merzimen stream near Yavuzeli, still in use.':
      'جسر حجري بستة أقواس فوق جدول مرزيمن قرب يافوزلي، لا يزال قيد الاستخدام.',
  'A surviving watchtower of those that guarded the Roman road from Doliche to Samosata.': 'أحد أبراج المراقبة الباقية التي كانت تحرس الطريق الروماني من دولوك إلى سميساط.',
  'A single-arched bridge on the Doliche to Samosata Roman road in Yavuzeli, with cart-wheel ruts in its stone.': 'جسر بقوس واحد على الطريق الروماني بين دولوك وسميساط في يافوزلي، وعلى حجارته آثار عجلات العربات.',
  'A castle on the Euphrates that served for a century as the seat of the Armenian Catholicos.':
      'قلعة على ضفة الفرات كانت لقرن من الزمن مقراً للكاثوليكوس الأرمني.',
  'A Seleucid and Roman city named after its bridge of boats on the Euphrates, famous for its mosaics.': 'مدينة سلوقية ورومانية سُمّيت بجسر القوارب على الفرات، وتشتهر بفسيفسائها.',
  'The necropolis of Zeugma: thousands of tombs cut into the limestone around the city.':
      'مقبرة زيوغما: آلاف القبور المنحوتة في الحجر الجيري حول المدينة.',
  'An Armenian church standing in Beykoz since 1776 and still open for worship.':
      'كنيسة أرمنية قائمة في بيكوز منذ عام 1776 وما زالت مفتوحة للعبادة.',
  'An Ortaköy synagogue thought to date back to Byzantine times, where only the Torah ark survived the 1941 fire.': 'كنيس في أورتاكوي يُعتقد أنه يعود إلى العهد البيزنطي، ولم ينجُ من حريق 1941 سوى خزانة التوراة.',
  'An 18th-century Armenian church in Rumelihisarı, burned and rebuilt several times.': 'كنيسة أرمنية من القرن الثامن عشر في روملي حصار، احترقت وأعيد بناؤها مرات عدة.',
  'Bakırköy\'s Greek Orthodox church, opened in 1832 and repaired after the 1955 riots.': 'كنيسة الروم الأرثوذكس في باكركوي، افتُتحت عام 1832 ورُمّمت بعد أحداث 1955.',
  'A Greek church in Cihannüma, Beşiktaş, built in 1830 and dedicated to the Nativity of the Virgin.': 'كنيسة رومية في جيهان نُما ببشكطاش، بُنيت عام 1830 ومكرّسة لميلاد العذراء.',
  'A monastery of Saint Nicholas on Büyükada, rebuilt after a fire in 1852.':
      'دير القديس نيقولاوس في جزيرة بويوك أدا، أعيد بناؤه بعد حريق عام 1852.',
  'A Greek church in Büyükdere, built in 1831, with a holy spring and a school building.':
      'كنيسة رومية في بويوك دره بُنيت عام 1831، فيها نبع مقدّس ومبنى مدرسة.',
  'A church of the Dormition of the Virgin in Balat, with a history reaching back to the 16th century.':
      'كنيسة رقاد العذراء في بلاط، يعود تاريخها إلى القرن السادس عشر.',
  'A 19th-century Greek church in Kalamış, on the site of a Byzantine church.': 'كنيسة رومية من القرن التاسع عشر في كالاميش، قائمة في موضع كنيسة بيزنطية.',
  'A hilltop monastery on Kınalıada with Byzantine roots, damaged by British naval fire in 1807.': 'دير على تلة في جزيرة كينالي أدا، تعود جذوره إلى العهد البيزنطي، وتضرر بقصف الأسطول البريطاني عام 1807.',
  'A Greek church in Kuruçeşme with an inscription dated 1718, rebuilt in 1798.': 'كنيسة رومية في كوروتشيشمه تحمل نقشًا مؤرخًا بعام 1718، أعيد بناؤها عام 1798.',
  'A church of Saint John the Baptist mentioned by Evliya Çelebi, which once served the Patriarchate.': 'كنيسة القديس يوحنا المعمدان التي ذكرها أوليا جلبي، وخدمت البطريركية في وقت ما.',
  'A Yeniköy church named in a list of 1604, rebuilt from its foundations in 1851.': 'كنيسة القديس جاورجيوس في ينيكوي، ورد اسمها في قائمة عام 1604 وأعيد بناؤها من أساسها عام 1851.',
  'An Armenian Protestant church that waited years for a permit and opened in 1921.':
      'كنيسة بروتستانتية أرمنية انتظرت الترخيص سنوات وافتُتحت عام 1921.',
  'A church of the Virgin near Edirnekapı, on the site of a Byzantine church and named in a list of 1583.': 'كنيسة العذراء قرب أدرنة قابي، قائمة في موضع كنيسة بيزنطية، وورد اسمها في قائمة عام 1583.',
  'A building in Alemdağ that opened as an Armenian church in 1835 and was later turned into a mosque.':
      'مبنى في علم داغ افتُتح كنيسة أرمنية عام 1835 ثم حُوّل لاحقًا إلى مسجد.',
  'İsmet İnönü\'s summer house on Heybeliada, turned into a museum with its furniture intact.': 'بيت عصمت إينونو الصيفي في جزيرة هيبيلي أدا، تحوّل إلى متحف مع أثاثه الأصلي.',
  'An Ottoman fortress on the rocks at the Black Sea mouth of the Bosphorus, built under Mustafa III.': 'قلعة عثمانية على صخور مدخل البوسفور من جهة البحر الأسود، بُنيت في عهد مصطفى الثالث.',
  'The clock tower on the pier square of Büyükada.':
      'برج الساعة في ساحة رصيف جزيرة بويوك أدا.',
  'A museum at the Asian end of the bridge about the coup attempt of 15 July 2016.':
      'متحف عند الطرف الآسيوي للجسر يروي محاولة الانقلاب في 15 تموز 2016.',
  'A museum of scientific instruments and manuscripts in the 1934 seismograph building of Kandilli Observatory.': 'متحف للأدوات العلمية والمخطوطات في مبنى رصد الزلازل لعام 1934 في مرصد قنديلي.',
  'A humour museum founded by cartoonists in 1975, closed and later reopened.':
      'متحف للفكاهة أسسه رسامو الكاريكاتير عام 1975، أُغلق ثم أعيد افتتاحه.',
  'Türkiye\'s oldest porcelain factory, founded for the palace in the 1890s and still producing.': 'أقدم مصنع خزف في تركيا، أُسس للقصر في تسعينيات القرن التاسع عشر وما زال ينتج.',
  'A sports museum of Fenerbahçe Club\'s trophies and history.':
      'متحف رياضي يعرض كؤوس نادي فنربخشة وتاريخه.',
  'A museum of Florence Nightingale, who nursed here in the Crimean War, in a tower of Selimiye Barracks.': 'متحف فلورنس نايتينغيل التي عملت ممرضة هنا في حرب القرم، في برج ثكنة سليمية.',
  'A city museum on Büyükada, in a former helicopter hangar, telling the islands\' story.': 'متحف المدينة في جزيرة بويوك أدا داخل حظيرة مروحيات سابقة، يروي قصة الجزر.',
  'A private museum showing about 900 cameras from 1896 to today.':
      'متحف خاص يعرض نحو 900 آلة تصوير من عام 1896 حتى اليوم.',
  'Türkiye\'s first museum on migration, about the population exchange.':
      'أول متحف للهجرة في تركيا، يروي قصة التبادل السكاني.',
  'About 1,500 objects on Istanbul\'s water and bath culture from Roman, Byzantine and Ottoman times.': 'نحو 1500 قطعة عن ثقافة الماء والحمّام في إسطنبول من العصور الرومانية والبيزنطية والعثمانية.',
  'A pumping station built in 1902 to send the Hamidiye spring waters to the city, now a museum.':
      'محطة ضخ بُنيت عام 1902 لنقل مياه الحميدية إلى المدينة، وهي اليوم متحف.',
  'A glass and crystal museum opened in 2021, named after a glassworks of Abdülmecid\'s reign.': 'متحف للزجاج والكريستال افتُتح عام 2021، سُمّي باسم مصنع زجاج من عهد عبد المجيد.',
  'A private contemporary art museum in Maslak founded by Can Elgiz.':
      'متحف خاص للفن المعاصر في مسلك أسسه جان إلغيز.',
  'One of the oldest houses of Polonezköy, preserving Polish village architecture.':
      'من أقدم بيوت بولونيزكوي، يحافظ على عمارة بيوت القرى البولندية.',
  'One of the four great open-air Byzantine cisterns, in Bakırköy.':
      'أحد الصهاريج البيزنطية الكبرى الأربعة المكشوفة، في باكركوي.',
  'Byzantium\'s "Great Cistern", turned into a sunken vegetable garden in Ottoman times.':
      '«الصهريج الكبير» البيزنطي، تحوّل في العهد العثماني إلى بستان غائر.',
  'Once one of Byzantium\'s largest cisterns; football is played inside it today.':
      'من أكبر الصهاريج البيزنطية، وتُلعب فيه اليوم مباريات كرة القدم.',
  'A vast open cistern built by Emperor Anastasius; a park today.':
      'صهريج مكشوف ضخم بناه الإمبراطور أناستاسيوس؛ وهو اليوم حديقة.',
  'A Byzantine castle overlooking the Black Sea mouth of the Bosphorus, also called the Genoese Castle.': 'قلعة بيزنطية تطل على مدخل البوسفور من البحر الأسود، تُعرف أيضًا بالقلعة الجنوية.',
  'An Ottoman fortress at the very tip of the Bosphorus where it opens to the Black Sea.':
      'قلعة عثمانية عند أقصى نقطة من البوسفور حيث ينفتح على البحر الأسود.',
  'The tomb of Mehmed the Conqueror\'s salt master; visitors taste salt left on its wall.': 'ضريح أمين الملح لدى السلطان محمد الفاتح؛ يتذوّق الزوار الملح الموضوع على جداره.',
  'A vast building held to be Europe\'s largest wooden structure, an orphanage from 1903 to 1964.': 'مبنى ضخم يُعدّ أكبر بناء خشبي في أوروبا، كان دارًا للأيتام بين 1903 و1964.',
  'Barracks from the reign of Mustafa III; for years a dried-food market, a library since 2023.': 'ثكنة من عهد مصطفى الثالث؛ كانت لسنوات سوقًا للمواد الغذائية الجافة، وأصبحت مكتبة منذ 2023.',
  'A square fountain where armies and caravans setting off east were seen off.':
      'سبيل ميداني كان يُودَّع عنده الجيش والقوافل المتجهة شرقًا.',
  'A fountain built in Üsküdar in 1670 by Abbas Ağa, chief of the palace eunuchs.':
      'سبيل بناه عباس آغا، رئيس أغوات القصر، في أسكودار عام 1670.',
  'The ten-spouted Beykoz fountain, on the site of a Byzantine fountain.':
      'سبيل بيكوز ذو الصنابير العشرة، قائم في موضع سبيل بيزنطي.',
  'A fountain built in 1793-1794 by Ladikli Ahmed Ağa, a valet of Selim III.':
      'سبيل بناه لاديكلي أحمد آغا، أحد خدم سليم الثالث، في 1793-1794.',
  'Kadıköy\'s oldest known fountain, from Süleyman\'s reign, with separate troughs for animals.': 'أقدم سبيل معروف في قاضي كوي، من عهد سليمان القانوني، وله أحواض منفصلة للدواب.',
  'A staging-post fountain for caravans at the old checkpoint on Istanbul\'s eastern edge.':
      'سبيل محطة للقوافل عند نقطة التفتيش القديمة على الحد الشرقي لإسطنبول.',
  'An Empire-style fountain of 1819 in the wall of the Takkeci İbrahim Ağa Mosque.': 'سبيل على الطراز الإمبراطوري من عام 1819 في جدار مسجد تكّه جي إبراهيم آغا.',
  'An Ottoman fountain with shell carvings, built by the wife of a Janissary officer.':
      'سبيل عثماني بنقوش صدفية بنته زوجة ضابط إنكشاري.',
  'A staging fountain on the Damascus-Baghdad caravan road that gave its name to the neighbourhood.':
      'سبيل محطة على طريق القوافل إلى دمشق وبغداد، أعطى اسمه للحي.',
  'An Ottoman fountain named after the goose carved on its face, which gave its name to the district.':
      'سبيل عثماني سُمّي بنقش الإوزة على واجهته، وأعطى اسمه للحي.',
  'A pillar fountain of 1749-1750 in Beykoz meadow that still runs.':
      'سبيل عمودي في مرج بيكوز يعود إلى 1749-1750 وما زال يجري.',
  'The building of the Ottoman Public Debt Administration, home to İstanbul Erkek Lisesi since 1933.':
      'مبنى إدارة الديون العمومية العثمانية، وفيه ثانوية إسطنبول منذ 1933.',
  'Annex palaces built for the dynasty between Çırağan and Ortaköy; Abdülaziz\'s last residence.': 'قصور ملحقة بُنيت للأسرة العثمانية بين جراغان وأورتاكوي؛ آخر مقام للسلطان عبد العزيز.',
  'The Ottoman Mecidiye Barracks, now the Faculty of Architecture of İTÜ.': 'ثكنة المجيدية العثمانية، وهي اليوم كلية العمارة في جامعة إسطنبول التقنية.',
  'At 442 metres Istanbul\'s second-highest hill, a picnic forest where two forest types meet.': 'تلة علم داغ بارتفاع 442 مترًا، ثاني أعلى نقطة في إسطنبول، وغابة يلتقي فيها نوعان من الأحراج.',
  'A pavilion with 15th-century roots where the sultan saw off armies setting out on campaign.': 'كشك تعود جذوره إلى القرن الخامس عشر، كان السلطان يودّع منه الجيوش الخارجة إلى الحرب.',
  'The former grove of Yıldız Palace, with the Malta and Çadır pavilions.':
      'حرش قصر يلدز السابق، وفيه كشكا مالطا وتشادر.',
  'Capital of the Late Hittite kingdom of Sam\'al, a 40-hectare city 3,000 years ago.': 'عاصمة مملكة سمأل الحثية المتأخرة، مدينة مساحتها 40 هكتارًا قبل 3 آلاف عام.',
  'An ancient city on the Euphrates, from the Copper Age to Rome, at its height in the Late Hittite period.': 'مدينة قديمة على الفرات من العصر النحاسي حتى الرومان، ازدهرت في العصر الحثي المتأخر.',
  'One of the largest mounds of the İslahiye plain, excavated and laid out for visitors.':
      'من أكبر التلال الأثرية في سهل إصلاحية، نُقّب ورُتّب لاستقبال الزوار.',
  'One of the large mounds of the Sakçagözü plain; its first settlement lies 6 metres below today\'s plain.': 'من التلال الأثرية الكبيرة في سهل صقجه كوزو؛ أول استيطان فيه يقع اليوم تحت مستوى السهل بستة أمتار.',
  'A mid-sized mound of the plain, also known in the literature as Sakçagözü.':
      'تلّ أثري متوسط الحجم في السهل، يُعرف في المراجع أيضًا باسم صقجه كوزو.',
  'A museum set up in the city\'s former water distribution centre.':
      'متحف أُقيم في مركز توزيع المياه القديم في المدينة.',
  'The hill at the edge of Zeugma, home of the sanctuary of Tyche, goddess of fortune.':
      'التلة على طرف زيوغما، وفيها كان حرم تيخي إلهة الحظ.',
  'A pilgrimage site on the hill overlooking the Black Sea mouth of the Bosphorus, known for its 17-metre grave.': 'مزار على التلة المطلة على مدخل البوسفور من البحر الأسود، يُعرف بقبره البالغ طوله 17 مترًا.',
  'A tomb in Boyacı quarter attributed to the Prophet Joshua and Pir Sefa, one of the city\'s places of pilgrimage.':
      'ضريح في حي بوياجي يُنسب إلى النبي يوشع وبير صفا، من مزارات المدينة.',
  'A stage born from the old Mıstık Cinema in Beşiktaş; one of the key names of Turkish comedy and cinema.': 'مسرح وُلد من سينما مِستِك القديمة في بشكتاش؛ من أهم عناوين الكوميديا والسينما التركية.',
  'Küçükçekmece\'s culture centre; State Theatres plays are also staged here.': 'المركز الثقافي في كوتشوك تشكمجة؛ تُعرض فيه أيضًا مسرحيات المسارح الحكومية.',
  'Ataşehir\'s culture centre; its Halit Akçatepe Stage also hosts State Theatres plays.': 'المركز الثقافي في أتاشهير؛ يستضيف مسرح خالد أكتشاتبه أيضًا مسرحيات المسارح الحكومية.',
  'A culture centre in İçerenköy; its Şener Şen Stage also hosts State Theatres plays.': 'مركز ثقافي في إيتشيرنكوي؛ يستضيف مسرح شنر شن أيضًا مسرحيات المسارح الحكومية.',
  'A culture centre in Fatih named after Akşemsettin, teacher of Sultan Mehmed the Conqueror.':
      'مركز ثقافي في الفاتح يحمل اسم آق شمس الدين، معلّم السلطان محمد الفاتح.',
  'Bahçelievler\'s culture centre and theatre stage, named after the thinker Nurettin Topçu.':
      'المركز الثقافي ومسرح بهتشه ليفلر، يحمل اسم المفكر نور الدين طوبتشو.',
  'The Istanbul State Theatre\'s Main Stage and Studio Stage at Torun Center.': 'المسرح الكبير ومسرح الاستوديو التابعان لمسرح إسطنبول الحكومي في مركز تورون.',
  'A museum in a collector\'s home showing tonnes of banknotes and coins.':
      'متحف في بيت جامع عملات يعرض أطنانًا من الأوراق والعملات المعدنية.',
  'A Gaziantep restaurant that guidebooks recommend for beyran.':
      'مطعم في غازي عنتاب توصي به الأدلة لتذوق البيران.',
  'The house of Mersin\'s long-established Atat family, restored as a restaurant.':
      'بيت عائلة آتات العريقة في مرسين، رُمم ليصبح مطعمًا.',
  'Thousands of years of Mersin\'s finds, from Yumuktepe to Soli, under one roof.':
      'آلاف السنين من لقى مرسين، من يوموك تبه إلى سولي، تحت سقف واحد.',
  'A 16th-century mosque grand vizier Sokullu Mehmed Pasha had Mimar Sinan build.': 'مسجد من القرن السادس عشر كلّف الصدر الأعظم صوقللي محمد باشا المعمار سنان ببنائه.',
  'A Catholic church built between 1898 and 1902 to a plan sent from the Vatican.':
      'كنيسة كاثوليكية بُنيت بين 1898 و1902 وفق مخطط أُرسل من الفاتيكان.',
  'A fountain built by Sheikh İsmail in 1906, whose inscription encodes its date.':
      'سبيل بناه الشيخ إسماعيل عام 1906، ونقشه يخفي تاريخ بنائه.',
  'A mosque built by the Dulkadir bey Alaüddevle Bozkurt Bey and rebuilt in 1901.':
      'مسجد بناه بك ذي القدر علاء الدولة بوزقورت بك وأُعيد بناؤه عام 1901.',
  'A museum set up in the Pekmezci family\'s old soap and grape molasses workshop.':
      'متحف أُقيم في ورشة الصابون ودبس العنب القديمة لعائلة بكمزجي.',
  'An 18th-century Armenian church, now a cultural centre; few details are known.': 'كنيسة أرمنية من القرن الثامن عشر، واليوم مركز ثقافي؛ التفاصيل المعروفة قليلة.',
  'An 18th-century han with an inscribed monumental gate; no further information.':
      'خان من القرن الثامن عشر ببوابة ضخمة منقوشة؛ لا معلومات أخرى.',
  'The first monumental work of Ottoman Baroque, at the gate of the Grand Bazaar.':
      'أول عمل ضخم من الباروك العثماني، عند بوابة السوق الكبير.',
  'A complex mosque completed in 1564, unique for its vaults that open like a fan.':
      'مسجد مجمع اكتمل عام 1564، فريد بقبوه المنفتح كالمروحة.',
  'A former Byzantine church turned mosque, at the foot of the Aqueduct of Valens.':
      'كنيسة بيزنطية سابقة تحولت إلى مسجد، عند سفح قناة فالنس.',
  'A meat restaurant in Suyabatmaz known for its minced-meat and aubergine kebabs.':
      'مطعم لحوم في سويا باتماز مشهور بكباب اللحم المفروم والباذنجان.',
  'A stone bridge Mimar Sinan completed in 1560, on the site of Byzantine bridges.':
      'جسر حجري أتمه المعمار سنان عام 1560 في موضع جسور بيزنطية.',
  'A han about 500 years old facing the castle; today a restaurant and small hotel.':
      'خان عمره نحو 500 عام مقابل القلعة؛ واليوم مطعم وفندق صغير.',
  'A market of 4,000 shops founded under Mehmed the Conqueror to fund Hagia Sophia.':
      'سوق من 4000 محل تأسس في عهد محمد الفاتح لتمويل آيا صوفيا.',
  'A mosque going back to the Mamluk period, the 14th century, known by many names.':
      'مسجد يعود إلى العهد المملوكي في القرن الرابع عشر، يُعرف بأسماء كثيرة.',
  'A madrasa built in 1713; it has been used as a student dormitory since the 1950s.':
      'مدرسة بُنيت عام 1713؛ تُستخدم سكنًا للطلاب منذ خمسينيات القرن العشرين.',
  'A museum of foundation treasures and carpets in a four-century-old Mevlevi lodge.':
      'متحف لكنوز الأوقاف والسجاد في تكية مولوية عمرها أربعة قرون.',
  'A natural history museum inside the zoo, with some 700 exhibits from 550 species.': 'متحف للتاريخ الطبيعي داخل حديقة الحيوان، فيه نحو 700 معروضة من 550 نوعًا.',
  'The city\'s historic railway station, from the architecture of the early Republic.':
      'محطة القطار التاريخية في المدينة، من عمارة أوائل الجمهورية.',
  'The palace Mehmed the Conqueror built between 1460 and 1478, a museum since 1924.':
      'القصر الذي بناه محمد الفاتح بين 1460 و1478، متحف منذ عام 1924.',
  'An old mosque at the foot of the castle, known for its minaret with two balconies.':
      'مسجد قديم عند سفح القلعة، مشهور بمئذنته ذات الشرفتين.',
  'The house in Moda where Barış Manço lived from 1984 until his death, now a museum.':
      'البيت في مودا الذي عاش فيه باريش مانتشو من 1984 حتى وفاته، واليوم متحف.',
  'A madrasa built by Mimar Sinan in 1559; a centre for traditional crafts since 1989.':
      'مدرسة بناها المعمار سنان عام 1559؛ مركز للحرف التقليدية منذ عام 1989.',
  'A mansion built in Bey Mahallesi in 1856 that was once the Iranian trade consulate.':
      'قصر بُني في حي بيه عام 1856 وكان يومًا القنصلية التجارية الإيرانية.',
  'A tradesmen\'s restaurant in Eyüpoğlu making lahmacun and kebab.':
      'مطعم شعبي في أيوب أوغلو يصنع اللحم بعجين والكباب.',
  'An open-air museum full of stone works inside the castle on the hill above the sea.': 'متحف في الهواء الطلق مليء بالأعمال الحجرية داخل القلعة على التل المطل على البحر.',
  'A building raised in 1909 by the tobacco merchant Bayaz Ahmet Efendi, the city museum since 2009.': 'مبنى شيده تاجر التبغ بياض أحمد أفندي عام 1909، وهو متحف المدينة منذ 2009.',
  'Sultan Ahmed I\'s mosque, with six minarets and more than twenty-one thousand tiles.':
      'مسجد السلطان أحمد الأول، بست مآذن وأكثر من واحد وعشرين ألف بلاطة.',
  'The 17th-century market of the New Mosque complex, also known as the Valide Bazaar.':
      'سوق مجمع الجامع الجديد من القرن السابع عشر، يُعرف أيضًا بسوق الوالدة.',
  'The 636-metre stone bridge Mimar Sinan built across the mouth of Lake Büyükçekmece.': 'الجسر الحجري بطول 636 مترًا الذي بناه المعمار سنان عند مصب بحيرة بيوك تشكمجة.',
  'Turkey\'s first museum of modern and contemporary art, in a building by Renzo Piano.':
      'أول متحف للفن الحديث والمعاصر في تركيا، في مبنى صممه رينزو بيانو.',
  'A baklava shop opened by Güllü Çelebi in 1871 and run today by the sixth generation.':
      'محل بقلاوة افتتحه غوللو تشلبي عام 1871 ويديره اليوم الجيل السادس.',
  'A cheese museum and restaurant set up in one of the city\'s oldest double bathhouses.':
      'متحف ومطعم للجبن في أحد أقدم الحمامات المزدوجة في المدينة.',
  'A fifteen-hundred-year-old building known for its 14th-century mosaics and frescoes.': 'مبنى عمره ألف وخمسمئة عام مشهور بفسيفساء ولوحات جدارية من القرن الرابع عشر.',
  'A mosque named in a record from 1645, enlarged twice as its congregation outgrew it.':
      'مسجد ورد ذكره في سجل من عام 1645، وُسّع مرتين حين ضاق بالمصلين.',
  'The city\'s first museum, with a collection from the Palaeolithic to the Ottoman era.':
      'أول متحف في المدينة، بمجموعة من العصر الحجري القديم حتى العهد العثماني.',
  'The synagogue where Antep\'s Jewish community prayed for centuries, restored in 2012.':
      'الكنيس الذي صلّت فيه الجالية اليهودية في عنتاب قرونًا، رُمم عام 2012.',
  'A fortress enclosing the towers of the Golden Gate, first a treasury, then a dungeon.':
      'حصن يحيط بأبراج البوابة الذهبية، كان خزانة ثم سجنًا.',
  'A museum telling the history of Antep cuisine, in a 1904 mansion south of the castle.':
      'متحف يروي تاريخ مطبخ عنتاب، في قصر من عام 1904 جنوب القلعة.',
  'A tradesmen\'s restaurant on Hamdi Kutlar Street cooking 15-20 Antep dishes every day.':
      'مطعم حرفيين في شارع حمدي كوتلار يطهو 15 إلى 20 طبقًا عنتابيًا كل يوم.',
  'An ancient city of the Greek and Byzantine periods on the shore of Lake Küçükçekmece.':
      'مدينة قديمة من العصرين اليوناني والبيزنطي على شاطئ بحيرة كوتشوك تشكمجة.',
  'Recorded as the Nakip Han in 1756; shops line two of its sides; awaiting restoration.': 'سُجل باسم خان نقيب عام 1756؛ تصطف المحلات على جانبين منه؛ ينتظر الترميم.',
  'A han built for travellers in 1873-78, now the Living Museum where craft masters work.': 'خان بُني للمسافرين بين 1873 و1878، واليوم المتحف الحي حيث يعمل الحرفيون.',
  'A mosque in the middle of Silivri, built by Grand Vizier Piri Mehmed Pasha in 1530-31.':
      'مسجد وسط سيليفري بناه الصدر الأعظم بيري محمد باشا في 1530-1531.',
  'A restaurant below the castle, in the Eminoğlu Mansion, making liver and other kebabs.':
      'مطعم أسفل القلعة في قصر أمين أوغلو، يصنع كباب الكبدة وأنواعًا أخرى.',
  'A Byzantine church in the outer court of Topkapı Palace, never converted into a mosque.':
      'كنيسة بيزنطية في الفناء الخارجي لقصر طوب قابي، لم تُحوَّل قط إلى مسجد.',
  'A cistern in Binbirdirek; its date and builder are not recorded; there is a light show.':
      'صهريج في بينبيرديرك؛ تاريخه وبانيه غير مسجلين؛ فيه عرض ضوئي.',
  'A covered market built in the early 18th century, where butchers worked for many years.':
      'سوق مسقوف بُني في أوائل القرن الثامن عشر، عمل فيه الجزارون سنوات طويلة.',
  'A historic mansion in Bey Mahallesi where Atatürk is remembered to have stayed in 1933.':
      'قصر تاريخي في حي بيه يُذكر أن أتاتورك أقام فيه عام 1933.',
  'A long-standing fish restaurant on the Kuzguncuk shore with its own encyclopedia entry.':
      'مطعم سمك عريق على شاطئ كوزغونجوك له مدخل في الموسوعة.',
  'The first opera house on the Asian side; it worked as a cinema for nearly eighty years.':
      'أول دار أوبرا في الجانب الآسيوي؛ عملت سينما قرابة ثمانين عامًا.',
  'A Byzantine palace at the corner of the land walls, later a tile workshop, now a museum.':
      'قصر بيزنطي عند زاوية الأسوار البرية، صار ورشة بلاط ثم متحفًا اليوم.',
  'A listed bank building, an example of Antep\'s early 20th-century cut-stone architecture.': 'مبنى مصرف مسجل، مثال على عمارة الحجر المنحوت في عنتاب أوائل القرن العشرين.',
  'One of Antep\'s historic neighbourhoods, with stone mansions, narrow streets and museums.':
      'أحد أحياء عنتاب التاريخية، بقصوره الحجرية وأزقته الضيقة ومتاحفه.',
  'A han with roots in the 16th century, now home to craft workshops and the Baklava Museum.': 'خان تعود جذوره إلى القرن السادس عشر، ويضم اليوم ورشًا حرفية ومتحف البقلاوة.',
  'The museum founded as the Imperial Museum, home of the Sarcophagus of the Mourning Women.':
      'المتحف الذي تأسس باسم المتحف السلطاني، وفيه تابوت النائحات.',
  'Builder and date unknown; repaired in 1741 and rebuilt in 1822; most of it cannot be used.': 'الباني والتاريخ مجهولان؛ رُمم عام 1741 وأُعيد بناؤه عام 1822؛ معظمه غير صالح للاستخدام.',
  'One of the city\'s first modern hospitals, founded in 1879 and still working as a hospital.': 'من أوائل المستشفيات الحديثة في المدينة، تأسس عام 1879 ولا يزال يعمل مستشفى.',
  'The largest complex of the 16th century, built by Mimar Sinan for Suleiman the Magnificent.':
      'أكبر مجمع في القرن السادس عشر، بناه المعمار سنان لسليمان القانوني.',
  'The Metropolitan Municipality\'s culinary centre keeping nearly forgotten Antep dishes alive.':
      'مركز الطهي التابع لبلدية العاصمة، يحيي أطباق عنتاب المنسية تقريبًا.',
  'An Ottoman bathhouse on Eski Saray Street, of which a small part of the hot room still stands.': 'حمام عثماني في شارع إسكي سراي، لا يزال قائمًا منه جزء صغير من الغرفة الساخنة.',
  'Run by Beltur, the Istanbul municipality\'s café company; affordable and municipally inspected.': 'تديره بلتور، شركة مقاهي بلدية إسطنبول؛ بأسعار معقولة وتحت رقابة البلدية.',
  'Sinan\'s small mosque at the east end of the bridge, with a minaret carved from a single stone.':
      'مسجد سنان الصغير عند الطرف الشرقي للجسر، بمئذنة منحوتة من حجر واحد.',
  'The 16th-century bathhouse of the Lala Mustafa Pasha complex, now a museum about bath culture.': 'حمام مجمع لالا مصطفى باشا من القرن السادس عشر، واليوم متحف عن ثقافة الحمام.',
  'The cape with the lighthouse that has shone every night since 1837, facing the Sea of Marmara.':
      'الرأس الذي فيه منارة تضيء كل ليلة منذ عام 1837، مطلًا على بحر مرمرة.',
  'The mosque Suleiman the Magnificent had Sinan build for his son Şehzade Mehmed, who died young.': 'المسجد الذي كلّف سليمان القانوني سنانَ ببنائه لابنه الأمير محمد الذي توفي شابًا.',
  'A castle rising on the mound in the heart of the city, repaired and enlarged over the centuries.':
      'قلعة تعلو التل في قلب المدينة، رُممت ووُسعت على مر القرون.',
  'An ethnography museum in an Antep house built at the start of the last century in Bey Mahallesi.':
      'متحف إثنوغرافيا في بيت عنتابي بُني مطلع القرن الماضي في حي بيه.',
  'One of the city\'s oldest mosques, dating back to the Seljuk period according to its inscription.':
      'من أقدم مساجد المدينة، يعود إلى العهد السلجوقي بحسب نقشه.',
  'A restaurant in Derekenarı at the foot of the castle, known for its kelle paça and lamb kulbastı.': 'مطعم في ديره كناري عند سفح القلعة، مشهور بالكلة باتشا وكولباستي لحم الضأن.',
  'A bedesten with 72 shops, built in 1865 and named after bones found while digging its foundations.': 'بدستان من 72 محلًا، بُني عام 1865 وسُمي باسم عظام وُجدت أثناء حفر أساساته.',
  'A museum telling Antep\'s resistance in the War of Independence in a historic twelve-room building.': 'متحف يروي مقاومة عنتاب في حرب الاستقلال، في مبنى تاريخي من اثنتي عشرة غرفة.',
  'Beltur\'s restaurant in a historic pavilion in Emirgan Grove; affordable and municipally inspected.': 'مطعم بلتور في جناح تاريخي في غابة أميرغان؛ بأسعار معقولة وتحت رقابة البلدية.',
  'The mosque Bayezid II built between 1497 and 1506, with minarets standing apart from the building.': 'المسجد الذي بناه بايزيد الثاني بين 1497 و1506، بمآذن قائمة بمعزل عن المبنى.',
  'The Göğüş family\'s seasonal Antep cuisine, in the same building as the Panorama December 25 Museum.': 'مطبخ عنتاب الموسمي لعائلة غوغوش، في المبنى نفسه مع متحف بانوراما 25 ديسمبر.',
  'A bazaar in the Cedid Mehmed Efendi Madrasa, with a different traditional art practised in each room.':
      'سوق في مدرسة جديد محمد أفندي، يُمارَس في كل غرفة منه فن تقليدي مختلف.',
  'Gaziantep\'s first Michelin-starred restaurant, in a stone mansion over 130 years old in Bey Mahallesi.': 'أول مطعم حائز نجمة ميشلان في غازي عنتاب، في قصر حجري عمره أكثر من 130 عامًا في حي بيه.',
  'A mosque mentioned in a document from 1557, called Tahtalı ("wooden") because it was first built of wood.': 'مسجد ورد في وثيقة من عام 1557، سُمي تختالي ("الخشبي") لأنه بُني أولًا من الخشب.',
  'A building raised in the 19th century as the Church of the Virgin Mary, later used as a prison and a mosque.': 'مبنى شُيد في القرن التاسع عشر كنيسةً للسيدة العذراء، ثم استُخدم سجنًا ومسجدًا.',
  'A museum and research centre with the books and belongings of Ali İhsan Göğüş, Turkey\'s first Minister of Tourism.': 'متحف ومركز أبحاث يضم كتب علي إحسان غوغوش، أول وزير سياحة في تركيا، ومقتنياته.',
  'The site of the Hippodrome of Constantinople; the Obelisk, the Walled Obelisk and the Serpent Column stand here.':
      'موقع ميدان سباق القسطنطينية؛ وفيه المسلة والمسلة المبنية وعمود الأفاعي.',
  'A museum on Derekenarı Street telling the defence of Antep through large oil paintings and objects donated by veterans.': 'متحف في شارع ديره كناري يروي الدفاع عن عنتاب بلوحات زيتية كبيرة وأشياء تبرع بها المحاربون القدامى.',
  'An 1850 travellers\' han; restored by the Metropolitan Municipality in 2024, with shops below; little is known of its story.': 'خان للمسافرين من عام 1850؛ رممته بلدية العاصمة عام 2024، وفي أسفله محلات؛ لا يُعرف الكثير عن قصته.',
  'A museum that starts at the castle entrance and continues into the gallery, telling the defence of Antep with paintings, sculptures and models.': 'متحف يبدأ عند مدخل القلعة ويمتد إلى الرواق، يروي الدفاع عن عنتاب باللوحات والمنحوتات والمجسمات.',
  'The Burgazada house where Sait Faik spent his last years, a museum since 1959.': 'منزل جزيرة برغاز الذي قضى فيه الكاتب سعيد فائق سنواته الأخيرة، وهو متحف منذ عام 1959.',
  'The Heybeliada house where the writer Hüseyin Rahmi Gürpınar lived from 1912 to 1944.': 'منزل جزيرة هيبيلي الذي عاش فيه الكاتب حسين رحمي غوربينار من 1912 إلى 1944.',
  'A Byzantine castle taken in the time of Orhan Gazi, now a first-degree archaeological site.': 'قلعة بيزنطية فُتحت في عهد أورهان غازي، وهي اليوم موقع أثري من الدرجة الأولى.',
  'A four-storey watchtower castle on Ocaklı Island off the Şile shore.':
      'قلعة مراقبة من أربعة طوابق على جزيرة أوجاكلي قبالة ساحل شيلة.',
  'Istanbul\'s first animal-themed museum, with cat figures, toys and books from Sunay Akın\'s collection.': 'أول متحف في إسطنبول مخصص للحيوانات، يضم تماثيل القطط والألعاب والكتب من مجموعة سوناي آكين.',
  'Old toys and first-edition fairy-tale books in a building shaped like a pop-up book.':
      'ألعاب قديمة وطبعات أولى من كتب الحكايات في مبنى على شكل كتاب منبثق.',
  'Lighting and heating objects from stone lamps to Beykoz glass lamps, in a 19th-century mansion.': 'أدوات الإضاءة والتدفئة من المصابيح الحجرية إلى قناديل بيكوز، في قصر من القرن التاسع عشر.',
  'A museum of Ottoman archery with original bows, arrows, quivers and thumb rings.':
      'متحف للرماية العثمانية يضم أقواسًا وسهامًا وجعابًا وخواتم إبهام أصلية.',
  'Room 101 of the Pera Palace Hotel, where Atatürk stayed, turned into a museum.': 'الغرفة 101 في فندق بيرا بالاس التي أقام فيها أتاتورك، وقد حُوّلت إلى متحف.',
  'A museum of kitchen culture and everyday objects, from water taps to cookware.':
      'متحف لثقافة المطبخ وأدوات الحياة اليومية، من الصنابير إلى أواني الطبخ.',
  'Dondurmacı ve cezeryeci': 'محل مثلجات وجزرية',
  'Belediye gastronomi konağı': 'قصر فن الطهو البلدي',
  'Tantunici': 'مطعم طنطوني',
  'Humusçu': 'مطعم حمص',
  'A long-standing Mersin shop on Silifke Street making cezerye, kerebiç and ice cream since 1960.': 'محل عريق في مرسين بشارع سيليفكه يصنع الجزرية والكربيچ والمثلجات منذ عام 1960.',
  'A Michelin Bib Gourmand regional culinary house run by Mersin Metropolitan Municipality in a restored stone mansion.': 'قصر حجري مرمم تديره بلدية مرسين الكبرى ويقدم المطبخ المحلي، حائز جائزة بيب غورماند من ميشلان.',
  'A municipal social-facility restaurant on the Yenişehir seafront run by Mersin Metropolitan Municipality.':
      'مطعم منشأة اجتماعية بلدية على ساحل يني شهير تديره بلدية مرسين الكبرى.',
  'A municipal social-facility café along the Kültür Parkı seafront operated by Mersin Metropolitan Municipality.': 'مقهى منشأة اجتماعية بلدية على ساحل متنزه الثقافة تديره بلدية مرسين الكبرى.',
  'The central Akdeniz shop of a long-standing Mersin tantuni house founded in 1964 on Büyük Hamam Street.': 'المحل المركزي في أكدينيز لمطعم طنطوني عريق في مرسين تأسس عام 1964 في شارع الحمام الكبير.',
  'The 1886 terminus of the Adana–Mersin railway; the current station building dates from 1955.': 'المحطة النهائية لخط سكة حديد أضنة–مرسين التي افتُتحت عام 1886؛ ويعود مبناها الحالي إلى عام 1955.',
  'Established in 1829–1830, Mersin\'s oldest known square and first trading ground.':
      'أقدم ساحة معروفة وأول سوق تجارية في مرسين، تأسست بين عامي 1829 و1830.',
  'An early-20th-century former Metropolitan Municipality building being converted into the City Museum.': 'مبنى البلدية الكبرى السابق من مطلع القرن العشرين، ويجري تحويله إلى متحف المدينة.',
  'A 19th-century mansion on Uray Street being restored as the Mersin Culinary Culture House.': 'قصر من القرن التاسع عشر في شارع أوراي، يجري ترميمه ليصبح بيت ثقافة مطبخ مرسين.',
  'An Ottoman mosque built in 1870 beside the 1865 fountain of Sultan Abdülaziz.': 'مسجد عثماني بُني عام 1870 بجانب السبيل الذي أنشأه السلطان عبد العزيز عام 1865.',
  'A monument in Atatürk Park honouring the sailors and aviators lost in the 1941 Refah tragedy.': 'نصب تذكاري في متنزه أتاتورك تكريمًا للبحارة والطيارين الذين قضوا في مأساة السفينة رفاه عام 1941.',
  'A broad coastal city park along the Mersin seafront with walking paths and green spaces.': 'متنزه ساحلي واسع على امتداد واجهة مرسين البحرية يضم ممرات مشي ومساحات خضراء.',
  'A coastal nature park in Davultepe, Mezitli, also known as 100. Yıl (Gümüşkum) Nature Park.': 'متنزه طبيعي ساحلي في دافول تيبيه بميزيتلي، يُعرف أيضًا باسم متنزه 100 عام (غوموشكوم).',
  'Ruins of a historic castle located in the Tece area of Mezitli.':
      'أطلال قلعة تاريخية تقع في منطقة تيجي بمقاطعة ميزيتلي.',
  'A municipal social-facility café in Kültür Park operated by Mersin Metropolitan Municipality\'s Denizkızı company.': 'مقهى منشأة اجتماعية بلدية في متنزه الثقافة تديره شركة دينيزكيزي التابعة لبلدية مرسين الكبرى.',
  'A municipal social-facility café near the Mersin Archaeology and Naval Museums.':
      'مقهى منشأة اجتماعية بلدية قرب متحفي الآثار والبحرية في مرسين.',
  'A municipal social-facility café in Kültür Mahallesi, Akdeniz, run by Mersin Metropolitan Municipality.': 'مقهى منشأة اجتماعية بلدية في حي كولتور بأكدينيز تديره بلدية مرسين الكبرى.',
  'A multi-layered archaeological mound in Tarsus spanning from the Neolithic to the Islamic period.': 'تل أثري متعدد الطبقات في طرسوس يمتد تاريخه من العصر الحجري الحديث حتى العصور الإسلامية.',
  'The sole surviving gate of Tarsus\'s historic city walls, named after Queen Cleopatra VII.': 'البوابة الوحيدة الباقية من أسوار طرسوس التاريخية، وسُمّيت نسبةً إلى الملكة كليوباترا السابعة.',
  'A historic basilica in Tarsus preserved as a memorial museum to St. Paul, on the UNESCO Tentative List.': 'كنيسة تاريخية في طرسوس محفوظة كمتحف تذكاري للقديس بولس، ومدرجة على القائمة المؤقتة لليونسكو.',
  'A revered shrine and mosque complex in Tarsus traditionally believed to hold the tomb of the Prophet Daniel.': 'مقام ومسجد في طرسوس يُعتقد تقليديًا أنه يضم قبر النبي دانيال عليه السلام.',
  'A historic 1579 congregational mosque built by the Ramadanids in the heart of Tarsus.':
      'مسجد جامع تاريخي يعود لعام 1579 شيّده بنو رمضان في قلب مدينة طرسوس.',
  'A 1557 stone courtyard madrasa from the Ramadanid period near Tarsus Grand Mosque.': 'مدرسة تاريخية ذات فناء حجري تعود لعام 1557 من عصر بني رمضان قرب الجامع الكبير بطرسوس.',
  'A 1579 covered bazaar next to Tarsus Grand Mosque, today housing local crafts and regional goods.': 'سوق مغطى يعود لعام 1579 بجوار الجامع الكبير بطرسوس يضم اليوم حرفًا يدوية ومنتجات محلية.',
  'Tarsus\'s oldest mosque, converted in 1415 from a 12th-century Gothic church.': 'أقدم مسجد في طرسوس، حُوّل عام 1415 من كنيسة قوطية تعود للقرن الثاني عشر.',
  'A historic bathhouse in central Tarsus linked by folklore to the Anatolian legend of Shahmaran.': 'حمام تاريخي في وسط طرسوس يرتبط في التراث الشعبي بأسطورة شاهمران الأناضولية.',
  'An excavated basalt-paved ancient Roman street in the centre of Tarsus.':
      'طريق روماني أثري مرصوف بالبازلت كُشف عنه في وسط مدينة طرسوس.',
  'A monumental Roman temple ruin in Tarsus, among the largest surviving temple podiums in Anatolia.': 'أطلال معبد روماني ضخم في طرسوس، يُعد من أكبر بقايا المعابد الرومانية في الأناضول.',
  'A historic stone bridge commissioned in the 6th century by Byzantine Emperor Justinian I.': 'جسر حجري تاريخي أمر ببنائه الإمبراطور البيزنطي جستنيان الأول في القرن السادس الميلادي.',
  'A late-19th-century stone clock tower standing beside the northeast corner of Tarsus Grand Mosque.': 'برج ساعة حجري من أواخر القرن التاسع عشر يقع عند الزاوية الشمالية الشرقية للجامع الكبير بطرسوس.',
  'A historic school founded in 1888 in Tarsus with a preserved late-19th-century campus.': 'مؤسسة تعليمية عريقة تأسست عام 1888 في طرسوس وتتميز بحرمها التاريخي المحفوظ.',
  'A historic Ottoman-era mosque in Tarsus\'s Kızılmurat quarter endowed by Miralay Ahmet Bey.': 'مسجد تاريخي من العصر العثماني في حي قزل مراد بطرسوس أوقفه ميرالاي أحمد بك.',
  'Tarsus\'s archaeology and ethnography museum showcasing finds from Gözlükule and surrounding Cilicia.': 'متحف طرسوس للآثار والإثنوغرافيا ويضم مكتشفات من تل غوزلوكولي ومحيط قيليقية.',
  'An open-air memorial park in Tarsus preserving the historic Gallipoli minelayer Nusret.': 'متنزه ثقافي مفتوح في طرسوس يعرض سفينة زراعة الألغام التاريخية نصرت من معركة جناق قلعة.',
  'A scenic 4–5 m waterfall on the Berdan (Kydnos) River surrounded by ancient rock-cut tombs.': 'شلال طبيعي على نهر بردان (كيدنوس) بارتفاع 4–5 أمتار تحيط به مقابر صخرية أثرية.',
  'A pilgrimage cave northwest of Tarsus revered by both Muslims and Christians as the Cave of the Seven Sleepers.': 'كهف ديني شمال غرب طرسوس يُقدَّس لدى المسلمين والمسيحيين بوصفه كهف أصحاب الكهف.',
  'A natural dripstone cave about 10 km northwest of Tarsus formed along marble and limestone strata.': 'كهف طبيعي يقع على بُعد نحو 10 كم شمال غرب طرسوس ويتميز بتكويناته الكلسية من الصواعد والهوابط.',
  'A dramatic medieval cliffside castle overlooking the strategic Cilician Gates (Gülek Pass).': 'قلعة من العصور الوسطى تطل على ممر غولك (البوابات القيليقية) الاستراتيجي في جبال طوروس.',
  'Early-19th-century stone fortifications built by Ibrahim Pasha to defend the Cilician Gates.': 'تحصينات حجرية من القرن التاسع عشر بناها إبراهيم باشا لتأمين ممر غولك الجبلي.',
  'Ruins of a historic rural castle in Çavuşlu, Tarsus.':
      'أطلال قلعة تاريخية ريفية في تشافوشلو بمقاطعة طرسوس.',
  'Preserved 19th- and early-20th-century historic Tarsus houses with projecting wooden bays and courtyards.': 'منازل طرسوس التاريخية المحفوظة من القرنين التاسع عشر والعشرين بنوافذها الخشبية البارزة وأفنيتها.',
  'A historic Tarsus eatery serving traditional warm hummus across three generations since 1950.': 'مطعم عريق في طرسوس يقدم الحمص الساخن التقليدي عبر ثلاثة أجيال منذ عام 1950.',
  'A municipal social-facility café in Tarsus operated by Mersin Metropolitan Municipality\'s Denizkızı company.': 'مقهى منشأة اجتماعية بلدية في طرسوس تديره شركة دينيزكيزي التابعة لبلدية مرسين الكبرى.',
  'A hilltop medieval castle overlooking the southern slopes near Gözne plateau in Toroslar.': 'قلعة من العصور الوسطى تطل على المنحدرات الجنوبية قرب هضبة غوزنه في طوروسلار.',
  'One of the largest mountain castles around Mersin, perched on rocky heights in Toroslar.': 'من أكبر قلاع الجبال حول مرسين، تتربع فوق مرتفعات صخرية في منطقة تشاندير بطوروسلار.',
  'A historic watch-and-defence castle about 20 km north of central Mersin.':
      'قلعة مراقبة ودفاع تاريخية تقع على بُعد نحو 20 كم شمال وسط مرسين.',
  'A medieval watch castle situated in the Çamlıyayla highlands of the Taurus Mountains.':
      'قلعة مراقبة من العصور الوسطى تقع في مرتفعات تشاملي يايلا بجبال طوروس.',
  'The monumental castle of Lambron (Namrun) crowning a ridge above Çamlıyayla.': 'قلعة لامبرون (نامرون) المهيبة التي تتربع فوق مرتفع صخري في تشاملي يايلا.',
  'A small historic watch castle crowning an 890-metre peak in the Taurus Mountains.': 'قلعة مراقبة تاريخية صغيرة تتربع على قمة بارتفاع 890 مترًا في جبال طوروس.',
  'A ruined ancient watchtower known locally as Taş Kale in Kuzucubelen, Mezitli.': 'برج مراقبة أثري في كوزوجوبيلين بميزيتلي يُعرف محليًا باسم القلعة الحجرية (تاش كالي).',
  'Mersin\'s iconic sea castle built on an islet about 600 m off the Erdemli shore.': 'قلعة البحر الأيقونية في مرسين، مشيّدة على جزيرة صغيرة تبعد نحو 600 متر عن ساحل إردملي.',
  'The onshore fortress and ruins of ancient Korykos, on the UNESCO World Heritage Tentative List.': 'القلعة البرية وأطلال مدينة كوريكوس الأثرية المدرجة على القائمة المؤقتة للتراث العالمي لليونسكو.',
  'Ancient Kanytelis, famed for its early basilicas and reliefs built around a giant natural sinkhole.': 'مدينة كانيتيليس (قانلي ديفانه) الأثرية المبنية حول حفرة كارستية عملاقة وتضم بازيليكات ومنحوتات صخرية.',
  'A sprawling ancient Roman port city in Ayaş preserving a theatre, agora, baths and necropolis.': 'مدينة ميناء رومانية أثرية واسعة في أياش تضم مسرحًا وأغورا وحمامات ومقابر.',
  'Coastal Roman-era ruins in Kumkuyu preserving a multi-storey palace complex, cistern and bath.': 'أطلال ساحلية من العصر الروماني في كومكويو تضم مجمعًا متعدد الطوابق وصهريجًا وحمامًا.',
  'A 15-km ancient Roman aqueduct extended in Byzantine times to supply water along the Erdemli coast.': 'قناة مياه رومانية أثرية بطول نحو 15 كم استُكملت في العصر البيزنطي على ساحل إردملي.',
  'An ancient hilltop castle located south of Dağlı village in the Erdemli uplands.':
      'قلعة أثرية فوق مرتفع صخري جنوب قرية داغلي في مرتفعات إردملي.',
  'Ruins of an ancient fortification near Yeniyurt village in rural Erdemli.':
      'أطلال قلعة أثرية قرب قرية ييني يورت في ريف إردملي.',
  'Ruins of Hisarin (Hisar) Castle in the rural hills of Erdemli.':
      'أطلال قلعة حصارين (حصار) في التلال الريفية لمقاطعة إردملي.',
  'A rural ancient settlement in Erdemli named after its bull-head (bucranium) column reliefs.': 'مستوطنة أثرية ريفية في إردملي سُمّيت نسبةً إلى نقوش رؤوس الثيران على تيجان أعمدتها.',
  'An ancient site in the Olba Territorium hinterland north of Ayaş with temple, tower and tomb ruins.':
      'موقع أثري في نطاق أولبا شمال أياش يضم بقايا معبد وبرج ومقابر.',
  'The ancient settlement ruins of Emirzeli (İmirzeli) in the Erdemli hinterland.':
      'أطلال مستوطنة إميرزيلي (إيميرزيلي) الأثرية في مرتفعات إردملي.',
  'Ruins of an ancient rural settlement located in the Erdemli countryside.':
      'أطلال مستوطنة أثرية ريفية في تلال مقاطعة إردملي.',
  'A surviving Roman-period stone watchtower in rural Erdemli.':
      'برج مراقبة حجري من العصر الروماني في ريف إردملي.',
  'A Hellenistic-period stone watchtower in the Erdemli district.':
      'برج مراقبة حجري يعود للعصر الهلنستي في مقاطعة إردملي.',
  'A late Roman settlement ruin in the Erdemli hills north of Yemişkumu.':
      'أطلال مستوطنة من العصر الروماني المتأخر في تلال إردملي شمال يميشكومو.',
  'An extensive ancient city ruin near Tapureli village in Erdemli whose original name remains unknown.': 'أطلال مدينة أثرية واسعة قرب قرية تابوريلي في إردملي لا يزال اسمها الأصلي غير مؤكد.',
  'Ruins of Üçayaklı, a Roman–Byzantine rural estate (villa rustica) in Erdemli.':
      'أطلال أوتش أياكلي، وهي ضيعة ريفية رومانية بيزنطية في إردملي.',
  'Ancient rock-cut reliefs reached by a short trail between Veyselli and Yeniyurt villages in Erdemli.': 'نقوش صخرية أثرية تقع بين قريتي فيسيلي وييني يورت في إردملي ويُوصل إليها عبر مسار مشي.',
  'A rare surviving 19th-century Ottoman rural mosque in the highland village of Güzeloluk, Erdemli.': 'مسجد ريفي عثماني نادر من القرن التاسع عشر في قرية غوزيل أولوك المرتفعة بإردملي.',
  'A historic mausoleum near Ayaş regarded as one of the earliest Turkish monuments in Mersin.': 'ضريح تاريخي قرب أياش يُعد من أقدم الآثار التركية الباقية في ولاية مرسين.',
  'Ruins of a Hellenistic to early Byzantine settlement in the hills north of Kızkalesi.': 'أطلال مستوطنة من العصر الهلنستي إلى البيزنطي المبكر في التلال شمال قلعة البنت.',
  'Two dramatic limestone sinkholes near Narlıkuyu, the larger housing a 5th-century chapel inside its mouth.': 'حفرتان كارستيتان هائلتان قرب نارليكويو تضم الكبرى منهما كنيسة من القرن الخامس عند مدخلها.',
  'A 200-metre natural dripstone cave near Cennet and Cehennem sinkholes known for its humid microclimate.': 'كهف طبيعي بطول نحو 200 متر قرب حفرتي الجنة والنار يتميز بهوائه الرطب وتكويناته الكلسية.',
  'A small museum in Narlıkuyu preserving the 4th-century Roman bath mosaic of the Three Graces.': 'متحف صغير في نارليكويو يحفظ فسيفساء الحوريات الثلاث من حمام روماني يعود للقرن الرابع.',
  'Dramatic Roman-period human figure reliefs carved into the sheer walls of Şeytan Deresi canyon.': 'منحوتات صخرية بشرية لافتة من العصر الروماني محفورة على جدار وادي شيطان دريسي في سليفكه.',
  'Ancient Diocaesarea, celebrated for its Temple of Zeus Olbios, theatre, colonnaded street and tall tower.': 'مدينة ديوكايساريا (أوزونجابورتش) الأثرية المشهورة بمعبد زيوس أولبيوس ومسرحها وبرجها الشاهق.',
  'The historic seat of the ancient Olbian priestly kingdom at Ura near Silifke.':
      'مركز مملكة أولبا الكهنوتية القديمة في منطقة أورا قرب سليفكه.',
  'One of Christianity\'s earliest pilgrimage sites, centred on the rock-cut cave church of St. Thecla.': 'من أقدم مواقع الحج المسيحية في كنيسة القديسة تقلا المحفورة تحت الأرض في مريمليك قرب سليفكه.',
  'A commanding moated hilltop fortress towering 185 metres above Silifke and the Göksu Valley.':
      'قلعة حصينة محاطة بخندق ترتفع 185 مترًا فوق سليفكه ووادي غوكسو.',
  'Silifke\'s archaeology and ethnography museum housing artefacts dating back to 2700 BC.': 'متحف سليفكه للآثار والإثنوغرافيا ويضم مقتنيات يعود أقدمها إلى 2700 قبل الميلاد.',
  'The historic house museum where Atatürk stayed during his first visit to Silifke in January 1925.': 'بيت متحفي تاريخي أقام فيه أتاتورك خلال زيارته الأولى إلى سليفكه في يناير 1925.',
  'A museum house in Taşucu built as a replica of Atatürk\'s birthplace in Thessaloniki.':
      'بيت متحفي في تاش أوجو بُني نسخةً مطابقة لمنزل ولادة أتاتورك في سالونيك.',
  'A private maritime museum in Taşucu displaying hundreds of ancient Mediterranean amphorae.': 'متحف خاص في تاش أوجو يعرض مئات الجرار الأثرية (الأمفورات) من تاريخ التجارة المتوسطية.',
  'A historic stone bridge spanning the Göksu River through the heart of Silifke.':
      'جسر حجري تاريخي يعبر نهر غوكسو في قلب مدينة سليفكه.',
  'Remains of the monumental Roman Temple of Jupiter (Zeus) in central Silifke.':
      'أطلال معبد جوبيتر (زيوس) الروماني الضخم في وسط مدينة سليفكه.',
  'A colossal rock-cut Byzantine cistern at the foot of Silifke Castle.':
      'صهريج بيزنطي ضخم منحوت في الصخر عند سفح قلعة سليفكه.',
  'A remarkably preserved 5th-century early Byzantine basilica in Cambazlı village, Silifke.': 'بازيليكا بيزنطية مبكرة محفوظة بشكل لافت من القرن الخامس في قرية جامبازلي بسليفكه.',
  'Ruins of the early Byzantine church known locally as Çanlı Kilise in Hasanaliler, Silifke.': 'أطلال كنيسة بيزنطية مبكرة تُعرف محليًا باسم تشانلي كليسي في حسن عليلر بسليفكه.',
  'Ancient Imbriogon near Demircili, famed for its striking two-storey Roman temple tombs.': 'مدينة إمبريوغون الأثرية قرب ديميرجيلي بسليفكه، المشهورة بأضرحتها الرومانية ذات الطابقين.',
  'A Roman-to-Byzantine rural ancient settlement in Karadedeli, Silifke.': 'مستوطنة ريفية أثرية شهدت استيطانًا مستمرًا من العصر الروماني إلى البيزنطي في قره ديديلي بسليفكه.',
  'Ruins of an unnamed Roman-era rural village near Karakabaklı in Silifke.':
      'أطلال قرية ريفية من العصر الروماني قرب قره قاباقلي في سليفكه.',
  'A monumental four-columned Roman mausoleum known locally as the Fearless King\'s Tomb.': 'ضريح روماني ضخم ذو أربعة أعمدة يُعرف محليًا باسم قبر الملك الشجاع في سليفكه.',
  'Ruins of Meydankale (Sivrikale), a hilltop ancient fortress in rural Silifke.':
      'أطلال قلعة ميدان كالي (سيفري كالي) الأثرية في ريف سليفكه.',
  'A ruined Hellenistic castle perched in the rural hills of Silifke.':
      'أطلال قلعة من العصر الهلنستي تتربع في تلال ريف سليفكه.',
  'An ancient watchtower locally called a castle in Ovacık village, Silifke.':
      'برج مراقبة أثري يُعرف محليًا باسم القلعة في قرية أوفاجيك بسليفكه.',
  'A well-preserved Roman–Byzantine rural estate (villa rustica) in Silifke.':
      'أطلال ضيعة ريفية رومانية بيزنطية محفوظة في ريف سليفكه.',
  'A medieval coastal fortress perched on a sheer cliff overlooking the Mediterranean near Akdere.': 'قلعة ساحلية من العصور الوسطى تتربع فوق جرف صخري مطل على البحر المتوسط قرب أكديري.',
  'A Hellenistic-period stone watchtower near Narlıkuyu in Silifke.':
      'برج مراقبة حجري يعود للعصر الهلنستي قرب نارليكويو في سليفكه.',
  'A surviving Hellenistic watchtower in the Narlıkuyu area of Silifke.':
      'برج مراقبة من العصر الهلنستي في منطقة نارليكويو بسليفكه.',
  'Ruins of the ancient Roman and Byzantine port town of Korasion at Susanoğlu.': 'أطلال مدينة الميناء الرومانية والبيزنطية القديمة كوراسيون في سوسان أوغلو بسليفكه.',
  'The historic Hacı Paşa Clock Tower in the coastal town of Taşucu, Silifke.':
      'برج ساعة حاجي باشا التاريخي في بلدة تاش أوجو الساحلية بسليفكه.',
  'A stone memorial marking the Silifke crossing where Emperor Frederick Barbarossa drowned in 1190.': 'نصب تذكاري يخلّد ذكرى غرق الإمبراطور فريدريك بربروسا في نهر غوكسو بسليفكه عام 1190.',
  'A memorial cemetery and forest in Silifke dedicated to the fallen of the 1974 Cyprus operation.':
      'غابة ومقبرة تذكارية في سليفكه تخليدًا لشهداء عملية قبرص عام 1974.',
  'A Ramsar-protected wetland and the second-largest delta on Türkiye\'s Mediterranean coast.': 'دلتا محمية بموجب اتفاقية رامسار وثاني أكبر دلتا على الساحل المتوسطي التركي.',
  'A 5th-century stone monastery overlooking the Göksu Valley near Mut, on the UNESCO Tentative List.': 'دير حجري من القرن الخامس يطل على وادي غوكسو قرب موت ومدرج على القائمة المؤقتة لليونسكو.',
  'A historic cut-stone castle in central Mut shaped prominently during the Karamanid era.':
      'قلعة حجرية تاريخية في وسط مدينة موت برز دورها في عهد إمارة قرمان.',
  'A 15th-century Karamanid mosque in Mut commissioned under Sultan Ibrahim Bey II by Laal Paşa.': 'مسجد من القرن الخامس عشر في موت بُني في عهد إمارة قرمان بأمر من إبراهيم بك الثاني.',
  'An 18th-century Ottoman inn south of Mut Castle, today lively as a local women\'s market.': 'خان عثماني من القرن الثامن عشر جنوب قلعة موت، يضم اليوم سوقًا نسائية محلية حيوية.',
  'A protected natural monument waterfall cascading from a natural travertine bridge in Mut.':
      'شلال ومعلم طبيعي محمي في موت تنهمر مياهه الفيروزية فوق جسر صخري طبيعي.',
  'A historic stone bridge near Kravga (Gravga) in rural Mut.':
      'جسر حجري تاريخي قرب كرافغا (غرافغا) في ريف موت.',
  'A key Bronze Age to Byzantine archaeological mound near Kışla village in the Göksu Valley.': 'تل أثري مهم يمتد من العصر البرونزي إلى البيزنطي قرب قرية قشلة في وادي غوكسو.',
  'The hilltop ruins of Balabolu (ancient Adrassus) west of Yalnızcabağ in Mut.':
      'أطلال مدينة بالابولو (أدراسوس القديمة) غرب قرية يالنيزجاباغ في موت.',
  'Ancient Claudiopolis (Ninica), the Roman colony underlying modern Mut in the Göksu Valley.': 'مدينة كلاوديوبوليس (نينيكا) القديمة، المستعمرة الرومانية التي تقوم عليها موت الحديثة.',
  'Ancient Dalisandos in Isauria, located near Yeşilyurt village north of Mut.':
      'مدينة داليساندوس الأثرية في إيساوريا قرب قرية يشيل يورت شمال موت.',
  'An ancient hilltop stronghold in Gülnar known in Hittite records as Kirshu.':
      'قلعة أثرية فوق مرتفع صخري في غولنار عُرفت في المصادر الحثية باسم كيرشو.',
  'A spectacular 555-metre coastal cave near Aydıncık containing a crystal-clear Ice Age subterranean lake.': 'كهف ساحلي مذهل بطول 555 مترًا قرب أيدنجيك يضم بحيرة جوفية صافية تعود للعصر الجليدي.',
  'The ancient Cilician port city of Kelenderis along the waterfront of modern Aydıncık.':
      'مدينة الميناء القيليقية القديمة كيلينديريس على ساحل أيدنجيك الحديثة.',
  'A pyramid-roofed Roman mausoleum rising on four sturdy stone piers near Aydıncık.':
      'ضريح روماني ذو سقف هرمي يقوم على أربع دعائم حجرية ضخمة قرب أيدنجيك.',
  'A coastal pine-forested nature park in Aydıncık, also known as İncekum Nature Park.': 'متنزه طبيعي ساحلي تكسوه غابات الصنوبر في أيدنجيك يُعرف أيضًا باسم إنجيكوم.',
  'A dramatic coastal fortress perched above ancient Sycae in Bozyazı.':
      'قلعة ساحلية شاهقة تطل على موقع سيكاي الأثري في بوزيازي.',
  'A hilltop fortress ruin perched at 600 metres amid forested slopes northeast of Bozyazı.': 'أطلال قلعة تاريخية على ارتفاع 600 متر وسط التلال الحرجية شمال شرق بوزيازي.',
  'One of Türkiye\'s best-preserved medieval coastal castles, stretching along the Anamur seafront.': 'من أفضل القلاع الساحلية المحفوظة في تركيا من العصور الوسطى على شاطئ أنامور.',
  'An expansive Roman and early Byzantine port city at Türkiye\'s southernmost tip near Anamur.': 'مدينة ميناء رومانية وبيزنطية مبكرة واسعة عند أقصى نقطة جنوبية في تركيا قرب أنامور.',
  'Anamur\'s archaeology and ethnography museum housing finds from Anemurium and western Cilicia.': 'متحف أنامور للآثار والإثنوغرافيا ويضم مكتشفات من أنيموريوم وغرب قيليقية.',
  'A coastal lighthouse marking Cape Anamur, the southernmost point of the Anatolian peninsula.': 'منارة ساحلية تقع عند رأس أنامور، أقصى نقطة جنوبية في شبه جزيرة الأناضول.',
  'A surviving historic stone bridge spanning the Dragon River in Anamur.':
      'جسر حجري تاريخي لا يزال قائمًا فوق نهر دراغون في أكيني بأنامور.',
  'A historic courtyard well in old Tarsus traditionally attributed to the Apostle St. Paul.': 'بئر تاريخية في فناء منزل بطرسوس القديمة تُنسب تقليديًا إلى الرسول القديس بولس.',
  'A historic Silifke mosque dating back to the reign of Seljuk Sultan Alâeddin Keykubat I.': 'مسجد تاريخي في سليفكه يعود بناؤه إلى عهد السلطان السلجوقي علاء الدين كيقباذ الأول.',
  'An ancient Cilician port city near Cape Tisan known for its surviving Byzantine floor mosaics.': 'مدينة ميناء قيليقية أثرية قرب رأس تيسان بسليفكه تشتهر بفسيفسائها البيزنطية.',
  'A Hittite-era open-air quarry and sculpture workshop on the UNESCO World Heritage Tentative List.': 'محجر وورشة نحت حثية في الهواء الطلق بإصلاحية مدرجة على القائمة المؤقتة للتراث العالمي لليونسكو.',
  'An interactive museum displaying 103 replicas of scientific instruments attributed to 54 Islamic scholars.': 'متحف تفاعلي يعرض 103 نسخ طبق الأصل من الأدوات العلمية المنسوبة إلى 54 عالمًا مسلمًا.',
  'Ruins of a historic castle crowning a mound overlooking the town and plain of Araban.':
      'أطلال قلعة تاريخية فوق تل يشرف على بلدة وسهل عربان شمال شرق غازي عنتاب.',
  'The traditional kutnu weaving workshop of Living Human Treasure Abdülkadir Mekki inside historic Yeni Han.': 'ورشة نسج قماش الكوتنو التقليدي لحامل لقب الكنز البشري الحي عبد القادر مكي داخل خان ييني التاريخي.',
  'The traditional leather yemeni workshop of Living Human Treasure Mehmet Orhan Çakıroğlu.': 'ورشة صناعة أحذية اليمني الجلدية التقليدية لحامل لقب الكنز البشري الحي محمد أورهان تشاكير أوغلو.',
  'A heritage Gaziantep patisserie run by the fourth generation of the Özgüler family, operating as Orkide since 1965.': 'حلواني عريق في غازي عنتاب يديره الجيل الرابع من عائلة أوزغولر باسم أوركيد منذ عام 1965.',
};

/// OpenStreetMap'ten gelen yerlerin kısa hikâyesine eklenen cümle.
const osmHikayeEkiEn =
    ' Its details come from OpenStreetMap contributors; its story has not been written yet.';
const osmHikayeEkiAr = ' معلوماته من مساهمي OpenStreetMap؛ ولم تُكتب قصته بعد.';
