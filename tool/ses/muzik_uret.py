"""MOLA için özgün, telifsiz şehir müzikleri üretir (numpy ile sentez).

Her şehir için yavaş, sakin bir parça: yerde hafif bir dem (drone), üstünde
telli bir çalgıyı andıran tellerle (Karplus-Strong) makam dizisinden bir
ezgi. Hikâye anlatılırken arkada çok kısık çalınır.
"""
import numpy as np, subprocess, sys, os
SR = 22050
rng = np.random.default_rng(7)

def ks(f, sure, parlak=0.5, sonum=0.996):
    n = int(SR * sure); p = max(2, int(SR / f))
    buf = rng.uniform(-1, 1, p) * 0.5
    # yumuşak tını
    buf = np.convolve(buf, [0.5, 0.5], 'same')
    out = np.zeros(n)
    for i in range(n):
        out[i] = buf[i % p]
        j = (i + 1) % p
        buf[i % p] = sonum * (parlak * buf[i % p] + (1 - parlak) * buf[j])
    env = np.minimum(1, np.arange(n) / (0.004 * SR))
    return out * env

def dem(f, sure, hacim=0.08):
    t = np.arange(int(SR * sure)) / SR
    s = (np.sin(2*np.pi*f*t) + 0.4*np.sin(2*np.pi*2*f*t) + 0.2*np.sin(2*np.pi*3*f*t+0.3))
    trem = 0.85 + 0.15*np.sin(2*np.pi*0.07*t)
    nefes = np.convolve(rng.normal(0, 1, len(t)), np.ones(200)/200, 'same') * 0.15
    return (s * trem + nefes) * hacim

def yanki(x, gecikme=0.23, geri=0.35, kez=4):
    y = x.copy()
    for k in range(1, kez+1):
        d = int(SR * gecikme * k)
        y[d:] += x[:-d] * (geri ** k)
    return y

def parca(dizi_hz, kok, ezgi, tempo, sure, ad):
    n = int(SR * sure); mix = np.zeros(n)
    mix += dem(kok / 2, sure) + dem(kok * 3 / 4, sure, 0.03)
    vurus = 60 / tempo; t = 1.0; i = 0
    while t < sure - 4:
        derece, uzun = ezgi[i % len(ezgi)]
        if derece is not None:
            f = dizi_hz[derece]
            nota = ks(f, min(3.5, uzun * vurus + 1.5)) * 0.32
            a = int(t * SR); b = min(n, a + len(nota)); mix[a:b] += nota[:b-a]
            # bazen bir oktav altta ikinci tel
            if i % 7 == 0:
                nota2 = ks(f / 2, 3.0, 0.6) * 0.18
                b2 = min(n, a + len(nota2)); mix[a:b2] += nota2[:b2-a]
        t += uzun * vurus * (1 + rng.uniform(-0.04, 0.04)); i += 1
    mix = yanki(mix)
    # başta ve sonda yumuşak geçiş: döngü olarak çalınınca kesik duyulmaz
    f = int(SR * 4); mix[:f] *= np.linspace(0, 1, f); mix[-f:] *= np.linspace(1, 0, f)
    mix /= np.max(np.abs(mix)) * 1.15
    pcm = (mix * 32767).astype(np.int16).tobytes()
    yol = f'/home/claude/muzik/{ad}.mp3'
    subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-f', 's16le', '-ar', str(SR), '-ac', '1', '-i', '-',
                    '-b:a', '64k', yol], input=pcm, check=True)
    print(ad, os.path.getsize(yol))

def dizi(kok, cent):
    return [kok * 2 ** (c / 1200) for c in cent]

# İstanbul: Hicaz dizisi (Re-Mi♭-Fa♯-Sol-La-Si♭-Do-Re), yavaş, dalga gibi.
hicaz = dizi(293.66, [0, 113, 384, 498, 702, 792, 996, 1200, 1313, 1584])
ezgi_ist = [(4,2),(5,1),(4,1),(3,2),(2,1),(1,1),(2,3),(None,1),(0,1),(1,1),(2,2),(3,1),(4,3),(None,1),
            (7,2),(6,1),(5,1),(4,2),(3,1),(2,1),(1,2),(2,1),(0,4),(None,2)]
# Gaziantep: Kürdi dizisi (La-Si♭-Do-Re-Mi-Fa-Sol-La), biraz daha canlı.
kurdi = dizi(220.0, [0, 90, 294, 498, 702, 792, 996, 1200, 1290, 1494])
ezgi_ant = [(0,1),(1,1),(2,1),(3,2),(2,1),(3,1),(4,2),(3,1),(2,1),(1,2),(0,2),(None,1),
            (4,1),(5,1),(4,1),(3,1),(4,2),(5,1),(6,1),(7,3),(5,1),(4,1),(3,1),(2,1),(1,1),(0,3),(None,2)]
# Mersin: Rast'a yakın, açık ve deniz gibi geniş (Sol-La-Si-Do-Re-Mi-Fa♯-Sol).
rast = dizi(196.0, [0, 204, 384, 498, 702, 906, 1086, 1200, 1404, 1584])
ezgi_mer = [(0,2),(2,1),(4,2),(5,1),(4,2),(None,1),(3,1),(2,1),(1,1),(2,3),(None,1),
            (4,1),(5,1),(7,3),(5,1),(4,1),(2,2),(3,1),(1,1),(0,4),(None,2)]

parca(hicaz, 293.66, ezgi_ist, 52, 75, 'istanbul')
parca(kurdi, 220.0, ezgi_ant, 60, 75, 'gaziantep')
parca(rast, 196.0, ezgi_mer, 48, 75, 'mersin')
