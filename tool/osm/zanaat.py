"""OpenStreetMap'ten zanaat atölyesi adaylarını indirir.

cek.py'nin bölgelerini ve indirme yolunu kullanır; yalnız zanaat
kayıtlarını ister. Çıktı: tool/osm/ham/zanaat_<bolge>.json.
Adaylar Kültür Kriteri'ndeki zanaat ölçülerinden geçer, Müslüm'ün
onayı olmadan haritaya girmez.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(__file__))
import cek  # noqa: E402

SECICILER = [
    'nwr["craft"]["name"]',
    'nwr["shop"="craft"]["name"]',
    'nwr["name"~"yemeni|sedef|bakırcı|bakir|kutnu|ebru|çini|cini|hattat|telkari|'
    'kalaycı|kazaziye|semerci|keçe|kece|yorgancı|zurna|kuyumcu ustası|el sanat",i]',
]


def sorgu(alan):
    f = cek.alan_suzgeci(alan)
    govde = "".join(f"{x}{f};" for x in SECICILER)
    return f"[out:json][timeout:300];({govde});out center tags;"


def main():
    hedef = os.path.join(os.path.dirname(__file__), "ham")
    os.makedirs(hedef, exist_ok=True)
    for ad, alan in cek.BOLGELER.items():
        try:
            js = cek.indir(sorgu(alan))
        except RuntimeError as e:
            print(ad, e, file=sys.stderr)
            continue
        with open(os.path.join(hedef, f"zanaat_{ad}.json"), "w", encoding="utf-8") as f:
            json.dump(js, f, ensure_ascii=False)
        print(ad, len(js.get("elements", [])))
        print("ZANAAT-JSON " + ad + " " + json.dumps(
            [{"t": e["type"], "id": e["id"], "lat": e.get("lat") or e.get("center", {}).get("lat"),
              "lon": e.get("lon") or e.get("center", {}).get("lon"), "tags": e.get("tags", {})}
             for e in js.get("elements", [])], ensure_ascii=False))
        sys.stdout.flush()
        time.sleep(20)


if __name__ == "__main__":
    main()
