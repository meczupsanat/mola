"""Tek seferlik araştırma (24 Aralık 2026): Vikiveri kaydı bağlı olmayan
76 yer için Türkçe Vikipedi'de madde araması ve madde metinleri. Hikâyeler
bu metinlerden elle, kaynağa sadık kalarak yazılır.
Çıktı: arastir dalında hikaye_adaylari.json."""
import json, os, time, urllib.parse, urllib.request

UA = {"User-Agent": "MOLA-arastirma/1.3 (https://github.com/meczupsanat/mola)"}
API = "https://tr.wikipedia.org/w/api.php?"


def al(p):
    for deneme in range(5):
        try:
            istek = urllib.request.Request(API + urllib.parse.urlencode(p), headers=UA)
            with urllib.request.urlopen(istek, timeout=60) as c:
                return json.load(c)
        except Exception as h:  # noqa: BLE001
            print("hata", deneme, h)
            time.sleep(5 * (deneme + 1))
    return {}


girdi = json.load(open("tool/arastir/hikaye_girdi.json"))
cikti = {}
for i, ad, dosya in girdi:
    sehir = {"mersin.dart": "Mersin", "gaziantep.dart": "Gaziantep"}.get(dosya, "İstanbul")
    temiz = ad.split("(")[0].strip()
    d = al({"action": "query", "list": "search", "srsearch": f"{temiz} {sehir}",
            "srlimit": 3, "format": "json"})
    basliklar = [s["title"] for s in d.get("query", {}).get("search", [])]
    metinler = {}
    if basliklar:
        e = al({"action": "query", "prop": "extracts", "explaintext": 1,
                "titles": "|".join(basliklar), "format": "json", "redirects": 1})
        for s in e.get("query", {}).get("pages", {}).values():
            metinler[s.get("title", "")] = (s.get("extract") or "")[:6000]
    cikti[i] = {"ad": ad, "sehir": sehir, "adaylar": metinler}
    time.sleep(1.2)
print("bitti", len(cikti))
os.makedirs("tool/arastir/cikti", exist_ok=True)
json.dump(cikti, open("tool/arastir/cikti/hikaye_adaylari.json", "w"), ensure_ascii=False, indent=0)
