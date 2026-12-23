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


def bolgedekiler():
    """Gaziantep şehir kutusundaki, fotoğraflı ve koordinatlı bütün kayıtlar (tek sorgu)."""
    sorgu = '''
SELECT ?q ?ad ?adEn ?k ?resim WHERE {
  SERVICE wikibase:box {
    ?q wdt:P625 ?k .
    bd:serviceParam wikibase:cornerSouthWest "Point(37.25 36.98)"^^geo:wktLiteral .
    bd:serviceParam wikibase:cornerNorthEast "Point(37.50 37.15)"^^geo:wktLiteral .
  }
  ?q wdt:P18 ?resim .
  OPTIONAL { ?q rdfs:label ?ad FILTER(lang(?ad) = "tr") }
  OPTIONAL { ?q rdfs:label ?adEn FILTER(lang(?adEn) = "en") }
}'''
    j = getir('https://query.wikidata.org/sparql?format=json&query=' + urllib.parse.quote(sorgu))
    out = []
    for b in (j or {}).get('results', {}).get('bindings', []):
        m = re.match(r'Point\(([-\d.]+) ([-\d.]+)\)', b['k']['value'])
        if not m:
            continue
        out.append({
            'q': b['q']['value'].rsplit('/', 1)[-1],
            'ad': b.get('ad', {}).get('value'),
            'adEn': b.get('adEn', {}).get('value'),
            'konum': [float(m.group(2)), float(m.group(1))],
            'resim': urllib.parse.unquote(b['resim']['value'].rsplit('/', 1)[-1]),
        })
    return out


def kayitlar(kimlikler):
    """Kimliklerin fotoğraf ve koordinat bilgisi."""
    out = {}
    kimlikler = list(kimlikler)
    for i in range(0, len(kimlikler), 40):
        j = getir('https://www.wikidata.org/w/api.php?' + urllib.parse.urlencode({
            'action': 'wbgetentities', 'ids': '|'.join(kimlikler[i:i + 40]),
            'props': 'claims|labels', 'languages': 'tr|en', 'format': 'json'}))
        for q, e in (j or {}).get('entities', {}).items():
            c = e.get('claims', {})
            resim = c.get('P18', [{}])[0].get('mainsnak', {}).get('datavalue', {}).get('value')
            k = c.get('P625', [{}])[0].get('mainsnak', {}).get('datavalue', {}).get('value')
            out[q] = {'resim': resim, 'konum': [k['latitude'], k['longitude']] if k else None,
                      'ad': e.get('labels', {}).get('tr', {}).get('value')}
        time.sleep(1)
    return out


def main():
    vv = open(os.path.join(KOK, 'lib/veri/mekan_vikiveri.dart'), encoding='utf-8').read()
    vv += open(os.path.join(KOK, 'lib/veri/mekanlar/osm_vikiveri.dart'), encoding='utf-8').read()
    os.makedirs(CIKTI, exist_ok=True)
    yerler = []
    for f in DOSYALAR:
        metin = open(os.path.join(KOK, f), encoding='utf-8').read()
        for m in YER.finditer(metin):
            kimlik, ad, tur, en, boy = m.groups()
            if f"'{kimlik}'" in vv or tur in ISLETME:
                continue
            yerler.append({'id': kimlik, 'ad': ad.replace("\\'", "'"), 'tur': tur,
                           'konum': [float(en), float(boy)]})
    bolge = bolgedekiler()
    print('bölgede fotoğraflı kayıt', len(bolge))
    aday = set()
    for y in yerler:
        y['adla'] = adla(y['ad'])
        if not any(c.get('ad') for c in y['adla']):
            kisa = re.sub(r'\s*\(.*?\)', '', y['ad']).replace('Camii', 'Cami').strip()
            y['adla'] += adla(kisa + ', Gaziantep')
        aday.update(c['q'] for c in y['adla'])
        time.sleep(1)
    bilgi = kayitlar(aday)
    for y in yerler:
        for c in y['adla']:
            c.update(bilgi.get(c['q'], {}))
    with open(os.path.join(CIKTI, 'adaylar.json'), 'w', encoding='utf-8') as y:
        json.dump({'yerler': yerler, 'bolge': bolge}, y, ensure_ascii=False, indent=1)
    print(len(yerler), 'yer')


if __name__ == '__main__':
    main()
