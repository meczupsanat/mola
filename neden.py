# Boğaz'ı geçen yollarda hangi vapurlar seçiliyor; yalnız herkesin bildiği yerler.
import json,os,time,urllib.request as u
K=os.environ['ORS_KEY']
I={'Eminonu-U':(41.0178394,28.9741069),'Eminonu-K':(41.0181646,28.9728493),'Karakoy':(41.0219249,28.9763163),'Kabatas':(41.0341495,28.9931476),'Besiktas':(41.0409,29.0076),'Uskudar':(41.0279,29.0155),'Kadikoy':(40.992824,29.022921),'Cengelkoy':(41.0512812,29.0519581),'Istinye':(41.1133333,29.0613889)}
Y={'Ayasofya':(41.00858,28.98017),'Galata':(41.0256,28.9742),'Camlica':(41.01624,29.06394),'KizKulesi':(41.0220,29.0080),'ModaSahnesi':(40.9840,29.0265),'Emirgan':(41.1086,29.0540),'AnadoluHisari':(41.0820,29.0670),'Buyukada':(40.8745,29.1290),'Ortakoy':(41.0472,29.0269)}
def sor(ad,a,b,alt,pr='foot-walking'):
    g={"coordinates":[[a[1],a[0]],[b[1],b[0]]],"extra_info":["waytype"],"instructions":True}
    if alt: g["alternative_routes"]={"target_count":3}
    r=u.Request(f"https://api.heigit.org/openrouteservice/v2/directions/{pr}/geojson",json.dumps(g).encode(),{"Authorization":K,"Content-Type":"application/json"})
    t=time.time()
    try:
        d=json.load(u.urlopen(r,timeout=25)); o=[]
        for f in d["features"]:
            p=f["properties"]; v=[x for x in p["extras"]["waytype"]["values"] if x[2]==9]
            ads=[s["name"] for s in p["segments"][0]["steps"] if any(x[0]<=s["way_points"][0]<x[1] for x in v)]
            o.append((round(p["summary"]["distance"]),round(p["summary"]["duration"]/60),len(v),ads))
        print("BUL",pr[:4],ad,round(time.time()-t,1),o,flush=True)
    except Exception as e: print("BUL",ad,type(e).__name__,getattr(e,'code',''),round(time.time()-t,1),flush=True)
    time.sleep(1.5)
for a,b in [('Eminonu-U','Uskudar'),('Eminonu-K','Kadikoy'),('Karakoy','Kadikoy'),('Karakoy','Uskudar'),('Kabatas','Uskudar'),('Besiktas','Uskudar'),('Besiktas','Kadikoy'),('Uskudar','Eminonu-U'),('Kadikoy','Eminonu-K'),('Kadikoy','Karakoy'),('Kadikoy','Besiktas'),('Istinye','Cengelkoy')]: sor(a+'>'+b,I[a],I[b],False)
for a,b in [('Ayasofya','Camlica'),('Ayasofya','KizKulesi'),('Ayasofya','ModaSahnesi'),('Galata','KizKulesi'),('Galata','ModaSahnesi'),('Ortakoy','KizKulesi'),('KizKulesi','Ayasofya'),('Emirgan','AnadoluHisari'),('Ayasofya','Buyukada')]: sor(a+'>'+b,Y[a],Y[b],True)
for a,b in [('Ayasofya','Camlica'),('Galata','ModaSahnesi'),('Ortakoy','KizKulesi')]: sor(a+'>'+b,Y[a],Y[b],True,'cycling-regular')
