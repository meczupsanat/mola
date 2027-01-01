import json,os,subprocess,threading,time,urllib.request,urllib.error
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
from concurrent.futures import ThreadPoolExecutor
class H(BaseHTTPRequestHandler):
    def do_POST(s):
        s.send_response(200); s.end_headers(); s.wfile.write(b'1')
    def log_message(*a): pass
sv=ThreadingHTTPServer(('127.0.0.1',9001),H); threading.Thread(target=sv.serve_forever,daemon=True).start()
p=subprocess.Popen(['deno','run','--allow-net','--allow-env','index.ts'],env={**os.environ,'SUPABASE_URL':'http://127.0.0.1:9001','SUPABASE_ANON_KEY':'x'},stdout=subprocess.DEVNULL,stderr=subprocess.STDOUT)
time.sleep(4)
Y=[28.950,41.0045]; R=[37.8380,37.2720]; M=[34.6270,36.7950]; B=[29.0076,41.0409]; U=[29.0155,41.0279]; K=[29.0250,40.9910]; AY=[28.98,41.0086]
def s(a):
    ad,prof,pts,ek=a; t=time.time()
    try:
        r=urllib.request.Request('http://127.0.0.1:8000/',data=json.dumps({'profil':prof,'coordinates':pts,'language':'tr',**ek}).encode(),headers={'Authorization':'x','Content-Type':'application/json'})
        b=urllib.request.urlopen(r,timeout=60).read(); d=json.loads(b)
    except urllib.error.HTTPError as e: return f'YOL {ad} {prof} {e.code} {e.read()[:200]}'
    except Exception as e: return f'YOL {ad} {prof} {type(e).__name__}'
    o=[]
    for f in d['features']:
        q=f['properties']; c=f['geometry']['coordinates']
        v=sum(x['distance'] for x in q['extras']['waytype']['summary'] if x['value']==9) if 'waytype' in q['extras'] else sum(x['distance'] for x in q['extras'].get('waytypes',{}).get('summary',[]) if x['value']==9)
        st=[x for g in q['segments'] for x in g['steps']]
        o.append((round(q['summary']['distance']/1000,1),round(q['summary']['duration']/3600,1),'vapur',round(v/1000,1),'adim',len(st),'nokta',len(c)))
    return f'YOL {ad} {prof} {o} ek={list(d["features"][0]["properties"]["extras"])} {len(b)//1024}KB {time.time()-t:.1f}sn'
L=[]
for prof in ('cycling-regular','foot-walking'):
    L+=[('Y-R',prof,[Y,R],{}),('Y-B kara',prof,[Y,B],{'vapursuz':True}),('B-U',prof,[B,U],{}),('U-R kara',prof,[U,R],{'vapursuz':True}),('U-M kara',prof,[U,M],{'vapursuz':True}),('Y-Ayasofya',prof,[Y,AY],{}),('Y-Kadikoy',prof,[Y,K],{})]
L+=[('disari','foot-walking',[Y,[10,50]],{}),('profil','driving-car',[Y,AY],{}),('sandalye uzak','wheelchair',[Y,R],{})]
with ThreadPoolExecutor(4) as x:
    for r in x.map(s,L): print(r,flush=True)
p.kill()
