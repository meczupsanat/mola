import json,os,urllib.request,urllib.error,urllib.parse,time
P={'sultanahmet':(28.9768,41.0054),'kadikoy':(29.0230,40.9905),'buyukada':(29.1250,40.8740),'bakirkoy':(28.8730,40.9770),'avcilar':(28.7210,40.9790)}
os.makedirs('cikti',exist_ok=True)
def al(ad,istek):
    try: r=urllib.request.urlopen(istek,timeout=60); b=r.read(); print('SONUC',ad,r.status,len(b),flush=True)
    except urllib.error.HTTPError as e: b=e.read(); print('SONUC',ad,e.code,flush=True)
    except Exception as e: print('SONUC',ad,type(e).__name__,flush=True); return
    open(f'cikti/{ad}.json','wb').write(b)
for a,b in [('sultanahmet','kadikoy'),('bakirkoy','sultanahmet'),('avcilar','sultanahmet'),('kadikoy','buyukada')]:
    g={'coordinates':[P[a],P[b]],'extra_info':['waytype','surface'],'instructions':True,'language':'tr','alternative_routes':{'target_count':3}}
    al(f'ors-{a}-{b}',urllib.request.Request('https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson',data=json.dumps(g).encode(),headers={'Authorization':os.environ['ORS_KEY'],'Content-Type':'application/json'}))
    for pr in ('walking','cycling'):
        q=urllib.parse.urlencode({'geometries':'geojson','overview':'full','steps':'true','language':'tr','alternatives':'true','exclude':'ferry','access_token':os.environ['MAPBOX_TOKEN']})
        al(f'mb-{pr}-{a}-{b}',f'https://api.mapbox.com/directions/v5/mapbox/{pr}/{P[a][0]},{P[a][1]};{P[b][0]},{P[b][1]}?{q}')
    time.sleep(2)
import gzip,base64,glob
for f in sorted(glob.glob('cikti/*.json')):
    b=base64.b64encode(gzip.compress(open(f,'rb').read(),9)).decode()
    for i in range(0,len(b),3000): print('VERI',os.path.basename(f),b[i:i+3000],flush=True)
