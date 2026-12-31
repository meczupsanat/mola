import json, urllib.parse, urllib.request, time
q='''[out:json][timeout:40];(
nwr["name"~"Beyaz F[ıi]r[ıi]n",i](40.98,29.02,40.995,29.03);
nwr["name"~"Haf[ıi]z Mustafa",i](41.0,28.96,41.04,28.99);
nwr["name"~"Cemilzade",i](40.95,28.95,41.1,29.1);
nwr["name"~"Splendid",i](40.85,29.1,40.89,29.14);
nwr["name"~"Markalar|Haf[ıi]zaevi|Yeşil Ev",i](41.003,28.973,41.011,28.985);
nwr["name"~"Koska",i](41.0,28.95,41.02,28.975);
);out center tags;'''
for i in range(4):
    for u in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass.kumi.systems/api/interpreter"):
        try:
            r=urllib.request.urlopen(urllib.request.Request(u,urllib.parse.urlencode({"data":q}).encode(),{"User-Agent":"mola-data"}),timeout=60)
            for e in json.load(r)["elements"]:
                c=e.get("center",e); t=e["tags"]
                print("BUL",e["type"][0],e["id"],c["lat"],c["lon"],json.dumps({k:t[k] for k in t if k in("name","shop","amenity","tourism","addr:street","addr:housenumber","opening_hours","website","wheelchair","wikidata","building","wikipedia")},ensure_ascii=False))
            raise SystemExit
        except SystemExit: raise
        except Exception as x: print("olmadı",u,x)
    time.sleep(10)
