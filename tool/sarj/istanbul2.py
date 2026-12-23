"""İkinci tur: Nominatim'in bulamadıklarını Overpass'ta ad deseniyle arar."""
import json, os, time, urllib.parse, urllib.request

OVERPASS = 'https://overpass-api.de/api/interpreter'
IST = '(40.80,27.95,41.60,29.95)'
ARAMALAR = {
 'besiktas-dilek-sabanci': ('Dilek Saban', ''),
 'beykoz-gumussuyu': ('G[üu]m[üu][şs]suyu', '(41.10,29.05,41.16,29.12)'),
 'buyukcekmece-tepecik': ('Tepecik', '(40.99,28.50,41.06,28.62)'),
 'buyukcekmece-sahil-zabita': ('Zab[ıi]ta', '(40.99,28.50,41.06,28.62)'),
 'esenler-dortyol-camii': ('D[öo]rtyol', '(41.02,28.85,41.07,28.91)'),
 'esenler-mehmet-emin-sarac': ('Sara[çc]', '(41.02,28.85,41.08,28.91)'),
 'silivri-kale-park': ('Kale ?Park', '(41.04,28.20,41.11,28.30)'),
 'sancaktepe-kiz-aihl': ('[İI]mam Hatip|A[İI]HL', '(40.97,29.19,41.03,29.27)'),
 'sancaktepe-samandira': ('Samand[ıi]ra', '(40.96,29.20,41.00,29.26)'),
 'sancaktepe-semerkant': ('Semerkant', '(40.96,29.19,41.03,29.27)'),
 'sariyer-ayazaga-meydan': ('Ayaza[ğg]a', '(41.10,28.97,41.14,29.03)'),
 'silivri-corlu-duragi': ('[ÇC]orlu', '(41.04,28.20,41.11,28.30)'),
 'silivri-degirmen-duragi': ('De[ğg]irmen', '(41.04,28.20,41.11,28.30)'),
 'silivri-gumusyaka': ('Cahit Arf|Zab[ıi]ta', '(41.02,27.98,41.08,28.08)'),
 'silivri-kiptas-1': ('K[İI]PTA[ŞS]|Kipta[şs]', '(41.04,28.20,41.11,28.30)'),
 'silivri-kultur-salonlari': ('K[üu]lt[üu]r', '(41.04,28.20,41.11,28.30)'),
 'silivri-sahil': ('Mustafa O[ğg]uzhan|Sahil', '(41.04,28.20,41.11,28.30)'),
 'silivri-selimpasa': ('Atat[üu]rk', '(41.03,28.33,41.08,28.40)'),
 'silivri-seykom': ('Seykom|SEYKOM', '(41.04,28.20,41.11,28.30)'),
 'sultanbeyli-engelsiz-yasam': ('Engelsiz', '(40.94,29.23,41.00,29.30)'),
 'tuzla-aydintepe-muhtarlik': ('Ayd[ıi]ntepe', '(40.83,29.27,40.88,29.34)'),
 'umraniye-asude': ('Niyazi Mert|Asude', '(40.99,29.07,41.06,29.17)'),
 'uskudar-cengelkoy': ('[ÇC]engelk[öo]y', '(41.04,29.04,41.07,29.07)'),
 'bagcilar-feyzullah-kiyiklar': ('K[ıi]y[ıi]klar', '(41.01,28.80,41.06,28.87)'),
 'beyoglu-ozgem': ('[ÖO]ZGEM|[ÖO]zgem|Karaba[şs] Mektebi', '(41.02,28.97,41.04,28.99)'),
 'esenyurt-nazim-hikmet': ('Naz[ıi]m Hikmet', '(40.99,28.62,41.06,28.72)'),
 'kagithane-m7': ('Ka[ğg][ıi]thane', '(41.07,28.96,41.09,28.99)'),
 'kartal-yakacik-kultur': ('Yakac[ıi]k', '(40.90,29.20,40.94,29.25)'),
 'iga-havalimani': ('Terminal|İstanbul Havalimanı', '(41.24,28.70,41.29,28.78)'),
 'm1-istasyonlar': ('.', '(40.97,28.80,41.06,28.96)'),
}


def sor(desen, bbox):
    bbox = bbox or IST
    if desen == '.':
        q = f'[out:json][timeout:90];nwr["railway"="station"]{bbox};out center tags;'
    else:
        q = f'[out:json][timeout:90];nwr["name"~"{desen}"]{bbox};out center tags 60;'
    veri = urllib.parse.urlencode({'data': q}).encode()
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(OVERPASS, data=veri, headers={'User-Agent': 'MOLA-veri/1.0'}), timeout=120) as y:
                return json.load(y)['elements']
        except Exception as h:
            print('tekrar', h); time.sleep(20)
    return []


def main():
    cikti = os.path.join(os.path.dirname(__file__), 'aday')
    os.makedirs(cikti, exist_ok=True)
    sonuc = {}
    for k, (desen, bbox) in ARAMALAR.items():
        el = sor(desen, bbox)
        sonuc[k] = [{
            'id': f"{e['type'][0]}{e['id']}", 'ad': e.get('tags', {}).get('name'),
            'tur': {t: v for t, v in e.get('tags', {}).items() if t in ('amenity', 'leisure', 'highway', 'railway', 'station', 'public_transport', 'office', 'building', 'shop', 'historic', 'tourism', 'aeroway', 'subway', 'line', 'network', 'operator')},
            'konum': [e.get('lat') or e.get('center', {}).get('lat'), e.get('lon') or e.get('center', {}).get('lon')],
        } for e in el]
        print(k, len(el)); time.sleep(4)
    json.dump(sonuc, open(os.path.join(cikti, 'istanbul2.json'), 'w'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
