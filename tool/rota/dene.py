import json,os,urllib.request,urllib.error,time
P={'sultanahmet':(28.9768,41.0054),'kadikoy':(29.0230,40.9905),'buyukada':(29.1250,40.8740),'bakirkoy':(28.8730,40.9770)}
def ors(a,b,kac,profil='foot-walking',sure=60):
    g={'coordinates':[P[a],P[b]],'extra_info':['waytype','surface'],'instructions':True,'language':'tr'}
    if profil=='foot-walking': g['alternative_routes']={'target_count':3}
    if kac: g['options']={'avoid_features':['ferries']}
    t=time.time()
    try:
        r=urllib.request.urlopen(urllib.request.Request('https://api.heigit.org/openrouteservice/v2/directions/'+profil+'/geojson',data=json.dumps(g).encode(),headers={'Authorization':os.environ['ORS_KEY'],'Content-Type':'application/json'}),timeout=sure); j=json.load(r); s=r.status; h=r.headers
    except urllib.error.HTTPError as e: return f'{time.time()-t:.1f}s {e.code} {e.read()[:250]}'
    except Exception as e: return f'{time.time()-t:.1f}s {type(e).__name__}'
    o=[f'{time.time()-t:.1f}s kalan={h.get("x-ratelimit-remaining")}']
    for f in j['features']:
        p=f['properties']; e=p.get('extras',{})
        fs=[(st['type'],st['name'],round(st['distance']),round(st['duration']/60),st['instruction'],st['way_points']) for sg in p['segments'] for st in sg['steps'] if st['distance']>1500][:3]
        o.append(f"{p['summary']['distance']/1000:.1f}km/{p['summary']['duration']/60:.0f}dk {json.dumps({k:v['summary'] for k,v in e.items()})[:600]} {json.dumps({k:max(v['values'],key=lambda q:q[1]-q[0]) for k,v in e.items() if v.get('values')})} {fs}")
    return '\n   SONUC '.join(o)
for a,b,k,pr in [('sultanahmet','kadikoy',0,'foot-walking'),('sultanahmet','kadikoy',1,'foot-walking'),('kadikoy','buyukada',0,'foot-walking'),('kadikoy','buyukada',1,'foot-walking'),('bakirkoy','sultanahmet',0,'wheelchair'),('sultanahmet','kadikoy',0,'wheelchair'),('sultanahmet','kadikoy',1,'wheelchair')]:
    print('SONUC',a,b,pr,'vapursuz' if k else 'simdiki',ors(a,b,k,pr),flush=True); time.sleep(2)
