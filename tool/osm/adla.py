import json, urllib.parse, urllib.request, time
UA={"User-Agent":"mola-data/1.0 (github.com/meczupsanat/mola)"}
IST="Hasanpaşa|Çiya|Develi|Sarmacı|Fener İşkembe|İşkembeci|Nuri Toplar|Kurukahvecioğlu|Malta Kuru|Küveloğlu|Lades|Kök Kardeş|Nato Lok|Matbah|Deraliye|Özcan Turşu|Petek Turşu|Asri Turşu|Soydan|Yaman Turşu|Paçacı|Sabırtaşı|Sabirtasi|Safa Mey|Şehzade.*Ca[ğg]|Kuzguncuk Fırın|Odabaşı|Ortaköy Helva|Yeniköy Kahve|Roma Dondurma|Yakup|Karaköy Poğaça|Galata Fırın|Galata Simit|Boğazkesen|Cihangir.*Simit|Beşçeşmeler|Özsüt|Eyüp.*Muhallebi|Göreme Muhallebi|Day Day|Kafe Ara|Ara Kafe|Hayvore|Çiğ ?börek|Yeniköy Börek|Giritli|Unkapanı Pilav|Mısır Çarşısı|Barbaros Yoğurt|Kıztaşı Muhallebi|Zeynel Muhallebi|Çengelköy.*Börek|Çınaraltı|Pierre Loti|Piyer Loti|Bambi|Şampiyon Kokoreç|Neolokal|Balkan Lok|Lale İşkembe|Kiva|Tarihi Karadeniz|Konyalı|Borsa Lok|Şahin Lok|Balıkçı Sabahattin|Karaköy Lokantası|Lades|Helvacı|Koska|Bebek Kahve|Saray Muhallebi|Pilavcı|Brezilya|Fazıl Bey|Ali Usta"
GAZ="Abdo|Bayaz|Hışva|Ömer Güllü|Tahin|Sakıp|Sakıb|Bey Kebap|Hacı Baba|Udma|Çelebioğlu|Çağdaş Tat|Kelebek|Omaç|Katmer|Metanet|Emine Göğüş|Eyüpoğlu|Eyüboğlu|Bakır Eser|Kültür Tarihi|Baydar|Gar "
MER="Gastronomi|Ziya Efendi|Hasan Usta|Göçtü|Ada Kebap|Bedii|Taarsa|Sarnıç|Yedi Kardeş|Kardeşler|Murat Usta|Balıkçı Kadir|Cezerye|Künefe|Dağpazarı|Al Oda|Alaoda|Arsinoe|Titiopolis|Sağlıklı|Roma Yolu"
def al(q):
    for i in range(4):
        for u in ("https://overpass-api.de/api/interpreter","https://overpass.private.coffee/api/interpreter","https://overpass.kumi.systems/api/interpreter"):
            try: return json.load(urllib.request.urlopen(urllib.request.Request(u,urllib.parse.urlencode({"data":q}).encode(),UA),timeout=70))["elements"]
            except Exception as x: print("olmadı",u,str(x)[:80])
        time.sleep(8)
    return []
F=['["amenity"~"restaurant|cafe|fast_food|bar|pub|ice_cream|marketplace"]','["shop"]','["craft"]']
G=['["tourism"]','["historic"]','["amenity"~"place_of_worship|restaurant|cafe|fast_food"]','["shop"]']
for s,ad,bb,fl in (("I",IST,"40.8,28.6,41.25,29.25",F),("G",GAZ,"37.02,37.3,37.12,37.45",G),("M",MER,"36.2,32.8,37.2,35.0",G)):
    q="[out:json][timeout:60];("+"".join(f'nwr["name"~"{ad}",i]{f}({bb});' for f in fl)+");out center tags;"
    for e in al(q):
        c=e.get("center",e); t=e["tags"]
        print("BUL",json.dumps([s,e["type"][0]+str(e["id"]),round(c["lat"],6),round(c["lon"],6),{k:t[k] for k in t if k in("name","amenity","shop","craft","cuisine","historic","tourism","opening_hours","wheelchair","addr:street","addr:housenumber","start_date","wikidata","website","diet:vegetarian")}],ensure_ascii=False))
