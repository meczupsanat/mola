"""Tek seferlik araştırma: Hrant Dink Vakfı Kültür Varlıkları Haritası'nın
yer listesini (haritanın kendi yüklediği veri) indirir. Yalnız eksik yer
tespiti için okunur; uygulamaya kopyalanmaz."""
import json, os, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti')
os.makedirs(CIKTI, exist_ok=True)
KOK = 'https://turkiyekulturvarliklari.hrantdink.org'


def post(yol, veri):
    istek = urllib.request.Request(KOK + yol, data=urllib.parse.urlencode(veri).encode(),
                                   headers={'User-Agent': 'MOLA-veri/1.0', 'X-Requested-With': 'XMLHttpRequest'})
    for _ in range(3):
        try:
            with urllib.request.urlopen(istek, timeout=180) as y:
                return y.read()
        except Exception as h:
            print('hata', h); time.sleep(10)
    return b''


for ad, sorgu in [('hepsi', ''), ('gaziantep', 'Gaziantep'), ('istanbul', 'İstanbul')]:
    r = post('/a/mapPois', {'query': sorgu, 'type': ''})
    open(os.path.join(CIKTI, f'hd_{ad}.json'), 'wb').write(r)
    try:
        print(ad, len(json.loads(r).get('features', [])))
    except Exception as h:
        print(ad, 'çözülemedi', len(r), r[:200])
    time.sleep(3)
