"""OpenStreetMap'ten yol ve hizmet bilgisi indirir (herkes için MOLA).

Şarj noktaları, umumi tuvaletler, ulaşım (otogar, havalimanı, garaj) ve
banklar. GitHub Actions'da çalışır; çıktı tool/osm/hizmet/<bolge>.json.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(__file__))
from cek import BOLGELER, alan_suzgeci, indir  # noqa: E402

SECICILER = {
    "sarj": ['nwr["amenity"="charging_station"]'],
    "tuvalet": ['nwr["amenity"="toilets"]'],
    "ulasim": [
        'nwr["amenity"="bus_station"]',
        'nwr["aeroway"="terminal"]["name"]',
        'nwr["public_transport"="station"]["bus"="yes"]["name"]',
    ],
    "bank": ['node["amenity"="bench"]', 'node["leisure"="picnic_table"]'],
}


# Havalimanları şehrin dışında olabilir; daha geniş alanda aranır.
HAVALIMANI_ALANI = {
    "istanbul": "(40.80,27.90,41.40,29.50)",
    "gaziantep": "(around:40000,37.0662,37.3833)",
    "mersin": "(around:80000,36.7955,34.62)",
}


def main():
    hedef = os.path.join(os.path.dirname(__file__), "hizmet")
    os.makedirs(hedef, exist_ok=True)
    for bolge, alan in BOLGELER.items():
        sonuc = {}
        for tur, seciciler in SECICILER.items():
            f = alan_suzgeci(alan)
            govde = "".join(f"{s}{f};" for s in seciciler)
            q = f"[out:json][timeout:240];({govde});out center tags;"
            try:
                js = indir(q)
                sonuc[tur] = js.get("elements", [])
            except RuntimeError as e:
                print(bolge, tur, e, file=sys.stderr)
                sonuc[tur] = None
            print(bolge, tur, len(sonuc[tur] or []))
            sys.stdout.flush()
            time.sleep(10)
        q = (
            "[out:json][timeout:240];"
            f'(nwr["aeroway"="aerodrome"]["iata"]{HAVALIMANI_ALANI[bolge]};);'
            "out center tags;"
        )
        try:
            sonuc["havalimani"] = indir(q).get("elements", [])
        except RuntimeError as e:
            print(bolge, "havalimani", e, file=sys.stderr)
            sonuc["havalimani"] = None
        print(bolge, "havalimani", len(sonuc["havalimani"] or []))
        with open(os.path.join(hedef, f"{bolge}.json"), "w", encoding="utf-8") as f:
            json.dump(sonuc, f, ensure_ascii=False)


if __name__ == "__main__":
    main()
