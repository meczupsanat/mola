"""Tek seferlik araştırmalar: Zeugma çevresindeki OSM arkeoloji kayıtları ve
Hrant Dink Vakfı haritasının veri adresleri. Çıktı yalnız okumak içindir."""
import json, os, re, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti')
os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'MOLA-veri/1.0'}


def al(url, veri=None):
    for _ in range(3):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, data=veri, headers=UA), timeout=120) as y:
                return y.read()
        except Exception as h:
            print('hata', url[:100], h); time.sleep(10)
    return b''


q = ('[out:json][timeout:90];('
     'nwr["historic"](37.00,37.80,37.12,37.95);'
     'nwr["archaeological_site"](37.00,37.80,37.12,37.95);'
     'nwr["name"~"[Tt]ümülüs|[Nn]ekropol|Zeugma|Belkıs"](36.95,37.70,37.20,38.00););out center tags;')
r = al('https://overpass-api.de/api/interpreter', urllib.parse.urlencode({'data': q}).encode())
open(os.path.join(CIKTI, 'zeugma_osm.json'), 'wb').write(r)

KOK = 'https://turkiyekulturvarliklari.hrantdink.org'
ana = al(KOK + '/').decode('utf-8', 'replace')
open(os.path.join(CIKTI, 'hd_ana.html'), 'w').write(ana)
betikler = re.findall(r'<script[^>]+src="([^"]+)"', ana)
bulgular = []
for b in betikler:
    url = b if b.startswith('http') else KOK + '/' + b.lstrip('/')
    t = al(url).decode('utf-8', 'replace')
    if 'app.js' in url:
        open(os.path.join(CIKTI, 'hd_app.js'), 'w').write(t)
    for m in re.finditer(r'["\']([^"\']*(?:api|json|geojson|ajax|marker|veri|data)[^"\']*)["\']', t, re.I):
        s = m.group(1)
        if len(s) < 160 and ('/' in s or '.' in s):
            bulgular.append((url, s))
for m in re.finditer(r'["\']([^"\']*(?:api|json|geojson|ajax|marker)[^"\']*)["\']', ana, re.I):
    bulgular.append(('ana', m.group(1)))
open(os.path.join(CIKTI, 'hd_adresler.txt'), 'w').write('\n'.join(f'{a}\t{b}' for a, b in dict.fromkeys(bulgular)))
print('betik', len(betikler), 'bulgu', len(bulgular))
