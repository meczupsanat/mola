import json, urllib.parse, urllib.request, time
UA={"User-Agent":"mola-data/1.0 (github.com/meczupsanat/mola)"}
W="""Süleymaniye Hamamı|Kılıç Ali Paşa Hamamı|Çinili Hamam|Hürrem Sultan Hamamı|Haseki Hürrem Sultan Hamamı|Selimiye Kışlası|Çinili Köşk|Soğukçeşme Sokağı|Belgrad Ormanı|Telli Baba|Yarımburgaz Mağarası|Fethi Paşa Korusu|Validebağ Korusu|Orhan Kemal Müzesi|Beşiktaş JK Müzesi|İtfaiye Müzesi|Darphane-i Amire|Suriye Pasajı|Avrupa Pasajı|Hazzopulo Pasajı|Atlas Sineması|İstanbul Sinema Müzesi|Rumeli Han|Bulgur Palas|Mermerkule|Anemas Zindanları|Yılanlı Sütun|Milyon Taşı|Uzunkemer|Perili Köşk|Büyük Yeni Han|Vezir Hanı|Cibali Tütün Fabrikası|Fransız Geçidi|Kont Ostrorog Yalısı|Hekimbaşı Salih Efendi Yalısı|Kuleli Askerî Lisesi|Simkeşhane|Bomonti Bira Fabrikası|Meşher|Akaretler Sıraevleri|Tophane-i Amire|Tophane Saat Kulesi|Taksim Maksemi|Özel Fener Rum Lisesi|Fener Rum Erkek Lisesi|Tarihî Galatasaray Hamamı|Yeni Cami Hünkâr Kasrı|Kuleli Vaniköy Camii|Vaniköy Camii|Ayasofya Tarih ve Deneyim Müzesi|Kristal İstanbul|Millet Kütüphanesi|Beyazıt Devlet Kütüphanesi|Şehir Hatları|Haliç Tersanesi|Mimar Sinan Köprüsü|Zeyrek Çinili Hamam|Yıldız Hamidiye Saat Kulesi|Gedikpaşa Hamamı""".split("|")
def al(p):
    for i in range(5):
        try: return json.load(urllib.request.urlopen(urllib.request.Request("https://tr.wikipedia.org/w/api.php?"+urllib.parse.urlencode(p),None,UA),timeout=40))
        except Exception as x: print("olmadı",x); time.sleep(6+6*i)
for i in range(0,len(W),20):
    r=al(dict(action="query",format="json",prop="extracts|coordinates|pageprops",explaintext=1,exintro=1,exlimit=20,colimit=50,redirects=1,titles="|".join(W[i:i+20])))
    if not r: continue
    for p in r["query"]["pages"].values():
        c=(p.get("coordinates") or [{}])[0]
        print("BUL",json.dumps(["V",p.get("title"),"missing" in p,c.get("lat"),c.get("lon"),p.get("pageprops",{}).get("wikibase_item"),(p.get("extract") or "").replace("\n"," ")[:900]],ensure_ascii=False))
    time.sleep(3)
