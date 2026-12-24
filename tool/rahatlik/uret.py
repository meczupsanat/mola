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
# TÜİK adrese dayalı nüfus sonuçları (Müslüm, 24 Aralık 2026: "başka yerden
# bak nüfusa"). İstanbul 31.12.2025 (Vikipedi "List of districts of Istanbul"
# tablosu); Mersin ilçeleri, Şahinbey ve Şehitkamil 31.12.2023
# (citypopulation.de); Oğuzeli 2025 (Vikipedi).
TUIK = {
    "Adalar": 17489, "Arnavutköy": 358469, "Ataşehir": 412125, "Avcılar": 440663,
    "Bağcılar": 707635, "Bahçelievler": 539035, "Bakırköy": 218204,
    "Başakşehir": 536797, "Bayrampaşa": 272978, "Beşiktaş": 165895,
    "Beykoz": 246833, "Beylikdüzü": 422988, "Beyoğlu": 215991,
    "Büyükçekmece": 283239, "Çatalca": 81143, "Çekmeköy": 315959,
    "Esenler": 419878, "Esenyurt": 1003905, "Eyüpsultan": 425216, "Fatih": 351786,
    "Gaziosmanpaşa": 478395, "Güngören": 251242, "Kadıköy": 458573,
    "Kâğıthane": 446420, "Kartal": 475630, "Küçükçekmece": 785270,
    "Maltepe": 525044, "Pendik": 752033, "Sancaktepe": 507500, "Sarıyer": 344883,
    "Silivri": 240029, "Sultanbeyli": 378908, "Sultangazi": 529306, "Şile": 50090,
    "Şişli": 261959, "Tuzla": 313865, "Ümraniye": 728913, "Üsküdar": 514294,
    "Zeytinburnu": 275471,
    "Akdeniz": 260879, "Mezitli": 223424, "Toroslar": 320377, "Yenişehir": 277445,
    "Şahinbey": 939497, "Şehitkamil": 867193, "Oğuzeli": 36644,
}
d = json.load(open(sys.argv[1]))
from collections import Counter
tekrar = Counter(k.get("nufus") for k in d["ilceler"] if k.get("nufus"))
satir = []
for k in sorted(d["ilceler"], key=lambda x: (x["il"], x["ilce"])):
    s = k.get("sayim")
    if not s or not any(s.get(a, 0) for a in ALAN):
        continue
    if k["ilce"] in TUIK:
        nufus = TUIK[k["ilce"]]
        sayim = ", ".join(f"RahatlikOlcutu.{v}: {int(s.get(a, 0))}" for a, v in ALAN.items())
        satir.append(f"  IlceRahatligi(\n    il: '{k['il']}',\n    ilce: '{k['ilce']}',\n    nufus: {nufus},\n    sayim: {{{sayim}}},\n  ),")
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
// Kaynak: OpenStreetMap katkıcıları (Overpass, {d['tarih']}); nüfus TÜİK (2023-2025).
import '../model/rahatlik.dart';

const rahatlikTarihi = '{d['tarih']}';

const List<IlceRahatligi> ilceRahatliklari = [
{chr(10).join(satir)}
];
"""
open("lib/veri/rahatlik.dart", "w").write(out)
print(len(satir), "ilçe")
