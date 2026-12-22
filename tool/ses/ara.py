"""Yer türlerine uygun kısa ortam sesleri için Wikimedia Commons adayları.

Yalnız kamu malı, CC0 ya da CC BY lisanslı ses dosyalarını tutar; dosyaları
ve bilgilerini tool/ses/ham'a yazar.
"""

import json
import os
import re
import time
import urllib.parse
import urllib.request

API = 'https://commons.wikimedia.org/w/api.php'
UA = 'MOLA-ses/1.0 (https://github.com/meczupsanat/mola)'
CIKTI = os.path.join(os.path.dirname(__file__), 'ham')

TURLER = {
    'sahil': ['seagulls waves sea ambience', 'Bosphorus ferry horn', 'seagull sound', 'sea waves sound'],
    'park': ['birdsong park ambience', 'birds singing morning', 'blackbird song'],
    'carsi': ['market ambience crowd', 'bazaar ambience', 'street market sounds'],
    'su': ['fountain water sound', 'water fountain ambience', 'stream water sound'],
    'kahve': ['coffee cups clinking cafe', 'tea glass spoon', 'cafe ambience'],
}

IZINLI = re.compile(r'public domain|cc0|^cc by(?!-nc)(-sa)? ?[0-9.]*$|^cc-by(-sa)?-[0-9.]+$', re.I)


def iste(params):
    url = API + '?' + urllib.parse.urlencode({**params, 'format': 'json'})
    req = urllib.request.Request(url, headers={'User-Agent': UA})
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)


def temiz(html):
    return re.sub(r'\s+', ' ', re.sub(r'<[^>]+>', '', html or '')).strip()


def main():
    os.makedirs(CIKTI, exist_ok=True)
    sonuc = {}
    for tur, aramalar in TURLER.items():
        gorulen, adaylar = set(), []
        for a in aramalar:
            try:
                d = iste({
                    'action': 'query', 'generator': 'search',
                    'gsrsearch': a + ' filetype:audio',
                    'gsrnamespace': 6, 'gsrlimit': 30, 'prop': 'imageinfo',
                    'iiprop': 'url|size|extmetadata|mediatype|duration',
                })
            except Exception as e:  # noqa: BLE001
                print('hata', tur, a, e)
                continue
            for s in (d.get('query', {}).get('pages', {}) or {}).values():
                ad = s.get('title', '')
                if ad in gorulen:
                    continue
                gorulen.add(ad)
                ii = (s.get('imageinfo') or [{}])[0]
                m = ii.get('extmetadata', {})
                lisans = temiz(m.get('LicenseShortName', {}).get('value', ''))
                sure = ii.get('duration') or 0
                if not IZINLI.search(lisans) or not (4 <= sure <= 600):
                    continue
                if (ii.get('size') or 0) > 15_000_000:
                    continue
                adaylar.append({
                    'dosya': ad, 'sayfa': ii.get('descriptionurl'),
                    'adres': ii.get('url'), 'sure': round(sure, 1),
                    'lisans': lisans,
                    'yazar': temiz(m.get('Artist', {}).get('value', ''))[:200],
                    'aciklama': temiz(m.get('ImageDescription', {}).get('value', ''))[:300],
                })
            time.sleep(1)
        adaylar.sort(key=lambda a: (not re.search('public domain|cc0', a['lisans'], re.I), a['sure']))
        adaylar = adaylar[:6]
        os.makedirs(os.path.join(CIKTI, tur), exist_ok=True)
        for i, a in enumerate(adaylar):
            uzanti = os.path.splitext(a['adres'])[1].lower() or '.ogg'
            yol = os.path.join(CIKTI, tur, f'{i}{uzanti}')
            try:
                req = urllib.request.Request(a['adres'], headers={'User-Agent': UA})
                with urllib.request.urlopen(req, timeout=120) as r, open(yol, 'wb') as f:
                    f.write(r.read())
                a['yerel'] = f'{tur}/{i}{uzanti}'
            except Exception as e:  # noqa: BLE001
                print('indirme hatası', tur, i, e)
            time.sleep(0.5)
        sonuc[tur] = adaylar
        print(tur, len(adaylar))
    with open(os.path.join(CIKTI, 'adaylar.json'), 'w', encoding='utf-8') as f:
        json.dump(sonuc, f, ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
