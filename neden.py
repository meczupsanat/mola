# Genel yerler arasında: vapur seçimi ve arama servisinin yer hatası.
import json,os,math,urllib.request as u,urllib.parse as up,time
K=os.environ['ORS_KEY']; M=os.environ['MT']
def m(a,b): 
    return math.hypot((a[0]-b[0])*111320,(a[1]-b[1])*111320*math.cos(math.radians(a[0])))
def ors(a,b,karasiz=False):
    g={"coordinates":[[a[1],a[0]],[b[1],b[0]]],"extra_info":["waytype"],"language":"tr"}
    if karasiz: g["options"]={"avoid_features":["ferries"]}
    r=u.Request("https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson",json.dumps(g).encode(),{"Authorization":K,"Content-Type":"application/json"})
    try: f=json.load(u.urlopen(r,timeout=25))["features"][0]
    except Exception as e: return getattr(e,'code',type(e).__name__)
    c=f["geometry"]["coordinates"]; v=[]
    for s,e,t in f["properties"]["extras"]["waytype"]["values"]:
        if t==9: v.append([round(c[s][1],4),round(c[s][0],4),round(c[e][1],4),round(c[e][0],4)])
    ad=[x["name"] for s in f["properties"]["segments"] for x in s["steps"] if any(w in x["name"].lower() for w in("iskele","vapur","feribot","ferry","üsküdar -","eminönü"))]
    return round(f["properties"]["summary"]["distance"]/1000,1),round(f["properties"]["summary"]["duration"]/60),v,ad[:6]
kosk=(41.0162371,29.0639448)
bas={"Yenikapı":(41.0052,28.9510),"Florya sahil":(40.9690,28.7870),"Taksim":(41.0369,28.9850)}
isk={"Besiktas":(41.0409,29.0076),"Uskudar":(41.0279,29.0155),"Eminonu":(41.0178,28.9741)}
for n,p in bas.items():
    print("BUL",n,"duz",ors(p,kosk)); time.sleep(1)
for n,a,b,k in [("Yenikapi-Eminonu kara",bas["Yenikapı"],isk["Eminonu"],1),("Yenikapi-Besiktas kara",bas["Yenikapı"],isk["Besiktas"],1),("Yenikapi-Besiktas",bas["Yenikapı"],isk["Besiktas"],0),("Eminonu-Uskudar",isk["Eminonu"],isk["Uskudar"],0),("Besiktas-Uskudar",isk["Besiktas"],isk["Uskudar"],0),("Uskudar-Kosk kara",isk["Uskudar"],kosk,1)]:
    print("BUL",n,ors(a,b,k)); time.sleep(1)
# (arama, gerçek yer: Google Haritalar)
Y=[("Kahve Dünyası",(41.0175795,28.5835953)),("Kahve Dünyası",(40.9987725,28.5444626)),("Kahve Dünyası",(41.0196067,28.6277103)),("Kahve Dünyası",(40.9975633,28.6260792)),("Kahve Dünyası",(40.9925997,29.0233994)),("Kahve Dünyası",(41.0175372,28.9693158)),("Starbucks",(41.0776897,29.0440266)),("Mado",(40.9590976,28.8225016))]
for ad,g in Y:
    q=dict(q=ad,access_token=M,language="tr",country="TR",limit=10,proximity=f"{g[1]},{g[0]}")
    try: fs=json.load(u.urlopen("https://api.mapbox.com/search/searchbox/v1/forward?"+up.urlencode(q),timeout=15))["features"]
    except Exception as e: print("BUL ara",ad,getattr(e,'code',type(e).__name__)); continue
    L=sorted((round(m(g,(f["geometry"]["coordinates"][1],f["geometry"]["coordinates"][0]))),f["properties"].get("name"),f["properties"].get("coordinates",{}).get("accuracy"),bool(f["properties"].get("address")),f["properties"].get("metadata",{}).get("id") is not None) for f in fs)
    print("BUL ara",ad,L[:3])
