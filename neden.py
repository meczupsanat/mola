# İstanbul'daki vapur hatlarının açık haritadaki çizgileri.
import json,time,urllib.request as u,urllib.parse as q
o='[out:json][timeout:50];way["route"="ferry"](40.84,28.90,41.20,29.16);out geom tags;'
for h in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass.kumi.systems/api/interpreter"):
    try:
        d=json.load(u.urlopen(u.Request(h,q.urlencode({"data":o}).encode(),{"User-Agent":"osm-count"}),timeout=60)); break
    except Exception as e: print("hata",h,type(e).__name__,getattr(e,'code','')); time.sleep(3)
for e in d["elements"]:
    g=e["geometry"]; print("BUL",e["id"],"|",e["tags"].get("name",""),"|",e["tags"].get("operator",""),"|",' '.join(f"{p['lat']:.4f},{p['lon']:.4f}" for p in g),flush=True)
