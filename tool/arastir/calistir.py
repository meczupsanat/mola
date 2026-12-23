"""Tek seferlik araştırmalar (23 Aralık 2026):
1) Hz. Yuşa ve Pir Sefa Türbesi'nin konumu (Gaziantep, Boyacı Sokak) OpenStreetMap'ten.
2) Devlet Tiyatroları genel programının veri kaynağı (Müslüm'ün izniyle)."""
import json, os, re, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131 Safari/537.36'}
def al(u, data=None):
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(u, data=data, headers=UA), timeout=90) as y:
                return y.read().decode('utf-8', 'replace')
        except Exception as e:
            print('tekrar', u[:90], e); time.sleep(10)
    return ''
q = ('[out:json][timeout:60];(nwr["name"~"Yuşa|Yusa|Pir ?Sefa|Pirsefa",i](37.03,37.33,37.10,37.43);'
     'way["name"~"Boyacı",i]["highway"](37.03,37.33,37.10,37.43);'
     'nwr["historic"="tomb"](37.055,37.37,37.075,37.395););out center tags;')
t = al('https://overpass-api.de/api/interpreter', urllib.parse.urlencode({'data': q}).encode())
open(os.path.join(CIKTI, 'yusa_osm.json'), 'w').write(t)
KOK = 'https://www.devtiyatro.gov.tr'
h = al(KOK + '/genel-program')
print('html', len(h))
betikler = sorted(set(re.findall(r'/_next/static/chunks/[A-Za-z0-9_.-]+\.js', h)))
print('betik', len(betikler))
out = []
for b in betikler:
    j = al(KOK + b)
    for kel in ['/api/v1', 'program-schedule', '/program/schedule', 'NEXT_PUBLIC', 'baseURL', 'kultur.gov.tr']:
        for m in re.finditer(re.escape(kel), j):
            out.append(f'== {b} {kel}: ' + j[max(0, m.start()-300):m.end()+300])
    time.sleep(1)
open(os.path.join(CIKTI, 'dt_kesit.txt'), 'w').write('\n\n'.join(out) or 'bos')
print('kesit', len(out))
