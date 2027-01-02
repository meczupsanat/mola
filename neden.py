# Yol boyunca bank, merdiven ve tuvalet sayısı; yalnız herkesin bildiği yerler.
import json,os,re,math,urllib.request as u,urllib.parse as q,time
K=os.environ['ORS_KEY']
s=open('hn.txt').read(); i=s.index('oturmaYerleri = [')
B=[(float(a),float(b)) for a,b in re.findall(r'\(([\d.]+), ([\d.]+)\)',s[i:])]
T=[tuple(map(float,re.search(r'LatLng\(([\d.]+), ([\d.]+)\)',b).groups())) for b in s[:i].split('HizmetNoktasi(')[1:] if 'HizmetTuru.tuvalet' in b]
def uz(p,a,b):
    k=math.cos(math.radians(p[0]))*111320; f=lambda c:((c[1]-p[1])*k,(c[0]-p[0])*110540)
    (x1,y1),(x2,y2)=f(a),f(b); dx,dy=x2-x1,y2-y1; n=dx*dx+dy*dy
    t=0 if n==0 else max(0,min(1,-(x1*dx+y1*dy)/n)); return math.hypot(x1+t*dx,y1+t*dy)
def say(L,c,e): return sum(any(abs(p[0]-c[j][0])<.02 and uz(p,c[j],c[j+1])<=e for j in range(len(c)-1)) for p in L)
R=[("Ayasofya-Süleymaniye",(41.00858,28.98017),(41.0162,28.9640)),("Ayasofya-Galata",(41.00858,28.98017),(41.0256,28.9742)),("Pierre Loti-Balat",(41.0537,28.9334),(41.0296,28.9480)),("KızKulesi kıyı-Çamlıca",(41.0220,29.0080),(41.01624,29.06394)),("Antep Kale-Zeugma",(37.0664,37.3833),(37.0755,37.3867)),("Antep Kale-Bayazhan",(37.0664,37.3833),(37.0640,37.3770)),("Mersin Atatürk Evi-Deniz Müzesi",(36.79495,34.62661),(36.78104,34.60007))]
for n,a,b in R:
    g={"coordinates":[[a[1],a[0]],[b[1],b[0]]],"extra_info":["waytype"],"elevation":True}
    r=u.Request("https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson",json.dumps(g).encode(),{"Authorization":K,"Content-Type":"application/json"})
    try:
        f=json.load(u.urlopen(r,timeout=25))["features"][0]; c=[(y,x) for x,y,*_ in f["geometry"]["coordinates"]]
        m=[v for v in f["properties"]["extras"]["waytype"]["values"] if v[2]==8]
        print("BUL",n,round(f["properties"]["summary"]["distance"]),"m bank",say(B,c,30),"merdiven",len(m),"tuvalet",say(T,c,150),flush=True)
    except Exception as e: print("BUL",n,type(e).__name__,e)
    time.sleep(1.2)
for il in ("İstanbul","Gaziantep","Mersin"):
    for ad,sec in (("bank",'node["amenity"="bench"]'),("tuvalet",'nwr["amenity"="toilets"]'),("merdiven",'way["highway"="steps"]')):
        o=f'[out:json][timeout:60];area["name"="{il}"]["admin_level"="4"]->.a;{sec}(area.a);out count;'
        for h in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter"):
            try:
                d=json.load(u.urlopen(u.Request(h,q.urlencode({"data":o}).encode(),{"User-Agent":"osm-count"}),timeout=70)); print("BUL OSM",il,ad,d["elements"][0]["tags"]["total"],flush=True); break
            except Exception as e: print("hata",il,ad,type(e).__name__,getattr(e,'code',''))
        time.sleep(3)
