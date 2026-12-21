"""MOLA yerlerinin semtini (mahalle) ve ilçesini OpenStreetMap sınırlarından bulur.

GitHub Actions'da çalışır (geliştirme ortamı Overpass'a ulaşamıyor).
Girdi: lib/veri/mekanlar/*.dart içindeki yer kimlikleri ve konumları.
Çıktı: tool/osm/semt/semt.json -> {yer_id: {"mahalle": ..., "ilce": ...}}
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import glob
import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request

UCLAR = [
    "https://overpass-api.de/api/interpreter",
    "https://overpass.kumi.systems/api/interpreter",
    "https://overpass.private.coffee/api/interpreter",
]

KOK = os.path.join(os.path.dirname(__file__), "..", "..")


def yerler():
    sonuc = {}
    desen = re.compile(
        r"id:\s*'([^']+)',.*?konum:\s*LatLng\(\s*([-0-9.]+),\s*([-0-9.]+)\s*\)",
        re.S,
    )
    for yol in glob.glob(os.path.join(KOK, "lib/veri/mekanlar/*.dart")):
        metin = open(yol, encoding="utf-8").read()
        for parca in re.split(r"\n  Mekan\(", metin)[1:]:
            m = desen.search(parca)
            if m:
                sonuc[m.group(1)] = (float(m.group(2)), float(m.group(3)))
    return sonuc


def indir(q):
    veri = urllib.parse.urlencode({"data": q}).encode()
    son = None
    for deneme in range(4):
        for uc in UCLAR:
            try:
                istek = urllib.request.Request(
                    uc,
                    data=veri,
                    headers={"User-Agent": "MOLA-veri-cekici (github.com/meczupsanat/mola)"},
                )
                with urllib.request.urlopen(istek, timeout=600) as y:
                    return json.loads(y.read())
            except Exception as e:  # noqa: BLE001
                son = e
                print(f"{uc}: {e}", file=sys.stderr)
                time.sleep(15 + 15 * deneme)
    raise RuntimeError(f"indirilemedi: {son}")


def sinirlar(kutu):
    s, w, n, e = kutu
    q = (
        "[out:json][timeout:500];"
        f'rel["boundary"="administrative"]["admin_level"~"^(6|8)$"]({s},{w},{n},{e});'
        "out geom tags;"
    )
    return indir(q).get("elements", [])


def parcalar(rel):
    """Sınırın bütün kenarları; çift-tek kuralı halkaları birleştirmeden çalışır."""
    kenar = []
    for uye in rel.get("members", []):
        if uye.get("type") != "way" or "geometry" not in uye:
            continue
        g = [(p["lat"], p["lon"]) for p in uye["geometry"]]
        kenar.extend(zip(g, g[1:]))
    return kenar


def icinde(nokta, kenarlar):
    y, x = nokta
    ic = False
    for (y1, x1), (y2, x2) in kenarlar:
        if (y1 > y) != (y2 > y):
            kx = x1 + (y - y1) * (x2 - x1) / (y2 - y1)
            if x < kx:
                ic = not ic
    return ic


def ad(rel):
    t = rel.get("tags", {})
    return t.get("name:tr") or t.get("name")


def main():
    hepsi = yerler()
    print("yer:", len(hepsi))
    enl = [p[0] for p in hepsi.values()]
    boy = [p[1] for p in hepsi.values()]
    # Üç şehri ayrı kutularla sor; aradaki boş alanı indirme.
    kumeler = {
        "istanbul": (40.80, 27.90, 41.35, 29.40),
        "gaziantep": (36.85, 37.10, 37.30, 37.70),
        "mersin": (36.60, 34.30, 37.10, 34.90),
    }
    rels = []
    for isim, kutu in kumeler.items():
        if not any(kutu[0] <= a <= kutu[2] and kutu[1] <= b <= kutu[3] for a, b in zip(enl, boy)):
            continue
        r = sinirlar(kutu)
        print(isim, "sınır:", len(r))
        rels.extend(r)
        time.sleep(20)
    hazir = []
    for r in rels:
        k = parcalar(r)
        if not k:
            continue
        ys = [p[0] for e in k for p in e]
        xs = [p[1] for e in k for p in e]
        hazir.append((r["tags"].get("admin_level"), ad(r), (min(ys), min(xs), max(ys), max(xs)), k))
    sonuc = {}
    for yid, p in hepsi.items():
        bilgi = {}
        for seviye, isim, (s, w, n, e), k in hazir:
            if not isim or not (s <= p[0] <= n and w <= p[1] <= e):
                continue
            if icinde(p, k):
                bilgi["ilce" if seviye == "6" else "mahalle"] = isim
        sonuc[yid] = bilgi
    hedef = os.path.join(os.path.dirname(__file__), "semt")
    os.makedirs(hedef, exist_ok=True)
    with open(os.path.join(hedef, "semt.json"), "w", encoding="utf-8") as f:
        json.dump(sonuc, f, ensure_ascii=False, indent=0, sort_keys=True)
    print("mahallesi bulunan:", sum(1 for v in sonuc.values() if "mahalle" in v))
    print("ilçesi bulunan:", sum(1 for v in sonuc.values() if "ilce" in v))


if __name__ == "__main__":
    main()
