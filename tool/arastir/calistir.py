"""Tek seferlik araştırma: Kahve Tabela adaylarının Vikiveri kayıtları ve
Vikipedi özetleri (eleme ve hikâye yazımı için)."""
import json, os, time, urllib.parse, urllib.request

KOK = os.path.dirname(__file__)
CIKTI = os.path.join(KOK, 'cikti'); os.makedirs(CIKTI, exist_ok=True)
UA = {'User-Agent': 'MOLA-veri/1.0 (github.com/meczupsanat/mola)'}
def al(url):
    for _ in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as y:
                return json.load(y)
        except Exception as h:
            print('tekrar', h); time.sleep(5)
    return {}
aday = json.load(open(os.path.join(KOK, 'kahve_aday.json')))
qs = sorted({a['wikidata_id'] for a in aday if a['wikidata_id']})
ent = {}
for i in range(0, len(qs), 50):
    p = urllib.parse.urlencode({'action': 'wbgetentities', 'ids': '|'.join(qs[i:i+50]), 'props': 'labels|descriptions|claims|sitelinks', 'languages': 'tr|en', 'sitefilter': 'trwiki|enwiki', 'format': 'json'})
    d = al('https://www.wikidata.org/w/api.php?' + p).get('entities', {})
    for q, e in d.items():
        c = e.get('claims', {})
        def ids(pid): return [s['mainsnak'].get('datavalue', {}).get('value', {}).get('id') for s in c.get(pid, []) if s['mainsnak'].get('datavalue')]
        def zaman(pid): return [s['mainsnak'].get('datavalue', {}).get('value', {}).get('time') for s in c.get(pid, []) if s['mainsnak'].get('datavalue')]
        ent[q] = {'etiket': {k: v['value'] for k, v in e.get('labels', {}).items()},
                  'aciklama': {k: v['value'] for k, v in e.get('descriptions', {}).items()},
                  'tur': ids('P31'), 'miras': ids('P1435'), 'kurulus': zaman('P571'),
                  'resim': [s['mainsnak'].get('datavalue', {}).get('value') for s in c.get('P18', []) if s['mainsnak'].get('datavalue')],
                  'site': {k: v['title'] for k, v in e.get('sitelinks', {}).items()}}
    print('vikiveri', i, len(ent)); time.sleep(1)
ozet = {}
for q, e in ent.items():
    for dil in ('tr', 'en'):
        t = e['site'].get(dil + 'wiki')
        if not t: continue
        p = urllib.parse.urlencode({'action': 'query', 'prop': 'extracts', 'explaintext': 1, 'exintro': 0, 'exchars': 2500, 'titles': t, 'format': 'json', 'redirects': 1})
        d = al(f'https://{dil}.wikipedia.org/w/api.php?' + p)
        for sayfa in d.get('query', {}).get('pages', {}).values():
            ozet.setdefault(q, {})[dil] = sayfa.get('extract', '')
        time.sleep(0.3)
print('ozet', len(ozet))
json.dump({'ent': ent, 'ozet': ozet}, open(os.path.join(CIKTI, 'kahve_vikiveri.json'), 'w'), ensure_ascii=False)
