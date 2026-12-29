"""MOLA yerlerinin semtini (mahalle) ve ilçesini OpenStreetMap'in adres
servisinden (Nominatim, ters adres arama) bulur.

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


def sabitler():
    """lib içindeki "gaziantepMerkez = LatLng(..)" gibi adlı konumlar."""
    sonuc = {}
    desen = re.compile(
        r"(\w+)\s*=\s*(?:const\s+)?LatLng\(\s*([-0-9.]+),\s*([-0-9.]+)\s*\)"
    )
    for yol in glob.glob(os.path.join(KOK, "lib/**/*.dart"), recursive=True):
        for m in desen.finditer(open(yol, encoding="utf-8").read()):
            sonuc[m.group(1)] = (float(m.group(2)), float(m.group(3)))
    return sonuc


def yerler():
    sonuc = {}
    adli = sabitler()
    adli_desen = re.compile(r"id:\s*'([^']+)',.*?konum:\s*([A-Za-z_]\w*)\s*,", re.S)
    desen = re.compile(
        r"id:\s*'([^']+)',.*?konum:\s*(?:const\s+)?LatLng\(\s*([-0-9.]+),\s*([-0-9.]+)\s*\)",
        re.S,
    )
    dosyalar = glob.glob(os.path.join(KOK, "lib/veri/mekanlar/*.dart")) + [
        os.path.join(KOK, "lib/veri/ornek_mekanlar.dart")
    ]
    for yol in dosyalar:
        metin = open(yol, encoding="utf-8").read()
        # Her girintide ve "const Mekan(" yazımında da yakalanır.
        for parca in re.split(r"\n\s*(?:const\s+)?Mekan\(", metin)[1:]:
            m = desen.search(parca)
            if m:
                sonuc[m.group(1)] = (float(m.group(2)), float(m.group(3)))
                continue
            # Konumu adlı bir sabitle verilen yer (ör. gaziantepMerkez).
            a = adli_desen.search(parca)
            if a and a.group(2) in adli:
                sonuc[a.group(1)] = adli[a.group(2)]
    return sonuc


def bilinenler():
    """lib/veri/semtler.dart'ta semti olan yerler; yeniden sorulmaz."""
    yol = os.path.join(KOK, "lib/veri/semtler.dart")
    if not os.path.exists(yol):
        return set()
    return set(re.findall(r"^  '([^']+)':", open(yol, encoding="utf-8").read(), re.M))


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


NOMINATIM = "https://nominatim.openstreetmap.org/reverse"


def ters(la, lo):
    q = urllib.parse.urlencode(
        {"format": "jsonv2", "lat": la, "lon": lo, "zoom": 16,
         "addressdetails": 1, "accept-language": "tr"}
    )
    istek = urllib.request.Request(
        f"{NOMINATIM}?{q}",
        headers={"User-Agent": "MOLA-semt (github.com/meczupsanat/mola)"},
    )
    for deneme in range(3):
        try:
            with urllib.request.urlopen(istek, timeout=60) as y:
                return json.loads(y.read()).get("address", {})
        except Exception as e:  # noqa: BLE001
            print(f"{la},{lo}: {e}", file=sys.stderr)
            time.sleep(5 * (deneme + 1))
    return {}


def main():
    hepsi = yerler()
    bilinen = bilinenler()
    hepsi = {k: v for k, v in hepsi.items() if k not in bilinen}
    print("semti eksik yer:", len(hepsi))
    sonuc = {}
    for n, (yid, (la, lo)) in enumerate(sorted(hepsi.items()), 1):
        a = ters(la, lo)
        bilgi = {}
        mahalle = (a.get("suburb") or a.get("quarter") or a.get("neighbourhood")
                   or a.get("village") or a.get("hamlet"))
        ilce = a.get("town") or a.get("city_district") or a.get("county")
        if mahalle:
            bilgi["mahalle"] = mahalle
        if ilce:
            bilgi["ilce"] = ilce
        sonuc[yid] = bilgi
        if n % 50 == 0:
            print(f"{n}/{len(hepsi)}")
            sys.stdout.flush()
        time.sleep(1.1)  # Nominatim kullanım kuralı: saniyede en çok bir istek.
    hedef = os.path.join(os.path.dirname(__file__), "semt")
    os.makedirs(hedef, exist_ok=True)
    with open(os.path.join(hedef, "semt.json"), "w", encoding="utf-8") as f:
        json.dump(sonuc, f, ensure_ascii=False, indent=0, sort_keys=True)
    print("mahallesi bulunan:", sum(1 for v in sonuc.values() if "mahalle" in v))
    print("ilçesi bulunan:", sum(1 for v in sonuc.values() if "ilce" in v))


if __name__ == "__main__":
    main()
