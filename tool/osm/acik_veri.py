"""Belediyelerin açık veri portallarında akülü sandalye şarj noktası arar.

GitHub Actions'da çalışır; bulduğu veri kümelerini ve kaynaklarını yazar,
uygun kaynakları tool/osm/hizmet/acik_veri/ altına indirir.
"""
import json
import os
import sys
import urllib.parse
import urllib.request

PORTALLAR = {
    "ibb": "https://data.ibb.gov.tr",
    "kadikoy": "https://acikveri.kadikoy.bel.tr",
}
ARAMALAR = ["akülü", "akulu", "engelli şarj", "sandalye şarj", "engelsiz"]


def getir(url):
    istek = urllib.request.Request(url, headers={"User-Agent": "MOLA-veri (github.com/meczupsanat/mola)"})
    with urllib.request.urlopen(istek, timeout=60) as y:
        return y.read()


def main():
    hedef = os.path.join(os.path.dirname(__file__), "hizmet", "acik_veri")
    os.makedirs(hedef, exist_ok=True)
    bulunan = {}
    for ad, kok in PORTALLAR.items():
        for q in ARAMALAR:
            url = f"{kok}/api/3/action/package_search?rows=20&q={urllib.parse.quote(q)}"
            try:
                js = json.loads(getir(url))
            except Exception as e:  # noqa: BLE001
                print(ad, q, "HATA", e)
                continue
            for p in js.get("result", {}).get("results", []):
                anahtar = f"{ad}:{p['name']}"
                if anahtar in bulunan:
                    continue
                bulunan[anahtar] = p
                print("VERI", ad, p["name"], "|", p.get("title"))
                for r in p.get("resources", []):
                    print("  KAYNAK", r.get("format"), r.get("url"))
    for anahtar, p in bulunan.items():
        metin = (p.get("title", "") + " " + p.get("notes", "")).lower()
        if "akülü" not in metin and "akulu" not in metin:
            continue
        for r in p.get("resources", []):
            fmt = (r.get("format") or "").lower()
            if fmt not in ("csv", "json", "geojson", "xlsx", "xls"):
                continue
            ad = anahtar.replace(":", "_") + "_" + r["id"][:8] + "." + fmt
            try:
                with open(os.path.join(hedef, ad), "wb") as f:
                    f.write(getir(r["url"]))
                print("INDIRILDI", ad)
            except Exception as e:  # noqa: BLE001
                print("INDIRILEMEDI", r.get("url"), e, file=sys.stderr)


if __name__ == "__main__":
    main()
