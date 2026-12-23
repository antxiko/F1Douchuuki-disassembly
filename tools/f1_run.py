#!/usr/bin/env python3
"""El disquete ejecutado: tools/maquina.c compilado y manejado con ctypes. Todo lo que se ve y se oye sale del disquete.

Uso (como modulo):  g = F1(); g.hasta(0x5030); g.corre(2); g.foto().save("x.png")
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import cartucho as C  # noqa: E402

FUENTE, DLL = os.path.join(AQUI, "maquina.c"), os.path.join(RAIZ, "work", "maquina.dll")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
# (fila, bit) de la matriz del teclado, segun b02:C243 y b02:C27B: el jugador 1 en los cursores, el 2 en las letras
TECLAS = {"espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7), "shift": (6, 0), "ESC": (7, 2),
          "2izquierda": (3, 3), "2derecha": (3, 4), "2arriba": (5, 1), "2abajo": (5, 3), "2boton1": (5, 5), "2boton2": (5, 7)}


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class F1:
    def __init__(self, fm=False, v9958=False):
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-static", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)              # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)        # noqa: E731
        self.mem = v("ram", ct.c_uint8 * 65536)
        self.vram = v("vram", ct.c_uint8 * 131072)
        self.vr = v("vr", ct.c_uint8 * 64)
        self.pal = v("pal", (ct.c_uint8 * 3) * 16)
        self.teclas = v("teclas", ct.c_uint8 * 16)
        self.z = v("z", Z)
        self._paradas, self._np = v("paradas", ct.c_int * 64), v("n_paradas", ct.c_int)
        self._parado, self._mal = v("parado", ct.c_int), v("desconocida", ct.c_int)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        ct.memmove(v("disco", ct.c_uint8 * 737280), open(os.path.join(RAIZ, C.DISCO), "rb").read(), 737280)
        self._leidos, self._nl = v("leidos", ct.c_int * 1024), v("n_leidos", ct.c_int)
        d.prepara()
        v("con_fm", ct.c_int).value = int(fm)
        v("con_v9958", ct.c_int).value = int(v9958)
        self.buf = v("buf", ct.c_uint8 * (256 * 212))
        self.eje = v("eje", ct.c_uint8 * 737280)
        self.mando = v("mando", ct.c_uint8 * 2)

    @property
    def cuadro(self):
        return self._cuadro.value

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def corre(self, n=1):
        """n cuadros del MSX."""
        self._np.value = 0
        k = self.d.corre(n)
        self._mira()
        return k

    def _mira(self):
        if self._mal.value >= 0:
            raise RuntimeError("no se lo que es: %X (pc %04X, cuadro %d)" % (self._mal.value, self.z.pc, self.cuadro))

    def hasta(self, *dirs, tope=6000):
        """Corre hasta que el programa pase por una de esas direcciones; devuelve cual."""
        for i, a in enumerate(dirs):
            self._paradas[i] = a
        self._np.value = len(dirs)
        self.d.corre(tope)
        self._np.value = 0
        self._mira()
        if self._parado.value <= 0:
            raise RuntimeError("no llega a %s en %d cuadros (pc %04X)" % ([hex(x) for x in dirs], tope, self.z.pc))
        return self._parado.value

    def tecla(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def pulsa(self, *que, cuadros=4):
        """Aprieta y suelta."""
        self.tecla(*que)
        self.corre(cuadros)
        self.tecla()
        self.corre(cuadros)

    def colores(self):
        return [tuple(c * 255 // 7 for c in p) for p in self.pal]

    def indices(self):
        return bytes(self.buf)

    def foto(self):
        from PIL import Image
        im = Image.frombytes("P", (256, 212), self.indices())
        im.putpalette([v for c in self.colores() for v in c])
        return im.convert("RGB")

    def sonidos(self):
        """[(ciclo, chip, registro, valor)] desde la ultima vez."""
        n = self._ns.value
        out = [(self._sont[i], self._son[i] >> 16, self._son[i] >> 8 & 255, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return out

    def guarda(self):
        """La maquina entera, para volver a ella con `repon`."""
        b = (ct.c_uint8 * self.d.estado(None, 0))()
        self.d.estado(b, 0)
        return b

    def repon(self, b):
        self.d.estado(b, 1)

    def leidos(self):
        """[(sector, cuantos)] de las lecturas del disquete, desde el arranque."""
        return [(self._leidos[i] >> 8, self._leidos[i] & 255) for i in range(self._nl.value)]

    def pulsa_hasta(self, que, *dirs, tope=3000):
        """Aprieta una tecla hasta que el programa pase por una de esas direcciones, y la suelta."""
        self.tecla(que)
        r = self.hasta(*dirs, tope=tope)
        self.tecla()
        return r


def gran_premio(modo=1, coche=0, rival=0, ajuste=(3, 3, 0, 4), nombre="ｲｷｼ", circuito=None, coche2=2, **k):
    """Del titulo a la entrada de la carrera (b08:8000), pasando por todos los menus. modo: 0 TESTING, 1 GP, 2 GP(VS)."""
    g = F1(**k)
    g.hasta(0x5030)
    g.corre(2)
    for _ in range(modo):
        g.pulsa("abajo", cuadros=6)
    g.pulsa_hasta("espacio", 0x503D)
    if modo == 0:
        g.hasta(0x56DE)
        g.corre(10)
        g.pulsa_hasta("espacio", 0x572B)
    for q in range(modo):                       # el nombre de cada jugador: puesto en su sitio, y el cursor en el final
        g.hasta(0x5106)
        g.corre(20)
        for i, c in enumerate(nombre.encode("cp932")):
            g.mem[(0xC70C, 0xC718)[q] + i] = c
        g.mem[0xC771], g.mem[0xC772] = 5, 8
        g.pulsa_hasta("2boton1" if q else "espacio", 0x5124)
    for q in range(max(1, modo)):
        g.hasta(0x5A8E)
        g.corre(10)
        g.mem[0xC78C] = (coche2 if q else coche) * 2
        g.pulsa_hasta("2boton1" if q else "espacio", 0x5AAB)
    if modo == 1:
        g.hasta(0x5B72)
        g.corre(10)
        if rival:
            g.mem[0xC78C] = rival
        g.pulsa_hasta("espacio", 0x5B83)
    g.hasta(0x4B52)
    g.corre(10)
    for i, c in enumerate(ajuste):
        g.mem[0xC702 + i] = g.mem[0xC707 + i] = c
    g.mem[0xC771] = g.mem[0xC772] = 4
    g.tecla("espacio", "2boton1")
    g.hasta(0x4B83)
    g.tecla()
    if circuito is not None:
        g.mem[0xC700] = circuito
    g.hasta(0x8000)
    return g


def a_la_salida(g):
    """De la entrada de la carrera al semaforo en verde (b08:8334), pasando la parrilla si la hay."""
    if g.mem[0xC70B] in (1, 2):
        g.hasta(0x952C)
        g.corre(5)
        g.pulsa_hasta("espacio", 0x81AC)
    g.hasta(0x8334)
    return g




def hasta_fila(g, fila):
    """Lleva al jugador 1 hasta una fila del circuito por la carretera, dos filas por vuelta y sin choques; y le devuelve el mando."""
    while g.w(0xC82A) >> 3 < fila:
        if g.hasta(0x8469, 0x84A8) == 0x84A8:
            raise RuntimeError("ha pasado por la meta")
        for a, b in ((0xC80D, 0x28), (0xC83D, 0), (0xC828, 10), (0xC820, 44), (0xC82A, g.mem[0xC82A] & 0xF8), (0xC829, 0), (0xC834, 0), (0xC835, 0), (0xC836, 0)):
            g.mem[a] = b
        g.mem[0xC811] = centro(g)
        g.z.h, g.z.l = 4, 0
        g.hasta(0x84DE)
    return g


def centro(g):
    """La X del centro de la carretera a la altura del jugador 1: la misma cuenta que b0B:79F8."""
    v = g.mem[0x63C9 + g.mem[0xC83F]]
    return min(0xD0, max(8, ((v & 15) + g.mem[0xC840] - 7) * 8 + 4 + (v >> 4) * 4))


def conduce(g, cuadros, cada=0, extra=()):
    """Conduce con las teclas: acelera y tuerce hacia el centro de la carretera, un paso por vuelta del juego. Devuelve una foto cada tantas vueltas."""
    fotos, fin, n = [], g.cuadro + cuadros, 0
    while g.cuadro < fin and g.mem[0xC84D] == 0:
        g.hasta(0x83DF)
        d = centro(g) - g.mem[0xC811]
        g.tecla("espacio", *(["derecha"] if d > 6 else ["izquierda"] if d < -6 else []), *extra)
        g.hasta(0x8334)
        n += 1
        if cada and n % cada == 0:
            g.corre(1)
            fotos.append(g.foto())
    g.tecla()
    return fotos
