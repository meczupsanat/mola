"""Tek seferlik araştırma (24 Aralık 2026): şehir rahatlık puanı için
OpenStreetMap'ten ilçe başına sayımlar (Müslüm'ün 14. maddesi).

Her ilçe için: bank, umumi tuvalet, engelli tuvaleti, içme suyu, çeşme,
park, engelli otoparkı, sokak lambası; ilçenin nüfus ve alan etiketleri.
Çıktı: tool/arastir/cikti/rahatlik.json
"""
import json, os, time, urllib.parse, urllib.request

AYNALAR = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
    "https://overpass.private.coffee/api/interpreter",
]
ILLER = {
    "İstanbul": None,  # bütün ilçeler
    "Gaziantep": ["Şahinbey", "Şehitkamil", "Oğuzeli"],
    "Mersin": ["Akdeniz", "Yenişehir", "Mezitli", "Toroslar"],
}
SAYIMLAR = {
    "bank": 'nwr["amenity"="bench"](area.i);',
    "tuvalet": 'nwr["amenity"="toilets"](area.i);',
    "engelli_tuvalet": 'nwr["amenity"="toilets"]["wheelchair"~"yes|designated"](area.i);nwr["toilets:wheelchair"="yes"](area.i);',
    "icme_suyu": 'nwr["amenity"="drinking_water"](area.i);',
    "cesme": 'nwr["amenity"="fountain"](area.i);nwr["historic"="fountain"](area.i);',
    "park": 'nwr["leisure"="park"](area.i);',
    "engelli_otopark": 'nwr["parking_space"="disabled"](area.i);nwr["amenity"="parking"]["capacity:disabled"](area.i);',
    "sokak_lambasi": 'node["highway"="street_lamp"](area.i);',
}


def sor(q, zaman=90):
    veri = urllib.parse.urlencode({"data": q}).encode()
    son = None
    for a in AYNALAR:
        try:
            req = urllib.request.Request(a, data=veri, headers={"User-Agent": "mola-arastirma/1.0"})
            with urllib.request.urlopen(req, timeout=zaman) as r:
                return json.load(r)
        except Exception as e:  # sonraki aynayı dene
            son = e
            time.sleep(3)
    raise son


def ilceler(il):
    q = f'[out:json][timeout:60];area["boundary"="administrative"]["admin_level"="4"]["name"="{il}"]->.il;rel["boundary"="administrative"]["admin_level"="6"](area.il);out tags;'
    return [e["tags"] for e in sor(q)["elements"]]


def say(il, ilce):
    parca = "".join(
        f'({v});out count;' for v in SAYIMLAR.values()
    )
    q = (f'[out:json][timeout:170];area["boundary"="administrative"]["admin_level"="4"]["name"="{il}"]->.il;'
         f'area["boundary"="administrative"]["admin_level"="6"]["name"="{ilce}"](area.il)->.i;' + parca)
    el = [e for e in sor(q, 180)["elements"] if e.get("type") == "count"]
    return {k: int(e["tags"]["total"]) for k, e in zip(SAYIMLAR, el)}


os.makedirs("tool/arastir/cikti", exist_ok=True)
# İkinci tur: ilk turda hata veren ya da hepsi sıfır gelen ilçeler ve Gaziantep
# yeniden sayılır; bütün ilçelerin nüfusu Vikiveri'den (P1082) alınır.
ilk = json.load(open("tool/arastir/rahatlik_ilk.json"))
sonuc = {"tarih": time.strftime("%Y-%m-%d"), "ilceler": []}


def vikiveri_nufus(q):
    if not q:
        return None
    url = f"https://www.wikidata.org/wiki/Special:EntityData/{q}.json"
    req = urllib.request.Request(url, headers={"User-Agent": "mola-arastirma/1.0"})
    with urllib.request.urlopen(req, timeout=40) as r:
        e = json.load(r)["entities"][q]
    en_iyi = None
    for c in e.get("claims", {}).get("P1082", []):
        try:
            m = int(float(c["mainsnak"]["datavalue"]["value"]["amount"]))
            t = c.get("qualifiers", {}).get("P585", [{}])[0].get("datavalue", {}).get("value", {}).get("time", "")
        except Exception:
            continue
        if en_iyi is None or t > en_iyi[1]:
            en_iyi = (m, t)
    return en_iyi


def tekrar(il, ad, kayit):
    for deneme in range(3):
        try:
            s = say(il, ad)
            if any(s.values()):
                kayit["sayim"] = s
                kayit.pop("hata", None)
                return
            kayit["sayim"] = s
        except Exception as e:
            kayit["hata"] = str(e)[:200]
        time.sleep(10)


for k in ilk["ilceler"]:
    k = dict(k)
    if "sayim" not in k or not any(k["sayim"].values()):
        tekrar(k["il"], k["ilce"], k)
    try:
        k["vikiveri_nufus"] = vikiveri_nufus(k.get("wikidata"))
    except Exception as e:
        k["vikiveri_hata"] = str(e)[:120]
    sonuc["ilceler"].append(k)
    print(k["il"], k["ilce"], k.get("sayim"), k.get("vikiveri_nufus"), flush=True)
for ad in ILLER["Gaziantep"]:
    k = {"il": "Gaziantep", "ilce": ad}
    try:
        q = f'[out:json][timeout:60];area["boundary"="administrative"]["admin_level"="4"]["name"="Gaziantep"]->.il;rel["boundary"="administrative"]["admin_level"="6"]["name"="{ad}"](area.il);out tags;'
        t = sor(q, 90)["elements"][0]["tags"]
        k.update(nufus=t.get("population"), nufus_tarih=t.get("population:date"), wikidata=t.get("wikidata"))
    except Exception as e:
        k["etiket_hata"] = str(e)[:120]
    tekrar("Gaziantep", ad, k)
    try:
        k["vikiveri_nufus"] = vikiveri_nufus(k.get("wikidata"))
    except Exception as e:
        k["vikiveri_hata"] = str(e)[:120]
    sonuc["ilceler"].append(k)
    print(k, flush=True)
json.dump(sonuc, open("tool/arastir/cikti/rahatlik.json", "w"), ensure_ascii=False, indent=1)
