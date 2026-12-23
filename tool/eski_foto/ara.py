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
    'topkapi-sarayi': ['Topkapi Palace Photochrom', 'Seraglio Point Constantinople 1890', 'Topkapi Palace Sebah Joaillier', 'Topkapi Palace Abdullah Freres', 'Gate of Salutation Topkapi 19th century', 'Ancien serail Constantinople photographie'],
    'kapalicarsi': ['Grand Bazaar Constantinople Photochrom', 'Grand Bazaar Sebah Joaillier', 'Grand Bazaar Abdullah Freres', 'Grand Bazar Stamboul', 'Bazar Constantinople 1880', 'Covered bazaar Constantinople'],
    'misir-carsisi': ['Egyptian Bazaar Constantinople', 'Egyptian Bazaar Sebah', 'Spice Bazaar Istanbul 19th century', 'Bazar egyptien Stamboul', 'Yeni Cami bazaar Constantinople 1890'],
    'gaziantep-kalesi': ['Aintab citadel', 'Aintab castle photograph', 'Ayntab castle', 'Aintab 1900', 'Aintab American Mission', 'Antep kalesi'],
}

# Commons kategorileri: içindeki dosyalar da aday olarak taranır.
KATEGORILER = {
    'topkapi-sarayi': ['Category:Topkapı Palace in the 19th century', 'Category:Topkapı Palace in the 1900s'],
    'kapalicarsi': ['Category:Grand Bazaar, Istanbul in the 19th century', 'Category:Grand Bazaar, Istanbul in the 1900s', 'Category:Grand Bazaar, Istanbul in the 1910s'],
    'misir-carsisi': ['Category:Spice Bazaar in the 19th century', 'Category:Spice Bazaar in the 1900s'],
    'gaziantep-kalesi': ['Category:Gaziantep Castle', 'Category:History of Gaziantep', 'Category:Gaziantep in the 1900s', 'Category:Gaziantep in the 1910s'],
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
        istekler = [
            {'generator': 'search', 'gsrsearch': a, 'gsrnamespace': 6, 'gsrlimit': 40}
            for a in aramalar
        ] + [
            {'generator': 'categorymembers', 'gcmtitle': k, 'gcmtype': 'file', 'gcmlimit': 100}
            for k in KATEGORILER.get(yer, [])
        ]
        for a in istekler:
            try:
                d = iste({
                    'action': 'query', **a, 'prop': 'imageinfo',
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
        adaylar = adaylar[:12]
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
