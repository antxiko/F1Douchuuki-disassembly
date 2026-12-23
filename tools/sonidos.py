#!/usr/bin/env python3
"""Los sonidos, ejecutando el motor del disquete (b03 a b06): A003 lo arranca, A000 pide una musica y A009 es un cuadro. Lo que escribe a
los puertos va a tools/fmsynth.c, que sintetiza el PSG y el YM2413 (MSX-MUSIC). Las musicas que dan vueltas suenan dos veces, con fundido.

Uso: sonidos.py <carpeta_mp3> [cual ...]
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import f1_run as R  # noqa: E402
import formatos as F  # noqa: E402
from f1_run import F1, GCC  # noqa: E402

CPU = 3579545.0
FS = CPU / 72
SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {"psg": (1.43, 0.90), "music": (0.42, 0.90)}      # lo que sube cada chip (ver fmsynth.c)
# nombre -> (modulo de sonido, lo que se pide, modulo del que sale la partitura)
MUSICAS = {"03_0": (3, 0x80, 3), "03_1": (3, 0x81, 3), "04_0": (4, 0x80, 4), "04_1": (4, 0x81, 4), "05_0": (5, 0x80, 5), "06_0": (6, 0x80, 6), "07_0": (6, 0x80, 7)}
PITIDOS = {"rojo": 1, "verde": 2}
SITIO = 0xE000                                          # RAM libre para el trocito que llama al motor


def corre(mod, n, partitura, chip, tope=60 * 200):
    """(preparacion, cuadros [(chip, registro, valor)], (inicio, duracion) o None)."""
    g = F1()
    g.hasta(0x4058)                         # las tablas de D680, en su sitio
    m = F.mod(mod)
    m = m[:0xA00] + F.mod(partitura)[0xA00:]
    for i, b in enumerate(m):
        g.mem[0xA000 + i] = b
    g.mem[0xC040] = 0xFF if chip == "psg" else 2
    # di / call A003 / <PIDE> ld a,n / call A000 / <CUADRO> nop / call A009 / jr CUADRO
    cod = bytes([0xF3, 0xCD, 0x03, 0xA0, 0x3E, n, 0xCD, 0x00, 0xA0, 0x00, 0xCD, 0x09, 0xA0, 0x18, 0xFA])
    for i, b in enumerate(cod):
        g.mem[SITIO + i] = b
    g.z.pc, g.z.sp, g.z.iff = SITIO, 0xDF00, 0
    g.vr[1] &= 0xDF                         # A003 acaba con `ei`: sin esto entrarian cuadros de mas
    pide, cuadro = SITIO + 4, SITIO + 9
    g.hasta(pide)
    g.sonidos()
    ini = [(0, 7, 0xB8), (0, 8, 0), (0, 9, 0), (0, 10, 0)]
    g.hasta(cuadro)
    out, principio, ant = [], None, None
    for k in range(tope):
        g.hasta(cuadro)
        out.append([x[1:] for x in g.sonidos()])
        if n < 0x80:
            if not g.mem[0xD614]:
                return ini, out, None
            continue
        p = g.w(0xD500)
        if not g.mem[0xD611]:
            return ini, out, None
        if ant is not None and p < ant:     # la partitura ha vuelto a empezar (b03:A492)
            if principio is not None:
                return ini, out, (principio, k - principio)
            principio = k
        ant = p
    raise RuntimeError("no acaba")


def sintetiza(inicio, cuadros, chip):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for k, c in enumerate([inicio] + cuadros):
            t = int(round(max(k - 1, 0) * FS / 60))
            for q, r, v in c:
                f.write(struct.pack("<IBBBB", t, q, r, v, 0))
    gp, gf = GANANCIA[chip]
    subprocess.check_call([EXE, ent, sal, str(int(len(cuadros) * FS / 60))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16)


def mp3(x, ruta):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x))
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(96), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())


def con_fundido(x, seg):
    import numpy as np
    k = min(int(seg * SALIDA), len(x))
    x[-k:] *= np.linspace(1.0, 0.0, k)
    return x


def saca(cual, chip, ruta):
    mod, n, par = MUSICAS[cual] if cual in MUSICAS else (3, PITIDOS[cual], 3)
    ini, cuadros, vuelta = corre(mod, n, par, chip)
    x = sintetiza(ini, cuadros + ([] if vuelta else [[]] * 40), chip).astype(float)
    if vuelta:                              # la segunda vuelta se va callando
        x = con_fundido(x, min(8, vuelta[1] / 60))
    mp3(x, ruta)
    return round(len(cuadros) / 60, 1), vuelta


def motores(ruta):
    """La salida de una carrera en un MSX sin MSX-MUSIC, del semaforo en adelante: los pitidos y los dos motores, por el PSG."""
    g = R.gran_premio(modo=1, fm=False)
    g.hasta(0x952C), g.corre(5), g.pulsa_hasta("espacio", 0x81AC)
    g.hasta(0x8DCD)
    g.sonidos()
    t0 = g._reloj.value
    ev = []
    while g.w(0xC82A) >> 3 < 420:
        if g.hasta(0x83DF, 0x8833) == 0x83DF:
            d = R.centro(g) - g.mem[0xC811]
            g.tecla("espacio", *(["derecha"] if d > 6 else ["izquierda"] if d < -6 else []))
        ev += g.sonidos()
    ciclos = 228 * 262
    n = int((ev[-1][0] - t0) / ciclos) + 1
    cuadros = [[] for _ in range(n + 1)]
    for t, c, r, v in ev:
        cuadros[int((t - t0) / ciclos)].append((c, r, v))
    x = con_fundido(sintetiza([(0, 7, 0xB8), (0, 8, 0), (0, 9, 0), (0, 10, 0)], cuadros, "psg").astype(float), 2)
    mp3(x, ruta)
    return round(n / 60, 1)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for q in sys.argv[2:] or list(MUSICAS) + list(PITIDOS) + ["motores"]:
        if q == "motores":
            print(q, motores(os.path.join(sys.argv[1], "motores.mp3")), flush=True)
            continue
        for chip in ("music", "psg") if q in MUSICAS else ("psg",):
            print(q, chip, saca(q, chip, os.path.join(sys.argv[1], "sonido_%s_%s.mp3" % (q, chip))), flush=True)
