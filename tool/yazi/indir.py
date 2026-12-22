"""IBM Plex Sans ve IBM Plex Sans Arabic dosyalarını google/fonts deposundan indirir."""
import json
import os
import urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'ham')
UA = 'MOLA-yazi/1.0 (https://github.com/meczupsanat/mola)'


def al(url):
    req = urllib.request.Request(url, headers={'User-Agent': UA})
    with urllib.request.urlopen(req, timeout=120) as r:
        return r.read()


os.makedirs(CIKTI, exist_ok=True)
for klasor in ['ibmplexsans', 'ibmplexsansarabic']:
    liste = json.loads(al(f'https://api.github.com/repos/google/fonts/contents/ofl/{klasor}'))
    for d in liste:
        if d['type'] == 'file' and (d['name'].endswith('.ttf') or d['name'] == 'OFL.txt'):
            ad = d['name'] if d['name'] != 'OFL.txt' else f'OFL-{klasor}.txt'
            with open(os.path.join(CIKTI, ad), 'wb') as f:
                f.write(al(d['download_url']))
            print(ad)
