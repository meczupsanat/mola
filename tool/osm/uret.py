import json, sys, re
d = json.load(open(sys.argv[1]))
mola = sys.argv[2]
EN_TUR = {"park": "park", "koru": "grove", "tabiat alanı": "nature area", "seyir noktası": "viewpoint", "müze": "museum",
          "galeri": "gallery", "kültür merkezi": "cultural centre", "sahne": "stage", "konser salonu": "concert hall",
          "çarşı": "bazaar", "pazar yeri": "market", "cami": "mosque", "kilise": "church", "sinagog": "synagogue",
          "ibadet yeri": "place of worship"}
def q(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$") + "'"
def kaynak(k):
    p = ["OpenStreetMap katkıcıları (openstreetmap.org)"]
    if k.get("wikipedia"): p.append("Vikipedi (wikipedia.org)")
    if k.get("wikidata"): p.append("Vikiveri (wikidata.org)")
    return "; ".join(p)
ids = set()
def kimlik(k):
    i = "osm-" + k["osm"]
    assert i not in ids; ids.add(i); return i
ust = ("import 'package:latlong2/latlong.dart';\n\nimport '../../model/kultur_puani.dart';\nimport '../../model/mekan.dart';\n\n"
       "// OpenStreetMap'ten toplu çekilen yerler (18 Aralık 2026). tool/osm/ ile üretildi;\n"
       "// elle düzeltme yapılacaksa yer elle tutulan şehir dosyasına taşınmalı.\n"
       "// Veri © OpenStreetMap katkıcıları, ODbL lisansıyla.\n\n")
tr_out = [ust, "/// OpenStreetMap'ten gelen, ölçülerden geçen yerler.\nfinal List<Mekan> osmMekanlari = [\n"]
en_out = ["// OpenStreetMap'ten gelen yerlerin İngilizcesi; tool/osm/ ile üretildi.\n\nimport '../../model/mekan.dart';\n\n",
          "const Map<String, MekanCevirisi> osmCevirileri = {\n"]
vk_out = ["// OpenStreetMap kayıtlarındaki Vikiveri kimlikleri; tool/osm/ ile üretildi.\n\nconst Map<String, String> osmVikiveri = {\n"]
EK_TR = " Bilgileri OpenStreetMap katkıcılarından geliyor; hikâyesi henüz yazılmadı."
EK_EN = " Its details come from OpenStreetMap contributors; its story has not been written yet."
# Aynı adı taşıyan Beltur tesisleri semtiyle ayrılır (28 Aralık).
AD_DUZELT = {
    'osm-n2447596593': 'Beltur · Suadiye, Kadıköy',
    'osm-n9783089118': 'Beltur · Cankurtaran, Fatih',
    'osm-n10276272703': 'Beltur · Göztepe, Kadıköy',
    'osm-n11744988413': 'Beltur · Fenerbahçe, Kadıköy',
    'osm-n12650644076': 'Beltur · Piri Paşa, Beyoğlu',
    'osm-n14237804101': 'Beltur · Hocapaşa, Fatih',
    'osm-w989037101': 'Beltur · Çamlıtepe, Sarıyer',
    'osm-w1144928028': 'Beltur · Zafer, Esenyurt',
    'osm-w1159054863': 'Beltur · Ferah, Üsküdar',
    'osm-w1243540508': 'Beltur · Denizköşkler, Avcılar',
    'osm-w1256603244': 'Beltur · Ataköy, Bakırköy',
    'osm-w1529757372': 'Beltur · Harbiye, Şişli',
}
for k in d["harita"]:
    i = kimlik(k)
    k["ad"] = AD_DUZELT.get(i, k["ad"])
    ozet = k["ozet"]; en = k["en"]
    if k["adres"]:
        ozet_tam = ozet
    hik = ozet + EK_TR; hik_en = en + EK_EN
    p = k["puan"]
    satir = [f"  Mekan(\n    id: {q(i)},\n    ad: {q(k['ad'])},\n    tur: MekanTuru.{k['tur']},\n",
             f"    konum: LatLng({k['lat']}, {k['lon']}),\n    ozet: {q(ozet)},\n    hikaye: {q(hik)},\n    kaynak: {q(kaynak(k))},\n",
             f"    puan: KulturPuani(\n      derinlik: {p[0]},\n      resmiTaninirlik: {p[1]},\n      yerelKimlik: {p[2]},\n      hikayeGucu: {p[3]},\n      ozgunluk: {p[4]},\n    ),\n"]
    enl = f"  {q(i)}: MekanCevirisi(\n    ozet: {q(en)},\n    hikaye: {q(hik_en)},\n"
    if k["kapali"]:
        satir.append("    kapali: true,\n    kapaliNedeni: 'OpenStreetMap\\'te kullanılmıyor diye kayıtlı; gitmeden önce durumuna bakın.',\n")
        enl += "    kapaliNedeni: 'Recorded on OpenStreetMap as no longer in use; check its state before you go.',\n"
    if k["adres"]:
        satir.append(f"    adres: {q(k['adres'])},\n")
    satir.append("  ),\n")
    tr_out += satir
    en_out.append(enl + "  ),\n")
    if k.get("wikidata") and re.fullmatch(r"Q\d+", k["wikidata"]) and k["tur"] != "molaNoktasi":
        vk_out.append(f"  {q(i)}: {q(k['wikidata'])},\n")
tr_out.append("];\n\n/// OpenStreetMap'ten gelip puanı sınırda kalan yerler; haritaya girmez.\nconst List<ElleBakilacakOsm> osmElleBakilacaklar = [\n")
for k in d["elle"]:
    i = kimlik(k)
    tr_out.append(f"  ElleBakilacakOsm({q(i)}, {q(k['ad'])}, LatLng({k['lat']}, {k['lon']}), {q(k['tr'] + ', ' + str(k['toplam']) + ' puan')}),\n")
tr_out.append("];\n\n/// Ham kayıt; pilot_mekanlar.dart ElleBakilacak'a çevirir.\nclass ElleBakilacakOsm {\n  const ElleBakilacakOsm(this.id, this.ad, this.konum, this.neden);\n  final String id;\n  final String ad;\n  final LatLng konum;\n  final String neden;\n}\n")
en_out.append("};\n"); vk_out.append("};\n")
open(f"{mola}/lib/veri/mekanlar/osm.dart", "w").write("".join(tr_out))
open(f"{mola}/lib/veri/mekanlar/osm_en.dart", "w").write("".join(en_out))
open(f"{mola}/lib/veri/mekanlar/osm_vikiveri.dart", "w").write("".join(vk_out))
print(len(d["harita"]), len(d["elle"]), sum(1 for k in d["harita"] if k["kapali"]))
