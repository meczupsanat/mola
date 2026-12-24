"""Tek seferlik araştırma (24 Aralık 2026): Kahve Tabela'da olup MOLA'da
olmayan müze ve kaleler için Vikiveri kaydı (ad, konum, tür, maddeler) ve
Türkçe / İngilizce Vikipedi metni. Yerler bu bilgilerden elle, kaynağa
sadık kalarak eklenir. Çıktı: arastir dalında eksik_yerler.json."""
import json, os, time, urllib.parse, urllib.request

UA = {"User-Agent": "MOLA-arastirma/1.5 (https://github.com/meczupsanat/mola)"}


def al(url):
    for deneme in range(5):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as c:
                return json.load(c)
        except Exception as h:  # noqa: BLE001
            print("hata", deneme, url[:80], h)
            time.sleep(5 * (deneme + 1))
    return {}


def metin(dil, baslik):
    d = al(f"https://{dil}.wikipedia.org/w/api.php?" + urllib.parse.urlencode({
        "action": "query", "prop": "extracts|info", "inprop": "url", "explaintext": 1,
        "titles": baslik, "format": "json", "redirects": 1}))
    for s in d.get("query", {}).get("pages", {}).values():
        if "missing" not in s:
            return {"baslik": s.get("title"), "adres": s.get("fullurl"),
                    "metin": (s.get("extract") or "")[:7000]}
    return None


def deger(iddialar, p):
    l = iddialar.get(p) or []
    out = []
    for x in l:
        v = x.get("mainsnak", {}).get("datavalue", {}).get("value")
        if v is not None:
            out.append(v)
    return out


girdi = json.load(open("tool/arastir/eksik_girdi.json"))
cikti = {}
for sehir, ad, q in girdi:
    e = al(f"https://www.wikidata.org/wiki/Special:EntityData/{q}.json").get("entities", {}).get(q, {})
    c = e.get("claims", {})
    kayit = {
        "sehir": sehir, "kahve_ad": ad,
        "tr": e.get("labels", {}).get("tr", {}).get("value"),
        "en": e.get("labels", {}).get("en", {}).get("value"),
        "aciklama_tr": e.get("descriptions", {}).get("tr", {}).get("value"),
        "aciklama_en": e.get("descriptions", {}).get("en", {}).get("value"),
        "konum": [(v.get("latitude"), v.get("longitude")) for v in deger(c, "P625")][:1],
        "tur": [v.get("id") for v in deger(c, "P31")],
        "kurulus": [v.get("time") for v in deger(c, "P571")][:1],
        "acilis": [v.get("time") for v in deger(c, "P1619")][:1],
        "site": deger(c, "P856")[:1],
        "resim": deger(c, "P18")[:1],
    }
    sl = e.get("sitelinks", {})
    if "trwiki" in sl:
        kayit["trwiki"] = metin("tr", sl["trwiki"]["title"])
        time.sleep(0.8)
    if "enwiki" in sl:
        kayit["enwiki"] = metin("en", sl["enwiki"]["title"])
        time.sleep(0.8)
    cikti[q] = kayit
    time.sleep(0.8)
print("bitti", len(cikti))
os.makedirs("tool/arastir/cikti", exist_ok=True)
json.dump(cikti, open("tool/arastir/cikti/eksik_yerler.json", "w"), ensure_ascii=False, indent=0)
