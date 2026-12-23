"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE disquete, medido en sus bytes.

El disquete no lleva ficheros. El juego lo lee por modulos: el modulo n son los 16 sectores (8 KB) que empiezan en el
16 + 16 * n (b02:C0D0). Del 0x00 al 0x37 el numero de aqui es ese; del 0x40 en adelante, los trozos que corren en otra direccion.
"""
DISCO = "f1douchuuki.dsk"
SECTOR = 512
K8 = 0x2000


def _m(n):
    return (16 + 16 * n) * SECTOR


# numero -> (desplazamiento en el disquete, bytes, org, nombre)
TROZOS = {
    0x40: (0, 0x200, 0xC000, "sector 0, el arranque"),
    0x41: (0x200, 0x1E00, 0x0000, "sectores 1 a 15, restos del formateo"),
    0x42: (1438 * SECTOR, 0x1F, 0xC200, "sector 1438, el segundo arranque: se copia a si mismo"),
    0x43: (1438 * SECTOR + 0x1F, 0x1E1, 0xC01F, "sector 1438, el segundo arranque: carga el juego"),
    0x00: (_m(0), 0x4000, 0x4000, "el programa: titulo, menus y viaje"),
    0x02: (_m(2), 0xC00, 0xC000, "residente: disco, mandos y textos de los circuitos"),
    0x44: (_m(2) + 0xC00, 0x400, 0x8C00, "detras del residente"),
    0x45: (_m(2) + 0x1000, 0x800, 0x9000, "las letras"),
    0x46: (_m(2) + 0x1800, 0x360, 0xD680, "lo que se copia a D680"),
    0x47: (_m(2) + 0x1B60, 0x4A0, 0x9B60, "detras de lo de D680"),
    0x08: (_m(8), K8, 0x8000, "la carrera"),
    0x09: (_m(9), K8, 0x4000, "modulo 09"),
    0x0A: (_m(0xA), K8, 0x4000, "modulo 0A"),
    0x0B: (_m(0xB), K8, 0x6000, "modulo 0B"),
    0x0C: (_m(0xC), K8, 0x4000, "modulo 0C"),
    0x0D: (_m(0xD), K8, 0x6000, "modulo 0D"),
    0x0E: (_m(0xE), K8, 0x4000, "modulo 0E"),
    0x0F: (_m(0xF), 0x1C00, 0x4000, "modulo 0F"),
    0x48: (_m(0xF) + 0x1C00, 0x400, 0xD100, "lo comun de la carrera, copiado a D100"),
    0x10: (_m(0x10), K8, 0x8000, "modulo 10"),
}
for _n in range(3, 8):
    TROZOS[_n] = (_m(_n), K8, 0xA000, "el sonido, juego %d" % (_n - 2))
for _n in range(0x12, 0x24):               # nueve estampas, en parejas: b48:D100 lee la A en 0x4000 y en 0x6000
    TROZOS[_n] = (_m(_n), K8, 0x4000 if _n % 2 == 0 else 0x6000, "estampa %d, %s mitad" % ((_n - 0x12) // 2, "primera" if _n % 2 == 0 else "segunda"))
for _n in range(0x2C, 0x38):
    TROZOS[_n] = (_m(_n), K8, 0x8000, "modulo %02X" % _n)
BANCOS = sorted(TROZOS)
ORG = {b: TROZOS[b][2] for b in BANCOS}


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en el disquete, bytes, org)
MODULOS = {nombre(b): TROZOS[b][:3] for b in BANCOS}
ORDEN = [nombre(b) for b in BANCOS]
SONIDO = (3, 4, 5, 6, 7)
MENUS = (0x00, 0x46)                       # lo que corre con el programa de los menus en 0x4000
CARRERA = (0x08, 0x48, 0x0A, 0x0B)         # y lo que corre con la carrera en 0x8000

ESTAMPAS = tuple(range(0x13, 0x24, 2))     # las segundas mitades: llevan al final el programa de su pantalla
# Llamadas de la carrera a la estampa que acaba de leer: direccion en b08 -> modulos
A_ESTAMPA = {0x803A: (0x13,), 0x8177: (0x17,), 0x81D5: (0x1F,), 0x8204: (0x19, 0x1B, 0x1D, 0x23), 0x8208: (0x19, 0x1B, 0x1D, 0x23), 0x8234: (0x21,)}

# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = [
    ("b08", 0x812A, 4),    # b08:8118, segun lo que se corre
    ("b0B", 0x6F6D, 27),   # b0B:6F41, lo que hace cada tramo al aparecer
    ("b07", 0xA3F8, 5),    # b07:A3E7, las ordenes de un instrumento
]
DESPACHA = {}
CADENAS = {}
# Llamadas con parametros pegados detras: destino -> regla (tools/z80trace.py, largo_params)
SALTOS = {0x457C: "t", 0x43E1: "1", 0x4415: "2", 0x442C: "2"}


def relleno(d):
    """Lo que no esta en ningun trozo, por sectores: [(sector, sectores, byte)]; falla si alguno no es de un solo byte."""
    dentro = set()
    for a, n, _, _ in TROZOS.values():
        dentro |= set(range(a // SECTOR, (a + n + SECTOR - 1) // SECTOR))
    out = []
    for s in range(len(d) // SECTOR):
        if s in dentro:
            continue
        c = set(d[s * SECTOR:(s + 1) * SECTOR])
        assert len(c) == 1, "sector %d con datos y sin modulo" % s
        v = c.pop()
        if out and out[-1][0] + out[-1][1] == s and out[-1][2] == v:
            out[-1] = (out[-1][0], out[-1][1] + 1, v)
        else:
            out.append((s, 1, v))
    return out


if __name__ == "__main__":
    import os
    import sys
    if len(sys.argv) == 3 and sys.argv[1] == "org":
        print("%#06x" % ORG[int(sys.argv[2], 16)])
    elif len(sys.argv) == 3 and sys.argv[1] == "nombre":
        print(TROZOS[int(sys.argv[2], 16)][3])
    elif len(sys.argv) == 2 and sys.argv[1] == "bancos":
        print(" ".join("%02X" % b for b in BANCOS))
    elif len(sys.argv) == 2 and sys.argv[1] == "parte":
        d = open(DISCO, "rb").read()
        os.makedirs("work", exist_ok=True)
        relleno(d)
        for b in BANCOS:
            a, n, _ = MODULOS[nombre(b)]
            open("work/%s.bin" % nombre(b), "wb").write(d[a:a + n])
    elif len(sys.argv) == 3 and sys.argv[1] == "junta":
        d = open(DISCO, "rb").read()
        s = bytearray(len(d))
        for a, n, v in relleno(d):
            s[a * SECTOR:(a + n) * SECTOR] = bytes([v]) * (n * SECTOR)
        for b in BANCOS:
            a, n, _ = MODULOS[nombre(b)]
            s[a:a + n] = open("work/%s.out.bin" % nombre(b), "rb").read()
        open(sys.argv[2], "wb").write(s)
