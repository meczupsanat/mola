"""Tek seferlik araştırma (23 Aralık 2026): Devlet Tiyatroları sahneleri ve
BKM'nin OpenStreetMap konumları."""
import json, os, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'MOLA-arastirma/1.0 (github.com/meczupsanat/mola)'}
def al(u, data=None):
    for _ in range(3):
        try:
            with urllib.request.urlopen(urllib.request.Request(u, data=data, headers=UA), timeout=120) as y:
                return y.read().decode('utf-8', 'replace')
        except Exception as e:
            print('tekrar', u[:80], e); time.sleep(15)
    return ''
q = ('[out:json][timeout:100];(nwr["name"~"BKM|Beşiktaş Kültür Merkezi|Mecidiyeköy|Devlet Tiyatro|Cennet Kültür|Mustafa Saffet|Akşemsettin|İnal Aydınoğlu|Nurettin Topçu|Küçükçekmece Kültür",i](40.85,28.6,41.25,29.4););out center tags;')
t = ''
for kok in ['https://overpass-api.de/api/interpreter', 'https://overpass.kumi.systems/api/interpreter', 'https://overpass.private.coffee/api/interpreter']:
    t = al(kok, urllib.parse.urlencode({'data': q}).encode())
    if t.startswith('{'):
        break
open(os.path.join(CIKTI, 'sahne_osm.json'), 'w').write(t or '{}')
