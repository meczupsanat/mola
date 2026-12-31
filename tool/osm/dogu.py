"""İstanbul'un 18 Aralık'ta çekilmeyen kısmını tek işte indirir.

GitHub Actions'da çalışır. Sırasıyla: gezi yerleri (cek.py), belediye
tesisleri (yemek.py), köklü yeme içme adayları (adla), hizmet noktaları,
banklar, sokak aydınlatması; sonra elenenlerin semti (Nominatim) ve Vikipedi
girişi. Sonuç iş kaydına sıkıştırılmış yazılır.
Veri © OpenStreetMap katkıcıları, ODbL lisansı.
"""
import base64
import gzip
import json
import os
import subprocess
import sys
import time
import urllib.parse
import urllib.request

BURASI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, BURASI)
import cek  # noqa: E402
import hizmet  # noqa: E402
import semt  # noqa: E402
import yemek  # noqa: E402

ALAN = cek.BOLGELER["istanbul"]
HAM = os.path.join(BURASI, "ham")
KOKLU = (
    "Pandeli|Kanaat|Yanyalı|Hacı Abdullah|Sultanahmet Köfte|Filibe Köfte|Erzincanlı|"
    "Ali Baba|Büryan|Baylan|Cafer Erol|Hacı Bekir|Üç Yıldız|Uc Yildiz|İnci Pasta|Inci Past|"
    "Sarıyer Börek|Badem Ezme|Hünkar|Rus Lokanta|Ayaspaşa|Rejans|1924|Güllüoğlu|"
    "Mandabatmaz|Agora Mey|Altan Şeker|Konyalı|Karaköy Balık|Grifin|Subaşı|Savoy|"
    "Asri Turşu|Petek Turşu|Kanlıca|İsmail Ağa|Çınaraltı|Hafız Mustafa|Beyaz Fırın|"
    "Şahin Lokanta|Cumhuriyet Mey|Çiya|Tarihi|Tarihî|Meşhur|Bankalar|Namlı|Develi|"
    "Gelik|Borsa Lokanta|Cemilzade|Pierre Loti|Piyer Loti|Çorlulu|Şark Kahve|Fazıl Bey|"
    "Kör Agop|Emek Kafe|Emek Cafe|Bebek Kahve|Despina|Safa Mey|Ali Usta|Mini Dondurma|"
    "Brasserie|Markiz|Lebon|Nimet Abla|Balkan Lokanta|Aslan Restaurant|Havuzlu|"
    "Hamdi|Lale İşkembe|Apik|Hayvore|Fıccın|Lades|Kelebek|Beykoz|Paça"
)


def bas(ad, js):
    print(f"OSMVERI-BASLA {ad}")
    sik = base64.b64encode(gzip.compress(json.dumps(js, ensure_ascii=False).encode())).decode()
    for i in range(0, len(sik), 4000):
        print("OSMVERI " + sik[i:i + 4000])
    print(f"OSMVERI-BIT {ad}")
    sys.stdout.flush()


def al(ad, seciciler, son="out center tags;"):
    f = cek.alan_suzgeci(ALAN)
    q = f"[out:json][timeout:300];({''.join(f'{s}{f};' for s in seciciler)});{son}"
    try:
        js = cek.indir(q)
    except RuntimeError as e:
        print("EKSIK", ad, e)
        return None
    print(ad, len(js.get("elements", [])))
    sys.stdout.flush()
    time.sleep(8)
    return js


def getir(url):
    istek = urllib.request.Request(
        url, headers={"User-Agent": "MOLA-veri (github.com/meczupsanat/mola)"})
    for deneme in range(3):
        try:
            with urllib.request.urlopen(istek, timeout=60) as y:
                return json.loads(y.read())
        except Exception as e:  # noqa: BLE001
            print("tekrar", e, file=sys.stderr)
            time.sleep(4 * (deneme + 1))
    return {}


def viki(kayitlar):
    """Vikiveri kimliği → Vikiveri özeti ve Türkçe Vikipedi girişi."""
    kimlikler = sorted({k["wikidata"] for k in kayitlar if k.get("wikidata")})
    sonuc = {}
    for i in range(0, len(kimlikler), 50):
        q = urllib.parse.urlencode({
            "action": "wbgetentities", "ids": "|".join(kimlikler[i:i + 50]), "format": "json",
            "props": "labels|descriptions|sitelinks|claims", "languages": "tr|en",
            "sitefilter": "trwiki|enwiki"})
        for kid, e in getir(f"https://www.wikidata.org/w/api.php?{q}").get("entities", {}).items():
            def ilk(p):
                try:
                    return e["claims"][p][0]["mainsnak"]["datavalue"]["value"]
                except (KeyError, IndexError):
                    return None
            sonuc[kid] = {
                "ad": {d: v["value"] for d, v in e.get("labels", {}).items()},
                "aciklama": {d: v["value"] for d, v in e.get("descriptions", {}).items()},
                "site": {d: v["title"] for d, v in e.get("sitelinks", {}).items()},
                "resim": ilk("P18"), "kurulus": ilk("P571"),
                "tur": [c["mainsnak"].get("datavalue", {}).get("value", {}).get("id")
                        for c in e.get("claims", {}).get("P31", [])],
            }
        time.sleep(1)
    for dil in ("tr", "en"):
        basliklar = {v["site"][f"{dil}wiki"]: k for k, v in sonuc.items()
                     if f"{dil}wiki" in v["site"] and "giris" not in v}
        liste = sorted(basliklar)
        for i in range(0, len(liste), 20):
            q = urllib.parse.urlencode({
                "action": "query", "prop": "extracts", "exintro": 1, "explaintext": 1,
                "exlimit": 20, "titles": "|".join(liste[i:i + 20]), "format": "json",
                "formatversion": 2})
            for s in getir(f"https://{dil}.wikipedia.org/w/api.php?{q}").get("query", {}).get("pages", []):
                if s.get("extract") and s["title"] in basliklar:
                    sonuc[basliklar[s["title"]]]["giris"] = [dil, s["extract"][:1800]]
            time.sleep(1)
    return sonuc


def main():
    os.makedirs(HAM, exist_ok=True)
    # Büyük alanda tek sorgu zaman aşımına uğrar; ikiye bölünür.
    ana = {"elements": []}
    for i in range(0, len(cek.SECICILER), 6):
        js = al(f"ana{i}", cek.SECICILER[i:i + 6])
        ana["elements"] += (js or {}).get("elements", [])
    tekil = {(e["type"], e["id"]): e for e in ana["elements"]}
    ana["elements"] = list(tekil.values())
    json.dump(ana, open(os.path.join(HAM, "istanbul.json"), "w", encoding="utf-8"), ensure_ascii=False)
    cikti = os.path.join(HAM, "elenen.json")
    subprocess.run([sys.executable, os.path.join(BURASI, "isle.py"), HAM,
                    os.path.join(BURASI, "..", ".."), cikti], check=True)
    elenen = json.load(open(cikti, encoding="utf-8"))

    y = al("yemek", yemek.SECICILER)
    koklu = al("koklu", [
        f'nwr["amenity"~"^(restaurant|cafe|fast_food|pub|bar|ice_cream)$"]["name"~"{KOKLU}",i]',
        f'nwr["shop"~"^(pastry|confectionery|bakery|coffee|tea|spices|deli|chocolate|dairy|food)$"]["name"~"{KOKLU}",i]',
    ])
    bas("elenen", elenen)
    bas("yemek", y)
    bas("koklu", koklu)
    h = {t: (al(t, s) or {}).get("elements") for t, s in hizmet.SECICILER.items()}
    bas("hizmet", h)

    yerler = {"osm-" + k["osm"]: (k["lat"], k["lon"]) for k in elenen["harita"] + elenen["elle"]}
    for e in (y or {}).get("elements", []) + (koklu or {}).get("elements", []):
        la = e.get("lat") or e.get("center", {}).get("lat")
        lo = e.get("lon") or e.get("center", {}).get("lon")
        if la:
            yerler[f"osm-{e['type'][0]}{e['id']}"] = (la, lo)
    bas("viki", viki(elenen["harita"] + elenen["elle"]))
    print("semt sorulacak", len(yerler))
    if os.environ.get("SEMTSIZ"):
        return
    semtler = {}
    for yid, (la, lo) in sorted(yerler.items())[:1800]:
        a = semt.ters(la, lo)
        semtler[yid] = [
            a.get("suburb") or a.get("quarter") or a.get("neighbourhood") or a.get("village") or a.get("hamlet"),
            a.get("town") or a.get("city_district") or a.get("county")]
        time.sleep(1.1)
    bas("semt", semtler)


if __name__ == "__main__":
    main()
