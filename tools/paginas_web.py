#!/usr/bin/env python3
"""Escribe docs/*.md y docs/es/*.md. Las tablas de circuitos, coches, pilotos, textos y sonidos salen de los datos del disquete
(tools/formatos.py); la prosa y las traducciones, de tools/contenido_paginas.py y tools/contenido_paginas_en.py.

Uso: paginas_web.py
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import traducciones as T  # noqa: E402


def im(es):
    return "../imagenes/" if es else "imagenes/"


def mil(n, es):
    return f"{n:,}".replace(",", "." if es else ",")


def nom(t):
    return "%s (%s)" % (t, F.romaji(t))


def t_circuitos(es):
    """Uno a uno: el mapa, los datos y el circuito entero."""
    out, cal = [], F.orden_gp()
    for k, ((n, ps, _), ls) in enumerate(zip(F.circuitos(), F.longitudes())):
        ac, ag = F.charcos(k)
        kj = T.CIRCUITOS[k]
        out.append("## %d. %s, %s" % (k + 1, F.romaji(n), kj[1 if es else 2]))
        out.append("")
        out.append("![%s](%smapas/mapa%02d.png)" % (F.romaji(n), im(es), k))
        out.append("")
        ruta = " → ".join(F.romaji(p) for p in ps)
        if es:
            out.append("**%s** (%s). Carrera **%d** del Mundial. %s." % (n, kj[0], cal.index(k) + 1, ruta))
            c = [("%d de aceite" % ac) if ac else "", ("%d de agua" % ag) if ag else ""]
            out.append("Hasta la meta, %s filas de ocho puntos. Áreas de servicio: %d. %s" % (
                mil(ls[-1], es), sum(r for _, q, _, _, r in F.tramos(k) if q == 21), "Charcos: %s." % " y ".join(x for x in c if x) if ac or ag else "Sin charcos."))
        else:
            out.append("**%s** (%s). Race **%d** of the season. %s." % (n, kj[0], cal.index(k) + 1, ruta))
            c = [("%d of oil" % ac) if ac else "", ("%d of water" % ag) if ag else ""]
            out.append("To the finish line, %s rows of eight pixels. Service areas: %d. %s" % (
                mil(ls[-1], es), sum(r for _, q, _, _, r in F.tramos(k) if q == 21), "Slicks: %s." % " and ".join(x for x in c if x) if ac or ag else "No slicks."))
        out.append("")
        out.append("[![%s](%scircuitos/mini%02d.png)](%scircuitos/circuito%02d.png)" % (F.romaji(n), im(es), k, im(es), k))
        out.append("")
    return "\n".join(out)


def t_calendario(es):
    c = F.circuitos()
    out = ["| Carrera | Circuito | De | A |" if es else "| Race | Circuit | From | To |", "|---|---|---|---|"]
    for i, k in enumerate(F.orden_gp()):
        out.append("| %d | %s | %s | %s |" % (i + 1, F.romaji(c[k][0]), F.romaji(c[k][1][0]), F.romaji(c[k][1][-1])))
    return "\n".join(out)


def t_coches(es):
    out = ["| | Coche | SPEED | GAS.C | PIT.T | B.D | Pilotos |" if es else "| | Car | SPEED | GAS.C | PIT.T | B.D | Drivers |", "|---|---|---|---|---|---|---|"]
    p = F.pilotos()
    for k, c in enumerate(F.coches()):
        out.append("| ![%s](%scoches/coche%02d.png) | %s | %d | %d | %d | %d | %s, %s |" % ((c[0], im(es), k, c[0]) + c[1:] + (p[2 * k], p[2 * k + 1])))
    return "\n".join(out)


def t_pilotos(es):
    out = ["| | Piloto | Qué significa | A quién suena | Máxima | Cambio |" if es else "| | Driver | What it means | Sounds like | Top speed | Shift |", "|---|---|---|---|---|---|"]
    for k, (n, m) in enumerate(zip(F.pilotos(), F.maximas())):
        t = T.PILOTOS[k]
        out.append("| %d | %s | %s | %s | %d km/h | %d km/h |" % (k + 1, nom(n), t[0 if es else 1], t[2], m[0], m[1]))
    return "\n".join(out)


def t_equipos(es):
    out = ["| En el juego | En el Mundial de 1990 |" if es else "| In the game | In the 1990 season |", "|---|---|"]
    for c, q in zip(F.coches(), T.EQUIPOS):
        out.append("| %s | %s |" % (c[0], q))
    return "\n".join(out)


def tabla_textos(ps, es):
    out = ["| Japonés | Traducción |" if es else "| Japanese | Translation |", "|---|---|"]
    for t in ps:
        tr = T.TEXTOS[t]
        out.append("| %s | %s |" % (t.replace("|", "/"), tr[0 if es else 1]))
    return "\n".join(out)


def unicos(*ls):
    out = []
    for q in ls:
        for t in q:
            if t not in out and re.search("[぀-ヿ]", t):
                out.append(t)
    return out


MENS = [("PRUEBA", [(0x17, 0x7A32, 0x7B03, True)]), ("CHICA", [(0x19, 0x7BBE, 0x7D71, False), (0x1B, 0x7B5B, 0x7D1E, False), (0x1D, 0x7BDB, 0x7D9F, False), (0x23, 0x7BCC, 0x7D93, False)]), ("FINAL", [(0x21, 0x7A5D, 0x7B35, True)])]


def t_menus(es):
    return tabla_textos(T.MENUS, es)


def t_poblaciones(es):
    out = ["| Circuito | Poblaciones |" if es else "| Circuit | Towns |", "|---|---|"]
    for n, ps, _ in F.circuitos():
        out.append("| %s | %s |" % (nom(n), ", ".join(nom(p) for p in ps)))
    return "\n".join(out)


def audio(es, f):
    return '<audio controls src="%s%s"></audio>' % ("../audio/" if es else "audio/", f)


def t_musicas(es):
    out = ["| Módulo | Cuándo suena | MSX-MUSIC | PSG |" if es else "| Module | When it plays | MSX-MUSIC | PSG |", "|---|---|---|---|"]
    for k, q in T.MUSICAS.items():
        out.append("| %s | %s | %s | %s |" % (k[:2], q[not es], audio(es, "sonido_%s_music.mp3" % k), audio(es, "sonido_%s_psg.mp3" % k)))
    return "\n".join(out)


def t_pantallas(es):
    out = []
    for f in range(0, 16, 4):
        out += ["| %s |" % " | ".join(F.romaji(F.circuitos()[k][0]) for k in range(f, f + 4)), "|" + "---|" * 4, "| %s |" % " | ".join("![%d](%smapas/mapa%02d.png)" % (k + 1, im(es), k) for k in range(f, f + 4)), ""]
    return "\n".join(out)


TABLAS = dict(CIRCUITOS=t_circuitos, CALENDARIO=t_calendario, COCHES=t_coches, PILOTOS=t_pilotos, EQUIPOS=t_equipos, MENUS=t_menus, POBLACIONES=t_poblaciones, MUSICAS=t_musicas)
for _n, _l in MENS:
    TABLAS[_n] = lambda es, q=_l: tabla_textos(unicos(*[F.mensajes(*z) for z in q]), es)


def cifras(t, es):
    import contenido_web as W
    for k in ("CODIGO", "DATOS", "INSTRUCCIONES", "COMENTARIOS", "RUTINAS"):
        t = t.replace("%" + k + "%", mil(getattr(W, k), es))
    return t.replace("%DENSIDAD%", W.densidad("es" if es else "en"))


def en_fila(t):
    """Dos o mas imagenes en la misma linea, en una tabla: una al lado de otra."""
    out = []
    for ln in t.split("\n"):
        ims = re.findall(r"!\[[^\]]*\]\([^)]+\)", ln)
        if len(ims) > 1 and ln.strip() == " ".join(ims):
            ln = "| %s |\n|%s\n| %s |" % (" | ".join(" " for _ in ims), "---|" * len(ims), " | ".join(ims))
        out.append(ln)
    return "\n".join(out)


def main():
    from contenido_paginas import ES
    from contenido_paginas_en import EN
    for d, P, es in (("docs/es", ES, True), ("docs", EN, False)):
        os.makedirs(d, exist_ok=True)
        for n, t in P.items():
            for m, f in TABLAS.items():
                if "{{%s}}" % m in t:
                    t = t.replace("{{%s}}" % m, f(es))
            t = cifras(t, es)
            assert "{{" not in t, n
            with open(os.path.join(d, n + ".md"), "w", encoding="utf-8", newline="\n") as fh:
                fh.write(en_fila(t).strip("\n") + "\n")
    print("paginas escritas")


if __name__ == "__main__":
    main()
