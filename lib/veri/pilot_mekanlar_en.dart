// Yerlerin özet ve hikâyelerinin İngilizcesi. Türkçe asıl metindir;
// bir yerin çevirisi yoksa ya da Türkçesi değişirse Türkçesi gösterilir.
// Çeviriler pilot_mekanlar.dart'taki metinlere sadık kalır, bilgi eklemez
// (16 Aralık 2026).

import '../model/mekan.dart';
import 'mekanlar/istanbul_koklu_en.dart';
import 'mekanlar/istanbul_lezzet_en.dart';
import 'mekanlar/istanbul_simge_en.dart';
import 'mekanlar/osm_dogu_en.dart';
import 'mekanlar/osm_en.dart';
import 'mekanlar/yemek_en.dart';

const Map<String, MekanCevirisi> mekanCevirileri = {
  ..._elleCevirileri,
  ...osmCevirileri,
  ...osmDoguCevirileri,
  ...yemekCevirileri,
  ...kokluCevirileri,
  ...degerliLezzetCevirileri,
  ...simgeCevirileri,
};

const Map<String, MekanCevirisi> _elleCevirileri = {
  'caferaga-medresesi': MekanCevirisi(
    ozet: 'A madrasa built by Mimar Sinan in 1559; a centre for traditional crafts since 1989.',
    hikaye: 'Mimar Sinan built it in 1559 for Cafer Ağa during the reign of Suleiman the Magnificent. In 1989 the Foundation for the Service of Turkish Culture turned it into a crafts centre. In the old madrasa rooms and garden, crafts such as calligraphy, ceramics and jewellery are taught, made and sold. Its courtyard also has a restaurant serving Turkish dishes.',
    not: 'Opening hours are unverified. The source does not say whether visitors may watch the craftspeople.',
  ),
  'istanbul-el-sanatlari-carsisi': MekanCevirisi(
    ozet: 'A bazaar in the Cedid Mehmed Efendi Madrasa, with a different traditional art practised in each room.',
    hikaye: 'The Turkish Touring and Automobile Association restored the Cedid Mehmed Efendi Madrasa in Sultanahmet; since 1987 it has been open to visitors as the area\'s culture and art centre. A different art is practised in each room: calligraphy, illumination, paper marbling, tiles, paper filigree, fabric painting, Turkish art dolls and porcelain painting are among them.',
    not: 'Opening hours are unverified. The source does not say whether visitors may watch the craftspeople.',
  ),
  'gaziantep-kalesi': MekanCevirisi(
    ozet: 'A castle rising on the mound in the heart of the city, repaired and enlarged over the centuries.',
    hikaye: 'The castle stands on the mound that was the city\'s oldest settlement. Today\'s structure carries repairs and additions from many periods. Part of its walls was damaged in the earthquake of 6 February 2023.',
    not: 'Visiting conditions may have changed after the earthquake; check it is open before you go.',
    kapaliNedeni: 'Damaged in the 2023 earthquakes; according to Anadolu Agency its restoration was finished in December 2025 and it was to reopen soon. On 23 December 2026 Google Maps still showed it as temporarily closed; if it has reopened, let us know.',
  ),
  'zeugma-mozaik-muzesi': MekanCevirisi(
    ozet: 'A museum showing the mosaics recovered from the ancient city of Zeugma.',
    hikaye: 'The mosaics that decorated the villas of ancient Zeugma on the banks of the Euphrates were brought together in this museum after rescue excavations.',
  ),
  'zincirli-bedesten': MekanCevirisi(
    ozet: 'A covered market built in the early 18th century, where butchers worked for many years.',
    hikaye: 'Darendeli Hüseyin Pasha had the bedesten built in the first quarter of the 18th century. Because butchers worked here for many years, it was also called the Meat Hall. For a time a floor was added on top and it served as a courthouse; that floor burned in the 1957 fire.',
  ),
  'emine-gogus-mutfak-muzesi': MekanCevirisi(
    ozet: 'A museum telling the history of Antep cuisine, in a 1904 mansion south of the castle.',
    hikaye: 'The museum is in the Göğüş Mansion, built in 1904. After restoration by the Metropolitan Municipality, the mansion opened as a cuisine museum in 2008 and is known as the first cuisine museum founded in Turkey.',
  ),
  'kurtulus-camii': MekanCevirisi(
    ozet: 'A building raised in the 19th century as the Church of the Virgin Mary, later used as a prison and a mosque.',
    hikaye: 'Armenians built this as Surp Asdvadzadzin, the Church of the Virgin Mary, in 1892; its architect was Sarkis Balyan, who also worked on the Beylerbeyi and Çırağan palaces. It stood empty after 1915, served as a prison for about fifty years between 1930 and 1980, and opened for worship as Kurtuluş Mosque in the 1980s. Its dome collapsed in the earthquake of 6 February 2023.',
    not: 'Badly damaged in the earthquake; check it is open to visitors before you go.',
  ),
  'bakircilar-carsisi': MekanCevirisi(
    ozet: 'A covered 19th-century market street named after its coppersmiths.',
    hikaye: 'The Coppersmiths\' Bazaar is an arasta-type market street opened in the Ottoman period and dated to the 19th century. Its name comes from the copper masters who worked here. The bazaar runs south of the castle, between the hans and bedestens.',
  ),
  'alauddevle-camii': MekanCevirisi(
    ozet: 'A mosque built by the Dulkadir bey Alaüddevle Bozkurt Bey and rebuilt in 1901.',
    hikaye: 'According to Evliya Çelebi, the mosque was built by Alaüddevle Bozkurt Bey, the last Dulkadirid ruler (reigned 1479-1515); locally its name became Ali Dovla Mosque. Over time it fell into ruin and only the minaret stood. Then each neighbourhood in turn gave a day of communal labour for five years, and in 1901 the mosque reopened, rebuilt by the architect Armenek and the master builder Kirkor. The text of the mihrab inscription was written by Hacı Abdullah Edib Efendi, and the pulpit and preacher\'s chair were renewed in those years. Its single dome, about 15.3 m across, rests on squinches. The minaret stands a small gap apart from the mosque, its shaft ringed by a chain-motif band. The courtyard\'s black and white paving draws nested rectangles, and the shell-shaped mihrab niche, triangular pediment and round windows carry traces of church architecture.',
    not: 'Affected by the earthquake of 6 February 2023; under restoration.',
  ),
  'omeriye-camii': MekanCevirisi(
    ozet: 'One of the city\'s oldest mosques, dating back to the Seljuk period according to its inscription.',
    hikaye: 'It is one of the city\'s oldest known religious buildings. The Cultural Inventory dates it to the Great Seljuk period, and three repair inscriptions on it are dated 1210, 1785 and 1850. Because the 1210 inscription does not mention the name Ömeriye, the stone may have been brought from another building. People also call it Ömereyn, "the two Omars", and the Old Mosque. Tradition says it was built in the time of Caliph Omar or repaired by his descendant Omar bin Abdülaziz, though no record proves it. Its façade is an early example of Antep stonework, with alternating courses of white limestone and black basalt. The single-balcony minaret on the north side still bears bullet and shrapnel marks from the 1920 Defence of Antep. A folk belief says the mosque sinks a little into the ground each year, and that the world will end when it is fully buried.',
    not: 'Among the buildings under restoration.',
  ),
  'kendirli-kilisesi': MekanCevirisi(
    ozet: 'A Catholic church built between 1898 and 1902 to a plan sent from the Vatican.',
    hikaye: 'Construction began in 1898 and the church opened in 1902. The plan came from the Vatican, and master builder Sarkis Karayan reworked the project. It is said to take its name from the hemp rope (kendir) that Catholic priests tied around their waists. In 1932 it became a People\'s House, then a school; since its restoration in 2019 an archaeology and cultural heritage institute has used it.',
    kapaliNedeni: 'Shown as temporarily closed on maps; no reason given.',
  ),
  'mevlevihane-vakif-muzesi': MekanCevirisi(
    ozet: 'A museum of foundation treasures and carpets in a four-century-old Mevlevi lodge.',
    hikaye: 'The museum is in the largest Mevlevi lodge in Southeast Anatolia. Mustafa Ağa, son of Yusuf and governor of the Antep district, built this way-station lodge at a junction of caravan routes in 1638. The date line of the Persian inscription over the semahane door is the same as the opening verse of the Masnavi; Evliya Çelebi called this a miracle of Rumi. When Friday prayers began here in 1675 the lodge also became a mosque, which is why it is known today as the Tekke or Mustafa Ağa Mosque. The square semahane\'s 6.5 m dome rests on a twelve-sided drum and is lit by thirty windows, with a wooden gallery around it and a musicians\' gallery facing the mihrab. Fires in 1901 and 1903 burned the lodge\'s inns and shops; the head of the lodge, Mehmed Münib Efendi, spent 130,000 kuruş of his own money rebuilding the Wheat Han, the Tahmis coffeehouse and thirty-three shops. The last sheikh, Mustafa Dede, had been mayor of Antep from 1910 to 1918. When the lodges closed the building passed to the Foundations directorate; today the museum displays Mevlevi objects, manuscript Qurans, calligraphy, kilims and carpets.',
    not: 'Under restoration; check it is open to visitors before you go.',
    kapaliNedeni: 'Shown as temporarily closed on Google Maps; no reason given (23 December 2026).',
  ),
  'ulu-camii': MekanCevirisi(
    ozet: 'A mosque going back to the Mamluk period, the 14th century, known by many names.',
    hikaye: 'The Great Mosque was built for Kadı Kemalettin Bey, so it is also called the Kadı or Kadı Kemalettin Mosque, and after its quarter the Boyacı (Dyers\') Mosque. Work began in the early 13th century and was completed in the 14th, in the Mamluk period; the inscription on its pulpit is dated 1358. The mosque reached its final form in 1575. Its present minaret was rebuilt in the 20th century. Like most of Antep\'s mosques, it has a carved wall clock over two metres tall, made by local craftsmen.',
    not: 'Under restoration.',
  ),
  'sirvani-camii': MekanCevirisi(
    ozet: 'An old mosque at the foot of the castle, known for its minaret with two balconies.',
    hikaye: 'It takes its name from Şirvani Mehmet Efendi, who was believed to descend from Hüseyin, and it is said to have been a Mevlevi lodge before it became a mosque. West of the castle in the Seferpaşa quarter, it is among the city\'s oldest mosques; its history reaches back through the Mamluk, Dulkadirid and Ottoman periods, and it is known to predate 1677. Because its minaret has two balconies, people call it the Two-Balcony Mosque. Its real surprise is the pulpit: a minbar built into the wall that slides out on rails. On Fridays one person pulls it out, and after the sermon it is pushed back into the wall, leaving more room in the front rows. In the earthquake of 6 February 2023 its minaret and east wall collapsed, and the second quake damaged it badly.',
    not: 'Badly damaged in the earthquake; you may not be able to go inside.',
  ),
  'panorama-muzesi': MekanCevirisi(
    ozet: 'A museum that starts at the castle entrance and continues into the gallery, telling the defence of Antep with paintings, sculptures and models.',
    hikaye: 'The museum was created when the Metropolitan Municipality restored and converted the gallery of Gaziantep Castle that holds its dungeons. It tells how the people of Antep defended their city against French and British occupation during the War of Independence. The route starts at the castle entrance and continues into the gallery; panels, statues of heroes and reliefs bring to life the battlefields, the attacks, the defence\'s heroes and the hardships people faced. The exhibition tells the story of the resistance that earned the city the title Gazi.',
    ucret: 'Paid (Metropolitan Municipality museum); the current price is not verified yet.',
    kapaliNedeni: 'Gaziantep Castle, where it is housed, is shown as temporarily closed on Google Maps (23 December 2026).',
  ),
  'panorama-25-aralik-muzesi': MekanCevirisi(
    ozet: 'A museum on Derekenarı Street telling the defence of Antep through large oil paintings and objects donated by veterans.',
    hikaye: 'It was built in Seferpaşa, on a site that was once a reserve-unit depot and later a gendarmerie area. Fourteen oil paintings by the Russian painter Alexander Samsonov, each showing a different moment of the war, fill four halls. Weapons and clothing donated by veterans and families of the fallen, doors and windows from houses damaged in the fighting, and a map from 1920 are also on display.',
    ucret: 'Paid (Metropolitan Municipality museum); the current price is not verified yet.',
    not: 'The entrance is not on the outer façade but in the inner courtyard: go up the steps and walk about 50 metres towards the building on the right.',
  ),
  'tahmis-kahvesi': MekanCevirisi(
    ozet: 'A historic 17th-century coffeehouse where people still drink coffee today.',
    hikaye: 'Tahmis Kahvesi is a coffeehouse opened in the 17th century, in the Ottoman period. The Culture Inventory records it as living cultural heritage: coffee has been brewed and drunk in the same place for centuries.',
  ),
  'millet-hani': MekanCevirisi(
    ozet: 'A han with roots in the 16th century, now home to craft workshops and the Baklava Museum.',
    hikaye: 'The han began as a closed bedesten built by grand vizier Lala Mustafa Pasha in 1571-1572 and was later enlarged into its present form. It was damaged by demolitions and in the war years; Mustafa Geylani, who bought it in 1996, restored it in 2001. Today masters who keep Antep\'s traditional crafts alive work and teach in its workshops. The Baklava Museum, founded by eye doctor Assoc. Prof. Oğuzhan Saygılı, has been in the han since 2018; every stage of baklava is made in front of visitors.',
  ),
  'gumruk-hani': MekanCevirisi(
    ozet: 'A han built for travellers in 1873-78, now the Living Museum where craft masters work.',
    hikaye: 'Hacı Ömer Efendi had the han built between 1873 and 1878 as a travellers\' inn: storerooms and stables below, guest rooms above. After repairs by Şahinbey Municipality it opened as the Living Museum in 2012. Today masters of silverwork, prayer beads, carpet weaving, mosaic, glassblowing and mother-of-pearl inlay make and sell their work here.',
  ),
  'kemikli-bedesten': MekanCevirisi(
    ozet: 'A bedesten with 72 shops, built in 1865 and named after bones found while digging its foundations.',
    hikaye: 'Mufti Hacı Osman Efendi had the building, officially the Mecidiye Bedesten, built in 1865. The rectangular cut-stone building holds 72 shops in two sections. Its popular name Kemikli ("with bones") comes from the bones found while the foundations were dug.',
  ),
  'hamam-muzesi': MekanCevirisi(
    ozet: 'The 16th-century bathhouse of the Lala Mustafa Pasha complex, now a museum about bath culture.',
    hikaye: 'The bath is the bath section of the complex founded by Lala Mustafa Paşa; according to its endowment deed it was built in 1577, and for many years the city called it the Pasha\'s Bath. From a pointed-arched entrance reached down nine steps you pass into the domed cold room, the warm room and the hot room with an octagonal heated stone at its centre. After restoration by the Metropolitan Municipality it opened as the Hamam Museum in 2015. Its cold, warm and hot rooms have been faithfully recreated, and wax figures and models show Antep\'s bath utensils and bathing customs.',
    ucret: 'Paid (Metropolitan Municipality museum); the current price is not verified yet.',
  ),
  'oyun-oyuncak-muzesi': MekanCevirisi(
    ozet: 'A museum in Bey Mahallesi showing toys from the 1700s to the 1990s.',
    hikaye: 'The museum opened on 6 April 2013 in a historic three-storey building restored by the municipality in the Bey quarter, one of the city\'s oldest districts. Founded by the Gaziantep City Council, it was the fourth toy museum to open in Türkiye; its curator is the writer Sunay Akın. Some 600 handmade toys from the 1700s to the 1990s, toys of cartoon characters and doll\'s houses are shown in eight galleries. The two-level cave beneath the building is part of the museum too.',
  ),
  'ataturk-ani-muzesi': MekanCevirisi(
    ozet: 'A historic mansion in Bey Mahallesi where Atatürk is remembered to have stayed in 1933.',
    hikaye: 'This stone mansion in the Bey quarter is remembered as the house where Atatürk stayed when he came to Gaziantep in 1933. The museum consists of two buildings sharing a courtyard. The first holds a faithful copy of the room he stayed in, with original belongings such as the bed he used, a cup he drank from and books he read. The second houses the Atatürk Research Library and an oral history room on the Defence of Antep, with a film about the defence\'s heroes, objects used by the people of the time and hundreds of publications on the city\'s history.',
  ),
  'arkeoloji-muzesi': MekanCevirisi(
    ozet: 'The city\'s first museum, with a collection from the Palaeolithic to the Ottoman era.',
    hikaye: 'Work to found the museum began in 1944, led by Sabahat Göğüş; the first finds were gathered in the Nuri Mehmet Paşa Mosque. Its present building opened in 1969. The collection runs from the Palaeolithic to the Ottoman period, with finds from the region\'s major excavations such as Doliche, Zincirli Höyük, Karkamış, Tilmen Höyük and Yesemek. The ground floor covers prehistory to the Iron Age, the upper floors Hittite to Byzantine. The museum\'s emblem is a small Neolithic terracotta face known as "the world\'s oldest smile". Unfinished basalt sculptures from the Yesemek stone workshop show how Late Hittite carvers worked, and a mammoth skeleton is also on display. After renovation the museum reopened on 18 May 2017.',
    ucret: '200 TL for Turkish citizens; free under 18 and over 65. Closed on Mondays. (Ministry museum page, December 2026)',
  ),
  'kayna-sabun-pekmez-muzesi': MekanCevirisi(
    ozet: 'A museum set up in the Pekmezci family\'s old soap and grape molasses workshop.',
    hikaye: 'The museum is in the Pekmezci family\'s old soap and pekmez (grape molasses) workshop. KUDEB began repairs in 2021 and the restoration was finished at the end of 2023. It shows how soap and pekmez were made in Antep.',
  ),
  'udma-peynir-muzesi': MekanCevirisi(
    ozet: 'A cheese museum and restaurant set up in one of the city\'s oldest double bathhouses.',
    hikaye: 'The museum and restaurant were set up in one of Gaziantep\'s oldest double bathhouses. Restored by the Directorate of Foundations, the building opened on 15 September 2022 during GastroAntep; it tells the story of Antep\'s cheese culture.',
  ),
  'milli-mucadele-muzesi': MekanCevirisi(
    ozet: 'A museum telling Antep\'s resistance in the War of Independence in a historic twelve-room building.',
    hikaye: 'The museum occupies a historic twelve-room building on Şehitler Street in Ulucanlar and the caves beneath it. It tells the story of Antep\'s resistance in the War of Independence through documents in chronological order. Beside British and French weapons it displays the pistols, hunting rifles, swords, daggers, cleavers, axes and shovels the people fought with. In the caves, scenes come alive with light and sound; one recreates a soap workshop with a multi-dimensional light show. The last cave is a temporary exhibition space and leads to an exit onto İhsan Bey Kasteli street. The neighbouring buildings hold a museum workshop, a library and meeting rooms.',
  ),
  'bayazhan-kent-muzesi': MekanCevirisi(
    ozet: 'A building raised in 1909 by the tobacco merchant Bayaz Ahmet Efendi, the city museum since 2009.',
    hikaye: 'The tobacco merchant Bayaz Ahmet Efendi had this building raised in 1909; for a time it was used as a tobacco depot. Since 2009 it has been the Gaziantep City Museum, covering the city\'s history, sights, nature, economy, handcrafts and cuisine. The building also has a restaurant serving Antep dishes, a café and handcraft shops.',
    not: 'The city museum section is shown as temporarily closed on maps; the restaurant in the han is open.',
    ucret: 'Paid (Metropolitan Municipality museum); the current price is not verified yet.',
  ),
  'seyh-fethullah-camii': MekanCevirisi(
    ozet: 'A complex mosque completed in 1564, unique for its vaults that open like a fan.',
    hikaye: 'The mosque bears the name of Şeyh Fethullah, son of Şeyh Abdüllatif, said to descend from Abu Bakr. The complex has no inscription and its architect is unknown; the sheikh\'s two endowment deeds of 1559 and 1564 date it to the 1550s. The Cultural Inventory counts it among the works of Mimar Sinan. According to the deeds, the mosque formed a complex with a dervish lodge, bath, madrasa, kastel (a water building), cemetery and a house. Court records call it the Lower Sheikh Mosque, to tell it apart from the Şah Veli Mosque above. The prayer hall is roofed by vaults that open like a fan from an octagonal stone pier in the centre, which the encyclopedia judges more developed than similar examples. Its mihrab and pulpit are decorated with coloured stone inlay recalling Mamluk work. Şeyh Fethullah lies in an open grave in the cemetery south of the mosque, which people call Şıh Ocağı. Some of those who died in the French siege during the War of Independence are buried in the cemetery east of the lodge.',
    not: 'Damaged in the earthquake of 6 February 2023.',
  ),
  'tahtani-camii': MekanCevirisi(
    ozet: 'A mosque mentioned in a document from 1557, called Tahtalı ("wooden") because it was first built of wood.',
    hikaye: 'The mosque\'s construction date is unknown; it appears in a document dated 1557 and was repaired in 1563 by Osman Pasha, governor of Maraş. It is said to have been wooden at first, which is where the names Tahtani and Tahtalı come from. It was heavily repaired in 1804 and restored by the Directorate of Foundations in 2011.',
  ),
  'haci-veli-camii': MekanCevirisi(
    ozet: 'A mosque named in a record from 1645, enlarged twice as its congregation outgrew it.',
    hikaye: 'According to its inscription, the mosque was built by Hacı Veli; his name appears in a court record from 1645. It was enlarged in 1746; the inscription on the pink marble mihrab tells that it was enlarged again in 1913 because it had become too small for the congregation. It stands on the corner of Belediye and Tuzhanı streets.',
  ),
  'karanazar-nezaretyan-konagi': MekanCevirisi(
    ozet: 'A mansion built in Bey Mahallesi in 1856 that was once the Iranian trade consulate.',
    hikaye: 'This two-storey mansion in the Bey quarter was built in 1856 by the Armenian money-changer Karanazar Nezaretyan; the service wing across the courtyard was added in 1894. In its time the house served as the Iranian Commercial Consulate, and its domed room, called "Paradise", was once used as a church. From 1896 to 1915 an Armenian girls\' school named Guertasirats operated here. After the War of Independence a wealthy Antep family bought the mansion, and in 1965 it passed to the Kimya family, so it is also known as the Abdülkadir Kimya House. Behind its stone walls the interior is panelled throughout in wood. Walls and ceilings carry paintings in natural pigments: Istanbul, the Maiden\'s Tower, Samson slaying a lion, a shepherd with lambs, a girl with a flower cart, the Trocadéro Palace in Paris and an old Antep village scene. The flower-cart painting is dated 1913. Between 1935 and 1940 the painter Cevdet Bey looked after the paintings and added medallions with portraits of notable Turkish figures. A long band of Armenian inscription runs along the iwan wall. Today its courtyard is a café.',
  ),
  'kozluca-kasteli': MekanCevirisi(
    ozet: 'A 16th-century underground water structure unique to Antep.',
    hikaye: 'A kastel is a water structure unique to Antep: it brings water to the people underground, without evaporation. The Kozluca Kastel dates from the 16th century; the Culture Inventory records it under the theme on UNESCO\'s World Heritage Tentative List.',
  ),
  'pisirici-mescidi': MekanCevirisi(
    ozet: 'An underground prayer room carved into the rock, with a kastel beside it.',
    hikaye: 'The prayer room at the corner of Müftüoğlu and Bişirici streets is an underground masjid carved into the rock: it is covered with square piers and a barrel vault, and the Kalima is written on its mihrab. The kastel beside it probably dates from the late 16th or early 17th century, the masjid from the 19th century.',
    not: 'Under restoration; affected by the earthquake of 6 February 2023.',
  ),
  'imam-cagdas': MekanCevirisi(
    ozet: 'A restaurant in the bazaar making baklava and kebab since 1887.',
    hikaye: 'İmam Çağdaş has been open since 1887 in the old bazaar. Its syrupy baklava is the most praised dish; alinazik, lahmacun and vegetable kebab also stand out.',
  ),
  'firik-by-acioglu': MekanCevirisi(
    ozet: 'Gaziantep\'s first Michelin-starred restaurant, in a stone mansion over 130 years old in Bey Mahallesi.',
    hikaye: 'The Acıoğlu family has run restaurants in Gaziantep since 1961. Firik reinterprets Antep dishes with chef Kadir Boyacı\'s cooking, in a stone mansion over 130 years old in Bey Mahallesi; Bey Kebabı and hummus with figs are among its known plates. In December 2026 it received Gaziantep\'s first Michelin star in the Michelin Guide Türkiye 2027.',
    erisilebilirlik: 'Wheelchair-accessible entrance.',
  ),
  'elmacipazari-gulluoglu': MekanCevirisi(
    ozet: 'A baklava shop opened by Güllü Çelebi in 1871 and run today by the sixth generation.',
    hikaye: 'Güllü Çelebi began making baklava in Gaziantep in 1871; he is said to have opened a shop on Uzun Çarşı on his return from Damascus. The sixth generation runs the shop today. The Culture Inventory records it as living cultural heritage.',
  ),
  'hasan-suzer-etnografya-muzesi': MekanCevirisi(
    ozet: 'An ethnography museum in an Antep house built at the start of the last century in Bey Mahallesi.',
    hikaye: 'The house is on Hanifioğlu Street in Bey Mahallesi; its owner donated it to the Ministry of Culture and Tourism. It has three floors above a rock-cut cellar, a courtyard called the hayat and a reception room. Inside, everyday home life, a tandoor room, figures at a spinning wheel and traditional bath items are on display.',
    kapaliNedeni: 'Opened in 2008, the museum closed in 2019 for financial reasons (Wikipedia).',
  ),
  'medusa-cam-eserler-muzesi': MekanCevirisi(
    ozet: 'A private museum of ancient glass, opened as Turkey\'s first glass museum.',
    hikaye: 'Füsun and Kamil İşsever, a couple from Gaziantep, collected ancient glass for fifteen years, then bought and restored an old Antep house near the castle and opened their collection there. The museum holds some 4,000 glass pieces, mostly Roman and Byzantine, more than 500 other objects, porcelain, old handmade quilts and covers, and many ancient coins. The couple present it as Turkey\'s first glass museum and Gaziantep\'s first private museum; they named it after Medusa of Greek mythology.',
    kapaliNedeni: 'Opened in 2008, the museum closed in 2019 for financial reasons (Wikipedia).',
  ),
  'huseyin-pasa-hamami': MekanCevirisi(
    ozet: 'A bathhouse from 1727; most of it has turned into shops today.',
    hikaye: 'The bath was built in 1727 as a charitable work by Hüseyin Paşa, a prominent figure of the Ottoman period. It is made of stone and brick. The cool room has a square dome, the warm room a rectangular dome and the hot room a star-shaped dome; the hot room has six alcoves. It no longer works as a bath; over time most of it became shops and storage, and it has been left neglected.',
  ),
  'guven-han': MekanCevirisi(
    ozet: 'A 20th-century han.',
    hikaye: 'Güven Han, also known as the Basmacı Han, is thought to date from the 19th century. It began as a travellers\' inn, with shops, storerooms and stables below and lodging rooms above. Later additions changed its form, and today it is used for shops and storage.',
  ),
  'amerikan-hastanesi': MekanCevirisi(
    ozet: 'One of the city\'s first modern hospitals, founded in 1879 and still working as a hospital.',
    hikaye: 'Dr. Azariah Smith settled in Antep in 1848, and after his death his Yale classmates raised donations to found a hospital in his memory. Built by American Board missionaries, the Azariah Smith Memorial Hospital was begun in 1879 and finished in 1880. It admitted its first patients in 1884 with 10 beds; later women\'s and children\'s wards brought it to 42. It was the teaching hospital of the medical department of Central Turkey College. It treated Turkish, Armenian, Kurdish, Arab, Greek and Jewish patients without regard to religion, race or sex. The building that now houses the emergency department and administration was built in 1905. The hospital still serves today, with its historic fabric preserved, as the Gaziantep American Hospital.',
    not: 'A working hospital; the historic building is seen from outside.',
  ),
  'ali-ihsan-gogus-muzesi': MekanCevirisi(
    ozet: 'A museum and research centre with the books and belongings of Ali İhsan Göğüş, Turkey\'s first Minister of Tourism.',
    hikaye: 'Ali İhsan Göğüş, from Gaziantep, was Turkey\'s first Minister of Tourism. The museum shows his library and personal belongings, and the Gaziantep Research Centre is on the second floor. The café on the third floor looks out over traditional Antep houses.',
  ),
  'bey-mahallesi': MekanCevirisi(
    ozet: 'One of Antep\'s historic neighbourhoods, with stone mansions, narrow streets and museums.',
    hikaye: 'Bey Mahallesi, west of the castle, is one of the places where the city\'s historic fabric is preserved in restored stone houses and streets. The Atatürk Memorial Museum, the Hasan Süzer Ethnography Museum, the Ali İhsan Göğüş Museum and the Karanazar Nezaretyan Mansion are in this neighbourhood or right next to it.',
  ),
  'tutlu-hamami': MekanCevirisi(
    ozet: 'An Ottoman bathhouse on Eski Saray Street, of which a small part of the hot room still stands.',
    hikaye: 'Its construction date is unknown; locals say it was built in the time of Sultan Selim I so that soldiers going to the Battle of Marj Dabiq could bathe. Evliya Çelebi\'s Book of Travels mentions it as the Hengâme Bath. Today only part of its hot room stands.',
  ),
  'sehitler-abidesi': MekanCevirisi(
    ozet: 'A monument to those who lost their lives in the defence of Antep.',
    hikaye: 'The monument was raised on 25 December 1935 for those who died defending Antep against French occupation in the War of Independence; the date marks the anniversary of the day the occupation ended in 1921. The French occupation of the city began on 5 November 1919, and the Defence of Antep lasted from 1 April 1920 to 7 February 1921. The inscription on the west face says, on behalf of the city\'s people, that the monument is "the finger of witness the martyrs raised to the sky"; the south face carries the dates of the defence and of the monument, and plaques with the martyrs\' names. It stands above the Çınarlı Mosque and the Antep Defence martyrs\' cemetery; a few metres south is a monument representing the Independence Medal awarded to the city.',
  ),
  'merkez-bankasi-binasi': MekanCevirisi(
    ozet: 'A listed bank building, an example of Antep\'s early 20th-century cut-stone architecture.',
    hikaye: 'Built in the twentieth century, the building brings the city\'s traditional stonework together with a new purpose, banking. The stone decoration on its facade shows how public buildings of that time were adapted to Antep.',
    not: 'Seen from outside.',
  ),
  'vartanyan-okulu': MekanCevirisi(
    ozet: 'Wall remains are all that is left of an Armenian school opened in 1880.',
    hikaye: 'The Vartanyan School opened in 1880 and a kindergarten was added in 1899. Today only wall remains stand; the school\'s inscription is kept in the Gaziantep Archaeology Museum.',
    not: 'Only wall remains.',
  ),
  'elektrik-fabrikasi': MekanCevirisi(
    ozet: 'The 1932 factory building that gave the city its first electricity.',
    hikaye: 'The factory was built on part of the garden of the Kendirli Catholic Church and began supplying the city with electricity in 1932. One of the industrial buildings of the early Republic, it stands at the corner of Tufan Hamam Street and Kemal Köker Avenue.',
  ),
  'tekke-cesmesi': MekanCevirisi(
    ozet: 'A fountain built by Sheikh İsmail in 1906, whose inscription encodes its date.',
    hikaye: 'The fountain adjoins the northeast of the last-congregation porch of the Mevlevihane Tekke Mosque. According to its inscription it was built by the lodge\'s sheikh, İsmail Hakkı Dede, on 10 Muharram 1324, that is 6 March 1906; the TDV Encyclopedia of Islam says the sheikh wrote the inscription himself. The four-line inscription in talik script, on pinkish stone, likens the fountain\'s water to Zamzam. Its façade is white dressed stone, with a black stone cornice and basin and decoration in coloured stones. In a 2013 restoration by the Foundations directorate it was taken apart completely; every stone but the inscription was replaced, and it was rebuilt in its original form in 2014.',
  ),
  'bekir-bey-mektebi': MekanCevirisi(
    ozet: 'A primary school from the late 19th century, next to the Bekir Bey Mosque.',
    hikaye: 'It is one of the neighbourhood schools where local children first learned to read and write. Standing right beside the mosque, it shows how worship and education were intertwined in an Ottoman neighbourhood.',
  ),
  'ahmet-celebi-medresesi': MekanCevirisi(
    ozet: 'A madrasa built in 1713; it has been used as a student dormitory since the 1950s.',
    hikaye: 'Also known as the Ramazaniye Madrasa, the building leans against the south and east walls of the Ahmet Çelebi Mosque. According to the ten-couplet inscription in talik over its door it was built in 1713 by Ahmet Çelebi, son of Şeyh Ramazan Efendi; it was his father Şeyh Ramazan who built the mosque in 1673. The inscription praises the founder and the building and says the school was founded to spread learning; its last couplet gives the name Ramazaniyye. According to its endowment deed the complex also had a primary school room, a kitchen and shops; the shops are gone. The L-shaped madrasa has student cells along the south and east sides of its courtyard. It was originally single-storey; in the 20th century a concrete floor was added on top, in the 1950s it became a dormitory and its rooms were altered, and in the 1980s its original entrance was removed and later rebuilt further in, in a different form.',
    not: 'A student dormitory; you may need permission to go inside.',
  ),
  'balikli-mescidi-kutuphanesi': MekanCevirisi(
    ozet: 'A historic library next to an 18th-century masjid.',
    hikaye: 'The building, from the eighteenth century, carries the trace of Antep\'s tradition of foundation libraries. It was affected by the 2023 earthquakes and is being repaired.',
    kapaliNedeni: 'Affected by the 2023 earthquakes and being repaired.',
  ),
  'oksuzler-mescidi': MekanCevirisi(
    ozet: 'A 16th-century masjid also known as the Hacı Hamza Masjid.',
    hikaye: 'This small neighbourhood masjid from the sixteenth century is one of Antep\'s oldest places of worship. It is still open for prayer today.',
  ),
  'hisvahan': MekanCevirisi(
    ozet: 'A han about 500 years old facing the castle; today a restaurant and small hotel.',
    hikaye: 'Also known as the Lala Mustafa Paşa Han, Hışvahan is the main building of the Lala Mustafa Paşa complex whose name it bears. It was built at the end of the 16th century and largely renewed in the 19th. Researchers consider it the city\'s oldest intensive commercial building and the starting point of the historic market axis that runs from the foot of the castle; according to Prof. Halil İbrahim Yakar, it is the oldest han in the city with a known building date. Hans were built near the castle for security. For a time it served as a silk-cocoon collection house. The municipality restored it in 2015, and with its stone rooms and courtyard it lives on today as a restaurant and boutique hotel.',
  ),
  'kebapci-halil-usta': MekanCevirisi(
    ozet: 'A kebab shop behind the Zeugma Museum, known for its küşleme since 1972.',
    hikaye: 'One of Antep\'s masters of küşleme, a lamb cut special to the city. The shop has done the same work since 1972 and is known for its simit kebab and the sumac salad put on the table when you arrive. It closes early in the afternoon.',
    not: 'Closed on Sundays; closes early in the late afternoon.',
  ),
  'gaziantep-sinagogu': MekanCevirisi(
    ozet: 'The synagogue where Antep\'s Jewish community prayed for centuries, restored in 2012.',
    hikaye: 'The construction date of the synagogue, a few minutes from the castle and the Alaüddevle Mosque, is unknown. It closed when the city\'s last Jewish families left in the 1970s and stood empty for many years. It was restored in 2012 through joint work by Turkey\'s Jewish community and the state, and opened to visitors in 2014; in December 2019 Hanukkah was celebrated here for the first time in forty years.',
    not: 'Visiting hours are irregular; it is good to ask before going.',
  ),
  'yesemek-gaziantep-mutfagi': MekanCevirisi(
    ozet: 'A tradesmen\'s restaurant on Hamdi Kutlar Street cooking 15-20 Antep dishes every day.',
    hikaye: 'A new-generation Antep tradesmen\'s restaurant. Beyran, onion kebab and Antep vegetable dishes change every day; with the mixed tray for four you can taste many dishes at once.',
  ),
  'havara-gogus-mutfagi': MekanCevirisi(
    ozet: 'The Göğüş family\'s seasonal Antep cuisine, in the same building as the Panorama December 25 Museum.',
    hikaye: 'For centuries the Göğüş family\'s dishes were cooked at Antep weddings and in the courtyards of their hosts. Havara is the first attempt to bring this tradition into a restaurant: the menu changes with the seasons, and a dish leaves the menu when its season ends. Run by women, the restaurant has a rooftop garden where it grows its own herbs.',
    not: 'The entrance is in the inner courtyard: go up the steps and walk about 50 metres towards the building on the right; facing the Panorama Museum entrance, it is 20 metres to the left. Reservations by phone only.',
  ),
  'culcuoglu-et-lokantasi': MekanCevirisi(
    ozet: 'A meat restaurant in Suyabatmaz known for its minced-meat and aubergine kebabs.',
    hikaye: 'The restaurant on Kalender Street, near Tahmis Kahvesi, is known for its minced-meat kebab, aubergine kebab and simit kebab; meze and soup are served with the meal.',
    not: 'Closed on Sundays.',
  ),
  'kadir-usta': MekanCevirisi(
    ozet: 'A tradesmen\'s restaurant in Eyüpoğlu making lahmacun and kebab.',
    hikaye: 'A tradesmen\'s restaurant on Eblehan Street in Eyüpoğlu making lahmacun and kebab.',
  ),
  'citir-lahmacun': MekanCevirisi(
    ozet: 'A small place in Bey Mahallesi making Antep-style lahmacun.',
    hikaye: 'A small place in Bey Mahallesi making thin Antep-style lahmacun.',
  ),
  'yener-usta': MekanCevirisi(
    ozet: 'A restaurant in Derekenarı at the foot of the castle, known for its kelle paça and lamb kulbastı.',
    hikaye: 'A restaurant on Derekenarı Street in the old city making kelle paça soup and lamb kulbastı (grilled cutlet).',
  ),
  'lokus-ciger': MekanCevirisi(
    ozet: 'A liver kebab shop in Derekenarı making Antep-style liver kebab.',
    hikaye: 'A liver kebab shop in Derekenarı, at the foot of the castle, making Antep-style liver kebab.',
    not: 'Closed on Mondays.',
  ),
  'cigerci-mustafa-kalealti': MekanCevirisi(
    ozet: 'A restaurant below the castle, in the Eminoğlu Mansion, making liver and other kebabs.',
    hikaye: 'A restaurant in the Eminoğlu Mansion below the castle in Seferpaşa making liver kebab; it also makes katmer and lahmacun.',
  ),
  'mutfak-sanatlari-merkezi': MekanCevirisi(
    ozet: 'The Metropolitan Municipality\'s culinary centre keeping nearly forgotten Antep dishes alive.',
    hikaye: 'Run by Gaziantep Metropolitan Municipality, the centre has brought Antep cuisine to the table since 2017, together with old recipes that were close to being lost. The menu changes every week; workshops on local food culture and cooking classes are also held under the same roof. It is on Zübeyde Hanım Boulevard, about 3 km west of the Kültür Yolu.',
    not: 'Closed on Tuesdays; open from 12 noon to 9 pm.',
  ),
  'seker-hani': MekanCevirisi(
    ozet: 'An 1850 travellers\' han; restored by the Metropolitan Municipality in 2024, with shops below; little is known of its story.',
    hikaye: 'Also known as the Şeker Durdu Han, it was built together with the neighbouring Güleç House; according to the inscription dated 1265 AH on that house\'s door, it was built in 1850. It was a travellers\' inn, with storerooms and a stable below and rooms above. From the pointed-arched portal on the east façade an open, L-shaped passage leads to a trapezoidal courtyard. The entrance is dressed in black and white stone and the ground-floor courtyard walls in alternating black and white courses; its column capitals are unusual among the region\'s hans. A courtyard door opens into the Güleç House. Over time the ground floor became storage and shops and the upper floor fell empty. The Metropolitan Municipality restored it thoroughly, and it reopened in 2024.',
  ),
  'huseyin-pasa-camii': MekanCevirisi(
    ozet: 'An 18th-century mosque bearing the name of Darendeli Hüseyin Paşa, who also built the Zincirli Bedesten.',
    hikaye: 'Also known as the Darendeli Hüseyin Paşa Mosque and the Çıkrıkçı Mosque, it dates to the early 18th century. Darendeli Hüseyin Paşa, whose name it bears, also built the city\'s covered market known today as the Zincirli Bedesten in those years, in 1718; that is why the bazaar\'s real name is the Hüseyin Paşa Bedesten.',
  ),
  'seyh-fethullah-hamami': MekanCevirisi(
    ozet: 'The 16th-century bathhouse of the complex; its current use is not recorded.',
    hikaye: 'The bath is part of the complex that Şeyh Fethullah founded in the 1550s; his endowment deeds of 1559 and 1564 list it with the mosque, lodge, madrasa and kastel. Evliya Çelebi also mentions it beside the mosque and madrasa. It has a cold room, a warm room and a hot room with three iwans and corner cells. The Foundations directorate repaired it in 1957, 1960 and 1972; the 2010 encyclopedia entry describes it as neglected.',
  ),
  'tabak-hamami': MekanCevirisi(
    ozet: 'A bathhouse built between 1543 and 1557, named after the tanners, and still in use today.',
    hikaye: 'The bath was built between 1543 and 1557 and takes its name from the leather tanners who used it. It still works as a hamam today. The cool and hot rooms have four-armed domes and the warm room a rectangular dome; the hot room has four alcoves. Algae marks can be seen on the surfaces that touch the water.',
  ),
  'lala-mustafa-pasa-imareti': MekanCevirisi(
    ozet: 'The complex\'s single-domed building; its purpose is not certain.',
    hikaye: 'The single-domed building of the Lala Mustafa Pasha complex founded in 1577. What it was used for is not known for certain.',
  ),
  'ahmet-celebi-camii': MekanCevirisi(
    ozet: 'A neighbourhood mosque built in 1673 for Şeyh Ramazan, whose wall clock now stands in a museum.',
    hikaye: 'The mosque in the Ulucanlar quarter was built in 1673 for Şeyh Ramazan. It had one of the carved wall clocks over two metres tall that local craftsmen made for Antep\'s mosques; this 2.22-metre clock was moved to the Mevlevihane Foundation Museum during the mosque\'s restoration in 2010, where it still keeps time.',
  ),
  'anadolu-hani': MekanCevirisi(
    ozet: 'A late 19th-century han with two courtyards; its facade was rebuilt in 1985.',
    hikaye: 'Because it has no inscription and is not named in old sources, nobody knows who built the han or when; it is thought to date from between the late 19th and early 20th centuries. It stands on Alaüddevle Street, an irregular two-storey han with two courtyards. It is a plain building entirely of white cut stone, decorated only on the window arches and the staircase. A pool sits in the middle of the first courtyard. When the Foundations Directorate repaired the han in 1985, the old street front was demolished and replaced with a new two-storey facade matching the neighbouring buildings.',
  ),
  'aziz-bedros-kilisesi': MekanCevirisi(
    ozet: 'An 18th-century Armenian church, now a cultural centre; few details are known.',
    hikaye: 'An Armenian church from the 18th century. Today it is used as the Ömer Ersoy Cultural Centre.',
  ),
  'devr-i-alem-para-muzesi': MekanCevirisi(
    ozet: 'A museum in a collector\'s home showing tonnes of banknotes and coins.',
    hikaye: 'The Gaziantep collector Esat Kaplan began collecting money in the Netherlands and carried on after returning to Turkey. Over more than thirty years he gathered tonnes of banknotes and coins from many countries and periods, most of them brought to him by airline pilots. In 2018 the collection weighed about 3 tonnes; later reports say it reached 4 tonnes from 200 countries. The museum is in his own house, which has 18 rooms, two fireplaces and two fountains.',
  ),
  'kaleoglu-magarasi': MekanCevirisi(
    ozet: 'An old quarry about 500 years old at the foot of the castle; today a cool café serving menengiç coffee.',
    hikaye: 'It is said to have been opened as a stone quarry about 500 years ago. Over the following centuries it sheltered elderly people who could not fight, and served as a stable, a pistachio store and, in wartime, an ammunition depot. It has 42 rooms and 12 pillars. When summer heat outside reaches 40 degrees, it stays between 13 and 15 degrees inside, and locals come here to cool off. Today it is run as a café known for menengiç coffee made over embers.',
  ),
  'aga-camii-gaziantep': MekanCevirisi(
    ozet: 'A 16th-century Ottoman mosque, also known as Yaycıoğlu and Şehreküstü Mosque.',
    hikaye: 'The mosque was built between 1554 and 1559 by Ferruh Ağa, or Ferruh Bey, a Tunisian-born district governor of Antep; the name Ağa Mosque comes from him. It is also called the Yaycıoğlu and Şehreküstü Mosque, the latter after the Şehreküstü quarter where it stands, on Şehitler Avenue.',
  ),
  'alaybey-camii-gaziantep': MekanCevirisi(
    ozet: 'A 16th-century Ottoman mosque, also known as Gami Bey Mosque.',
    hikaye: 'The mosque was built by an alaybey, the commander of the region\'s fief-holding cavalry; it is also called the Gami Bey Mosque. Its building date is unknown, but a court record of 1596 shows it existed before 1595. According to its inscription it was repaired in 1809. The last-congregation porch has four arches on three piers with cross vaults, and there is a small outer courtyard. The minaret to the northeast has a polygonal shaft and a single balcony. Its dressed stonework is fine.',
  ),
  'haci-nasir-camii': MekanCevirisi(
    ozet: 'A mosque from the Ottoman period; it was damaged in the earthquake of 6 February 2023.',
    hikaye: 'The building began as a masjid built by Hacı Nasır, a 16th-century figure, at the place now called the Apple Market. Some 130 to 140 years later Hasan Ağa, son of Kamalakzade Hacı Mahmut, added a pulpit and made it a mosque, which is why it is also called the Kamalakzade and Hacı Hasan Ağa Mosque. Its most important repair, according to the inscription over its door, was in 1812. Its spiral minaret and portal stand out. It is among the buildings damaged in the earthquake of 6 February 2023.',
  ),
  'handan-bey-camii': MekanCevirisi(
    ozet:
        'A 17th-century Ottoman mosque, also known as Handaniye and Handaliye.',
    hikaye: 'The mosque was built by Handan Ağa, remembered as the poorest of the Erzincan-born beys of Antep; records of 1647 name it after Handan Bey. It is also called the Handan Beyzade, Handaniye, Handaliye and Andaliye Mosque. It owned a saddlery that earned income for it. It was rebuilt in 1791, and later repairs were paid for from the saddlery\'s income. During the Defence of Antep it was damaged and could not be used, and it was repaired again afterwards. It stands right beside the Hamam Museum.',
  ),
  'karatarla-camii': MekanCevirisi(
    ozet: 'Built in 1586 as a small masjid and turned into a mosque in 1621; its minaret collapsed in the 2023 earthquake.',
    hikaye: 'The building was founded in 1586 as a small masjid. In 1621 the philanthropist Yürükzâde Gergerî Halil Çavuş enlarged it into a full mosque, which is why it is also called the Gergeri Halil Çavuş and Zincirli Mosque. It stands on Eski Saray Avenue inside the Shoemakers\' Bazaar. It took its present form in 1775. The provincial culture directorate calls its minaret the most elegant in Gaziantep. In the 2014 restoration the minaret was taken down and rebuilt; it collapsed in the earthquakes of 6 February 2023.',
  ),
  'kozluca-camii': MekanCevirisi(
    ozet: 'A 16th-century Ottoman masjid; it was damaged in the earthquake of 6 February 2023.',
    hikaye: 'The Cultural Inventory also records the building as Kozluca Masjid and dates it to the 16th-century Ottoman period. It is among the buildings damaged in the earthquake of 6 February 2023. The nearby Kozluca Kastel shares its name.',
  ),
  'kurkcu-hani-gaziantep': MekanCevirisi(
    ozet: 'A two-storey travellers\' inn built in 1890 by the Kürkçüyan family, according to its inscription.',
    hikaye: 'The inscription over the gate says the han was built in 1890 (1307 AH) by the Kürkçüyan family; the soap workshop next to it is dated 1887. It is a two-storey travellers\' inn around a single courtyard: storerooms, stables and service rooms on the ground floor, and travellers\' rooms behind an arcade on all four sides upstairs. The walls are light-coloured cut stone, with black and cream stone alternating at the main gate and the courtyard passages. Today its shops on the street are open, and some rooms are used as shops or storage.',
  ),
  'yeni-han-gaziantep': MekanCevirisi(
    ozet: 'A two-storey han thought to have been built between 1757 and 1785; the Kaleoğlu Cave is on its ground floor.',
    hikaye: 'Based on the names in the earliest title deeds, the han is thought to have been built between 1757 and 1785. It is one of the single-courtyard, two-storey hans of Ottoman architecture: storerooms and stables on the ground floor, travellers\' rooms upstairs. It is built of black and yellowish cut küfeki stone. The Kaleoğlu Cave on its ground floor was first a quarry and then a stable; restored, it is now a cool stop on the Culture Route.',
  ),
  'sire-hani': MekanCevirisi(
    ozet: 'A large caravanserai with three monumental gates, built over 25 years and finished in 1885.',
    hikaye: 'Built for Mustafa Ağa (Say), the han took 25 years to build and was finished in 1885. It is also known as Belde Hanı, Memleket Hanı and Şıra Hanı. It is a rectangular caravanserai of about 7,500 square metres, known for its three monumental gates. A fire left it unusable; Gaziantep Metropolitan Municipality restored it to its original form.',
  ),
  'tutun-hani-gaziantep': MekanCevirisi(
    ozet: 'One of the historic hans around the castle; it still stands after restoration.',
    hikaye: 'It takes its name from the tobacco merchants who once stayed and traded here. Its first owner was Hüseyin Ağa, son of Nur Ali Ağa; it is thought to date from the mid-18th century. It is a two-storey Ottoman inn with rooms around a single square courtyard. There is little ornament inside, but the black and white stonework is neat. Like most Gaziantep inns it was built near the citadel for safety. Restored in 2006, it now houses shops and a restaurant serving local home cooking.',
  ),
  'kumandan-cesmesi': MekanCevirisi(
    ozet: 'A historic fountain at the foot of the castle in Tabakhane, in the shade of a 150-year-old mulberry tree.',
    hikaye: 'The fountain stands in Tabakhane near Gaziantep Castle, in the garden of the Kır Kahvesi with its 150-year-old mulberry tree. Its water once came from a spring beneath the historic Naib Bath. During the 2006–2007 restoration by the Metropolitan Municipality, funded by the European Union, the spring\'s channel was blocked; the fountain was connected to the city mains and in 2009 it ran dry for a while over the water bill. The sources give no construction date.',
  ),
  'sehrekustu-konaklari': MekanCevirisi(
    ozet: 'Traditional houses on a cobbled street; no recorded history.',
    hikaye: 'Traditional Antep houses lined up along a cobbled street. The sources give no detailed history.',
  ),
  'metanet-lokantasi': MekanCevirisi(
    ozet: 'A Gaziantep restaurant that guidebooks recommend for beyran.',
    hikaye: 'Beyran is a lamb and rice soup turned deep red with plenty of pepper flakes, eaten in Gaziantep for breakfast and lunch. Metanet is among the places guidebooks recommend for trying it.',
  ),
  'katmerci-zekeriya-usta': MekanCevirisi(
    ozet: 'A shop known for its katmer filled with pistachio and kaymak.',
    hikaye: 'Katmer is like a large folded pancake; here it is filled with crushed Antep pistachio and kaymak (clotted cream). Fodor\'s calls the shop something of a local institution. The sources give no founding year.',
  ),
  'boztoprak-baklava': MekanCevirisi(
    ozet:
        'A baklava shop founded by Ali Boztoprak in 1920; Atatürk gave him '
        'his handkerchief.',
    hikaye:
        'Ali Boztoprak opened the shop in Gaziantep in 1920, and the family '
        'has made baklava for four generations. When Atatürk came to '
        'Gaziantep in 1933 he gave his handkerchief to Ali Boztoprak; news '
        'reports say there were only three baklava makers in the city then. '
        'The family kept the handkerchief for decades. The shop is on '
        'Atatürk Boulevard, near the house where Atatürk stayed, today the '
        'Atatürk Memorial Museum.',
  ),
  'zeki-inal-baklava': MekanCevirisi(
    ozet: 'A baklava shop on Atatürk Boulevard, run by the fourth generation.',
    hikaye:
        'The shop is run today by Bülent İnal, son of Zeki İnal and the '
        'fourth generation of the family to make baklava. He studied '
        'mechanical engineering, then returned to the family trade he had '
        'helped with since the age of seven. Besides kaymak baklava, it is '
        'known for its special baklava with extra pistachio and less sugar, '
        'and for şöbiyet.',
  ),
  'kasap-selcuk-usta': MekanCevirisi(
    ozet:
        'A butcher-grill in the side street facing the castle, cooking '
        'külbastı and kıyma since 1985.',
    hikaye:
        'Selçuk Usta has worked in the side street facing the castle since '
        '1985, in Antep\'s butcher style: the meat is chosen and cooked over '
        'the fire. The menu has only two things, külbastı (grilled cutlet) '
        'and kıyma (minced meat); they come with tablacı salad, ayran and '
        'tırnak pide. It is an open kitchen: like a craft workshop, every '
        'step from choosing the meat to cooking it can be watched.',
  ),
  'kosk-kebap': MekanCevirisi(
    ozet: 'A kebab house on the north side of the castle, open since 1996.',
    hikaye:
        'On the north side of the castle, a few steps from Kasap Selçuk '
        'Usta. It has carried on the Antep kebab tradition since 1996. It is '
        'an open kitchen: like a craft workshop, every step from preparing '
        'the kebab to the fire can be watched.',
  ),
  'emir-ali-hani': MekanCevirisi(
    ozet: 'Builder and date unknown; repaired in 1741 and rebuilt in 1822; most of it cannot be used.',
    hikaye: 'When and by whom the han was built is unknown; the surviving documents suggest it may date from before the Ottomans, from the Mamluk or Ayyubid period. The Hüseyin Paşa endowment deed of 1719 mentions a "Han-ı Sebil" built by Seyyid Ali. The han was repaired by Emir Ali in 1741 and, after the fire of 1791, rebuilt by Hacı Arif Efendi in 1822. It is also called the Sirkeci, Sebil, Seyyid Ali and Çekirdekçi Han. Built on sloping ground, it is an irregular, single-courtyard, two-storey travellers\' inn; old records list three large caves, a pool, twelve shops and a house. Today it is badly dilapidated.',
    not: 'Most of it is not usable.',
  ),
  'tuz-hani': MekanCevirisi(
    ozet: 'A 17th-century han; the page gives no further information.',
    hikaye: 'Neither the han\'s inscription nor its endowment deed survives. Because it appears in 17th-century court records and Evliya Çelebi mentions it on his visit in 1648, it is thought to date from the late 16th century. It is a two-storey han around a single courtyard: storerooms, stables and shops below, travellers\' rooms above. In its northwest corner is the Yüksek Kahve, one of the city\'s famous coffeehouses.',
  ),
  'yuzukcu-hani': MekanCevirisi(
    ozet: 'A two-storey travellers\' inn built in 1800–1801, according to the inscription over its gate.',
    hikaye: 'The one-line inscription over the main gate reads "Year 1215", which corresponds to 1800–1801. Who commissioned the han is unknown. Shaped by the road and the plot, it is an irregular, single-courtyard, two-storey Ottoman travellers\' inn: storerooms, vaulted recesses, a well and a two-part stable cut into the rock on the ground floor, and nine travellers\' rooms behind a seven-bay arcade on wooden piers upstairs. The walls are yellowish cut stone; its only decoration is the main gate, with black and yellow stones in alternating rows. Today it is in poor condition, and a few ground-floor rooms are used as shops and storage.',
  ),
  'naib-hamami': MekanCevirisi(
    ozet: 'A 16th-century stone bathhouse that still works as a hamam today.',
    hikaye: 'Built at the start of the 16th century, the Naib Bath is one of Gaziantep\'s stone bathhouses still in use as a hamam. The cool room has a four-armed dome, the warm room a rectangular dome and the hot room a star-shaped dome; the hot room has six alcoves. The water of the nearby Kumandan Fountain once came from a spring beneath this bath. Algae marks can be seen on the surfaces that touch the water.',
  ),
  'mecidiye-han': MekanCevirisi(
    ozet: 'Recorded as the Nakip Han in 1756; shops line two of its sides; awaiting restoration.',
    hikaye: 'It appears in records from 1756 under the name Nakip Han. Two of its sides are lined with shops.',
    not: 'Awaiting restoration.',
  ),
  'budeyri-hani': MekanCevirisi(
    ozet: 'Early 1900s, restored in 2004; its current use is not recorded.',
    hikaye: 'Also known as İnceoğlu Hanı and Elbeyli Hanı, the han has no certain construction date; it is thought to have been built in the early 1900s. It is a two-storey, single-courtyard han, but unlike classic Ottoman hans its courtyard is enclosed only on the south and north, not on all four sides. The south wing has fifteen rooms opening onto the courtyard; the north wing has shops facing the street below and travellers\' rooms behind an arcade above. Its stable consists of 32 cross-vaulted bays in three rows. Bullet marks from the Defence of Gaziantep can be seen on its walls.',
  ),
  'ayasofya': MekanCevirisi(
    ozet: 'The dome Justinian built in 532, about fifteen hundred years old.',
    hikaye: 'Emperor Justinian had Hagia Sophia built in 532; its architect was Isidore of Miletus. In the Ottoman period it was turned into a mosque and Mimar Sinan repaired the building. During the Fossati restoration ordered by Sultan Abdülmecid in the 19th century, the master N. Lanzoni made a gilded tughra on marble.',
  ),
  'sultanahmet-camii': MekanCevirisi(
    ozet: 'Sultan Ahmed I\'s mosque, with six minarets and more than twenty-one thousand tiles.',
    hikaye: 'Ahmed I had the mosque built; its architect was Sedefkâr Mehmed Ağa. Work began in 1609, it opened for prayer in 1616 and was finished in 1617. Six minarets were an arrangement never tried before at the time; inside there are more than twenty-one thousand tiles.',
    not: 'Restoration is ongoing.',
  ),
  'yerebatan-sarnici': MekanCevirisi(
    ozet: 'A 6th-century underground cistern known for its Medusa heads.',
    hikaye: 'The Basilica Cistern is a water structure built in the Byzantine period, in the 6th century. The Medusa heads beneath two of its columns are its most visited corner. Istanbul Metropolitan Municipality completed its restoration on 21 July 2022.',
  ),
  'topkapi-sarayi': MekanCevirisi(
    ozet: 'The palace Mehmed the Conqueror built between 1460 and 1478, a museum since 1924.',
    hikaye: 'Mehmed the Conqueror built the palace between 1460 and 1478 and named it Saray-ı Cedid, the New Palace. Ottoman sultans lived here until the middle of the 19th century. Its present name came from the wooden Topkapı Shore Palace, built under Mahmud I and later burned. On 3 April 1924 it became a museum by Atatürk\'s order.',
  ),
  'suleymaniye-camii': MekanCevirisi(
    ozet: 'The largest complex of the 16th century, built by Mimar Sinan for Suleiman the Magnificent.',
    hikaye: 'Suleiman the Magnificent commissioned the Süleymaniye, and Mimar Sinan built it on the hill overlooking the sea between 1550 and 1557. According to Evliya Çelebi, Sinan set the jewels sent by Shah Tahmasp of Iran into the decoration of one minaret; that minaret is therefore called the Jewel Minaret.',
  ),
  'rustem-pasa-camii': MekanCevirisi(
    ozet: 'A Sinan mosque built above shops, known for its İznik tiles.',
    hikaye: 'Grand vizier Rüstem Pasha had Mimar Sinan build the mosque; most of it was finished in 1563. It sits on a high platform above vaulted storerooms and shops in the busy trading streets of Tahtakale. Its most famous feature is the İznik tiles covering its walls.',
  ),
  'kariye-camii': MekanCevirisi(
    ozet: 'A fifteen-hundred-year-old building known for its 14th-century mosaics and frescoes.',
    hikaye: 'The first building here was founded in the 5th or 6th century. When it nearly collapsed in the 11th century, the Komnenos family rebuilt it. Its side chapel was added between 1316 and 1321; its famous mosaics and frescoes date from the 14th century. It was turned into a mosque in 2020 and has been open for prayer and visits since 6 May 2024.',
  ),
  'fethiye-camii': MekanCevirisi(
    ozet: 'A building in Balat turned from a church into a mosque under Murad III.',
    hikaye: 'Fethiye Mosque rose in Balat as a Byzantine church and was turned into a mosque under Murad III. Evliya Çelebi writes that one of the Byzantine emperors had a church built near this mosque.',
  ),
  'yeni-cami': MekanCevirisi(
    ozet: 'The Valide Sultan Mosque in Eminönü, begun in 1597.',
    hikaye: 'Construction of the New Mosque began in 1597 with the architect Davud Ağa; it is also called the Valide Sultan Mosque. The complex also has a sundial, a birdhouse and the Royal Pavilion. After restoration it reopened for prayer on 6 January 2023.',
  ),
  'misir-carsisi': MekanCevirisi(
    ozet: 'The 17th-century market of the New Mosque complex, also known as the Valide Bazaar.',
    hikaye: 'The Spice Bazaar was founded in the 17th century as part of the New Mosque complex and is also known as the Valide Bazaar. It has five monumental gates; a wooden muezzin\'s kiosk stands beside one of them.',
  ),
  'kurukahveci-mehmet-efendi': MekanCevirisi(
    ozet: 'A shop on Tahmis Street where coffee has been roasted since the 1870s.',
    hikaye: 'The coffee shop\'s history goes back to the 1870s. Hulusi Bey, of the second generation, had the architect Zühtü Başar build today\'s art deco building in place of the old shop. The emblem drawn by graphic artist İhap Hulusi in 1932 is still used today.',
  ),
  'beyazit-camii': MekanCevirisi(
    ozet: 'The mosque Bayezid II built between 1497 and 1506, with minarets standing apart from the building.',
    hikaye: 'Bayezid II had the mosque built; work began in 1497-1498 and ended in 1505-1506. Its two minarets are not attached to the body of the mosque but stand beside it; the guesthouses between them were later joined to the mosque.',
  ),
  'kapalicarsi': MekanCevirisi(
    ozet: 'A market of 4,000 shops founded under Mehmed the Conqueror to fund Hagia Sophia.',
    hikaye: 'The Grand Bazaar was founded under Mehmed the Conqueror to provide income for Hagia Sophia and its foundations. Today it has about 4,000 shops. Above the Nuruosmaniye Gate is the tughra of Abdülhamid II recording the 1896 repairs.',
  ),
  'sehzade-camii': MekanCevirisi(
    ozet: 'The mosque Suleiman the Magnificent had Sinan build for his son Şehzade Mehmed, who died young.',
    hikaye: 'Suleiman the Magnificent had this mosque built in memory of his son Şehzade Mehmed, who died in Manisa. Mimar Sinan began work on 14 June 1543 and finished in 1548. According to Evliya Çelebi, nearly eight thousand oil lamps burned inside every night.',
  ),
  'kucuk-ayasofya': MekanCevirisi(
    ozet: 'A 6th-century church dedicated to Saints Sergius and Bacchus, now a mosque.',
    hikaye: 'The building was founded in the 6th century as a church of Saints Sergius and Bacchus and turned into a mosque in the Ottoman period. Evliya Çelebi writes that people called it Little Hagia Sophia because its many-columned lead dome resembled Hagia Sophia\'s.',
  ),
  'sultanahmet-meydani': MekanCevirisi(
    ozet: 'The site of the Hippodrome of Constantinople; the Obelisk, the Walled Obelisk and the Serpent Column stand here.',
    hikaye: 'The square is the site of the Hippodrome of Constantinople, where chariot races were held in Roman and Byzantine times. The Obelisk of Theodosius, the Walled Obelisk and the Serpent Column stand on it. When the Latins occupied the city in 1204, the four-horse Quadriga statue from the hippodrome was taken to St Mark\'s Basilica in Venice.',
  ),
  'arkeoloji-muzeleri': MekanCevirisi(
    ozet: 'The museum founded as the Imperial Museum, home of the Sarcophagus of the Mourning Women.',
    hikaye: 'The museum was founded in the Ottoman period as the Müze-i Hümayun (Imperial Museum); its building is one of the works of the architect Alexandre Vallaury. Its collection includes works such as a statue of Alexander the Great and the Sarcophagus of the Mourning Women.',
    ucret: '200 TL for Turkish citizens, €15 for foreign visitors; free for citizens aged 8-18 and over 65. (turkishmuseums.com, December 2026)',
  ),
  'turk-islam-eserleri-muzesi': MekanCevirisi(
    ozet: 'A museum of more than 40,000 works in Pargalı İbrahim Pasha\'s palace of 1524.',
    hikaye: 'The museum is in the 1524 palace of Pargalı İbrahim Pasha, grand vizier to Suleiman the Magnificent. It opened in 1914 as the Museum of Islamic Foundations. It holds more than 40,000 works, including calligraphy, tiles and carpets, and is also known for sections that recreate nomad tents.',
    ucret: '200 TL for Turkish citizens, €17 for foreign visitors; free for citizens under 18 and over 65. (Ministry museum page, December 2026)',
    erisilebilirlik: 'Has a lift; the museum is listed as accessible.',
  ),
  'bozdogan-kemeri': MekanCevirisi(
    ozet:
        'A 4th-century Roman aqueduct running through the middle of the city.',
    hikaye: 'The Bozdoğan Aqueduct was built in the 4th century, in the Roman period; it is also known as the Aqueduct of Valens and the Kırkçeşme Aqueduct. Atatürk Boulevard now runs beneath it.',
    not: 'Restoration is ongoing.',
  ),
  'zeyrek-camii': MekanCevirisi(
    ozet: 'The church of the 12th-century Pantokrator Monastery, now a mosque.',
    hikaye: 'In the 12th century the building was the church of the Byzantine Pantokrator Monastery, and it was turned into a mosque in the Ottoman period. It lies inside the UNESCO World Heritage area and has a cistern beneath it.',
  ),
  'fatih-camii': MekanCevirisi(
    ozet: 'Mehmed the Conqueror\'s mosque; rebuilt under Mustafa III.',
    hikaye: 'Mehmed the Conqueror had the mosque built; its architect was Sinan-ı Atik, and the building was rebuilt under Mustafa III. Evliya Çelebi describes the hadith about the conquest of Istanbul written in gold and lapis blue on white marble beside the qibla gate.',
  ),
  'sokullu-camii': MekanCevirisi(
    ozet: 'A 16th-century mosque grand vizier Sokullu Mehmed Pasha had Mimar Sinan build.',
    hikaye: 'Sokullu Mehmed Pasha had the mosque built in the 16th century; its architect is Sinan. With a madrasa, a dervish lodge, a fountain and a cistern it forms a complex.',
  ),
  'binbirdirek-sarnici': MekanCevirisi(
    ozet: 'A 5th-century Byzantine cistern also known as the Cistern of Philoxenos.',
    hikaye: 'Binbirdirek ("a thousand and one columns") is a cistern built in the 5th century, in the Byzantine period, and is also called the Cistern of Philoxenos.',
  ),
  'sirkeci-gari': MekanCevirisi(
    ozet: 'A historic railway station with a clock tower, opened on 3 November 1890.',
    hikaye: 'Construction of the station began on 11 February 1888; its architect was August Jachmund. Ahmet Muhtar Pasha opened it on 3 November 1890 on behalf of Abdülhamid II. Its opening date is written on its side facade in both the Rumi and the Gregorian calendars, and it houses the Istanbul Railway Museum.',
  ),
  'cemberlitas': MekanCevirisi(
    ozet: 'A column from the time of Constantine, wrapped in iron hoops.',
    hikaye: 'Çemberlitaş was raised in the 4th century under the Roman emperor Constantine. Evliya Çelebi writes that the masters wrapped the column in forty places with iron hoops as thick as a man\'s calf; that is where its name ("the hooped stone") comes from.',
  ),
  'vefa-bozacisi': MekanCevirisi(
    ozet: 'A boza shop run by the fourth generation since 1876.',
    hikaye: 'Hacı Sadık Bey from Prizren came to Istanbul in 1870 and opened this shop in Vefa in 1876. He changed the thick, sour, runny boza he found in Istanbul and made a smoother, lighter and sweeter boza. The fourth generation runs the shop today.',
  ),
  'kurkcu-han': MekanCevirisi(
    ozet: 'A 15th-century han; the page gives no further information.',
    hikaye: 'One of Istanbul\'s oldest hans, from the 15th century. The source gives no further information.',
  ),
  'serefiye-sarnici': MekanCevirisi(
    ozet: 'A cistern in Binbirdirek; its date and builder are not recorded; there is a light show.',
    hikaye: 'A Byzantine cistern in Binbirdirek. A light show is held inside today.',
    ucret: '1 TL for Turkish citizens on showing ID, every day from 10:00 to 18:00. (News report, September 2026)',
  ),
  'mersin-arkeoloji-muzesi': MekanCevirisi(
    ozet: 'Thousands of years of Mersin\'s finds, from Yumuktepe to Soli, under one roof.',
    hikaye: 'The museum was founded in 1978 and first opened in the Halkevi building. Its present building opened on 18 May 2017. A time tunnel shows works from the Palaeolithic onward, among them finds from Yumuktepe, Soli and Elaiussa Sebaste.',
  ),
  'mersin-deniz-muzesi': MekanCevirisi(
    ozet:
        'Turkey\'s fourth naval museum, right next to the Archaeology Museum.',
    hikaye: 'Building began on 16 September 2009 and the museum opened on 14 July 2011. It is Turkey\'s fourth naval museum. The main hall has portraits of Çaka Bey, Umur Bey, Piri Reis and Cezayirli Gazi Hasan Pasha, and in the interactive hall visitors can watch films about the ships Hamidiye, Yavuz and Nusret.',
  ),
  'yumuktepe-hoyugu': MekanCevirisi(
    ozet: 'A mound inside the city, settled from the Neolithic to Byzantine times.',
    hikaye: 'Yumuktepe is a mound settled layer upon layer from the Neolithic to Byzantine and medieval times. John Garstang made the first excavations in 1936-1938; later Veli Sevin and Isabella Caneva continued them. Outside the city in 1936, the mound is now surrounded by the buildings of Toroslar.',
  ),
  'mersin-ataturk-evi': MekanCevirisi(
    ucret: 'Free (muze.gov.tr).',
    ozet: 'The mansion where Atatürk stayed eleven days with Latife Hanım in 1925.',
    hikaye: 'H. Christman, Germany\'s consul in Mersin, built the mansion in 1887 on a 1,270-square-metre plot when he married into the Mavromatı family of Mersin; it was then called the Krizman mansion. On 20 January 1925 it was given to Mustafa Kemal Pasha and his wife Latife Hanım on their visit to Mersin, and they stayed eleven days. The Tahinci family later bought it and it was known for a while as the Tahinci mansion; in 1972 it became a private school, Toros College. The state bought it in 1983, and after restoration it opened on 12 October 1992 as a museum of Atatürk and the War of Independence. Downstairs are photographs from Atatürk\'s visits to Mersin, documents and 22 of his personal belongings brought from Anıtkabir; upstairs, seven rooms around a hall show ethnographic pieces.',
  ),
  'mersin-kent-tarihi-muzesi': MekanCevirisi(
    ozet: 'Mersin\'s city memory in a bay-windowed house about 150 years old.',
    hikaye: 'A private museum restored and opened by Mustafa Erim on 4 September 2010. It shows photographs of Atatürk\'s visits to Mersin, documents on Yumuktepe, historical documents from 70 schools and records of the resistance to the French occupation in the War of Independence.',
    kapaliNedeni: 'Shown as permanently closed on Google Maps; it is not known whether it will reopen (23 December 2026).',
  ),
  'mersin-ulu-camii': MekanCevirisi(
    ozet: 'A large two-minaret mosque north of Atatürk Park.',
    hikaye: 'The first mosque was built in 1898 as Yeni Cami by leading people of Mersin, among them Abdülkadir Seydavi. It was rebuilt in the 1970s and named Ulu Cami; the new building was finished in 1979. Its prayer hall holds three thousand people.',
  ),
  'sen-antuan-kilisesi': MekanCevirisi(
    ozet: 'A 19th-century church on Uray Street, built under Abdülmecid\'s decree.',
    hikaye: 'The decision to build the church was taken in 1853; Sultan Abdülmecid\'s decree is dated 18 September 1855. Capuchin friars run it. Today it is a co-cathedral of the Apostolic Vicariate of Anatolia.',
  ),
  'mersin-ortodoks-kilisesi': MekanCevirisi(
    ozet: 'An Orthodox church built in 1870 by Christians who came from Syria and Lebanon.',
    hikaye: 'The church was built in 1870, in the Ottoman period, by Christians who had moved to Mersin from Syria and Lebanon. Today it belongs to the Greek Orthodox Patriarchate of Antioch. An inscription dedicates it to the Archangel Michael; some sources also name Gabriel.',
  ),
  'mersin-opera': MekanCevirisi(
    ozet: 'An opera and ballet stage in the building opened as the Halkevi in 1946.',
    hikaye: 'The Mersin Halkevi (People\'s House) was founded in 1933, and its present building opened on 29 October 1946, planned with a theatre, a concert hall, classrooms and workshops. When the Halkevleri closed in 1951, one wing became a cinema and the rest a library and a girls\' vocational school; for a while it also housed the Mersin Archaeological Museum. It passed to the Ministry of Culture in 1977. Today Mersin opera and ballet perform in its main hall, and most performances of the Mersin International Music Festival are held there.',
  ),
  'silivri-piri-mehmed-pasa-camii': MekanCevirisi(
    ozet: 'A mosque in the middle of Silivri, built by Grand Vizier Piri Mehmed Pasha in 1530-31.',
    hikaye: 'According to the inscription above its door, the mosque was built in 1530-31; it was commissioned by Piri Mehmed Pasha, grand vizier from 1518 to 1523. Of the complex\'s soup kitchen, inn, school and madrasa, only the mosque survives. Piri Mehmed Pasha\'s marble sarcophagus lies in the walled graveyard on the qibla side; the mosque was restored and reopened for prayer in 2016.',
  ),
  'silivri-kalepark': MekanCevirisi(
    ozet: 'An open-air museum full of stone works inside the castle on the hill above the sea.',
    hikaye: 'The castle is dated to the 3rd century; most of the surviving remains are from the 9th and 12th centuries. Kalepark inside it opened on 30 August 2020. About 150 stone works from the Roman, Byzantine and Ottoman periods, found in and around Silivri, are shown here.',
  ),
  'buyukcekmece-koprusu': MekanCevirisi(
    ozet: 'The 636-metre stone bridge Mimar Sinan built across the mouth of Lake Büyükçekmece.',
    hikaye: 'Work on the bridge began in 1566 and it opened in 1567; its architect was Mimar Sinan. Evliya Çelebi writes that construction began under Suleiman the Magnificent and was completed under Selim II. Divided into four sections by three islets, the bridge has 28 spans and is 636 metres long.',
    not: 'Under restoration.',
  ),
  'buyukcekmece-sokullu-camii': MekanCevirisi(
    ozet: 'Sinan\'s small mosque at the east end of the bridge, with a minaret carved from a single stone.',
    hikaye: 'Grand Vizier Sokollu Mehmed Pasha had Mimar Sinan build the mosque, completed in 1567. Today it is a ruin; its minaret, one gateway and a low wall remain. A minaret carved from a single stone is unique in Turkey.',
  ),
  'kucukcekmece-koprusu': MekanCevirisi(
    ozet: 'A stone bridge Mimar Sinan completed in 1560, on the site of Byzantine bridges.',
    hikaye: 'Justinian in 558 and Basil I in the 9th century had bridges built at this spot. Mimar Sinan built today\'s bridge under Suleiman the Magnificent and completed it in 1560. The restoration finished in 2008 showed that the bridge has 13 spans, not 12 as had been thought.',
  ),
  'florya-ataturk-deniz-kosku': MekanCevirisi(
    ozet: 'Atatürk\'s summer pavilion built over the sea.',
    hikaye: 'The pavilion was commissioned by the Istanbul municipality from the architect Seyfi Arkan and opened on 14 August 1935. It stands about 70 metres offshore on steel piles driven into the seabed and is joined to the beach by a wooden pier. Atatürk spent the summer of 1936 here, holding political and scientific meetings, and received King Edward VIII of Britain and Mrs Simpson. He last used it on 28 May 1938. It passed to the National Palaces in 1988 and became a museum after restoration; it holds the photo exhibition "Atatürk in Istanbul".',
    kapaliNedeni: 'Shown as temporarily closed on maps; no reason given.',
  ),
  'yedikule-hisari': MekanCevirisi(
    ozet: 'A fortress enclosing the towers of the Golden Gate, first a treasury, then a dungeon.',
    hikaye: 'Mehmed II built the fortress in 1458, adding three towers to the Golden Gate towers of the Theodosian emperors and closing off the section. It first held the state treasury; when the treasury moved to Topkapı Palace in the 16th century it became a dungeon for famous captives. Osman II was imprisoned and killed here in 1622; the fortress became a museum in 1895.',
    not: 'Under restoration.',
  ),
  'haydarpasa-gari': MekanCevirisi(
    ozet: 'The Istanbul head of the Anatolian railway, on the water\'s edge.',
    hikaye: 'It is one of Istanbul\'s two main railway terminals and the start of the lines to Anatolia. Rescue excavations that began on the platforms in 2018 during the Marmaray works found material from the 5th century BC to the Republican period, among them coins of Chalcedon and an early Byzantine church.',
    not: 'Under restoration.',
  ),
  'sureyya-operasi': MekanCevirisi(
    ozet: 'The first opera house on the Asian side; it worked as a cinema for nearly eighty years.',
    hikaye: 'Süreyya Pasha began building it in 1924 to a design by Kegham Kavafyan; it opened on 6 March 1927 as the Süreyya Operetta. Because its stage was left unfinished, no operetta was ever staged and it became a cinema in 1930. After restoration by Kadıköy Municipality it reopened as an opera house on 14 December 2007.',
  ),
  'moda-iskelesi': MekanCevirisi(
    ozet: 'A pier designed by Vedat Tek in 1916-17, now a library and café.',
    hikaye: 'The pier building was built in 1916-1917 in neoclassical style; its architect was Vedat Tek. Over time it served as a pier, a restaurant and a casino. Istanbul Metropolitan Municipality restored it and opened it as a book café and library on 19 August 2022.',
  ),
  'nusratiye-camii': MekanCevirisi(
    ozet: 'A church built by Maronite Christians that later became a mosque.',
    hikaye: 'The building was built in 1876 by Maronite Christians as a church and was used as a church until 1952. It was converted into a mosque in 1985.',
  ),
  'muftu-camii-mersin': MekanCevirisi(
    ozet: 'A mosque and madrasa built by Mufti Emin Efendi in 1884.',
    hikaye: 'Mufti Emin Efendi had the mosque and madrasa built in 1884. Its mihrab is decorated in a late 19th-century style and carries a tughra. The General Directorate of Foundations restored it in 2007.',
  ),
  'tutuncuzade-konagi': MekanCevirisi(
    ozet: 'A mansion built by Master Ligor in 1900-1905; under restoration.',
    hikaye: 'Master Ligor built the mansion in 1900-1905 for the İskitoğlu family from Kayseri. After the population exchange it became the home of the Tütüner family, exchangees from Crete. It is expected to host cultural events after its restoration.',
    not: 'Under restoration; whether it is open to visitors is unverified.',
  ),
  'mersin-deniz-feneri': MekanCevirisi(
    ozet: 'A lighthouse built by the French in 1880 and repaired in 1955.',
    hikaye: 'The present lighthouse was built by the French in 1880 and repaired in 1955. The Cultural Inventory lists it as accessible; whether visitors can go inside is unverified.',
  ),
  'soli-pompeiopolis': MekanCevirisi(
    ozet:
        'A Cilician harbour city with a colonnaded street and an ancient port.',
    hikaye: 'Greeks from Rhodes founded Soli around 700 BC. After 68 BC Pompey made it a naval base against the pirates, and the city took his name as Pompeiopolis. On the colonnaded street running from the north gate to the harbour, 41 columns still stand, 33 with their capitals. The harbour was enlarged under Hadrian.',
    not: 'The site may be fenced; visiting status and hours are unverified.',
  ),
  'aratos-anit-mezari': MekanCevirisi(
    ozet:
        'A Hellenistic tomb attributed to Aratus, poet and astronomer of Soli.',
    hikaye: 'The tomb is attributed to Aratus of Soli (c. 315-240 BC), the poet and astronomer who wrote the Phaenomena. 19th-century travellers recorded it as the \'Tomb of Aratus\'. Excavation began in 2020; in 2021, when fallen blocks were removed, an east-west entrance corridor came to light.',
  ),
  'mersin-dikilitas': MekanCevirisi(
    ozet: 'A roughly hewn 15-metre stone monument beside the old Roman road.',
    hikaye: 'A roughly hewn stone about 15 metres tall, 4 metres wide and 2 metres thick, with no carving on it. It is thought to be a victory monument of the Assyrian king Sennacherib; this is a hypothesis, not certain.',
  ),
  'hanri-atat-evi': MekanCevirisi(
    ozet: 'The house of Mersin\'s long-established Atat family, restored as a restaurant.',
    hikaye: 'The house belonged to the Atat family, one of Mersin\'s old families. After restoration it was turned into a restaurant. It is an example of the civil architecture of Levantine Mersin.',
  ),
  'aya-irini': MekanCevirisi(
    ozet: 'A Byzantine church in the outer court of Topkapı Palace, never converted into a mosque.',
    hikaye: 'It burned in the Nika revolt of 532 and was rebuilt under Justinian, finished in 548. It is one of two Byzantine churches in Istanbul that survive without ever having been converted into a mosque. After the conquest it lay inside Topkapı Palace and served as an arsenal until 1826. Today it is a museum and concert hall.',
  ),
  'nuruosmaniye-camii': MekanCevirisi(
    ozet: 'The first monumental work of Ottoman Baroque, at the gate of the Grand Bazaar.',
    hikaye: 'Mahmud I began it in 1748; his brother Osman III finished it in 1755 and it took his name. Its architect Simeon Kalfa was the first non-Muslim put in charge of a major imperial building. Its dome is about 25.4 metres across, the third largest historic dome in Istanbul.',
  ),
  'buyuk-valide-han': MekanCevirisi(
    ozet:
        'The largest historic han in Istanbul, with city views from its roof.',
    hikaye: 'Kösem Valide Sultan had it built in 1651; its income supported the Çinili Mosque in Üsküdar. It is the largest historic han in Istanbul. Its north-east corner holds the remains of the Byzantine Tower of Eirene. The building is worn today, but shops and workshops still run there.',
    not: 'The building is worn; roof access and visiting conditions are unverified.',
  ),
  'cagaloglu-hamami': MekanCevirisi(
    ozet: 'A double hamam built by Mahmud I in 1741 to fund Hagia Sophia\'s library.',
    hikaye: 'According to the inscription over its door, Mahmud I built it in 1741 to provide income for his library in Hagia Sophia. It is a double hamam with separate sections for men and women. It was one of the last major hamams built in Ottoman Istanbul and still works as a bath today.',
    not: 'A working hamam; prices are unverified.',
  ),
  'kalenderhane-camii': MekanCevirisi(
    ozet: 'A former Byzantine church turned mosque, at the foot of the Aqueduct of Valens.',
    hikaye: 'The site first held a Roman bath, then three successive churches; the present building dates from the late 12th century. It was most likely dedicated to the Theotokos Kyriotissa. Frescoes of Saint Francis of Assisi found here are the oldest known image of the saint; they are now in the Archaeological Museums. It was converted into a mosque in 1746.',
  ),
  'laleli-camii': MekanCevirisi(
    ozet: 'A Baroque imperial mosque built by Mustafa III in 1760-1764.',
    hikaye: 'Mustafa III began it in 1760 and it was finished in 1764; it was repaired after the 1766 earthquake. It is an imperial mosque built before a victory rather than after one. Mustafa III and Selim III are buried in its tomb.',
  ),
  'tekfur-sarayi-muzesi': MekanCevirisi(
    ozet: 'A Byzantine palace at the corner of the land walls, later a tile workshop, now a museum.',
    hikaye: 'It was built in the late 13th or early 14th century as part of the Blachernae palace complex. From 1719, for about a century, a workshop here made tiles similar to İznik tiles. After restoration it opened as a museum.',
    not: 'Opening hours are unverified.',
  ),
  'edirnekapi-mihrimah-sultan-camii': MekanCevirisi(
    ozet: 'A complex Sinan built for Mihrimah Sultan, just inside the land walls.',
    hikaye: 'A 16th-century complex that Mimar Sinan built for Mihrimah Sultan, daughter of Süleyman the Magnificent. It stands on one of the city\'s highest hills at Edirnekapı, just inside the walls. The complex also includes a hamam, a primary school, a fountain, a tomb and a graveyard.',
  ),
  'baris-manco-evi': MekanCevirisi(
    ozet: 'The house in Moda where Barış Manço lived from 1984 until his death, now a museum.',
    hikaye: 'The house was built in the late 19th century as one of twin houses for an Englishman named Dowson, designed by Constantine Pappa; its twin was demolished in 1967. Barış Manço bought it in 1984 and lived there until his death. Kadıköy Municipality turned it into a museum in 2010.',
    not: 'Opening hours and fees are unverified.',
  ),
  'osman-aga-camii-kadikoy': MekanCevirisi(
    ozet: 'A mosque in the middle of Kadıköy market, first built in 1612.',
    hikaye: 'Mısırlı Osman Ağa, chief of the Gate of Felicity under Ahmed I, built the first mosque in 1612. Mahmud II had it repaired in 1811. When it burned in the 1878 Kadıköy fire, the present building went up the same year.',
  ),
  'nuri-mehmet-pasa-camii': MekanCevirisi(
    ozet: 'An 18th-century Ottoman mosque, also known as Cami\'u\'n-Nur.',
    hikaye: 'According to court records and an imperial decree, the mosque was built by Nuri Mehmet Paşa a few years before 1786; it is also called Câmi\'u\'n-Nûr. The prayer hall is divided by a row of four square piers parallel to the mihrab; the area before the mihrab is domed and the sides cross-vaulted. The last-congregation porch has five domes, and the classic Ottoman minaret two balconies. The mihrab is of yellow, black and burgundy marble with zigzag patterns, and the wooden royal gallery over the entrance is decorated with painted geometric and floral designs. It was damaged in the Defence of Antep and later used as a military depot. The first finds of the Archaeology Museum, founded in 1944, were gathered here; after 1958 it became a museum, and after restoration in 1968 it reopened for worship. The Cultural Inventory records it as under restoration again today.',
    not: 'It may be under restoration; whether it is open is unverified.',
  ),
  'ali-nacar-camii': MekanCevirisi(
    ozet: 'A 14th-century mosque north of the castle, linked to the Mamluk period.',
    hikaye: 'The mosque takes its name from its founder, Ali Neccar, and is also known as the Aliyüneccar or Annacar Mosque. Near the Alleben stream, it is dated to the 14th century and associated with the Ayyubid and Mamluk periods. Its courtyard has an ablution fountain and a sundial. Inside, a 2.27-metre carved wall clock of the kind local craftsmen made for Antep\'s mosques still keeps time.',
  ),
  'selimpasa-eski-camii': MekanCevirisi(
    ozet: 'Once the Greek church of Saint George; a mosque today.',
    hikaye: 'The building has stood here since at least 1796. After a great fire in August 1817 it was repaired in 1818 with the support of the Prince of Moldavia. In 1820 it was rebuilt on the same site with donations from the Greek communities of Istanbul and Epivates. It was later converted into a mosque.',
  ),
  'kamiloba-havuzlu-cesme': MekanCevirisi(
    ozet: 'An Ottoman village fountain with a basin, from 1895.',
    hikaye: 'An Ottoman fountain with a basin, built in 1895. Fountains like this, where travellers and animals drank, were the centre of village life in Thrace. It is one of the small traces left along the old road between Silivri and Büyükçekmece.',
  ),
  'dunya-kostumleri-muzesi': MekanCevirisi(
    ozet: 'A costume museum in a mansion in Büyükçekmece.',
    hikaye: 'The Cultural Inventory lists it as an exhibition space in a mansion-type building. It is in Mimarsinan, within walking distance of the Büyükçekmece Bridge.',
    kapaliNedeni: 'Shown as temporarily closed on Google Maps; no reason is given (23 December 2026).',
  ),
  'buyukcekmece-kervansarayi': MekanCevirisi(
    ozet:
        'A staging inn on the Rumelia road, most likely built by Mimar Sinan.',
    hikaye: 'It was built in the 16th century, most likely under Süleyman the Magnificent. It is counted as Mimar Sinan\'s work because it appears in the lists of his buildings. It was one of the stops on the caravan and army road from Istanbul to Rumelia: a timber-roofed staging inn of about 1,174 square metres. In the Second World War it became a military depot, and later it was used for a while as a hay barn.',
    not: 'Its current use and visiting conditions are unverified.',
  ),
  'beylikduzu-antik-liman': MekanCevirisi(
    ozet: 'Remains of a Roman and Byzantine harbour just off the shore.',
    hikaye: 'The Istanbul Prehistoric Research project dated these coastal remains to between the 4th century BC and the 9th century AD. About 80-100 metres offshore are the start of a breakwater, cut stone blocks in the sea and a mortared wall parallel to the shore.',
    not: 'The remains are in the sea and can be hard to make out from the shore.',
  ),
  'bathonea': MekanCevirisi(
    ozet: 'An ancient city of the Greek and Byzantine periods on the shore of Lake Küçükçekmece.',
    hikaye: 'An ancient city and archaeological site from the Ancient Greek and Byzantine periods on the shore of Lake Küçükçekmece. It is one of the lakeside settlements west of Istanbul.',
    not: 'An excavation site; visiting conditions are unverified.',
  ),
  'agios-stefanos-yesilkoy': MekanCevirisi(
    ozet: 'The 1845 church of the saint who gave Yeşilköy its old name.',
    hikaye: 'A three-aisled basilica-plan church built in 1845. It measures about 22.3 by 13.8 metres outside and stands 10.5 metres tall; the bell tower was added later. Yeşilköy\'s old name, Ayastefanos, comes from this saint.',
  ),
  'karaduvar-su-kemeri': MekanCevirisi(
    ozet: 'The only structure left standing from the ancient city of Anchiale.',
    hikaye: 'The aqueduct of ancient Anchiale in Cilicia. It is the only structure of the city still standing today. It is in Karaduvar, east of Mersin.',
  ),
  'ingiliz-yag-fabrikasi': MekanCevirisi(
    ozet: 'A factory founded in 1853, from Mersin\'s age of cotton and oil.',
    hikaye: 'Mr Gold, a Levantine of British origin, founded it in 1853; it began production during the American Civil War. In 1910 a British company led by the Whittal firm renovated it. On 28 July 1916 it was bombarded by a warship. After the Republic it was run by Turyağ and then by Ziraat Bankası; in the Second World War the Naval Petty Officer School moved here.',
    not:
        'Its current use and whether the inside can be visited are unverified.',
  ),
  'hz-hidir-turbesi-mersin': MekanCevirisi(
    ozet: 'A tomb shrine dedicated to Hızır, in Toroslar.',
    hikaye: 'The Cultural Inventory records it as a tomb shrine in the Turunçlu area of Toroslar. Places dedicated to Hızır are where people in Anatolia come to wish for plenty and help.',
  ),
  'mugdat-dede-turbesi': MekanCevirisi(
    ozet: 'A tomb shrine in Yenişehir, also known as Mikdad el-Esved.',
    hikaye: 'It is also recorded as the Tomb of Mikdad el-Esved. An Ottoman-period tomb with a graveyard, gravestones and inscriptions beside it, in the Gazi neighbourhood of Yenişehir.',
  ),
  'ciftlikkoy-eski-camii': MekanCevirisi(
    ozet: 'An Ottoman-period mosque in Çiftlikköy, with its graveyard and inscriptions.',
    hikaye: 'The Cultural Inventory records it as an Ottoman-period mosque with a graveyard, gravestones and inscriptions. It is one of the traces of Çiftlikköy from before the city grew around it.',
  ),
  'emirler-oren-yeri': MekanCevirisi(
    ozet: 'Ruins of a settlement from the Hellenistic, Roman and Byzantine periods.',
    hikaye: 'It lies 13 kilometres north of Mersin on the southern slope of the Taurus Mountains near the village of Emirler, and works as a viewpoint over the city. When the regional forestry office was building a picnic area here, the ancient remains it found revealed a settlement no one had known about. Rescue excavations uncovered foundations, workshops, an ancient road with channels on both sides, a mass grave area, sarcophagi and a cistern; the settlement dates from the Hellenistic, Roman and early Byzantine periods. A small forestry museum in a wooden building shows insect, butterfly and bird species, and there is a 5-kilometre walking trail.',
    not: 'The state of the site and visiting conditions are unverified.',
  ),
  'doliche-mithras-tapinagi': MekanCevirisi(
    ozet: 'A Roman temple uncovered in Doliche in excavations that began in 2015.',
    hikaye: 'The underground Mithras temple in ancient Doliche was in use in the Roman period, in the 1st century, and was documented by excavations that began in 2015. Mithras was the god of a mystery cult that spread among Roman soldiers; its rites were usually held in cave-like underground rooms. Doliche, at Dülük north of Gaziantep, is an ancient city bearing traces of many cultures from the Hittites to Byzantium. It passed through many hands from the Hittites to Alexander the Great and minted its own coins from Marcus Aurelius to Caracalla; as nearby Antiochia ad Taurum, today\'s Gaziantep, grew, Doliche faded. Around it are rock tombs and quarries that produced giant stone blocks, and most of the city is still underground.',
    not: 'An excavation site; visiting conditions are unverified.',
  ),
  'duluk-baba-tepesi': MekanCevirisi(
    ozet: 'The hill that was the sacred site of Doliche and Jupiter.',
    hikaye: 'The hill is the sanctuary of the ancient city of Doliche, recorded in the Cultural Inventory as the sacred precinct of Doliche and Jupiter. In the Hittite period the temple of the storm god Teshub stood just north of the village. The Seleucids adopted this local god as Zeus Dolichenus, and under Rome he became Jupiter Dolichenus. From the mid-2nd to the mid-3rd century his cult spread across the empire, above all in the Roman army, and monuments call him "the god of the Commagenians". A University of Münster team led by Engelbert Winter and Michael Blömer has excavated the main sanctuary since 2001. In 2010 it uncovered the medieval monastery of Mar Solomon, previously known only from texts, and in 2014 a stele from there showing a previously unknown Iron Age deity. Today it is a picnic hill covered in pine forest.',
  ),
  'sam-koyu-kasteli': MekanCevirisi(
    ozet: 'A kastel in Sam village, one of Antep\'s own underground water structures.',
    hikaye: 'Kastels are water structures particular to Gaziantep: stepped chambers where underground water was gathered for ablutions and washing. This one is in Sam village, north-west of the city.',
  ),
  'karahuyuk-hoyugu': MekanCevirisi(
    ozet:
        'A mound north of the city, built up from layers of an old settlement.',
    hikaye: 'Mounds are artificial hills that rise layer by layer as people live on the same spot for thousands of years. The Cultural Inventory records this one as a settlement; it also has an Ottoman-period graveyard and gravestones on it.',
  ),
  'gaziantep-zooloji-muzesi': MekanCevirisi(
    ozet: 'A natural history museum inside the zoo, with some 700 exhibits from 550 species.',
    hikaye: 'A museum of about 750 square metres inside the zoo in Burç Forest. It holds some 700 exhibits representing about 550 species of mammals, reptiles, birds and sea creatures. Skeletons of Dimetrodon, Tyrannosaurus rex, a sabre-toothed tiger and a mammoth are also on show.',
    not: 'Opening hours and fee are unverified; entry is through the zoo.',
  ),
  'gaziantep-gari': MekanCevirisi(
    ozet: 'The city\'s historic railway station, from the architecture of the early Republic.',
    hikaye: 'Until the 1950s the nearest railway station to Gaziantep was at Narlı, 55 km away; travellers covered the rest by bus or car in about five hours. The 1938 national railway plan included Adana and Urfa but bypassed Gaziantep. Work on the station began in 1951, and the line opened on 27 October 1953 at a ceremony attended by Prime Minister Adnan Menderes. At first only one train arrived, and its arrival was an event for the city. The architect is not known; the contractor Muammer Bozok began the work, civil engineer Şahap Sicimoğlu finished it, and the building was completed in 1959. It has the monumental colonnaded façade of the Second National Architecture Movement, keymıh stone outside and Gaziantep\'s white havara stone inside. The main hall rises 8 metres through both floors under a glass ceiling, a new technique in the 1950s. The line was later extended to Karkamış to join the old Baghdad Railway, and trains once left here for Aleppo and Baghdad. The tram reached the station in 2012. The Cultural Inventory lists it among the Republic\'s 100 Buildings.',
  ),
  'gulhane-parki': MekanCevirisi(
    ozet: 'Istanbul\'s oldest public park, opened from Topkapı Palace\'s outer garden.',
    hikaye: 'Part of the palace\'s outer garden was opened to the public in 1912. It is named after the Gülhane, where the Tanzimat edict was read in 1839. It covers about 9.7 hectares. The old palace stables on its western edge house the Museum of the History of Science and Technology in Islam, and the Procession Kiosk overlooking the tram holds the Ahmet Hamdi Tanpınar Museum Library.',
  ),
  'pierre-loti-tepesi': MekanCevirisi(
    ozet: 'The hill above the Golden Horn, home to Pierre Loti\'s favourite café.',
    hikaye: 'It was a popular picnic spot in Ottoman times; Evliya Çelebi calls it the İdris Köşkü promenade. In the 19th century the French writer Pierre Loti often came to the Rabia Kadın coffeehouse here, and he is said to have written his novel Aziyadé looking out over the Golden Horn. The hill is about 70 metres high and gives one of the finest views of the Golden Horn.',
  ),
  'fenerbahce-feneri': MekanCevirisi(
    ozet: 'The cape with the lighthouse that has shone every night since 1837, facing the Sea of Marmara.',
    hikaye: 'The lighthouse has given light every night since 1837-1838; it carries no dated inscription. It stands at the tip of the Kadıköy shore reaching into the sea, open to the Princes\' Islands and the Marmara. You can reach it on foot along the shore from Moda.',
  ),
  'sahaflar-carsisi': MekanCevirisi(
    ozet: 'The booksellers\' arcade between the Grand Bazaar and the Beyazıt Mosque.',
    hikaye: 'A small arcade lined with the shops of booksellers and second-hand book dealers, between the Beyazıt Mosque and the Grand Bazaar. The Sahaflar fountain stands in its courtyard, and the Veliyüddin Efendi Library is right next to it.',
  ),
  'ataturk-kultur-merkezi': MekanCevirisi(
    ozet: 'The opera, theatre and concert venue on Taksim, reopened in 2021.',
    hikaye: 'Hayati Tabanlıoğlu designed the first building; the State Theatres and the State Opera and Ballet performed here for years. The building burned in 1970 during a performance of The Crucible. The old structure was pulled down, and the new complex designed by his son Murat Tabanlıoğlu opened on 29 October 2021. It has a theatre, cinema, concert halls, an exhibition area, a library and an art gallery.',
    not: 'Programme and ticket details are unverified.',
  ),
  'istanbul-modern': MekanCevirisi(
    ozet: 'Turkey\'s first museum of modern and contemporary art, in a building by Renzo Piano.',
    hikaye: 'It opened on 11 December 2004 as Turkey\'s first museum of modern and contemporary art. On 4 May 2023 it moved into a new building by Renzo Piano inside Galataport, near its old site in Karaköy.',
    not: 'Opening hours and fee are unverified.',
  ),
  'haldun-taner-sahnesi': MekanCevirisi(
    ozet: 'Designed in 1927 as a produce market, today a stage of the City Theatres.',
    hikaye: 'Architect Umberto Ferrari designed it in 1927 as Kadıköy\'s fruit and vegetable market. Today it is the Istanbul City Theatres stage named after the playwright Haldun Taner. The 2021 restoration uncovered an inscription in both Ottoman and Latin script.',
    not: 'Restoration is ongoing; the programme is unverified.',
  ),
  'mersin-ataturk-parki': MekanCevirisi(
    ozet:
        'A seaside park running 1.2 km between the harbour and the old marina.',
    hikaye: 'It stands on land filled in during the 1950s dredging for the harbour. It covers about 16 hectares and runs over 1,200 metres along the sea. At the entrance is the Refah Martyrs Monument, for the ship Refah sunk in the Second World War and the frigate Ertuğrul. The coastal park continues about 7 km further southwest.',
  ),
  'mersin-balik-pazari': MekanCevirisi(
    ozet: 'An Ottoman-era market place in Mersin\'s historic bazaar quarter.',
    hikaye: 'The Cultural Inventory lists it as an Ottoman-era market place. It is in Mersin\'s old bazaar area, within walking distance of Atatürk Park.',
    not: 'Market days and hours are unverified.',
  ),
  'yenisehir-akm-mersin': MekanCevirisi(
    ozet:
        'Mersin\'s stage centre with a 1,500-seat main hall and a ballet hall.',
    hikaye: 'It opened in October 2014. It has a 1,500-seat main hall with an orchestra pit and a 29-metre stage tower, a 500-seat ballet hall and a 500-seat conference hall. Together with Mersin Halkevi and the Congress and Exhibition Centre, it is one of the city\'s main venues for cultural events.',
    not: 'The programme is unverified.',
  ),
  'osm-n1654249476': MekanCevirisi(
    ozet: 'A city theatre stage.',
    hikaye: 'A city theatre stage in Gaziantep. It bears the name of Onat Kutlar, the writer, poet and film man who grew up in Gaziantep. His first book, Ishak, stories told through a child\'s eyes, won the Turkish Language Association Short Story Award in 1960; he founded the Turkish Sinematek, was among the founders of the Istanbul Film Festival and wrote the screenplay of A Season in Hakkâri. He was injured in a bomb attack on a cafeteria in Taksim on 30 December 1994 and died on 11 January 1995. See the municipality\'s announcements for the programme.',
  ),
  'osm-r15579379': MekanCevirisi(
    ozet: 'Arts centre.',
    hikaye: 'An arts centre in Şehitkamil. See the municipality\'s announcements for events; its story has not been written yet.',
  ),
  'osm-n13361203601': MekanCevirisi(
    ozet: 'Congress and arts centre.',
    hikaye: 'A congress and arts centre in Şahinbey. See sahinbeyksm.com for events; its story has not been written yet.',
  ),
  'amerikan-kiz-koleji': MekanCevirisi(
    ozet: 'A school building completed in 1886 that gave college education to girls from Antep and the region.',
    hikaye: 'Girls\' schooling in Antep began with two Armenian women, before the American missionaries. Vartani Hanım, born in 1800, was the first girl in the city who could read and write; she turned her home into a school, cared for orphan girls for almost 60 years and was remembered as "Sister Vartani". A second Vartani slipped into the nearby Nersesyan School to listen to lessons; when a teacher heard, he taught her to read, and she later led the founding of the Hayganushyan Girls\' School. The Aintab Girls\' Seminary, founded in 1860 by Miss Myra Allen Proctor, started in houses near the Kayacık Church. This building was completed in 1886 and gave college-level education to girls from Antep as well as Adana, Urfa, Diyarbakır and Aleppo. It had 240 students in 1914; when it closed because of the war it had graduated 527 girls in 57 years. The building is now part of a hospital.',
    not: 'Now used as a hospital; it can only be seen from outside.',
  ),
  'fevkani-kilisesi': MekanCevirisi(
    ozet: 'A domed church in Nizip with a Greek-cross plan, dated to the 6th or 7th century.',
    hikaye: 'No one knows who built this church in the centre of Nizip. Archaeological reports and the frescoes whose traces remain inside date it to the 6th century; the foundation records say the 7th. It was turned into a mosque in the 1800s and fell out of use for worship after the Şıhlar Mosque was built in 1888 and the Molla Ahmet Mosque in 1904. In the 1970s it served as a municipal store and then a state monopoly depot. It passed to the Directorate of Foundations in 1985 and was restored in 2010. In the middle of the plain 19 by 14 metre building a dome rises on a drum with four windows; the plan is a Greek cross with equal arms. It is not in use today.',
    not: 'Not in use; whether it is open to visitors is unverified.',
  ),
  'sayinlar-sabunhanesi': MekanCevirisi(
    ozet: 'A soap works in the market of Nizip, a town known for its soap houses, now derelict.',
    hikaye: 'Nizip is a town rich in soap houses, and this one stands in the middle of the market on Pazar Street. Registered as a "masonry soap house", it covers 800 square metres and is built of the local limestone called keymıh. Its facades were opened with many arches to air the rooms where hot-poured soap dried. Inside you can still trace the soap-boiling cauldrons and the wooden rails used for drying and combing. The southern part has almost entirely collapsed; the northern part still stands, with a later floor added on top.',
    not: 'Derelict; it can only be seen from outside.',
  ),
  'karasu-koprusu': MekanCevirisi(
    ozet: 'A Roman bridge over the Karasu stream in Araban, dated to the 2nd century.',
    hikaye: 'About 18 km west of Araban, this bridge crosses the Karasu (Süpürgüç) stream, a small tributary of the Euphrates, and has many names: Süpürgüç, Akbudak, the Broken Bridge and the Septimius Severus Bridge. Terracotta fragments found nearby suggest it was built by Rome\'s Fourth Scythian Legion. It may have been built or rebuilt under Emperor Septimius Severus (193-211), when Rome renewed roads and bridges in stone in its frontier zones during stable times. Built of large cut-stone blocks, it is ruined today, one of the traces of Rome\'s road network and trade routes in this region.',
    not: 'Ruined; it lies among fields, and the way there is unverified.',
  ),
  'elif-anit-mezari': MekanCevirisi(
    ozet: 'A 2nd to 3rd century monumental tomb at ancient Sugga, where Roman roads crossed.',
    hikaye: 'In antiquity Elif village was called Sugga. According to the Tabula Peutingeriana, the ancient map of Roman roads, it lay where the roads from Doliche to Samosata and from Zeugma to Samosata crossed. The monumental tomb dates from the late 2nd to the early 3rd century: a burial chamber in a base on a two-step podium, above it a storey whose arched openings are framed with Corinthian capitals, and a low pyramidal roof. Its cornice is wrapped in egg-and-dart and lotus-palmette ornament. It was not damaged in the 2023 earthquakes.',
    not: 'Inside the village, in the open.',
  ),
  'hisar-anit-mezari': MekanCevirisi(
    ozet: 'A Roman-period monumental tomb in Araban, rising on corner piers with Corinthian capitals.',
    hikaye: 'Rising on a cut-stone platform, this is one of the Roman-period tomb monuments found around Araban. In the low base is a burial chamber entered by a door on the south side. Above it are heavy corner piers with paired pilasters, Corinthian capitals, a plain architrave and a projecting cornice, topped by a pyramidal roof with concave faces. It dates from the late 2nd to early 3rd century; a close parallel is the tomb of Publius Varius Aquila at Assos. It was not damaged in the 2023 earthquakes.',
    not: 'Inside the village, in the open.',
  ),
  'hasanoglu-anit-mezari': MekanCevirisi(
    ozet: 'One of the canopy-shaped Roman-period monumental tombs typical of Araban.',
    hikaye: 'Several similar Roman-period monumental tombs stand around Araban, all in the same "baldachin" form: a base holding the burial chamber, an arched or columned section above it and a pyramidal roof on top. The one at Hasanoğlu dates from the late 2nd to early 3rd century. Its north and east walls and roof have not survived; the corner piers of the remaining arches have Corinthian capitals, and the cornice is decorated with egg rows, dentils and acanthus-leaf consoles. It was not damaged in the 2023 earthquakes.',
    not: 'Partly ruined; inside the village, in the open.',
  ),
  'akdegirmen-koprusu': MekanCevirisi(
    ozet: 'A six-arched stone bridge over the Merzimen stream near Yavuzeli, still in use.',
    hikaye: 'About 3 km south-west of Yavuzeli, this bridge crosses the Merzimen stream; it is about 50 metres long and 4 metres wide. Of its six arches two are semicircular and four pointed, and no two match in height or span, a sign of many repairs over the centuries. It was damaged in 2020 when a gas pipeline was laid and reopened in 2022 after restoration by the Highways Directorate. Its date of construction is unknown. Pedestrians and vehicles still cross it today.',
  ),
  'saraymagara-gozetleme-kulesi': MekanCevirisi(
    ozet: 'A surviving watchtower of those that guarded the Roman road from Doliche to Samosata.',
    hikaye: 'Along Rome\'s road from Doliche (Dülük) to Samosata (Samsat) a watchtower stood every 1.5 to 2 kilometres. This square tower beside today\'s main road north-west of Saraymağara is one of the survivors; six or seven courses of cut stone still stand. The road network was probably built in the early period of Roman rule in the region, between 70 and 170. Across the road, 60 metres west of the tower, is a long cistern cut into the bedrock and reached by steps; the rock around it was carved to channel rainwater into it.',
    not: 'Derelict; beside the main road.',
  ),
  'kesik-kopru': MekanCevirisi(
    ozet: 'A single-arched bridge on the Doliche to Samosata Roman road in Yavuzeli, with cart-wheel ruts in its stone.',
    hikaye: 'About 1.7 km south-east of Yarımca, in the middle of fields, a single-arched Roman bridge crosses the Merzimen stream, the ancient Marsyas. Heritage board records also call it the Sultan Murat Bridge; it has no inscription. It stands on the Doliche to Samosata Roman road, dated to the 1st and 2nd centuries, and Yarımca may be the place marked "Aquae" on the Tabula Peutingeriana map of Roman roads. Its side walls have largely gone, but the main arch of about 6 metres still stands, and the stones on its back still show ruts worn by cart wheels.',
    not: 'Among fields, far from the village; the way there is unverified.',
  ),
  'rumkale': MekanCevirisi(
    ozet: 'A castle on the Euphrates that served for a century as the seat of the Armenian Catholicos.',
    hikaye: 'Rumkale stands on a rocky height above the Euphrates, turned into a peninsula by the Birecik Dam reservoir. Its foundations go back to Byzantine times; it probably guarded the Byzantine frontier and a Roman road, and in the 5th and 6th centuries it housed a Syriac Orthodox bishopric. Between 1148 and 1150 the Armenian Catholicos Grigor III Pahlavuni bought the castle; his brother Nerses IV was elected Catholicos here in 1166. From 1203 to 1293 it was the seat of the Catholicos of the Armenian Church. A siege in 1280 failed; in 1292 the Mamluks took the castle after a long siege and renamed it Qal\'at al-Muslimin. It is reached by boat from Halfeti or from near Zeugma.',
    not:
        'Reached by boat. The Ministry\'s museum site says the site has been '
        'closed to visitors since 18 April 2018; check before going whether '
        'landing is possible.',
  ),
  'zeugma-antik-kenti': MekanCevirisi(
    ozet: 'A Seleucid and Roman city named after its bridge of boats on the Euphrates, famous for its mosaics.',
    hikaye: 'Seleucus I, one of Alexander the Great\'s generals, founded the city as Seleucia soon after 300 BC, beside the first bridge he had built over the Euphrates. The name Zeugma comes from the Greek word for a bridge of boats; one crossed the Euphrates here. After Rome took it in 64 BC it grew into a military and trade centre with up to 70,000 people. The Sasanians destroyed it in AD 253, and it was later rebuilt. In 2000 the waters of the Birecik Dam flooded part of the city; the mosaics saved in rescue excavations are now in the Zeugma Mosaic Museum in the city. Part of the city is still under water.',
    not: 'Archaeological site; some of the excavated houses can be visited under a protective roof.',
  ),
  'zeugma-kaya-mezarlari': MekanCevirisi(
    ozet: 'The necropolis of Zeugma: thousands of tombs cut into the limestone around the city.',
    hikaye: 'Zeugma buried its dead outside the city in tombs cut into the soft limestone; thousands of them are scattered around its outskirts. Some are small rooms for one person or a family, others huge chambers with altars and up to 64 graves. Inscriptions give the names, ages and professions of the dead in Latin, Greek and Semitic languages, a sign of the city\'s mixed population. Human figures are rare; usually a basket marks a woman\'s tomb and an eagle a man\'s, and their meaning is still unknown. The tombs, studied by Hüseyin Yaman of Ankara University, have seen little excavation so far.',
    not: 'In open country; the pin marks one of the tombs, and visiting conditions are unverified.',
  ),
  'surp-nigogayos-beykoz': MekanCevirisi(
    ozet: 'An Armenian church standing in Beykoz since 1776 and still open for worship.',
    hikaye: 'Surp Nigoğayos (Saint Nicholas) in Beykoz was built in 1776. It was repaired under Patriarch Isdepanos Ağavni and reopened for worship on 16 September 1834, with another repair in 1946. Registered as a cultural asset in 1974, it is still the church of the Armenian community of Beykoz.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'etz-ahayim-sinagogu': MekanCevirisi(
    ozet: 'An Ortaköy synagogue thought to date back to Byzantine times, where only the Torah ark survived the 1941 fire.',
    hikaye: 'Etz Ahayim means "Tree of Life". Its name suggests it was founded by Romaniote Jews in the Byzantine period. Repaired by imperial decree after the fires of 1703 and 1813, it had a major restoration in 1903. A fire on the night of Yom Kippur in 1941 destroyed the building, leaving only the Ehal, the Torah ark made in 1825. Today\'s synagogue was formed by joining two study houses in the garden and opened on 20 March 1994. The space around the surviving Ehal was rebuilt in 1996 as a study house and reception hall.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'surp-santukht-rumelihisari': MekanCevirisi(
    ozet: 'An 18th-century Armenian church in Rumelihisarı, burned and rebuilt several times.',
    hikaye: 'Surp Santukht was founded in Rumelihisarı in the 18th century. It was repaired in 1816, but torn down the same year because the work had no permit. The rebuilt church opened on 29 July 1856 and later burned several times. Permission for a bell tower came in 1939. A fire in July 1972 left it in ruins, and after a temporary repair it reopened for worship in 1973.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'aya-yorgi-bakirkoy': MekanCevirisi(
    ozet: 'Bakırköy\'s Greek Orthodox church, opened in 1832 and repaired after the 1955 riots.',
    hikaye: 'Ayios Yeoryios (Saint George) was built in Bakırköy, then called Makriköy, in 1812 and opened for worship in 1832. It was attacked and badly damaged in the riots of 6-7 September 1955, then repaired. After its last restoration it reopened in 1998. The Armenian church of Surp Asdvadzadzin stands right next to it.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'genethlia-theotoku-besiktas': MekanCevirisi(
    ozet: 'A Greek church in Cihannüma, Beşiktaş, built in 1830 and dedicated to the Nativity of the Virgin.',
    hikaye: 'Genethlia Theotoku means "the Nativity of the Mother of God". The church was built in 1830 in the Cihannüma quarter of Beşiktaş and restored in 1864. It is one of the places of worship that remain from the Greek community of Beşiktaş.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'aya-nikola-buyukada': MekanCevirisi(
    ozet: 'A monastery of Saint Nicholas on Büyükada, rebuilt after a fire in 1852.',
    hikaye: 'The church of the Monastery of Ayios Nikolaos, which gave its name to the Aya Nikola shore of Büyükada, burned in a fire in 1852. It was restored again in 1860. The island\'s Greek Orthodox cemetery lies nearby.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'aya-paraskevi-buyukdere': MekanCevirisi(
    ozet: 'A Greek church in Büyükdere, built in 1831, with a holy spring and a school building.',
    hikaye: 'The church of Ayia Paraskevi in Büyükdere was built in 1831. Its garden has an ayazma, a spring considered holy, and a school building stands next to it. It was badly damaged in the riots of 6-7 September 1955 and repaired soon after.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'balino-panayia-balat': MekanCevirisi(
    ozet: 'A church of the Dormition of the Virgin in Balat, with a history reaching back to the 16th century.',
    hikaye: 'Known locally as Valinos or Balino Panayia, the church of Kimisis Theotoku (the Dormition of the Virgin) has a known history going back to the 16th century. The building of 1730 was rebuilt in 1833 and restored in 1992. It is one of the churches that remain from Balat\'s Greek quarters. It contains the ayazma of Saint Menas, a spring held to be holy.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'hrisostomos-kalamis': MekanCevirisi(
    ozet: 'A 19th-century Greek church in Kalamış, on the site of a Byzantine church.',
    hikaye: 'Opposite the old Kalamış ferry landing, the church is dedicated to the Church Father John Chrysostom, "the Golden-Mouthed", archbishop of Constantinople in the 4th-5th centuries. Its first date is unknown; tradition says the site was a cemetery in Byzantine times and an older church stood here. Foundations and graves found when Kalamış Avenue was opened suggest two churches stood side by side. The present building is 19th-century; its bell tower was added in 1947. The plain, tile-roofed church has six wooden columns and a simple wooden iconostasis inside. The marble basin of the well beside it is carved with the severed head of John the Baptist, so the well is also called the holy spring of St John the Forerunner. Its restoration began in the 2020s.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'hristos-manastiri-kinaliada': MekanCevirisi(
    ozet: 'A hilltop monastery on Kınalıada with Byzantine roots, damaged by British naval fire in 1807.',
    hikaye: 'The Monastery of Christ on Kınalıada traces its history back to Byzantine times. Damaged during the Latin occupation, it was rebuilt from its foundations in 1720, 1722 and 1785. It is said to have been hit in 1807 by fire from a British fleet anchored off the island. In 1844 Patriarch Germanos IV gave it to the theological school on Heybeliada. Its last major repair came in 1906.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'aya-dimitrios-kurucesme': MekanCevirisi(
    ozet: 'A Greek church in Kuruçeşme with an inscription dated 1718, rebuilt in 1798.',
    hikaye: 'Dedicated to St Demetrius of Thessaloniki, the church is known for the holy spring beside it. Its oldest inscription dates from 1718; the present building was rebuilt in 1798. Tradition says its dome collapsed during building, killing many people, and on the orders of Grand Vizier Mehmet Pasha it was rebuilt with a wooden ceiling modelled on that of the Armenian Surp Haç church opposite. It was repaired in 1820 and 1832, burned in 1919, was renewed by the architect Yeoryios Saniotis in 1940-1943 and reopened for worship in 1998. The spring\'s water is believed to help children who cannot speak or who stammer, and mothers who have no milk. You reach its source through a cave about 40 metres long.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'ayios-yani-kurucesme': MekanCevirisi(
    ozet: 'A church of Saint John the Baptist mentioned by Evliya Çelebi, which once served the Patriarchate.',
    hikaye: 'Evliya Çelebi mentions this church of Saint John the Baptist in the 17th century without naming it. It has no inscription. Because it stood near the patriarch\'s summer residence, it is said to have served the Patriarchate for a time, losing that role in the first half of the 19th century. Restored under Patriarch Bartholomew, it reopened for worship in 2004.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'aya-yorgi-yenikoy': MekanCevirisi(
    ozet: 'A Yeniköy church named in a list of 1604, rebuilt from its foundations in 1851.',
    hikaye: 'The church of Ayios Yeoryios (Saint George) in Yeniköy appears in the Paterakis list of 1604, so a church has stood here for at least four hundred years. The present building was rebuilt from its foundations in 1851. The church belongs to a foundation tied to the Greek Patriarchate of Jerusalem.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'gedikpasa-ermeni-protestan': MekanCevirisi(
    ozet: 'An Armenian Protestant church that waited years for a permit and opened in 1921.',
    hikaye: 'The congregation\'s first wooden chapel opened in 1846. The present plot was bought in 1880, but no permit for a church came for 15 years. The congregation built an unlicensed wooden chapel; when the permit was delayed even longer, they left it and met in a chapel opened in 1908 in the Bible House in Eminönü. The permit finally came on 6 May 1911. Because of the First World War, the church could only open in 1921. It is still in use and was registered as a cultural asset in 2005.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'panayia-uranon-edirnekapi': MekanCevirisi(
    ozet: 'A church of the Virgin near Edirnekapı, on the site of a Byzantine church and named in a list of 1583.',
    hikaye: 'The Panayia (Virgin Mary) church in Salmatomruk stands on the site of a Byzantine church. It appears in the Tryphon list of 1583. The present building was rebuilt in 1834 and restored under Patriarch Bartholomew. It is a few minutes\' walk from Kariye.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'alemdag-vakif-camii': MekanCevirisi(
    ozet: 'A building in Alemdağ that opened as an Armenian church in 1835 and was later turned into a mosque.',
    hikaye: 'The building in Alemdağ opened on 15 June 1835 as the Armenian church of Surp Nişan and was repaired in 1838. Most of the villagers were Armenian; in 1915 the village was emptied and migrants from the Balkans were settled here. The church was later converted into a mosque. Neglected, it was called the "Unlucky Mosque" locally and left unused. Repaired in the 2000s, it reopened for worship as the Vakıf Mosque.',
    not: 'An active place of worship; visiting hours are unverified.',
  ),
  'inonu-evi-heybeliada': MekanCevirisi(
    ozet: 'İsmet İnönü\'s summer house on Heybeliada, turned into a museum with its furniture intact.',
    hikaye: 'This 19th-century mansion on Heybeliada was once known as the house of the Greek Mavromatis family. İsmet Pasha rented it in 1924, spent summers here with his family from 1925 and bought it in 1934. Its furniture was a gift from Atatürk. After leaving the premiership in 1937, İnönü lived on the island; the house went quiet during his presidency and came alive again after the 1950 elections. After his death in 1973 the family turned it into a house museum with its original furnishings.',
    not: 'Visiting hours are unverified.',
  ),
  'garipce-kalesi': MekanCevirisi(
    ozet: 'An Ottoman fortress on the rocks at the Black Sea mouth of the Bosphorus, built under Mustafa III.',
    hikaye: 'Garipçe Castle was built on the rocks of the European shore, where the Bosphorus opens to the Black Sea, under Sultan Mustafa III (1757-1774). In antiquity this cove was called the "Harbour of the Lycians". The watchtower beside it was built around 1778 by the French military adviser Baron de Tott, who is thought to have designed the castle as well. Its stone and brick walls, on a slightly skewed rectangular plan, have small lookout windows.',
    not: 'Visible from outside; visiting conditions are unverified.',
  ),
  'buyukada-saat-kulesi': MekanCevirisi(
    ozet: 'The clock tower on the pier square of Büyükada.',
    hikaye: 'The date of this landmark of Büyükada is disputed: Meltem Cansever writes that it went up in 1923, while Hakkı Acun estimates it was built in 1912 together with the Bostancı pier.',
    not: 'In an open public space.',
  ),
  'hafiza-15-temmuz': MekanCevirisi(
    ozet: 'A museum at the Asian end of the bridge about the coup attempt of 15 July 2016.',
    hikaye: 'It opened on 15 July 2019 at the Asian end of the 15 July Martyrs Bridge. It displays belongings of people who resisted the coup attempt, munitions used by the coup plotters, documentaries and photographs.',
  ),
  'kandilli-rasathanesi-muzesi': MekanCevirisi(
    ozet: 'A museum of scientific instruments and manuscripts in the 1934 seismograph building of Kandilli Observatory.',
    hikaye: 'The museum opened on 21 June 2006 in the oldest building of Kandilli Observatory, built in 1934 as a seismography laboratory. It displays instruments the observatory used in astronomy and earth sciences. Thirty-two items from the Kandilli manuscripts, thousands of books in Turkish, Arabic and Persian on astronomy, mathematics and geography, are also on show.',
    not: 'Visiting hours are unverified.',
  ),
  'karikatur-mizah-muzesi': MekanCevirisi(
    ozet: 'A humour museum founded by cartoonists in 1975, closed and later reopened.',
    hikaye: 'The museum opened in Tepebaşı in 1975 on the initiative of the Cartoonists\' Association, was closed on 12 September 1980 and its building demolished. It reopened in 1989 under the cartoonist Erdoğan Bozok in the Gazanferağa complex at Saraçhane, and after 2010 moved back to Tepebaşı.',
  ),
  'yildiz-porselen-fabrikasi': MekanCevirisi(
    ozet: 'Türkiye\'s oldest porcelain factory, founded for the palace in the 1890s and still producing.',
    hikaye: 'On the orders of Abdülhamid II, the factory was founded in 1892-1894 in the gardens of Yıldız Palace, to supply the palace with tiles and revive the declining art of tile-making. Its technology came from the French factories of Sèvres and Limoges, and craftsmen and moulds were brought from France. It was badly damaged in the 1894 earthquake and repaired by the Italian architect Raimondo D\'Aronco. It made everything from vases and tea sets to ashura trays and calling-card dishes. Production stopped when Abdülhamid was deposed and restarted in 1911; during the War of Independence it also made the kaolin insulator cups used to join telegraph wires. It is the oldest plant in Turkey still making porcelain; today it is a museum and factory run by the National Palaces and also makes copies of its early pieces.',
    not: 'Visiting hours are unverified.',
  ),
  'fenerbahce-muzesi': MekanCevirisi(
    ozet: 'A sports museum of Fenerbahçe Club\'s trophies and history.',
    hikaye: 'The club\'s 480 cups, medals and plaques are on show here. The collection began with the silver-worked cup Fenerbahçe won on 5 June 1910 by beating the Istanbul Greek team Stragglers 3-1. When the trophies reached ten in 1913, a small display case was bought for the clubhouse at Altıyol; in 1914 a room was set aside for them in the wooden clubhouse at Kuşdili. By summer 1932 there were more than 150, but a fire on the night of 5 to 6 June destroyed the clubhouse and most of the first 25 years\' trophies. Most of what you see today was won after 1932. The present museum opened on 19 October 2005, and stadium tours have run since 2018. The club also has Turkey\'s first basketball museum, at the Ülker Sports and Event Hall.',
    not: 'Visiting hours are unverified.',
  ),
  'florence-nightingale-muzesi': MekanCevirisi(
    ozet: 'A museum of Florence Nightingale, who nursed here in the Crimean War, in a tower of Selimiye Barracks.',
    hikaye: 'During the Crimean War, in 1854, Selimiye Barracks served as a military hospital, and Florence Nightingale, counted among the founders of modern nursing, worked here with her team. The museum in the barracks\' north-west tower displays her handwritten notes, letters and belongings.',
    not: 'Inside a military barracks; visiting conditions are unverified.',
  ),
  'adalar-muzesi': MekanCevirisi(
    ozet: 'A city museum on Büyükada, in a former helicopter hangar, telling the islands\' story.',
    hikaye: 'Regarded as Istanbul\'s first contemporary city museum, the Islands Museum opened on 10 September 2010. It is in a renovated helicopter hangar at Aya Nikola, the oldest settled part of Büyükada. The islands\' story from their geological formation to today is told through Ottoman documents, photographs, documentaries, oral history and objects donated by islanders.',
    not: 'Visiting hours are unverified.',
  ),
  'nakipoglu-kamera-muzesi': MekanCevirisi(
    ozet: 'A private museum showing about 900 cameras from 1896 to today.',
    hikaye: 'Founded by Hilmi Nakipoğlu in 1997, the museum holds about 900 cameras, accessories and old photographs from 1896 to the present, from studio cameras to twin-lens models, Leicas and Polaroids.',
    not: 'Visiting hours are unverified.',
  ),
  'catalca-mubadele-muzesi': MekanCevirisi(
    ozet:
        'Türkiye\'s first museum on migration, about the population exchange.',
    hikaye: 'Founded in 2010 on the initiative of the Lausanne Exchangees Foundation, it is Türkiye\'s first museum devoted to migration. It displays belongings of people uprooted by the 1923 Turkish-Greek population exchange and documents about the exchange.',
    not: 'According to Wikipedia open 10:00-17:00 except Mondays; unverified.',
  ),
  'istanbul-su-muzesi': MekanCevirisi(
    ozet: 'About 1,500 objects on Istanbul\'s water and bath culture from Roman, Byzantine and Ottoman times.',
    hikaye: 'The Âb-ı Hayat Collection of the Adell factory received a museum licence in 2021 and became the Istanbul Water Museum. In about a thousand square metres it shows nearly 1,500 objects on Istanbul\'s water and bath culture from the Roman, Byzantine and Ottoman periods.',
    not: 'Visiting hours are unverified.',
  ),
  'cendere-sanat-muzesi': MekanCevirisi(
    ozet: 'A pumping station built in 1902 to send the Hamidiye spring waters to the city, now a museum.',
    hikaye: 'It was built as the Hamidiye Pumping Station: craftsmen and engineers brought from France set it up to pump spring water collected in tanks in the Cendere valley to the city, and it started work on 31 August 1902. Its boilers were made by the Swiss firm Escher-Wyss. When it opened it sent 1,200 cubic metres of water a day to 126 fountains in the city; by the 1990s it supplied only 4. In the 1960s the steam engines were moved to Terkos and replaced with electric pumps. As the water became more polluted, the city water authority decided to turn the building into a cultural centre; after restoration in 2006-2009 it stayed closed for years. Restored again by İBB Miras, it opened in 2022 as the Cendere Art Museum. The plane tree in its garden is registered as a monumental tree.',
    kapaliNedeni: 'Temporarily closed while a new exhibition is prepared, according to the Istanbul municipality libraries and museums page (24 December 2026).',
  ),
  'beykoz-cam-billur-muzesi': MekanCevirisi(
    ozet: 'A glass and crystal museum opened in 2021, named after a glassworks of Abdülmecid\'s reign.',
    hikaye: 'The museum takes its name from the imperial Beykoz glass and crystal factory founded under Sultan Abdülmecid, a milestone of the Turkish glass industry. The building was a stable built in the 19th century on Abraham Pasha\'s estate. Restored by the National Palaces, it opened on 9 April 2021. Its garden has 117 kinds of trees.',
    not: 'Visiting hours are unverified.',
  ),
  'elgiz-muzesi': MekanCevirisi(
    ozet: 'A private contemporary art museum in Maslak founded by Can Elgiz.',
    hikaye: 'Founded by Can Elgiz in 2001, the museum covers 2,000 square metres. Besides selections from the Elgiz Collection, it has project rooms for young artists and an open archive room of artists\' portfolios.',
  ),
  'zofia-rizi-ani-evi': MekanCevirisi(
    ozet: 'One of the oldest houses of Polonezköy, preserving Polish village architecture.',
    hikaye: 'The house was built in 1881-1883 by Wincenty Ryży, Zofia Rizi\'s father, and was one of the finest in the village. It keeps the Polish village architecture of the time in its original form. Inside are photographs and documents of Polonezköy and the Rizi family; Turkish and Polish officials visiting the village also stop here.',
    not: 'Visiting hours are unverified.',
  ),
  'fildami-sarnici': MekanCevirisi(
    ozet: 'One of the four great open-air Byzantine cisterns, in Bakırköy.',
    hikaye: 'This open-air cistern in Osmaniye, Bakırköy, is thought to date from the 5th-6th centuries; it is one of the four great open cisterns of Byzantine Istanbul. In Byzantine times it supplied the palace at Hebdomon, and in Ottoman times it watered army camps. Its name, "elephant stable", is said to come from the elephants of the Byzantine and Ottoman armies kept here; some of Timur\'s elephants are also thought to have been kept here after the Battle of Ankara in 1402. For a long time it was a family\'s vegetable garden, until it was expropriated. From 1996 to 2003 it was a 12,000-seat concert venue where performers from Dream Theater to Tarkan played. The concerts were stopped on the grounds that the vibration was damaging the walls. It measures 127 by 76 metres, with walls 11 metres high and 7 metres thick.',
    not: 'Visiting hours are unverified.',
  ),
  'aspar-sarnici': MekanCevirisi(
    ozet: 'Byzantium\'s "Great Cistern", turned into a sunken vegetable garden in Ottoman times.',
    hikaye: 'General Aspar built this cistern in Balat during the reign of Emperor Leo I; since Aspar was executed in 471, it must be older than that. With the Aetios and Hagios Mokios cisterns it is one of Istanbul\'s three open-air cisterns, and the Byzantines called it the Great Cistern. When the city\'s water supply stopped working in the early 7th century the cistern fell out of use, and people grew vegetables and fruit in the soil that collected at its bottom. In the 16th century the Yavuz Selim Mosque was built beside it and the garden became known as the Sultan Selim sunken garden. After a fire left the site empty, Fatih Municipality made it a sports ground and park; its restoration began in 2022. The square cistern is 152 metres on each side and about 10 metres deep.',
    not: 'Visiting hours are unverified.',
  ),
  'aetios-sarnici': MekanCevirisi(
    ozet: 'Once one of Byzantium\'s largest cisterns; football is played inside it today.',
    hikaye: 'Once one of the largest Byzantine reservoirs, the Cistern of Aetius was used as a sunken garden in Ottoman times. Since 1928 it has held a football pitch, known as Karagümrük or Vefa Stadium: matches are played on the floor of a fifteen-hundred-year-old cistern.',
    not: 'A stadium; visiting conditions are unverified.',
  ),
  'hagios-mokios-sarnici': MekanCevirisi(
    ozet: 'A vast open cistern built by Emperor Anastasius; a park today.',
    hikaye: 'Built by Emperor Anastasius I, the cistern sits on the highest point of the city\'s seventh hill, 170 by 147 metres and 15 metres deep. It is named after the nearby church of Saint Mocius. Under the Ottomans it was a sunken vegetable garden until the end of the 20th century; since 2014 it has been the Fındıkzade Education Park.',
    not: 'Used as a park.',
  ),
  'yoros-kalesi': MekanCevirisi(
    ozet: 'A Byzantine castle overlooking the Black Sea mouth of the Bosphorus, also called the Genoese Castle.',
    hikaye: 'Yoros Castle stands on the ridge above Anadolukavağı, overlooking the meeting of the Bosphorus and the Black Sea, and dates from Byzantine times. Because Genoa held it in the mid-15th century, it is commonly called the Genoese Castle. It is a ruin today but offers one of the widest views of the Bosphorus.',
    not: 'A ruin; visiting conditions are unverified.',
  ),
  'rumelifeneri-kalesi': MekanCevirisi(
    ozet: 'An Ottoman fortress at the very tip of the Bosphorus where it opens to the Black Sea.',
    hikaye: 'Rumelifeneri Castle, or the Gunners\' Castle, stands at the outermost point of the Bosphorus on the Black Sea side. It is named after the lighthouse of the cape, where fires have been lit for sailors since antiquity; the Byzantines called it Cape Phanarion. The oldest record of the castle is an Ottoman document of 1769. It served as a military outpost in the Republican era and lies today in a first-degree natural protected area.',
    not: 'Visiting conditions are unverified.',
  ),
  'tuz-baba-turbesi': MekanCevirisi(
    ozet: 'The tomb of Mehmed the Conqueror\'s salt master; visitors taste salt left on its wall.',
    hikaye: 'Tuz Baba\'s real name was Halil Efendi. He served in Mehmed the Conqueror\'s army at the conquest of Istanbul; because he found salt for the army when it ran short, he became its salt master. After the conquest he settled in Beşiktaş and in 1490 built the mosque that bears his name. People leave packets of salt on a marble ledge on the outer wall of the square tomb, and passers-by dip a finger and taste it. The custom has even featured in Turkish films.',
    not: 'A tomb open to visitors; hours unverified.',
  ),
  'buyukada-rum-yetimhanesi': MekanCevirisi(
    ozet: 'A vast building held to be Europe\'s largest wooden structure, an orphanage from 1903 to 1964.',
    hikaye: 'This vast building on the hilltop of Büyükada served as a Greek orphanage from 1903 until it closed in 1964. It is considered the largest wooden building in Europe and the second largest in the world. A fire in 1980, the 1999 earthquake and decades of neglect have left it at risk of collapse. In 2018 Europa Nostra listed it among Europe\'s seven most endangered heritage sites.',
    not: 'At risk of collapse; visible from outside only.',
  ),
  'rami-kislasi': MekanCevirisi(
    ozet: 'Barracks from the reign of Mustafa III; for years a dried-food market, a library since 2023.',
    hikaye: 'Rami Barracks, also called the barracks of the Asâkir-i Mansure-i Muhammediye, was built under Mustafa III and continued to serve the army in the Republican era. It passed to the Istanbul municipality in 1985; the wholesale market of Eminönü moved into shops built beside it, and for years it was the Rami dried-food market. After the market moved to Başakşehir in 2021, the restored barracks opened in 2023 as Rami Library.',
    not: 'Visiting hours are unverified.',
  ),
  'ayrilik-cesmesi': MekanCevirisi(
    ozet: 'A square fountain where armies and caravans setting off east were seen off.',
    hikaye: 'It is also called the Ahmed Ağa or Söğütlü Fountain. Its date is uncertain; it is thought that Gazanfer Ağa, chief of the palace gate, built it with an open-air prayer place in the early 17th century. It stood at the edge of the Haydarpaşa meadow: in 1638 the army of Murad IV leaving for Baghdad was seen off here, and the road that began here was named Bağdat Avenue. Pashas posted to Anatolia and the pilgrim caravans to Mecca were also seen off here; because travellers said their last goodbyes here, it was called the Fountain of Parting. The name passed to the cemetery, then to the street, the neighbourhood and today\'s Marmaray and metro station. It was repaired by Ahmed Ağa in 1741 and by Dürriye Sultan in 1921-22. Buried in the 1940s, it was uncovered in the 1980s; its latest restoration ended in 2018.',
    not: 'On the street, in a public space.',
  ),
  'abbas-aga-cesmesi': MekanCevirisi(
    ozet: 'A fountain built in Üsküdar in 1670 by Abbas Ağa, chief of the palace eunuchs.',
    hikaye: 'Also known as the Ağalar Başı fountain, it was built in 1670 by Abbas Ağa, chief of the palace eunuchs. It stands at the entrance to Necmeddin Okyay Street and carries a twelve-line inscription.',
    not: 'On the street, in a public space.',
  ),
  'oncesmeler-beykoz': MekanCevirisi(
    ozet:
        'The ten-spouted Beykoz fountain, on the site of a Byzantine fountain.',
    hikaye: 'Known as Onçeşmeler ("Ten Fountains") or the Beykoz fountain, it was built by Behruz Ağa, chamberlain of Süleyman the Magnificent, on the site of an earlier Byzantine fountain. When it fell into ruin and ran dry, the Istanbul customs master İshak Ağa renewed it in 1746-1747. It stood in a picnic ground when built and is now inside the town. Its water still runs.',
    not: 'On the street, in a public space.',
  ),
  'ladikli-ahmed-aga-cesmesi': MekanCevirisi(
    ozet: 'A fountain built in 1793-1794 by Ladikli Ahmed Ağa, a valet of Selim III.',
    hikaye: 'The fountain was built in 1793 or 1794 by Ladikli Ahmed Ağa, one of Selim III\'s valets. Made of küfeki limestone, it was repaired in 1996, when some features not true to the original were added.',
    not: 'On the street, in a public space.',
  ),
  'catal-cesme-bostanci': MekanCevirisi(
    ozet: 'Kadıköy\'s oldest known fountain, from Süleyman\'s reign, with separate troughs for animals.',
    hikaye: 'Çatal Çeşme in Bostancı, beside the now-covered Turşucu stream, was built in 1550-1551 under Süleyman the Magnificent and is the oldest known fountain in Kadıköy. Its name, "forked fountain", comes from its three spouts: the side troughs are set apart from the front one so that riding animals drank separately. It was dismantled and put back in 1946 and restored in 1947.',
    not: 'On the street, in a public space.',
  ),
  'ii-mahmud-cesmesi-bostanci': MekanCevirisi(
    ozet: 'A staging-post fountain for caravans at the old checkpoint on Istanbul\'s eastern edge.',
    hikaye: 'Built by Mahmud II in 1831-1832, the fountain stood beside the Bostancıbaşı bridge at the checkpoint. In Ottoman times this was considered Istanbul\'s eastern limit, where travellers and caravans from Anatolia were checked. The fountain served the caravans, watered their animals and provided ablution water for an open-air prayer place. Its inscription was written by the poet Rif\'at Efendi. It was moved in 1982.',
    not: 'On the street, in a public space.',
  ),
  'dervis-pasa-cesmesi': MekanCevirisi(
    ozet: 'An Empire-style fountain of 1819 in the wall of the Takkeci İbrahim Ağa Mosque.',
    hikaye: 'Derviş Mehmed Pasha, one of the grand viziers of Mahmud II, built it in 1819. It stands inside Topkapı Culture Park, at the corner of the courtyard walls of the Takkeci İbrahim Ağa Mosque; it lies below the road and you go down eight or nine steps to reach it. It is a single-faced wall fountain in the Empire style. Above the front, between two marble columns, Mahmud II\'s monogram sits in an oval medallion framed by carved leaves. Its two-stanza inscription says that Derviş Pasha did many good works in Istanbul and brought water to this quarter too.',
    not: 'On the street, in a public space.',
  ),
  'nefise-hanim-cesmesi': MekanCevirisi(
    ozet: 'An Ottoman fountain with shell carvings, built by the wife of a Janissary officer.',
    hikaye: 'The fountain was built by Nefise Hanım, wife of Ali Ağa, a senior Janissary sergeant. It stands in the back garden wall of the university at Cerrahpaşa. Its arch and mirror stone are decorated with a shell pattern. It is neglected today and no longer runs.',
    not: 'Neglected; no longer runs.',
  ),
  'selami-cesme': MekanCevirisi(
    ozet: 'A staging fountain on the Damascus-Baghdad caravan road that gave its name to the neighbourhood.',
    hikaye: 'Selâmi Çeşme was built in 1800-1801, under Selim III, by Şuhî Kadın on the site of an older fountain, and repaired in 1838-1839 on the orders of Mahmud II. It was one of the staging fountains on the Istanbul-Damascus-Baghdad caravan road. The open-air prayer place behind it could still be seen until the 1970s. The marble fountain is crowned with Mahmud II\'s tughra, and the neighbourhood takes its name from it.',
    not: 'On the street, in a public space.',
  ),
  'kazli-cesme': MekanCevirisi(
    ozet: 'An Ottoman fountain named after the goose carved on its face, which gave its name to the district.',
    hikaye: 'The Kazlıçeşme neighbourhood takes its name from this fountain. Legend says that when the army ran short of water during the conquest of Istanbul, the chief water carrier followed flying geese to a spring here, and a fountain was built on the spot. The present fountain dates from 1546-47; its inscription names Mehmet Bey as its builder. Evliya Çelebi wrote that the goose carved on its panel was too beautiful for words. In 2002 treasure hunters smashed the goose hoping to find golden eggs. Studying the broken pieces showed that the marble was a 5th-century Byzantine piece, turned over in Ottoman times and carved with a goose on its back. The marble was restored to its original form in 2010.',
    not: 'On the street, in a public space.',
  ),
  'terazi-cesmesi-beykoz': MekanCevirisi(
    ozet: 'A pillar fountain of 1749-1750 in Beykoz meadow that still runs.',
    hikaye: 'It is also called the Palamar or Terazibaşı Fountain. İshak Ağa, Istanbul\'s customs commissioner, built it in the years when he was reappointed to the post after being dismissed; sources give different dates, 1749-50 or 1752-53. Its water came from the ridge east of Yalıköy. When built it stood in the Beykoz Meadow; today it is in the middle of the neighbourhood. It is a square marble column fountain with a pyramid-shaped top. Its south-east face has the spout, the basin and a three-line inscription written in gold on green; its north-west face is shaped as an open-air prayer niche, with a carved flowering branch above. Its basin changed shape after 1972; the fountain still runs.',
    not: 'On the street, in a public space.',
  ),
  'duyun-u-umumiye-binasi': MekanCevirisi(
    ozet: 'The building of the Ottoman Public Debt Administration, home to İstanbul Erkek Lisesi since 1933.',
    hikaye: 'This large building in Cağaloğlu housed the Ottoman Public Debt Administration, which managed the empire\'s foreign debts. İstanbul Erkek Lisesi has been here since 1933. The school continues the Ottoman-era Numune-i Terakki school; despite its name, "Boys\' High School", it is co-educational and teaches a combined Turkish and German curriculum.',
    not: 'A school; not open inside, visible from outside.',
  ),
  'feriye-saraylari': MekanCevirisi(
    ozet: 'Annex palaces built for the dynasty between Çırağan and Ortaköy; Abdülaziz\'s last residence.',
    hikaye: 'When Dolmabahçe and Çırağan palaces were not enough for the Ottoman family, architects of the Balyan family built annexes on the shore between Çırağan and the Ortaköy Mosque; they were called the Feriye Palaces, "secondary palaces". Members of the dynasty chosen by the sultan lived here. Abdülaziz, deposed in the coup of 1876, was moved here after he complained about Topkapı, and died here soon after. The buildings are used today by a school and universities.',
    not: 'Educational institutions; not open inside.',
  ),
  'taskisla': MekanCevirisi(
    ozet: 'The Ottoman Mecidiye Barracks, now the Faculty of Architecture of İTÜ.',
    hikaye: 'Taşkışla was built between 1846 and 1852 by the English architect William James Smith and his assistant, the master builder İstefan. It was designed as a hospital for the military medical school, and French soldiers were treated here during the Crimean War. Repaired in 1860, it became barracks guarding Dolmabahçe Palace and saw fighting during the 31 March Incident of 1909. From 1926 to 1931 part of it housed a heroin factory run with Japanese capital. It has belonged to Istanbul Technical University since 1950. When it was leased in the 1980s to become a hotel, architecture students staged a play called "Taşkışla Cannot Be a Hotel" in 1988; the lawsuit that followed was won in 1989 and the building stayed with the university. Today it is ITU\'s Faculty of Architecture. The two-storey building around a courtyard is entered through an eight-column portico on its west front.',
    not: 'A university building; visiting conditions are unverified.',
  ),
  'alemdag': MekanCevirisi(
    ozet: 'At 442 metres Istanbul\'s second-highest hill, a picnic forest where two forest types meet.',
    hikaye: 'Called Meludion in Byzantine times, Alemdağ is Istanbul\'s second-highest point at 442 metres. Its rocks are more than 400 million years old. The forested hill is a picnic area, and two different kinds of vegetation meet here: humid forest on the north-facing slopes and dry forest on the south-facing ones.',
    not: 'Open area.',
  ),
  'otag-i-humayun': MekanCevirisi(
    ozet: 'A pavilion with 15th-century roots where the sultan saw off armies setting out on campaign.',
    hikaye: 'Known as the Davutpaşa Pavilion, the Royal Pavilion or Otağ-ı Hümayun, the building goes back to the 15th century. It stood on the Davutpaşa plain on the old caravan road from Topkapı to Edirne, where the sultan saw off armies leaving on campaign and held ceremonies. Today it is inside the Davutpaşa campus of Yıldız Technical University and opened as a cultural centre after restoration in 2010.',
    not: 'Visiting hours are unverified.',
  ),
  'yildiz-parki': MekanCevirisi(
    ozet: 'The former grove of Yıldız Palace, with the Malta and Çadır pavilions.',
    hikaye: 'Yıldız Grove is a 368,000-square-metre city park in Beşiktaş between Çırağan and Palanga streets. It was once the grove of Yıldız Palace. It contains the Malta and Çadır pavilions and has two gates, one on Çırağan Street and one on Palanga Street.',
    not: 'A park; opening hours unverified.',
  ),
  'zincirli-hoyuk': MekanCevirisi(
    ozet: 'Capital of the Late Hittite kingdom of Sam\'al, a 40-hectare city 3,000 years ago.',
    hikaye: 'Zincirli Höyük lies on the plain of the Beyhan pass through the Amanus Mountains, 10 km north of İslahiye. This is Sam\'al, one of the leading capitals of the Late Hittite period. An inscription of the Assyrian king Esarhaddon dated 670 BC, found in the excavations, confirmed the city\'s name. Like the capitals of the kingdoms founded after the fall of the Hittite Empire, Sam\'al had double walls and its government buildings stood inside a fortified citadel. Three thousand years ago it covered 40 hectares.',
    not: 'An archaeological site; visiting conditions are unverified.',
  ),
  'karkamis-antik-kenti': MekanCevirisi(
    ozet: 'An ancient city on the Euphrates, from the Copper Age to Rome, at its height in the Late Hittite period.',
    hikaye: 'Carchemish goes back to the Early Copper Age. An important city of the Hittite and Assyrian periods, it passed in turn under Mitanni, Egyptian, Hittite, Assyrian, Babylonian, Persian, Macedonian, Seleucid and Roman rule. It flourished most in the Late Hittite age and was abandoned after the Middle Ages. It was discovered in 1699 and excavated by the British Museum in the 1910s. Part of the city lies in Syria today.',
    not: 'A border site; visiting conditions are unverified.',
  ),
  'tilmen-hoyuk': MekanCevirisi(
    ozet: 'One of the largest mounds of the İslahiye plain, excavated and laid out for visitors.',
    hikaye: 'Tilmen Höyük lies 10 km east of İslahiye, on land surrounded by branches of the Karasu river. It is 225 metres across and 21 metres high, one of the largest of the more than fifty mounds on the plain. Most of it has been excavated, and it was restored and laid out for visitors under Prof. Refik Duru.',
    not: 'An archaeological site; visiting conditions are unverified.',
  ),
  'gedikli-karahoyuk': MekanCevirisi(
    ozet: 'One of the large mounds of the Sakçagözü plain; its first settlement lies 6 metres below today\'s plain.',
    hikaye: 'The mound near Gedikli village, 7-8 km west of Nurdağı, is 24 metres high and 240 by 190 metres. Locally it is called Karahöyük; publications call it Gedikli Karahöyük to avoid confusion with other mounds of that name. Its first settlement now lies 6 metres below the level of the plain, which has risen that much in the last 4,000-5,000 years.',
    not: 'An archaeological site; visiting conditions are unverified.',
  ),
  'coba-hoyuk': MekanCevirisi(
    ozet: 'A mid-sized mound of the plain, also known in the literature as Sakçagözü.',
    hikaye: 'About 45 kilometres west-northwest of Gaziantep and 3 kilometres from Sakçagözü, formerly Keferdiz, it is a mound 140 by 90 metres and 9 metres high; some publications call it Sakçagözü. It lies in the fertile Sakçagözü plain, watered by streams from the Amanus and Sof mountains. Karl Humann and Felix von Luschan first noticed it in 1883 because of the carved stones on its surface. John Garstang dug here in 1907, 1911 and 1912, and Seton Lloyd in 1949. The excavations found twelve layers, from before the Halaf period to the Middle Ages; the bowls from the Ubaid layer are known as "Coba bowls". The most important find is a Late Hittite royal centre of the early 1st millennium BC, with a large palace decorated with carved stone slabs.',
    not: 'An archaeological site; visiting conditions are unverified.',
  ),
  'mersin-su-muzesi': MekanCevirisi(
    ozet: 'A museum set up in the city\'s former water distribution centre.',
    hikaye: 'The museum is in the city\'s old water filtering and distribution building. In those years Mersin\'s water came from the Müftü (Efrenk) stream. The plant was built in 1936-1938 under Mayor Mithat Toroğlu and opened on 5 January 1939, the day after Mersin\'s liberation day; it was planned for 80,000 people. The city grew fast, and when water was brought from the Berdan river in 1984 the old plant stood empty for nearly 30 years. After two years of work it opened as a museum on 21 April 2016, and the same year won the Historic Towns Union award. You can see the filter pools and chlorination room on the ground floor and, in the basement, the main pipes and valves serving the city\'s districts; the system still works. Entry is free.',
    not: 'Visiting hours are unverified.',
  ),
  'zeugma-akropolis': MekanCevirisi(
    ozet: 'The hill at the edge of Zeugma, home of the sanctuary of Tyche, goddess of fortune.',
    hikaye: 'The acropolis of Zeugma stood on the hill at the edge of the city, today called Belkıs Tepe. The sanctuary of Tyche, which added to the city\'s wealth, was here. Shown with a wheel of fortune, the goddess must have been very popular in Zeugma. Two large reliefs found in the area suggest that the kingdom of Commagene also took an interest in the site.',
    not: 'Part of the Zeugma site; visiting conditions are unverified.',
  ),
  'yusa-tepesi': MekanCevirisi(
    ozet: 'A pilgrimage site on the hill overlooking the Black Sea mouth of the Bosphorus, known for its 17-metre grave.',
    hikaye: 'Joshua\'s Hill, about 200 metres high, was a landmark for ships coming from the Black Sea and was held sacred in many faiths. In antiquity a temple of Zeus stood on top; Justinian turned it into a church of Saint Michael in the 6th century, and the church was destroyed in the earthquake of 1509. The 17-metre grave on the hill was called "the Giant\'s Grave" by Europeans and earlier "the Bed of Heracles". Yahya Efendi of Beşiktaş is said to have found the grave in the 16th century and declared it to be that of Joshua; other graves are also attributed to Joshua, from Palestine to North Africa. The mosque and dervish lodge were built in 1755 by the grand vizier Yirmisekizçelebizade Mehmed Said Pasha and, after a fire, rebuilt in their original form under Abdülaziz in 1863. Evliya Çelebi visited in the 17th century and described its dervishes. It is still an important place of pilgrimage, where people pray for healing, and one of the finest viewpoints over the Bosphorus.',
    not: 'A tomb and mosque open to visitors; hours unverified.',
  ),
  'yusa-pir-sefa-turbesi': MekanCevirisi(
    ozet: 'A tomb in Boyacı quarter attributed to the Prophet Joshua and Pir Sefa, one of the city\'s places of pilgrimage.',
    hikaye: 'The Gaziantep provincial directorate of culture and tourism lists the tombs of Yuşa (Joshua) and Pir Sefa in the Boyacı quarter among the city\'s saints\' tombs. The sign on the door reads "Tomb of Joshua, peace be upon him, and Pir Sefa". It is a cut-stone building on Boyacı Street, opposite the Pir Sefa arcade. It is not the only grave attributed to Joshua: graves bearing his name are found in many places, from Joshua\'s Hill in Beykoz, Istanbul, to Palestine.',
    not: 'Opposite the Pir Sefa arcade; the location is approximate.',
  ),
  'bkm-besiktas-kultur-merkezi': MekanCevirisi(
    ozet: 'A stage born from the old Mıstık Cinema in Beşiktaş; one of the key names of Turkish comedy and cinema.',
    hikaye: 'Beşiktaş Municipality restored the old Mıstık Cinema as a theatre and handed its running to two young men, Yılmaz Erdoğan and Necati Akpınar. The mayor of the day, Ayfer Atay, named it Beşiktaş Kültür Merkezi, BKM for short. It opened on 24 February 1995 with a concert by Sertab Erener. Its first play, "Otogargara", ran for four years and almost 500 performances. In 2001 BKM moved into film with "Vizontele", which broke box-office records. BKM Mutfak, opened in the basement, became the stage of young performers trained in the master-apprentice tradition and launched many actors.',
  ),
  'cennet-kultur-sanat-merkezi': MekanCevirisi(
    ozet: 'Küçükçekmece\'s culture centre; State Theatres plays are also staged here.',
    hikaye: 'The Küçükçekmece Municipality culture and arts centre in the Cennet quarter. The State Theatres stage part of their Istanbul plays here; that evening\'s play shows from the programme.',
  ),
  'mustafa-saffet-kultur-merkezi': MekanCevirisi(
    ozet: 'Ataşehir\'s culture centre; its Halit Akçatepe Stage also hosts State Theatres plays.',
    hikaye: 'The Ataşehir Municipality culture centre. Its hall is named after Halit Akçatepe, the actor known for the Yeşilçam "Hababam Sınıfı" films. The State Theatres stage part of their Istanbul plays here.',
  ),
  'inal-aydinoglu-kultur-merkezi': MekanCevirisi(
    ozet: 'A culture centre in İçerenköy; its Şener Şen Stage also hosts State Theatres plays.',
    hikaye: 'Ataşehir\'s culture centre in İçerenköy. Its hall is named after Şener Şen, master actor of Turkish theatre and cinema. The State Theatres stage part of their Istanbul plays here.',
  ),
  'aksemsettin-kultur-merkezi': MekanCevirisi(
    ozet: 'A culture centre in Fatih named after Akşemsettin, teacher of Sultan Mehmed the Conqueror.',
    hikaye: 'The culture centre in Fatih\'s Akşemsettin quarter. Both the quarter and the centre are named after Akşemsettin, teacher of Sultan Mehmed the Conqueror. The State Theatres stage part of their Istanbul plays here.',
  ),
  'nurettin-topcu-kultur-merkezi': MekanCevirisi(
    ozet: 'Bahçelievler\'s culture centre and theatre stage, named after the thinker Nurettin Topçu.',
    hikaye: 'The Bahçelievler Municipality culture centre, named after the thinker and writer Nurettin Topçu. The hall is the stage of the Bahçelievler Theatre, and the State Theatres also play here.',
  ),
  'dt-mecidiyekoy-sahneleri': MekanCevirisi(
    ozet: 'The Istanbul State Theatre\'s Main Stage and Studio Stage at Torun Center.',
    hikaye: 'The two Mecidiyeköy stages of the Istanbul State Theatre are in Torun Center on Büyükdere Avenue. Before this the State Theatres used two halls nearby in the Cevahir shopping centre, the Cevahir Stages opened in 2005 and 2008. The Main Stage opened on 1 October 2019 with the play "Profesyonel", and the Studio Stage on 22 October 2019. Large productions play on the Main Stage, and plays suited to a smaller hall on the Studio Stage. It is a short walk from the metro and metrobus stops. Tonight\'s play shows from the State Theatres\' programme.',
    not:
        'Inside Torun Center Block A; the pin marks the middle of the complex.',
  ),
  'yogurtcu-cesmesi': MekanCevirisi(
    ozet: 'The historic fountain of Yoğurtçu Park in Kadıköy.',
    hikaye: 'It is also called the Yoğurtçu Park Fountain and stands on Yoğurtçu Parkı Avenue in Osmanağa. No one knows who built it or when. In 1993 its basin was recorded as filled with earth up to road level and its water cut off. Between stepped pilasters it has a carved marble panel and a marble pediment decorated with reliefs. The medallion in the middle carries verse 21 of the Surah al-Insan in bold thuluth calligraphy.',
  ),
  'hazinedar-usta-cesmesi': MekanCevirisi(
    ozet: 'The fountain of a primary school built in 1792 by Naz-perver Afife Hanım, a senior lady of Selim III\'s palace.',
    hikaye: 'This Ottoman fountain in Kocamustafapaşa is part of a children\'s school (sıbyan mektebi) built in 1792 by Naz-perver Afife Hanım, a senior palace lady of Sultan Selim III. That is why it is also known as the Naz-perver Usta Fountain. A school and a fountain built together show how Ottoman charitable buildings shaped neighbourhood life.',
  ),
  'baglar-cesmesi': MekanCevirisi(
    ozet: 'The historic fountain said to have given Esenyurt its old name, Bağlarçeşme.',
    hikaye: 'This fountain in central Esenyurt gave its name to Bağlarçeşme, the district\'s old name. No one knows who built it or when; its style suggests the Ottoman period. Istanbul Metropolitan Municipality took it under protection in 2022. With a restoration finished in January 2023, the long-dry fountain runs again.',
  ),
  'haskoy-yasef-cesmesi': MekanCevirisi(
    ozet: 'Beyoğlu\'s oldest dated fountain, built in 1524-25 by a Jewish man named Yasef.',
    hikaye: 'The Hasköy or Yasef Fountain was built in 1524 or 1525 by a Jewish man named Yasef. It is the oldest dated fountain in Beyoğlu that still survives. It was built of cut stone in the classical Ottoman style, with plant reliefs on its marble face and a two-line inscription under a pointed arch. It has not run since the early 1940s. Today its surfaces are plastered over, its basin and face are filled in, and a house has been built on top, so the district\'s oldest fountain sits hidden beneath a home.',
  ),
  'mahmud-efendi-cesmesi': MekanCevirisi(
    ozet: 'An Ottoman fountain built in 1538-39, also known as the Mahmud Ağa Fountain.',
    hikaye: 'It is also called the Mahmud Ağa Fountain. It stands in Damar Lane in Sütlüce, below the courtyard of the Mahmud Ağa Mosque. Although its inscription says "efendi", it was built by Mahmud Ağa, chief of the palace gate, who also built the mosque behind it. The dates are disputed: its construction is given as 1524-25 or 1538-39. A repair inscription says that a woman named Şefkat Nihad had it repaired in 1861-62 in the name of her father Asım Efendi. It lost its original form in a 1990 renovation; today it is a small structure with an iron grille in front and a concrete roof, its two inscriptions set side by side on an inner wall.',
  ),
  'abdi-kaptan-cesmesi': MekanCevirisi(
    ozet: 'An Ottoman fountain built in 1622-23, also known as the Gedik Abdi Kaptan Fountain.',
    hikaye: 'It is also called the Gedik Abdi Kaptan Fountain. It stands on Kasımpaşa Zincirlikuyu Avenue in front of the Gedik Abdi Mosque. According to its inscription Abdi Kaptan of the Ottoman navy built it together with the mosque in 1622 or 1623. It is a cut-stone fountain in classical Ottoman style; its pointed-arch marble panel sits inside a scalloped arch, with an inscription by Haşimî above. In 1945 its main tap was closed and its plastered basin had sunk below the road. It was restored before 2022 and the concrete added later was removed.',
  ),
  'huber-kosku': MekanCevirisi(
    ozet: 'A late 19th-century Bosphorus estate, used as the Presidential residence since 1985.',
    hikaye: 'On the Yeniköy-Tarabya road, south of Tarabya Bay, the Huber Mansion is really an estate: besides the main house it has a large stable and carriage house, staff quarters, two small chalets and a greenhouse, with a grove of about 64,000 square metres running down to the Bosphorus. Built in the late 19th century, it was a private home until 1930, when it was sold to the Notre Dame de Sion school. Since 1985 it has been a residence of the President of Turkey.',
    kapaliNedeni: 'Used as a Presidential residence since 1985 (Wikipedia).',
  ),
  'msm-mujdat-gezen-sanat-merkezi': MekanCevirisi(
    ozet: 'An arts centre founded in 1991 that gives free training in theatre and writing.',
    hikaye: 'The Müjdat Gezen Arts Centre (MSM) in Ziverbey, Kadıköy, trains actors and writers. It was the first institution in Turkey to teach traditional Turkish theatre, and storytelling (meddah) and the orta oyunu folk theatre are a key part of its classes. It offers two years of fully funded theatre training and three of writing. Each April 13 to 16 students win places in an audition. The centre runs on volunteers\' donations and its own courses. In 2005 it opened the MSM Stage in Bahariye.',
  ),
  'theodosius-limani': MekanCevirisi(
    ozet: 'Constantinople\'s ancient harbour where Egyptian grain was unloaded; 37 shipwrecks were found in the dig.',
    hikaye: 'The Harbour of Theodosius was a commercial port of Byzantine Constantinople on the Sea of Marmara. Built in the late 4th century under Theodosius I at the mouth of the Lycus stream, the only watercourse inside the walls, it was sheltered from the north wind. Ships bringing grain from Egypt unloaded here. Its importance fell after the Arabs took Egypt in 641, but it survived until the 12th century. From 2004, rescue digs at Yenikapı, where the Marmaray rail tunnel comes to the surface, uncovered remains from the Neolithic to Byzantine times and 37 shipwrecks.',
    not: 'If the dig site is fenced off it may not be possible to go inside; the ships found are in museums.',
  ),
  'anastasios-suru': MekanCevirisi(
    ozet: 'A long defensive wall built in the late 5th century, 64 km west of Constantinople.',
    hikaye: 'It is also called the Long Walls of Thrace. The Byzantine Emperor Anastasius I built this wall from the Black Sea to the Sea of Marmara between 507 and 512, to protect the city from Bulgar raids; it lies about 65 kilometres west of Istanbul. In the 6th century Procopius wrote that the wall was very long, not strong enough because it was built in haste, and needed many soldiers to guard. Repairs continued into the 10th-11th centuries, but raiders from the west always crossed it easily. The line starts at Evcik landing on the Black Sea coast and runs past Karacaköy and Kurfallı to reach the Marmara at Karınca Point near Silivri. In most places only its foundations remain; one of the best-preserved sections is at a spot called Arabacı Kapısı.',
    not: 'The wall runs along a long line; the map marker is an approximate point.',
  ),
  'kiriskal-hoyugu': MekanCevirisi(
    ozet: 'A medium-sized mound standing inside the village, on the Sakçagözü plain.',
    hikaye: 'It lies 37 kilometres north-east of İslahiye, inside the village of Kırışkal, 25 kilometres north-east of Zincirli Höyük. At about 250 by 200 metres and 7 metres high, it is one of the region\'s middle-sized mounds. Prof. Bahadır Alkım found it in 1966 while digging nearby Gedikli Karahöyük, when villagers told him about illegal digging; it was excavated in 1967 and 1970. Its most striking find is an underground gallery roofed with huge stone slabs: it runs 29 metres down from the slope of the mound and reaches a small rock-cut chamber by carved steps. Groundwater wells up in the chamber, filling it to the second step. Since nothing was found inside, it is thought to be a water structure rather than a tomb.',
  ),
  'sait-faik-muzesi': MekanCevirisi(
    ozet: 'The Burgazada house where Sait Faik spent his last years, a museum since 1959.',
    hikaye: 'This is the house where Sait Faik\'s mother Makbule Hanım lived after his father Mehmet Faik Bey died in 1939. The writer spent winters in Şişli and summers here with his mother; after his illness began he spent most of his last ten years in this house. In 1954, deeply moved by a literary matinee at Darüşşafaka High School, Sait Faik suggested to his mother that they leave their property to the school. In her will Makbule Hanım left the house to Darüşşafaka on condition that it become a museum. It opened on 22 August 1959 and has been looked after by the Darüşşafaka Society since 1964. The writer\'s belongings, photographs, letters and postcards are on show. Its opening caused debate: Orhan Seyfi Orhon objected to starting with Sait Faik, while Aziz Nesin wrote that the museum was a pioneer.',
    not: 'Visiting hours are unverified.',
  ),
  'huseyin-rahmi-gurpinar-muzesi': MekanCevirisi(
    ozet: 'The Heybeliada house where the writer Hüseyin Rahmi Gürpınar lived from 1912 to 1944.',
    hikaye: 'Hüseyin Rahmi Gürpınar, who wrote about everyday Istanbul life mostly with humour, lived from 1912 to 1944 in this house on a hill above the Marmara on Heybeliada. After his death it was handed over to become a museum but was neglected for more than half a century. Finally the Ministry of Culture and Tourism turned it into a museum with help from Adalar Municipality, and it opened in 2000. In 2013 there was a plan to turn the building into an education centre; after public protests it stayed a museum.',
    not: 'Visiting hours are unverified.',
    kapaliNedeni: 'According to Wikipedia it is under restoration; no reopening date has been announced.',
  ),
  'aydos-kalesi': MekanCevirisi(
    ozet: 'A Byzantine castle taken in the time of Orhan Gazi, now a first-degree archaeological site.',
    hikaye: 'It is also called Keçi Kalesi. The castle on a 325-metre spur of Aydos Hill was built in Byzantine times, probably in the 11th-12th centuries. Its old name, Aetos, means "eagle" in Greek, and today\'s name comes from it. In the 1320s the border between Byzantium and the Ottomans ran along the Aetos-Pantikion line, today\'s Aydos-Pendik. According to the chronicler Âşıkpaşazâde, Orhan Gazi sent Abdurrahman Gazi, Akça Koca and Konur Alp to take the castle. The lord\'s daughter had dreamed of a hero who rescued her from a pit, and during the siege she recognised him in Abdurrahman Gazi; with a note wrapped round a stone she told the Ottomans to pretend to withdraw and come back at night, and that night she let down a rope from the wall. The castle and its surroundings are a first-degree archaeological site.',
    not: 'Visiting hours are unverified.',
  ),
  'sile-kalesi': MekanCevirisi(
    ozet:
        'A four-storey watchtower castle on Ocaklı Island off the Şile shore.',
    hikaye: 'It is also called the Ocaklı Island Castle. It was built as a watchtower; who built it is debated: the common view is the Genoese, another says the Byzantines. The Genoese held it from 1305, and the Ottoman army under Bayezid I took it in 1396. It has been repaired twice. It is a four-storey building of white limestone, 12 metres high on a 100-square-metre footprint; the ground floor was a storeroom and the upper floors were laid out for a unit of 20 soldiers. After its 2015 restoration it was criticised for looking like SpongeBob.',
    not: 'Visiting hours are unverified.',
  ),
  'besiktas-kedi-muzesi': MekanCevirisi(
    ozet: 'Istanbul\'s first animal-themed museum, with cat figures, toys and books from Sunay Akın\'s collection.',
    hikaye: 'Founded by Beşiktaş Municipality with the poet and collector Sunay Akın, the museum opened on 4 October 2023, World Animal Day; it is known as Istanbul\'s first animal-themed museum. It is in the municipality\'s Çırağan service building. Cat figures, toys, books, comics and objects from Sunay Akın\'s collection are on show. A "Goalkeeper" section links to football and a "Noah\'s Ark" section to nature conservation. According to Wikipedia it is open every day except Monday and entry is free.',
    not: 'Visiting hours are unverified.',
  ),
  'kartal-masal-muzesi': MekanCevirisi(
    ozet: 'Old toys and first-edition fairy-tale books in a building shaped like a pop-up book.',
    hikaye: 'Kartal Municipality founded it with the poet and writer Sunay Akın as curator, and it opened on 29 November 2017. A crumbling two-storey building in a grove at Yakacık was restored, and the stage designer Ayhan Doğan shaped it like a pop-up book. Statues of fairy-tale characters from Cinderella to Keloğlan stand inside and in the garden, and the guard\'s hut at the entrance looks like Pinocchio\'s house. At the entrance a "history of reading fairy tales" section shows dolls\' houses; inside are toys, illustrations and first editions from The Town Musicians of Bremen to The Little Prince. The collection also includes the Book of Dede Korkut published in Ottoman Turkish by Kilisli Muallim Rıfat in 1916, and the oldest known Pinocchio toy.',
    not: 'Visiting hours are unverified.',
  ),
  'caglar-boyu-aydinlatma-muzesi': MekanCevirisi(
    ozet: 'Lighting and heating objects from stone lamps to Beykoz glass lamps, in a 19th-century mansion.',
    hikaye: 'Founded in 1991, the museum is in a restored 19th-century mansion in Çengeldere, Beykoz. It is devoted to lighting and heating; almost 90 per cent of its pieces were collected in Anatolia. On show are stone lamps and clay oil lamps, Byzantine and Roman lamps, Seljuk braziers, Ottoman censers, Beykoz glass lamps, kerosene lamps, stoves, irons, chandeliers and lanterns from different eras.',
    not: 'Visiting hours are unverified.',
  ),
  'okcular-tekkesi-muzesi': MekanCevirisi(
    ozet: 'A museum of Ottoman archery with original bows, arrows, quivers and thumb rings.',
    hikaye: 'It is in the Archers\' Lodge at Okmeydanı, regarded as the centre of Ottoman archery for five centuries. The Archers\' Foundation set up and runs the museum. According to its website it shows 550 historic pieces and replicas, 351 of them original: bows, arrows, quivers and the thumb rings archers wore to draw the string.',
  ),
  'pera-palas-ataturk-odasi': MekanCevirisi(
    ozet: 'Room 101 of the Pera Palace Hotel, where Atatürk stayed, turned into a museum.',
    hikaye: 'Room 101 of the Pera Palace Hotel is known as the room Atatürk stayed in on his visits; the hotel says he took some of his important decisions while working here. The room became a museum on the 100th anniversary of his birth. His personal belongings, books, gifts sent to him and newspapers and magazines of the time are on show. According to the hotel\'s website anyone can visit every day between 10:00-11:00 and 15:00-16:00; visits are limited to 50 people and tickets are sold through Passo.',
  ),
  'turhan-muzesi': MekanCevirisi(
    ozet: 'A museum of kitchen culture and everyday objects, from water taps to cookware.',
    hikaye: 'It was founded in 2012 as a private collection museum on the ground floor of the TURAŞ gas production plant. Its first collection was water taps, later widened to kitchenware; today it shows objects of kitchen culture and ethnographic pieces about social life. It grew from the pieces of Gökhan and Göksel Turhan, official collectors attached to Hagia Sophia since 2006. Since 2023 it has been an official public museum under the Ministry of Culture and Tourism, attached to the Hagia Sophia Museum.',
    not: 'Visiting hours are unverified.',
  ),
  'dondurmaci-halil': MekanCevirisi(
    ozet: 'A long-standing Mersin shop on Silifke Street making cezerye, kerebiç and ice cream since 1960.',
    hikaye: 'Halil Kürek began selling lemonade, ice cream and cezerye on the streets of Mersin and opened his permanent shop on Silifke Street in 1960. Remembered in the city\'s memory for his cezerye, kerebiç and ice cream, Halil Usta is also recalled for his support to soldiers boarding landing craft during the Cyprus operation. The shop continues the same tradition today in Kiremithane.',
  ),
  'gulnar-oteli-gastronomi-konagi': MekanCevirisi(
    ozet: 'A Michelin Bib Gourmand regional culinary house run by Mersin Metropolitan Municipality in a restored stone mansion.',
    hikaye: 'Restored by Mersin Metropolitan Municipality and operated by Denizkızı Turizm A.Ş., the historic Gülnar Hotel serves traditional Mersin and Hatay cuisine. Alongside its dining rooms, the stone-walled, high-ceilinged building houses exhibitions, workshops and a local seed bank. In December 2026 it received a Bib Gourmand distinction from the Michelin Guide for quality cooking at reasonable prices.',
  ),
  'denizden-restoran-mersin': MekanCevirisi(
    ozet: 'A municipal social-facility restaurant on the Yenişehir seafront run by Mersin Metropolitan Municipality.',
    hikaye: 'A municipal social facility operated by Denizkızı Turizm A.Ş. on the seafront along Adnan Menderes Boulevard. With its affordable and inspected menu, it offers a public stop for dining and rest along the coastal walk.',
  ),
  'yoreden-kafe-mersin': MekanCevirisi(
    ozet: 'A municipal social-facility café along the Kültür Parkı seafront operated by Mersin Metropolitan Municipality.',
    hikaye: 'A municipal café operated by Denizkızı Turizm A.Ş. along the waterfront of Kültür Parkı in Yenişehir. A public stop to rest and enjoy local products along the coastal promenade.',
  ),
  'memos-tantuni-mersin': MekanCevirisi(
    ozet: 'The central Akdeniz shop of a long-standing Mersin tantuni house founded in 1964 on Büyük Hamam Street.',
    hikaye: 'Hasan Tahsin Yelkenaç started out in 1964 in a small shop on Mersin\'s historic Büyük Hamam Street. When his sons Cengiz and Mehmet Can joined him in 1979, the shop became known by customers\' nickname for Mehmet Can, "Memoş". Although the brand later expanded to other cities, MOLA lists only the long-standing central shop on Silifke Street in Mersin.',
  ),
  'mersin-gari': MekanCevirisi(
    ozet: 'The 1886 terminus of the Adana–Mersin railway; the current station building dates from 1955.',
    hikaye: 'The first station building at the terminus of the Adana–Mersin railway was built by the Mersin–Tarsus–Adana Railway Company (MTA) and opened on 2 August 1886. The line passed to the Baghdad Railway Company in 1906 and was bought by the Turkish State Railways (TCDD) on 27 April 1933. The modern station building standing today was built by TCDD and opened in 1955.',
    not: 'Train services are temporarily suspended due to high-speed rail works; the historic station building can be seen from outside.',
  ),
  'mersin-yogurt-pazari': MekanCevirisi(
    ozet: 'Established in 1829–1830, Mersin\'s oldest known square and first trading ground.',
    hikaye: 'According to local historical research, Yoğurt Pazarı was created in 1829–1830 when Tarsus regiment commander Derviş Mehmet Ağa cleared the scrubland and levelled the ground, making it Mersin\'s oldest known square and earliest marketplace. Its eastern side bordered the Bezmialem Valide Sultan foundation land where the Old Mosque stands. Today it remains part of the historic bazaar fabric.',
  ),
  'mersin-tas-bina': MekanCevirisi(
    ozet: 'An early-20th-century former Metropolitan Municipality building being converted into the City Museum.',
    hikaye: 'Standing on Atatürk Street, the historic Stone Building (Taş Bina) has been one of Mersin\'s landmarks since the early 1900s and served for many years as the Metropolitan Municipality headquarters. Mersin Metropolitan Municipality launched its restoration to preserve the original stonework and turn the building into exhibition halls and the Mersin City Museum.',
    kapaliNedeni: 'Being restored by Mersin Metropolitan Municipality to become the City Museum; an official opening has not yet been confirmed (30 December 2026).',
  ),
  'karamancilar-konagi': MekanCevirisi(
    ozet: 'A 19th-century mansion on Uray Street being restored as the Mersin Culinary Culture House.',
    hikaye: 'Located on Uray Street in the historic core of old Mersin, Karamancılar Mansion is a 19th-century example of civil architecture covering around 2,300 square metres. Expropriated in 2017, the two-block mansion is being restored by Mersin Metropolitan Municipality as the Mersin Culinary Culture House, planned to host Kuvayi Milliye and culinary exhibitions as well as workshops.',
    kapaliNedeni: 'Being restored by Mersin Metropolitan Municipality as the Mersin Culinary Culture House; an official opening has not yet been confirmed (30 December 2026).',
  ),
  'refah-sehitleri-aniti': MekanCevirisi(
    ozet: 'A monument in Atatürk Park honouring the sailors and aviators lost in the 1941 Refah tragedy.',
    hikaye: 'Standing along the seafront inside Atatürk Park, west of Mersin Port and facing the Atatürk House and Cyprus Peace Monument, the memorial commemorates those lost aboard the freighter Refah in 1941.',
  ),
  'mersin-kultur-parki': MekanCevirisi(
    ozet: 'A broad coastal city park along the Mersin seafront with walking paths and green spaces.',
    hikaye: 'Stretching along the Yenişehir and Mezitli shoreline, Kültür Park is Mersin\'s main coastal park, bringing together walking and cycling paths, green lawns, open-air spaces and municipal social facilities.',
  ),
  'gumuskum-tabiat-parki': MekanCevirisi(
    ozet: 'A coastal nature park in Davultepe, Mezitli, also known as 100. Yıl (Gümüşkum) Nature Park.',
    hikaye: 'Situated on the Mediterranean shore about 12 km southwest of central Mersin in the Davultepe area of Mezitli, Gümüşkum (100. Yıl) Nature Park protects coastal woodland and shoreline habitats.',
  ),
  'tece-kalesi': MekanCevirisi(
    ozet: 'Ruins of a historic castle located in the Tece area of Mezitli.',
    hikaye: 'Standing in the Tece area along Mersin\'s western coastal belt, Tece Castle survives as a ruined fortification linked to the historic coastal defence network of Cilicia.',
  ),
  'bizden-kafe-mersin': MekanCevirisi(
    ozet: 'A municipal social-facility café in Kültür Park operated by Mersin Metropolitan Municipality\'s Denizkızı company.',
    hikaye: 'Located inside Kültür Park in Yenişehir, Bizden Kafe is run by Denizkızı Turizm A.Ş., a subsidiary of Mersin Metropolitan Municipality, serving as a public coastal break stop.',
  ),
  'tarsusi-kafe-mersin': MekanCevirisi(
    ozet: 'A municipal social-facility café near the Mersin Archaeology and Naval Museums.',
    hikaye: 'Set in Gazi Mahallesi within walking distance of the Mersin Archaeology and Naval Museums, Tarsusi Kafe is operated by Denizkızı Turizm A.Ş., the municipal enterprise of Mersin Metropolitan Municipality.',
  ),
  'buyuksehir-belediye-kafe-mersin': MekanCevirisi(
    ozet: 'A municipal social-facility café in Kültür Mahallesi, Akdeniz, run by Mersin Metropolitan Municipality.',
    hikaye: 'Located in central Kültür Mahallesi, Büyükşehir Belediye Kafe is operated as a public social-facility café by Denizkızı Turizm A.Ş. for Mersin Metropolitan Municipality.',
  ),
  'gozlukule-hoyugu': MekanCevirisi(
    ozet: 'A multi-layered archaeological mound in Tarsus spanning from the Neolithic to the Islamic period.',
    hikaye: 'Rising about 25 metres high and roughly 300 metres wide in southwestern Tarsus, Gözlükule Mound is one of the key archaeological sites documenting the millennia-long stratigraphy of Cilicia.',
  ),
  'kleopatra-kapisi': MekanCevirisi(
    ozet: 'The sole surviving gate of Tarsus\'s historic city walls, named after Queen Cleopatra VII.',
    hikaye: 'Also known as the Sea Gate, Cleopatra\'s Gate stands at the entrance to Tarsus as the only surviving gate of the city\'s historic fortifications. It takes its name from Queen Cleopatra VII of Egypt, who arrived in Tarsus in 41 BC.',
  ),
  'aziz-pavlus-kilisesi-tarsus': MekanCevirisi(
    ozet: 'A historic basilica in Tarsus preserved as a memorial museum to St. Paul, on the UNESCO Tentative List.',
    hikaye: 'While tradition dates the original church to 1102, the present dome-less basilica was rebuilt in the 19th century by the local Arab Orthodox community. It operates as a memorial museum under the Ministry of Culture and Tourism.',
  ),
  'danyal-makami': MekanCevirisi(
    ozet: 'A revered shrine and mosque complex in Tarsus traditionally believed to hold the tomb of the Prophet Daniel.',
    hikaye: 'Located beside the Makam Mosque in Caminur Mahallesi, the complex is visited as the burial place attributed to the Prophet Daniel. Excavations beneath the sanctuary also uncovered earlier Roman bridge arches.',
  ),
  'tarsus-ulu-camii': MekanCevirisi(
    ozet: 'A historic 1579 congregational mosque built by the Ramadanids in the heart of Tarsus.',
    hikaye: 'Standing in Caminur Mahallesi, Tarsus Grand Mosque (Ulu Cami) was built in 1579 during the Ramadanid period. Featuring fine cut-stone masonry and a broad courtyard, it serves as the city\'s principal historic mosque.',
  ),
  'kubat-pasa-medresesi': MekanCevirisi(
    ozet: 'A 1557 stone courtyard madrasa from the Ramadanid period near Tarsus Grand Mosque.',
    hikaye: 'Located close to Tarsus Grand Mosque and the Shrine of Daniel, Kubat Paşa Madrasa was commissioned in 1557 by Ramadanid governor Kubat Paşa. Its porticoed courtyard represents one of the notable surviving madrasas in Cilicia.',
  ),
  'kirkkasik-bedesteni': MekanCevirisi(
    ozet: 'A 1579 covered bazaar next to Tarsus Grand Mosque, today housing local crafts and regional goods.',
    hikaye: 'Standing just west of Tarsus Grand Mosque, Kırkkaşık Bedesten was built in 1579 under Ramadanid Ibrahim Bey. Following restoration, it operates as a lively covered bazaar for handicrafts and regional products.',
  ),
  'tarsus-eski-cami': MekanCevirisi(
    ozet: 'Tarsus\'s oldest mosque, converted in 1415 from a 12th-century Gothic church.',
    hikaye: 'Also known as Kilise Camii (Church Mosque), the building began as a 12th-century Gothic church before being converted into a mosque in 1415 under Ramadanid rule. It is regarded as the oldest mosque in Tarsus.',
  ),
  'sahmeran-hamami': MekanCevirisi(
    ozet: 'A historic bathhouse in central Tarsus linked by folklore to the Anatolian legend of Shahmaran.',
    hikaye: 'Located steps away from the Shrine of Daniel and the Old Mosque, Şahmeran Hamamı is traditionally tied to the Anatolian legend of Shahmaran, whose story has long been associated with Tarsus.',
  ),
  'tarsus-roma-yolu': MekanCevirisi(
    ozet: 'An excavated basalt-paved ancient Roman street in the centre of Tarsus.',
    hikaye: 'Uncovered during excavations in central Tarsus, the ancient Roman Road preserves heavy basalt paving slabs and original drainage channels from the city\'s Roman urban grid.',
  ),
  'donuktas': MekanCevirisi(
    ozet: 'A monumental Roman temple ruin in Tarsus, among the largest surviving temple podiums in Anatolia.',
    hikaye: 'Situated in Tekke Mahallesi, Donuktaş consists of the massive concrete and masonry remains of a Roman-era temple. Although its exact dedication remains debated, scholars link it to imperial or civic worship in Roman Tarsus.',
  ),
  'bac-koprusu': MekanCevirisi(
    ozet: 'A historic stone bridge commissioned in the 6th century by Byzantine Emperor Justinian I.',
    hikaye: 'Also known as Justinian\'s Bridge, Baç Bridge spans the Berdan (Kydnos) River and dates to the reign of Emperor Justinian I. Its Turkish name recalls the medieval \'baç\' toll collected from travellers crossing it.',
  ),
  'tarsus-saat-kulesi': MekanCevirisi(
    ozet: 'A late-19th-century stone clock tower standing beside the northeast corner of Tarsus Grand Mosque.',
    hikaye: 'Initiated in 1894 under District Governor Ziya Bey, the clock tower rises on the northeast corner of Tarsus Grand Mosque and remains one of the landmarks of central Tarsus.',
  ),
  'tarsus-amerikan-koleji': MekanCevirisi(
    ozet: 'A historic school founded in 1888 in Tarsus with a preserved late-19th-century campus.',
    hikaye: 'Established in 1888, Tarsus American College holds a prominent place in the modern cultural heritage of Tarsus with over a century of educational history and its preserved campus buildings.',
  ),
  'miralay-ahmet-bey-camii': MekanCevirisi(
    ozet: 'A historic Ottoman-era mosque in Tarsus\'s Kızılmurat quarter endowed by Miralay Ahmet Bey.',
    hikaye: 'Standing in the historic Kızılmurat neighbourhood, the mosque bears the name of Miralay Ahmet Bey, who endowed the mosque along with adjacent civic structures such as a madrasa.',
  ),
  'tarsus-muzesi': MekanCevirisi(
    ozet: 'Tarsus\'s archaeology and ethnography museum showcasing finds from Gözlükule and surrounding Cilicia.',
    hikaye: 'Located in central Tarsus, the museum displays archaeological artefacts spanning from prehistoric times to the Ottoman era alongside ethnographic collections illustrating local Çukurova heritage.',
  ),
  'nusret-mayin-gemisi-kultur-parki': MekanCevirisi(
    ozet: 'An open-air memorial park in Tarsus preserving the historic Gallipoli minelayer Nusret.',
    hikaye: 'The historic minelayer Nusret, famed for laying the mines that shaped the 1915 naval battle at Gallipoli, is preserved and displayed in this dedicated cultural park in Tarsus.',
  ),
  'tarsus-selalesi': MekanCevirisi(
    ozet: 'A scenic 4–5 m waterfall on the Berdan (Kydnos) River surrounded by ancient rock-cut tombs.',
    hikaye: 'Just north of central Tarsus, the Berdan (Kydnos) River plunges 4 to 5 metres over conglomerate rock ledges. Flanking rock-cut tombs recall the site\'s long history as an ancient necropolis and riverside retreat.',
  ),
  'eshab-i-kehf-tarsus': MekanCevirisi(
    ozet: 'A pilgrimage cave northwest of Tarsus revered by both Muslims and Christians as the Cave of the Seven Sleepers.',
    hikaye: 'Located in the Dedeler area northwest of Tarsus, the cave is traditionally revered as the resting place of the Seven Sleepers (Eshab-ı Kehf). An adjoining mosque was commissioned by Ottoman Sultan Abdülaziz in 1873.',
  ),
  'taskuyu-magarasi': MekanCevirisi(
    ozet: 'A natural dripstone cave about 10 km northwest of Tarsus formed along marble and limestone strata.',
    hikaye: 'Near Taşkuyu village, about 10 km northwest of Tarsus, Taşkuyu Cave features striking stalactite and stalagmite formations carved along the contact between marble and limestone rock.',
  ),
  'gulek-kalesi': MekanCevirisi(
    ozet: 'A dramatic medieval cliffside castle overlooking the strategic Cilician Gates (Gülek Pass).',
    hikaye: 'Perched high on a sheer rock overlooking the Cilician Gates through the Taurus Mountains, Gülek Castle historically guarded the vital route linking Central Anatolia with the Cilician plain.',
  ),
  'ibrahim-pasa-tabyalari': MekanCevirisi(
    ozet: 'Early-19th-century stone fortifications built by Ibrahim Pasha to defend the Cilician Gates.',
    hikaye: 'Constructed on commanding heights above the Gülek Pass during the 1830s by Ibrahim Pasha of Egypt, these stone redoubts fortified the mountain gateway between Anatolia and Cilicia.',
  ),
  'kizlar-kalesi-tarsus': MekanCevirisi(
    ozet: 'Ruins of a historic rural castle in Çavuşlu, Tarsus.',
    hikaye: 'Also known as Çavuşlu Kız Kalesi, these hilltop fortifications survive as part of the medieval defensive network guarding the rural approaches north of Tarsus.',
  ),
  'eski-tarsus-evleri': MekanCevirisi(
    ozet: 'Preserved 19th- and early-20th-century historic Tarsus houses with projecting wooden bays and courtyards.',
    hikaye: 'Clustered around St. Paul\'s Well in Kızılmurat Mahallesi, the restored Old Tarsus Houses preserve traditional stone-and-timber architecture with shaded courtyards and projecting wooden oriels.',
  ),
  'kervan-humus-tarsus': MekanCevirisi(
    ozet: 'A historic Tarsus eatery serving traditional warm hummus across three generations since 1950.',
    hikaye: 'Founded in 1950 in Abacı İşhanı, Kervan Humus has served Tarsus\'s signature warm hummus for three generations, becoming a staple of the city\'s culinary heritage.',
  ),
  'ahenk-kafe-tarsus': MekanCevirisi(
    ozet: 'A municipal social-facility café in Tarsus operated by Mersin Metropolitan Municipality\'s Denizkızı company.',
    hikaye: 'Situated in İsmetpaşa Mahallesi, Ahenk Kafe is operated by Denizkızı Turizm A.Ş. as one of Mersin Metropolitan Municipality\'s public social-facility cafés in Tarsus.',
  ),
  'gozne-kalesi': MekanCevirisi(
    ozet: 'A hilltop medieval castle overlooking the southern slopes near Gözne plateau in Toroslar.',
    hikaye: 'Within walking distance south of the Gözne highland settlement, Gözne Castle watches over the mountain approaches descending from the Taurus range toward Mersin.',
  ),
  'candir-kalesi': MekanCevirisi(
    ozet: 'One of the largest mountain castles around Mersin, perched on rocky heights in Toroslar.',
    hikaye: 'Rising steeply in the Çandır area of Toroslar, Çandır Castle is a substantial medieval stronghold built across sheer cliff ledges guarding the mountain routes above Mersin.',
  ),
  'belenkeslik-kalesi': MekanCevirisi(
    ozet: 'A historic watch-and-defence castle about 20 km north of central Mersin.',
    hikaye: 'Located near Belenkeşlik and Soğucak in Toroslar, this medieval fortification overlooks the historic corridor between the Mersin coast and the highland plateaus.',
  ),
  'sinap-kalesi': MekanCevirisi(
    ozet: 'A medieval watch castle situated in the Çamlıyayla highlands of the Taurus Mountains.',
    hikaye: 'Located in the mountainous Çamlıyayla district, Sinap Castle survives as a medieval fortification built to monitor highland approaches toward the Cilician coast.',
  ),
  'namrun-kalesi': MekanCevirisi(
    ozet: 'The monumental castle of Lambron (Namrun) crowning a ridge above Çamlıyayla.',
    hikaye: 'Known historically as Lambron and linked by scholars to the earlier Assyrian stronghold of Illubru, Namrun Castle occupies a commanding ridge in Çamlıyayla and served as a major medieval fortress in Cilicia.',
  ),
  'evciler-kalesi': MekanCevirisi(
    ozet: 'A small historic watch castle crowning an 890-metre peak in the Taurus Mountains.',
    hikaye: 'Standing roughly 40 km from Mersin, east of Güzelyayla and north of Ayvagediği, Evciler Castle occupies an 890 m summit overlooking Kızılbağ Pond and surrounding mountain passes.',
  ),
  'kuzucubelen-kalesi': MekanCevirisi(
    ozet: 'A ruined ancient watchtower known locally as Taş Kale in Kuzucubelen, Mezitli.',
    hikaye: 'Built on the edge of a raised rock slab near Kuzucubelen village, this rectangular watchtower (covering roughly 47 square metres) stands locally as Taş Kale, reflecting Cilicia\'s ancient rural defence system.',
  ),
  'kiz-kalesi-mersin': MekanCevirisi(
    ozet: 'Mersin\'s iconic sea castle built on an islet about 600 m off the Erdemli shore.',
    hikaye: 'Set on a small island facing the ancient harbour of Korykos, the Maiden\'s Castle (Kızkalesi) is the best-known landmark of the Mersin coastline and forms part of the UNESCO Tentative List site of Korykos.',
  ),
  'korikos-kara-kalesi': MekanCevirisi(
    ozet: 'The onshore fortress and ruins of ancient Korykos, on the UNESCO World Heritage Tentative List.',
    hikaye: 'A major ancient port city of Cilicia added to the UNESCO Tentative List in 2014, Korykos pairs its mainland fortress (Land Castle), city walls and necropolis with the famous sea castle offshore.',
  ),
  'kanlidivane': MekanCevirisi(
    ozet: 'Ancient Kanytelis, famed for its early basilicas and reliefs built around a giant natural sinkhole.',
    hikaye: 'Founded around the 3rd century BC and renamed Neapolis in the 4th century AD, Kanlıdivane (Kanytelis) wraps around a deep limestone sinkhole. Thought to have been an upland extension of Elaiussa Sebaste, it preserves basilicas, rock reliefs, cisterns and monumental tombs.',
  ),
  'elaiussa-sebaste': MekanCevirisi(
    ozet: 'A sprawling ancient Roman port city in Ayaş preserving a theatre, agora, baths and necropolis.',
    hikaye: 'Taking its name from the Greek word for olive (\'elaion\'), Elaiussa Sebaste flourished as a wealthy Cilician port city. Excavations reveal a Roman theatre, agora, bath complex, Byzantine basilica and extensive necropolis.',
  ),
  'akkale-erdemli': MekanCevirisi(
    ozet: 'Coastal Roman-era ruins in Kumkuyu preserving a multi-storey palace complex, cistern and bath.',
    hikaye: 'Overlooking the sea near Kumkuyu in Erdemli, Akkale preserves a late Roman complex featuring a multi-storey residence, cruciform cistern, bathhouse and olive-oil workshop.',
  ),
  'lamas-su-kemeri': MekanCevirisi(
    ozet: 'A 15-km ancient Roman aqueduct extended in Byzantine times to supply water along the Erdemli coast.',
    hikaye: 'Largely built under the Roman Empire and extended in the Byzantine period, the Lamas Aqueduct stretches roughly 15 kilometres, demonstrating the water-engineering scale of ancient Cilician cities.',
  ),
  'dagli-kalesi': MekanCevirisi(
    ozet: 'An ancient hilltop castle located south of Dağlı village in the Erdemli uplands.',
    hikaye: 'Located south of Dağlı village about 17 km from Erdemli, this early fortification preserves ancient stone masonry atop steep defensive slopes.',
  ),
  'yeniyurt-kalesi': MekanCevirisi(
    ozet: 'Ruins of an ancient fortification near Yeniyurt village in rural Erdemli.',
    hikaye: 'Named after the neighbouring village because its ancient name is unknown, Yeniyurt Castle formed part of the defensive network in the rugged hinterland of Erdemli.',
  ),
  'hisarin-kale': MekanCevirisi(
    ozet: 'Ruins of Hisarin (Hisar) Castle in the rural hills of Erdemli.',
    hikaye: 'Also referred to as Hisar Kale, these ruined fortifications survive as one of the historic hilltop strongholds in the Erdemli countryside.',
  ),
  'okuzlu-antik-kenti': MekanCevirisi(
    ozet: 'A rural ancient settlement in Erdemli named after its bull-head (bucranium) column reliefs.',
    hikaye: 'Its original ancient name lost, Öküzlü takes its modern name from the carved bull-head (bucranium) reliefs on its column capitals, several examples of which are exhibited in the Mersin Museum.',
  ),
  'catioren': MekanCevirisi(
    ozet: 'An ancient site in the Olba Territorium hinterland north of Ayaş with temple, tower and tomb ruins.',
    hikaye: 'Located roughly 8 km north of Ayaş, Çatıören lies in the archaeological region known as the Olba Territorium and preserves temple, tower and funerary structures.',
  ),
  'emirzeli': MekanCevirisi(
    ozet: 'The ancient settlement ruins of Emirzeli (İmirzeli) in the Erdemli hinterland.',
    hikaye: 'Also known as İmirzeli, the ruins preserve remnants of a Hellenistic, Roman and Byzantine rural settlement in the hills of Rough Cilicia.',
  ),
  'yanikhan': MekanCevirisi(
    ozet: 'Ruins of an ancient rural settlement located in the Erdemli countryside.',
    hikaye: 'Yanıkhan survives as an ancient stone settlement in the hills of Erdemli, reflecting the dense rural habitation of Cilicia in antiquity.',
  ),
  'gomec-kulesi': MekanCevirisi(
    ozet: 'A surviving Roman-period stone watchtower in rural Erdemli.',
    hikaye: 'Representative of the tower tradition in Rough Cilicia, Gömeç Tower preserves Roman-era cut-stone masonry standing in the Erdemli uplands.',
  ),
  'sarayin-kulesi': MekanCevirisi(
    ozet: 'A Hellenistic-period stone watchtower in the Erdemli district.',
    hikaye: 'Dating to the Hellenistic era, Sarayın Tower belongs to the fortified watchtower network characteristic of ancient Rough Cilicia.',
  ),
  'kabacam-oren-yeri': MekanCevirisi(
    ozet:
        'A late Roman settlement ruin in the Erdemli hills north of Yemişkumu.',
    hikaye: 'Also called Kabaşam, the site lies inland north of the coastal D.400 highway near Yemişkumu and preserves remains of a late Roman rural settlement.',
  ),
  'tapureli-antik-kenti': MekanCevirisi(
    ozet: 'An extensive ancient city ruin near Tapureli village in Erdemli whose original name remains unknown.',
    hikaye: 'Named after the neighbouring village, Tapureli preserves substantial ancient ruins in the Erdemli highlands. Later scholarship determined that the name \'Bemisos\' once proposed by explorer J. T. Bent stemmed from a misreading.',
  ),
  'ucayakli-villa-rustika': MekanCevirisi(
    ozet: 'Ruins of Üçayaklı, a Roman–Byzantine rural estate (villa rustica) in Erdemli.',
    hikaye: 'Located near Küstüllü in Erdemli, Üçayaklı preserves the stone remains of a villa rustica—a rural estate residence typical of Roman and Byzantine Cilicia.',
  ),
  'veyselli-kaya-kabartmalari': MekanCevirisi(
    ozet: 'Ancient rock-cut reliefs reached by a short trail between Veyselli and Yeniyurt villages in Erdemli.',
    hikaye: 'Set off-road roughly 27 km from Erdemli between the villages of Veyselli and Yeniyurt, these carved rock reliefs are approached via an approximately 2 km footpath.',
  ),
  'guzeloluk-camii': MekanCevirisi(
    ozet: 'A rare surviving 19th-century Ottoman rural mosque in the highland village of Güzeloluk, Erdemli.',
    hikaye: 'Standing in the highland village of Güzeloluk, this 19th-century mosque is one of the few surviving Ottoman-period mosques in rural Erdemli.',
  ),
  'pasa-turbesi': MekanCevirisi(
    ozet: 'A historic mausoleum near Ayaş regarded as one of the earliest Turkish monuments in Mersin.',
    hikaye: 'Standing just north of the coastal D.400 highway near Ayaş, Paşa Türbesi is recognized as one of the oldest surviving Turkish architectural monuments in Mersin Province.',
  ),
  'demircioren-erdemli': MekanCevirisi(
    ozet: 'Ruins of a Hellenistic to early Byzantine settlement in the hills north of Kızkalesi.',
    hikaye: 'Located inland north of Kızkalesi in Rough Cilicia, Demirciören preserves structural remains dating from the Hellenistic period through early Byzantine times.',
  ),
  'cennet-cehennem-obruklari': MekanCevirisi(
    ozet: 'Two dramatic limestone sinkholes near Narlıkuyu, the larger housing a 5th-century chapel inside its mouth.',
    hikaye: 'Located 25 km from Silifke and 2 km from Narlıkuyu, the Heaven and Hell (Cennet ve Cehennem) sinkholes combine dramatic karst geology with ancient heritage, including a ruined Temple of Zeus and an early Byzantine church built at the cavern entrance.',
    ucret: 'Foreign visitors €12; Müzekart accepted for Turkish citizens. (muze.gov.tr, December 2026)',
  ),
  'astim-magarasi': MekanCevirisi(
    ozet: 'A 200-metre natural dripstone cave near Cennet and Cehennem sinkholes known for its humid microclimate.',
    hikaye: 'Situated near Narlıkuyu in Silifke, Astım (Dilek) Cave spans roughly 200 metres of illuminated limestone galleries rich in stalactites and stalagmites.',
  ),
  'narlikuyu-mozaik-muzesi': MekanCevirisi(
    ozet: 'A small museum in Narlıkuyu preserving the 4th-century Roman bath mosaic of the Three Graces.',
    hikaye: 'Located on the Narlıkuyu waterfront in Silifke, the museum protects the celebrated floor mosaic depicting the Three Graces (Aglaia, Euphrosyne and Thalia) from a 4th-century Roman bathhouse.',
  ),
  'adamkayalar': MekanCevirisi(
    ozet: 'Dramatic Roman-period human figure reliefs carved into the sheer walls of Şeytan Deresi canyon.',
    hikaye: 'Near Hüseyinler village in Silifke, Adamkayalar features life-size high reliefs carved directly into a cliff wall overlooking the gorge, commemorating local figures from the Roman period.',
    not: 'The reliefs are reached by a steep, dangerous scramble down the rock. Do not go alone.',
  ),
  'uzuncaburc-diocaesarea': MekanCevirisi(
    ozet: 'Ancient Diocaesarea, celebrated for its Temple of Zeus Olbios, theatre, colonnaded street and tall tower.',
    hikaye: 'High in the hills north of Silifke, Uzuncaburç (ancient Diocaesarea) grew from the sanctuary of the Olbian priestly kingdom into a thriving Roman city. Its surviving Temple of Zeus Olbios, Temple of Tyche, theatre and eponymous five-storey tower make it one of Cilicia\'s finest sites.',
    not: 'The theatre section is closed for restoration.',
  ),
  'olba-antik-kenti': MekanCevirisi(
    ozet: 'The historic seat of the ancient Olbian priestly kingdom at Ura near Silifke.',
    hikaye: 'A few kilometres east of Uzuncaburç at modern Ura, ancient Olba preserves a Roman aqueduct, theatre, fountain complex and rock-cut tombs from a once-influential Cilician city.',
  ),
  'aya-tekla-yeralti-kilisesi': MekanCevirisi(
    ozet: 'One of Christianity\'s earliest pilgrimage sites, centred on the rock-cut cave church of St. Thecla.',
    hikaye: 'Known locally as Meryemlik near Silifke, the site grew around the cave traditionally believed to have sheltered St. Thecla, becoming a major early Christian pilgrimage sanctuary complete with cisterns and basilica remains.',
  ),
  'silifke-kalesi': MekanCevirisi(
    ozet: 'A commanding moated hilltop fortress towering 185 metres above Silifke and the Göksu Valley.',
    hikaye: 'Crowning the rocky hill west of central Silifke, the fortress encloses a large plateau defended by a deep rock-cut moat and towers. It guarded the strategic crossing of the Göksu (Calycadnus) Valley across successive empires.',
  ),
  'silifke-muzesi': MekanCevirisi(
    ozet: 'Silifke\'s archaeology and ethnography museum housing artefacts dating back to 2700 BC.',
    hikaye: 'Presenting thousands of artefacts from ancient Rough Cilicia alongside regional ethnography, the Silifke Museum documents local history stretching back nearly five millennia.',
  ),
  'silifke-ataturk-evi': MekanCevirisi(
    ozet: 'The historic house museum where Atatürk stayed during his first visit to Silifke in January 1925.',
    hikaye: 'Converted into a memorial and ethnography museum, this house preserves the rooms and personal items used by Mustafa Kemal Atatürk when he spent the night in Silifke on 27 January 1925.',
    ucret: 'Free (muze.gov.tr).',
  ),
  'tasucu-ataturk-evi': MekanCevirisi(
    ozet: 'A museum house in Taşucu built as a replica of Atatürk\'s birthplace in Thessaloniki.',
    hikaye: 'Opened on 12 May 2005 in Taşucu, Silifke, this museum reproduces the layout and proportions of Mustafa Kemal Atatürk\'s childhood home in Thessaloniki.',
  ),
  'arslan-eyce-amphora-muzesi': MekanCevirisi(
    ozet: 'A private maritime museum in Taşucu displaying hundreds of ancient Mediterranean amphorae.',
    hikaye: 'Located on the main street of Taşucu in Silifke, this private collection showcases ancient clay amphorae tracing centuries of Mediterranean seafaring and trade.',
  ),
  'taskopru-silifke': MekanCevirisi(
    ozet: 'A historic stone bridge spanning the Göksu River through the heart of Silifke.',
    hikaye: 'Connecting the two banks of the Göksu River in central Silifke, Taşköprü was originally constructed with seven arches and survives today with five arches after later restorations.',
  ),
  'jupiter-tapinagi-silifke': MekanCevirisi(
    ozet: 'Remains of the monumental Roman Temple of Jupiter (Zeus) in central Silifke.',
    hikaye: 'Standing in the middle of modern Silifke (ancient Seleucia ad Calycadnum), this peripteral Roman temple preserves its podium and towering Corinthian columns.',
  ),
  'tekir-ambari': MekanCevirisi(
    ozet:
        'A colossal rock-cut Byzantine cistern at the foot of Silifke Castle.',
    hikaye: 'Also called Tekfur Ambarı, this monumental cistern carved into the rock below Silifke Castle measures 46 m long, 23 m wide and 14 m deep, reinforced with neatly dressed masonry walls.',
  ),
  'cambazli-kilisesi': MekanCevirisi(
    ozet: 'A remarkably preserved 5th-century early Byzantine basilica in Cambazlı village, Silifke.',
    hikaye: 'Located in Cambazlı village in the hills above Silifke, this three-aisled basilica preserves its interior colonnades and apse walls, standing as one of the region\'s best-preserved 5th-century churches.',
  ),
  'hasanaliler-kilisesi': MekanCevirisi(
    ozet: 'Ruins of the early Byzantine church known locally as Çanlı Kilise in Hasanaliler, Silifke.',
    hikaye: 'Located roughly 4 km north of Narlıkuyu in Hasanaliler, these surviving walls are known locally as Çanlı Kilise and represent the early Christian architecture of Rough Cilicia.',
  ),
  'imbriogion': MekanCevirisi(
    ozet: 'Ancient Imbriogon near Demircili, famed for its striking two-storey Roman temple tombs.',
    hikaye: 'Situated beside Demircili village in Silifke, ancient Imbriogon is celebrated for its remarkably intact two-storey Roman mausoleums standing amid the rural landscape.',
  ),
  'isikkale': MekanCevirisi(
    ozet:
        'A Roman-to-Byzantine rural ancient settlement in Karadedeli, Silifke.',
    hikaye: 'Located near Karadedeli village in Rough Cilicia, Işıkkale preserves continuous occupation remains including houses, cisterns, workshops and a church from the Roman and Byzantine eras.',
  ),
  'karakabakli': MekanCevirisi(
    ozet: 'Ruins of an unnamed Roman-era rural village near Karakabaklı in Silifke.',
    hikaye: 'Although its ancient name is unknown, Karakabaklı preserves fine Roman-period stone houses, vaulted arches and paved streets in the hills above Silifke.',
  ),
  'mezgitkale': MekanCevirisi(
    ozet: 'A monumental four-columned Roman mausoleum known locally as the Fearless King\'s Tomb.',
    hikaye: 'Standing in the rural hills near Öztürkmenli in Silifke, Mezgitkale is a tetrastyle Roman mausoleum framed by four front columns and celebrated as one of Rough Cilicia\'s finest funerary monuments.',
  ),
  'meydankale': MekanCevirisi(
    ozet: 'Ruins of Meydankale (Sivrikale), a hilltop ancient fortress in rural Silifke.',
    hikaye: 'Also referred to as Sivrikale, Meydankale crowns a rocky elevation in the Silifke countryside as part of Cilicia\'s historic inland fortification system.',
  ),
  'mancinik-kalesi': MekanCevirisi(
    ozet: 'A ruined Hellenistic castle perched in the rural hills of Silifke.',
    hikaye: 'Dating back to the Hellenistic period, Mancınık Castle stands on rugged ground in the Silifke hinterland, illustrating the dense ancient defensive network of Rough Cilicia.',
  ),
  'hancerkale': MekanCevirisi(
    ozet: 'An ancient watchtower locally called a castle in Ovacık village, Silifke.',
    hikaye: 'Situated south of the mosque in Ovacık village, Hançerkale is known locally as a castle but functioned in antiquity as a rural stone watchtower.',
  ),
  'sinekkale': MekanCevirisi(
    ozet: 'A well-preserved Roman–Byzantine rural estate (villa rustica) in Silifke.',
    hikaye: 'Sinekkale preserves the stone architecture of a large Roman–Byzantine villa rustica, reflecting agricultural wealth and rural architecture in Rough Cilicia.',
  ),
  'tokmar-kalesi': MekanCevirisi(
    ozet: 'A medieval coastal fortress perched on a sheer cliff overlooking the Mediterranean near Akdere.',
    hikaye: 'Reached off the Silifke–Aydıncık coastal highway, Tokmar Castle crowns a rocky headland shielded by steep cliffs on its southern side, commanding sweeping views over the sea.',
  ),
  'akkum-kulesi': MekanCevirisi(
    ozet: 'A Hellenistic-period stone watchtower near Narlıkuyu in Silifke.',
    hikaye: 'Part of the coastal defensive system of Rough Cilicia, Akkum Tower survives from the Hellenistic era with carefully fitted masonry blocks.',
  ),
  'boyan-kulesi': MekanCevirisi(
    ozet:
        'A surviving Hellenistic watchtower in the Narlıkuyu area of Silifke.',
    hikaye: 'Dating to the Hellenistic period, Boyan Tower formed part of the network of watchtowers guarding the approaches between the Narlıkuyu shore and the Olbian hills.',
  ),
  'korasion': MekanCevirisi(
    ozet: 'Ruins of the ancient Roman and Byzantine port town of Korasion at Susanoğlu.',
    hikaye: 'Situated along the Mediterranean shore at Susanoğlu in Silifke, ancient Korasion preserves fortifications, cisterns and church remains from Roman and Byzantine times.',
  ),
  'haci-pasa-saat-kulesi': MekanCevirisi(
    ozet: 'The historic Hacı Paşa Clock Tower in the coastal town of Taşucu, Silifke.',
    hikaye: 'Standing in Taşucu, Silifke, Hacı Paşa Clock Tower is a recognized local heritage landmark of the coastal district.',
  ),
  'friedrich-barbarossa-aniti': MekanCevirisi(
    ozet: 'A stone memorial marking the Silifke crossing where Emperor Frederick Barbarossa drowned in 1190.',
    hikaye: 'Set near the Göksu River (historic Saleph) in Silifke, this monument commemorates Holy Roman Emperor Frederick I Barbarossa, who drowned here during the Third Crusade in June 1190.',
  ),
  'kibris-sehitligi-silifke': MekanCevirisi(
    ozet: 'A memorial cemetery and forest in Silifke dedicated to the fallen of the 1974 Cyprus operation.',
    hikaye: 'Situated west of the D.715 road linking Silifke to Gülnar, this memorial forest and monument honour the soldiers who lost their lives during the 1974 Cyprus Peace Operation.',
  ),
  'goksu-deltasi': MekanCevirisi(
    ozet: 'A Ramsar-protected wetland and the second-largest delta on Türkiye\'s Mediterranean coast.',
    hikaye: 'Formed where the Göksu River meets the Mediterranean at Silifke, the delta is Türkiye\'s second-largest Mediterranean delta after Çukurova and has been protected as a Ramsar wetland since 1994.',
  ),
  'alahan-manastiri': MekanCevirisi(
    ozet: 'A 5th-century stone monastery overlooking the Göksu Valley near Mut, on the UNESCO Tentative List.',
    hikaye: 'Perched on a high mountain terrace above the Göksu Valley in Mut, Alahan Monastery is celebrated for its masterly stone reliefs, basilica remains and dramatic setting, ranking among Anatolia\'s finest early Christian monuments.',
  ),
  'mut-kalesi': MekanCevirisi(
    ozet: 'A historic cut-stone castle in central Mut shaped prominently during the Karamanid era.',
    hikaye: 'Standing in the heart of Mut, the castle features dressed-stone foundations and fortified walls whose most prominent historical chapter belongs to the Karamanid Beylik.',
  ),
  'laal-pasa-camii': MekanCevirisi(
    ozet: 'A 15th-century Karamanid mosque in Mut commissioned under Sultan Ibrahim Bey II by Laal Paşa.',
    hikaye: 'One of Mut\'s principal historic mosques, Laal Paşa Mosque was built during the Karamanid period on the orders of Ibrahim Bey II and bears the name of his trusted statesman and tutor Laal Paşa.',
  ),
  'tashan-mut': MekanCevirisi(
    ozet: 'An 18th-century Ottoman inn south of Mut Castle, today lively as a local women\'s market.',
    hikaye: 'Built between 1723 and 1725 by Ottoman governor Hacı Sunullah Paşa just south of Mut Castle, Taşhan has been restored and now serves as a vibrant local market.',
  ),
  'yerkopru-selalesi-mut': MekanCevirisi(
    ozet: 'A protected natural monument waterfall cascading from a natural travertine bridge in Mut.',
    hikaye: 'Designated a Natural Monument in 2011, Yerköprü Waterfall lies deep in the Göksu Valley of Mut, where turquoise waters tumble over a natural rock bridge framed by steep canyon walls.',
  ),
  'kravga-koprusu': MekanCevirisi(
    ozet: 'A historic stone bridge near Kravga (Gravga) in rural Mut.',
    hikaye: 'Also known as Gravga Bridge, this historic masonry crossing survives in the rural valley landscape of Mut.',
  ),
  'kilise-tepe-hoyugu': MekanCevirisi(
    ozet: 'A key Bronze Age to Byzantine archaeological mound near Kışla village in the Göksu Valley.',
    hikaye: 'Rising about 20 km southeast of Mut near Kışla village, Kilise Tepe Mound has yielded vital archaeological evidence on the Bronze Age, Iron Age and Byzantine history of the Göksu corridor.',
  ),
  'balabolu': MekanCevirisi(
    ozet: 'The hilltop ruins of Balabolu (ancient Adrassus) west of Yalnızcabağ in Mut.',
    hikaye: 'Set about 5 km west of Yalnızcabağ village off the Mut–Ermenek road, Balabolu preserves the ruins of ancient Adrassus, including rock-cut tombs and church remains.',
  ),
  'claudiopolis': MekanCevirisi(
    ozet: 'Ancient Claudiopolis (Ninica), the Roman colony underlying modern Mut in the Göksu Valley.',
    hikaye: 'Founded as a colony of Roman Emperor Claudius, Claudiopolis (also called Ninica) stood alongside Seleucia as one of the leading cities watered by the Calycadnus (Göksu) River.',
  ),
  'dalisandos': MekanCevirisi(
    ozet: 'Ancient Dalisandos in Isauria, located near Yeşilyurt village north of Mut.',
    hikaye: 'Known from classical sources as an Isaurian settlement, Dalisandos is placed near the village of Yeşilyurt (formerly Sınabiç), about 6 km north of modern Mut.',
  ),
  'meydancik-kalesi': MekanCevirisi(
    ozet: 'An ancient hilltop stronghold in Gülnar known in Hittite records as Kirshu.',
    hikaye: 'Known originally by its Hittite name Kirshu and later as Beydili Kale in Ottoman times, Meydancık Castle preserves important Luwian, Hittite and Persian-era archaeological remains in Gülnar.',
  ),
  'aynaligol-gilindire-magarasi': MekanCevirisi(
    ozet: 'A spectacular 555-metre coastal cave near Aydıncık containing a crystal-clear Ice Age subterranean lake.',
    hikaye: 'Discovered by chance by a shepherd 7.5 km southeast of Aydıncık, Gilindire (Mirror Lake) Cave stretches 555 metres to a depth of –46 metres, culminating in an atmospheric underground lake framed by stalactites and stalagmites.',
  ),
  'kelenderis': MekanCevirisi(
    ozet: 'The ancient Cilician port city of Kelenderis along the waterfront of modern Aydıncık.',
    hikaye: 'An influential ancient harbour of Rough Cilicia located in modern Aydıncık, Kelenderis has been under systematic excavation since 1987, uncovering Roman and Byzantine urban remains.',
  ),
  'dortayak-aydincik': MekanCevirisi(
    ozet: 'A pyramid-roofed Roman mausoleum rising on four sturdy stone piers near Aydıncık.',
    hikaye: 'Recorded in 1812 by British naval captain Francis Beaufort during his survey of the coast, Dörtayak is a Roman-period monumental tomb or cenotaph named after its four thick supporting piers.',
  ),
  'aydincik-tabiat-parki': MekanCevirisi(
    ozet: 'A coastal pine-forested nature park in Aydıncık, also known as İncekum Nature Park.',
    hikaye: 'Known locally as İncekum Nature Park, Aydıncık Nature Park protects coastal pine woodland and quiet Mediterranean coves.',
  ),
  'cukurpinar-magarasi': MekanCevirisi(
    ozet: 'Do not enter, danger to life: a 1,196-metre-deep sinkhole that only equipped cavers can descend.',
    hikaye: 'On the Taşeli Plateau about 40 km north of Anamur, this 1,196-metre sinkhole is among Türkiye\'s deepest caves. Cavers from Boğaziçi University explored it between 1989 and 1992. Only equipped cavers can descend.',
    kapaliNedeni: 'A steep, deep sinkhole: only trained, equipped cavers working in a team can enter. In 2001 a flash flood killed a caver in the neighbouring Peynirlikönü sinkhole. Stay away from the opening and do not go in.',
  ),
  'dagpazari-kilisesi': MekanCevirisi(
    ozet: 'A 5th-century church in the mountains of Mut, from the ancient city of Coropissus.',
    hikaye: 'A 5th-century church in the mountains of Mut, from the ancient city of Coropissus. The church of a city on the old road from Karaman down to Silifke was built in 476 to mark the emperor Zeno\'s return to the throne. The west front of the three-aisled basilica has fallen; the apse, part of the walls and capitals with acanthus leaves still stand. There are rock-cut tombs in the valley to the south.',
  ),
  'omac-gaziantep': MekanCevirisi(
    ozet: 'A restaurant in a courtyard mansion cooking Antep recipes left by four women of one family.',
    hikaye: 'A restaurant in a courtyard mansion cooking Antep recipes left by four women of one family. The recipes come from the family\'s great-grandmother Ayşe, grandmothers Emire and Fitnat, and mother Zeynep. The cheese, clarified butter, pomegranate molasses and pepper paste are made on the family\'s own farm. It serves breakfast and lunch and is closed in the evening.',
  ),
  'katmerci-abdo-usta': MekanCevirisi(
    ozet: 'The shop of an Antep family that has rolled out katmer for four generations, since 1926.',
    hikaye: 'The shop of an Antep family that has rolled out katmer for four generations, since 1926. Katmer is eaten in the morning in Antep, and a bride and groom\'s first morning begins with it too. The dough is thrown and stretched on marble until it is almost transparent, filled with clotted cream, pistachios and sugar, folded and put in the stone oven. A glass of milk goes with it.',
  ),
  'sakip-usta': MekanCevirisi(
    ozet: 'A restaurant opened by Sakıp Çadır in 1972 and known for its beyran and trotter soup.',
    hikaye: 'A restaurant opened by Sakıp Çadır in 1972 and known for its beyran and trotter soup. Beyran is a hot, spicy soup made by pouring boiling broth and garlic over long-cooked lamb and rice; in Antep it is eaten early in the morning. Sakıp Usta died in 2019. His sons İbrahim and Ahmet Çadır keep the restaurant going with his recipes.',
  ),
  'kerebicci-hayri-usta': MekanCevirisi(
    ozet: 'A dessert shop that has made Mersin\'s foam-topped kerebiç since 1961.',
    hikaye: 'A dessert shop that has made Mersin\'s foam-topped kerebiç since 1961. Kerebiç is semolina dough filled with walnuts or pistachios and baked. The snow-white foam on top is not egg: soapwort root is boiled for hours and its water is whipped with sugar. In the 1940s families of Arab origin in Mersin sold it from handcarts during Ramadan; today it has protected geographical status.',
  ),
  'bedii-usta-tarsus': MekanCevirisi(
    ozet: 'A kebab house cooking Tarsus kebab, which has protected geographical status, over a wood fire.',
    hikaye: 'A kebab house cooking Tarsus kebab, which has protected geographical status, over a wood fire. Tarsus kebab uses beef and lamb together, kneaded with onion, garlic and spices and rested for hours. It received geographical status in 2020, and only kebab made in Tarsus can carry the name. Warm hummus and turnip juice go well with it.',
  ),
  'kiremithane-mersin': MekanCevirisi(
    ozet: 'A restaurant keeping up Mersin\'s port-city table in an old stone building.',
    hikaye: 'A restaurant keeping up Mersin\'s port-city table in an old stone building. In the 19th century Mersin was a port where Levantine, Greek, Arab and Turkish merchants met. Kiremithane\'s menu likewise sets Lebanese, French and Mediterranean cooking side by side. Fish kibbeh (kıbbe samke) is a dish of the eastern Mediterranean coast found in few places in Türkiye.',
  ),
  'peynirlikonu-magarasi': MekanCevirisi(
    ozet: 'Do not enter, danger to life: Türkiye\'s deepest known cave at 1,429 metres. A caver died here in 2001.',
    hikaye: 'At 1,429 metres this sinkhole on the Taşeli Plateau is Türkiye\'s deepest known cave. A flash flood killed a caver here in 2001. Only equipped cavers can descend.',
    kapaliNedeni: 'A steep, deep sinkhole: only trained, equipped cavers working in a team can enter. In August 2001 a flash flood killed a caver more than a thousand metres down. Stay away from the opening and do not go in.',
  ),
  'softa-kalesi': MekanCevirisi(
    ozet: 'A dramatic coastal fortress perched above ancient Sycae in Bozyazı.',
    hikaye: 'Rising steeply above the Mediterranean near Tekmen in Bozyazı, Softa Castle overlooks the site of ancient Sycae and guarded coastal shipping and roads.',
  ),
  'yelbiz-kalesi': MekanCevirisi(
    ozet: 'A hilltop fortress ruin perched at 600 metres amid forested slopes northeast of Bozyazı.',
    hikaye: 'Accessed via a wooded road heading west from Tekedüzü village, Yelbiz Castle occupies a 600-metre ridge overlooking Bozyazı and the surrounding coastal valleys.',
  ),
  'mamure-kalesi': MekanCevirisi(
    ozet: 'One of Türkiye\'s best-preserved medieval coastal castles, stretching along the Anamur seafront.',
    hikaye: 'Standing right beside the Mediterranean near Bozdoğan in Anamur, Mamure Castle ranks among the largest and best-preserved medieval fortifications in Türkiye, complete with outer walls, moat and an inner mosque.',
  ),
  'anemurium': MekanCevirisi(
    ozet: 'An expansive Roman and early Byzantine port city at Türkiye\'s southernmost tip near Anamur.',
    hikaye: 'Sprawling along the sea at Cape Anamur, ancient Anemurium preserves city walls, baths, an odeon, early churches, mosaics and a vast necropolis of over 350 vaulted tombs.',
  ),
  'anamur-muzesi': MekanCevirisi(
    ozet: 'Anamur\'s archaeology and ethnography museum housing finds from Anemurium and western Cilicia.',
    hikaye: 'Established in Anamur, the museum holds archaeological artefacts from Anemurium and neighbouring sites alongside regional ethnographic exhibits.',
    kapaliNedeni: 'Listed as temporarily closed on Google Maps and turkiyemuseums.com (30 December 2026).',
  ),
  'anamur-deniz-feneri': MekanCevirisi(
    ozet: 'A coastal lighthouse marking Cape Anamur, the southernmost point of the Anatolian peninsula.',
    hikaye: 'Standing on the dramatic headland near ancient Anemurium, Anamur Lighthouse guides Mediterranean vessels from the southernmost tip of Anatolia.',
  ),
  'alakopru': MekanCevirisi(
    ozet: 'A surviving historic stone bridge spanning the Dragon River in Anamur.',
    hikaye: 'Built during the Karamanid era and still standing across the Dragon Stream near Akine in Anamur, Alaköprü is a landmark medieval masonry bridge.',
  ),
  'aziz-pavlus-su-kuyusu': MekanCevirisi(
    ozet: 'A historic courtyard well in old Tarsus traditionally attributed to the Apostle St. Paul.',
    hikaye: 'Set in the courtyard of a restored house in the historic Kızılmurat quarter of Tarsus, the well is traditionally associated with the home of St. Paul of Tarsus and is open to visitors as an archaeological site.',
  ),
  'alaeddin-camii-silifke': MekanCevirisi(
    ozet: 'A historic Silifke mosque dating back to the reign of Seljuk Sultan Alâeddin Keykubat I.',
    hikaye: 'Also known as the Central Mosque, Alâeddin Mosque stands in Pazarkaşı Mahallesi in Silifke and traces its origins to the 13th-century reign of Anatolian Seljuk Sultan Alâeddin Keykubat I.',
  ),
  'afrodisias-tisan': MekanCevirisi(
    ozet: 'An ancient Cilician port city near Cape Tisan known for its surviving Byzantine floor mosaics.',
    hikaye: 'Lying near Cape Tisan in Yeşilovacık, Silifke, Aphrodisias of Cilicia (distinct from Aphrodisias in Caria) preserves ancient harbour walls, church ruins and colourful Byzantine floor mosaics.',
  ),
  'yesemek-tas-ocagi': MekanCevirisi(
    ozet: 'A Hittite-era open-air quarry and sculpture workshop on the UNESCO World Heritage Tentative List.',
    hikaye: 'Lying roughly 22 km southeast of İslahiye, Yesemek operated from the 14th to the 8th century BC as the largest known ancient quarry and sculpture workshop in the Near East. Hundreds of unfinished basalt sphinxes, portal lions and Mountain God reliefs remain scattered across the hillside in successive stages of carving. It was added to the UNESCO Tentative List in 2012.',
    ucret: 'Free (muze.gov.tr, December 2026).',
  ),
  'islam-bilim-tarihi-muzesi-gaziantep': MekanCevirisi(
    ozet: 'An interactive museum displaying 103 replicas of scientific instruments attributed to 54 Islamic scholars.',
    hikaye: 'Established by Şahinbey Municipality in a historic school building, the museum traces the history of science across astronomy, medicine, chemistry, physics, geography and navigation through 103 replicas and interactive stations.',
    ucret: 'Free (Google Maps / Gezimanya, December 2026).',
  ),
  'araban-kalesi': MekanCevirisi(
    ozet: 'Ruins of a historic castle crowning a mound overlooking the town and plain of Araban.',
    hikaye: 'Rising above the district centre of Araban in northeastern Gaziantep, this historic castle mound once commanded views across the surrounding agricultural plain and ancient trade corridors.',
  ),
  'mekki-kutnu': MekanCevirisi(
    ozet: 'The traditional kutnu weaving workshop of Living Human Treasure Abdülkadir Mekki inside historic Yeni Han.',
    hikaye: 'Holding the Ministry of Culture and Tourism\'s Living Human Treasure title, fourth-generation weaver Abdülkadir Mekki has kept Gaziantep\'s historic kutnu textile craft alive inside Yeni Han for over half a century.',
  ),
  'yemenici-hayri-usta': MekanCevirisi(
    ozet: 'The traditional leather yemeni workshop of Living Human Treasure Mehmet Orhan Çakıroğlu.',
    hikaye: 'Recognized as a Living Human Treasure by the Ministry of Culture and Tourism in 2021, fourth-generation master Mehmet Orhan Çakıroğlu carries on a family tradition spanning over 110 years. Yemenis crafted by the workshop have been worn in international films including Troy, Harry Potter and 300.',
  ),
  'orkide-pastanesi': MekanCevirisi(
    ozet: 'A heritage Gaziantep patisserie run by the fourth generation of the Özgüler family, operating as Orkide since 1965.',
    hikaye: 'Tracing its family confectionery roots to 1885 in local press reports and operating under the Orkide name since 1965 according to its official site, this central Gazi Muhtar Paşa shop is known for its katmer and ice cream. Only the central branch is included under MOLA\'s rule for franchised local brands.',
  ),
};
