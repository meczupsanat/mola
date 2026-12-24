"""Tek seferlik araştırma (24 Aralık 2026): İstanbul'da konumu bulunamayan
akülü sandalye şarj noktaları için adresteki sokak ve yer adlarını
OpenStreetMap'te (Overpass) arar. Sokaklar geometrisiyle gelir; nokta
sokağın ortasına ya da tarif edilen yere elle konur (Müslüm, 24 Aralık:
"verilen adrese göre ortalama yerleştir")."""
import json, os, time, urllib.parse, urllib.request

SUNUCULAR = ['https://overpass-api.de/api/interpreter',
             'https://overpass.kumi.systems/api/interpreter',
             'https://overpass.private.coffee/api/interpreter']
# kimlik: (sokak deseni, yer deseni, kutu güney,batı,kuzey,doğu)
ARAMALAR = {
 'besiktas-dilek-sabanci': ('', 'Dilek Saban|Sabanc[ıi] Park', '(41.06,28.99,41.10,29.04)'),
 'beykoz-gumussuyu': ('Kelle [İI]brahim', 'G[üu]m[üu][şs]suyu', '(41.08,29.03,41.18,29.15)'),
 'buyukcekmece-sahil-zabita': ('Kordonboyu', 'Zab[ıi]ta', '(40.99,28.50,41.06,28.62)'),
 'buyukcekmece-tepecik': ('Atat[üu]rk 2', 'Tepecik', '(40.99,28.50,41.08,28.62)'),
 'esenler-mehmet-emin-sarac': ('K[ıi][şs]la', 'Sara[çc]|Millet Bah', '(41.02,28.85,41.08,28.91)'),
 'silivri-kale-park': ('', 'Kale|Kale ?Park', '(41.06,28.23,41.08,28.26)'),
 'sancaktepe-samandira': ('Osmangazi', 'Samand[ıi]ra', '(40.96,29.20,41.01,29.27)'),
 'sancaktepe-semerkant': ('Merkez', 'Semerkant', '(40.96,29.19,41.03,29.27)'),
 'sariyer-ayazaga-meydan': ('Dereboyu', 'Meydan', '(41.10,28.98,41.13,29.03)'),
 'silivri-corlu-duragi': ('Yunus Dirik', '', '(41.04,28.20,41.11,28.30)'),
 'silivri-degirmen-duragi': ('Akg[üu]n Silivrili', '', '(41.04,28.20,41.11,28.30)'),
 'silivri-gumusyaka': ('Cahit Arf', 'Zab[ıi]ta', '(41.02,27.98,41.08,28.10)'),
 'silivri-kiptas-2': ('Abd[üu]lhalik Renda|Renda', '', '(41.04,28.20,41.11,28.30)'),
 'silivri-kultur-salonlari': ('Ba[şs]komutan', 'K[üu]lt[üu]r', '(41.04,28.20,41.11,28.30)'),
 'silivri-sahil': ('Mustafa O[ğg]uzhan', '', '(41.04,28.20,41.11,28.30)'),
 'silivri-selimpasa': ('Lojmanlar', 'Atat[üu]rk', '(41.03,28.33,41.08,28.40)'),
 'silivri-seykom': ('7035', 'Seykom|SEYKOM', '(41.04,28.20,41.11,28.30)'),
 'sultanbeyli-engelsiz-yasam': ('Cabir', 'Engelsiz', '(40.94,29.23,41.00,29.30)'),
 'tuzla-aydintepe-muhtarlik': ('100\\\\.? ?Y[ıi]l', 'Ayd[ıi]ntepe', '(40.83,29.27,40.89,29.34)'),
 'umraniye-asude': ('', 'Niyazi Mert|Asude', '(40.99,29.07,41.06,29.17)'),
 'bagcilar-feyzullah-kiyiklar': ('Ahmet Yesevi', 'K[ıi]y[ıi]klar', '(41.01,28.80,41.07,28.87)'),
 'beyoglu-ozgem': ('Karaba[şs] Mektebi', '[ÖO]ZGEM|[ÖO]zgem', '(41.02,28.97,41.04,28.99)'),
 'esenyurt-nazim-hikmet': ('Do[ğg]an Arasl[ıi]', 'Naz[ıi]m Hikmet', '(40.99,28.62,41.06,28.72)'),
 'kartal-yakacik-kultur': ('', 'Yakac[ıi]k', '(40.90,29.20,40.94,29.25)'),
}


def sor(q):
    veri = urllib.parse.urlencode({'data': q}).encode()
    for i in range(4):
        url = SUNUCULAR[i % len(SUNUCULAR)]
        try:
            istek = urllib.request.Request(url, data=veri, headers={'User-Agent': 'MOLA-veri/1.0'})
            with urllib.request.urlopen(istek, timeout=70) as y:
                return json.load(y)['elements']
        except Exception as h:
            print('tekrar', url, h, flush=True); time.sleep(5)
    return None


def main():
    cikti = os.path.join(os.path.dirname(__file__), 'cikti')
    os.makedirs(cikti, exist_ok=True)
    sonuc = {}
    for k, (sokak, yer, kutu) in ARAMALAR.items():
        parca = []
        if sokak:
            parca.append(f'way["highway"]["name"~"{sokak}"]{kutu};out geom tags;')
        if yer:
            parca.append(f'nwr["name"~"{yer}"]{kutu};out center tags 40;')
        el = sor('[out:json][timeout:55];' + ''.join(parca))
        r = {'hata': el is None, 'sokak': [], 'yer': []}
        for e in el or []:
            t = e.get('tags', {})
            if e['type'] == 'way' and 'geometry' in e and 'highway' in t:
                r['sokak'].append({'id': f"w{e['id']}", 'ad': t.get('name'),
                                   'geom': [[p['lat'], p['lon']] for p in e['geometry']]})
            else:
                r['yer'].append({'id': f"{e['type'][0]}{e['id']}", 'ad': t.get('name'),
                                 'tur': {a: v for a, v in t.items() if a in ('amenity', 'leisure', 'highway', 'building', 'office', 'shop', 'tourism', 'historic', 'public_transport')},
                                 'konum': [e.get('lat') or e.get('center', {}).get('lat'), e.get('lon') or e.get('center', {}).get('lon')]})
        sonuc[k] = r
        print(k, 'hata' if r['hata'] else '', len(r['sokak']), len(r['yer']), flush=True)
        json.dump(sonuc, open(os.path.join(cikti, 'sarj3.json'), 'w'), ensure_ascii=False, indent=1)
        time.sleep(2)


if __name__ == '__main__':
    main()
