"""OSM ham verisini eler, puanlar; özet ve aday listeleri çıkarır.
Kullanım: python3 -I isle.py <ham_klasoru> <mola_klasoru> <cikti.json>
"""
import json, math, re, sys, glob, os, unicodedata

HAM, MOLA, CIKTI = sys.argv[1], sys.argv[2], sys.argv[3]
YIL = 2026

# İl sınırı (lib/veri/sehir_sinirlari.dart); komşu ilin yeri girmez.
def halkalar(ad):
    t = open(os.path.join(MOLA, "lib/veri/sehir_sinirlari.dart"), encoding="utf-8").read()
    g = t[t.index(f"const {ad} ="):]
    g = g[:g.index("\n];")]
    return [[(float(a), float(b)) for a, b in re.findall(r"LatLng\(([\d.]+), ([\d.]+)\)", h)]
            for h in g.split("\n  [")[1:]]

def icinde(hs, la, lo):
    for h in hs:
        ic = False
        for (a, b), (c, d) in zip(h, h[1:] + h[:1]):
            if (b > lo) != (d > lo) and la < (c - a) * (lo - b) / (d - b) + a:
                ic = not ic
        if ic:
            return True
    # Sınır çizgisi kabadır; kıyı köyleri (Garipçe, Kilyos, Rumelifeneri)
    # dışarıda kalmasın diye uygulamadaki pay (PilotBolge.sinirPayiMetre) verilir.
    kx, ky = 111320 * math.cos(math.radians(la)), 110574
    for h in hs:
        for (a, b), (c, d) in zip(h, h[1:] + h[:1]):
            x1, y1 = (b - lo) * kx, (a - la) * ky
            dx, dy = (d - b) * kx, (c - a) * ky
            uz = dx * dx + dy * dy
            t = 0 if uz == 0 else max(0, min(1, -(x1 * dx + y1 * dy) / uz))
            if math.hypot(x1 + t * dx, y1 + t * dy) <= 2000:
                return True
    return False

ISTANBUL = halkalar("istanbulSiniri")
# 18 Aralık çekiminin kutusu: içindekiler o gün elendi, yeniden gelmez.
ESKI_KUTU = (40.95, 28.05, 41.20, 29.08)

BOLGE = {
    "istanbul": (41.0082, 28.9784, 110000),
    "gaziantep": (37.0664024, 37.383503, 30000),
    "mersin": (36.7955, 34.62, 15000),
}

def mesafe(a, b, c, d):
    r = 6371000
    p1, p2 = math.radians(a), math.radians(c)
    dp, dl = p2 - p1, math.radians(d - b)
    h = math.sin(dp/2)**2 + math.cos(p1)*math.cos(p2)*math.sin(dl/2)**2
    return 2*r*math.asin(math.sqrt(h))

def sade(s):
    s = s.lower().replace("ı", "i").replace("İ", "i")
    s = unicodedata.normalize("NFKD", s)
    s = "".join(ch for ch in s if not unicodedata.combining(ch))
    s = re.sub(r"[^a-z0-9 ]", " ", s)
    for k in ["camii", "cami", "mosque", "muzesi", "museum", "parki", "park", "korusu", "kilisesi", "church", "hamami", "cesmesi", "turbesi", "sarayi", "kasri"]:
        s = re.sub(rf"\b{k}\b", " ", s)
    return " ".join(s.split())

# Mevcut yerler
mevcut = []
for f in glob.glob(os.path.join(MOLA, "lib/veri/mekanlar/*.dart")) + [os.path.join(MOLA, "lib/veri/ornek_mekanlar.dart")]:
    if os.path.basename(f).startswith("osm_dogu"):
        continue  # bu betikle üretilen dosya
    t = open(f, encoding="utf-8").read()
    # Alanların sırası dosyadan dosyaya değişir; her kayıt kendi içinde okunur.
    for blok in re.split(r"\n  Mekan\(", t)[1:]:
        i = re.search(r"\bid:\s*'([^']+)'", blok)
        ad = re.search(r"\bad:\s*'((?:[^'\\]|\\.)*)'", blok)
        k = re.search(r"\bkonum:\s*(?:const )?LatLng\(\s*([\d.]+),\s*([\d.]+)", blok)
        if i and ad and k:
            mevcut.append((i.group(1), ad.group(1).replace("\\'", "'"), float(k.group(1)), float(k.group(2))))

def yil_bul(t):
    for k in ("start_date", "construction_date", "year_of_construction"):
        v = t.get(k)
        if not v:
            continue
        m = re.search(r"(\d{3,4})", v)
        if m:
            return int(m.group(1))
        m = re.search(r"C(\d{1,2})", v)
        if m:
            return (int(m.group(1)) - 1) * 100 + 50
    return None

# Müslüm'ün çıkardığı yeni ibadethaneler (24 Aralık 2026): Taksim, Marmara
# İlahiyat ve Şahinbey Millet camileri. Büyük Çamlıca seyir yeri olarak kalır.
# w309046229: Balino Panayia, istanbul_hatti.dart içinde elle yazılı.
CIKARILAN = {"w865322627", "w366439346", "r15509376", "w309046229",
             # aynı yerin ikinci kaydı (1 Ocak 2027)
             "w1143925673", "w1356249624", "w218505568"}
ATLA_MEMORIAL = {"plaque", "blue_plaque", "stolperstein", "bench", "tree", "stone", "war_memorial_plaque"}
ATLA_HISTORIC = {"boundary_stone", "milestone", "wayside_cross", "wayside_shrine", "yes", "district", "heritage", "highwater_mark", "cannon", "anchor", "aircraft", "locomotive", "railway_car", "ship", "tank", "vehicle", "optical_telegraph", "pillory", "gallows", "street_lamp", "police_call_box", "creamery", "lime_kiln", "charcoal_pile", "farm"}
ESKI_TUR = {"archaeological_site": 3, "castle": 3, "fort": 3, "city_gate": 3, "citywalls": 3, "aqueduct": 3, "ruins": 3, "tumulus": 3, "tomb": 2, "fountain": 2, "mosque": 2, "church": 2, "monastery": 2, "caravanserai": 3, "bath": 2, "manor": 2, "palace": 3, "bridge": 2, "tower": 2, "building": 1, "monument": 1, "memorial": 0, "cistern": 3, "synagogue": 2, "mausoleum": 2}
YEREL_TUR = {"fountain", "bath", "caravanserai", "castle", "tomb", "manor", "palace", "cistern", "city_gate", "citywalls", "aqueduct"}
TR = {
    "archaeological_site": "ören yeri", "castle": "kale", "fort": "tabya", "city_gate": "kent kapısı",
    "citywalls": "sur", "aqueduct": "su kemeri", "ruins": "kalıntı", "tumulus": "tümülüs",
    "tomb": "türbe", "fountain": "çeşme", "mosque": "cami", "church": "kilise", "monastery": "manastır",
    "caravanserai": "han", "bath": "hamam", "manor": "köşk", "palace": "saray", "bridge": "köprü",
    "tower": "kule", "building": "tarihî yapı", "monument": "anıt", "memorial": "anıt",
    "cistern": "sarnıç", "synagogue": "sinagog", "mausoleum": "türbe",
}
EN = {
    "ören yeri": "archaeological site", "kale": "castle", "tabya": "fortification", "kent kapısı": "city gate",
    "sur": "city wall", "su kemeri": "aqueduct", "kalıntı": "ruin", "tümülüs": "tumulus", "türbe": "tomb",
    "çeşme": "fountain", "cami": "mosque", "kilise": "church", "manastır": "monastery", "han": "inn",
    "hamam": "bath house", "köşk": "mansion", "saray": "palace", "köprü": "bridge", "kule": "tower",
    "tarihî yapı": "historic building", "anıt": "monument", "sarnıç": "cistern", "sinagog": "synagogue",
    "müze": "museum", "galeri": "gallery", "seyir noktası": "viewpoint", "park": "park", "koru": "grove",
    "tabiat alanı": "nature area", "sahne": "stage", "kültür merkezi": "cultural centre", "çarşı": "bazaar",
    "pazar yeri": "market place", "ibadet yeri": "place of worship", "lokanta": "restaurant",
    "kafe": "café", "pastane": "patisserie", "sosyal tesis": "municipal café", "konser salonu": "concert hall",
    "tarihî yer": "historic site", "yapı": "building",
}

def sinif(t):
    """(tur, tr_ad, alt) ya da None."""
    a, h, to, le, sh = t.get("amenity"), t.get("historic"), t.get("tourism"), t.get("leisure"), t.get("shop")
    ad = t.get("name", "")
    if a in ("restaurant", "cafe", "fast_food", "ice_cream", "pub", "bar") or sh in ("pastry", "confectionery", "bakery", "coffee", "tea", "spices", "deli"):
        # Çay bahçesi kendiliğinden girmez; Kültür Kriteri'ne uyan (eski,
        # hikâyesi olan) yer elle eklenir (Müslüm, 24 Aralık 2026).
        if re.search(r"sosyal tesis|beltur", ad, re.I):
            return ("molaNoktasi", "sosyal tesis", "yemek")
        tr = "pastane" if sh in ("pastry", "confectionery", "bakery") else "kafe" if a in ("cafe", "ice_cream") or sh in ("coffee", "tea") else "lokanta"
        return ("molaNoktasi", tr, "yemek")
    if to == "museum":
        return ("muze", "müze", "muze")
    if to == "gallery" or a == "arts_centre":
        return ("sanatSahne", "galeri" if to == "gallery" else "kültür merkezi", "sanat")
    if a in ("theatre", "concert_hall"):
        return ("sanatSahne", "sahne" if a == "theatre" else "konser salonu", "sahne")
    if to == "viewpoint":
        return ("seyirNoktasi", "seyir noktası", "seyir")
    if a == "marketplace" or sh == "bazaar" or h in ("bazaar", "bedesten"):
        return ("carsiPazar", "çarşı" if (h or "bedesten" in ad.lower() or "çarşı" in ad.lower()) else "pazar yeri", "carsi")
    if a == "place_of_worship":
        rel = t.get("religion")
        tr = {"muslim": "cami", "christian": "kilise", "jewish": "sinagog"}.get(rel, "ibadet yeri")
        if "mescid" in ad.lower():
            tr = "cami"
        return ("tarihiAlan", tr, "ibadet")
    if h:
        if h in ATLA_HISTORIC or (h == "memorial" and t.get("memorial") in ATLA_MEMORIAL):
            return None
        return ("tarihiAlan", TR.get(h, "tarihî yer"), "tarihi")
    if le in ("park", "garden", "nature_reserve") or t.get("boundary") == "protected_area":
        tr = "koru" if re.search(r"koru|orman", ad, re.I) else "tabiat alanı" if (le == "nature_reserve" or t.get("boundary")) else "park"
        return ("dogaAlani", tr, "doga")
    if to == "attraction":
        return ("tarihiAlan", "tarihî yer", "cazibe")
    if "heritage" in t:
        return ("tarihiAlan", "tarihî yapı", "tarihi")
    return None

def puanla(t, s):
    tur, tr, alt = s
    h = t.get("historic")
    yil = yil_bul(t)
    wiki = "wikipedia" in t or "wikidata" in t
    trwiki = t.get("wikipedia", "").startswith("tr:")
    tescil = "heritage" in t or "ref:tr:kulturenvanteri" in t
    # derinlik
    if yil and YIL - yil >= 300: d = 3
    elif yil and YIL - yil >= 100: d = 2
    elif yil and YIL - yil >= 50: d = 1
    else:
        d = ESKI_TUR.get(h, 0)
        if alt == "muze": d = max(d, 2)
        if alt == "ibadet" and tescil: d = max(d, 2)
        if alt in ("sahne", "sanat"): d = max(d, 1)
    d = min(d, 3)
    r = 2 if tescil else (1 if wiki else 0)
    if alt == "muze" and re.search(r"bakanl|ministry", t.get("operator", ""), re.I): r = 2
    y = (1 if trwiki else 0) + (1 if (h in YEREL_TUR or tr in ("çarşı", "hamam", "han", "çeşme", "türbe")) else 0)
    hk = (1 if wiki else 0) + (1 if (t.get("architect") or t.get("description") or t.get("inscription") or yil) else 0)
    oz = 0 if tr in ("park", "cami", "ibadet yeri", "lokanta", "kafe", "tarihî yer", "anıt", "pazar yeri") else 1
    if tr == "cami" and (yil and yil < 1800): oz = 1
    return [d, r, min(y, 2), min(hk, 2), oz]

def doga_girer(t, s):
    ad = t.get("name", "")
    if s[2] == "seyir":
        return True
    if "wikidata" in t or "wikipedia" in t:
        return True
    return bool(re.search(r"koru|orman|tabiat|millet bahçe|botanik|arboretum|mesire|kent park|şehir park|sahil park|vadi|gölet|adası", ad, re.I))

def ibadet_girer(t):
    yil = yil_bul(t)
    return ("heritage" in t) or ("wikidata" in t) or ("wikipedia" in t) or (yil is not None and yil < 1923) or ("historic" in t)

def ozet_yaz(t, s):
    tur, tr, alt = s
    yil = yil_bul(t)
    parca = []
    if yil:
        sv = t.get("start_date", "")
        parca.append(f"{yil} yılından" if re.fullmatch(r"\d{4}", sv or str(yil)) else f"yaklaşık {yil} yılından")
    tr_cap = tr
    cumle = (" ".join(parca) + " kalma bir " + tr_cap) if parca else tr_cap[0].upper() + tr_cap[1:]
    if not parca:
        cumle = cumle
    cumle += "."
    ek = []
    if t.get("architect"):
        ek.append(f"Mimarı: {t['architect']}.")
    if "heritage" in t:
        ek.append("Tescilli kültür varlığı.")
    if parca:
        cumle = cumle[0].upper() + cumle[1:]
    ozet = " ".join([cumle] + ek)
    en_tur = EN.get(tr, "place")
    en = (f"A {en_tur} dating from {yil}." if yil else f"{en_tur[0].upper()+en_tur[1:]}.")
    if t.get("architect"):
        en += f" Architect: {t['architect']}."
    if "heritage" in t:
        en += " Registered cultural heritage."
    return ozet, en

def wiki_var(t):
    return "wikidata" in t or "wikipedia" in t

def ad_sec(t):
    return t.get("name:tr") or t.get("name")

cikti = {"harita": [], "elle": [], "aday_yemek": [], "girmez": [], "sayac": {}}
gorulen = []
for b, (la0, lo0, r0) in BOLGE.items():
    yol = os.path.join(HAM, f"{b}.json")
    if not os.path.exists(yol):
        continue
    el = json.load(open(yol, encoding="utf-8"))["elements"]
    say = {"ham": len(el), "adsiz": 0, "disarida": 0, "uymaz": 0, "tekrar_mevcut": 0, "tekrar_ic": 0, "harita": 0, "elle": 0, "girmez": 0, "aday_yemek": 0}
    for x in el:
        t = x.get("tags", {})
        ad = ad_sec(t)
        if not ad:
            say["adsiz"] += 1; continue
        if "lat" in x: la, lo = x["lat"], x["lon"]
        elif "center" in x: la, lo = x["center"]["lat"], x["center"]["lon"]
        else: continue
        if mesafe(la0, lo0, la, lo) > r0:
            say["disarida"] += 1; continue
        if b == "istanbul" and (not icinde(ISTANBUL, la, lo) or (
                ESKI_KUTU[0] <= la <= ESKI_KUTU[2] and ESKI_KUTU[1] <= lo <= ESKI_KUTU[3])):
            say["disarida"] += 1; continue
        if f"{x['type'][0]}{x['id']}" in CIKARILAN:
            say["uymaz"] += 1; continue
        s = sinif(t)
        if not s:
            say["uymaz"] += 1; continue
        if s[2] == "ibadet" and not ibadet_girer(t):
            say["uymaz"] += 1; continue
        if s[2] == "doga" and not doga_girer(t, s):
            say["uymaz"] += 1; continue
        if s[2] == "sahne" and not ("wikidata" in t or "wikipedia" in t or "heritage" in t or yil_bul(t) or re.search(r"devlet|şehir tiyatro|opera|senfoni|kültür merkezi|akm|belediye", ad, re.I)):
            say["uymaz"] += 1; continue
        if re.search(r"\bavm\b|mall|otel|hotel|sinema|cinema|cinemaximum", ad, re.I) and s[2] in ("sahne", "sanat"):
            say["uymaz"] += 1; continue
        sa = sade(ad)
        tekrar = False
        for (mid, mad, mla, mlo) in mevcut:
            dd = mesafe(la, lo, mla, mlo)
            ms = sade(mad)
            if dd < 60 or (dd < 400 and sa and ms and (sa in ms or ms in sa)):
                tekrar = True; break
        if tekrar:
            say["tekrar_mevcut"] += 1; continue
        for g in gorulen:
            dd = mesafe(la, lo, g["lat"], g["lon"])
            if (dd < 200 and sa == sade(g["ad"])) or dd < 15:
                tekrar = True
                # daha zengin olanı tut
                if len(t) > g["_n"]:
                    g.update(_n=len(t))
                break
        if tekrar:
            say["tekrar_ic"] += 1; continue
        p = puanla(t, s)
        oz, en = ozet_yaz(t, s)
        k = {
            "osm": f"{x['type'][0]}{x['id']}", "bolge": b, "ad": ad, "tur": s[0], "tr": s[1], "alt": s[2],
            "lat": round(la, 7), "lon": round(lo, 7), "puan": p, "toplam": sum(p),
            "ozet": oz, "en": en, "wikidata": t.get("wikidata"), "wikipedia": t.get("wikipedia"),
            "kapali": bool(re.search(r"disused|abandoned", " ".join(t.keys()))),
            "adres": ", ".join(v for v in [t.get("addr:street", "") + (" " + t["addr:housenumber"] if t.get("addr:housenumber") else ""), t.get("addr:district") or t.get("addr:suburb", ""), t.get("addr:city", "")] if v.strip()),
            "_n": len(t), "etiket": t,
        }
        gorulen.append(k)
        if s[2] == "yemek":
            cikti["aday_yemek"].append(k); say["aday_yemek"] += 1
        elif s[2] == "seyir" and not (wiki_var(t) or re.search(r"tepe|seyir|manzara|teras|bayır|sırt|koru|kule|çamlıca|park|tarih", ad, re.I)):
            cikti["elle"].append(k); say["elle"] += 1
        elif s[2] in ("doga", "seyir"):
            cikti["harita"].append(k); say["harita"] += 1
        elif s[2] == "muze" and wiki_var(t):
            if re.search(r"tussaud|müdürlüğü|wax", ad, re.I):
                cikti["elle"].append(k); say["elle"] += 1
            else:
                cikti["harita"].append(k); say["harita"] += 1
        elif ((s[2] in ("tarihi", "sahne", "sanat", "carsi") and wiki_var(t)) or (s[2] == "ibadet" and ("wikipedia" in t or "heritage" in t or (yil_bul(t) or 9999) < 1923))) and not re.search(r"tussaud|müdürlüğü|wax|avm|otel|hotel|sinema|file market|\bbim\b|migros|a101|carrefour", ad, re.I):
            cikti["harita"].append(k); say["harita"] += 1
        elif k["toplam"] >= 7:
            cikti["harita"].append(k); say["harita"] += 1
        elif k["toplam"] >= 5 or (k["toplam"] == 4 and s[2] == "tarihi"):
            cikti["elle"].append(k); say["elle"] += 1
        else:
            say["girmez"] += 1; cikti["girmez"].append(k)
    cikti["sayac"][b] = say
for lst in ("harita", "elle", "aday_yemek", "girmez"):
    for k in cikti[lst]:
        k.pop("_n", None)
json.dump(cikti, open(CIKTI, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(json.dumps(cikti["sayac"], ensure_ascii=False, indent=1))
import collections
for lst in ("harita", "elle", "aday_yemek"):
    c = collections.Counter((k["bolge"], k["tr"]) for k in cikti[lst])
    print(lst, len(cikti[lst]), sorted(c.items(), key=lambda z: -z[1])[:40])
