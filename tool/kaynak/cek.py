"""Yer hikâyeleri için Vikipedi kaynak metinlerini toplar.

Her yerin Vikiveri kimliğinden Türkçe ve İngilizce Vikipedi maddelerini,
kimliği olmayan yerlerde ise Türkçe Vikipedi'de adıyla yapılan aramanın ilk
sonuçlarını alır. Metinler yalnız hikâye yazarken okunmak için kaynak/
klasörüne yazılır; uygulamaya girmez.
"""

import json
import os
import re
import time
import urllib.parse
import urllib.request

KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CIKTI = os.path.join(KOK, 'tool', 'kaynak', 'metin')
UA = 'MOLA-kaynak-toplama/1.0'
DOSYALAR = {
    'gaziantep': ['lib/veri/ornek_mekanlar.dart', 'lib/veri/mekanlar/gaziantep.dart'],
    'tarihi_yarimada': ['lib/veri/mekanlar/tarihi_yarimada.dart'],
    'istanbul_hatti': ['lib/veri/mekanlar/istanbul_hatti.dart'],
    'mersin': ['lib/veri/mekanlar/mersin.dart'],
    'osm': ['lib/veri/mekanlar/osm.dart'],
}


def getir(adres, deneme=4):
    for i in range(deneme):
        try:
            istek = urllib.request.Request(adres, headers={'User-Agent': UA})
            with urllib.request.urlopen(istek, timeout=60) as y:
                return json.loads(y.read().decode('utf-8'))
        except Exception as e:  # noqa: BLE001
            print('  hata', e, adres[:120])
            time.sleep(3 * (i + 1))
    return None


def yerler():
    sonuc = []
    for grup, dosyalar in DOSYALAR.items():
        for d in dosyalar:
            s = open(os.path.join(KOK, d), encoding='utf-8').read()
            for m in re.finditer(r"id: '([^']+)',\s*ad:\s*'((?:[^'\\]|\\.)*)'", s):
                sonuc.append((grup, m.group(1), m.group(2).replace("\\'", "'")))
    return sonuc


def kimlikler():
    k = {}
    for d in ['lib/veri/mekan_vikiveri.dart', 'lib/veri/mekanlar/osm_vikiveri.dart']:
        s = open(os.path.join(KOK, d), encoding='utf-8').read()
        for m in re.finditer(r"'([^']+)': '(Q\d+)'", s):
            k[m.group(1)] = m.group(2)
    return k


def baglantilar(qler):
    sonuc = {}
    qler = sorted(set(qler))
    for i in range(0, len(qler), 50):
        parca = '|'.join(qler[i:i + 50])
        v = getir('https://www.wikidata.org/w/api.php?action=wbgetentities&format=json'
                  '&props=sitelinks&sitefilter=trwiki|enwiki&ids=' + parca)
        for q, e in ((v or {}).get('entities') or {}).items():
            sl = e.get('sitelinks') or {}
            sonuc[q] = {s: sl[s]['title'] for s in ('trwiki', 'enwiki') if s in sl}
        time.sleep(0.5)
    return sonuc


def metin(dil, baslik):
    v = getir(f'https://{dil}.wikipedia.org/w/api.php?action=query&format=json&redirects=1'
              '&prop=extracts&explaintext=1&titles=' + urllib.parse.quote(baslik))
    for s in ((v or {}).get('query') or {}).get('pages', {}).values():
        return s.get('title'), s.get('extract')
    return None, None


def ara(ad):
    v = getir('https://tr.wikipedia.org/w/api.php?action=query&format=json&list=search'
              '&srlimit=3&srsearch=' + urllib.parse.quote(ad))
    return [h['title'] for h in ((v or {}).get('query') or {}).get('search', [])]


def main():
    os.makedirs(CIKTI, exist_ok=True)
    liste = yerler()
    k = kimlikler()
    sl = baglantilar([k[i] for _, i, _ in liste if i in k])
    print('yer', len(liste), 'kimlikli', sum(1 for _, i, _ in liste if i in k))
    for grup, i, ad in liste:
        kayit = {'grup': grup, 'id': i, 'ad': ad, 'vikiveri': k.get(i)}
        bag = sl.get(k.get(i), {}) if i in k else {}
        if 'trwiki' in bag:
            t, x = metin('tr', bag['trwiki'])
            kayit['tr'] = {'baslik': t, 'metin': x}
        elif grup != 'osm':
            adaylar = ara(ad)
            kayit['tr_adaylar'] = []
            for b in adaylar[:2]:
                t, x = metin('tr', b)
                kayit['tr_adaylar'].append({'baslik': t, 'metin': (x or '')[:20000]})
        if 'enwiki' in bag:
            t, x = metin('en', bag['enwiki'])
            kayit['en'] = {'baslik': t, 'metin': x}
        with open(os.path.join(CIKTI, grup + '__' + i + '.json'), 'w', encoding='utf-8') as f:
            json.dump(kayit, f, ensure_ascii=False, indent=1)
        print(grup, i, 'tr' in kayit, 'en' in kayit, len(kayit.get('tr_adaylar', [])))
        time.sleep(0.3)


if __name__ == '__main__':
    main()
