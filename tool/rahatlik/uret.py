"""tool/arastir çıktısındaki rahatlik.json'dan lib/veri/rahatlik.dart üretir.

Nüfus önce Vikiveri'den (P1082, en yeni tarih), yoksa OSM etiketinden alınır.
Bütün sayımları sıfır gelen ya da sayılamayan ilçe listeye girmez.
Kullanım: python3 tool/rahatlik/uret.py rahatlik.json
"""
import json, sys

ALAN = {"bank": "bank", "tuvalet": "tuvalet", "engelli_tuvalet": "engelliTuvalet",
        "icme_suyu": "icmeSuyu", "cesme": "cesme", "park": "park",
        "engelli_otopark": "engelliOtopark"}
d = json.load(open(sys.argv[1]))
satir = []
for k in sorted(d["ilceler"], key=lambda x: (x["il"], x["ilce"])):
    s = k.get("sayim")
    if not s or not any(s.get(a, 0) for a in ALAN):
        continue
    vv = k.get("vikiveri_nufus")
    nufus = vv[0] if vv else (int(k["nufus"]) if str(k.get("nufus") or "").isdigit() else None)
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
