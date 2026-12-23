"""Müslüm'ün verdiği Gaziantep akülü sandalye şarj noktalarının (ve Hz. Yuşa
Türbesi'nin) tarif edilen yerlerini OpenStreetMap'te arar. Aday listesi
yazar; seçim elle yapılır."""
import json, os, time, urllib.parse, urllib.request

OVERPASS = 'https://overpass-api.de/api/interpreter'
CIKTI = os.path.join(os.path.dirname(__file__), 'aday')
# Gaziantep merkez ve İslahiye
MERKEZ = '(36.98,37.25,37.15,37.50)'
ISLAHIYE = '(36.95,36.55,37.10,36.72)'
ARAMALAR = {
    'demokrasi-meydani': (MERKEZ, r'Demokrasi'),
    'karatas-vakifbank': (MERKEZ, r'Vak[ıi]f ?bank'),
    'duztepe-yasam-hastanesi': (MERKEZ, r'Ya[şs]am'),
    'sanko-park': (MERKEZ, r'SANKO|Sanko'),
    'karsiyaka-emniyet': (MERKEZ, r'Kar[şs][ıi]yaka.*(Emniyet|Polis)|(Emniyet|Polis).*Kar[şs][ıi]yaka'),
    'gazikent-annac-parki': (MERKEZ, r'Anna[çc]'),
    'buyuksehir-belediyesi': (MERKEZ, r'B[üu]y[üu]k[şs]ehir Belediye'),
    'islahiye-devlet-hastanesi': (ISLAHIYE, r'[İI]slahiye.*Hastane|Devlet Hastanesi'),
    'hz-yusa-turbesi': (MERKEZ, r'Yu[şs]a|Pir ?Sefa|Pirsefa'),
    'karatas-mahalle': (MERKEZ, r'^Karata[şs]'),
    'duztepe-mahalle': (MERKEZ, r'^D[üu]ztepe'),
}


def sor(bbox, desen):
    q = f'[out:json][timeout:60];nwr["name"~"{desen}",i]{bbox};out center tags 80;'
    veri = urllib.parse.urlencode({'data': q}).encode()
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(OVERPASS, data=veri, headers={'User-Agent': 'MOLA-veri/1.0'}), timeout=90) as y:
                return json.load(y)['elements']
        except Exception as h:
            print('tekrar', h); time.sleep(20)
    return []


def main():
    os.makedirs(CIKTI, exist_ok=True)
    sonuc = {}
    for k, (bbox, desen) in ARAMALAR.items():
        el = sor(bbox, desen)
        sonuc[k] = [{
            'id': f"{e['type'][0]}{e['id']}",
            'ad': e.get('tags', {}).get('name'),
            'tur': {t: e['tags'][t] for t in ('amenity', 'leisure', 'place', 'shop', 'office', 'building', 'healthcare', 'historic', 'religion') if t in e.get('tags', {})},
            'konum': [e.get('lat') or e.get('center', {}).get('lat'), e.get('lon') or e.get('center', {}).get('lon')],
            'adres': {t: v for t, v in e.get('tags', {}).items() if t.startswith('addr:')},
        } for e in el]
        print(k, len(el))
        time.sleep(5)
    json.dump(sonuc, open(os.path.join(CIKTI, 'aday.json'), 'w'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
