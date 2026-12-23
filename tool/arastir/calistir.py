"""Tek seferlik araştırma: Hrant Dink Vakfı Kültür Varlıkları Haritası'nda
MOLA'da karşılığı olmayan yerlerin ayrıntı sayfalarını okur (aday_idler.txt).
Yalnız eksik yer tespiti için; uygulamaya kopyalanmaz."""
import html, json, os, re, time, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti')
os.makedirs(CIKTI, exist_ok=True)
KOK = 'https://turkiyekulturvarliklari.hrantdink.org'
idler = open(os.path.join(os.path.dirname(__file__), 'aday_idler.txt')).read().split()
sonuc = {}
for i in idler:
    for _ in range(3):
        try:
            istek = urllib.request.Request(f'{KOK}/m/poi-view/{i}', headers={'User-Agent': 'MOLA-veri/1.0', 'X-Requested-With': 'XMLHttpRequest'})
            with urllib.request.urlopen(istek, timeout=60) as y:
                t = y.read().decode('utf-8', 'replace')
            break
        except Exception as h:
            print('hata', i, h); t = ''; time.sleep(5)
    t = re.sub(r'<script[\s\S]*?</script>|<style[\s\S]*?</style>', ' ', t)
    t = html.unescape(re.sub(r'<[^>]+>', '\n', t))
    t = re.sub(r'\n\s*\n+', '\n', t).strip()
    sonuc[i] = t[:6000]
    time.sleep(0.8)
json.dump(sonuc, open(os.path.join(CIKTI, 'hd_ayrinti.json'), 'w'), ensure_ascii=False, indent=0)
print(len(sonuc))
