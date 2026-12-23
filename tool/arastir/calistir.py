"""Tek seferlik araştırma: Devlet Tiyatroları genel programının veri
kaynağını bulmak (Müslüm'ün 23 Aralık 2026 izniyle)."""
import os, re, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'Mozilla/5.0 (MOLA-gosteriler/1.0)'}
def al(u):
    with urllib.request.urlopen(urllib.request.Request(u, headers=UA), timeout=60) as y:
        return y.read().decode('utf-8', 'replace')
KOK = 'https://www.devtiyatro.gov.tr'
out = []
for b in ['6f402b57f9fbe511', 'ebc1202ea18c6463']:
    j = al(f'{KOK}/_next/static/chunks/{b}.js')
    for kel in ['/api/v1', 'program-schedule', '/program/schedule', 'NEXT_PUBLIC', 'baseURL', 'kultur.gov.tr']:
        for m in re.finditer(re.escape(kel), j):
            out.append(f'== {b} {kel}: ' + j[max(0, m.start()-300):m.end()+300])
open(os.path.join(CIKTI, 'dt_kesit.txt'), 'w').write('\n\n'.join(out))
# olası uç noktaları dene
for u in ['https://devtiyatro-api.dev.kultur.gov.tr/api/v1/program/schedule',
          'https://devtiyatro-api.kultur.gov.tr/api/v1/program/schedule',
          KOK + '/api/v1/program/schedule']:
    try:
        t = al(u); open(os.path.join(CIKTI, 'dene_' + re.sub(r'\W+', '_', u)[-60:] + '.txt'), 'w').write(t[:200000]); print('tamam', u, len(t))
    except Exception as e:
        print('hata', u, e)
