"""yemek.py'nin indirdiği adayları süzer, lib/veri/mekanlar/yemek.dart ve
yemek_en.dart dosyalarını yazar.

Kurallar: belediye sosyal tesisleri ve Beltur eşiksiz girer (Müslüm, 21
Aralık 2026); kent lokantaları girmez. İşletmeler (lokantalar dahil) Kültür
Kriteri'nden geçmeden girmez; bu yüzden lokanta adayları yalnız
tool/osm/ham/yemek_adaylari.txt listesine yazılır, haritaya eklenmez.
Zaten haritada olan yerler atlanır.
Kullanım: python3 tool/osm/isle_yemek.py <ham_klasoru>
"""
import glob
import json
import math
import os
import re
import sys

KOK = os.path.join(os.path.dirname(__file__), "..", "..")
SEHIR = {"istanbul": "İstanbul", "gaziantep": "Gaziantep", "mersin": "Mersin"}
# lib/veri/pilot_bolgeler.dart'taki merkez ve kapsam (metre).
BOLGE = {
    "istanbul": (41.0082, 28.9784, 66000),
    "gaziantep": (37.0662, 37.3833, 65000),
    "mersin": (36.7955, 34.6200, 15000),
}


def haversine(a, b, c, d):
    r = 6371000
    p1, p2 = math.radians(a), math.radians(c)
    dp, dl = p2 - p1, math.radians(d - b)
    h = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(h))

LOKANTA = re.compile(r"lokanta|esnaf|ev yemek", re.I)
KAMU_AD = re.compile(r"sosyal tesis|beltur|kültür ve sosyal", re.I)
KAMU_ISLETMECI = re.compile(r"belediye|beltur|bimtaş", re.I)
HARIC = re.compile(
    r"kent lokanta|balık|meyhane|rakı|ocakbaşı|\bbar\b|pub|kebap|kebab|döner|"
    r"pide|burger|pizza|börek|kiosk|\bmini\b|plaj|miniatürk| by ",
    re.I,
)

GENEL = {"ev", "yemekleri", "yemek", "esnaf", "lokantası", "lokantasi", "lokanta",
         "et", "sosyal", "tesisleri", "tesisi", "restaurant", "beltur", "cafe"}

OZET_LOKANTA = "Esnaf lokantası; günlük ev yemekleri."
OZET_LOKANTA_EN = "A tradesmen's restaurant serving everyday home-style dishes."
OZET_KAMU = "Belediye sosyal tesisi; uygun fiyatlı ve belediye denetiminde."
OZET_KAMU_EN = "A municipal social facility; affordable and municipally inspected."
EK = " Bilgileri OpenStreetMap katkıcılarından geliyor; hikâyesi henüz yazılmadı."
EK_EN = " Its details come from OpenStreetMap contributors; its story has not been written yet."
NOT = "Bilgileri OpenStreetMap'ten; hâlâ açık olduğunu gitmeden önce doğrula."
NOT_EN = "Details come from OpenStreetMap; check that it is still open before going."


def q(s):
    return s.replace("\\", "\\\\").replace("'", "\\'")


def duzelt(ad):
    ad = re.sub(r"\s+", " ", ad).strip()
    if ad.isupper() or ad.islower():
        ad = " ".join(
            w[:1].replace("i", "İ").upper() + w[1:].lower() for w in ad.split(" ")
        )
    return ad


def mesafe(a, b, c, d):
    return math.hypot((a - c) * 111000, (b - d) * 111000 * math.cos(math.radians(a)))


def main():
    ham = sys.argv[1]
    mevcut = set()
    adlar = []  # (küçük ad, enlem, boylam): elle tutulan yerlerle çakışmasın
    for f in glob.glob(os.path.join(KOK, "lib/veri/mekanlar/*.dart")):
        if f.endswith(("yemek.dart", "yemek_en.dart")):
            continue
        metin = open(f, encoding="utf-8").read()
        mevcut |= set(re.findall(r"id: '([^']+)'", metin))
        for m in re.finditer(
            r"ad: '((?:[^'\\]|\\.)*)',\s*tur: MekanTuru\.\w+,\s*konum: LatLng\(([\d.]+), ([\d.]+)\)",
            metin,
        ):
            adlar.append((m.group(1).replace("\\'", "'").lower(), float(m.group(2)), float(m.group(3))))
    secilen = []
    for kod, sehir in SEHIR.items():
        yol = os.path.join(ham, f"yemek_{kod}.json")
        if not os.path.exists(yol):
            continue
        for e in json.load(open(yol, encoding="utf-8"))["elements"]:
            t = e.get("tags", {})
            ad = duzelt(t.get("name", ""))
            kimlik = f"osm-{e['type'][0]}{e['id']}"
            if not ad or kimlik in mevcut or HARIC.search(ad):
                continue
            # Yalnız "Ev yemekleri", "Esnaf lokantası" gibi genel adlar girmez.
            if all(w in GENEL for w in ad.lower().split()):
                continue
            if t.get("disused") or t.get("opening_hours") == "closed":
                continue
            kamu = bool(KAMU_AD.search(ad) or KAMU_ISLETMECI.search(t.get("operator", "")))
            if not kamu and not (LOKANTA.search(ad) and t.get("amenity") == "restaurant"):
                continue
            la = e.get("lat") or e.get("center", {}).get("lat")
            lo = e.get("lon") or e.get("center", {}).get("lon")
            if la is None:
                continue
            kok_ad = re.sub(r"\s+", " ", ad.lower())
            if any(
                (a == kok_ad or a.split(" (")[0] == kok_ad) and mesafe(la, lo, b, c) < 400
                for a, b, c in adlar
            ):
                continue
            bla, blo, bk = BOLGE[kod]
            if haversine(bla, blo, la, lo) > bk - 200:
                continue
            if any(
                s["ad"].lower() == ad.lower() and mesafe(la, lo, s["la"], s["lo"]) < 80
                for s in secilen
            ):
                continue
            ilce = t.get("addr:district") or t.get("addr:suburb") or ""
            secilen.append(
                {"id": kimlik, "ad": ad, "la": la, "lo": lo, "kamu": kamu,
                 "adres": f"{ilce}, {sehir}" if ilce else sehir}
            )
    tr = [
        "import 'package:latlong2/latlong.dart';\n\n",
        "import '../../model/kultur_puani.dart';\n",
        "import '../../model/mekan.dart';\n\n",
        "// Belediye sosyal tesisleri, OpenStreetMap'ten (27 Aralık\n",
        "// 2026). tool/osm/yemek.py ve isle_yemek.py ile üretildi.\n",
        "// Veri © OpenStreetMap katkıcıları, ODbL lisansıyla.\n\n",
        "/// Belediye sosyal tesisleri.\n",
        "final List<Mekan> yemekMekanlari = [\n",
    ]
    en = [
        "import '../../model/mekan.dart';\n\n",
        "/// yemek.dart'taki yerlerin İngilizcesi.\n",
        "const Map<String, MekanCevirisi> yemekCevirileri = {\n",
    ]
    adaylar = [s for s in secilen if not s["kamu"]]
    secilen = [s for s in secilen if s["kamu"]]
    os.makedirs(os.path.join(KOK, "tool/osm/ham"), exist_ok=True)
    with open(os.path.join(KOK, "tool/osm/ham/yemek_adaylari.txt"), "w", encoding="utf-8") as f:
        for a in adaylar:
            f.write(f"{a['id']}\t{a['ad']}\t{a['adres']}\t{a['la']},{a['lo']}\n")
    for s in secilen:
        oz = OZET_KAMU if s["kamu"] else OZET_LOKANTA
        oz_en = OZET_KAMU_EN if s["kamu"] else OZET_LOKANTA_EN
        tr.append(
            "  Mekan(\n"
            f"    id: '{s['id']}',\n"
            f"    ad: '{q(s['ad'])}',\n"
            "    tur: MekanTuru.molaNoktasi,\n"
            f"    konum: LatLng({s['la']}, {s['lo']}),\n"
            f"    ozet: '{q(oz)}',\n"
            f"    hikaye: '{q(oz + EK)}',\n"
            "    kaynak: 'OpenStreetMap katkıcıları (openstreetmap.org)',\n"
            "    puan: KulturPuani(\n"
            "      derinlik: 0,\n"
            "      resmiTaninirlik: 0,\n"
            f"      yerelKimlik: {0 if s['kamu'] else 2},\n"
            "      hikayeGucu: 0,\n"
            "      ozgunluk: 1,\n"
            "    ),\n"
            + "    kamuTesisi: true,\n"
            + f"    adres: '{q(s['adres'])}',\n"
            f"    not: '{q(NOT)}',\n"
            "  ),\n"
        )
        en.append(
            f"  '{s['id']}': MekanCevirisi(\n"
            f"    ozet: '{q(oz_en)}',\n"
            f"    hikaye: '{q(oz_en + EK_EN)}',\n"
            f"    not: '{q(NOT_EN)}',\n"
            "  ),\n"
        )
    tr.append("];\n")
    en.append("};\n")
    open(os.path.join(KOK, "lib/veri/mekanlar/yemek.dart"), "w", encoding="utf-8").write("".join(tr))
    open(os.path.join(KOK, "lib/veri/mekanlar/yemek_en.dart"), "w", encoding="utf-8").write("".join(en))
    from collections import Counter
    print(len(secilen), Counter((s["adres"].split(", ")[-1], s["kamu"]) for s in secilen))


if __name__ == "__main__":
    main()
