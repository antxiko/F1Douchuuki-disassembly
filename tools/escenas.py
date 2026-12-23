#!/usr/bin/env python3
"""Las pantallas y los GIF: el disquete ejecutado (tools/f1_run.py) y conducido con las teclas del juego.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image  # noqa: E402

import f1_run as R  # noqa: E402

SAL = [""]
PASO = 3                                     # cuadros del MSX por cada uno del GIF


def ruta(n):
    r = os.path.join(SAL[0], n)
    os.makedirs(os.path.dirname(r), exist_ok=True)
    return r


def foto(g, n):
    g.foto().quantize(64, dither=0).save(ruta(n + ".png"), optimize=True)


def gif(fs, n, paso=PASO, veces=1, corte=None):
    if corte:
        fs = [f.crop(corte) for f in fs]
    if veces > 1:
        fs = [f.resize((f.width * veces, f.height * veces), Image.NEAREST) for f in fs]
    pal = Image.new("RGB", (fs[0].width, fs[0].height * min(8, len(fs))))
    for i in range(min(8, len(fs))):
        pal.paste(fs[i * len(fs) // min(8, len(fs))], (0, fs[0].height * i))
    pal = pal.quantize(64, dither=0)
    q = [f.quantize(palette=pal, dither=0) for f in fs]
    out, dur = [], []
    ms = paso * 1000 / 59.92
    for f in q:
        if out and out[-1].tobytes() == f.tobytes():
            dur[-1] += ms
        else:
            out.append(f)
            dur.append(ms)
    out[0].save(ruta(n + ".gif"), save_all=True, append_images=out[1:], duration=[int(round(d / 10) * 10) for d in dur], loop=0, disposal=1, optimize=True)


def graba(g, cuadros, que=None, paso=PASO):
    """Fotos cada `paso` cuadros. que(g) dice las teclas."""
    fs = []
    for _ in range(cuadros // paso):
        if que:
            g.tecla(*que(g))
        g.corre(paso)
        fs.append(g.foto())
    return fs


def recto(g, extra=(), dx=0):
    d = R.centro(g) + dx - g.mem[0xC811]
    return ("espacio",) + tuple(extra) + (("derecha",) if d > 10 else ("izquierda",) if d < -10 else ())


def lanzado(g, v=3):
    """A 100 x v km/h, para no esperar."""
    g.mem[0xC807], g.mem[0xC808] = 0, v
    return g


# ---------------------------------------------------------------- menus
def titulo():
    g = R.F1()
    g.hasta(0x4038)
    f = graba(g, 90)
    g.hasta(0x5030, tope=900)
    f += graba(g, 240)
    gif(f, "titulo")
    foto(g, "pantallas/titulo")


def menus():
    g = R.F1()
    g.hasta(0x5030), g.corre(2)
    g.pulsa("abajo", cuadros=6)
    g.pulsa_hasta("espacio", 0x503D)
    g.hasta(0x5106), g.corre(20)
    for t in ("abajo", "abajo", "abajo", "derecha", "derecha", "derecha", "derecha", "derecha", "derecha", "derecha"):
        g.pulsa(t, cuadros=6)
    for i, c in enumerate("ﾀﾛｽｹ".encode("cp932")):
        g.mem[0xC70C + i] = c ^ 0x20
    g.pulsa("espacio", cuadros=6)
    foto(g, "pantallas/nombre")
    g.pulsa("ESC", cuadros=8), foto(g, "pantallas/nombre_katakana"), g.pulsa("ESC", cuadros=8), foto(g, "pantallas/nombre_letras"), g.pulsa("ESC", cuadros=8)
    g.mem[0xC771], g.mem[0xC772] = 5, 8
    g.pulsa_hasta("espacio", 0x5124)
    g.hasta(0x5A8E), g.corre(20)
    f = graba(g, 12)
    for _ in range(12):
        g.pulsa_hasta("abajo", 0x5AD6)
        g.hasta(0x5A8E), g.corre(1)
        f += graba(g, 30)
    gif(f, "equipos")
    foto(g, "pantallas/equipo")
    g.pulsa_hasta("espacio", 0x5AAB)
    g.hasta(0x5B72), g.corre(20), foto(g, "pantallas/rival")
    g.pulsa_hasta("espacio", 0x5B83)
    g.hasta(0x4B52), g.corre(20)
    f = graba(g, 30)
    for t in ("espacio",) * 3 + ("abajo",) + ("espacio",) * 4 + ("abajo", "abajo") + ("espacio",) * 3 + ("abajo",):
        f += graba(g, 9, lambda _: (t,)) + graba(g, 9)
    gif(f, "ajuste")
    foto(g, "pantallas/ajuste")


def mapa():
    g = R.F1()
    g.hasta(0x5030), g.corre(2)
    g.pulsa_hasta("espacio", 0x503D)
    g.hasta(0x56DE), g.corre(20)
    f = graba(g, 12)
    for _ in range(10):
        f += graba(g, 6, lambda _: ("abajo",)) + graba(g, 24)
    gif(f, "lista")
    foto(g, "pantallas/lista")
    g.pulsa_hasta("espacio", 0x572B)
    g.hasta(0x4EB7), g.corre(2)
    gif(graba(g, 180, paso=4), "mapa", paso=4)
    foto(g, "pantallas/mapa")
    for k in range(16):                     # el mapa de cada circuito, con su ruta encendida
        g = R.F1()
        g.hasta(0x5030), g.corre(2)
        g.pulsa_hasta("espacio", 0x503D)
        g.hasta(0x56DE), g.corre(6)
        g.pulsa_hasta("espacio", 0x572B)
        g.hasta(0x4A23)
        g.mem[0xC700] = k
        g.z.a = k
        g.hasta(0x4EB7), g.corre(40), foto(g, "mapas/mapa%02d" % k)


# ---------------------------------------------------------------- carrera
def salida():
    g = R.gran_premio(modo=1)
    g.hasta(0x952C), g.corre(20), foto(g, "pantallas/parrilla")
    g.pulsa_hasta("espacio", 0x81AC)
    g.hasta(0x8DCD), g.corre(1)
    f = graba(g, 1500, recto)
    gif(f, "salida")
    foto(g, "pantallas/carrera")


def trafico():
    g = R.a_la_salida(R.gran_premio(modo=1, circuito=9))
    R.hasta_fila(g, 700), lanzado(g, 2)
    gif(graba(g, 600, recto), "trafico")


def boxes():
    """Entra en un area de servicio con el coche cascado: el juego toma el mando y lo arregla."""
    import formatos as F
    for k, ini in [(k, f) for k in (0, 3, 5) for f, c, _, _, _ in F.tramos(k) if c == 21]:
        g = R.a_la_salida(R.gran_premio(modo=0, circuito=k))
        R.hasta_fila(g, ini - 24), lanzado(g, 1)
        for a, v in ((0xC828, 6), (0xC820, 12), (0xC834, 0x90), (0xC835, 0x60), (0xC836, 0x60), (0xC823, 1)):
            g.mem[a] = v

        def que(g):
            if g.mem[0xC83D]:
                return ()
            if 0x54 <= g.mem[0xC83F] <= 0x63:                           # a la izquierda, al carril
                return ("espacio", "izquierda") if g.mem[0xC811] > g.mem[0xC840] * 8 + 4 else ("espacio",)
            return recto(g, dx=-14)
        f, visto = [], False
        while len(f) < 900 and not (visto and g.mem[0xC83D] == 0) and g.w(0xC82A) >> 3 < ini + 70 and not g.mem[0xC851]:
            f += graba(g, PASO, que)
            visto = visto or g.mem[0xC83D] >= 7
        print("boxes", k, ini, len(f), visto, g.mem[0xC820], g.mem[0xC828], flush=True)
        if visto:
            gif(f + graba(g, 60, recto), "boxes")
            return


def al_charco(g):
    """Derecho al charco, en cuanto se ve."""
    if g.mem[0xC858] and g.mem[0xC83D] == 0 and g.mem[0xC856] < 0x80:
        d = g.mem[0xC857] - 0xC8
        return ("espacio",) + (("derecha",) if d > 2 else ("izquierda",) if d < -2 else ())
    return recto(g)


def charco():
    import formatos as F
    for c, n in ((48, "charco_agua"), (47, "charco_aceite")):
        g = R.a_la_salida(R.gran_premio(modo=0, circuito=5))
        a = next(f for f, q, _, _, _ in F.tramos(5) if q == c)
        R.hasta_fila(g, a - 30), lanzado(g, 2)
        gif(graba(g, 240, al_charco), n)


def nitro():
    g = R.a_la_salida(R.gran_premio(modo=0, circuito=9, ajuste=(0, 5, 0, 5)))
    R.hasta_fila(g, 1200), lanzado(g, 2)
    f = graba(g, 90, recto) + graba(g, 12, lambda g: recto(g, ("arriba",))) + graba(g, 300, recto)
    gif(f, "nitro")


def meta():
    g = R.a_la_salida(R.gran_premio(modo=0, circuito=6))
    R.hasta_fila(g, 1822), lanzado(g, 3)
    gif(graba(g, 360, recto), "meta")


def dos():
    g = R.gran_premio(modo=2, coche=0, coche2=10)
    g.hasta(0x952C), g.corre(5)
    g.pulsa_hasta("espacio", 0x81AC)
    g.hasta(0x8334)

    def que(g):
        d = R.centro(g) - g.mem[0xC811]
        v = g.mem[0x63C9 + g.mem[0xC93F]]
        d2 = ((v & 15) + g.mem[0xC940] - 7) * 8 + 4 + (v >> 4) * 4 - g.mem[0xC911]
        return ("espacio", "2boton1") + (("derecha",) if d > 6 else ("izquierda",) if d < -6 else ()) + (("2derecha",) if d2 > 6 else ("2izquierda",) if d2 < -6 else ())
    gif(graba(g, 1200, que), "dos")


def demo():
    g = R.F1()
    g.hasta(0x4A02, tope=20000)
    g.hasta(0x4EB7), g.corre(30), foto(g, "pantallas/demo_mapa")
    g.hasta(0x8334, tope=9000)
    gif(graba(g, 720), "demostracion")


def paisajes():
    """Un sitio de cada clase, en grande: solo la ventana del jugador 1."""
    for n, k, fila in (("nieve", 15, 1200), ("mar", 0, 2300), ("oscuro", 9, 260), ("campo", 5, 1200)):
        g = R.a_la_salida(R.gran_premio(modo=0, circuito=k))
        R.hasta_fila(g, fila), lanzado(g, 2), g.corre(12), foto(g, "pantallas/" + n)


# ---------------------------------------------------------------- despues de la carrera
def acaba(g, llega=True):
    """Lleva la carrera a su final: con el jugador 1 en la meta, o fuera de carrera."""
    if llega:
        try:
            R.hasta_fila(g, 9999)
        except RuntimeError:
            pass
        if g.mem[0xC70B] == 2:
            g.mem[0xC951] = 1
    else:
        g.mem[0xC851] = g.mem[0xC951] = 1
    g.hasta(0x81BB, 0x8155, tope=6000)


def pantallas(g, n, pref, para=(0x9410, 0x4080), antes=None):
    """Una foto de cada pantalla que espera un boton."""
    out = []
    while len(out) < n:
        r = g.hasta(0xC027, *para, tope=6000)
        if r != 0xC027:
            break
        if antes:
            antes(g)
        g.corre(30)
        f = g.foto()
        if not out or f.tobytes() != out[-1].tobytes():
            out.append(f)
            if pref:
                foto(g, "pantallas/%s%d" % (pref, len(out)))
        g.tecla("espacio", "2boton1")
        g.corre(14)
        g.tecla()
    return out


def despues():
    g = R.gran_premio(modo=0, circuito=6)
    R.a_la_salida(g), acaba(g)
    pantallas(g, 1, "prueba")
    g = R.gran_premio(modo=0, circuito=6)
    R.a_la_salida(g), acaba(g, False)
    g.hasta(0x8180), g.corre(3), foto(g, "pantallas/prueba_mal")
    # una carrera ganada del Mundial, y la octava, con el aviso
    g = R.gran_premio(modo=1)
    R.a_la_salida(g), acaba(g)
    pantallas(g, 9, "gana")
    R.a_la_salida(g)
    g.mem[0xD002] = 7
    acaba(g)
    pantallas(g, 9, "aviso")
    # la novena, fuera de carrera y sin puntos: GAME OVER
    g = R.gran_premio(modo=1)
    R.a_la_salida(g)
    g.mem[0xD002] = 8
    for k in range(1, 8):
        for q in range(4):
            g.mem[0xC864 + 256 * k + q] = 9 - k
    acaba(g, False)
    pantallas(g, 2, "pierde")
    g.hasta(0xC027, tope=3000), g.corre(5), foto(g, "pantallas/pierde3")
    g.pulsa_hasta("espacio", 0x7A65)
    gif(graba(g, 1200), "gameover")
    # la ultima: el podio y la clasificacion
    g = R.gran_premio(modo=1)
    R.a_la_salida(g)
    g.mem[0xD002] = 15
    acaba(g)
    pantallas(g, 9, "final")


def dos_premios():
    """GP a dos: el jugador 1 con todo mejorado, para que toque el nitro (b23:7B56)."""
    g = R.gran_premio(modo=2)
    R.a_la_salida(g)
    acaba(g)
    g.mem[0xC703], g.mem[0xC704], g.mem[0xD0A6], g.mem[0xD0A7] = 4, 4, 60, 5
    g.mem[0xC80A], g.mem[0xC80B] = 0x55, 3
    n = g.mem[0xC80F]
    pantallas(g, 9, "dos")
    print("nitro: duraba", n, "y dura", g.mem[0xC80F])


if __name__ == "__main__":
    SAL[0] = sys.argv[1]
    for q in sys.argv[2:] or ["titulo", "menus", "mapa", "salida", "trafico", "boxes", "charco", "nitro", "meta", "dos", "demo", "paisajes", "despues", "dos_premios"]:
        globals()[q]()
        print(q, flush=True)
