import os,json,urllib.request,urllib.parse,urllib.error
T=os.environ['T']
Y=(28.950,41.0045); R=(37.8380,37.2720); M=(34.6270,36.7950)
B=(29.0076,41.0409); U=(29.0155,41.0279); K=(29.0250,40.9910)
def s(ad,prof,pts,**q):
    c=';'.join(f'{x},{y}' for x,y in pts)
    p={'geometries':'geojson','overview':'full','steps':'true','language':'tr','access_token':T,**q}
    u=f'https://api.mapbox.com/directions/v5/mapbox/{prof}/{c}?'+urllib.parse.urlencode(p)
    try:
        d=json.loads(urllib.request.urlopen(u,timeout=60).read())
    except urllib.error.HTTPError as e:
        print('YOL',ad,prof,e.code,e.read()[:200]); return
    except Exception as e: print('YOL',ad,prof,type(e).__name__); return
    if not d.get('routes'): print('YOL',ad,prof,d.get('code'),d.get('message')); return
    for r in d['routes']:
        st=[x for l in r['legs'] for x in l['steps']]
        f=[(x.get('name'),round(x['distance'])) for x in st if x['mode']=='ferry']
        print('YOL',ad,prof,round(r['distance']/1000,1),'km',round(r['duration']/3600,1),'sa bacak',len(r['legs']),'vapur',f,'nokta',len(r['geometry']['coordinates']),'not',[n.get('subtype') for n in r.get('notifications',[])][:3])
for prof in ('cycling','walking'):
    s('Yenikapi-Rumkale',prof,[Y,R])
    s('ayni-vapursuz',prof,[Y,R],exclude='ferry')
    s('B-U',prof,[B,U])
    s('sessiz',prof,[Y,B,U,R],waypoints='0;3')
    s('U-Rumkale',prof,[U,R]); s('U-Rumkale-vapursuz',prof,[U,R],exclude='ferry')
    s('Yenikapi-Mersin',prof,[Y,M])
    s('Yenikapi-Kadikoy',prof,[Y,K]); s('Yenikapi-Kadikoy-BU',prof,[Y,B,U,K],waypoints='0;3')
    s('U-Ankara',prof,[U,(32.86,39.92)]); s('U-Izmit',prof,[U,(29.94,40.765)]); s('U-Bolu',prof,[U,(31.6,40.735)])
