# Mersin ve Gaziantep'in bütün ilinden bank, tuvalet ve garaj (açık harita).
import json,time,zlib,base64,urllib.request as u,urllib.parse as q
S={"tuvalet":'nwr["amenity"="toilets"](area.a);',"bank":'node["amenity"="bench"](area.a);node["leisure"="picnic_table"](area.a);',"ulasim":'nwr["amenity"="bus_station"](area.a);'}
for il in ("Mersin","Gaziantep"):
    c={}
    for t,s in S.items():
        o=f'[out:json][timeout:60];area["name"="{il}"]["admin_level"="4"]->.a;({s});out center tags;'
        for h in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass-api.de/api/interpreter"):
            try: c[t]=json.load(u.urlopen(u.Request(h,q.urlencode({"data":o}).encode(),{"User-Agent":"osm-count"}),timeout=70))["elements"]; break
            except Exception as e: print("hata",il,t,type(e).__name__,getattr(e,'code','')); time.sleep(5)
        print("SAY",il,t,len(c.get(t,[])),flush=True); time.sleep(3)
    b=base64.b64encode(zlib.compress(json.dumps(c).encode(),9)).decode()
    for i in range(0,len(b),3000): print("BUL",il,b[i:i+3000],flush=True)
