"""İstanbul akülü sandalye şarj noktaları: liste ve konum araması.

Liste Müslüm'ün derlediği ekran görüntülerinden elle yazıldı (23 Aralık 2026).
Her satır: kimlik, ilçe, ad, adres (kaynağın yazdığı), sorumlu kurum, alan
(acik/kapali), arama sözleri (sırayla denenir). Bu betik yalnız
OpenStreetMap (Nominatim) adaylarını toplar; seçim elle yapılır.
"""
import json, os, sys, time, urllib.parse, urllib.request

ISTASYONLAR = [
 ('besiktas-dilek-sabanci', 'Beşiktaş', 'Dilek Sabancı Parkı', 'Levent, Dilek Sabancı Parkı', 'Beşiktaş Belediyesi', 'acik', ['Dilek Sabancı Parkı']),
 ('beykoz-gumussuyu', 'Beykoz', 'Gümüşsuyu Restoran önü', 'Gümüşsuyu Mah. Kelle İbrahim Cad. No:34 önü', 'Beykoz Belediyesi', 'acik', ['Kelle İbrahim Caddesi, Beykoz', 'Gümüşsuyu, Beykoz']),
 ('buyukcekmece-ataturk-parki', 'Büyükçekmece', 'Büyük Atatürk Parkı', 'Mimaroba Mah. Büyük Atatürk Parkı', 'Büyükçekmece Belediyesi', 'acik', ['Büyük Atatürk Parkı, Büyükçekmece', 'Atatürk Parkı, Mimaroba']),
 ('buyukcekmece-kaymakamlik', 'Büyükçekmece', 'Merkez Kaymakamlık önü', 'Dizdariye Mah. Enverpaşa Cad. Kaymakamlık önü', 'Büyükçekmece Belediyesi', 'acik', ['Büyükçekmece Kaymakamlığı', 'Enverpaşa Caddesi, Büyükçekmece']),
 ('buyukcekmece-sahil-zabita', 'Büyükçekmece', 'Sahil Zabıta Noktası', 'Fatih Mah. Kordonboyu Cad., Büyükçekmece sahil', 'Büyükçekmece Belediyesi', 'acik', ['Kordonboyu Caddesi, Büyükçekmece']),
 ('buyukcekmece-tepecik', 'Büyükçekmece', 'Tepecik Meydan', 'Ulus Mah. Atatürk 2 Cad.', 'Büyükçekmece Belediyesi', 'acik', ['Tepecik Meydanı, Büyükçekmece', 'Atatürk 2 Caddesi, Büyükçekmece']),
 ('esenler-dortyol-camii', 'Esenler', 'Dörtyol Merkez Camii yanı', 'Menderes Mah. 301 Sok. No:8', 'Esenler Belediyesi', 'acik', ['Dörtyol Merkez Camii, Esenler', '301. Sokak, Menderes, Esenler']),
 ('esenler-mehmet-emin-sarac', 'Esenler', 'Mehmet Emin Saraç Camii bahçesi', '15 Temmuz Mah. Kışla Cad. Millet Bahçesi', 'Esenler Belediyesi', 'acik', ['Mehmet Emin Saraç Camii', 'Esenler Millet Bahçesi']),
 ('esenyurt-belediye', 'Esenyurt', 'Esenyurt Belediyesi ana bina', 'Zafer Mah. Doğan Araslı Blv. No:79', 'Esenyurt Belediyesi', 'acik', ['Esenyurt Belediyesi']),
 ('esenyurt-cumhuriyet-meydani', 'Esenyurt', 'Esenyurt Cumhuriyet Meydanı', 'Esenyurt Meydanı, Bağlarçeşme Mah.', 'Esenyurt Belediyesi', 'acik', ['Esenyurt Cumhuriyet Meydanı', 'Esenyurt Meydanı']),
 ('eyupsultan-camii-meydani', 'Eyüpsultan', 'Eyüpsultan Camii Meydanı', 'İslambey Mah. Kalenderhane Cd. No:42', 'Eyüpsultan Belediyesi', 'acik', ['Eyüp Sultan Meydanı', 'Eyüp Sultan Camii']),
 ('silivri-kale-park', 'Silivri', 'Kale Park', 'Silivri Kale Park, Fatih Mah.', 'Fatih Belediyesi', 'acik', ['Kale Park, Silivri', 'Silivri Kalesi']),
 ('gaziosmanpasa-kultur-sanat', 'Gaziosmanpaşa', 'Kültür ve Sanat Merkezi giriş alanı', 'Merkez Mah. Cumhuriyet Meydanı No:20/A', 'Gaziosmanpaşa Belediyesi', 'acik', ['Gaziosmanpaşa Kültür ve Sanat Merkezi', 'Cumhuriyet Meydanı, Gaziosmanpaşa']),
 ('kagithane-sultan-selim-camii', 'Kağıthane', 'Sultan Selim Merkez Camii önü', 'Sultan Selim Mh. Sultan Selim Cd.', 'Kağıthane Belediyesi', 'acik', ['Sultan Selim Camii, Kağıthane', 'Sultan Selim Caddesi, Kağıthane']),
 ('pendik-kaynarca-camii', 'Pendik', 'Kaynarca Merkez Camii köşesi', 'Çamçeşme, Marmara Cd. No:46', 'Pendik Belediyesi', 'acik', ['Kaynarca Merkez Camii, Pendik', 'Marmara Caddesi, Çamçeşme, Pendik']),
 ('pendik-mehmet-akif', 'Pendik', 'Mehmet Akif Ersoy Sanat Merkezi köşesi', 'Batı Mah. İsmet Paşa Cd. No:2', 'Pendik Belediyesi', 'acik', ['Mehmet Akif Ersoy, Pendik', 'İsmet Paşa Caddesi, Pendik']),
 ('pendik-kaymakamlik', 'Pendik', 'Pendik Kaymakamlığı girişi', 'Doğu Mah. İnce Sok. B Blok No:12', 'Pendik Belediyesi', 'acik', ['Pendik Kaymakamlığı']),
 ('pendik-millet-bahcesi', 'Pendik', 'Pendik Millet Bahçesi girişi', 'Fevzi Çakmak, D100 No:1', 'Pendik Belediyesi', 'acik', ['Pendik Millet Bahçesi']),
 ('sancaktepe-ihsan-sokak', 'Sancaktepe', 'İhsan Sokak durağı', 'Yenidoğan Mah. Atatürk Cad. İhsan Sokak durağı yanı', 'Sancaktepe Belediyesi', 'acik', ['İhsan Sokak, Sancaktepe']),
 ('sancaktepe-kaymakamlik', 'Sancaktepe', 'Kaymakamlık durağı', 'Sarıgazi Mah. Atatürk Cad. Kaymakamlık durağı yanı', 'Sancaktepe Belediyesi', 'acik', ['Sancaktepe Kaymakamlığı']),
 ('sancaktepe-kiz-aihl', 'Sancaktepe', 'Kız AİHL durağı', 'Abdurrahmangazi Mah. Ulus Cad. Kız Anadolu İmam Hatip Lisesi durağı yanı', 'Sancaktepe Belediyesi', 'acik', ['Sancaktepe Kız Anadolu İmam Hatip Lisesi', 'Ulus Caddesi, Abdurrahmangazi']),
 ('sancaktepe-samandira', 'Sancaktepe', 'Samandıra durağı', 'Eyüpsultan Mah. Osmangazi Cad. Samandıra durağı yanı', 'Sancaktepe Belediyesi', 'acik', ['Osmangazi Caddesi, Sancaktepe']),
 ('sancaktepe-semerkant', 'Sancaktepe', 'Semerkant durağı', 'Eyüpsultan Mah. Merkez Cad. Semerkant durağı yanı', 'Sancaktepe Belediyesi', 'acik', ['Semerkant, Sancaktepe']),
 ('sariyer-ayazaga-meydan', 'Sarıyer', 'Ayazağa Meydan Parkı', 'Ayazağa Dereboyu Cad. No:47', 'Sarıyer Belediyesi', 'acik', ['Ayazağa Meydan Parkı', 'Dereboyu Caddesi, Ayazağa']),
 ('sariyer-haydar-aliyev', 'Sarıyer', 'Haydar Aliyev Parkı', 'Kireçburnu Haydar Aliyev Cad. 48 B', 'Sarıyer Belediyesi', 'acik', ['Haydar Aliyev Parkı, Sarıyer']),
 ('silivri-corlu-duragi', 'Silivri', 'Çorlu durağı', 'Albay Yunus Dirik Cad. No:64, Yeni Mah. (taksi durağı yanı)', 'Silivri Belediyesi', 'acik', ['Albay Yunus Dirik Caddesi, Silivri']),
 ('silivri-degirmen-duragi', 'Silivri', 'Değirmen durağı', 'Akgün Silivrili Cad. No:5D, Alibey Mah.', 'Silivri Belediyesi', 'acik', ['Akgün Silivrili Caddesi, Silivri']),
 ('silivri-gumusyaka', 'Silivri', 'Gümüşyaka zabıta yanı', 'Cahit Arf Cad., Gümüşyaka (zabıta yanı)', 'Silivri Belediyesi', 'acik', ['Cahit Arf Caddesi, Silivri', 'Gümüşyaka, Silivri']),
 ('silivri-kiptas-1', 'Silivri', 'Kiptaş 1', 'Doktor Sadık Ahmet Cad. No:2AD, Yeni Mah.', 'Silivri Belediyesi', 'acik', ['Doktor Sadık Ahmet Caddesi, Silivri']),
 ('silivri-kiptas-2', 'Silivri', 'Kiptaş 2', 'Abdülhalik Renda Sok. No:66P, Yeni Mah.', 'Silivri Belediyesi', 'acik', ['Abdülhalik Renda Sokak, Silivri']),
 ('silivri-kultur-salonlari', 'Silivri', 'Kültür salonları yanı', 'Başkomutan Cad. No:18', 'Silivri Belediyesi', 'acik', ['Silivri Kültür Salonları', 'Başkomutan Caddesi, Silivri']),
 ('silivri-sahil', 'Silivri', 'Sahil 1. ve 2. etap', 'Mustafa Oğuzhan Sok., Piri Mehmet Paşa Mah. (zabıta kulübesi ve park yanı)', 'Silivri Belediyesi', 'acik', ['Mustafa Oğuzhan Sokak, Silivri']),
 ('silivri-selimpasa', 'Silivri', 'Selimpaşa Atatürk heykeli', 'Lojmanlar Sok., Selimpaşa Mah.', 'Silivri Belediyesi', 'acik', ['Lojmanlar Sokak, Selimpaşa', 'Selimpaşa, Silivri']),
 ('silivri-seykom', 'Silivri', 'Seykom Kafeterya', '7035 Sok. No:3, Yeni Mah.', 'Silivri Belediyesi', 'acik', ['Seykom, Silivri', '7035. Sokak, Silivri']),
 ('sultanbeyli-engelsiz-yasam', 'Sultanbeyli', 'Engelsiz Yaşam Merkezi önü', 'Adil Mah. Cabir Sok. No:21', 'Sultanbeyli Belediyesi', 'acik', ['Engelsiz Yaşam Merkezi, Sultanbeyli', 'Cabir Sokak, Sultanbeyli']),
 ('sultanbeyli-merkez-camii', 'Sultanbeyli', 'Sultanbeyli Merkez Camii önü', 'Mehmet Akif Mah. Fatih Cad. No:186', 'Sultanbeyli Belediyesi', 'acik', ['Sultanbeyli Merkez Camii']),
 ('sisli-baruthane', 'Şişli', 'Baruthane Caddesi akıllı yaya durağı', 'Duatepe Mah. Baruthane Cad. durağı', 'Şişli Belediyesi', 'acik', ['Baruthane Caddesi, Şişli']),
 ('sisli-kustepe', 'Şişli', 'Kuştepe Karkuyusu durağı', 'Kuştepe Mah. Mecidiyeköy Yolu Cad. Çetin Emeç Parkı önü', 'Şişli Belediyesi', 'acik', ['Çetin Emeç Parkı, Şişli', 'Karkuyusu, Şişli']),
 ('tuzla-aydintepe-muhtarlik', 'Tuzla', 'Aydıntepe Muhtarlığı', 'Aydıntepe Mah. 100 Yıl Cad. No:5/1', 'Tuzla Belediyesi', 'acik', ['Aydıntepe Muhtarlığı', '100. Yıl Caddesi, Aydıntepe, Tuzla']),
 ('tuzla-devlet-hastanesi', 'Tuzla', 'Devlet Hastanesi acil ve poliklinik girişleri', 'İçmeler Mah. Piri Reis Cad. No:74', 'İstanbul İl Sağlık Müdürlüğü', 'acik', ['Tuzla Devlet Hastanesi']),
 ('tuzla-selale-park', 'Tuzla', 'Şelale Park', 'Aydıntepe Mah. Aydınlı Yolu Cd. No:43', 'Tuzla Belediyesi', 'acik', ['Şelale Park, Tuzla', 'Şelale Parkı, Tuzla']),
 ('umraniye-asude', 'Ümraniye', 'Asude Engelsiz Yaşam Merkezi', 'Tantavi Mah. Ahmet Niyazi Mert Parkı içi', 'Ümraniye Belediyesi', 'acik', ['Ahmet Niyazi Mert Parkı', 'Asude Engelsiz Yaşam Merkezi']),
 ('uskudar-capitol', 'Üsküdar', 'Capitol AVM önü', 'Altunizade, Capitol AVM önü', 'Üsküdar Belediyesi', 'acik', ['Capitol AVM']),
 ('uskudar-cengelkoy', 'Üsküdar', 'Çengelköy merkez', 'Çengelköy merkez', 'Üsküdar Belediyesi', 'acik', ['Çengelköy Meydanı', 'Çengelköy, Üsküdar']),
 ('uskudar-mihrimah', 'Üsküdar', 'Mihrimah Sultan Camii önü', 'Mihrimah Sultan Camii önü', 'Üsküdar Belediyesi', 'acik', ['Mihrimah Sultan Camii, Üsküdar']),
 ('bagcilar-feyzullah-kiyiklar', 'Bağcılar', 'Feyzullah Kıyıklar Sarayı', 'Barbaros Mah. Hoca Ahmet Yesevi Cad. No:151', 'Bağcılar Belediyesi', 'kapali', ['Feyzullah Kıyıklar, Bağcılar', 'Hoca Ahmet Yesevi Caddesi, Bağcılar']),
 ('bagcilar-vefahane', 'Bağcılar', 'Vefahane Yaşam Merkezi', 'Sancaktepe Mah. 951. Sok. No:1', 'Bağcılar Belediyesi', 'kapali', ['Vefahane, Bağcılar', '951. Sokak, Bağcılar']),
 ('bakirkoy-florya-kampi', 'Bakırköy', 'Florya Engelliler Kampı', 'Üst giriş: Yeşilköy Mah. Halkalı Cad. No:65 (Çiroz halk pazarı arkası)', 'İstanbul Büyükşehir Belediyesi', 'kapali', ['Florya Engelliler Kampı', 'Halkalı Caddesi, Yeşilköy']),
 ('beyoglu-ozgem', 'Beyoğlu', 'Beyoğlu ÖZGEM', 'Hacı Mimi Mah. Karabaş Mektebi Sok. No:18, Tophane', 'Beyoğlu Belediyesi', 'kapali', ['Beyoğlu ÖZGEM', 'Karabaş Mektebi Sokak, Beyoğlu']),
 ('esenyurt-nazim-hikmet', 'Esenyurt', 'Nazım Hikmet Kültür Merkezi', 'Üçevler Mah. Doğan Araslı Blv. No:103', 'Esenyurt Belediyesi', 'kapali', ['Nazım Hikmet Kültür Merkezi, Esenyurt']),
 ('esenyurt-nene-hatun', 'Esenyurt', 'Nene Hatun Kültür Merkezi', 'Güzelyurt Mah. Yıldırım Beyazıt Cd. No:45', 'Esenyurt Belediyesi', 'kapali', ['Nene Hatun Kültür Merkezi, Esenyurt']),
 ('eyupsultan-kultur-sanat', 'Eyüpsultan', 'Eyüpsultan Kültür Sanat Merkezi', 'Merkez Mh. Silahtarağa Cd. No:18', 'Eyüpsultan Belediyesi', 'kapali', ['Eyüpsultan Kültür Sanat Merkezi', 'Silahtarağa Caddesi, Eyüpsultan']),
 ('eyupsultan-white-hill', 'Eyüpsultan', 'White Hill AVM', 'Karadolap Mh. Atatürk Blv. No:13', 'Eyüpsultan Belediyesi', 'kapali', ['White Hill AVM']),
 ('iga-havalimani', 'Arnavutköy', 'İstanbul Havalimanı terminali', 'Dış hatlar C4 kapısı yanı, M check-in adası (F kat), iç hatlar G4 kapısı karşısı', 'İGA', 'kapali', ['İstanbul Havalimanı Terminal']),
 ('kagithane-m7', 'Kağıthane', 'M7 Kağıthane metro yanı', 'Merkez Mh. Eyüp Sultan Cd. ve Mermerciler Sk. kesişimi', 'İBB Metro A.Ş.', 'kapali', ['Kağıthane metro', 'Mermerciler Sokak, Kağıthane']),
 ('kartal-belediye', 'Kartal', 'Kartal Belediyesi binası', 'Yukarı Mah. Belediye Cad. No:6', 'Kartal Belediyesi', 'kapali', ['Kartal Belediyesi']),
 ('kartal-yakacik-kultur', 'Kartal', 'Yakacık Kültür Merkezi', 'Yakacık Çarşı Mah. Çarşı Meydanı No:2 (muhtarlıklar girişi)', 'Kartal Belediyesi', 'kapali', ['Yakacık Kültür Merkezi', 'Yakacık Çarşı, Kartal']),
] + [
 (f'm1-{k}', ilce, f'M1 {ad} istasyonu', f'M1 Metro {ad} istasyonu', 'İBB Metro A.Ş.', 'kapali', [f'{ad} metro istasyonu', f'{ad}, M1'])
 for k, ad, ilce in [
  ('aksaray', 'Aksaray', 'Fatih'), ('atakoy', 'Ataköy-Şirinevler', 'Bakırköy'),
  ('bahcelievler', 'Bahçelievler', 'Bahçelievler'), ('bayrampasa', 'Bayrampaşa-Maltepe', 'Bayrampaşa'),
  ('davutpasa', 'Davutpaşa-YTÜ', 'Güngören'), ('emniyet', 'Emniyet-Fatih', 'Fatih'),
  ('esenler', 'Esenler', 'Esenler'), ('menderes', 'Menderes', 'Esenler'),
  ('merter', 'Merter Tekstil Merkezi', 'Güngören'), ('sagmalcilar', 'Sağmalcılar', 'Bayrampaşa'),
  ('terazidere', 'Terazidere', 'Esenler'), ('ulubatli', 'Ulubatlı', 'Fatih'),
  ('ucyuzlu', 'Üçyüzlü', 'Bağcılar'), ('yenibosna', 'Yenibosna', 'Bahçelievler'),
  ('zeytinburnu', 'Zeytinburnu', 'Zeytinburnu')]
]

NOMINATIM = 'https://nominatim.openstreetmap.org/search'


def ara(sorgu):
    q = urllib.parse.urlencode({'q': sorgu + ', İstanbul', 'format': 'jsonv2', 'limit': 5,
                                'countrycodes': 'tr', 'viewbox': '27.9,41.6,29.95,40.75', 'bounded': 1,
                                'accept-language': 'tr'})
    istek = urllib.request.Request(f'{NOMINATIM}?{q}', headers={'User-Agent': 'MOLA-veri/1.0 (github.com/meczupsanat/mola)'})
    for _ in range(3):
        try:
            with urllib.request.urlopen(istek, timeout=60) as y:
                return json.load(y)
        except Exception as h:
            print('tekrar', h); time.sleep(5)
    return []


def main():
    cikti = os.path.join(os.path.dirname(__file__), 'aday')
    os.makedirs(cikti, exist_ok=True)
    sonuc = {}
    for kimlik, *_x, sorgular in ISTASYONLAR:
        adaylar = []
        for s in sorgular:
            for r in ara(s):
                adaylar.append({'sorgu': s, 'ad': r.get('display_name'), 'sinif': f"{r.get('category')}/{r.get('type')}",
                                'konum': [float(r['lat']), float(r['lon'])], 'osm': f"{r.get('osm_type')}{r.get('osm_id')}"})
            time.sleep(1.2)
        sonuc[kimlik] = adaylar
        print(kimlik, len(adaylar))
    json.dump(sonuc, open(os.path.join(cikti, 'istanbul.json'), 'w'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
