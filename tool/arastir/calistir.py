"""Tek seferlik araştırma: Devlet Tiyatroları genel programının veri
kaynağını bulmak (Müslüm'ün 23 Aralık 2026 izniyle)."""
import os, re, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'Mozilla/5.0 (MOLA-gosteriler/1.0)'}
def al(u):
    with urllib.request.urlopen(urllib.request.Request(u, headers=UA), timeout=60) as y:
        return y.read().decode('utf-8', 'replace')
KOK = 'https://www.devtiyatro.gov.tr'
h = al(KOK + '/genel-program')
open(os.path.join(CIKTI, 'genel-program.html'), 'w').write(h)
betikler = sorted(set(re.findall(r'(?:src|href)="(/[^"]+\.js)"', h)))
print('betik', len(betikler))
bulgu = []
for b in betikler:
    try:
        j = al(KOK + b)
    except Exception as e:
        print('hata', b, e); continue
    for m in re.finditer(r'https?://[a-z0-9.-]*kultur\.gov\.tr[^"\'`\s]*|["\'`](/api/[^"\'`]+)["\'`]|["\'`]([a-z/-]*(?:program|takvim|schedule|event|seans|play)[a-z/-]*)["\'`]', j, re.I):
        bulgu.append(b + ' :: ' + m.group(0)[:200])
open(os.path.join(CIKTI, 'dt_bulgu.txt'), 'w').write('\n'.join(sorted(set(bulgu))))
print(len(bulgu))
