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
    'ayasofya': ['Hagia Sophia Sebah Joaillier', 'Hagia Sophia Abdullah Freres', 'Hagia Sophia 1890'],
    'sultanahmet-camii': ['Sultan Ahmed Mosque Sebah', 'Sultan Ahmed Mosque Abdullah Freres', 'Blue Mosque 1890 photograph'],
    'suleymaniye-camii': ['Suleymaniye Mosque Abdullah Freres', 'Suleymaniye Sebah Joaillier', 'Suleymaniye 1890'],
    'topkapi-sarayi': ['Topkapi Palace Abdullah Freres', 'Topkapi Palace 1890 photograph', 'Seraglio Point photograph 1880'],
    'kapalicarsi': ['Grand Bazaar Constantinople photograph', 'Grand Bazaar Istanbul Sebah', 'Grand Bazaar Abdullah Freres'],
    'osm-w23236783': ['Galata Tower Abdullah Freres', 'Galata Tower 1890 photograph', 'Galata Tower Sebah'],
    'yerebatan-sarnici': ['Basilica Cistern photograph 19th century', 'Yerebatan Sebah'],
    'binbirdirek-sarnici': ['Binbirdirek cistern old photograph', 'Cistern of Philoxenos photograph'],
    'misir-carsisi': ['Spice Bazaar Istanbul old photograph', 'Egyptian Bazaar Constantinople'],
    'yeni-cami': ['Yeni Cami Abdullah Freres', 'New Mosque Constantinople 1890', 'Yeni Valide Mosque Sebah'],
    'sultanahmet-meydani': ['Hippodrome Constantinople photograph 1880', 'Hippodrome Istanbul Abdullah Freres'],
    'osm-r7318154': ['Rumeli Hisari Abdullah Freres', 'Rumelihisari 1890 photograph'],
    'osm-w24826707': ['Dolmabahce Palace Abdullah Freres', 'Dolmabahce Sebah Joaillier'],
    'osm-w61736367': ['Beylerbeyi Palace Abdullah Freres', 'Beylerbeyi Palace 1890'],
    'buyukcekmece-koprusu': ['Buyukcekmece bridge old photograph', 'Buyukcekmece Abdullah Freres'],
    'gaziantep-kalesi': ['Aintab castle old photograph', 'Gaziantep castle 1900'],
    'kucuk-ayasofya': ['Little Hagia Sophia old photograph', 'Kucuk Ayasofya Abdullah Freres'],
    'rustem-pasa-camii': ['Rustem Pasha Mosque old photograph'],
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
                    'gsrnamespace': 6, 'gsrlimit': 12, 'prop': 'imageinfo',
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
