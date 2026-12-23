"""O akşamki gösteriler: resmî tiyatro programlarını her gün çeker.

Kaynaklar: İBB Şehir Tiyatroları'nın sahne sayfaları (programı HTML
içinde) ve Devlet Tiyatroları'nın genel program verisi (devtiyatro.gov.tr,
/api/v1/program/schedule). Devlet Tiyatroları sahneleri "dt-" önekiyle yazılır
ve kendi "kaynak" alanını taşır. Gaziantep Büyükşehir Şehir Tiyatrosu'nun
oyunları belediyenin etkinlik sayfasından (gaziantep.bel.tr) "gbb-" önekiyle
gelir. Çıktı: cikti/gosteriler.json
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


def getir(adres, deneme=3):
    istek = urllib.request.Request(adres, headers={"User-Agent": "MOLA-gosteriler/1.0"})
    for i in range(deneme):
        try:
            with urllib.request.urlopen(istek, timeout=40) as y:
                return y.read().decode("utf-8", "replace")
        except Exception:
            if i == deneme - 1:
                raise
            time.sleep(10)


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


GBB_KOK = "https://gaziantep.bel.tr"
TARIH_SAAT = re.compile(r"(\d{1,2})\s+(Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık)\s+(\d{4})(?:[,\s]+(\d{1,2}:\d{2}))?", re.I)


def gbb_sahne_slug(konum):
    k = konum.lower()
    if "onat kutlar" in k:
        return "gbb-onat-kutlar"
    tr = str.maketrans("çğıöşüâî", "cgiosuai")
    return "gbb-" + re.sub(r"[^a-z0-9]+", "-", k.replace("i̇", "i").translate(tr)).strip("-")


def gbb_tarihler(satirlar):
    """Etkinlik sayfasındaki tarihleri çözer: önce 'Etkinlik Tarihleri' listesi,
    saat yoksa ya da 00:00 ise 'Başlangıç' saati kullanılır."""
    def bul(etiket):
        for i, s in enumerate(satirlar):
            if s.lower().startswith(etiket):
                return TARIH_SAAT.search(" ".join(satirlar[i:i + 4]))
        return None
    bas = bul("başlangıç")
    bas_saat = bas.group(4) if bas and bas.group(4) and bas.group(4) != "00:00" else None
    sonuc = []
    for i, s in enumerate(satirlar):
        if s.lower().startswith("etkinlik tarihleri"):
            for t in satirlar[i + 1:i + 30]:
                ms = list(TARIH_SAAT.finditer(t))
                if not ms:
                    break
                for m in ms:
                    saat = m.group(4) if m.group(4) and m.group(4) != "00:00" else bas_saat
                    sonuc.append((m, saat))
            break
    if not sonuc and bas:
        sonuc = [(bas, bas_saat)]
    cikti = []
    for m, saat in sonuc:
        ay = AYLAR.get(m.group(2).lower().replace("i̇", "i"))
        if not ay or not saat:
            continue
        try:
            cikti.append((dt.date(int(m.group(3)), ay, int(m.group(1))).isoformat(), saat.zfill(5)))
        except ValueError:
            pass
    return cikti


def gaziantep_sehir_tiyatrosu(bugun):
    liste = getir(f"{GBB_KOK}/tr/basin/etkinlikler")
    open(os.path.join(CIKTI, "ham", "gbb-etkinlikler.html"), "w").write(liste)
    adresler = sorted(set(re.findall(r'href="((?:https://(?:www\.)?gaziantep\.bel\.tr)?(?:/index\.php)?/tr/basin/etkinlikler/[a-z0-9-]+-\d+)"', liste)))
    sahneler = {}
    for a in adresler:
        if "tiyatro" not in a:
            continue
        adres = a if a.startswith("http") else GBB_KOK + a
        try:
            sayfa = getir(adres)
        except Exception as h:
            print("alınamadı:", adres, h)
            continue
        open(os.path.join(CIKTI, "ham", "gbb-" + adres.rstrip("/").split("/")[-1] + ".html"), "w").write(sayfa)
        satirlar = metin(sayfa)
        bm = re.search(r"<h1[^>]*>(.*?)</h1>", sayfa, re.S)
        baslik = re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", bm.group(1)))).strip() if bm else ""
        if "şehir tiyatrosu" not in baslik.lower():
            continue
        om = re.search(r"['‘’\"“”](.+?)['‘’\"“”]", baslik)
        oyun = (om.group(1) if om else baslik).strip()
        konum = ""
        for i, s in enumerate(satirlar):
            if s.lower().startswith("etkinlik konumu"):
                kalan = s[len("etkinlik konumu"):].strip(" :")
                konum = kalan or (satirlar[i + 1] if i + 1 < len(satirlar) else "")
                break
        if not konum:
            continue
        slug = gbb_sahne_slug(konum)
        sahne = sahneler.setdefault(slug, {"ad": konum, "adres": adres,
                                           "kaynak": "Gaziantep Büyükşehir Belediyesi (gaziantep.bel.tr)",
                                           "gosteriler": []})
        for tarih, saat in gbb_tarihler(satirlar):
            if tarih >= bugun.isoformat():
                sahne["gosteriler"].append({"tarih": tarih, "saat": saat, "oyun": oyun, "tukendi": False})
        time.sleep(1)
    for s in sahneler.values():
        s["gosteriler"].sort(key=lambda x: (x["tarih"], x["saat"]))
        print("gbb", s["ad"], len(s["gosteriler"]))
    return sahneler


ONCEKI = "https://raw.githubusercontent.com/meczupsanat/mola/gosteriler/gosteriler.json"


def onceki_sahneler(onek):
    """O sabah cevap vermeyen kaynağın dünkü programını korur (geçmiş günler düşer)."""
    try:
        eski = json.loads(getir(ONCEKI)).get("sahneler", {})
    except Exception as h:
        print("önceki program alınamadı:", h)
        return {}
    bugun = dt.datetime.now(dt.timezone(dt.timedelta(hours=3))).date().isoformat()
    sonuc = {}
    for k, v in eski.items():
        if k.startswith(onek):
            v["gosteriler"] = [g for g in v.get("gosteriler", []) if g.get("tarih", "") >= bugun]
            sonuc[k] = v
    print("önceki gün korundu:", onek, len(sonuc))
    return sonuc


def main():
    os.makedirs(os.path.join(CIKTI, "ham"), exist_ok=True)
    bugun = dt.datetime.now(dt.timezone(dt.timedelta(hours=3))).date()
    try:
        liste = getir(f"{KOK}/sahneler")
    except Exception as h:
        print("İBB sahne listesi alınamadı:", h)
        liste = ""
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
        sahneler.update(onceki_sahneler("dt-"))
    try:
        sahneler.update(gaziantep_sehir_tiyatrosu(bugun))
    except Exception as h:
        print("Gaziantep Şehir Tiyatrosu alınamadı:", h)
        sahneler.update(onceki_sahneler("gbb-"))
    json.dump({
        "guncellendi": dt.datetime.now(dt.timezone.utc).isoformat(timespec="minutes"),
        "kaynak": "İBB Şehir Tiyatroları (sehirtiyatrolari.ibb.istanbul)",  # dt- sahneleri kendi kaynağını taşır
        "sahneler": sahneler,
    }, open(os.path.join(CIKTI, "gosteriler.json"), "w"), ensure_ascii=False, indent=1)
    if not any(s["gosteriler"] for s in sahneler.values()):
        print("Hiç gösteri çözülemedi", file=sys.stderr)


if __name__ == "__main__":
    main()
