"""OpenStreetMap'ten MOLA'ya uygun olabilecek yerleri indirir.

GitHub Actions'da çalışır (geliştirme ortamı Overpass'a ulaşamıyor).
Çıktı: tool/osm/ham/<bolge>.json, Overpass'ın ham yanıtı.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import os
import sys
import time
import urllib.parse
import urllib.request

UCLAR = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
    "https://overpass.private.coffee/api/interpreter",
]

# Alan: (güney, batı, kuzey, doğu) ya da (enlem, boylam, metre)
BOLGELER = {
    # Silivri'den Moda'ya, Üsküdar dahil.
    "istanbul": {"bbox": (40.95, 28.05, 41.20, 29.08)},
    "gaziantep": {"cevre": (37.0662, 37.3833, 20000)},
    "mersin": {"cevre": (36.7955, 34.62, 15000)},
}

SECICILER = [
    'nwr["historic"]["name"]',
    'nwr["heritage"]["name"]',
    'nwr["tourism"~"^(museum|gallery|viewpoint|attraction)$"]',
    'nwr["amenity"~"^(theatre|arts_centre|concert_hall|marketplace)$"]["name"]',
    'nwr["amenity"="place_of_worship"]["name"]',
    'nwr["leisure"~"^(park|garden|nature_reserve)$"]["name"]',
    'nwr["boundary"="protected_area"]["name"]',
    'nwr["shop"="bazaar"]["name"]',
]

# Yeme içme işletmeleri: yalnız açık bir işareti olanlar (Vikiveri kaydı,
# kuruluş tarihi ya da tescilli bina). Hepsi Kültür Kriteri'nden geçer.
YEMEK = '["amenity"~"^(restaurant|cafe|fast_food|ice_cream|pub|bar)$"]'
PASTANE = '["shop"~"^(pastry|confectionery|bakery|coffee|tea|spices|deli)$"]'
for _secici in (YEMEK, PASTANE):
    for _isaret in ('["wikidata"]', '["start_date"]', '["heritage"]', '["historic"]'):
        SECICILER.append(f'nwr{_secici}["name"]{_isaret}')


def sorgu(alan):
    if "bbox" in alan:
        s, w, n, e = alan["bbox"]
        f = f"({s},{w},{n},{e})"
    else:
        la, lo, r = alan["cevre"]
        f = f"(around:{r},{la},{lo})"
    govde = "".join(f"{x}{f};" for x in SECICILER)
    return f"[out:json][timeout:300];({govde});out center tags;"


def indir(q):
    veri = urllib.parse.urlencode({"data": q}).encode()
    son = None
    for deneme in range(3):
        for uc in UCLAR:
            try:
                istek = urllib.request.Request(
                    uc,
                    data=veri,
                    headers={"User-Agent": "MOLA-veri-cekici (github.com/meczupsanat/mola)"},
                )
                with urllib.request.urlopen(istek, timeout=360) as y:
                    return json.loads(y.read())
            except Exception as e:  # noqa: BLE001
                son = e
                print(f"{uc}: {e}", file=sys.stderr)
                time.sleep(20)
    raise SystemExit(f"indirilemedi: {son}")


def main():
    hedef = os.path.join(os.path.dirname(__file__), "ham")
    os.makedirs(hedef, exist_ok=True)
    for ad, alan in BOLGELER.items():
        js = indir(sorgu(alan))
        yol = os.path.join(hedef, f"{ad}.json")
        with open(yol, "w", encoding="utf-8") as f:
            json.dump(js, f, ensure_ascii=False)
        print(ad, len(js.get("elements", [])))
        time.sleep(10)


if __name__ == "__main__":
    main()
