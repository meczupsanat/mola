"""Tek seferlik araştırma (24 Aralık 2026): yerlerin fotoğraflarını uygulama
içinde değil burada bir kez bulmak. Vikiveri'den P18 (fotoğraf) ve P625
(konum), Commons'tan küçük fotoğraf adresi, yazar ve lisans. Vikiveri konumu
yerin haritadaki konumundan 400 m'den uzaksa fotoğraf alınmaz (uygulamadaki
kuralın aynısı). Çıktı: arastir dalında mekan_fotograflari.json."""
import json, math, os, re, time, urllib.parse, urllib.request

UA = {"User-Agent": "MOLA-arastirma/1.2 (https://github.com/meczupsanat/mola)"}


def al(url, veri=None):
    for deneme in range(5):
        try:
            istek = urllib.request.Request(url, data=veri, headers=UA)
            with urllib.request.urlopen(istek, timeout=90) as c:
                return json.load(c)
        except Exception as h:  # noqa: BLE001
            print("hata", deneme, h)
            time.sleep(5 * (deneme + 1))
    return {}


def metre(a, b):
    r = 6371000
    p1, p2 = math.radians(a[0]), math.radians(b[0])
    dp, dl = p2 - p1, math.radians(b[1] - a[1])
    h = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(h))


def htmlsiz(t):
    t = re.sub(r"<[^>]*>", " ", t or "")
    for a, b in (("&amp;", "&"), ("&quot;", '"'), ("&#39;", "'"), ("&nbsp;", " ")):
        t = t.replace(a, b)
    return re.sub(r"\s+", " ", t).strip()


girdi = json.load(open("tool/arastir/foto_girdi.json"))
qler = sorted({g[1] for g in girdi})
bilgi = {}
for i in range(0, len(qler), 150):
    degerler = " ".join("wd:" + q for q in qler[i:i + 150])
    sorgu = (
        "SELECT ?item ?img ?c WHERE { VALUES ?item { " + degerler + " } "
        "?item wdt:P18 ?img . OPTIONAL { ?item wdt:P625 ?c } }"
    )
    d = al(
        "https://query.wikidata.org/sparql",
        urllib.parse.urlencode({"query": sorgu, "format": "json"}).encode(),
    )
    for b in d.get("results", {}).get("bindings", []):
        q = b["item"]["value"].rsplit("/", 1)[-1]
        if q in bilgi:
            continue
        dosya = urllib.parse.unquote(b["img"]["value"].rsplit("/", 1)[-1])
        c = b.get("c", {}).get("value", "")
        m = re.match(r"Point\(([-0-9.]+) ([-0-9.]+)\)", c)
        bilgi[q] = (dosya, (float(m.group(2)), float(m.group(1))) if m else None)
    time.sleep(2)
print("fotoğrafı olan kayıt", len(bilgi))

dosyalar = sorted({v[0] for v in bilgi.values()})
commons = {}
for i in range(0, len(dosyalar), 20):
    p = urllib.parse.urlencode({
        "action": "query", "format": "json", "prop": "imageinfo",
        "iiprop": "url|extmetadata", "iiurlwidth": "900",
        "iiextmetadatafilter": "LicenseShortName|Artist|Credit",
        "titles": "|".join("File:" + d for d in dosyalar[i:i + 20]),
    })
    # extmetadata ağır bir alan; Commons cevabı parça parça verir (continue).
    sayfalar, devam = {}, {}
    ad = {}
    for _ in range(30):
        d = al("https://commons.wikimedia.org/w/api.php?" + p + ("&" + urllib.parse.urlencode(devam) if devam else ""))
        q = d.get("query", {})
        ad.update({n["to"]: n["from"] for n in q.get("normalized", [])})
        for k, v in q.get("pages", {}).items():
            if v.get("imageinfo"):
                sayfalar[k] = v
            else:
                sayfalar.setdefault(k, v)
        devam = d.get("continue") or {}
        if not devam:
            break
        time.sleep(0.5)
    if i == 0:
        os.makedirs("tool/arastir/cikti", exist_ok=True)
        json.dump({"istek": p, "cevap": d, "sayfalar": sayfalar}, open("tool/arastir/cikti/commons_ornek.json", "w"), ensure_ascii=False, indent=1)
    for sayfa in sayfalar.values():
        ii = (sayfa.get("imageinfo") or [None])[0]
        if not ii:
            continue
        baslik = ad.get(sayfa.get("title", ""), sayfa.get("title", ""))
        dosya = baslik.split(":", 1)[-1]
        ek = ii.get("extmetadata", {})
        lisans = htmlsiz(ek.get("LicenseShortName", {}).get("value", ""))
        yazar = htmlsiz(ek.get("Artist", {}).get("value", "")) or htmlsiz(ek.get("Credit", {}).get("value", ""))
        adres = ii.get("thumburl") or ii.get("url") or ""
        if lisans and yazar and adres.startswith("https://upload.wikimedia.org/"):
            commons[dosya] = {
                "adres": adres, "dosya": dosya, "lisans": lisans,
                "yazar": yazar if len(yazar) <= 60 else yazar[:57] + "…",
            }
    time.sleep(1)
print("commons bilgisi", len(commons))

cikti = {}
uzak = 0
for i, q, en, boy in girdi:
    b = bilgi.get(q)
    if not b:
        continue
    dosya, konum = b
    if konum is None or metre((en, boy), konum) > 400:
        uzak += 1
        continue
    c = commons.get(dosya) or commons.get(dosya.replace("_", " "))
    if c:
        cikti[i] = c
print("yer", len(cikti), "uzak", uzak)
os.makedirs("tool/arastir/cikti", exist_ok=True)
json.dump(cikti, open("tool/arastir/cikti/mekan_fotograflari.json", "w"), ensure_ascii=False, indent=0)
