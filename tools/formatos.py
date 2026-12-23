#!/usr/bin/env python3
"""Los formatos de F1 Douchuuki, leidos del disquete: dibujos comprimidos, paletas, letras, textos y tablas."""
import os
import re
import unicodedata

import cartucho as C

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
_D = {}


def disco():
    if "d" not in _D:
        _D["d"] = open(os.path.join(RAIZ, C.DISCO), "rb").read()
    return _D["d"]


def mod(b):
    a, n, _, _ = C.TROZOS[b]
    return disco()[a:a + n]


def de(b, a, z):
    o = C.ORG[b]
    return mod(b)[a - o:z - o]


def w(b, a):
    return int.from_bytes(de(b, a, a + 2), "little")


def rle_estampa(x, i, n):
    """b48:D124. Un byte repetido dos veces lleva detras cuantas veces mas (0 = 256 mas y sigue). Devuelve (bytes, donde acaba)."""
    out = bytearray()
    while len(out) < n:
        v = x[i]
        out.append(v)
        i += 1
        if x[i] == v:
            i += 1
            k = 0
            while x[i] == 0:
                k += 256
                i += 1
            out += bytes([v]) * (k + x[i])
            i += 1
    return bytes(out), i


def rle_menu(x, i):
    """b00:4F52. Delante, cuantos bytes ocupa; un byte repetido lleva detras cuantas veces va en total. Devuelve (bytes, donde acaba)."""
    fin = i + 2 + (x[i] | x[i + 1] << 8)
    i += 2
    out = bytearray()
    while i < fin:
        v = x[i]
        i += 1
        if i < fin and x[i] == v:
            i += 1
            if i < fin:
                out += bytes([v]) * (x[i] or 256)
                i += 1
        else:
            out.append(v)
    return bytes(out), i


def paleta(x):
    """16 colores de dos bytes, como van al puerto 0x9A: RB y G."""
    return [tuple(c * 255 // 7 for c in (x[2 * i] >> 4 & 7, x[2 * i + 1] & 7, x[2 * i] & 7)) for i in range(16)]


def estampa(n):
    """(paleta, 256 x 192 indices) de la estampa n, 0 a 8."""
    x = mod(0x12 + 2 * n) + mod(0x13 + 2 * n)
    y, _ = rle_estampa(x, 0x20, 0x6000)
    return paleta(x), bytes(v for b in y[:0x6000] for v in (b >> 4, b & 15))


def fin_estampa(n):
    x = mod(0x12 + 2 * n) + mod(0x13 + 2 * n)
    return 0x4000 + rle_estampa(x, 0x20, 0x6000)[1]


_KA = "ヲァィゥェォャュョッーアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン"


def _letra(c):
    if 0xA6 <= c <= 0xDD:
        return _KA[c - 0xA6]
    h = c ^ 0x20
    if (0x86 <= c <= 0x9F or 0xE0 <= c <= 0xFD) and 0xA6 <= h <= 0xDD:
        k = _KA[h - 0xA6]
        return k if k == "ー" else chr(ord(k) - 0x60)
    return {0xDE: "゙", 0xDF: "゚", 0xA1: "。", 0xA2: "「", 0xA3: "」", 0xA4: "、", 0xA5: "・", 0xB0: "ー"}.get(c) or (chr(c) if 32 <= c < 127 else "<%02X>" % c)


def cambia(c):
    """b48:D4E4 y b17:7C30: el juego guarda unos textos en katakana y los pinta en hiragana (bit 5)."""
    return c if c < 0x7B or c in (0xB0, 0xDE, 0xDF, 0xA4, 0xA1, 0xA5) else c ^ 0x20


def texto(b, x=False):
    return unicodedata.normalize("NFC", "".join(_letra(cambia(c) if x else c) for c in b))


def cadena(b, a, fin=(0,)):
    x, i = mod(b), a - C.ORG[b]
    j = i
    while x[j] not in fin:
        j += 1
    return x[i:j]


def circuitos():
    """[(nombre, [paradas])]: b02:C041. El byte de detras del nombre dice cuantas paradas."""
    out = []
    for i in range(16):
        x = cadena(2, w(2, 0xC041 + 2 * i))
        k = next(j for j, c in enumerate(x) if c < 0x20)
        out.append((texto(x[:k], True), [texto(q, True) for q in x[k + 1:].split(b"/")], x[k]))
    return out


def longitudes():
    """Filas de 8 puntos hasta el final de cada parada: b08:8A30."""
    ps = [w(8, 0x8A30 + 2 * i) for i in range(17)]
    return [[w(8, a) for a in range(ps[i], ps[i + 1], 2)] for i in range(16)]


def orden_gp():
    return list(de(8, 0x89FD, 0x8A0D))


def coches():
    """[(nombre, SPEED, GAS.C, PIT.T, B.D)]: b02:C061."""
    out = []
    for i in range(12):
        x = de(2, w(2, 0xC061 + 2 * i), w(2, 0xC061 + 2 * i) + 21)
        out.append((texto(x[:15]).strip(),) + tuple(x[15:19]))
    return out


def pilotos():
    a = w(2, 0xC079)
    return [texto(de(2, a + 6 * i, a + 6 * i + 6)).strip() for i in range(24)]


def maximas():
    """Velocidad maxima de cada piloto, sin ajuste y con el nitro (b08:9611 y b08:9659), y el paso de su direccion."""
    v = de(8, 0x9611, 0x96A1)
    bcd = lambda x: (x & 15) + (x >> 4) * 10  # noqa: E731
    return [(bcd(v[2 * i]) + 100 * v[2 * i + 1], bcd(v[0x48 + 2 * i]) + 100 * v[0x49 + 2 * i], v[0x78 + i]) for i in range(24)]


def tramos(k):
    """Los tramos del circuito k: [(primera fila, codigo, paisaje, X, repeticiones)], leidos como b08:8885. La primera fila de la lista es la 0x18."""
    v = mod(0x0C) + mod(0x0D)
    ini, fin = w(8, 0x96A1 + 2 * k), w(8, 0x96A3 + 2 * k)
    x, n = v[ini - 0x4000:fin - 0x4000], [de(0xB, w(0xB, 0x6CE0 + 2 * i), w(0xB, 0x6CE0 + 2 * i) + 1)[0] for i in range(50)]
    out, fila = [], 0x18
    for i in range(0, len(x) - 2, 3):
        r = x[i] or 256
        out.append((fila, x[i + 1] & 63, x[i + 1] >> 6, x[i + 2], r))
        fila += r * n[x[i + 1] & 63]
    return out


def charcos(k):
    """(de aceite, de agua) del circuito k: los tramos 47 y 48."""
    t = tramos(k)
    return sum(r for _, c, _, _, r in t if c == 47), sum(r for _, c, _, _, r in t if c == 48)


_R = dict(zip("あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわをん",
              "a i u e o ka ki ku ke ko sa shi su se so ta chi tsu te to na ni nu ne no ha hi fu he ho ma mi mu me mo ya yu yo ra ri ru re ro wa o n".split()))
_R.update(zip("がぎぐげござじずぜぞだぢづでどばびぶべぼぱぴぷぺぽ", "ga gi gu ge go za ji zu ze zo da ji zu de do ba bi bu be bo pa pi pu pe po".split()))
_CH = dict(zip("ゃゅょぁぃぅぇぉ", "a u o a i u e o".split()))


def romaji(t):
    """Transcripcion corriente, sin marcar las vocales largas."""
    out, doble = "", False
    for c in t:
        if 0x30A1 <= ord(c) <= 0x30F6:
            c = chr(ord(c) - 0x60)
        if c == "っ":
            doble = True
            continue
        if c in "ゃゅょ":
            out = out[:-1] + ("" if out[-3:] in ("shi", "chi") or out[-2:] == "ji" else "y") + _CH[c]
            continue
        if c in "ぁぃぅぇぉ":
            out = out[:-1] + ("w" if out[-1:] == "u" and out[-2:] == "u" else "") + _CH[c]
            continue
        if c == "ー":
            continue
        r = _R.get(c, " " if c == "・" else c)
        out += (r[0] if doble else "") + r
        doble = False
    out = out.replace("ou", "o").replace("uu", "u").replace("oo", "o").rstrip("-")
    return out[:1].upper() + out[1:]


def mensajes(b, a, z, x):
    """Los mensajes de una estampa, separados por ceros."""
    return [re.sub(" +", " ", re.sub("(?<=[ァ-ヺ])-", "ー", texto(q.replace(bytes([13]), b""), x))).strip() for q in de(b, a, z).split(bytes(1)) if q]
