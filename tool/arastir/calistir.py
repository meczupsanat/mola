"""Tek seferlik araştırma (24 Aralık 2026): seçilen Vikipedi maddelerinin
tam metni, her istekte tek madde (çoklu istekte yalnız ilk madde dolu gelir).
Çıktı: arastir dalında hikaye_metinleri.json."""
import json, os, time, urllib.parse, urllib.request

UA = {"User-Agent": "MOLA-arastirma/1.4 (https://github.com/meczupsanat/mola)"}
SECIM = {
    "fenerbahce-muzesi": "Fenerbahçe Müzesi",
    "florence-nightingale-muzesi": "Florence Nightingale Müzesi",
    "catalca-mubadele-muzesi": "Çatalca Mübadele Müzesi",
    "istanbul-su-muzesi": "İstanbul Su Müzesi",
    "elgiz-muzesi": "Elgiz Müzesi",
    "yildiz-porselen-fabrikasi": "Yıldız Çini ve Porselen Fabrikası",
    "taskisla": "Taşkışla",
    "ayrilik-cesmesi": "Ayrılık Çeşmesi",
    "abbas-aga-cesmesi": "Abbas Ağa Çeşmesi (Üsküdar)",
    "ladikli-ahmed-aga-cesmesi": "Ladikli Ahmed Ağa Çeşmesi",
    "dervis-pasa-cesmesi": "Derviş Paşa Çeşmesi (Zeytinburnu)",
    "nefise-hanim-cesmesi": "Nefise Hanım Çeşmesi (Cerrahpaşa)",
    "terazi-cesmesi-beykoz": "İshak Ağa Çeşmesi (Ortaçeşme, Beykoz)",
    "yogurtcu-cesmesi": "Yoğurtçu Çeşmesi",
    "baglar-cesmesi": "Tarihi Bağlar Çeşmesi",
    "mahmud-efendi-cesmesi": "Mahmud Efendi Çeşmesi (Beyoğlu)",
    "dt-mecidiyekoy-sahneleri": "Mecidiyeköy Büyük Sahne",
    "emirler-oren-yeri": "Emirler Ören Yeri ve Kent Ormanı Müzesi",
    "yenisehir-akm-mersin": "Atatürk Kültür Merkezi (Mersin)",
    "mersin-su-muzesi": "Mersin Su Müzesi",
    "coba-hoyuk": "Coba Höyük",
    "kiriskal-hoyugu": "Kırışkal Höyüğü",
    "hrisostomos-kalamis": "Ayios İoannis Hrisostomos Rum Ortodoks Kilisesi",
    "aya-dimitrios-kurucesme": "Kuruçeşme Ayios Dimitrios Rum Ortodoks Kilisesi",
    "buyukada-saat-kulesi": "Büyükada Saat Kulesi",
    "hafiza-15-temmuz": "Hafıza 15 Temmuz",
    "karikatur-mizah-muzesi": "Karikatür ve Mizah Müzesi",
    "nakipoglu-kamera-muzesi": "Kamera Müzesi",
    "cendere-sanat-muzesi": "Cendere Sanat Müzesi",
    "fildami-sarnici": "Fildamı Sarnıcı",
    "aspar-sarnici": "Aspar Sarnıcı",
    "aetios-sarnici": "Aetios Sarnıcı",
    "kazli-cesme": "Kazlı Çeşme",
    "abdi-kaptan-cesmesi": "Abdi Kaptan Çeşmesi",
    "anastasios-suru": "Anastasius Suru",
    "aya-nikola-buyukada": "Aya Nikola Manastırı",
    "aya-yorgi-yenikoy": "Yeniköy Aya Yorgi Rum Kilisesi",
    "panayia-uranon-edirnekapi": "Edirnekapı Panayia Kilisesi",
    "aya-paraskevi-buyukdere": "Aya Paraskevi Rum Ortodoks Kilisesi (Büyükdere)",
    "balino-panayia-balat": "Panayia Balinu Kilisesi",
    "genethlia-theotoku-besiktas": "Genethlia Theotoku Kilisesi",
}


def al(p):
    for deneme in range(5):
        try:
            u = "https://tr.wikipedia.org/w/api.php?" + urllib.parse.urlencode(p)
            with urllib.request.urlopen(urllib.request.Request(u, headers=UA), timeout=60) as c:
                return json.load(c)
        except Exception as h:  # noqa: BLE001
            print("hata", deneme, h)
            time.sleep(5 * (deneme + 1))
    return {}


cikti = {}
for i, baslik in SECIM.items():
    d = al({"action": "query", "prop": "extracts|info", "inprop": "url", "explaintext": 1,
            "titles": baslik, "format": "json", "redirects": 1})
    for s in d.get("query", {}).get("pages", {}).values():
        if "missing" not in s:
            cikti[i] = {"baslik": s.get("title"), "adres": s.get("fullurl"),
                        "metin": (s.get("extract") or "")[:9000]}
    time.sleep(1.2)
print("bitti", len(cikti))
os.makedirs("tool/arastir/cikti", exist_ok=True)
json.dump(cikti, open("tool/arastir/cikti/hikaye_metinleri.json", "w"), ensure_ascii=False, indent=0)
