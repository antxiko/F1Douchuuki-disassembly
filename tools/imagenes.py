#!/usr/bin/env python3
"""Las imagenes fijas, montadas desde los bytes del disquete (tools/formatos.py). Las pantallas y los GIF los hace tools/escenas.py; los
circuitos enteros, tools/mapas.py.

Uso: imagenes.py <carpeta> [parte ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image  # noqa: E402

import formatos as F  # noqa: E402

SAL = [""]
HIERBA, ASFALTO = (0, 182, 0), (72, 72, 109)


def ruta(n):
    r = os.path.join(SAL[0], n)
    os.makedirs(os.path.dirname(r), exist_ok=True)
    return r


def guarda(im, n, veces=1):
    if veces > 1:
        im = im.resize((im.width * veces, im.height * veces), Image.NEAREST)
    im.save(ruta(n), optimize=True)


def indexada(an, al, idx, pal):
    im = Image.frombytes("P", (an, al), bytes(idx))
    im.putpalette([c for q in pal for c in q])
    return im


def nib(x):
    return [v for b in x for v in (b >> 4, b & 15)]


def estampas():
    for n in range(9):
        p, x = F.estampa(n)
        guarda(indexada(256, 192, x, p), "estampa%d.png" % n, 2)


def logotipo():
    y, _ = F.rle_menu(F.mod(0), 0x5E36 - 0x4000)
    guarda(indexada(256, len(y) // 128, nib(y[:len(y) // 128 * 128]), F.paleta(F.de(0, 0x4226, 0x4246))), "logotipo.png", 2)


def coches():
    """Los doce de perfil: 24 lineas enteras cada uno, seis en cada pagina, con sus doce paletas (b00:5BD4)."""
    x = F.mod(0x10)
    v = [bytearray(0x8000), bytearray(0x8000)]
    for k, a in ((0, 0x8000), (1, 0x9000)):
        y, _ = F.rle_menu(x, a - 0x8000)
        v[k][0x100:0x100 + len(y)] = y
    fs, izq, der = [], 256, 0
    for n in range(12):
        c = indexada(256, 24, nib(v[n // 6][n % 6 * 24 * 128:(n % 6 + 1) * 24 * 128]), F.paleta(F.de(0, 0x5864 + 32 * n, 0x5884 + 32 * n))).convert("RGB")
        q = c.getbbox()
        izq, der = min(izq, q[0]), max(der, q[2])
        fs.append(c)
    an = der - izq
    im = Image.new("RGB", (4 * (an + 8), 3 * 32), (0, 0, 0))
    for n, c in enumerate(fs):
        c = c.crop((izq, 0, der, 24))
        im.paste(c, (n % 4 * (an + 8) + 4, n // 4 * 32 + 4))
        guarda(c, "coches/coche%02d.png" % n, 2)
    guarda(im, "coches.png", 2)


def monta(formas, colores, n1, n2):
    """Dos sprites de modo 2 uno encima de otro: donde coinciden, los colores se suman si el segundo lleva CC."""
    import numpy as np
    def bits(q):
        b = np.unpackbits(np.frombuffer(formas[32 * q:32 * q + 32], np.uint8)).reshape(32, 8)
        return np.hstack([b[:16], b[16:]])
    a, b = bits(n1), bits(n2)
    out = np.zeros((16, 16), np.uint8)
    for y in range(16):
        ca, cb = colores[0][y], colores[1][y]
        for x in range(16):
            out[y, x] = (ca & 15 if a[y, x] else 0) | (cb & 15 if b[y, x] else 0) if cb & 0x40 else (ca & 15 if a[y, x] else cb & 15 if b[y, x] else 0)
    return out


def sobre(idx, pal, fondo):
    im = Image.new("RGB", (16, 16), fondo)
    for y in range(16):
        for x in range(16):
            if idx[y, x]:
                im.putpixel((x, y), pal[idx[y, x]])
    return im


def sprites():
    m, pal = F.mod(9), F.paleta(F.de(8, 0x973B, 0x975B))
    im = Image.new("RGB", (12 * 18, 3 * 18), ASFALTO)
    for c in range(12):
        f, k = m[c * 0xC0:c * 0xC0 + 0xC0], m[0xB00 + c * 0x60:0xB00 + c * 0x60 + 0x60]
        for q in range(3):
            im.paste(sobre(monta(f, (k[32 * q:32 * q + 16], k[32 * q + 16:32 * q + 32]), 2 * q, 2 * q + 1), pal, ASFALTO), (c * 18 + 1, q * 18 + 1))
    guarda(im, "coches_arriba.png", 4)
    f, k = m[0x900:0xB00], m[0xF80:0x1080]
    im = Image.new("RGB", (8 * 18, 18), ASFALTO)
    for q in range(8):
        im.paste(sobre(monta(f, (k[32 * q:32 * q + 16], k[32 * q + 16:32 * q + 32]), 2 * q, 2 * q + 1), pal, ASFALTO), (q * 18 + 1, 1))
    guarda(im, "trafico.png", 5)


def letras():
    import numpy as np
    for nom, x in (("letras_menus", F.mod(0x45)), ("letras_carrera", F.mod(9)[0x1800:])):
        im = np.zeros((8 * 9, 32 * 9), np.uint8)
        for i in range(256):
            im[i // 32 * 9:i // 32 * 9 + 8, i % 32 * 9:i % 32 * 9 + 8] = np.unpackbits(np.frombuffer(x[8 * i:8 * i + 8], np.uint8)).reshape(8, 8) * 255
        guarda(Image.fromarray(im), nom + ".png", 3)


def shogi():
    """Lo que quedo de 棋太平: las dos pantallas de 640 x 400 a un bit y las letras de 8 x 16."""
    d = F.disco()
    for nom, a, al in (("shogi_titulo", 0x5EE00, 396), ("shogi_caballo", 0x66A00, 400)):
        guarda(Image.frombytes("1", (640, al), d[a:a + 80 * al]), nom + ".png")
    import numpy as np
    n = 192
    im = np.zeros((n // 32 * 18, 32 * 9), np.uint8)
    for i in range(n):
        im[i // 32 * 18:i // 32 * 18 + 16, i % 32 * 9:i % 32 * 9 + 8] = np.unpackbits(np.frombuffer(d[0x5E000 + 16 * i:0x5E010 + 16 * i], np.uint8)).reshape(16, 8) * 255
    guarda(Image.fromarray(im), "shogi_letras.png", 3)


def circuitos():
    """Los de tools/mapas.py, en columnas: de abajo arriba y de izquierda a derecha."""
    Image.MAX_IMAGE_PIXELS = None
    alto = 2048
    for k in range(16):
        im = Image.open("work/map/circuito%02d.png" % k).convert("RGB")
        n = (im.height + alto - 1) // alto
        o = Image.new("RGB", (n * (im.width + 16) - 16, alto), (18, 18, 24))
        for c in range(n):
            z = im.height - c * alto
            t = im.crop((0, max(0, z - alto), im.width, z))
            o.paste(t, (c * (im.width + 16), alto - t.height))
        q = o.quantize(16, dither=0)
        q.save(ruta("circuitos/circuito%02d.png" % k), optimize=True)
        o.resize((o.width // 8, alto // 8), Image.LANCZOS).quantize(64).save(ruta("circuitos/mini%02d.png" % k), optimize=True)


if __name__ == "__main__":
    SAL[0] = sys.argv[1]
    for q in sys.argv[2:] or ["estampas", "logotipo", "coches", "sprites", "letras", "shogi", "circuitos"]:
        globals()[q]()
        print(q, flush=True)
