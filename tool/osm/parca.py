"""OpenStreetMap'ten tek bir veri parçasını indirir (GitHub Actions'da).

Kullanım: python3 tool/osm/parca.py <parca>; parça adları P sözlüğünde.
Bütün il tek sorguda zaman aşımına uğruyor (31 Aralık 2026); her parça ayrı
makinede (iş akışında matrix) ve boylamda dilim dilim çekilince bir dakikada
iniyor. Sonuç iş kaydına OSMVERI satırlarıyla sıkıştırılmış yazılır. Eski
kutunun (18 Aralık çekimi) içi yazılmaz.
"""
import json
import sys
import time
import urllib.parse
import urllib.request

import cek
import dogu
import hizmet
import yemek

G, B, K, D = 40.78, 27.93, 41.62, 29.98
P = {
    "tarihi": cek.SECICILER[:2],
    "turizm": cek.SECICILER[2:4],
    "ibadet": cek.SECICILER[4:5],
    "doga": cek.SECICILER[5:8],
    "yemekisaret": cek.SECICILER[8:],
    "yemek": yemek.SECICILER,
    "koklu": [
        f'nwr["amenity"~"^(restaurant|cafe|fast_food|pub|bar|ice_cream)$"]["name"~"{dogu.KOKLU}",i]',
        f'nwr["shop"~"^(pastry|confectionery|bakery|coffee|tea|spices|deli|chocolate|dairy|food)$"]["name"~"{dogu.KOKLU}",i]',
    ],
    "tuvalet": hizmet.SECICILER["tuvalet"],
    "ulasim": hizmet.SECICILER["ulasim"],
    "bank": hizmet.SECICILER["bank"],
}


def iste(q):
    veri = urllib.parse.urlencode({"data": q}).encode()
    for deneme in range(6):
        uc = cek.UCLAR[deneme % len(cek.UCLAR)]
        t = time.time()
        try:
            r = urllib.request.Request(uc, data=veri, headers={
                "User-Agent": "MOLA-veri-cekici (github.com/meczupsanat/mola)"})
            with urllib.request.urlopen(r, timeout=100) as y:
                js = json.loads(y.read())
            print("ok", uc.split("/")[2], round(time.time() - t), len(js["elements"]))
            sys.stdout.flush()
            return js["elements"]
        except Exception as e:  # noqa: BLE001
            print("hata", uc.split("/")[2], round(time.time() - t), e)
            sys.stdout.flush()
            time.sleep(8)
    return None


def main():
    ad = sys.argv[1]
    n = 14
    hepsi, eksik = {}, []
    for i in range(n):
        w, e = B + (D - B) * i / n, B + (D - B) * (i + 1) / n
        f = f"({G},{w},{K},{e})"
        el = iste(f"[out:json][timeout:90];({''.join(s + f + ';' for s in P[ad])});out center tags;")
        if el is None:
            eksik.append(i)
            continue
        for x in el:
            la = x.get("lat") or x.get("center", {}).get("lat")
            lo = x.get("lon") or x.get("center", {}).get("lon")
            if la is None:
                continue
            if ad not in ("koklu", "ulasim") and 40.95 <= la <= 41.20 and 28.05 <= lo <= 29.08:
                continue
            hepsi[(x["type"], x["id"])] = x
        time.sleep(2)
    print("EKSIK DILIM", eksik)
    dogu.bas(ad, {"elements": list(hepsi.values()), "eksik": eksik})


if __name__ == "__main__":
    main()
