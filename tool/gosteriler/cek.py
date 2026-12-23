"""O akşamki gösteriler: resmî tiyatro programlarını her gün çeker.

Kaynaklar: İBB Şehir Tiyatroları'nın sahne sayfaları (programı HTML
içinde) ve Devlet Tiyatroları'nın genel program verisi (devtiyatro.gov.tr,
/api/v1/program/schedule). Devlet Tiyatroları sahneleri "dt-" önekiyle yazılır
ve kendi "kaynak" alanını taşır. Çıktı: cikti/gosteriler.json
  {"guncellendi": "...", "kaynak": "...", "sahneler": {
     "<sahne-slug>": {"ad": "...", "gosteriler": [
        {"tarih": "2026-12-23", "saat": "20:00", "oyun": "...",
         "tukendi": true, "adres": "https://..."}]}}}
Hata ayıklamak için ham sayfalar cikti/ham/ altına da yazılır.
"""
import datetime as dt
import html
import json
import os
import re
import sys
import time
import urllib.request

KOK = "https://sehirtiyatrolari.ibb.istanbul"
CIKTI = os.path.join(os.path.dirname(__file__), "cikti")
AYLAR = {"ocak": 1, "şubat": 2, "mart": 3, "nisan": 4, "mayıs": 5, "haziran": 6,
         "temmuz": 7, "ağustos": 8, "eylül": 9, "ekim": 10, "kasım": 11, "aralık": 12}


def getir(adres):
    istek = urllib.request.Request(adres, headers={"User-Agent": "MOLA-gosteriler/1.0"})
    with urllib.request.urlopen(istek, timeout=40) as y:
        return y.read().decode("utf-8", "replace")


def metin(h):
    h = re.sub(r"<(script|style)\b.*?</\1>", " ", h, flags=re.S | re.I)
    h = re.sub(r"<br\s*/?>|</(p|div|li|h\d|a|span|td|tr)>", "\n", h, flags=re.I)
    h = re.sub(r"<[^>]+>", " ", h)
    h = html.unescape(h)
    satirlar = [re.sub(r"\s+", " ", s).strip() for s in h.split("\n")]
    return [s for s in satirlar if s]


def tarih_coz(gun, ay_adi, bugun):
    ay = AYLAR.get(ay_adi.lower().replace("i̇", "i"))
    if not ay:
        return None
    yil = bugun.year + (1 if ay < bugun.month - 6 else 0)
    try:
        return dt.date(yil, ay, int(gun))
    except ValueError:
        return None


TARIH = re.compile(r"(\d{1,2})\s+(Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık)\s+\w+,?\s+(\d{1,2}[:.]\d{2})", re.I)


def sahne_coz(slug, sayfa, bugun):
    satirlar = metin(sayfa)
    gosteriler = []
    son_oyun = None
    for i, s in enumerate(satirlar):
        m = TARIH.search(s)
        if not m:
            # Tarih satırından önceki anlamlı satır oyun adıdır.
            if 2 < len(s) < 80 and not re.search(r"bilet|tükendi|satın|detay|sahne", s, re.I):
                son_oyun = s
            continue
        tarih = tarih_coz(m.group(1), m.group(2), bugun)
        if not tarih or son_oyun is None:
            continue
        cevre = " ".join(satirlar[i:i + 3])
        gosteriler.append({
            "tarih": tarih.isoformat(),
            "saat": m.group(3).replace(".", ":"),
            "oyun": re.sub(r"[\s-]*(İBB|ibb|IBB)\s*$", "", son_oyun).strip(),
            "tukendi": bool(re.search(r"tükendi", cevre, re.I)),
        })
    return gosteriler


DT_KOK = "https://www.devtiyatro.gov.tr"
DT_SEHIRLER = {"İstanbul", "Gaziantep", "Mersin"}
def devlet_tiyatrolari(bugun):
    """Adlar sitedeki gibi (büyük harf) bırakılır; yabancı adları bozmamak için.
    Devlet Tiyatroları'nın MOLA şehirlerindeki sahneleri ve programları."""
    veri = json.loads(getir(f"{DT_KOK}/api/v1/program/schedule"))
    sahneler = {}
    for sehir in veri.get("data", []):
        if sehir.get("city") not in DT_SEHIRLER:
            continue
        for s in sehir.get("stages", []):
            g = []
            for p in s.get("performances", []):
                oyun = (p.get("play") or {}).get("name")
                if not oyun or not p.get("date") or p["date"] < bugun.isoformat():
                    continue
                g.append({"tarih": p["date"], "saat": (p.get("time") or "")[:5],
                          "oyun": oyun.strip(), "tukendi": False})
            g.sort(key=lambda x: (x["tarih"], x["saat"]))
            sahneler[f"dt-{s['slug']}"] = {
                "ad": " ".join(s.get("name", s["slug"]).split()),
                "adres": f"{DT_KOK}/genel-program",
                "kaynak": "Devlet Tiyatroları (devtiyatro.gov.tr)",
                "gosteriler": g[:40],
            }
            print("dt", s["slug"], len(g))
    return sahneler


def main():
    os.makedirs(os.path.join(CIKTI, "ham"), exist_ok=True)
    bugun = dt.datetime.now(dt.timezone(dt.timedelta(hours=3))).date()
    liste = getir(f"{KOK}/sahneler")
    open(os.path.join(CIKTI, "ham", "sahneler.html"), "w").write(liste)
    sluglar = sorted(set(re.findall(r'href="(?:https://sehirtiyatrolari\.ibb\.istanbul)?/sahne/([a-z0-9-]+)"', liste)))
    print("sahne sayısı:", len(sluglar))
    sahneler = {}
    for slug in sluglar:
        try:
            sayfa = getir(f"{KOK}/sahne/{slug}")
        except Exception as h:
            print("alınamadı:", slug, h)
            continue
        open(os.path.join(CIKTI, "ham", f"{slug}.html"), "w").write(sayfa)
        ad_m = re.search(r"<title>(.*?)</title>", sayfa, re.S)
        ad = html.unescape(ad_m.group(1)).split(" - ")[0].strip() if ad_m else slug
        g = [x for x in sahne_coz(slug, sayfa, bugun) if x["tarih"] >= bugun.isoformat()]
        g.sort(key=lambda x: (x["tarih"], x["saat"]))
        sahneler[slug] = {"ad": ad, "adres": f"{KOK}/sahne/{slug}", "gosteriler": g[:40]}
        print(slug, len(g))
        time.sleep(1)
    try:
        sahneler.update(devlet_tiyatrolari(bugun))
    except Exception as h:
        print("Devlet Tiyatroları alınamadı:", h)
    json.dump({
        "guncellendi": dt.datetime.now(dt.timezone.utc).isoformat(timespec="minutes"),
        "kaynak": "İBB Şehir Tiyatroları (sehirtiyatrolari.ibb.istanbul)",  # dt- sahneleri kendi kaynağını taşır
        "sahneler": sahneler,
    }, open(os.path.join(CIKTI, "gosteriler.json"), "w"), ensure_ascii=False, indent=1)
    if not any(s["gosteriler"] for s in sahneler.values()):
        print("Hiç gösteri çözülemedi", file=sys.stderr)


if __name__ == "__main__":
    main()
