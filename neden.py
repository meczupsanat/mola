# Yol servisi ne kadar sürede yanıt veriyor? Yalnız herkesin bildiği yerler.
import json,os,urllib.request as u,time
from concurrent.futures import ThreadPoolExecutor as P
K=os.environ['ORS_KEY']; M=os.environ['MT']
Y={"Ayasofya":(41.00858,28.98017),"Süleymaniye":(41.0162,28.9640),"RumeliHisarı":(41.0847,29.0567),"KüçükÇamlıca":(41.01624,29.06394),"SilivriKalesi":(41.0735,28.2470),"Beşiktaş":(41.0409,29.0076),"Üsküdar":(41.0279,29.0155),"YediKule":(40.9933,28.9236)}
def ors(a,b,p="foot-walking",alt=3,ferry=True,yuk=True,ek=True,talimat=True,sure=30):
    a,b=Y[a],Y[b]
    g={"coordinates":[[a[1],a[0]],[b[1],b[0]]],"elevation":yuk,"instructions":talimat,"language":"tr"}
    if ek: g["extra_info"]=["waytype","surface"]
    if alt>1: g["alternative_routes"]={"target_count":alt}
    if not ferry: g["options"]={"avoid_features":["ferries"]}
    r=u.Request(f"https://api.heigit.org/openrouteservice/v2/directions/{p}/geojson",json.dumps(g).encode(),{"Authorization":K,"Content-Type":"application/json"})
    t=time.time()
    try:
        d=u.urlopen(r,timeout=sure).read(); f=json.loads(d)["features"]
        return round(time.time()-t,2),f"{len(f)} yol",f"{round(f[0]['properties']['summary']['distance']/1000,1)} km",f"{len(d)//1024} KB"
    except Exception as e: return round(time.time()-t,2),getattr(e,'code',type(e).__name__)
def mb(a,b,p="walking"):
    a,b=Y[a],Y[b]; t=time.time()
    try:
        d=u.urlopen(f"https://api.mapbox.com/directions/v5/mapbox/{p}/{a[1]},{a[0]};{b[1]},{b[0]}?alternatives=true&steps=true&overview=full&geometries=geojson&access_token={M}",timeout=20).read(); r=json.loads(d)["routes"]
        return round(time.time()-t,2),f"{len(r)} yol",f"{round(r[0]['distance']/1000,1)} km",f"{len(d)//1024} KB"
    except Exception as e: return round(time.time()-t,2),getattr(e,'code',type(e).__name__)
def yaz(ad,*x): print("BUL",ad,*x,flush=True); time.sleep(1.2)
for a,b in (("Ayasofya","Süleymaniye"),("Ayasofya","YediKule"),("Ayasofya","RumeliHisarı"),("Ayasofya","KüçükÇamlıca")):
    for n in (1,2): yaz(f"{a}-{b} 3 seçenek #{n}",ors(a,b))
    yaz(f"{a}-{b} tek yol",ors(a,b,alt=1))
    yaz(f"{a}-{b} 2 seçenek",ors(a,b,alt=2))
    yaz(f"{a}-{b} yükseklik/ek yok",ors(a,b,yuk=False,ek=False))
    yaz(f"{a}-{b} bisiklet",ors(a,b,"cycling-regular"))
    yaz(f"{a}-{b} Mapbox",mb(a,b))
yaz("Ayasofya-KüçükÇamlıca vapursuz",ors("Ayasofya","KüçükÇamlıca",ferry=False))
yaz("Silivri-KüçükÇamlıca doğrudan",ors("SilivriKalesi","KüçükÇamlıca",alt=1))
yaz("Silivri-Beşiktaş vapursuz",ors("SilivriKalesi","Beşiktaş",alt=1,ferry=False))
yaz("Beşiktaş-Üsküdar",ors("Beşiktaş","Üsküdar"))
yaz("Üsküdar-KüçükÇamlıca vapursuz",ors("Üsküdar","KüçükÇamlıca",ferry=False))
yaz("Silivri-KüçükÇamlıca Mapbox",mb("SilivriKalesi","KüçükÇamlıca"))
yaz("Silivri-KüçükÇamlıca Mapbox bisiklet",mb("SilivriKalesi","KüçükÇamlıca","cycling"))
