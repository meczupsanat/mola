"""OpenStreetMap'teki sokak aydınlatma kaydını (lit=yes/no) ızgaraya çevirir.

GitHub Actions'da çalışır. Her bölge için ~55 m'lik hücrelerden aydınlık ve
aydınlatmasız olanların listesini yazar: tool/osm/aydinlatma/<bolge>.json.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import math
import os
import sys
import time

sys.path.insert(0, os.path.dirname(__file__))
from cek import indir  # noqa: E402

# (güney, batı, kuzey, doğu)
ALANLAR = {
    # Bütün il (31 Aralık 2026).
    "istanbul": (40.78, 27.93, 41.62, 29.98),
    "gaziantep": (36.98, 37.28, 37.15, 37.49),
    "mersin": (36.73, 34.50, 36.86, 34.74),
}
DLA = 0.0005  # ~55 m


def parcalar(g, b, k, d, n=4):
    adim = (d - b) / n
    for i in range(n):
        yield (g, b + i * adim, k, b + (i + 1) * adim)


def main():
    hedef = os.path.join(os.path.dirname(__file__), "aydinlatma")
    os.makedirs(hedef, exist_ok=True)
    istenen = sys.argv[1:] or list(ALANLAR)
    for bolge, (g, b, k, d) in ALANLAR.items():
        if bolge not in istenen:
            continue
        dlo = DLA / math.cos(math.radians((g + k) / 2))
        kolon = int((d - b) / dlo) + 1
        acik, kapali = set(), set()
        n = 14 if bolge == "istanbul" else 1
        for pg, pb, pk, pd in parcalar(g, b, k, d, n):
            q = (
                "[out:json][timeout:300];"
                f'way["highway"]["lit"~"^(yes|no|24/7|automatic)$"]({pg},{pb},{pk},{pd});'
                "out tags geom;"
            )
            try:
                js = indir(q)
            except RuntimeError as e:
                print(bolge, e, file=sys.stderr)
                continue
            for w in js.get("elements", []):
                hedefk = kapali if w["tags"].get("lit") == "no" else acik
                geo = w.get("geometry") or []
                for p, r in zip(geo, geo[1:]):
                    uz = math.hypot(r["lat"] - p["lat"], (r["lon"] - p["lon"]) * math.cos(math.radians(p["lat"])))
                    adim = max(1, int(uz / (DLA / 2)))
                    for i in range(adim + 1):
                        la = p["lat"] + (r["lat"] - p["lat"]) * i / adim
                        lo = p["lon"] + (r["lon"] - p["lon"]) * i / adim
                        if not (g <= la <= k and b <= lo <= d):
                            continue
                        hedefk.add(int((la - g) / DLA) * kolon + int((lo - b) / dlo))
            print(bolge, len(js.get("elements", [])), len(acik), len(kapali))
            sys.stdout.flush()
            time.sleep(10)
        kapali -= acik
        with open(os.path.join(hedef, f"{bolge}.json"), "w") as f:
            json.dump({"g": g, "b": b, "dla": DLA, "dlo": dlo, "kolon": kolon,
                       "acik": sorted(acik), "kapali": sorted(kapali)}, f, separators=(",", ":"))


if __name__ == "__main__":
    main()
