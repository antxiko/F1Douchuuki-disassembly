#!/usr/bin/env python3
"""Los 16 circuitos enteros, pintados por la rutina del propio juego (b48:D17C) y leidos de los nombres, dibujos y colores de la VRAM:
sin coches y sin marcador. Cada circuito se recorre tres veces, con el coche a tres alturas de la X, porque la ventana solo tiene 12 casillas.

Uso:  mapas.py <carpeta>        escribe circuito00.png .. circuito15.png, a un punto por punto
"""
import os
import sys

import numpy as np
from PIL import Image

import f1_run as R

FILAS, COLS = 23, 12


def casillas(g):
    """La ventana del jugador 1 en la pagina que se ve: 23 x 12 casillas de 8 x 8, en indices de color."""
    v, vr = np.frombuffer(g.vram, np.uint8), g.vr
    nt, dt, ct = (vr[2] & 0x7F) << 10, (vr[4] & 0x3C) << 11, (vr[10] & 7) << 14 | (vr[3] & 0x80) << 6
    f = np.arange(FILAS)[:, None]
    o = v[nt + 0x34 + f * 32 + np.arange(COLS)].astype(int) * 8 + ((f + 1) >> 3) * 2048
    o = o[:, :, None] + np.arange(8)                                   # fila, columna, linea
    b, k = np.unpackbits(v[dt + o][..., None], axis=3), v[ct + o][..., None]
    return np.where(b, k >> 4, k & 15).transpose(0, 2, 1, 3).reshape(FILAS * 8, COLS * 8)


def pasada(estado, g, x, lienzo, visto):
    """Un recorrido entero con el coche clavado en la X."""
    g.repon(estado)
    n = 0
    while True:
        if g.hasta(0x8469, 0x84A8) == 0x84A8:       # antes de avanzar; 84A8: ha pasado por la meta
            break
        for a, b in ((0xC807, 0), (0xC808, 4), (0xC811, x), (0xC80D, 0x28), (0xC83D, 0), (0xC828, 10), (0xC820, 44), (0xC82A, g.mem[0xC82A] & 0xF8), (0xC829, 0)):
            g.mem[a] = b
        g.z.h, g.z.l = 4, 0                     # la velocidad con la que avanza: 400, dos filas por vuelta
        g.hasta(0x84DE)                         # la ventana, ya pintada en la pagina oculta
        pos = g.w(0xC82A) >> 3
        g.hasta(0x8334, 0x8833)
        while g.z.pc != 0x8334:
            g.hasta(0x8334, 0x8833)
        im = casillas(g)
        fila = lienzo.shape[0] // 8 - pos - FILAS
        col = (x >> 3)
        if fila < 0:
            break
        lienzo[fila * 8:(fila + FILAS) * 8, col * 8:(col + COLS) * 8] = im
        visto[fila:fila + FILAS, col:col + COLS] = 1
        n += 1
        if n > 8000:
            raise RuntimeError("no acaba: %04X" % g.w(0xC82A))
    return n


def circuito(g, estado, k):
    g.repon(estado)
    g.mem[0xC700] = k
    R.a_la_salida(g)
    est = g.guarda()
    lienzo, visto = np.zeros((8192 * 8, 45 * 8), np.uint8), np.zeros((8192, 45), np.uint8)
    pal = g.colores()
    ns = [pasada(est, g, x, lienzo, visto) for x in XS]
    filas = np.where(visto.any(axis=1))[0]
    cols = np.where(visto.any(axis=0))[0]
    im = Image.fromarray(lienzo[filas[0] * 8:(filas[-1] + 1) * 8, cols[0] * 8:(cols[-1] + 1) * 8], "P")
    im.putpalette([c for q in pal for c in q])
    return im, ns


XS = (0x08, 0x60, 0xB8)


def main(argv):
    g = R.gran_premio(modo=0)
    e = g.guarda()
    for k in range(16) if len(argv) < 3 else [int(argv[2])]:
        im, ns = circuito(g, e, k)
        im.save(os.path.join(argv[1], "circuito%02d.png" % k), optimize=True)
        print(k, im.size, ns, flush=True)


if __name__ == "__main__":
    main(sys.argv)
