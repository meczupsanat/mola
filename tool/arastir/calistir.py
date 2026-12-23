"""Tek seferlik araştırma (23 Aralık 2026, Müslüm'ün izniyle):
Devlet Tiyatroları program API'si ve BKM / DT sahnelerinin OSM konumları."""
import json, os, time, urllib.parse, urllib.request

CIKTI = os.path.join(os.path.dirname(__file__), 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/131 Safari/537.36', 'Accept': 'application/json'}
def al(u, data=None):
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(u, data=data, headers=UA), timeout=90) as y:
                return y.read().decode('utf-8', 'replace')
        except Exception as e:
            print('tekrar', u[:90], e); time.sleep(10)
    return ''
open(os.path.join(CIKTI, 'dt_program.json'), 'w').write(al('https://www.devtiyatro.gov.tr/api/v1/program/schedule'))
q = ('[out:json][timeout:90];(nwr["name"~"BKM|Beşiktaş Kültür Merkezi|Mecidiyeköy|Devlet Tiyatro|Büyük Sahne|Cevahir Sahne|Üsküdar Tekel|Ümraniye Sahne|Kartal Sahne",i]'
     '["amenity"~"theatre|arts_centre|community_centre"](40.85,28.6,41.25,29.4);'
     'nwr["name"~"Devlet Tiyatro|Şehir Tiyatro|Kültür Sanat Merkezi|Sanko Sanat",i](36.75,34.5,37.15,37.5););out center tags;')
open(os.path.join(CIKTI, 'sahne_osm.json'), 'w').write(al('https://overpass-api.de/api/interpreter', urllib.parse.urlencode({'data': q}).encode()))
