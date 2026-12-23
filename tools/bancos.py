#!/usr/bin/env python3
"""Traza el disquete entero, modulo a modulo, siguiendo las llamadas de uno a otro.

Cada llamada a otro modulo se reparte por la direccion (duenos). Se repite hasta que no aparece ninguna entrada nueva.

Uso:  bancos.py            traza y escribe work/<mod>.{blocks,trace.json} y work/<mod>.auto.entries
      bancos.py llamadas   cada llamada que cruza el mapper, con su banco y como se ha sabido
      bancos.py externos   los destinos fuera de todo modulo (BIOS, RAM)
      bancos.py ciegos     los saltos indirectos
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import z80trace as Z  # noqa: E402


def rom():
    with open(os.path.join(RAIZ, "f1douchuuki.dsk"), "rb") as f:
        return f.read()


def bytes_de(d, m):
    a, n, _ = C.MODULOS[m]
    return d[a:a + n]


def lee_entradas(ruta):
    ents, saltos, ajenos = [], {}, set()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos
    for ln in open(ruta, encoding="utf-8"):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos


def lee_nocode(ruta):
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                out.append((int(a, 0), int(b, 0)))
    return out


def duenos(m, dst, pc=None):
    """Los modulos que llevan la direccion dst cuando la llama m: los menus y la carrera se turnan en 0x4000 y 0x8000."""
    b = int(m[1:], 16)
    if b == 8 and pc in C.A_ESTAMPA:
        return [C.nombre(x) for x in C.A_ESTAMPA[pc]]
    if b in C.ESTAMPAS and 0x4000 <= dst < 0x8000:
        return []
    if b in C.SONIDO and dst < 0xA000:
        return []
    if 0xA000 <= dst < 0xC000:
        return [C.nombre(x) for x in C.SONIDO]
    if 0xC000 <= dst < 0xCC00:
        return ["b02"] if b < 0x40 or b > 0x43 else []
    if 0xD100 <= dst < 0xD500 and b in C.CARRERA + C.ESTAMPAS:
        return ["b48"]
    if 0xD680 <= dst < 0xD9E0 and b not in C.CARRERA + C.ESTAMPAS:
        return ["b46"]
    if b in C.CARRERA + C.ESTAMPAS:
        return ["b0A"] if 0x4000 <= dst < 0x6000 else ["b0B"] if 0x6000 <= dst < 0x8000 else ["b08"] if 0x8000 <= dst < 0xA000 else []
    if 0x4000 <= dst < 0x8000:
        return ["b00"]
    if dst == 0x8000 and b == 0:
        return ["b08"]
    return []


def traza(d, m, extra, datos=()):
    org = C.MODULOS[m][2]
    ents, saltos, ajenos = lee_entradas(os.path.join(RAIZ, "src", "%s.entries" % m))
    nocode = lee_nocode(os.path.join(RAIZ, "src", "%s.nocode" % m)) + list(datos)
    saltos = {**C.SALTOS, **saltos}
    t = Z.Tracer(bytes_de(d, m), org, nocode=nocode, saltos=saltos, ajenos=ajenos,
                 inline=C.DESPACHA.get(m, set()), cadenas=C.CADENAS.get(m))
    t.trace(ents + sorted(extra))
    return t


def banco_de(m, t, pc, dst):
    """(banco, como) de dst en la instruccion pc de m."""
    ds = duenos(m, dst, pc)
    return (int(ds[0][1:], 16) if ds else None), "por la direccion"


def todo():
    d = rom()
    extra = {m: set() for m in C.ORDEN}
    datos = {m: set() for m in C.ORDEN}
    for m, a, n in C.TABLAS:
        datos[m].add((a, a + 2 * n))
        for i in range(n):
            o = C.MODULOS[m][0] + a - C.MODULOS[m][2] + 2 * i
            w = d[o] | d[o + 1] << 8
            extra[m].add(w)
    while True:
        ts = {m: traza(d, m, extra[m], datos[m]) for m in C.ORDEN}
        nuevas = 0
        for m in C.ORDEN:
            t = ts[m]
            for pc, dst in t.externos:
                for dm in duenos(m, dst, pc):
                    if dm != m and dst not in extra[dm]:
                        extra[dm].add(dst)
                        nuevas += 1
        if not nuevas:
            return d, ts, extra, datos


def main(argv):
    d, ts, extra, datos = todo()
    if len(argv) > 1 and argv[1] == "llamadas":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if 0x4000 <= dst < 0xC000:
                    bb, como = banco_de(m, ts[m], pc, dst)
                    print("%s:%04X -> b%s:%04X   (%s)" % (m, pc, "??" if bb is None else "%02X" % bb, dst, como))
        return
    if len(argv) > 1 and argv[1] == "externos":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if not 0x4000 <= dst < 0xC000:
                    print("%s:%04X -> %04X" % (m, pc, dst))
        return
    if len(argv) > 1 and argv[1] == "ciegos":
        for m in C.ORDEN:
            for a, k in ts[m].blind:
                print("%s:%04X %s" % (m, a, k))
        return
    for m in C.ORDEN:
        t = ts[m]
        pre = os.path.join(RAIZ, "work", m)
        with open(pre + ".auto.entries", "w") as f:
            for a in sorted(extra[m]):
                f.write("%#06x  # llamada desde otro modulo\n" % a)
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        r = t.report()
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b2] for a, b2 in t.params], externos=[[a, b2] for a, b2 in t.externos],
                           blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("%-6s org %#06x  codigo %5d (%5.1f %%)  ciegos %d  entradas de fuera %d" % (
            m, C.MODULOS[m][2], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"], len(extra[m])))


if __name__ == "__main__":
    main(sys.argv)
