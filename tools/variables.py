"""Los nombres de lo que se sabe de la RAM de F1 Douchuuki, de la ficha de cada coche (IX), de los parametros de las rutinas y
de las secuencias que se repiten. Lo usa tools/anota.py."""
import re

# Ficha de 0x100 bytes de cada coche, desde 0xC800: el jugador 1, el 2 o el marcado, y seis mas.
FICHA = {0x00: "piloto, 0 a 23", 0x02: "puesto de salida", 0x03: "puesto de salida, 2", 0x04: "lo que tarda en boxes", 0x05: "carroceria entera", 0x07: "velocidad (BCD, bajo)",
         0x08: "velocidad (BCD, alto)", 0x09: "aceleracion", 0x0A: "maxima (BCD, bajo)", 0x0B: "maxima (BCD, alto)", 0x0C: "paso del volante", 0x0D: "angulo: 0x28, recto",
         0x0E: "dibujo", 0x0F: "lo que dura el nitro", 0x10: "lo que se gastan los neumaticos", 0x11: "X en la pista", 0x12: "su ficha", 0x13: "primer dibujo", 0x14: "puntos del Mundial",
         0x20: "gasolina", 0x21: "gasolina: cuenta", 0x22: "gasolina: consumo", 0x23: "nitros", 0x24: "nitro en marcha", 0x25: "lo que suma el nitro", 0x26: "0, recien llegado",
         0x27: "circuito", 0x28: "carroceria", 0x29: "posicion, fraccion", 0x2A: "posicion (bajo)", 0x2B: "posicion (alto)", 0x2C: "tramo: repeticiones", 0x2D: "tramo: puntero (bajo)",
         0x2E: "tramo: puntero (alto)", 0x2F: "filas que quedan del tramo", 0x30: "filas a la vista (bajo)", 0x31: "filas a la vista (alto)", 0x32: "X de las filas (bajo)", 0x33: "X de las filas (alto)",
         0x34: "desgaste del motor", 0x35: "desgaste de los neumaticos", 0x36: "desgaste de los frenos", 0x38: "letreros a la vista", 0x39: "letrero: color", 0x3B: "paisaje", 0x3C: "poblacion",
         0x3D: "lo que hace solo: 0 nada, 1 se aparta, 2 a 13 boxes", 0x3E: "cuadros que le quedan", 0x3F: "tipo de fila que pisa", 0x40: "X de esa fila", 0x41: "final del area (bajo)",
         0x42: "final del area (alto)", 0x43: "mando", 0x45: "letreros: limite del choque", 0x46: "trafico que toca", 0x47: "neumaticos: fraccion", 0x48: "0, ha llegado", 0x4B: "final del circuito (bajo)",
         0x4C: "final del circuito (alto)", 0x4D: "ha pasado la meta", 0x4F: "2, va a boxes", 0x51: "fuera de carrera", 0x52: "tramo", 0x53: "derrape: serie", 0x54: "derrape: cuenta",
         0x55: "tramo de antes", 0x56: "charco: Y", 0x57: "charco: X", 0x58: "charco: dibujo", 0x59: "charco: se pisa", 0x5A: "dibujo fijo", 0x5B: "ya ha tocado", 0x5D: "frenos rotos",
         0x5F: "lado al que va", 0x60: "velocidad del cambio (bajo)", 0x61: "velocidad del cambio (alto)", 0x62: "aceleracion en corto", 0x63: "motor que no se gasta"}
VARIABLES = {}
for _p, _q in ((0xC8, "J1"), (0xC9, "J2")):
    for _k, _t in FICHA.items():
        VARIABLES[_p << 8 | _k] = "%s: %s" % (_q, _t)
VARIABLES.update({
    0xC700: "circuito", 0xC701: "J1: puntos sin repartir", 0xC702: "J1: SPEED", 0xC703: "J1: direccion", 0xC704: "J1: neumaticos", 0xC705: "J1: nitro", 0xC706: "J2: puntos sin repartir",
    0xC707: "J2: SPEED", 0xC708: "J2: direccion", 0xC709: "J2: neumaticos", 0xC70A: "J2: nitro", 0xC70B: "modo: 0 TESTING, 1 GP, 2 GP(VS), 3 demostracion", 0xC70C: "J1: nombre, 12 letras",
    0xC717: "J1: ultima letra", 0xC718: "J2: nombre", 0xC723: "J2: ultima letra", 0xC724: "J1: piloto", 0xC725: "J2 o marcado: piloto", 0xC726: "cifras", 0xC727: "donde se escriben",
    0xC729: "numero (bajo)", 0xC72B: "numero (alto)", 0xC72E: "puerto de lectura del VDP", 0xC72F: "puerto de escritura", 0xC730: "cursor: columna", 0xC731: "cursor: fila", 0xC732: "tinta", 0xC733: "papel",
    0xC734: "letra, 32 bytes", 0xC754: "1: katakana a hiragana", 0xC755: "lista: desplazamiento", 0xC756: "tramo de pantalla", 0xC757: "pagina donde se escribe", 0xC758: "1: esperando al tramo",
    0xC759: "numero en letras", 0xC75E: "circuito que se escribe", 0xC75F: "ficha que se ensena", 0xC760: "pagina de cada tramo", 0xC761: "pagina del segundo tramo", 0xC763: "copia: origen", 0xC765: "copia: destino",
    0xC76B: "copia: tamano", 0xC76D: "que jugador escribe", 0xC76E: "donde se guarda", 0xC770: "0 uno, 1 dos", 0xC771: "cursor: fila (o J1)", 0xC772: "cursor: columna (o J2)", 0xC773: "parpadeo, o rayas del nombre",
    0xC786: "parpadeo del nombre", 0xC787: "mando del J1", 0xC788: "mando del J2", 0xC789: "letras puestas", 0xC78A: "casillas ocupadas", 0xC78B: "que marca admite", 0xC78C: "coche que se ensena",
    0xC78D: "desplazamiento de Y", 0xC791: "sin uso", 0xC792: "barra", 0xCC12: "H.KEYI guardado", 0xCC14: "H.KEYI guardado, 2", 0xCC16: "1: ensena el piloto", 0xCC17: "1: dos jugadores",
    0xCC18: "quien elige", 0xCC19: "coches ya en la VRAM", 0xCC1A: "quien ha acabado", 0xCC1B: "modulo de sonido que hay", 0xCC1E: "cuenta para la demostracion", 0xCC20: "circuito de la ultima demostracion",
    0xCC21: "paleta del fundido", 0xCC23: "fundido: la paleta", 0xCC43: "fundido: siete pasos",
    0xD000: "velocidad del que toca", 0xD002: "carrera, 0 a 15", 0xD003: "sprites: Y base", 0xD006: "sprites: posicion", 0xD008: "por donde va el trafico", 0xD00A: "cuenta de cuadros", 0xD00C: "0 o 2: que mitad de los sprites",
    0xD00D: "pagina que se ve", 0xD00E: "1: esperando el cambio de pagina", 0xD00F: "1: mas de 16 sprites", 0xD010: "0x40: que pagina se pinta", 0xD013: "dibujos del fondo", 0xD015: "ventana: X de las filas",
    0xD017: "ventana: puntos sueltos", 0xD019: "ventana: X", 0xD01A: "ventana: 0 la 1, 3 la 2", 0xD01B: "ventana: filas", 0xD01D: "casilla a su izquierda", 0xD01F: "casilla a su derecha", 0xD022: "trafico que toca",
    0xD023: "semilla del azar", 0xD024: "sprites: X de la ventana", 0xD025: "ventana 1: X en casillas", 0xD026: "ventana 2: X en casillas", 0xD027: "sprites: X base", 0xD028: "sprites: puntos sueltos",
    0xD029: "cuantos han llegado", 0xD02A: "cuantos llegan en este cuadro", 0xD04E: "H.KEYI de antes", 0xD050: "H.KEYI de antes, 2", 0xD052: "una letra, 8 bytes", 0xD05A: "la clasificacion: ocho pilotos",
    0xD069: "lista para ordenar: piloto y valor", 0xD06A: "lista para ordenar: valor", 0xD081: "tercio de la pantalla", 0xD082: "dibujos ya subidos: 32 marcas", 0xD0A2: "casillas que faltan", 0xD0A3: "boxes: casilla",
    0xD0A4: "lado que se prueba", 0xD0A6: "J1: puntos de mejora", 0xD0A7: "J1: mejoras", 0xD0AA: "J2: puntos de mejora", 0xD0AB: "J2: mejoras", 0xD0AE: "paleta del circuito", 0xD180: "decorado",
    0xD22D: "el sumando de D22B", 0xD230: "el sumando de D22F", 0xD25D: "el sumando de D25C", 0xD4F4: "0x20: hiragana; 0: tal cual", 0x979F: "limite de velocidad en boxes", 0x97A1: "J1: su sprite", 0x97A2: "J1: X del sprite",
    0x97A3: "J1: dibujo del sprite", 0x97A5: "J2: su sprite", 0x97A7: "J2: dibujo del sprite", 0x97A9: "los demas sprites", 0x9A80: "el trafico del circuito",
    0xC040: "0xFF: sin MSX-MUSIC", 0xC079: "los pilotos", 0xC07B: "botones que repiten", 0xC135: "pila guardada", 0xC137: "rutina de error de antes", 0xC139: "codigo del error", 0xC742: "ranura que se prueba",
    0xF323: "rutina de error del disco", 0xF3DB: "CLIKSW", 0xF3DF: "copia de R#0", 0xF3E0: "copia de R#1", 0xF3E1: "copia de R#2", 0xF3E6: "copia de R#7", 0xFCAF: "SCRMOD", 0xFCB0: "OLDSCR", 0xFCC1: "EXPTBL",
    0xFD9A: "H.KEYI", 0xFD9C: "H.KEYI, 2", 0xFD9F: "H.TIMI", 0xFDA0: "a donde salta H.TIMI", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9", 0xDA00: "`jp DC00`, la llamada al BDOS", 0xDC00: "`jp F37D`",
    0x0006: "puerto de lectura del VDP", 0x0007: "puerto de escritura del VDP",
})
SON = {0xD500: "por donde va", 0xD502: "principio", 0xD504: "tiempo", 0xD506: "tempo", 0xD508: "voz", 0xD509: "lo pedido", 0xD50A: "nota", 0xD50B: "instrumento", 0xD512: "volumen", 0xD519: "transporte", 0xD520: "orden 35",
       0xD527: "canal del chip", 0xD543: "volumen que se suma", 0xD54A: "envolvente: volumen inicial", 0xD551: "envolvente: tope", 0xD558: "envolvente: subida", 0xD55F: "envolvente: bajada", 0xD566: "envolvente: cuenta",
       0xD56D: "callada", 0xD574: "envolvente: fase", 0xD57B: "vibrato: retraso", 0xD582: "vibrato: velocidad", 0xD589: "vibrato: ancho", 0xD590: "vibrato: paso", 0xD597: "vibrato: cuenta", 0xD59E: "vibrato: fase",
       0xD5A5: "periodo", 0xD5D6: "volumen de caja y charles", 0xD5D7: "volumen de tambor y plato", 0xD5D8: "tambores: registro 0E", 0xD5D9: "copia del MSX-MUSIC", 0xD611: "suena musica", 0xD612: "se repite",
       0xD613: "turno: notas o envolventes", 0xD614: "suena un pitido", 0xD615: "pitido: canal", 0xD616: "pitido: cuadros", 0xD617: "pitido: por donde va", 0xD680: "nota a octava y tono", 0xD740: "los doce tonos", 0xD758: "periodos del PSG"}
SON7 = {0xD500: "musica: por donde va", 0xD502: "efecto: por donde va", 0xD504: "principio", 0xD506: "musica: tiempo", 0xD508: "efecto: tiempo", 0xD50A: "musica: tempo", 0xD50C: "efecto: tempo", 0xD50E: "voz", 0xD50F: "lo pedido",
        0xD510: "nota", 0xD511: "instrumento", 0xD51B: "volumen", 0xD525: "transporte", 0xD539: "canal del chip", 0xD561: "volumen que se suma", 0xD56B: "envolvente: volumen inicial", 0xD575: "envolvente: tope", 0xD57F: "envolvente: subida",
        0xD589: "envolvente: bajada", 0xD593: "envolvente: cuenta", 0xD59D: "callada", 0xD5A7: "envolvente: fase", 0xD5B1: "vibrato: retraso", 0xD5BB: "vibrato: velocidad", 0xD5C5: "vibrato: ancho", 0xD5CF: "vibrato: paso",
        0xD5D9: "vibrato: cuenta", 0xD5E3: "vibrato: fase", 0xD5ED: "periodo", 0xD601: "deslizar: velocidad", 0xD60B: "deslizar: cuenta", 0xD615: "deslizar: paso", 0xD61F: "deslizar: fase", 0xD629: "tremolo: retraso",
        0xD633: "tremolo: velocidad", 0xD63D: "tremolo: ancho", 0xD647: "tremolo: paso", 0xD651: "tremolo: cuenta", 0xD65B: "tremolo: fase", 0xD668: "copia del MSX-MUSIC", 0xD66C: "1: efecto", 0xD66D: "que suena: 1 efecto, 2 musica",
        0xD66E: "suena musica", 0xD66F: "se repite", 0xD670: "turno", 0xD680: "nota a octava y tono", 0xD740: "los doce tonos", 0xD758: "periodos del PSG", 0xD818: "volumenes: no estan", 0xD918: "instrumentos: no estan", 0xD93A: "envolventes: no estan"}
VARIABLES_TRAMO = [(b, 0xA000, 0xC000, SON) for b in (3, 4, 5, 6)] + [(7, 0xA000, 0xC000, SON7), (0, 0x4000, 0x4080, {0xD680: "tablas del sonido", 0xC000: "el residente"})]
BIOS = {0x000C: "RDSLT", 0x0014: "WRSLT", 0x0024: "ENASLT: cambia de ranura", 0x0047: "WRTVDP", 0x0056: "FILVRM", 0x005C: "LDIRVM", 0xF37D: "BDOS", 0xDA00: "BDOS", 0xFD9F: "H.TIMI: la musica"}
FICHA_IX = {b: FICHA for b in (0x08, 0x0B)}
FICHA_IY = {0x0B: {0: "sprite: Y", 1: "sprite: X", 2: "sprite: dibujo", 4: "segundo: Y", 5: "segundo: X", 6: "segundo: dibujo"}}
_ORD = {0: "piloto", 1: "valor (bajo)", 2: "valor (alto)", 3: "el siguiente: piloto", 4: "el siguiente: valor (bajo)", 5: "el siguiente: valor (alto)"}
RANGOS = [(0x08, 0x8B34, 0x8B79, _ORD, None), (0x17, 0x7C7C, 0x7CC1, _ORD, None), (0x1F, 0x7C6B, 0x7CB0, _ORD, None)] + [(b, 0xA300, 0xA400, {0: "el byte de la partitura"}, None) for b in (3, 4, 5, 6, 7)]
_SUENA = {0xFF: "callar", 0x80: "la primera musica del modulo", 0x81: "la segunda", 1: "pitido rojo", 2: "pitido verde"}
PARAMS = {"estampa": [("a", "estampa %d")], "pon_estampa": [("a", "estampa %d")], "pon_sonido": [("a", "modulo de sonido %d")], "lee_en_4000": [("a", "modulo 0x%02X")], "lee_en_6000": [("a", "modulo 0x%02X")],
          "sube_b": [("b", "%d bytes"), ("hl", "VRAM 0x%02X%02X"), ("de", "de 0x%02X%02X")], "vent_sube": [("b", "%d bytes"), ("hl", "VRAM 0x%02X%02X"), ("de", "fondo + 0x%02X%02X")],
          "sube_tercio": [("b", "%d bytes"), ("hl", "VRAM 0x%02X%02X"), ("de", "de 0x%02X%02X")], "sube_alta": [("hl", "VRAM 1:0x%02X%02X"), ("de", "de 0x%02X%02X"), ("bc", "0x%02X%02X bytes")],
          "rotulo_tramo": [("de", "VRAM 0x%02X%02X")], "aparece": [("hl", "la paleta")], "aparece2": [("hl", "la paleta")], "pon_paleta": [("hl", "la paleta")], "pide_modulo": [("a", "musica 0x%02X")], "suena": [("a", "musica 0x%02X")],
          "descomprime": [("hl", "el dibujo")], "vram_escribe": [("hl", "VRAM 0x%02X%02X")], "letra": [("a", "letra 0x%02X")], "dib_columna": [("bc", "columna + 0x%02X%02X")], "dib_corre": [("hl", "VRAM 0x%02X%02X")],
          "gasolina": [("hl", "VRAM 0x%02X%02X")], "llena": [("b", "%d veces")], "luz": [("de", "VRAM 0x%02X%02X")], "rotulo_c": [("a", "rotulo %d")], "fm_escribe": [("a", "registro 0x%02X")], "numero4": [("hl", "VRAM 0x%02X%02X")]}
MODISMOS = [
    [(r"ld a,(?:01|02|08|80)?\w*", None), (r"call 0a000h", "s_toca: al motor de sonido")], [(r"call 0a000h", "s_toca: al motor de sonido")], [(r"call 0a003h", "s_empieza: arranca el motor")], [(r"call 0a006h", "s_fuera: quita la interrupcion")],
    [(r"call 0a00ch", "s_motor: el tono del motor")], [(r"call 0a00fh", "s_motor_no: calla el motor")], [(r"call 0a012h", "s_toca_fm: solo con MSX-MUSIC")],
    [(r"add a,l", "HL + A"), (r"ld l,a", None), (r"jr nc,\w+", None), (r"inc h", None)], [(r"add a,e", "DE + A"), (r"ld e,a", None), (r"jr nc,\w+", None), (r"inc d", None)],
    [(r"ld a,\(hl\)", "HL, de la tabla"), (r"inc hl", None), (r"ld h,\(hl\)", None), (r"ld l,a", None)],
    [(r"add hl,hl", "x2"), (r"ld de,\w+", None), (r"add hl,de", "a la tabla"), (r"ld a,\(hl\)", "el puntero"), (r"inc hl", None), (r"ld h,\(hl\)", None), (r"ld l,a", None)],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16")], [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8")], [(r"add hl,hl", "x2")],
    [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8")], [(r"add a,a", "x2"), (r"add a,a", "x4")], [(r"add a,a", "x2"), (r"daa", "en BCD")], [(r"add a,a", "x2")],
    [(r"sla a", "x2"), (r"sla a", "x4"), (r"sla a", "x8"), (r"sla a", "x16")], [(r"srl a", "la cifra alta"), (r"srl a", None), (r"srl a", None), (r"srl a", None)], [(r"rrca", "entre 8"), (r"rrca", None), (r"rrca", None)],
    [(r"rlca", "los bits de arriba"), (r"rlca", None)], [(r"rrca", "entre 4"), (r"rrca", None)], [(r"srl d", "DE entre 64"), (r"rr e", None), (r"srl d", None), (r"rr e", None)],
    [(r"srl d", "DE entre 8"), (r"rr e", None), (r"srl d", None), (r"rr e", None), (r"srl d", None), (r"rr e", None)],
    [(r"out \(099h\),a", None), (r"ld a,080h", "R#0"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,081h", "R#1"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,082h", "R#2"), (r"out \(099h\),a", None)],
    [(r"out \(099h\),a", None), (r"ld a,086h", "R#6"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,087h", "R#7"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,088h", "R#8"), (r"out \(099h\),a", None)],
    [(r"out \(099h\),a", None), (r"ld a,089h", "R#9"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,08eh", "R#14"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,090h", "R#16: el color"), (r"out \(099h\),a", None)],
    [(r"out \(099h\),a", None), (r"ld a,093h", "R#19: linea de la interrupcion"), (r"out \(099h\),a", None)], [(r"out \(099h\),a", None), (r"ld a,097h", "R#23: desplazamiento"), (r"out \(099h\),a", None)],
    [(r"ld a,08fh", "R#15: que estado"), (r"out \(c\),a", None)], [(r"ld a,08eh", "R#14"), (r"out \(c\),a", None)], [(r"ld a,093h", "R#19: linea de la interrupcion"), (r"out \(c\),a", None)], [(r"ld a,082h", "R#2: pagina"), (r"out \(c\),a", None)],
    [(r"ld a,091h", "R#17: registros seguidos"), (r"out \(c\),a", None)], [(r"ld a,090h", "R#16"), (r"out \(c\),a", None)], [(r"ld b,097h", "R#23"), (r"out \(c\),b", None)],
    [(r"out \(0a0h\),a", "registro del PSG"), (r"ld a,\S+", None), (r"out \(0a1h\),a", "su valor")], [(r"out \(0a0h\),a", "registro del PSG"), (r"xor a", None), (r"out \(0a1h\),a", "a 0")],
    [(r"out \(07ch\),a", "registro del MSX-MUSIC"), (r"ld a,e", None), (r"out \(07dh\),a", "su valor")],
    [(r"out \(098h\),a", "a la VRAM")], [(r"in a,\(098h\)", "de la VRAM")], [(r"out \(09ah\),a", "a la paleta")], [(r"out \(0a8h\),a", "ranuras")], [(r"in a,\(0a8h\)", "ranuras")],
    [(r"or a", None), (r"ret z", "nada que hacer")], [(r"or a", "sin acarreo"), (r"sbc hl,(?:de|bc)", None)], [(r"xor a", "sin acarreo"), (r"sbc hl,(?:de|bc)", None)],
    [(r"ld a,l", "¿HL = 0?"), (r"or h", None)], [(r"ld a,h", "¿HL = 0?"), (r"or l", None)], [(r"ld a,e", "¿DE = 0?"), (r"or d", None)], [(r"ld a,c", "¿BC = 0?"), (r"or b", None)], [(r"ld a,b", "¿BC = 0?"), (r"or c", None)],
    [(r"daa", "en BCD")], [(r"exx", "cambia de registros")], [(r"ex af,af'", "guarda A")], [(r"ex \(sp\),hl", "lo que va pegado a la llamada")], [(r"ld a,r", "azar")], [(r"halt", "espera un cuadro")], [(r"ldir", "copia")],
    [(r"cp 0deh", "dakuten")], [(r"cp 0dfh", "circulito")], [(r"cp 0d8h", "¿el final de la lista?")], [(r"cp 0ffh", "¿el final?")], [(r"djnz \S+", "y otro")],
    [(r"push af", "guarda los registros"), (r"push bc", None), (r"push de", None), (r"push hl", None)], [(r"call 0c021h", "r_teclas1: teclado")], [(r"call 0c027h", "r_mando1: mando 1")], [(r"call 0c024h", "r_teclas2")], [(r"call 0c02ah", "r_mando2")],
    [(r"ld de,00100h", "la ficha siguiente"), (r"add ix,de", None)], [(r"inc h", "la ficha siguiente"), (r"ld a,0d0h", "hasta la octava")], [(r"nop", "tiempo")],
    [(r"ld h,000h", "HL = A"), (r"ld l,a", None)], [(r"ld l,a", "HL = A"), (r"ld h,000h", None)], [(r"ld d,000h", "DE = A"), (r"ld e,a", None)], [(r"ld e,a", "DE = A"), (r"ld d,000h", None)], [(r"ld b,000h", "BC = A"), (r"ld c,a", None)],
    [(r"and 00fh", "0 a 15")], [(r"and 0f0h", "los cuatro bits de arriba")], [(r"and 01fh", "0 a 31")], [(r"and 007h", "0 a 7")], [(r"and 003h", "0 a 3")], [(r"and 0f8h", "de ocho en ocho")], [(r"and 0fch", "de cuatro en cuatro")],
    [(r"and 040h", "el bit 6")], [(r"and 080h", "el bit 7")], [(r"and 001h", "par o impar")], [(r"or 030h", "a cifra")], [(r"add a,0e6h", "a cifra del panel")], [(r"xor 020h", "de katakana a hiragana, o al reves")],
    [(r"neg", "cambia el signo")], [(r"cpl", "al reves")], [(r"cp 030h", "¿un cero?")], [(r"cp 020h", "¿un espacio?")], [(r"cp 00dh", "¿fin de linea?")], [(r"cp 02fh", "¿la barra?")], [(r"cp 023h", "¿la marca `#`?")],
    [(r"cp 0c0h", "¿192?")], [(r"cp 028h", "¿recto?")], [(r"sub 060h", "las casillas van en tres juegos de 0x60")], [(r"ld c,099h", "registros del VDP")], [(r"ld c,09bh", "registros seguidos")], [(r"ld c,098h", "datos de la VRAM")],
    [(r"out \(099h\),a", "al VDP")], [(r"out \(c\),[abcdehl]", "al VDP")], [(r"in a,\(099h\)", "estado del VDP")], [(r"in a,\(c\)", "estado del VDP")], [(r"ld b,020h", "32")], [(r"ld b,008h", "ocho")], [(r"ld b,007h", "siete")], [(r"ld b,00ch", "doce")],
    [(r"ex de,hl", "cambia DE y HL")], [(r"scf", "acarreo")], [(r"rra", "de bit en bit")], [(r"rl [bhl]", None)], [(r"cp 006h", "¿seis?")], [(r"ld ix,0c800h", "la ficha del J1")], [(r"ld ix,0c900h", "la ficha del J2")], [(r"push ix", "HL, la ficha"), (r"pop hl", None)], [(r"push ix", "DE, la ficha"), (r"pop de", None)],
    [(r"ld d,010h", "registros 10 a 18: tono")], [(r"ld d,020h", "20 a 28: octava y tecla")], [(r"ld d,030h", "30 a 38: instrumento y volumen")], [(r"rst 30h", "CALLF: detras, ranura y direccion")],
]
BITS = {0xC843: ("izquierda", "arriba: nitro", "derecha", None, "acelera", "frena", None, None), 0xC943: ("izquierda", "arriba: nitro", "derecha", None, "acelera", "frena", None, None),
        0xC787: ("izquierda", "arriba", "derecha", "abajo", "boton", "boton 2", "ESC", None), 0xC788: ("izquierda", "arriba", "derecha", "abajo", "boton", "boton 2", "ESC", None)}
VDP_ORDEN = {32: "X de origen", 33: "su bit alto", 34: "Y de origen", 35: "la pagina de origen", 36: "X de destino", 37: "su bit alto", 38: "Y de destino", 39: "la pagina de destino", 40: "ancho", 41: "su bit alto", 42: "alto",
             43: "su bit alto", 44: "el color o el primer dato", 45: "hacia la derecha y abajo", 46: "la orden"}


def propio(b, ad, ins):
    """Lo que depende del valor: los bits del mando que lee la rutina de los menus."""
    g = re.match(r"^bit ([0-6]),a$", ins)
    if g and b == 0 and 0x47A0 <= ad < 0x5BD4:
        return "¿%s?" % ["izquierda", "arriba", "derecha", "abajo", "boton", "boton 2", "ESC"][int(g[1])]
    return None
