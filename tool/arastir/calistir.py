"""Tek seferlik araştırma: aday yerlerin (adaylar.json) 150 m çevresindeki
OpenStreetMap ibadet yerleri ve tarihî kayıtları."""
import json, os, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti')
os.makedirs(CIKTI, exist_ok=True)
adaylar = json.load(open(os.path.join(os.path.dirname(__file__), 'adaylar.json')))
sonuc = {}
for a in adaylar:
    q = (f'[out:json][timeout:60];(nwr["amenity"="place_of_worship"](around:180,{a["la"]},{a["lo"]});'
         f'nwr["historic"](around:180,{a["la"]},{a["lo"]});nwr["amenity"="grave_yard"](around:180,{a["la"]},{a["lo"]});'
         f'nwr["landuse"="cemetery"](around:180,{a["la"]},{a["lo"]}););out center tags;')
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request('https://overpass-api.de/api/interpreter', data=urllib.parse.urlencode({'data': q}).encode(), headers={'User-Agent': 'MOLA-veri/1.0'}), timeout=90) as y:
                el = json.load(y)['elements']; break
        except Exception as h:
            print('tekrar', h); el = []; time.sleep(15)
    sonuc[a['id']] = [{'id': f"{e['type'][0]}{e['id']}", 'tags': e.get('tags', {}),
                       'konum': [e.get('lat') or e.get('center', {}).get('lat'), e.get('lon') or e.get('center', {}).get('lon')]} for e in el]
    print(a['id'], len(el)); time.sleep(3)
json.dump(sonuc, open(os.path.join(CIKTI, 'osm_cevre.json'), 'w'), ensure_ascii=False, indent=0)
