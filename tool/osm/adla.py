import json, urllib.parse, urllib.request, sys, concurrent.futures as cf, time
UA={"User-Agent":"mola-data/1.0 (github.com/meczupsanat/mola)"}
W="""Kız Kulesi|Dolmabahçe Saat Kulesi|Galata Köprüsü|Fener Rum Lisesi|Yanbol Sinagogu|Feshane|Çiçek Pasajı|Galatasaray Hamamı|Çemberlitaş Hamamı|Ayasofya Hürrem Sultan Hamamı|Süleymaniye Hamamı|Kılıç Ali Paşa Hamamı|Çinili Hamam|Selimiye Kışlası|Çinili Köşk|Soğukçeşme Sokağı|Büyük Postane|İstanbul PTT Müzesi|Hünkâr Kasrı|II. Mahmud Türbesi|Yenikapı Mevlevihanesi|Kamondo Merdivenleri|Botter Apartmanı|Narmanlı Han|Mısır Apartmanı|Tünel (İstanbul)|Belgrad Ormanı|Telli Baba|Yarımburgaz Mağarası|Fethi Paşa Korusu|Validebağ Korusu|Orhan Kemal Müzesi|Beşiktaş JK Müzesi|İstanbul İtfaiye Müzesi|Darphane-i Âmire|Suriye Pasajı|Avrupa Pasajı|Hazzopulo Pasajı|Atlas Pasajı|İstanbul Sinema Müzesi|Rumeli Han|Bulgur Palas|Mermerkule|Anemas Zindanları|Yılanlı Sütun|Milyon Taşı|Uzunkemer|Perili Köşk|Büyük Yeni Han|Vezir Hanı|Cibali Tütün Fabrikası|Fransız Geçidi|Kont Ostrorog Yalısı|Hekimbaşı Salih Efendi Yalısı|Kuleli Askerî Lisesi|Simkeşhane|Haliç Köprüsü|15 Temmuz Şehitler Köprüsü|Galata Rıhtımı|Tarihi Bomonti Bira Fabrikası|Meşher|Vlaherna Sarayı|Arap Camii|Taksim Meydanı|Cumhuriyet Müzesi|Kuzguncuk|Akaretler Sıraevleri|Mısır Konsolosluğu|Taksim Maksemi|Tophane-i Âmire|Tophane Saat Kulesi|Etfal Hastanesi Saat Kulesi|Nusretiye Saat Kulesi|Yıldız Saat Kulesi|İstanbul Tarım Müzesi|Heybeliada Deniz Lisesi|Burmalı Mescit|Ayasofya Tarih ve Deneyim Müzesi|Haydarpaşa Garı|Pera Palace Hotel|Sirkeci Garı""".split("|")
def al(u,d=None):
    return json.load(urllib.request.urlopen(urllib.request.Request(u,d,UA),timeout=50))
def viki(t):
    for i in range(3):
        try:
            u="https://tr.wikipedia.org/w/api.php?"+urllib.parse.urlencode(dict(action="query",format="json",prop="extracts|coordinates|pageprops",explaintext=1,exsectionformat="plain",exchars=1100,redirects=1,titles=t))
            p=list(al(u)["query"]["pages"].values())[0]
            c=(p.get("coordinates") or [{}])[0]
            return ["V",t,p.get("title"),"missing" in p,c.get("lat"),c.get("lon"),p.get("pageprops",{}).get("wikibase_item"),(p.get("extract") or "").replace("\n"," ")]
        except Exception as x: time.sleep(2)
    return ["V",t,"HATA"]
def osm():
    ad="|".join(sorted({x.replace(" (İstanbul)","").split(" ")[0] if False else x.replace(" (İstanbul)","") for x in W if x not in("Kuzguncuk","Taksim Meydanı","Meşher")}))
    ad+="|Hürrem Sultan Hamam|Casa Botter|Tarihi Galatasaray Hamam|Fener Rum|Hünkar Kasr|Mahmut Türbe|Mahmud Türbe|Botter|Darphane|Beşiktaş.*Müze|İtfaiye Müze|Camondo|Kamondo|Kristal İstanbul|Feshane|PTT Müze|Millet Bahçesi Ok"
    q=f'[out:json][timeout:45];nwr["name"~"^({ad})",i]["highway"!~"^(bus_stop|residential|service)$"]["shop"!~"."](40.8,28.6,41.25,29.2);out center tags;'
    for i in range(4):
        for u in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass.kumi.systems/api/interpreter"):
            try:
                r=al(u,urllib.parse.urlencode({"data":q}).encode())["elements"]
                o=[]
                for e in r:
                    c=e.get("center",e); t=e["tags"]
                    o.append(["O",e["type"][0]+str(e["id"]),round(c["lat"],6),round(c["lon"],6),{k:t[k] for k in t if k in("name","historic","amenity","tourism","building","man_made","opening_hours","wheelchair","wikidata","addr:street","leisure","natural","railway","access","fee")}])
                return o
            except Exception as x: print("olmadı",u,str(x)[:80])
        time.sleep(8)
    return []
with cf.ThreadPoolExecutor(6) as p:
    f=p.submit(osm)
    for r in p.map(viki,W): print("BUL",json.dumps(r,ensure_ascii=False))
    for r in f.result(): print("BUL",json.dumps(r,ensure_ascii=False))
