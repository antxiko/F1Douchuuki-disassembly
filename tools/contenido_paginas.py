"""La prosa de la web en castellano."""
ES = {}
ES["LA-PARTIDA"] = """# La partida

![El título](../imagenes/titulo.gif)

Un campeonato de Fórmula 1 por las autopistas de Japón. Se ve desde arriba y a pantalla partida, y la carretera está abierta al tráfico: además de los ocho coches de la carrera hay camiones y turismos.

![La salida](../imagenes/salida.gif)

| Modo | Qué es |
|---|---|
| **1P F-1 TESTING** | una carrera suelta en el circuito que se quiera |
| **1P F-1 GP** | el Mundial: 16 carreras, contra siete rivales |
| **2P F-1 GP(VS)** | el Mundial para dos personas a la vez |

En el Mundial para uno, la otra mitad de la pantalla sigue al coche que se haya **marcado** antes de empezar. Si nadie toca nada en el título, arranca una demostración.

![A dos](../imagenes/dos.gif)

## Los mandos

| | Jugador 1 | Jugador 2 |
|---|---|---|
| Volante | izquierda y derecha | F y G |
| Acelerar | espacio, o botón 1 | X, o botón 1 |
| Frenar | SHIFT, o botón 2 | Z, o botón 2 |
| Nitro | arriba | T |

En la pantalla del nombre, ESC cambia de hiragana a katakana y a letras (`cambia_letrero`, b00:5369).

## El ajuste

![El ajuste](../imagenes/ajuste.gif)

Diez puntos a repartir, cinco como mucho en cada cosa (`pon_ajuste`, b08:8C5E):

- **SPEED**: la velocidad máxima del piloto, menos 15 km/h, más 5 por cada punto. Con tres se queda igual.
- **Dirección**: lo que se desplaza el coche en cada paso.
- **Neumáticos**: cada punto los hace durar más.
- **Nitro**: cada punto alarga el empujón.

## El panel

![Boxes](../imagenes/boxes.gif)

**S** es la velocidad; **F**, la gasolina; **B**, la carrocería; **E**, **T** y **B**, el desgaste de motor, neumáticos y frenos, en verde, amarillo o rojo; y **N**, los nitros que quedan, ocho al salir.

- Sin gasolina el coche se va parando. Sin carrocería se queda fuera.
- **Motor**: se gasta al ir a tope y con cada nitro. Muy gastado, no pasa de 255 km/h; casi roto, de 180 (`acelera_tope`, b08:8D23).
- **Neumáticos**: muy gastados, el coche empieza a irse solo a los lados (`pierde_control`, b0B:7A98).
- **Frenos**: rotos, responden una de cada seis veces (`freno`, b0B:7A53).

Para arreglarlo hay que entrar en un **área de servicio**: se anuncia con la P azul y se abre por la izquierda. Al meterse en el carril conduce el juego, que repasa los seis trabajos por orden (`boxes`, b08:9891).

## El nitro

![Nitro](../imagenes/nitro.gif)

Suma velocidad de 10 en 10, hasta **40 km/h** por encima de lo que se lleve. Cuando se acaba, baja de uno en uno (`nitro_sigue`, b08:8CEA).

## Lo que hay en la carretera

| | |
|---|---|
| ![Tráfico](../imagenes/trafico.gif) | ![Charco de aceite](../imagenes/charco_aceite.gif) |
| tráfico: camiones y cuatro turismos distintos | charcos de aceite... |
| ![Meta](../imagenes/meta.gif) | ![Charco de agua](../imagenes/charco_agua.gif) |
| la meta | ...y de agua |

Hay turismos que cambian de carril. Cada golpe quita un punto de carrocería y, a veces, castiga los frenos (`golpe`, b08:9821).

## Los puntos

9, 6, 4, 3, 2 y 1 para los seis primeros. Como en el Mundial de verdad de 1990, **solo cuentan los once mejores resultados** (`mundial_suma_e6`, b1F:7AB8).

| | | |
|---|---|---|
| ![Resultado](../imagenes/pantallas/gana1.png) | ![Mejora](../imagenes/pantallas/aviso3.png) | ![Aviso](../imagenes/pantallas/aviso4.png) |
| la carrera | «Desde la próxima carrera, el rendimiento de los neumáticos va a mejorar» | «En las ocho carreras de la segunda mitad, si no puntúas se acaba la partida» |

**Las mejoras.** Ganar da cuatro puntos de mejora, quedar del segundo al sexto dos, y acabar uno. Al pasar cada listón mejora algo, por este orden: neumáticos, dirección, velocidad. La tercera mejora es siempre la misma: **el motor deja de gastarse**. A los equipos flojos les hacen falta menos puntos que a Flora y a Kanda.

**Desde la novena carrera** hay que ir entre los seis primeros del Mundial. Si no:

![Fin de la partida](../imagenes/gameover.gif)
"""

ES["LOS-CIRCUITOS"] = """# Los circuitos

![La lista](../imagenes/lista.gif)

Los 16 circuitos son carreteras de verdad, de isla en isla y de punta a punta de Japón. Las paradas de cada una son sus áreas de servicio.

Las imágenes de esta página las ha pintado la rutina del propio juego, recorriendo cada circuito entero sin coches ni marcador. Se leen **de abajo arriba y de izquierda a derecha**: la salida está abajo a la izquierda. **Pinchando se abren a su tamaño real.**

## El calendario

{{CALENDARIO}}

La tabla es `calendario`, en 0x89FD del módulo 08.

{{CIRCUITOS}}
"""

ES["LOS-COCHES"] = """# Los coches

![Elegir equipo](../imagenes/equipos.gif)

Doce equipos, dos pilotos cada uno. El piloto no se elige: sale a cara o cruz (`equipo_ya`, b00:5AAB).

{{COCHES}}

**GAS.C** es lo que dura la gasolina, **PIT.T** la rapidez de los arreglos y **B.D** los golpes que aguanta la carrocería. Las tres cuentan en la carrera (`ficha_piloto7`, b08:95DB).

**SPEED es de adorno.** Se enseña en la pantalla y no la usa nadie más: la velocidad máxima depende del piloto, no del coche, y está en otra tabla (`maximas`, en 0x9611 del módulo 08).

## Desde arriba

![Los doce, desde arriba](../imagenes/coches_arriba.png)

## Los pilotos

Los nombres son palabras corrientes que suenan a los pilotos de 1990. La relación la ponemos nosotros: el juego no la dice.

{{PILOTOS}}

La columna «Cambio» es la velocidad hasta la que acelera más fuerte.

## Los equipos

{{EQUIPOS}}

## Un empujón a los rivales

Al acabar cada carrera, el juego mira una lista de esa carrera y sube **5 km/h la máxima** de los rivales que estén en ella (`empuje_e6`, b1F:7AE5). La subida es para el resto del Mundial.
"""

ES["LOS-DIBUJOS"] = """# Los dibujos

## Las nueve estampas

Cada una son 256 × 192 puntos a 16 colores, comprimidos en dos módulos. En los mismos módulos, detrás del dibujo, está el programa que lleva esa pantalla.

| | |
|---|---|
| ![Los coches](../imagenes/estampa0.png) | ![El podio](../imagenes/estampa1.png) |
| 0: mientras se cargan las carreras | 1: el podio, tras la última |
| ![La prueba](../imagenes/estampa2.png) | ![Taro](../imagenes/estampa3.png) |
| 2: TESTING acabado | 3: Taro, cuando se pierde |
| ![Puntos](../imagenes/estampa4.png) | ![Líder](../imagenes/estampa5.png) |
| 4: del segundo al sexto del Mundial | 5: el primero del Mundial |
| ![Resultados](../imagenes/estampa6.png) | ![Final](../imagenes/estampa7.png) |
| 6: los resultados | 7: la clasificación final |
| ![A dos](../imagenes/estampa8.png) | |
| 8: los premios, a dos jugadores | |

## El título

![El logotipo](../imagenes/logotipo.png)

道中記 (dōchūki) es un diario de viaje.

## El tráfico y los charcos

![Tráfico](../imagenes/trafico.png)

El camión va en dos mitades; después, los cuatro turismos y los charcos de aceite y de agua.

## Los paisajes

| | |
|---|---|
| ![Campo](../imagenes/pantallas/campo.png) | ![Mar](../imagenes/pantallas/mar.png) |
| ![Oscuro](../imagenes/pantallas/oscuro.png) | ![Nieve](../imagenes/pantallas/nieve.png) |

Los dibujos son siempre los mismos; cambia la paleta. Hay tres: la normal, una más oscura y una con nieve, que llevan los tres circuitos del norte (`pista_paleta`, en 0x7790 del módulo 0B).

## Las letras

![Las letras](../imagenes/letras_menus.png)

La carrera lleva su propia copia en el módulo 09.
"""

ES["LOS-TEXTOS"] = """# Los textos

Todo lo que el juego dice en japonés, leído del disquete. Los textos de las chicas están guardados en katakana y hiragana cambiados entre sí; aquí van como salen en la pantalla.

## Los menús

{{MENUS}}

![El nombre](../imagenes/pantallas/nombre.png) ![Katakana](../imagenes/pantallas/nombre_katakana.png) ![Letras](../imagenes/pantallas/nombre_letras.png)

## Al acabar una prueba

{{PRUEBA}}

![La prueba](../imagenes/pantallas/prueba1.png)

## Entre carrera y carrera

Los consejos salen al azar, y no son muy amables. **Final Lap** es la recreativa de Fórmula 1 de la propia Namco.

{{CHICA}}

| | |
|---|---|
| ![Enhorabuena](../imagenes/pantallas/gana2.png) | ![Lástima](../imagenes/pantallas/pierde3.png) |

## Al final del Mundial

{{FINAL}}

![Campeón](../imagenes/pantallas/final2.png)

## Las poblaciones

{{POBLACIONES}}

«GOAL», «PIT IN» y los rótulos del panel están en inglés. En la lista de boxes, los frenos ponen **BREAK** en vez de BRAKE.
"""

ES["EL-SONIDO"] = """# El sonido

Seis músicas en cuatro módulos, cada uno con su copia del mismo motor. Si hay MSX-MUSIC suenan con siete voces; si no, con las tres del PSG. Aquí se oye cada una entera dos veces, sacada de ejecutar el motor del disquete.

{{MUSICAS}}

## En la carrera

Con MSX-MUSIC hay música y, por el PSG, los motores. **Sin él no hay música durante la carrera**: solo motores (`s_toca_fm`, b03:A012).

<audio controls src="../audio/motores.mp3"></audio>

El tono del motor es la velocidad: el periodo que se manda al PSG es 1.200 menos cuatro veces los km/h. El jugador 1 suena por el canal A y el otro por el B (`motor`, b03:A015).

| Semáforo en rojo | Semáforo en verde |
|---|---|
| <audio controls src="../audio/sonido_rojo_psg.mp3"></audio> | <audio controls src="../audio/sonido_verde_psg.mp3"></audio> |

## La que no suena

El módulo 07 trae otra versión de la música del 06, con 159 bytes distintos. No la carga nadie. Esto es esa partitura con el motor del 06:

| MSX-MUSIC | PSG |
|---|---|
| <audio controls src="../audio/sonido_07_0_music.mp3"></audio> | <audio controls src="../audio/sonido_07_0_psg.mp3"></audio> |
"""

ES["SECRETOS"] = """# Secretos y restos

## Un shogi en el disquete

El último dibujo del juego acaba en el sector 591. En los sectores 720 a 904, que no lee nadie, está esto:

[![棋太平](../imagenes/shogi_titulo.png)](../imagenes/shogi_titulo.png)

**棋太平** (Kitaihei) es un programa de shogi de la compañía S.P.S. La pantalla mide 640 × 400 puntos a un bit, un formato que ningún MSX puede enseñar. Le faltan las tres últimas líneas, porque encima se escribió otra:

[![El caballo](../imagenes/shogi_caballo.png)](../imagenes/shogi_caballo.png)

El mismo sitio en invierno, con el árbol pelado, el jinete por el suelo y el caballo con gafas de sol, un puro y un sello que dice **禁**, «prohibido». No sabemos cuándo salía.

Con ellas quedaron tablas de puntos y un juego de letras de 8 × 16 que lleva los números en kanji con los que se anotan las jugadas:

![Las letras](../imagenes/shogi_letras.png)

Unos sectores después está el final de un fichero de texto: `S MASTER_DISK`. Lo más probable es que Namcot grabara el juego en un disquete usado. Cómo llegó hasta allí un programa de otra compañía, no lo sabemos.

## Lo dice dos veces

A dos jugadores, cuando ya no queda otra cosa que mejorar, mejora el nitro. La frase debería ser «desde la próxima carrera, **el rendimiento del nitro**, va a mejorar». Lo que sale es esto:

![El fallo](../imagenes/pantallas/dos3.png)

«Desde la próxima carrera **desde la próxima carrera**, va a mejorar». Cada mejora devuelve el número de su mensaje, y la del nitro devuelve 0 en vez de 1 (`mejora_nitro_e8`, b23:7B56). La mejora sí se aplica. El mensaje del nitro está en el disquete, repetido en cuatro módulos, y no sale nunca.

## Taro hace trampas

El jugador de la demostración se llama **たろすけ**, Tarosuke. Es el muñeco que llora cuando se pierde: lleva TARO escrito en el mono. El juego deja repartir diez puntos de ajuste; él sale con **trece**, 5, 5 y 3 (`t_taro_e0`, en 0x7F46 del módulo 13).

## El motor de sonido que nadie carga

El módulo 07 es una versión más nueva del motor: diez voces en vez de siete, efectos aparte, deslizamientos y trémolo. No lo pide nadie, y aunque se pidiera no sonaría bien: los volúmenes, instrumentos y envolventes que busca en 0xD818, 0xD918 y 0xD93A no están en el disquete. En su sitio hay código de otro programa.

## Tramos que ningún circuito usa

![Tramos sin usar](../imagenes/tramos_sin_uso.png)

De los 50 tramos con los que se montan los circuitos, ocho no salen en ninguno: apartaderos y ensanches de una carretera de dos carriles. Para verlos los hemos metido a mano en la lista de un circuito.

## Restos de un PC-98

El sector de arranque, el final de varios módulos y lo que hay detrás de casi todas las estampas llevan **código de 8086**, el procesador de los PC-98, con llamadas a MS-DOS. Son trozos de lo que había en la memoria de la máquina con la que se preparó el disquete. El arranque conserva además una rutina que buscaba RAM y que se dejó de usar con un salto por encima.

## Dos copias de más

El módulo 0E es idéntico al 09, y el principio del 0F es casi igual que su final: cambian cuatro bytes. No los lee nadie.

## El crack que no lo es

Por ahí circulan volcados firmados por un grupo. Solo cambian el rótulo de «1990 NAMCO»: el juego **no tiene protección**.
"""

ES["POR-DENTRO"] = """# Por dentro

| | |
|---|---|
| Soporte | disquete de 720 KB, sin ficheros |
| Código | %CODIGO% bytes |
| Datos | %DATOS% bytes |
| Instrucciones | %INSTRUCCIONES%, con %COMENTARIOS% comentadas (%DENSIDAD% %) |
| Rutinas y etiquetas | %RUTINAS% |
| Sin explicar | 0 bytes |

## El disquete

El arranque es doble: el sector 0 lee el 1438, y este se copia encima del primero y lee los 32 KB del programa, desde el sector 16. A partir de ahí todo va por **módulos de 8 KB**: el módulo n empieza en el sector 16 + 16 × n (`lee_modulo`, b02:C0C5). Si una lectura falla, se repite hasta que salga.

| Módulos | Qué son | Dónde |
|---|---|---|
| 00 y 01 | título y menús | 0x4000 |
| 02 | lo que se queda siempre: disco, mandos y nombres | 0xC000 |
| 03 a 07 | motor de sonido y músicas | 0xA000 |
| 08 | la carrera | 0x8000 |
| 09 a 0B | sprites, casillas y rutinas de la pista | 0x4000 y 0x6000 |
| 0C y 0D | los 16 circuitos | a la VRAM |
| 0F | el tráfico, y rutinas comunes que van a 0xD100 | a la VRAM |
| 10 | los coches de perfil | a la VRAM |
| 12 a 23 | las nueve estampas y sus programas | 0x4000 y 0x6000 |

Los menús y la carrera se turnan en la memoria. Al acabar, la carrera vuelve a leer los menús del disquete (`fin_carrera`, b48:D486).

## Cómo se pinta la carretera

Un circuito es una lista de tercetos: **tramo**, **X** y **cuántas veces**. Hay 50 tramos, de 2 a 12 filas; cada fila tiene un tipo, y cada tipo se compone de piezas (`pinta_pista`, b48:D17C). El de Okinawa ocupa 744 bytes, para una carretera de más de 56.000 puntos.

La pantalla es SCREEN 4 con dos páginas. Hay dos ventanas de 12 × 23 casillas y solo se suben a la VRAM los dibujos que hacen falta para lo que se ve (`tercio_dibujos`, b0B:6F0E).

Cuando hay más de 16 sprites dobles, la interrupción enseña la mitad en un cuadro y la otra mitad en el siguiente (`int_carrera`, b08:8833).

## Un salto al medio de una instrucción

En `gp_resultados` (b08:81CD) hay un `jr c` que cae dentro de `ld hl,040Eh`. Los dos últimos bytes de esa instrucción, 0E 04, son `ld c,4`: la estampa que toca. Así se ahorra un salto.

## Rehacerlo

Con el disquete en la carpeta como `f1douchuuki.dsk` (SHA-1 `f892df4f43cfadbff44ea2863d91051fc1a8d51c`), `make` traza el código, genera los listados, los ensambla y comprueba que sale el mismo disquete byte a byte.

El código está en [GitHub](https://github.com/antxiko/F1Douchuuki-disassembly).
"""
