"""Yerler için Wikimedia Commons'ta telif süresi dolmuş eski fotoğraf adayları.

Her yer için arama yapar; yalnız Commons'un telifsiz (Copyrighted=False ya da
lisansı "Public domain") işaretlediği ve tarihi 1930 ya da öncesi olan
dosyaları tutar. Küçük önizlemeleri ve bilgileri tool/eski_foto/ham'a yazar.
"""

import json
import os
import re
import time
import urllib.parse
import urllib.request

API = 'https://commons.wikimedia.org/w/api.php'
UA = 'MOLA-eski-foto/1.0 (https://github.com/meczupsanat/mola)'
CIKTI = os.path.join(os.path.dirname(__file__), 'ham')

# Yer kimliği: Commons aramaları (İngilizce adlar ve dönem fotoğrafçıları).
YERLER = {
    'sultanahmet-camii': ['Sultan Ahmed Mosque Photochrom', 'Mosque of Sultan Ahmed Constantinople 1890', 'Blue Mosque Constantinople 1900', 'Mosquee bleue Constantinople', 'Sultan Ahmet Camii 1900'],
    'topkapi-sarayi': ['Topkapi Palace Photochrom', 'Seraglio Point Constantinople 1890', 'Topkapi Palace 1880 photograph', 'Gate of Felicity Topkapi old', 'Bab-i Humayun Constantinople'],
    'kapalicarsi': ['Grand Bazaar Constantinople Photochrom', 'Grand Bazaar Constantinople interior 1890', 'Le grand bazar Constantinople', 'Covered bazaar Constantinople', 'Bazaar Stamboul 1900'],
    'misir-carsisi': ['Egyptian Bazaar Constantinople', 'Spice Bazaar Constantinople 1900', 'Bazar egyptien Stamboul', 'Misir Carsisi 1900'],
    'gaziantep-kalesi': ['Aintab citadel', 'Ayntab castle', 'Aintab 1900 photograph', 'Gaziantep Kalesi eski fotograf', 'Aintab Syria old photograph'],
    'buyukcekmece-koprusu': ['Buyuk Tchekmedje bridge', 'Buyukcekmece bridge old photograph', 'Kanuni Sultan Suleyman Bridge Buyukcekmece'],
}

TELIFSIZ = re.compile(r'public domain|pd-|cc0|no restrictions', re.I)


def iste(params):
    url = API + '?' + urllib.parse.urlencode({**params, 'format': 'json'})
    req = urllib.request.Request(url, headers={'User-Agent': UA})
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)


def temiz(html):
    return re.sub(r'\s+', ' ', re.sub(r'<[^>]+>', '', html or '')).strip()


def yil(m):
    for alan in ('DateTimeOriginal', 'DateTime'):
        t = temiz(m.get(alan, {}).get('value', ''))
        y = re.findall(r'1[89]\d\d', t)
        if y:
            return min(int(x) for x in y), t
    return None, ''


def main():
    os.makedirs(CIKTI, exist_ok=True)
    sonuc = {}
    for yer, aramalar in YERLER.items():
        gorulen, adaylar = set(), []
        for a in aramalar:
            try:
                d = iste({
                    'action': 'query', 'generator': 'search', 'gsrsearch': a,
                    'gsrnamespace': 6, 'gsrlimit': 40, 'prop': 'imageinfo',
                    'iiprop': 'url|size|extmetadata', 'iiurlwidth': 900,
                })
            except Exception as e:  # noqa: BLE001
                print('hata', yer, a, e)
                continue
            for s in (d.get('query', {}).get('pages', {}) or {}).values():
                ad = s.get('title', '')
                if ad in gorulen or not ad.lower().endswith(('.jpg', '.jpeg', '.png', '.tif', '.tiff')):
                    continue
                gorulen.add(ad)
                ii = (s.get('imageinfo') or [{}])[0]
                m = ii.get('extmetadata', {})
                lisans = temiz(m.get('LicenseShortName', {}).get('value', ''))
                telifli = temiz(m.get('Copyrighted', {}).get('value', ''))
                y, tarih = yil(m)
                if not (telifli == 'False' or TELIFSIZ.search(lisans)):
                    continue
                if y is None or y > 1930:
                    continue
                adaylar.append({
                    'dosya': ad,
                    'sayfa': ii.get('descriptionurl'),
                    'onizleme': ii.get('thumburl'),
                    'genislik': ii.get('width'), 'yukseklik': ii.get('height'),
                    'lisans': lisans, 'telifli': telifli, 'yil': y, 'tarih': tarih,
                    'yazar': temiz(m.get('Artist', {}).get('value', ''))[:200],
                    'aciklama': temiz(m.get('ImageDescription', {}).get('value', ''))[:400],
                    'kaynak': temiz(m.get('Credit', {}).get('value', ''))[:200],
                })
            time.sleep(1)
        adaylar.sort(key=lambda a: ('LCCN' not in a['dosya'], 'Sebah' not in a['dosya'] and 'Abdullah' not in a['dosya']))
        adaylar = adaylar[:8]
        os.makedirs(os.path.join(CIKTI, yer), exist_ok=True)
        for i, a in enumerate(adaylar):
            if not a['onizleme']:
                continue
            yol = os.path.join(CIKTI, yer, f'{i}.jpg')
            try:
                req = urllib.request.Request(a['onizleme'], headers={'User-Agent': UA})
                with urllib.request.urlopen(req, timeout=60) as r, open(yol, 'wb') as f:
                    f.write(r.read())
                a['yerel'] = f'{yer}/{i}.jpg'
            except Exception as e:  # noqa: BLE001
                print('indirme hatası', yer, i, e)
            time.sleep(0.5)
        sonuc[yer] = adaylar
        print(yer, len(adaylar))
    with open(os.path.join(CIKTI, 'adaylar.json'), 'w', encoding='utf-8') as f:
        json.dump(sonuc, f, ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
