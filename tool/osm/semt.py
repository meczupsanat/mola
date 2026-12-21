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
                    ham = y.read()
                try:
                    return json.loads(ham)
                except ValueError:
                    print(f"{uc} JSON değil: {ham[:400]!r}", file=sys.stderr)
                    raise
            except Exception as e:  # noqa: BLE001
                son = e
                print(f"{uc}: {e}", file=sys.stderr)
                time.sleep(15 + 15 * deneme)
    raise RuntimeError(f"indirilemedi: {son}")


PARTI = 25


def parti_sorgu(parti):
    govde = []
    for yid, (la, lo) in parti:
        govde.append(
            f"is_in({la},{lo})->.a;"
            f'make ayrac yer="{yid}";out;'
            'area.a["boundary"="administrative"]["admin_level"~"^(6|8)$"];out tags;'
        )
    return "[out:json][timeout:300];" + "".join(govde)


def main():
    hepsi = yerler()
    print("yer:", len(hepsi))
    sonuc = {yid: {} for yid in hepsi}
    liste = sorted(hepsi.items())
    for i in range(0, len(liste), PARTI):
        parti = liste[i:i + PARTI]
        js = indir(parti_sorgu(parti))
        simdiki = None
        for e in js.get("elements", []):
            if e.get("type") == "ayrac":
                simdiki = e.get("tags", {}).get("yer")
                continue
            if simdiki is None or e.get("type") != "area":
                continue
            t = e.get("tags", {})
            isim = t.get("name:tr") or t.get("name")
            if not isim:
                continue
            anahtar = "ilce" if t.get("admin_level") == "6" else "mahalle"
            sonuc[simdiki].setdefault(anahtar, isim)
        print(f"{i + len(parti)}/{len(liste)}")
        sys.stdout.flush()
        time.sleep(5)
    hedef = os.path.join(os.path.dirname(__file__), "semt")
    os.makedirs(hedef, exist_ok=True)
    with open(os.path.join(hedef, "semt.json"), "w", encoding="utf-8") as f:
        json.dump(sonuc, f, ensure_ascii=False, indent=0, sort_keys=True)
    print("mahallesi bulunan:", sum(1 for v in sonuc.values() if "mahalle" in v))
    print("ilçesi bulunan:", sum(1 for v in sonuc.values() if "ilce" in v))


if __name__ == "__main__":
    main()
