"""EL CONTENIDO de la web de este disquete: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui. Las cifras estan
medidas sobre los listados y tests/test_web.py comprueba que siguen siendo esas.
"""

NOMBRE = "F1 Douchuuki"
EDITOR = "Namcot"
ANIO = 1990
REPOSITORIO = "https://github.com/antxiko/F1Douchuuki-disassembly"
SHA1 = "f892df4f43cfadbff44ea2863d91051fc1a8d51c"          # f1douchuuki.dsk

CODIGO = 34148
DATOS = 359580
RUTINAS = 2177
INSTRUCCIONES = 17836
COMENTARIOS = 8546


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>F1 D&#333;ch&#363;ki</em> es de Namco; lo public&oacute; Namcot en 1990 para MSX2, en un disquete. Todos los derechos sobre el "
          "juego siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del "
          "disquete no se distribuye.",
    "en": "<em>F1 D&#333;ch&#363;ki</em> belongs to Namco; it was published by Namcot in 1990 for the MSX2 on a floppy disk. All rights in the "
          "game remain with their holders. This is preservation, study and documentation work, and the disk image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="F1 Douchuuki - desensamblado comentado",
        claim="El Mundial de F&oacute;rmula 1 de 1990 por las autopistas de Jap&oacute;n, de Okinawa a Hokkaido, con camiones, turismos y "
              "charcos de aceite de por medio. El disquete de Namcot para MSX2, desmontado y comentado: los 16 circuitos enteros, los 12 "
              "coches y los 24 pilotos con sus nombres en broma, cada texto traducido, las m&uacute;sicas y, en los sectores que no lee "
              "nadie, las pantallas de otro programa: un shogi.",
        ficha=["Namcot - <b>1990</b>", "Disquete de <b>720 KB</b>", "<b>MSX2</b>, con MSX-MUSIC si lo hay", "Volcado <b>f892df4f...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada imagen sale de <b>leer el disquete</b> o de <b>ejecutarlo</b> en un emulador "
              "propio. Los circuitos los pinta la rutina del propio juego, sin coches ni marcador.",
    ),
    "en": dict(
        titulo="F1 Douchuuki - commented disassembly",
        claim="The 1990 Formula 1 season on the motorways of Japan, from Okinawa to Hokkaido, with lorries, family cars and oil slicks in "
              "the way. Namcot's MSX2 disk, taken apart and commented: all 16 circuits in full, the 12 cars and 24 drivers with their "
              "joke names, every text translated, the music and, in sectors nobody reads, the screens of another program: a shogi game.",
        ficha=["Namcot - <b>1990</b>", "<b>720 KB</b> floppy disk", "<b>MSX2</b>, with MSX-MUSIC if present", "Dump <b>f892df4f...</b>"],
        aviso="<b>There are no screenshots here.</b> Every picture comes from <b>reading the disk</b> or <b>running it</b> on our own "
              "emulator. The circuits are drawn by the game's own routine, without cars or panel.",
    ),
}

PAGINAS = [
    [("THE-GAME.html", "LA-PARTIDA.html", "The game", "La partida",
      "modes, controls, set-up, pit stops, damage and points", "los modos, los mandos, el ajuste, los boxes, las aver&iacute;as y los puntos"),
     ("THE-CIRCUITS.html", "LOS-CIRCUITOS.html", "The circuits", "Los circuitos",
      "all 16, in full, with their route across Japan", "los 16 enteros, con su recorrido por Jap&oacute;n"),
     ("THE-CARS.html", "LOS-COCHES.html", "The cars", "Los coches",
      "12 teams and 24 drivers, and what their figures do", "12 equipos y 24 pilotos, y para qu&eacute; sirven sus cifras"),
     ("THE-GRAPHICS.html", "LOS-DIBUJOS.html", "The graphics", "Los dibujos",
      "the nine full-screen pictures, the traffic and the letters", "las nueve estampas, el tr&aacute;fico y las letras"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "everything in Japanese, translated", "todo lo que est&aacute; en japon&eacute;s, traducido"),
     ("THE-SOUND.html", "EL-SONIDO.html", "The sound", "El sonido",
      "six tunes with and without MSX-MUSIC, the engines and the lights", "seis m&uacute;sicas con y sin MSX-MUSIC, los motores y el sem&aacute;foro")],
    [("SECRETS.html", "SECRETOS.html", "Secrets and leftovers", "Secretos y restos",
      "the shogi game left on the disk, the sentence said twice, the sound engine nobody loads",
      "el shogi que se qued&oacute; en el disquete, la frase que se dice dos veces, el motor de sonido que nadie carga")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the disk without files, how the road is drawn and how to rebuild it", "el disquete sin ficheros, c&oacute;mo se pinta la carretera y c&oacute;mo rehacerlo")],
]

LOGOTIPO = "logotipo.png"
VIEJAS = {}
