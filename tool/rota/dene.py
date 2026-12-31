import json,os,urllib.request,urllib.parse,time,math,gzip,base64
from concurrent.futures import ThreadPoolExecutor
P={'sultanahmet':(28.9768,41.0054),'bakirkoy':(28.8730,40.9770),'avcilar':(28.7210,40.9790),'eminonu':(28.9710,41.0170),'taksim':(28.9850,41.0370),'karakoy':(28.9745,41.0225),'galata':(28.9741,41.0256),'florya':(28.7880,40.9680),'yesilkoy':(28.8230,40.9590),'uskudar':(29.0150,41.0265),'camlica':(29.0690,41.0277),'besiktas':(29.0070,41.0420),'levent':(29.0110,41.0790)}
def al(u,d=None,h={}):
    return json.load(urllib.request.urlopen(urllib.request.Request(u,data=d,headers=h),timeout=40))
def m(a,b): return math.hypot((a[1]-b[1])*111320,(a[0]-b[0])*111320*math.cos(math.radians(a[1])))
def ornek(c,s):
    o=[c[0]];k=s
    for a,b in zip(c,c[1:]):
        a=list(a);d=m(a,b)
        while d>=k and d>0:
            t=k/d;a=[a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t];o.append(a);d-=k;k=s
        k-=d
    return o+[c[-1]]
def om(p):
    def bir(i):
        q=p[i:i+100]
        for _ in range(3):
            try: return al('https://api.open-meteo.com/v1/elevation?latitude='+','.join(f'{x[1]:.5f}' for x in q)+'&longitude='+','.join(f'{x[0]:.5f}' for x in q))['elevation']
            except Exception as e: print('SONUC hata',e,flush=True); time.sleep(3)
        return [None]*len(q)
    t=time.time()
    with ThreadPoolExecutor(4) as x: r=[y for z in x.map(bir,range(0,len(p),100)) for y in z]
    return r,time.time()-t
cikti={}
for a,b in [('avcilar','sultanahmet'),('bakirkoy','sultanahmet'),('eminonu','taksim'),('karakoy','galata'),('florya','yesilkoy'),('uskudar','camlica'),('besiktas','levent')]:
    g={'coordinates':[P[a],P[b]],'elevation':True,'instructions':False}
    f=al('https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson',json.dumps(g).encode(),{'Authorization':os.environ['ORS_KEY'],'Content-Type':'application/json'})['features'][0]
    c=f['geometry']['coordinates'];o=ornek([x[:2] for x in c],20);e,t=om(o)
    print('SONUC',a,b,round(f['properties']['summary']['distance']),'cikis',f['properties'].get('ascent'),'inis',f['properties'].get('descent'),len(o),f'{t:.1f}s',flush=True)
    cikti[a+'-'+b]={'c':c,'o':[[round(x[0],5),round(x[1],5)] for x in o],'e':e,'as':f['properties'].get('ascent')}
b=base64.b64encode(gzip.compress(json.dumps(cikti).encode(),9)).decode()
for i in range(0,len(b),3000): print('VERI',b[i:i+3000],flush=True)
