import json, urllib.parse, urllib.request, time
UA={"User-Agent":"mola-data/1.0 (github.com/meczupsanat/mola)"}
def al(u,d=None): return json.load(urllib.request.urlopen(urllib.request.Request(u,d,UA),timeout=60))
q='[out:json][timeout:40];(way(around:130,37.06600,37.37930)["building"];way(around:130,37.06600,37.37930)["highway"];node(around:130,37.06600,37.37930)["entrance"];nwr(around:130,37.06600,37.37930)["name"];);out geom tags;'
ok=False
for i in range(4):
    for u in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass.kumi.systems/api/interpreter"):
        try:
            for e in al(u,urllib.parse.urlencode({"data":q}).encode())["elements"]:
                g=e.get("geometry") or [{"lat":e.get("lat"),"lon":e.get("lon")}]
                print("BUL",json.dumps([e["type"][0]+str(e["id"]),e.get("tags"),[[round(p["lat"],6),round(p["lon"],6)] for p in g if p and p.get("lat")]],ensure_ascii=False))
            ok=True;break
        except Exception as x: print("olmadı",u,str(x)[:80])
    if ok: break
    time.sleep(5)
for s in ("Gaziantep Kalesi panorama müzesi","Gaziantep Castle museum interior","Gaziantep Defence Heroism Panorama Museum","Gaziantep Savunması ve Kahramanlık Panoraması Müzesi","Gaziantep Kalesi galeri"):
    try:
        r=al("https://commons.wikimedia.org/w/api.php?"+urllib.parse.urlencode(dict(action="query",format="json",generator="search",gsrsearch=s,gsrnamespace=6,gsrlimit=15,prop="imageinfo",iiprop="url|extmetadata|size",iiurlwidth=960)))
        for p in r.get("query",{}).get("pages",{}).values():
            m=p["imageinfo"][0]; x=m.get("extmetadata",{})
            print("BUL",json.dumps(["F",p["title"],m.get("thumburl"),x.get("Artist",{}).get("value","")[:160],x.get("LicenseShortName",{}).get("value"),x.get("LicenseUrl",{}).get("value"),x.get("ImageDescription",{}).get("value","")[:200],x.get("Categories",{}).get("value","")[:200]],ensure_ascii=False))
    except Exception as x: print("BUL",s,str(x)[:80])
    time.sleep(1)
