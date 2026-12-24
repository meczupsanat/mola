"""tool/arastir çıktısındaki rahatlik.json'dan lib/veri/rahatlik.dart üretir.

Nüfus OSM'deki ilçe etiketinden alınır. Aynı sayı birden çok ilçede
görünüyorsa (etiket hatası) Vikiveri'deki (P1082) sayı kullanılır; o da
yoksa ilçe puansız kalır.
Bütün sayımları sıfır gelen ya da sayılamayan ilçe listeye girmez.
Kullanım: python3 tool/rahatlik/uret.py rahatlik.json
"""
import json, sys

ALAN = {"bank": "bank", "tuvalet": "tuvalet", "engelli_tuvalet": "engelliTuvalet",
        "icme_suyu": "icmeSuyu", "cesme": "cesme", "park": "park",
        "engelli_otopark": "engelliOtopark"}
d = json.load(open(sys.argv[1]))
from collections import Counter
tekrar = Counter(k.get("nufus") for k in d["ilceler"] if k.get("nufus"))
satir = []
for k in sorted(d["ilceler"], key=lambda x: (x["il"], x["ilce"])):
    s = k.get("sayim")
    if not s or not any(s.get(a, 0) for a in ALAN):
        continue
    vv = k.get("vikiveri_nufus")
    osm = int(k["nufus"]) if str(k.get("nufus") or "").isdigit() else None
    if osm and tekrar[k["nufus"]] == 1:
        nufus = osm
    else:
        nufus = vv[0] if vv else None
    sayim = ", ".join(f"RahatlikOlcutu.{v}: {int(s.get(a, 0))}" for a, v in ALAN.items())
    satir.append(f"  IlceRahatligi(\n    il: '{k['il']}',\n    ilce: '{k['ilce']}',\n    nufus: {nufus if nufus else 'null'},\n    sayim: {{{sayim}}},\n  ),")
out = f"""// Bu dosya tool/rahatlik/uret.py ile üretildi; elle değiştirme.
// Kaynak: OpenStreetMap katkıcıları (Overpass, {d['tarih']}); nüfus Vikiveri.
import '../model/rahatlik.dart';

const rahatlikTarihi = '{d['tarih']}';

const List<IlceRahatligi> ilceRahatliklari = [
{chr(10).join(satir)}
];
"""
open("lib/veri/rahatlik.dart", "w").write(out)
print(len(satir), "ilçe")
