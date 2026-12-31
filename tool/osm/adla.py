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
Q={
"G":'''[out:json][timeout:60];(nwr["name"~"Abdo|Özen|Helva|Sakıp|Sakip|Çağdaş|Hacı ?[Bb]aba|Şirehan|Kırkayak",i](37.03,37.33,37.10,37.42);way["highway"]["name"~"Dayı Ahmet|Karagöz C|Bozağa|Kemal Köker|Aydınbaba"](37.03,37.33,37.10,37.42););out center tags;''',
"M":'''[out:json][timeout:60];(nwr["name"~"Kerebi|Hayri|Emin Usta|Mehmet Usta|Bedii|Ada Kebap|Ziya Efendi|Cezerye|İnci|Göksel",i]["highway"!~"."](36.4,34.0,37.0,35.0);way["highway"]["name"~"^(3415|3401)"](36.90,34.87,36.94,34.92););out center tags;'''}
for s,q in Q.items():
    for e in al(q):
        c=e.get("center",e); t=e["tags"]
        print("BUL",json.dumps([s,e["type"][0]+str(e["id"]),round(c["lat"],6),round(c["lon"],6),{k:t[k] for k in t if k in("name","amenity","shop","highway","addr:street","opening_hours")}],ensure_ascii=False))
