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
    q = (f'[out:json][timeout:80];area["boundary"="administrative"]["admin_level"="4"]["name"="{il}"]->.il;'
         f'area["boundary"="administrative"]["admin_level"="6"]["name"="{ilce}"](area.il)->.i;' + parca)
    el = [e for e in sor(q, 100)["elements"] if e.get("type") == "count"]
    return {k: int(e["tags"]["total"]) for k, e in zip(SAYIMLAR, el)}


os.makedirs("tool/arastir/cikti", exist_ok=True)
sonuc = {"tarih": time.strftime("%Y-%m-%d"), "ilceler": []}
for il, liste in ILLER.items():
    try:
        etiketler = ilceler(il)
    except Exception as e:
        sonuc.setdefault("hata", []).append(f"{il} ilçeleri: {e}")
        continue
    for t in etiketler:
        ad = t.get("name")
        if liste and ad not in liste:
            continue
        kayit = {"il": il, "ilce": ad, "nufus": t.get("population"),
                 "nufus_tarih": t.get("population:date") or t.get("source:population"),
                 "wikidata": t.get("wikidata")}
        try:
            kayit["sayim"] = say(il, ad)
        except Exception as e:
            kayit["hata"] = str(e)[:200]
        sonuc["ilceler"].append(kayit)
        print(il, ad, kayit.get("sayim"), flush=True)
        time.sleep(2)
json.dump(sonuc, open("tool/arastir/cikti/rahatlik.json", "w"), ensure_ascii=False, indent=1)
