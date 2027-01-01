import os,json,urllib.request,urllib.error,time
from concurrent.futures import ThreadPoolExecutor
K=os.environ['K']; O=os.environ['ORS']
Y=(28.950,41.0045); R=(37.8380,37.2720); M=(34.6270,36.7950)
B=(29.0076,41.0409); U=(29.0155,41.0279); KD=(29.0250,40.9910)
def s(a):
    ad,prof,pts,ek=a; t=time.time()
    try:
        r=urllib.request.Request(f'{O}/{prof}/geojson',data=json.dumps({'coordinates':pts,'instructions':True,'language':'tr','elevation':True,'extra_info':['waytype'],**ek}).encode(),headers={'Authorization':K,'Content-Type':'application/json'})
        b=urllib.request.urlopen(r,timeout=60).read(); d=json.loads(b)
    except urllib.error.HTTPError as e: return f'YOL {ad} {prof} {e.code} {e.read()[:260]}'
    except Exception as e: return f'YOL {ad} {prof} {type(e).__name__}'
    f=d['features'][0]; p=f['properties']; w=p['extras']['waytypes']['summary'] if 'waytypes' in p.get('extras',{}) else p['extras'].get('waytype',{}).get('summary')
    v=[round(x['distance']/1000,1) for x in w if x['value']==9]
    v2=[x['name'] for g in p['segments'] for x in g['steps'] if 'ap' in x['name'] and ('skel' in x['name'] or 'Vapur' in x['name'] or 'eribot' in x['name'])][:6]
    return f"YOL {ad} {prof} {p['summary']['distance']/1000:.1f} km {p['summary']['duration']/3600:.1f} sa vapur_km {v} {v2} nokta {len(f['geometry']['coordinates'])} {len(b)//1024}KB {time.time()-t:.1f}sn"
L=[]
for p in ('cycling-regular','foot-walking'):
    L+=[('Y-R',p,[Y,R],{}),('Y-B-U-R',p,[Y,B,U,R],{}),('U-R',p,[U,R],{}),('Y-Kadikoy',p,[Y,KD],{}),('Y-BU-Kadikoy',p,[Y,B,U,KD],{}),('U-Izmit',p,[U,(29.94,40.765)],{}),('U-Izmit-vapursuz',p,[U,(29.94,40.765)],{'options':{'avoid_features':['ferries']}}),('U-R-vapursuz',p,[U,R],{'options':{'avoid_features':['ferries']}})]
with ThreadPoolExecutor(4) as x:
    for r in x.map(s,L): print(r)
