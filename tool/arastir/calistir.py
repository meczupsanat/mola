"""Tek seferlik araştırma: Devlet Tiyatroları genel programının veri
kaynağını bulmak (Müslüm'ün 23 Aralık 2026 izniyle)."""
import os, re, time, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131 Safari/537.36'}
def al(u):
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(u, headers=UA), timeout=60) as y:
                return y.read().decode('utf-8', 'replace')
        except Exception as e:
            print('tekrar', u, e); time.sleep(8)
    return ''
KOK = 'https://www.devtiyatro.gov.tr'
h = al(KOK + '/genel-program')
betikler = sorted(set(re.findall(r'(?:src|href)="(/_next/static/chunks/[^"]+\.js)"', h)))
out = []
for b in betikler:
    j = al(KOK + b)
    for kel in ['/api/v1', 'program-schedule', '/program/schedule', 'NEXT_PUBLIC', 'baseURL', 'kultur.gov.tr']:
        for m in re.finditer(re.escape(kel), j):
            out.append(f'== {b} {kel}: ' + j[max(0, m.start()-300):m.end()+300])
    time.sleep(1)
open(os.path.join(CIKTI, 'dt_kesit.txt'), 'w').write('\n\n'.join(out))
print('kesit', len(out))
