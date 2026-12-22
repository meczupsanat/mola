"""osm-hizmet verisinden lib/veri/hizmet_noktalari.dart üretir."""
import json, math, re, sys, os, glob
KOK = sys.argv[1] if len(sys.argv) > 1 else '/home/claude/osmhizmet'
CIKTI = sys.argv[2] if len(sys.argv) > 2 else '/home/claude/mola/lib/veri/hizmet_noktalari.dart'

def merkez(e):
    if 'lat' in e: return e['lat'], e['lon']
    c = e.get('center'); return (c['lat'], c['lon']) if c else (None, None)

def m(a, b):
    R = 6371000; la1, lo1 = map(math.radians, a); la2, lo2 = map(math.radians, b)
    x = (lo2-lo1)*math.cos((la1+la2)/2); y = la2-la1
    return R*math.hypot(x, y)

def q(s):
    return "'" + s.replace('\\', '\\\\').replace("'", "\\'").replace('$', '\\$') + "'"

ULASIM_AD = re.compile(r'otogar|terminal|garaj|minibüs|dolmuş|başdura|meşot|havalimanı|havaalanı|hava alanı|airport', re.I)
noktalar = []; banklar = []
for f in sorted(glob.glob(os.path.join(KOK, '*.json'))):
    d = json.load(open(f))
    for e in (d.get('havalimani') or []):
        t = e['tags']; ad = t.get('name:tr') or t.get('name')
        # Yolcu uçuşuna kapalı: Atatürk (2019, kargo ve genel havacılık),
        # Adana Şakirpaşa (11 Ağustos 2024, Çukurova'ya taşındı); askerî üsler.
        if not ad or t.get('iata') in ('ISL', 'ADA') or 'military' in t or 'Hava Üssü' in ad: continue
        ad = re.sub(r'\s*\([A-Z]{3}\)$', '', ad)
        la, lo = merkez(e)
        noktalar.append(dict(id=f"osm-{e['type'][0]}{e['id']}", tur='ulasim', alt='havalimani', ad=ad, konum=(la, lo)))
    for e in (d.get('ulasim') or []):
        t = e['tags']; ad = t.get('name')
        if not ad or not ULASIM_AD.search(ad): continue
        if t.get('aeroway') == 'terminal' and not re.search(r'havalimanı|hava alanı', ad, re.I): continue
        if 'İstanbul Atatürk Havalimanı' in ad or 'Şakirpaşa' in ad: continue
        la, lo = merkez(e)
        if la is None: continue
        alt = ('havalimani' if re.search(r'havalimanı|hava alanı|airport', ad, re.I)
               else 'otogar' if re.search(r'otogar|terminal|meşot', ad, re.I)
               else 'minibus' if re.search(r'minibüs|dolmuş|başdura', ad, re.I)
               else None)
        if alt is None: continue  # belediye otobüs garajları yolcuya açık değil
        noktalar.append(dict(id=f"osm-{e['type'][0]}{e['id']}", tur='ulasim', alt=alt, ad=ad, konum=(la, lo)))
    for e in (d.get('tuvalet') or []):
        t = e['tags']
        if t.get('access') in ('private', 'no', 'customers'): continue
        la, lo = merkez(e)
        if la is None: continue
        noktalar.append(dict(id=f"osm-{e['type'][0]}{e['id']}", tur='tuvalet', alt='tuvalet',
            ad=t.get('name') or '', konum=(la, lo), ucret=t.get('fee'), ucretYazi=t.get('charge'),
            tekerlekli=(t.get('wheelchair') or '').split(';')[0] or None, saat=t.get('opening_hours'),
            bebek=t.get('changing_table') == 'yes' or t.get('diaper') == 'yes'))
    for e in (d.get('bank') or []):
        la, lo = merkez(e)
        if la is not None: banklar.append((round(la, 6), round(lo, 6)))
    for e in (d.get('sarj_akulu') or []):
        noktalar.append(e)

# Aynı ad ve 400 m içinde olan ulaşım noktaları bir kez.
tekil = []
for n in noktalar:
    if n['tur'] == 'ulasim' and any(x['tur'] == 'ulasim' and x['alt'] == n['alt'] and
            m(x['konum'], n['konum']) < (6000 if n['alt'] == 'havalimani' else 600) for x in tekil):
        continue
    tekil.append(n)

def deger(v):
    return 'null' if v is None else q(v)

satir = ["// Üretildi: tool/osm/hizmet_uret.py. Veri © OpenStreetMap katkıcıları (ODbL).",
         "// ignore_for_file: lines_longer_than_80_chars", "",
         "import 'package:latlong2/latlong.dart';", "", "import '../model/hizmet.dart';", "",
         "const List<HizmetNoktasi> hizmetNoktalari = ["]
for n in tekil:
    la, lo = n['konum']
    ek = []
    if n.get('ucret') in ('yes', 'no'): ek.append(f"ucretli: {'true' if n['ucret']=='yes' else 'false'}")
    if n.get('ucretYazi'): ek.append(f"ucretYazisi: {q(n['ucretYazi'])}")
    if n.get('tekerlekli') in ('yes', 'limited', 'no', 'designated'):
        ek.append(f"tekerlekli: {q('yes' if n['tekerlekli']=='designated' else n['tekerlekli'])}")
    if n.get('saat'): ek.append(f"saat: {q(n['saat'])}")
    if n.get('bebek'): ek.append("bebekBakim: true")
    if n.get('kaynak'): ek.append(f"kaynak: {q(n['kaynak'])}")
    satir.append(f"  HizmetNoktasi(id: {q(n['id'])}, tur: HizmetTuru.{n['tur']}, alt: {q(n['alt'])}, ad: {q(n['ad'])}, konum: LatLng({la:.6f}, {lo:.6f}){''.join(', '+x for x in ek)}),")
satir.append("];"); satir.append("")
satir.append("/// Bank ve piknik masaları: rotanın yanında oturacak yer var mı.")
satir.append("const List<(double, double)> oturmaYerleri = [")
for la, lo in banklar: satir.append(f"  ({la}, {lo}),")
satir.append("];")
open(CIKTI, 'w').write("\n".join(satir) + "\n")
import collections
print(collections.Counter((n['tur'], n['alt']) for n in tekil), len(banklar), file=sys.stderr)
print([n['ad'] for n in tekil if n['tur']=='ulasim'], file=sys.stderr)
