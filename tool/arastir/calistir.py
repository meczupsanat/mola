"""Tek seferlik araştırma: Kahve Tabela açık veri dökümlerini indirir
(Müslüm'ün 23 Aralık 2026 izniyle)."""
import os, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti')
os.makedirs(CIKTI, exist_ok=True)
KOK = 'https://kahvetabela.com'
for yol in ['/dumps/README.md', '/dumps/index.json', '/dumps/heritage-lite-15824-bf62007b.csv']:
    try:
        istek = urllib.request.Request(KOK + yol, headers={'User-Agent': 'MOLA-veri/1.0'})
        with urllib.request.urlopen(istek, timeout=90) as y:
            veri = y.read()
        open(os.path.join(CIKTI, os.path.basename(yol)), 'wb').write(veri)
        print('tamam', yol, len(veri))
    except Exception as h:
        print('hata', yol, h)
