"""Gaziantep'te adı verilen yeme içme adaylarını OpenStreetMap'te arar.

Yalnız konum ve etiketleri iş kaydına yazar; haritaya bir şey eklemez.
Adaylar Kültür Kriteri ile elle puanlanır.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))
import cek  # noqa: E402

ADLAR = [
    "üçler", "kaphan", "kebaphan", "küşlemeci", "zeki inal", "çelebioğlu",
    "koçak", "kelebek", "sakıp", "tudyahan", "hışvahan", "seddar", "fayat",
    "orkide", "köşk", "selçuk", "boztoprak", "halil usta", "imam çağdaş",
    "katmerci", "beyran", "baklava", "kahvesi", "kahvecisi", "tahmis",
    "çulcuoğlu", "metanet", "güllüoğlu", "ömer usta", "burhan çağdaş",
    "kadir usta", "şirvan", "mutfak sanatları", "yesemek", "havara", "firik",
    "udma", "bayazhan", "papirüs", "orkide", "ayıntap",
]


def main():
    f = cek.alan_suzgeci(cek.BOLGELER["gaziantep"])
    desen = "|".join(ADLAR)
    q = (
        "[out:json][timeout:300];("
        f'nwr["amenity"~"^(restaurant|fast_food|cafe|ice_cream)$"]["name"~"{desen}",i]{f};'
        f'nwr["shop"~"^(pastry|confectionery|bakery|butcher)$"]["name"~"{desen}",i]{f};'
        f'nwr["shop"~"^(pastry|confectionery)$"]{f};'
        ");out center tags;"
    )
    js = cek.indir(q)
    for e in js.get("elements", []):
        t = e.get("tags", {})
        la = e.get("lat") or e.get("center", {}).get("lat")
        lo = e.get("lon") or e.get("center", {}).get("lon")
        alanlar = {k: t[k] for k in t if k in (
            "name", "amenity", "shop", "cuisine", "start_date", "addr:street",
            "addr:housenumber", "addr:suburb", "website", "opening_hours",
            "wikidata", "wikipedia", "description", "heritage", "building")}
        print("ADAY", f"{e['type'][0]}{e['id']}", f"{la:.6f},{lo:.6f}",
              json.dumps(alanlar, ensure_ascii=False))


if __name__ == "__main__":
    main()
