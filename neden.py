# Genel yerler arasında seçenekli yollar hangi vapurları kullanıyor?
import json,os,urllib.request as u,time
K=os.environ['ORS_KEY']; M=os.environ['MT']
kosk=(41.0162371,29.0639448)
bas={"Yenikapı":(41.0052,28.9510),"Florya sahil":(40.9690,28.7870),"Avcılar sahil":(40.9790,28.7215),"Küçükçekmece göl":(41.0000,28.7700)}
def yaz(f):
    c=f["geometry"]["coordinates"]; v=[]
    for s,e,t in f["properties"]["extras"]["waytype"]["values"]:
        if t==9: v.append((round(c[s][1],3),round(c[s][0],3),round(c[e][1],3),round(c[e][0],3)))
    return round(f["properties"]["summary"]["distance"]/1000,1),round(f["properties"]["summary"]["duration"]/60),v
for n,a in bas.items():
    for kara in (0,1):
        g={"coordinates":[[a[1],a[0]],[kosk[1],kosk[0]]],"extra_info":["waytype"],"alternative_routes":{"target_count":3}}
        if kara: g["options"]={"avoid_features":["ferries"]}
        r=u.Request("https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson",json.dumps(g).encode(),{"Authorization":K,"Content-Type":"application/json"})
        t=time.time()
        try: print("BUL ORS",n,"vapursuz" if kara else "",[yaz(f) for f in json.load(u.urlopen(r,timeout=25))["features"]],round(time.time()-t,1))
        except Exception as e: print("BUL ORS",n,"vapursuz" if kara else "",getattr(e,'code',type(e).__name__),round(time.time()-t,1))
        time.sleep(1)
    try:
        d=json.load(u.urlopen(f"https://api.mapbox.com/directions/v5/mapbox/walking/{a[1]},{a[0]};{kosk[1]},{kosk[0]}?alternatives=true&steps=true&overview=false&access_token={M}",timeout=20))
        print("BUL MB",n,[(round(y["distance"]/1000,1),round(y["duration"]/60),[(s["name"],round(s["distance"])) for l in y["legs"] for s in l["steps"] if s["mode"]=="ferry"]) for y in d["routes"]])
    except Exception as e: print("BUL MB",n,getattr(e,'code',type(e).__name__))
