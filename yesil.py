import json,os,urllib.request,urllib.error,math
from concurrent.futures import ThreadPoolExecutor
U="https://api.heigit.org/openrouteservice/v2/directions/foot-walking/geojson"
P={"KONTROL Heidelberg":((8.6724,49.4034),(8.7153,49.4106)),
"Taksim-Dolmabahce":((28.9850,41.0369),(29.0000,41.0391)),
"Sultanahmet-Gulhane-Sirkeci":((28.9768,41.0057),(28.9764,41.0150)),
"Besiktas-Ortakoy (Yildiz Parki)":((29.0070,41.0422),(29.0269,41.0473)),
"Nisantasi-Macka-Dolmabahce":((28.9940,41.0520),(28.9975,41.0395)),
"Emirgan-Istinye":((29.0555,41.1085),(29.0560,41.1140)),
"Kadikoy-Fenerbahce":((29.0235,40.9905),(29.0370,40.9700)),
"Fatih-Edirnekapi":((28.9499,41.0196),(28.9357,41.0293)),
"Gaziantep Kale-Masal Parki":((37.3834,37.0663),(37.3620,37.0680)),
"Gaziantep Kale-Zeugma":((37.3834,37.0663),(37.3815,37.0755)),
"Mersin Marina-Muze":((34.5720,36.7700),(34.6013,36.7815)),
"Mersin Sahil-Ulu Cami":((34.6180,36.7880),(34.6296,36.7968))}
def sor(ab,op):
    g={"coordinates":[list(ab[0]),list(ab[1])],"extra_info":["green","noise","waytype"],"instructions":False}
    if op: g["options"]={"profile_params":{"weightings":op}}
    for govde in (g,{**g,"extra_info":["waytype"]}):
        r=urllib.request.Request(U,json.dumps(govde).encode(),{"Authorization":os.environ["ORS_KEY"],"Content-Type":"application/json"})
        try:
            with urllib.request.urlopen(r,timeout=40) as c:
                return json.load(c),c.headers.get("x-ratelimit-limit"),None if govde is g else "extra yok"
        except urllib.error.HTTPError as e: h=f"{e.code} {e.read()[:200]!r}"
        except Exception as e: h=type(e).__name__
    return None,None,h
def ozet(j):
    f=j["features"][0]; p=f["properties"]; o=[round(p["summary"]["distance"]),round(p["summary"]["duration"]/60)]
    for k in("green","noise"):
        s=(p.get("extras",{}).get(k) or {}).get("summary",[])
        t=sum(x["distance"] for x in s); o.append(round(sum(x["value"]*x["distance"] for x in s)/t,2) if t else None)
        o.append(sorted({x["value"] for x in s}))
    return o,f["geometry"]["coordinates"]
def fark(a,b):
    d=lambda p,q:math.hypot((p[1]-q[1])*111000,(p[0]-q[0])*84000)
    def ara(l):
        r=[]
        for p,q in zip(l,l[1:]):
            n=max(1,int(d(p,q)/20)); r+=[(p[0]+(q[0]-p[0])*i/n,p[1]+(q[1]-p[1])*i/n) for i in range(n)]
        return r or l
    A,B=ara(a),ara(b); return round(100*sum(min(d(p,q) for q in A)>40 for p in B)/len(B))
def is_(ad):
    L=[]; n=None
    for t,op in (("normal",None),("yesil",{"green":1.0}),("sakin",{"quiet":1.0})):
        j,lim,h=sor(P[ad],op)
        if not j: L.append(f"BUL {ad} | {t} | HATA {h}"); continue
        o,g=ozet(j)
        if t=="normal": n=g
        L.append(f"BUL {ad} | {t} | {o[0]} m {o[1]} dk | yesil {o[2]} {o[3]} | gurultu {o[4]} {o[5]} | farkli %{fark(n,g) if n else '-'} | {h or ''} kota {lim}")
    return L
with ThreadPoolExecutor(3) as x:
    for l in x.map(is_,P): print("\n".join(l),flush=True)
