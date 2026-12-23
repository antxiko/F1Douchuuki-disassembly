"""Lo que se afirma del juego en marcha: tarda un poco, y necesita gcc y PIL. Uso: python -m unittest tests.test_juego"""
import multiprocessing as mp
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def nitro():
    import escenas as E
    import f1_run as R
    g = R.gran_premio(modo=2)
    R.a_la_salida(g)
    E.acaba(g)
    g.mem[0xC703], g.mem[0xC704], g.mem[0xD0A6], g.mem[0xD0A7], g.mem[0xC80A], g.mem[0xC80B] = 4, 4, 60, 5, 0x55, 3
    antes = g.mem[0xC80F]
    while g.hasta(0xC027, 0x7B56, tope=6000) != 0x7B56:
        g.tecla("espacio"), g.corre(14), g.tecla()
    g.hasta(0x7EE8, tope=100)
    return antes, g.mem[0xC80F], g.z.a


def sin_musica():
    """Sin MSX-MUSIC no se pide musica en la carrera."""
    import f1_run as R
    out = []
    for fm in (True, False):
        g = R.a_la_salida(R.gran_premio(modo=0, fm=fm))
        g.corre(120)
        out.append(g.mem[0xD611])
    return out


def recorrido():
    """El circuito 6 entero: la meta esta donde dice la tabla."""
    import f1_run as R
    import formatos as F
    g = R.a_la_salida(R.gran_premio(modo=0, circuito=6))
    try:
        R.hasta_fila(g, 9999)
    except RuntimeError:
        pass
    return (g.w(0xC82A) >> 3) - F.longitudes()[6][-1]


def aparte(f):
    with mp.get_context("spawn").Pool(1) as p:
        return p.apply(f)


class EnMarcha(unittest.TestCase):
    def test_la_mejora_del_nitro_dice_el_mensaje_0(self):
        self.assertEqual(aparte(nitro), (120, 130, 0))

    def test_sin_fm_no_hay_musica(self):
        self.assertEqual(aparte(sin_musica), [1, 0])

    def test_la_meta(self):
        self.assertIn(aparte(recorrido), range(0, 6))


if __name__ == "__main__":
    unittest.main()
