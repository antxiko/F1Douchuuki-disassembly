"""Lo que se afirma del disquete, comprobado contra sus bytes y su listado."""
import hashlib
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402

SHA = "a25d19f80816ab433e95b9788c4c634995a80ba806549d7960c0781d66a25c0c"
_D = {}


def ins(b):
    """{direccion: instruccion} del listado del modulo b."""
    if b not in _D:
        out = {}
        with open(os.path.join(RAIZ, "src", "f1douchuuki_b%02X.asm" % b), encoding="utf-8") as f:
            for ln in f:
                g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", ln)
                if g and not g.group(1).startswith("def"):
                    out[int(g.group(2), 16)] = re.sub(r"\s+", " ", g.group(1)).strip()
        _D[b] = out
    return _D[b]


class Disquete(unittest.TestCase):
    def test_el_disquete_y_el_reensamblado(self):
        self.assertEqual(hashlib.sha256(F.disco()).hexdigest(), SHA)
        with open(os.path.join(RAIZ, "work", "reensamblado.dsk"), "rb") as f:
            self.assertEqual(hashlib.sha256(f.read()).hexdigest(), SHA)

    def test_lo_demas_son_sectores_de_un_solo_byte(self):
        self.assertEqual(sum(n for _, n, _ in C.relleno(F.disco())) * 512 + sum(x[1] for x in C.TROZOS.values()), 737280)

    def test_ni_un_byte_sin_explicar(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py")], capture_output=True, text=True)
        self.assertIn("TOTAL sin explicar: 0 bytes", r.stdout)

    def test_no_hay_ficheros(self):
        d = F.disco()
        self.assertEqual({d[0xE00 + 32 * i] for i in range(112)}, {0})


class Datos(unittest.TestCase):
    def test_las_listas_de_los_circuitos_cuadran_con_las_distancias(self):
        for k, ls in enumerate(F.longitudes()):
            self.assertEqual(F.tramos(k)[-1][0], ls[-1] + 11, k)

    def test_las_paradas_son_las_areas_de_servicio(self):
        """Un tramo 21 por poblacion de en medio: el carril se abre en todas menos la salida y la meta."""
        for k, (_, ps, n) in enumerate(F.circuitos()):
            self.assertEqual(len(ps), n)
            self.assertEqual(sum(r for _, c, _, _, r in F.tramos(k) if c == 21), n - 2, k)

    def test_los_tramos_que_nadie_usa(self):
        usa = {c for k in range(16) for _, c, _, _, _ in F.tramos(k)}
        self.assertEqual(set(range(50)) - usa, {33, 41, 42, 43, 44, 45, 46, 49})

    def test_el_calendario_lleva_los_16(self):
        self.assertEqual(sorted(F.orden_gp()), list(range(16)))

    def test_coches_y_pilotos(self):
        self.assertEqual(F.coches()[0], ("フローラ・641Y12", 158, 140, 160, 144))
        p = F.pilotos()
        self.assertEqual((p[0], p[1], p[20]), ("プロパン", "マンザイ", "ヒナ"))
        self.assertEqual(max(m for m, _, _ in F.maximas()), 319)

    def test_taro_lleva_trece_puntos(self):
        self.assertEqual(F.texto(F.de(0x13, 0x7F46, 0x7F4A)), "たろすけ")
        self.assertEqual(sum(F.de(0x13, 0x7F5E, 0x7F62)), 13)
        self.assertEqual(ins(0)[0x4AE3], "ld (hl),00ah")

    def test_las_estampas_se_descomprimen_enteras(self):
        for n in range(9):
            self.assertEqual(len(F.estampa(n)[1]), 256 * 192)


class Curiosidades(unittest.TestCase):
    def test_el_nitro_devuelve_0(self):
        i = ins(0x23)
        self.assertEqual([i[a] for a in (0x7B56, 0x7B58, 0x7B59, 0x7B5B, 0x7B5C, 0x7B5D)], ["ld e,00fh", "ld a,(de)", "add a,00ah", "ld (de),a", "xor a", "ret"])
        m = F.mensajes(0x23, 0x7BCC, 0x7D93, False)
        self.assertEqual(m[:2], ["つぎのレースから", "ニトロのせいのうが"])

    def test_el_modulo_07_no_lo_pide_nadie(self):
        """Los modulos de sonido que se cargan: los de la tabla de los menus y los numeros de la carrera."""
        self.assertEqual(set(F.de(0, 0x40D2, 0x40D8)), {3, 4, 5, 6})
        self.assertEqual([ins(8)[a] for a in (0x82B9, 0x82BD, 0x8158, 0x81C7, 0x81CB)], ["ld a,003h", "inc a", "ld a,006h", "ld a,006h", "ld a,005h"])
        self.assertEqual(ins(0x21)[0x7A00], "ld a,005h")

    def test_las_dos_versiones_de_la_ultima_musica(self):
        a, b = F.mod(6)[0xA00:], F.mod(7)[0xA00:]
        self.assertEqual(sum(x != y for x, y in zip(a, b)), 159)

    def test_las_copias_de_mas(self):
        self.assertEqual(F.mod(0x0E), F.mod(0x09))
        self.assertEqual(sum(x != y for x, y in zip(F.mod(0x0F)[:0x400], F.mod(0x48))), 4)

    def test_el_salto_al_medio(self):
        self.assertEqual(F.de(8, 0x81F6, 0x81F9), bytes([0x21, 0x0E, 0x04]))
        self.assertEqual(0x81F0 + F.de(8, 0x81EF, 0x81F0)[0], 0x81F7)

    def test_el_resto_del_fichero(self):
        self.assertIn(b"S MASTER_DISK\r\n\x1a", F.disco()[0x6FE00:0x6FE20])

    def test_speed_no_lo_usa_la_carrera(self):
        """b08:95D2 salta al segundo numero del coche: las 15 letras y uno mas."""
        self.assertEqual(ins(8)[0x95D5], "add a,010h")


if __name__ == "__main__":
    unittest.main()
