import json, urllib.parse, urllib.request, time, base64
UA={"User-Agent":"mola-data/1.0 (github.com/meczupsanat/mola)"}
def ham(u): return urllib.request.urlopen(urllib.request.Request(u,None,UA),timeout=60).read()
def al(**k):
    k.update(action="query",format="json"); d=json.loads(ham("https://commons.wikimedia.org/w/api.php?"+urllib.parse.urlencode(k)))
    if "error" in d: print("BUL hata",d["error"])
    return d
gor={}
P=dict(prop="imageinfo",iiprop="url|extmetadata|size",iiurlwidth=960)
isler=[dict(generator="categorymembers",gcmtitle="Category:Gaziantep Castle",gcmtype="file",gcmlimit=40),
       dict(generator="search",gsrsearch="Gaziantep Kalesi",gsrnamespace=6,gsrlimit=20),
       dict(generator="search",gsrsearch="Gaziantep Castle museum",gsrnamespace=6,gsrlimit=20)]
for i in isler:
    d=al(**i,**P); pg=d.get("query",{}).get("pages",{}); print("BUL sayi",len(pg),str(d)[:100] if not pg else "")
    for p in pg.values(): gor[p["title"]]=p["imageinfo"][0]
    time.sleep(1)
print("BUL",json.dumps(al(list="categorymembers",cmtitle="Category:Gaziantep Castle",cmtype="subcat",cmlimit=40).get("query"),ensure_ascii=False)[:600])
for t,m in gor.items():
    x=m.get("extmetadata",{})
    print("BUL",json.dumps(["F",t,m.get("thumburl"),x.get("Artist",{}).get("value","")[-120:],x.get("LicenseShortName",{}).get("value"),m["width"],m["height"],x.get("ImageDescription",{}).get("value","")[:160]],ensure_ascii=False))
