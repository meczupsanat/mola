import json,re,glob,sys
mola='.'
ids=set()
for f in glob.glob(mola+'/lib/veri/**/*.dart',recursive=True):
    ids|=set(re.findall(r"id: '([^']+)'",open(f).read()))
viki={}
for f in [mola+'/lib/veri/mekan_vikiveri.dart',mola+'/lib/veri/mekanlar/osm_vikiveri.dart']:
    for k,v in re.findall(r"'([^']+)':\s*'(Q\d+)'",open(f).read()): viki[k]=v
qyer={}
for k,v in viki.items(): qyer.setdefault(v,[]).append(k)
out={}
for b in ['istanbul','gaziantep','mersin']:
    for e in json.load(open(f'tool/osm/ham/{b}.json'))['elements']:
        t=e.get('tags',{}); w=t.get('wheelchair')
        if not w: continue
        w=w.split(';')[0]
        if w=='designated': w='yes'
        if w not in ('yes','limited','no'): continue
        oid=f"osm-{e['type'][0]}{e['id']}"
        hedef=[oid] if oid in ids else qyer.get(t.get('wikidata'),[])
        for h in hedef:
            if h in ids: out[h]=(w,t.get('toilets:wheelchair'))
print(len(out),file=sys.stderr)
import collections; print(collections.Counter(v[0] for v in out.values()),file=sys.stderr)
lines=["// Üretildi: tool/osm/erisim.py. Veri © OpenStreetMap katkıcıları (ODbL).","","/// OpenStreetMap'te yerin girişi için kayıtlı tekerlekli sandalye bilgisi:","/// 'yes' uygun, 'limited' kısmen, 'no' uygun değil.","const Map<String, String> osmTekerlekli = {"]
for k in sorted(out): lines.append(f"  '{k}': '{out[k][0]}',")
lines.append("};"); lines.append("")
lines.append("/// Tekerlekli sandalyeye uygun tuvaleti olduğu kayıtlı yerler.")
lines.append("const Set<String> osmUygunTuvalet = {")
for k in sorted(out):
    if out[k][1]=='yes': lines.append(f"  '{k}',")
lines.append("};")
open(mola+'/lib/veri/osm_erisim.dart','w').write("\n".join(lines)+"\n")
