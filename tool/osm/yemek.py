"""OpenStreetMap'ten esnaf lokantası ve belediye tesisi adaylarını indirir.

cek.py'nin bölgelerini ve indirme yolunu kullanır. Çıktı:
tool/osm/ham/yemek_<bolge>.json. Müslüm'ün kuralı: esnaf lokantalarının
hepsi girer, belediye sosyal tesisleri girer, kent lokantaları girmez.
Adaylar isle_yemek.py ile süzülür.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(__file__))
import cek  # noqa: E402

SECICILER = [
    'nwr["amenity"~"^(restaurant|fast_food|cafe)$"]'
    '["name"~"lokanta|esnaf|ev yemek|sosyal tesis|beltur|kültür ve sosyal|'
    'çay bahçe|millet bahçe|kır kahve",i]',
    'nwr["amenity"~"^(restaurant|cafe)$"]["operator"~"belediye|beltur|bimtaş",i]',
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
        with open(os.path.join(hedef, f"yemek_{ad}.json"), "w", encoding="utf-8") as f:
            json.dump(js, f, ensure_ascii=False)
        print(ad, len(js.get("elements", [])))
        time.sleep(20)


if __name__ == "__main__":
    main()
