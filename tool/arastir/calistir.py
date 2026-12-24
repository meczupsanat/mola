"""Tek seferlik araştırma (24 Aralık 2026): hikâyesi kısa kalan yerlerin
Türkçe Vikipedi maddelerinin metni (hikâyeleri kendi cümlelerimizle uzatmak
için kaynak). Çıktı: arastir dalında vikipedi_metinleri.json."""
import json, time, urllib.parse, urllib.request

UA = {"User-Agent": "MOLA-arastirma/1.1 (https://github.com/meczupsanat/mola)"}


def al(url):
    for deneme in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as c:
                return json.load(c)
        except Exception as h:  # noqa: BLE001
            print("hata", deneme, h)
            time.sleep(3 * (deneme + 1))
    return {}


yerler = json.load(open("tool/arastir/kisa_hikaye.json"))
qler = sorted({y[3] for y in yerler})
baslik = {}
for i in range(0, len(qler), 50):
    p = urllib.parse.urlencode({
        "action": "wbgetentities", "format": "json", "props": "sitelinks",
        "sitefilter": "trwiki", "ids": "|".join(qler[i:i + 50]),
    })
    d = al("https://www.wikidata.org/w/api.php?" + p)
    for q, e in d.get("entities", {}).items():
        t = e.get("sitelinks", {}).get("trwiki", {}).get("title")
        if t:
            baslik[q] = t
    time.sleep(0.5)
print("maddesi olan", len(baslik))

cikti = {}
ters = {t: q for q, t in baslik.items()}
basliklar = sorted(ters)
for i in range(0, len(basliklar), 20):
    p = urllib.parse.urlencode({
        "action": "query", "format": "json", "prop": "extracts",
        "explaintext": 1, "exintro": 1, "exlimit": 20, "redirects": 1,
        "titles": "|".join(basliklar[i:i + 20]),
    })
    d = al("https://tr.wikipedia.org/w/api.php?" + p)
    yon = {r["to"]: r["from"] for r in d.get("query", {}).get("redirects", [])}
    for _, sayfa in d.get("query", {}).get("pages", {}).items():
        t = sayfa.get("title", "")
        q = ters.get(t) or ters.get(yon.get(t, ""))
        if q:
            metin = sayfa.get("extract") or ""
            cikti[q] = {"baslik": t, "metin": metin[:6000], "uzunluk": len(metin)}
    time.sleep(1.5)

import os
os.makedirs("tool/arastir/cikti", exist_ok=True)
json.dump(cikti, open("tool/arastir/cikti/vikipedi_metinleri.json", "w"), ensure_ascii=False, indent=0)
print("yazildi", len(cikti))
