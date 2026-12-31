import json,os,urllib.request,urllib.error,urllib.parse,time
P={'avcilar':(28.7215,40.9800),'sultanahmet':(28.9768,41.0054),'bakirkoy':(28.8730,40.9770),
 'florya':(28.7880,40.9680),'kadikoy':(29.0230,40.9905),'buyukada':(29.1250,40.8740),'mudanya':(28.8830,40.3750)}
C=[('avcilar','sultanahmet'),('bakirkoy','sultanahmet'),('avcilar','florya'),('sultanahmet','kadikoy'),('kadikoy','buyukada')]
def al(url,data=None,h={}):
    try:
        r=urllib.request.urlopen(urllib.request.Request(url,data=data,headers=h),timeout=40); return r.status,json.load(r)
    except urllib.error.HTTPError as e:
        try: return e.code,json.load(e)
        except Exception: return e.code,{}
def ors(a,b,kac,alt=True):
    g={'coordinates':[P[a],P[b]],'extra_info':['waytype','surface'],'instructions':True,'language':'tr'}
    if alt: g['alternative_routes']={'target_count':3}
    if kac: g['options']={'avoid_features':['ferries']}
    s,j=al('https://api.openrouteservice.org/v2/directions/foot-walking/geojson',json.dumps(g).encode(),{'Authorization':os.environ['ORS_KEY'],'Content-Type':'application/json'})
    if s!=200: return f'{s} {json.dumps(j)[:200]}'
    o=[]
    for f in j['features']:
        p=f['properties']; w=p.get('extras',{}).get('waytypes',{}).get('summary',[])
        o.append(f"{p['summary']['distance']/1000:.1f}km/{p['summary']['duration']/60:.0f}dk vapur={[round(x['distance']) for x in w if x['value']==9]} ds={[ (st['type'],st['name'],round(st['distance'])) for sg in p['segments'] for st in sg['steps'] if st['distance']>2500][:4]}")
    return ' || '.join(o)
def mb(a,b,tur,kac):
    q={'geometries':'geojson','overview':'full','steps':'true','alternatives':'true','language':'tr','access_token':os.environ['MAPBOX_TOKEN']}
    if kac: q['exclude']='ferry'
    s,j=al(f"https://api.mapbox.com/directions/v5/mapbox/{tur}/{P[a][0]},{P[a][1]};{P[b][0]},{P[b][1]}?"+urllib.parse.urlencode(q))
    if s!=200 or not j.get('routes'): return f"{s} {j.get('code')} {j.get('message')}"
    return ' || '.join(f"{r['distance']/1000:.1f}km/{r['duration']/60:.0f}dk vapur={[(st['name'],round(st['distance']),round(st['duration']/60),st['maneuver']['type'],st['maneuver']['instruction'][:60]) for l in r['legs'] for st in l['steps'] if st['mode']=='ferry']} modlar={sorted({st['mode'] for l in r['legs'] for st in l['steps']})}" for r in j['routes'])
for a,b in C:
    for k in (False,True):
        print('SONUC',a,b,'ORS yuru','vapursuz' if k else 'simdiki',ors(a,b,k)); time.sleep(1)
        for t in ('walking','cycling'):
            print('SONUC',a,b,'MB',t,'vapursuz' if k else 'simdiki',mb(a,b,t,k))
