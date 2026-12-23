"""Vikiveri kaydı olmayan yerler için aday kimlikleri toplar.

Her yer için iki yoldan aday arar: yerin konumuna 400 metre içindeki, fotoğrafı
(P18) olan Vikiveri kayıtları ve yerin adıyla yapılan Vikiveri araması. Sonuç
yalnız elle gözden geçirmek içindir; uygulamaya kendiliğinden girmez.
İşletmeler (yeme-içme) aranmaz.
"""

import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request

KOK = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CIKTI = os.path.join(KOK, 'tool', 'vikiveri', 'aday')
UA = 'MOLA-vikiveri-aday/1.0 (github.com/meczupsanat/mola)'
DOSYALAR = sys.argv[1:] or ['lib/veri/ornek_mekanlar.dart', 'lib/veri/mekanlar/gaziantep.dart']
ISLETME = {'molaNoktasi'}

YER = re.compile(
    r"Mekan\(\s*id: '([^']+)',\s*ad:\s*'((?:[^'\\]|\\.)*)',\s*tur: MekanTuru\.(\w+),\s*"
    r"konum: LatLng\(([-\d.]+),\s*([-\d.]+)\)")


def getir(adres, deneme=4):
    for i in range(deneme):
        try:
            istek = urllib.request.Request(adres, headers={'User-Agent': UA, 'Accept': 'application/json'})
            with urllib.request.urlopen(istek, timeout=60) as y:
                return json.loads(y.read().decode('utf-8'))
        except Exception as e:  # noqa: BLE001
            print('  hata', e, adres[:120])
            time.sleep(4 * (i + 1))
    return None


def yakindakiler(enlem, boylam):
    sorgu = f'''
SELECT ?q ?ad ?adEn ?resim ?mesafe WHERE {{
  SERVICE wikibase:around {{
    ?q wdt:P625 ?k .
    bd:serviceParam wikibase:center "Point({boylam} {enlem})"^^geo:wktLiteral .
    bd:serviceParam wikibase:radius "0.4" .
    bd:serviceParam wikibase:distance ?mesafe .
  }}
  ?q wdt:P18 ?resim .
  OPTIONAL {{ ?q rdfs:label ?ad FILTER(lang(?ad) = "tr") }}
  OPTIONAL {{ ?q rdfs:label ?adEn FILTER(lang(?adEn) = "en") }}
}} ORDER BY ?mesafe LIMIT 8'''
    j = getir('https://query.wikidata.org/sparql?format=json&query=' + urllib.parse.quote(sorgu))
    if not j:
        return []
    out = []
    for b in j['results']['bindings']:
        out.append({
            'q': b['q']['value'].rsplit('/', 1)[-1],
            'ad': b.get('ad', {}).get('value'),
            'adEn': b.get('adEn', {}).get('value'),
            'resim': urllib.parse.unquote(b['resim']['value'].rsplit('/', 1)[-1]),
            'm': round(float(b['mesafe']['value']) * 1000),
        })
    return out


def adla(ad):
    temiz = re.sub(r'\s*\(.*?\)', '', ad.replace("\\'", "'")).strip()
    j = getir('https://www.wikidata.org/w/api.php?' + urllib.parse.urlencode({
        'action': 'wbsearchentities', 'search': temiz, 'language': 'tr',
        'uselang': 'tr', 'type': 'item', 'limit': 5, 'format': 'json'}))
    if not j:
        return []
    return [{'q': s['id'], 'ad': s.get('label'), 'aciklama': s.get('description')}
            for s in j.get('search', [])]


def main():
    vv = open(os.path.join(KOK, 'lib/veri/mekan_vikiveri.dart'), encoding='utf-8').read()
    vv += open(os.path.join(KOK, 'lib/veri/mekanlar/osm_vikiveri.dart'), encoding='utf-8').read()
    os.makedirs(CIKTI, exist_ok=True)
    sonuc = []
    for f in DOSYALAR:
        metin = open(os.path.join(KOK, f), encoding='utf-8').read()
        for m in YER.finditer(metin):
            kimlik, ad, tur, en, boy = m.groups()
            if f"'{kimlik}'" in vv or tur in ISLETME:
                continue
            print(kimlik)
            sonuc.append({
                'id': kimlik, 'ad': ad.replace("\\'", "'"), 'tur': tur,
                'konum': [float(en), float(boy)],
                'yakin': yakindakiler(en, boy),
                'adla': adla(ad),
            })
            time.sleep(1.5)
    with open(os.path.join(CIKTI, 'adaylar.json'), 'w', encoding='utf-8') as y:
        json.dump(sonuc, y, ensure_ascii=False, indent=1)
    print(len(sonuc), 'yer')


if __name__ == '__main__':
    main()
