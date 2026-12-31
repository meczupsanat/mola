"""Seçilen yerlerin Vikiveri/Vikipedi girişi ve semti; adla aranan yerler.

GitHub Actions'da çalışır: python3 tool/osm/zengin.py viki | semt0 | semt1 | adla
Yanındaki istek.json: {"yer": {kimlik: [enlem, boylam]}, "viki": ["Q..."]}.
"""
import json
import os
import sys
import time

import dogu
import parca
import semt

I = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "istek.json")))
AD = ("Feneri$|Fener$|Aya Yorgi|Agios Georgios|Αγίου Γεωργίου|Ruhban Okulu|Arkeopark|Ocaklı Ada|Şile Kalesi|Garipçe|Poyrazköy|"
      "Troçki|Köşkü$|Vapur İskelesi|Splendid|Bendi$|Mağara|Mübadele|Anastas|Höyük|Hipodrom|Namazgah|"
      "Kervansaray|Arboretum|Tabiat Parkı|Yassıada|Sivriada|Sedef Adası|Kaşık Adası|Manastır|Hamamı$|Sarnıcı|Kalesi$|Tarihi |Tarihî |"
      "Plajı$|Şelale|Çınarı|Müzesi$|Kilisesi$|Türbesi$|Çeşmesi$|Köprüsü$|Sarayı$|Saat Kulesi|Botanik")

p = sys.argv[1]
if p == "viki":
    dogu.bas("viki", dogu.viki([{"wikidata": q} for q in I["viki"]]))
elif p.startswith("semt"):
    n = int(p[4:])
    s = {}
    for yid, (la, lo) in sorted(I["yer"].items())[n::2]:
        a = semt.ters(la, lo)
        s[yid] = [a.get("suburb") or a.get("quarter") or a.get("neighbourhood") or a.get("village") or a.get("hamlet"),
                  a.get("town") or a.get("city_district") or a.get("county"), a.get("road")]
        time.sleep(1.2)
    dogu.bas(p, s)
else:
    parca.P["adla"] = [f'nwr["name"~"{AD}",i]["highway"!~"."]["shop"!~"."]["office"!~"."]["amenity"!~"^(restaurant|cafe|fast_food|bank|pharmacy|school|kindergarten|place_of_worship|parking|fuel|bus_station)$"]["public_transport"!~"."]["building"!~"^(apartments|residential|house)$"]["landuse"!~"."]["place"!~"^(neighbourhood|quarter|suburb)$"]']
    sys.argv = ["parca.py", "adla"]
    parca.main()
