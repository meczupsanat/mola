"""Tek seferlik araştırma (24 Aralık 2026): tahmini saatte kalan yeme-içme
yerlerinin OpenStreetMap kayıtlarındaki opening_hours, website ve adres
etiketleri (Overpass)."""
import json, os, time, urllib.parse, urllib.request

SUNUCULAR = ['https://overpass-api.de/api/interpreter',
             'https://overpass.kumi.systems/api/interpreter',
             'https://overpass.private.coffee/api/interpreter']
KIMLIKLER = '''w342543166 n5667661401 n9473453941 n11112893749 w1158599759
w1152881820 n6641239222 w1132669063 n5099040173 w1035971733 n12040730668
n4335689789 n4864995845 n12331417678 n5113557371 n14278342718 n13695888967
n6307790685 n5270794516 n5667684511 n7889339036 n4432304590 n10159083732
n14078946401 n5094976121 n9473460020 w1433423400 n13120671401 w525083501
n4511977590 n13252997753 n2447596593 n14237804101 w1144928028 w1159054863
w1529757372'''.split()


def sor(q):
    veri = urllib.parse.urlencode({'data': q}).encode()
    for i in range(4):
        url = SUNUCULAR[i % len(SUNUCULAR)]
        try:
            istek = urllib.request.Request(url, data=veri, headers={'User-Agent': 'MOLA-veri/1.0'})
            with urllib.request.urlopen(istek, timeout=70) as y:
                return json.load(y)['elements']
        except Exception as h:
            print('tekrar', url, h, flush=True); time.sleep(5)
    return None


def main():
    cikti = os.path.join(os.path.dirname(__file__), 'cikti')
    os.makedirs(cikti, exist_ok=True)
    n = [k[1:] for k in KIMLIKLER if k[0] == 'n']
    w = [k[1:] for k in KIMLIKLER if k[0] == 'w']
    q = '[out:json][timeout:55];(' + (f'node(id:{",".join(n)});' if n else '') + (f'way(id:{",".join(w)});' if w else '') + ');out center tags;'
    el = sor(q) or []
    sonuc = {f"{e['type'][0]}{e['id']}": {'tags': e.get('tags', {}), 'konum': [e.get('lat') or e.get('center', {}).get('lat'), e.get('lon') or e.get('center', {}).get('lon')]} for e in el}
    print(len(sonuc), flush=True)
    json.dump(sonuc, open(os.path.join(cikti, 'saat_osm.json'), 'w'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
